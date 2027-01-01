# -*- coding: utf-8 -*-
"""تدريبُ الجولة الثالثة: شيفرةُ الثانية نفسُها، وزِيد في مادّتها اختبارُ الثانية بعد أن استُهلك (1533 زوجًا، و400 قاعدة إلّا الملتبس). لا تغييرَ في الصورة ولا في معيار الاختيار."""
import json, time, hashlib, numpy as np, warnings; warnings.filterwarnings("ignore")
from mushtarak import *
from tadrib_b import *
def multabis(r):
    """«كلُّ من…» و«إلّا من…»: ذيلُ جملة الحكم قد يُردّ إلى المطلوب؛ لا يُدرَّب عليهما من مادّة الثانية"""
    return r["kt"] in ("K20", "K21")
def take(R, z):
    k = np.repeat([not multabis(r) for r in R], z["L"]); return [r for r in R if not multabis(r)], z["X"][k]
if __name__ == "__main__":
    t0 = time.time(); S = rd("pairs_train") + rd("pairs_test") + r2("pairs_train") + r2("akhbar_train") + r2("pairs_test"); A = np.vstack([flat(n) for n in ("pairs_train", "pairs_test", "b_pairs_train", "akhbar", "b_pairs_test")]); yA = Y(S); kd = np.array([x["kind"] for x in S]); own = ~np.isin(kd, list(OTH)); sub = kd != "other_subj"
    kc, FC = keys("c0_keys"), flat("c0"); fc = dict(zip(kc, FC)); c0 = c0_pairs(); CX = np.array([fc[k] for k in c0]); Cy = np.array([v[0] for v in c0.values()]); Co = np.array([v[1] for v in c0.values()]); B, yB = flat("nli_train"), Y(rd("nli_train"))
    K = rd("pairs_cal") + r2("pairs_cal"); XC = np.vstack([flat("pairs_cal"), flat("b_pairs_cal")]); yC = Y(K); g = np.array([ittihad(x["s"], x["ev"]) for x in K]); V, yV = flat("xnli_val"), Y(rd("xnli_val"))
    CS = [(rd("cases_cal"), keys("case_keys"), flat("cases")), (r2("cases_cal"), keys("b_casecal_keys"), flat("b_casecal"))]; QQ, kq, FQ = rd("qism48"), keys("qism_keys"), flat("qism"); w3 = lambda n: np.full(n, 3.)
    MS = {C: fit(np.vstack([A[sub], CX]), np.r_[own[sub], Co].astype(int), np.r_[np.ones(sub.sum()), w3(len(Co))], C) for C in (1e-3, 1e-2, 1e-1)}; po = own & sub; QS = {}
    for lam in (0, .1, .3, 1.):
        for C in (1e-3, 1e-2, 1e-1):
            X, y, w = [A[po], CX[Co]], [yA[po], Cy[Co]], [np.ones(po.sum()), w3(Co.sum())]
            if lam: X.append(B); y.append(yB); w.append(np.full(len(yB), lam))
            QS[lam, C] = fit(np.vstack(X), np.concatenate(y), np.concatenate(w), C)
    print(f"{len(MS)+len(QS)} خليّةً مدرَّبة في {time.time()-t0:.0f} ث", flush=True); log = []; best = None; ev = lambda cell, X: cell.proba(X)
    pm = {C: [ev(m, X)[:, 1] for X in (XC, CS[0][2], CS[1][2], FQ)] for C, m in MS.items()}; pq = {k: [ev(q, X) for X in (XC, CS[0][2], CS[1][2], FQ, V)] for k, q in QS.items()}; jn = lambda m, p: np.stack([m * p[:, 0], m * p[:, 1], 1 - m + m * p[:, 2]], 1)
    for Cm in MS:
        for (lam, C) in QS:
            a = jn(pm[Cm][0], pq[lam, C][0]).argmax(1); a[~g] = U; r = dict(Cm=Cm, lam=lam, C=C, pairs=float((a == yC).mean()), xnli=float((pq[lam, C][4].argmax(1) == yV).mean()))
            r["cases"] = float(np.mean(case_ok(dict(zip(CS[0][1], jn(pm[Cm][1], pq[lam, C][1]))), CS[0][0]) + case_ok(dict(zip(CS[1][1], jn(pm[Cm][2], pq[lam, C][2]))), CS[1][0]))); D = dict(zip(kq, jn(pm[Cm][3], pq[lam, C][3]))); r["qism1"] = float(np.mean([exact(c, qism_cells(D, c)) for c in QQ]))
            r["mean"] = (r["pairs"] + r["xnli"] + r["cases"] + r["qism1"]) / 4; log.append(r)
            if best is None or r["mean"] > best["mean"]: best = r
    for r in sorted(log, key=lambda r: -r["mean"])[:6]: print({k: round(v, 4) for k, v in r.items()}, flush=True)
    m, q = MS[best["Cm"]], QS[best["lam"], best["C"]]; R = Qiraa2(m, q); p = R.proba(XC); s = np.sort(1 - p[np.arange(len(yC)), yC][g]); n = len(s); al = .02; qh = float(s[min(int(np.ceil((n + 1) * (1 - al))), n) - 1])
    (Ra, Xa), (Rb, Xb) = take(r2("rules_test"), fx("b_rules2_test")), take([dict(c, text=c["rule"]) for c in r2("cases_test")], fx("b_caserules_test")); RT = rd("rules_train") + rd("rules_test") + r2("rules_train") + Ra + Rb; XT = np.concatenate([fx("b_rules1_train")["X"], fx("b_rules1_test")["X"], fx("b_rules2_train")["X"], Xa, Xb]).astype(np.float64); yT = np.concatenate([gold_tags(r["text"], r["spans"]) for r in RT]); RC = [rd("rules_cal"), r2("rules_cal")]; ZC = [fx("b_rules1_cal"), fx("b_rules2_cal")]; bt = None; tl = []
    ix, lb = harf_labels(RT); hf = fit(XT[ix], lb, None, 1e-2)
    for C in (1e-3, 1e-2, 1e-1):
        h = Hudud(fit(XT, yT, None, C), hf); r = [rule_exact(h, a_, b_) for a_, b_ in zip(RC, ZC)]; ok = np.concatenate(r); tl.append(dict(C=C, exact_r1=float(r[0].mean()), exact_r2=float(r[1].mean()), exact=float(ok.mean()))); print("حدود", tl[-1], flush=True)
        if bt is None or ok.mean() > bt[0]: bt = (ok.mean(), h, tl[-1])
    H2 = bt[1]; h, hf = H2.wasm, H2.harf
    np.savez("awzan_c98c.npz", mW=m.W.astype(np.float32), mb=m.b, mmu=m.mu, msd=m.sd, qW=q.W.astype(np.float32), qb=q.b, qmu=q.mu, qsd=q.sd, qhat=qh, hW=h.W.astype(np.float32), hb=h.b, hmu=h.mu, hsd=h.sd, jW=hf.W.astype(np.float32), jb=hf.b, jmu=hf.mu, jsd=hf.sd); H = hashlib.sha256(open("awzan_c98c.npz", "rb").read()).hexdigest()
    json.dump(dict(chosen=best, grid=log, qhat=qh, alpha=al, n_cal=n, boundary=bt[2], boundary_grid=tl, n_train=dict(pairs=int(sub.sum()), polarity_pairs=int(po.sum()), c0_pairs=len(c0), nli=len(yB), rules=len(RT), words=len(yT)), trained_params=dict(sila=int(m.n()), qutb=int(q.n()), hudud=int(h.n()), harf=int(hf.n())), sha256=H, seconds=time.time() - t0), open("tadrib_c.json", "w"), ensure_ascii=False, indent=1)
    print("مختار", {k: round(v, 4) for k, v in best.items()}, "| عتبةُ المجموعة", round(1 - qh, 4), "| حدود", bt[2], "| معاملات", m.n(), q.n(), h.n(), hf.n(), H)
