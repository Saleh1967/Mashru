# -*- coding: utf-8 -*-
"""تدريبُ خلايا القراءة والحدود على حالات جيس المجمَّد. يقرأ التدريبَ والمعايرةَ وحدهما."""
import json, time, numpy as np, warnings, hashlib; warnings.filterwarnings("ignore")
from sklearn.linear_model import LogisticRegression
from sklearn.preprocessing import StandardScaler
from mushtarak import *
fx = lambda n: np.load(f"feat/{n}.npz")
def flat(n): X = fx(n)["X"]; return X.reshape(len(X), -1).astype(np.float64)
def fitq(X, y, w, C, it=1500):
    sc = StandardScaler().fit(X); m = LogisticRegression(C=C, max_iter=it).fit(sc.transform(X), y, sample_weight=w); return Qari(m.coef_, m.intercept_, sc.mean_, sc.scale_)
acc = lambda q, X, y: float((q.logits(X).argmax(1) == y).mean())
if __name__ == "__main__":
    t0 = time.time(); A, yA = flat("pairs_train"), np.array([x["y"] for x in rd("pairs_train")]); B, yB = flat("nli_train"), np.array([x["y"] for x in rd("nli_train")])
    Cc, yC = flat("pairs_cal"), np.array([x["y"] for x in rd("pairs_cal")]); V, yV = flat("xnli_val"), np.array([x["y"] for x in rd("xnli_val")])
    log = []; best = None
    for lam in (0, .3, 1.):
        X = np.vstack([A, B]) if lam else A; y = np.r_[yA, yB] if lam else yA; w = np.r_[np.ones(len(yA)), np.full(len(yB), lam)] if lam else np.ones(len(yA))
        for C in (1e-3, 1e-2, 1e-1):
            q = fitq(X, y, w, C); a, b = acc(q, Cc, yC), acc(q, V, yV); log.append(dict(lam=lam, C=C, cal=a, xnli_val=b, mean=(a + b) / 2)); print(log[-1], f"{time.time()-t0:.0f}s", flush=True)
            if best is None or log[-1]["mean"] > best[0]: best = (log[-1]["mean"], q, log[-1])
    q = best[1]; p = q.proba(Cc); s = np.sort(1 - p[np.arange(len(yC)), yC]); n = len(s); al = .02; k = int(np.ceil((n + 1) * (1 - al))); qh = float(s[min(k, n) - 1])
    # خلايا الحدود
    T = []; 
    for sp in ("train", "cal"):
        R = rd("rules_" + sp); z = fx("rules_" + sp); T.append((z["X"].astype(np.float64), np.concatenate([gold_tags(r["text"], r["spans"]) for r in R]), z["L"], R))
    bt = None; tl = []
    for C in (1e-3, 1e-2, 1e-1):
        h = fitq(T[0][0], T[0][1], None, C); L = np.log(h.proba(T[1][0]) + 1e-12); o = 0; ok = 0
        for r, m in zip(T[1][3], T[1][2]): ok += names_of(r["text"], viterbi(L[o:o + m])) == [(r["text"][a:z], g) for a, z, g in r["spans"]]; o += m
        tl.append(dict(C=C, cal_exact=ok / len(T[1][3]), word_acc=acc(h, T[1][0], T[1][1]))); print("حدود", tl[-1], flush=True)
        if bt is None or tl[-1]["cal_exact"] > bt[0]: bt = (tl[-1]["cal_exact"], h, tl[-1])
    h = bt[1]
    np.savez("awzan_c98.npz", qW=q.W.astype(np.float32), qb=q.b, qmu=q.mu, qsd=q.sd, qhat=qh, hW=h.W.astype(np.float32), hb=h.b, hmu=h.mu, hsd=h.sd)
    H = hashlib.sha256(open("awzan_c98.npz", "rb").read()).hexdigest()
    json.dump(dict(reader=best[2], reader_grid=log, boundary=bt[2], boundary_grid=tl, qhat=qh, alpha=al, n_cal=n, trained_params=dict(reader=int(q.n()), boundary=int(h.n())), sha256=H, seconds=time.time() - t0), open("tadrib.json", "w"), ensure_ascii=False, indent=1)
    print("مختار", best[2], "| عتبة", round(1 - qh, 4), "| معاملات", q.n(), h.n(), "|", H)
