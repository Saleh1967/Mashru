# -*- coding: utf-8 -*-
"""C98c على أيّ جيس من عائلة K2Horizon، والمقصود Jais-3-7B على بطاقة T4.
الترتيبُ هو الحارس: تُستخرج مادّةُ التدريب والمعايرة من ثلاث طبقات، وتُدرَّب الخلايا على كلّ طبقة، وتُختار الطبقةُ على المعايرة وحدها، ثمّ تُستخرج مادّةُ الاختبار من الطبقة المختارة، ثمّ يُقاس مرّةً.
لا يُستدعى prepare_model_for_kbit_training: هي التي نفدت بها ذاكرةُ C2 (3.82 GiB = 250624×4096×4 بايت)، ولا حاجةَ إليها والعمودُ مجمَّد. ورأسُ اللغة يُحذف لأنّه لا يُستعمل."""
import argparse, gc, hashlib, json, os, shutil, subprocess, sys, time, warnings; warnings.filterwarnings("ignore")
import numpy as np, torch
from transformers import AutoTokenizer, AutoModelForCausalLM
ap = argparse.ArgumentParser(); ap.add_argument("--path", required=True); ap.add_argument("--layers", required=True); ap.add_argument("--quant", default="none"); ap.add_argument("--batch", type=int, default=64); a = ap.parse_args()
LS = [int(x) for x in a.layers.split(",")]; dev = "cuda" if torch.cuda.is_available() else "cpu"
r1 = lambda n: [json.loads(l) for l in open(f"maddah/{n}.jsonl", encoding="utf8")]
r2 = lambda n: [json.loads(l) for l in open(f"maddah2/{n}.jsonl", encoding="utf8")]
r3 = lambda n: [json.loads(l) for l in open(f"maddah3/{n}.jsonl", encoding="utf8")]
class Jais:
    def __init__(s):
        s.tok = AutoTokenizer.from_pretrained(a.path, trust_remote_code=True); kw = dict(trust_remote_code=True, attn_implementation="sdpa")
        if a.quant == "4bit":
            from transformers import BitsAndBytesConfig
            kw.update(quantization_config=BitsAndBytesConfig(load_in_4bit=True, bnb_4bit_quant_type="nf4", bnb_4bit_use_double_quant=True, bnb_4bit_compute_dtype=torch.float16), device_map={"": 0 if dev == "cuda" else "cpu"}, dtype=torch.float16)
        else: kw.update(dtype=torch.float32 if dev == "cpu" else torch.float16)
        s.m = AutoModelForCausalLM.from_pretrained(a.path, **kw).eval()
        for p in s.m.parameters(): p.requires_grad_(False)
        s.m.lm_head = torch.nn.Identity(); s.m.model.layers = s.m.model.layers[:max(LS)]; s.m.model.config.num_hidden_layers = max(LS); gc.collect()
        if a.quant != "4bit": s.m.to(dev)
        if dev == "cuda": torch.cuda.empty_cache(); print("ذاكرةُ البطاقة بعد التحميل:", round(torch.cuda.memory_allocated() / 2**30, 2), "GiB", flush=True)
        s.h = {}; s.d = s.m.config.hidden_size; s.on = LS[:]
        for i, l in enumerate(s.m.model.layers):
            if i + 1 in LS: l.register_forward_hook(lambda m, x, o, k=i + 1: s.h.__setitem__(k, o[0] if isinstance(o, tuple) else o))
        s.bos, s.pad = s.tok.convert_tokens_to_ids("<|begin_of_text|>"), s.tok.convert_tokens_to_ids("<|endoftext|>"); assert s.bos is not None and s.pad is not None
    def hash(s):
        h = hashlib.sha256()
        for n, p in sorted(s.m.named_parameters()): h.update(n.encode()); h.update(p.data.detach().cpu().contiguous().reshape(-1).view(torch.uint8).numpy().tobytes())
        return h.hexdigest()
    @torch.inference_mode()
    def forward(s, ids):
        T = max(map(len, ids)); x = torch.full((len(ids), T), s.pad); m = torch.zeros((len(ids), T), dtype=torch.long)
        for i, r in enumerate(ids): x[i, :len(r)] = torch.tensor(r); m[i, :len(r)] = 1
        s.h.clear(); s.m.model(input_ids=x.to(dev), attention_mask=m.to(dev), use_cache=False); return {l: s.h[l].float().cpu() for l in s.on}
