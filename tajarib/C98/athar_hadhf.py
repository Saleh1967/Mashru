# -*- coding: utf-8 -*-
"""أثرُ حذف كلّ كلمة: يُعاد سؤالُ جيس عن الشاهد ناقصًا كلمةً واحدة، ويُسجَّل ما صارت إليه القراءة. هذا تعليلٌ بالفعل لا بالمحاسبة؛ أُضيف لأنّ أنصبةَ الكلمات الخطّيّة سقطت في امتحان الحذف (tafsir.json)."""
import json, os, numpy as np
from mushtarak import *
from istikhraj import run_pairs, Jais, LAY
Q = Qiraa2.load(np.load("awzan_c98c.npz")); C = [json.loads(l) for l in open("maddah3/cases_test.jsonl", encoding="utf8")]; PR = json.load(open("feat/c_pred_names.json"))["test"]; D = {}
for k, f in (("c_case_keys", "c_cases"), ("c_case2_keys", "c_cases2")): X = np.load(f"feat/{f}.npz")["X"]; X = X.reshape(len(X), -1).astype(np.float64); m, _ = Q.parts(X); D.update({tuple(x): (p, a) for x, p, a in zip(json.load(open(f"feat/{k}.json")), Q.proba(X), m)})
need = sorted({(n, c["s"], e) for c, R in zip(C, PR) for n, _ in R for e in c["ev"] if ittihad(c["s"], e) and (D[(n, c["s"], e)][0].argmax() != U or D[(n, c["s"], e)][1] >= .5)})
cut = lambda W, j: " ".join(W[:j] + W[j + 1:]).rstrip(".؟ ") + ("؟" if W[-1].endswith("؟") else ".")
P_ = []; ix = []
for k in need:
    W = k[2].split(" "); sw = set(k[1].split())
    for j in range(len(W)):
        if W[j].strip(".؟") in sw: continue                      # اسمُ الموضوع محكومٌ بالحساب، فلا يُحذف
        ix.append((k, j)); P_.append((k[0], k[1], cut(W, j)))
print("خلايا محسومة أو في المطلوب:", len(need), "| قراءاتٌ بعد الحذف:", len(P_), flush=True); run_pairs(Jais(layers=[LAY]), "c_athar", P_); X = np.load("feat/c_athar.npz")["X"]; X = X.reshape(len(X), -1).astype(np.float64); p = Q.proba(X); m, _ = Q.parts(X); out = {}
for (k, j), q, a in zip(ix, p, m): out.setdefault(json.dumps(k, ensure_ascii=False), {})[j] = [round(float(v), 3) for v in q] + [round(float(a), 3)]
json.dump(out, open("feat/athar.json", "w"), ensure_ascii=False); print("تمّ", len(out), flush=True)
