# -*- coding: utf-8 -*-
"""بعد تدريب الجولة الثانية: الحدودُ كما قُرئت من نصّ القاعدة، ثمّ حالاتُ ما استجدّ من الأزواج. الوسيطُ cal أو test."""
import json, sys, numpy as np
from mushtarak import *
from tadrib_b import r2, fx
Z = np.load("awzan_c98b.npz"); H = Hudud.load(Z); SP = sys.argv[1:]
def tags(name, texts): z = fx(name); return H.read(texts, z["X"].astype(np.float64), z["L"])
pred = {s: tags("b_caserules_" + s, [c["rule"] for c in r2("cases_" + s)]) for s in SP}
if "test" in SP: pred["sanad"] = tags("b_sanad_rules", [x["rule"] for x in rd("sanad45")])
json.dump(pred, open("feat/b_pred_names.json", "w"), ensure_ascii=False)
KEY = {"cal": "b_casecal_keys", "test": "b_case_keys"}; have = {tuple(x) for s in SP for x in json.load(open(f"feat/{KEY[s]}.json"))}
need = sorted({(n, c["s"], e) for s in SP for c, R in zip(r2("cases_" + s), pred[s]) for n, _ in R for e in c["ev"]} - have); print("أزواجٌ مستجدّة:", len(need), flush=True)
import os
for f in ("b_cases2", "b_sanad"):
    if os.path.exists(f"feat/{f}.npz"): os.remove(f"feat/{f}.npz")
sk = sorted({(n, None, e) for x, R in zip(rd("sanad45"), pred["sanad"]) for n, _ in R for e in x["ev"]}, key=str) if "sanad" in pred else []
if need or sk:
    from istikhraj import run_pairs, Jais, LAY
    J = Jais(layers=[LAY])
    if need: json.dump(need, open("feat/b_case2_keys.json", "w"), ensure_ascii=False); run_pairs(J, "b_cases2", need, True)
    if sk: json.dump(sk, open("feat/b_sanad_keys.json", "w"), ensure_ascii=False); run_pairs(J, "b_sanad", sk, True)