def ptext(span, s, e): return ["المطلوب: " + span + (" — " + s if s else ""), "\nالشاهد: " + e, "\nالحكم:"]
def segs(J, S):
    ids = [J.bos]; sp = []
    for x in S: t = J.tok(x, add_special_tokens=False)["input_ids"]; sp.append((len(ids), len(ids) + len(t))); ids += t
    return ids, sp
def wspans(J, head, body):
    o = J.tok(head + body, add_special_tokens=False, return_offsets_mapping=True); W = []; p = len(head)
    for w in body.split(" "): b, z = p, p + len(w); p = z + 1; tk = [i + 1 for i, (x, y) in enumerate(o["offset_mapping"]) if y > b and x < z and y > x]; W.append((min(tk), max(tk) + 1))
    return [J.bos] + o["input_ids"], W
def sv(l, name, **k): os.makedirs(f"feat_L{l}", exist_ok=True); np.savez(f"feat_L{l}/{name}.npz", **k)
def batches(E, B):
    o = np.argsort([len(e) for e in E])
    for b in range(0, len(E), B): yield o[b:b + B]
def pairs(J, name, P_, words=False, B=None):
    E = [segs(J, ptext(*p)) for p in P_]; N = len(E); X = {l: np.zeros((N, 2, J.d), np.float32) for l in J.on}; TS = {l: [None] * N for l in J.on}; t = time.time(); tk = 0
    for ix in (batches([e[0] for e in E], B or a.batch) if B is None else (range(b, min(b + B, N)) for b in range(0, N, B))):
        ix = list(ix); H = J.forward([E[i][0] for i in ix]); tk += sum(len(E[i][0]) for i in ix)
        for k, i in enumerate(ix):
            n = len(E[i][0]); u, z = E[i][1][1]
            for l in J.on:
                X[l][i, 0] = H[l][k, n - 1].numpy(); X[l][i, 1] = H[l][k, u:z].mean(0).numpy()
                if words: TS[l][i] = H[l][k, u:z].numpy().astype(np.float16)
    for l in J.on: sv(l, name, X=X[l], **({"T": np.concatenate(TS[l]), "L": np.array([len(x) for x in TS[l]])} if words else {}))
    print(f"{name}: {N}، {tk/(time.time()-t):.0f} رمزًا/ث", flush=True)
