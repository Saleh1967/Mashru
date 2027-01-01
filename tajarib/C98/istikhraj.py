# -*- coding: utf-8 -*-
"""استخراجُ حالات الطبقة 16 من جيس المجمَّد لكلّ المادّة. لا يكتب في أوزان جيس شيئًا؛ وبصمتُها قبلُ وبعدُ في السجلّ."""
import json, time, hashlib, numpy as np, torch, sys, os
from jaisfeat import Jais
LAY = 16; OUT = "feat"; d = 1536
rd = lambda n: [json.loads(l) for l in open(f"maddah/{n}.jsonl", encoding="utf8")]
def body_hash(J):
    h = hashlib.sha256()
    for n, p in sorted(J.m.named_parameters()): h.update(n.encode()); h.update(p.detach().numpy().tobytes())
    return h.hexdigest()
def ptext(span, s, e): return ["المطلوب: " + span + (" — " + s if s else ""), "\nالشاهد: " + e, "\nالحكم:"]
def word_spans(J, head, body):
    """حدودُ كلّ كلمةٍ من body بالرموز (body يلي head في السياق نفسه)"""
    off = J.tok(head + body, add_special_tokens=False, return_offsets_mapping=True); ids = [J.bos] + off["input_ids"]; W = []; p = len(head)
    for w in body.split(" "):
        a, z = p, p + len(w); p = z + 1
        tk = [i + 1 for i, (x, y) in enumerate(off["offset_mapping"]) if y > a and x < z and y > x]; W.append((min(tk), max(tk) + 1))
    return ids, W
def run_pairs(J, name, P_, words=False, B=64):
    if os.path.exists(f"{OUT}/{name}.npz"): return
    enc = [J.encode_segments(ptext(*p)) for p in P_]; N = len(enc); order = np.argsort([len(e[0]) for e in enc])
    X = np.zeros((N, 2, d), np.float32); TS = [None] * N; t = time.time(); tk = 0
    for b in range(0, N, B):
        ix = order[b:b + B]; H = J.forward([enc[i][0] for i in ix])[LAY]; tk += sum(len(enc[i][0]) for i in ix)
        for k, i in enumerate(ix):
            n = len(enc[i][0]); a, z = enc[i][1][1]; X[i, 0] = H[k, n - 1].numpy(); X[i, 1] = H[k, a:z].mean(0).numpy()
            if words: TS[i] = H[k, a:z].numpy().astype(np.float16)
    np.savez(f"{OUT}/{name}.npz", X=X, **({"T": np.concatenate(TS), "L": np.array([len(x) for x in TS])} if words else {}))
    print(f"{name}: {N} زوجًا، {tk} رمزًا، {tk/(time.time()-t):.0f} رمزًا/ث، {time.time()-t:.0f} ث", flush=True)
def run_rules(J, name, texts, B=48):
    if os.path.exists(f"{OUT}/{name}.npz"): return
    enc = [word_spans(J, "القاعدة: ", x) for x in texts]; order = np.argsort([len(e[0]) for e in enc]); R = [None] * len(enc)
    for b in range(0, len(enc), B):
        ix = order[b:b + B]; H = J.forward([enc[i][0] for i in ix])[LAY]
        for k, i in enumerate(ix): R[i] = np.stack([H[k, z - 1].numpy() for a, z in enc[i][1]])
    np.savez(f"{OUT}/{name}.npz", X=np.concatenate(R), L=np.array([len(x) for x in R])); print(name, len(enc), flush=True)
def run_whole(J, name, texts, B=24):
    if os.path.exists(f"{OUT}/{name}.npz"): return
    enc = [[J.bos] + J.tok(x, add_special_tokens=False)["input_ids"] for x in texts]; order = np.argsort([len(e) for e in enc]); X = np.zeros((len(enc), 2, d), np.float32); t = time.time(); tk = 0
    for b in range(0, len(enc), B):
        ix = order[b:b + B]; H = J.forward([enc[i] for i in ix])[LAY]; tk += sum(len(enc[i]) for i in ix)
        for k, i in enumerate(ix): n = len(enc[i]); X[i, 0] = H[k, n - 1].numpy(); X[i, 1] = H[k, 1:n].mean(0).numpy()
    np.savez(f"{OUT}/{name}.npz", X=X); print(name, len(enc), f"{tk/(time.time()-t):.0f} رمزًا/ث", flush=True)
def case_text(c): return "القاعدة: " + c["rule"] + "\nالشواهد: " + " ".join(c["ev"]) + "\nالحكم:"
if __name__ == "__main__":
    J = Jais(layers=[LAY]); h0 = body_hash(J); print("بصمةُ الأوزان العاملة (الطبقات 1–16 والتضمين) قبل:", h0, flush=True)
    pf = lambda R: [(x["span"], x.get("s"), x["ev"]) for x in R]
    run_pairs(J, "pairs_cal", pf(rd("pairs_cal")), True); run_pairs(J, "pairs_train", pf(rd("pairs_train")))
    for s in ("train", "cal", "test"): run_rules(J, "rules_" + s, [x["text"] for x in rd("rules_" + s)])
    run_pairs(J, "xnli_val", pf(rd("xnli_val"))); run_pairs(J, "nli_train", pf(rd("nli_train")))
    run_pairs(J, "pairs_test", pf(rd("pairs_test")), True)
    for s in ("cal", "test"):
        C = rd("cases_" + s); run_rules(J, "caserules_" + s, [c["rule"] for c in C])
    for s in ("train", "cal", "test"): run_whole(J, "whole_" + s, [case_text(c) for c in rd("cases_" + s)])
    S = rd("sanad45"); run_rules(J, "sanad_rules", [x["rule"] for x in S])
    G = rd("qism48"); from bina_kharij import NODE
    u = sorted({(n, x["s"], e) for x in G for e in x["ev"] for n in x["names"] + [NODE[k][0] for k in NODE]}); json.dump(u, open(f"{OUT}/qism_keys.json", "w"), ensure_ascii=False); run_pairs(J, "qism", u, True)
    u = sorted({(n, None, e) for s in ("train", "dev") for x in rd("c0_" + s) for e in x["ev"] for n in x["names"]}, key=str); json.dump(u, open(f"{OUT}/c0_keys.json", "w"), ensure_ascii=False); run_pairs(J, "c0", u, True)
    # خلايا القضايا بالحدود المعطاة؛ والحدودُ المقروءةُ تُستخرج بعد تدريب قارئ الحدود (istikhraj2.py)
    u = sorted({(n, c["s"], e) for s in ("cal", "test") for c in rd("cases_" + s) for n in c["names"] for e in c["ev"]}); json.dump(u, open(f"{OUT}/case_keys.json", "w"), ensure_ascii=False); run_pairs(J, "cases", u, True)
    run_pairs(J, "xnli_test", pf(rd("xnli_test")))
    h1 = body_hash(J); print("بعد:", h1, "متطابقة" if h0 == h1 else "تغيّرت!", flush=True); json.dump(dict(before=h0, after=h1), open(f"{OUT}/body_hash.json", "w"))
