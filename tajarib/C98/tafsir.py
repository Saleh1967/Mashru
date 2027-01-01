# -*- coding: utf-8 -*-
"""التفسيرُ وامتحانُه (غيرُ مسجَّلٍ مسبقًا؛ استطلاع). لكلّ خليّةٍ مسمّاةٍ نصيبُ كلّ كلمةٍ من منطقها، ومجموعُ الأنصبة هو المنطقُ بعينه.
امتحانُ الصدق: احذف من الشاهد الكلمةَ التي يقول التفسيرُ إنّها حملت القراءة، ثمّ احذف كلمةً أخرى عشوائيّة، وأعد القراءةَ بجيس."""
import json, os, random, sys, numpy as np
from collections import defaultdict
from mushtarak import *
HEAD = "\nالشاهد: "; Z = np.load("awzan_c98c.npz"); Q = Qiraa2.load(Z); cen = lambda v: v - v.mean(-1, keepdims=True)
r3 = lambda n: [json.loads(l) for l in open(f"maddah3/{n}.jsonl", encoding="utf8")]
def word_index(tok, e):
    off = tok(HEAD + e, add_special_tokens=False, return_offsets_mapping=True)["offset_mapping"]; W = []; p = len(HEAD); out = []
    for w in e.split(" "): W.append((p, p + len(w))); p += len(w) + 1
    for a, b in off: k = [i for i, (x, y) in enumerate(W) if b > x and a < y and b > a]; out.append(k[0] if k else -1)
    return out
def split(cell, x, t, ix, n):
    last, tk = cell.nasib(x[0], t); w = np.zeros((n, len(last))); hd = np.zeros(len(last))
    for i, c in zip(ix, tk):
        if i < 0: hd += c
        else: w[i] += c
    return cen(last + hd + cell.b), cen(w)
def contributions(tok, name, evs):
    """لكلّ زوج: ((ما عدا الكلمات، الكلمات) لخليّة الصلة، ومثلُه للقطبيّة، والاحتمالُ المشترك)؛ وأقصى خطإٍ في المجموع"""
    z = np.load(f"feat/{name}.npz"); X, T, L = z["X"].astype(np.float64), z["T"], z["L"]; o = 0; R = []; err = 0.
    for x, m, e in zip(X, L, evs):
        t = T[o:o + m].astype(np.float64); o += m; ix = word_index(tok, e); assert len(ix) == m; n = len(e.split(" ")); s = split(Q.sila, x, t, ix, n); q = split(Q.qutb, x, t, ix, n); f = x.reshape(1, -1)
        for c, (r, w) in ((Q.sila, s), (Q.qutb, q)): err = max(err, float(abs(r + w.sum(0) - cen(c.logits(f)[0])).max()))
        R.append((s, q, Q.proba(f)[0]))
    return R, err
if __name__ == "__main__":
    from transformers import AutoTokenizer
    tok = AutoTokenizer.from_pretrained(os.environ.get("C98_JAIS", "/home/claude/models/jais3-0.9b"), trust_remote_code=True); T = r3("pairs_test"); C, err = contributions(tok, "c_pairs_test", [x["ev"] for x in T]); print("أقصى فرقٍ بين مجموع الأنصبة والمنطق (حالاتُ الكلمات محفوظةٌ بـfloat16):", round(err, 4))
    sh = lambda k: float(np.mean([np.abs(c[k][0]).sum() / (np.abs(c[k][0]).sum() + np.abs(c[k][1]).sum()) for c in C])); D = [defaultdict(list) for _ in range(3)]
    for x, (_, (_, w), _) in zip(T, C):
        for u, c in zip(x["ev"].split(" "), w): [D[k][u.strip(".،")].append(c[k]) for k in range(3)]
    dic = {NAMES[k]: [(w, round(float(np.mean(v)), 2), len(v)) for w, v in sorted(((w, v) for w, v in D[k].items() if len(v) >= 8), key=lambda t: -np.mean(t[1]))[:12]] for k in range(3)}; print(json.dumps(dic, ensure_ascii=False)); r = random.Random(9); J_ = []
    for i, (x, (s, q, p)) in enumerate(zip(T, C)):
        k = int(p.argmax()); W = x["ev"].split(" ")
        if k == U or k != x["y"] or len(W) < 4 or not ittihad(x["s"], x["ev"]): continue
        c = s[1][:, 1] - s[1][:, 0] + q[1][:, k]; sw = set(x["s"].split()); ok = [j for j in range(len(W)) if W[j].strip(".") not in sw]
        if len(ok) < 3: continue
        top = max(ok, key=lambda j: c[j]); J_.append((i, k, top, r.choice([j for j in ok if j != top])))
    cut = lambda W, j: " ".join(W[:j] + W[j + 1:]).rstrip(".") + "."; P_ = [(T[i]["span"], T[i]["s"], cut(T[i]["ev"].split(" "), j)) for i, _, t, q in J_ for j in (t, q)]
    if "--run" in sys.argv:
        from istikhraj import run_pairs, Jais, LAY
        run_pairs(Jais(layers=[LAY]), "c_hadhf", P_); X = np.load("feat/c_hadhf.npz")["X"]; pr = Q.proba(X.reshape(len(X), -1).astype(np.float64)); a, b, fa, fb, win = [], [], 0, 0, 0
        for n, (i, k, _, _) in enumerate(J_): p0 = C[i][2][k]; u, v = pr[2 * n], pr[2 * n + 1]; a.append(p0 - u[k]); b.append(p0 - v[k]); fa += u.argmax() != k; fb += v.argmax() != k; win += u[k] < v[k]
        res = dict(n=len(J_), flips_top=int(fa), flips_random=int(fb), mean_drop_top=float(np.mean(a)), mean_drop_random=float(np.mean(b)), top_hurts_more=int(win), max_sum_error=err, share_not_words=dict(sila=sh(0), qutb=sh(1)), dictionary=dic); json.dump(res, open("tafsir.json", "w"), ensure_ascii=False, indent=1); print({k: v for k, v in res.items() if k != "dictionary"})