def rules(J, name, texts):
    HD = "القاعدة: "; H2 = "\nالقاعدة نفسها: "; E = [wspans(J, HD + x + H2, x) for x in texts]; R = {l: [None] * len(E) for l in J.on}
    for ix in batches([e[0] for e in E], max(4, a.batch // 2)):
        H = J.forward([E[i][0] for i in ix])
        for k, i in enumerate(ix):
            for l in J.on: R[l][i] = np.stack([H[l][k, z - 1].numpy() for _, z in E[i][1]])
    for l in J.on: sv(l, name, X=np.concatenate(R[l]), L=np.array([len(x) for x in R[l]]))
    print(name, len(E), flush=True)
def whole(J, name, C):
    tx = ["القاعدة: " + c["rule"] + (f" والسؤال عن {c['s']}." if c["s"] not in c["rule"] else "") + "\nالشواهد: " + " ".join(c["ev"]) + "\nالحكم:" for c in C]; E = [[J.bos] + J.tok(x, add_special_tokens=False)["input_ids"] for x in tx]; X = {l: np.zeros((len(E), 2, J.d), np.float32) for l in J.on}
    for ix in batches(E, max(4, a.batch // 3)):
        H = J.forward([E[i] for i in ix])
        for k, i in enumerate(ix):
            for l in J.on: X[l][i, 0] = H[l][k, len(E[i]) - 1].numpy(); X[l][i, 1] = H[l][k, 1:len(E[i])].mean(0).numpy()
    for l in J.on: sv(l, name, X=X[l])
    print(name, len(E), flush=True)
def kf(J, name, K):
    for l in J.on: os.makedirs(f"feat_L{l}", exist_ok=True); json.dump(K, open(f"feat_L{l}/{name}.json", "w", encoding="utf8"), ensure_ascii=False)
    return K
pf = lambda R: [(x["span"], x.get("s"), x["ev"]) for x in R]; ck = lambda C: sorted({(n, c["s"], e) for c in C for n in c["names"] for e in c["ev"]})
def qk(R): from bina_kharij import NODE; return sorted({(n, x["s"], e) for x in R for e in x["ev"] for n in x["names"] + [NODE[k][0] for k in NODE]})
def tadrib_madda(J):
    for n in ("pairs_train", "pairs_test", "nli_train", "xnli_val"): pairs(J, n, pf(r1(n)))
    pairs(J, "pairs_cal", pf(r1("pairs_cal"))); pairs(J, "b_pairs_train", pf(r2("pairs_train"))); pairs(J, "b_pairs_cal", pf(r2("pairs_cal"))); pairs(J, "akhbar", pf(r2("akhbar_train")))
    pairs(J, "c0", kf(J, "c0_keys", sorted({(n, None, e) for s in ("train", "dev") for x in r1("c0_" + s) for e in x["ev"] for n in x["names"]}, key=str))); pairs(J, "qism", kf(J, "qism_keys", qk(r1("qism48")))); pairs(J, "cases", kf(J, "case_keys", ck(r1("cases_cal")))); pairs(J, "b_casecal", kf(J, "b_casecal_keys", ck(r2("cases_cal"))))
    for s in ("train", "test", "cal"): rules(J, "b_rules1_" + s, [x["text"] for x in r1("rules_" + s)]); whole(J, "whole_" + s, r1("cases_" + s))
    for s in ("train", "cal", "test"): rules(J, "b_rules2_" + s, [x["text"] for x in r2("rules_" + s)]); whole(J, "b_whole_" + s, r2("cases_" + s))
    pairs(J, "b_pairs_test", pf(r2("pairs_test"))); rules(J, "b_caserules_test", [c["rule"] for c in r2("cases_test")]); pairs(J, "b_qism", kf(J, "b_qism_keys", qk(r2("qism2"))))
def ikhtibar_madda(J):
    C = r3("cases_test"); pairs(J, "c_pairs_test", pf(r3("pairs_test")), True); rules(J, "c_rules_test", [x["text"] for x in r3("rules_test")]); rules(J, "c_caserules_test", [c["rule"] for c in C]); whole(J, "c_whole_test", C); pairs(J, "c_cases", kf(J, "c_case_keys", ck(C)), True); pairs(J, "xnli_test", pf(r1("xnli_test")))
    from mushtarak import Hudud; H = Hudud.load(np.load("awzan_c98c.npz")); z = np.load("feat/c_caserules_test.npz"); pred = H.read([c["rule"] for c in C], z["X"].astype(np.float64), z["L"]); kf(J, "c_pred_names", dict(test=pred))
    need = sorted({(n, c["s"], e) for c, R in zip(C, pred) for n, _ in R for e in c["ev"]} - set(ck(C)))
    if need: pairs(J, "c_cases2", kf(J, "c_case2_keys", need), True)
def use(l):
    if os.path.islink("feat"): os.unlink("feat")
    elif os.path.exists("feat"): os.rename("feat", f"feat_qadim_{int(time.time())}")
    os.symlink(f"feat_L{l}", "feat")
if __name__ == "__main__":
    J = Jais(); h0 = J.hash(); tadrib_madda(J); best = None
    for l in LS:
        use(l); print(f"—— الطبقة {l}", flush=True); subprocess.run([sys.executable, "tadrib_c.py"], check=True); t = json.load(open("tadrib_c.json")); os.makedirs(f"run_L{l}", exist_ok=True); [shutil.copy(f, f"run_L{l}/{f}") for f in ("tadrib_c.json", "awzan_c98c.npz")]
        if best is None or t["chosen"]["mean"] > best[0]: best = (t["chosen"]["mean"], l)
    l = best[1]; print("الطبقةُ المختارة على المعايرة:", l, round(best[0], 4), flush=True); use(l); [shutil.copy(f"run_L{l}/{f}", f) for f in ("tadrib_c.json", "awzan_c98c.npz")]; J.on = [l]
    ikhtibar_madda(J); h1 = J.hash(); json.dump(dict(before=h0, after=h1, layer=l, model=a.path.rstrip("/").split("/")[-1], quant=a.quant), open("feat/body_hash.json", "w")); print("بصمةُ العمود قبل/بعد:", h0[:16], h1[:16], "متطابقة" if h0 == h1 else "تغيّرت!", flush=True)
    subprocess.run([sys.executable, "qiyas_c.py"], check=True)
