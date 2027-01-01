# -*- coding: utf-8 -*-
"""المقارنُ الأوّل: جيس كما هو بلا تدريب، يرجّح رأسُ لغته بين ثلاث كلمات. القالبُ يُختار على 240 زوجًا من المعايرة، ثمّ يُقاس على الاختبار مرّةً."""
import json, random, time, sys, copy, numpy as np, torch
from jaisfeat import Jais
rd = lambda n: [json.loads(l) for l in open(f"maddah/{n}.jsonl", encoding="utf8")]
SYS = "أجب بكلمة واحدة."
def body(x): return f"المطلوب: {x['span']}" + (f" — {x['s']}" if x.get("s") else "") + f"\nالشاهد: {x['ev']}"
ASK = "\nهل ثبت المطلوب بهذا الشاهد؟ أجب بكلمة واحدة: نعم إن ثبت، أو لا إن انتفى، أو مجهول إن لم يحسم."
W = [" نعم", " لا", " مجهول"]
def shots(k):
    r = random.Random(5); T = rd("pairs_train"); S = []
    for y in range(3): S += r.sample([x for x in T if x["y"] == y], k)
    r.shuffle(S); return S
def tmpl(kind):
    """(بادئةٌ مشتركة، دالّةُ الذيل)"""
    if kind == "سؤال": return "", lambda x: body(x) + ASK + "\nالجواب:"
    if kind == "سؤال+6 أمثلة": return "".join(body(x) + ASK + "\nالجواب:" + W[x["y"]] + "\n\n" for x in shots(2)), lambda x: body(x) + ASK + "\nالجواب:"
    if kind == "محادثة": return f"<|ifm|im_start|>system\n{SYS}<|ifm|im_end|><|ifm|im_start|>user\n", lambda x: body(x) + ASK + "<|ifm|im_end|><|ifm|im_start|>assistant\n<ifm|think>\n</ifm|think>الجواب:"
    if kind == "محادثة+6 أمثلة": return f"<|ifm|im_start|>system\n{SYS}<|ifm|im_end|>" + "".join(f"<|ifm|im_start|>user\n{body(x)}{ASK}<|ifm|im_end|><|ifm|im_start|>assistant\n<ifm|think>\n</ifm|think>الجواب:{W[x['y']]}<|ifm|im_end|>" for x in shots(2)) + "<|ifm|im_start|>user\n", lambda x: body(x) + ASK + "<|ifm|im_end|><|ifm|im_start|>assistant\n<ifm|think>\n</ifm|think>الجواب:"
@torch.inference_mode()
def score(J, kind, R):
    B = 6 if "أمثلة" in kind else 20
    pre, tail = tmpl(kind); wid = [J.tok(w, add_special_tokens=False)["input_ids"] for w in W]; assert all(len(w) == 1 for w in wid); wid = [w[0] for w in wid]
    pid = [J.bos] + (J.tok(pre, add_special_tokens=False)["input_ids"] if pre else []); m = J.m
    o = m.model(input_ids=torch.tensor([pid]), use_cache=True); base = o.past_key_values; E = [J.tok(tail(x), add_special_tokens=False)["input_ids"] for x in R]
    order = np.argsort([len(e) for e in E]); out = np.zeros((len(R), 3)); top = [None] * len(R); t = time.time()
    for b in range(0, len(R), B):
        ix = order[b:b + B]; c = copy.deepcopy(base); c.batch_repeat_interleave(len(ix)); T = max(len(E[i]) for i in ix); x = torch.full((len(ix), T), J.pad); a = torch.zeros((len(ix), len(pid) + T), dtype=torch.long); a[:, :len(pid)] = 1
        for k, i in enumerate(ix): x[k, :len(E[i])] = torch.tensor(E[i]); a[k, len(pid):len(pid) + len(E[i])] = 1
        h = m.model(input_ids=x, attention_mask=a, past_key_values=c, use_cache=True).last_hidden_state; h = h[torch.arange(len(ix)), torch.tensor([len(E[i]) - 1 for i in ix])]; lp = torch.log_softmax(m.lm_head(h).float(), -1)
        for k, i in enumerate(ix): out[i] = lp[k, wid].numpy(); top[i] = int(lp[k].argmax())
    print(f"{kind}: {len(R)} في {time.time()-t:.0f} ث", flush=True); return out, top
if __name__ == "__main__":
    J = Jais(layers=[28]); r = random.Random(11); C = rd("pairs_cal"); C = r.sample(C, 240); y = np.array([x["y"] for x in C]); G = []
    for kind in ("سؤال", "سؤال+6 أمثلة", "محادثة", "محادثة+6 أمثلة"):
        s, top = score(J, kind, C); mu = s.mean(0); mass = float(np.exp(s).sum(1).mean())
        for cal in (False, True): G.append(dict(kind=kind, calibrated=cal, mu=mu.tolist(), acc=float(((s - mu * cal).argmax(1) == y).mean()), mass=mass)); print(G[-1], flush=True)
        print("  أكثرُ ما يبدأ به:", [(J.tok.decode([t]), top.count(t)) for t in sorted(set(top), key=top.count, reverse=True)[:5]], flush=True)
    b = max(G, key=lambda g: g["acc"]); print("المختار:", b["kind"], b["calibrated"], b["acc"], flush=True); json.dump(dict(grid=G, chosen=b), open("feat/kham_cal.json", "w"), ensure_ascii=False)
    if "--test" in sys.argv:
        T = rd("pairs_test"); s, _ = score(J, b["kind"], T); np.savez("feat/kham.npz", s=s, mu=np.array(b["mu"]) * b["calibrated"]); print("كُتب feat/kham.npz", flush=True)
