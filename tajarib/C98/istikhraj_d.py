# -*- coding: utf-8 -*-
"""استخراجُ الاختبار الثالث من الطبقة نفسِها، ثمّ الحدودُ كما قُرئت، ثمّ ما استجدّ من الأزواج."""
import json, numpy as np
from istikhraj_b import *
from mushtarak import Hudud
r3 = lambda n: [json.loads(l) for l in open(f"maddah3/{n}.jsonl", encoding="utf8")]
J = Jais(layers=[LAY]); C = r3("cases_test"); run_pairs(J, "c_pairs_test", pf(r3("pairs_test")), True); run_rules2(J, "c_rules_test", [x["text"] for x in r3("rules_test")]); run_rules2(J, "c_caserules_test", [c["rule"] for c in C]); run_whole(J, "c_whole_test", [case_text2(c) for c in C])
u = sorted({(n, c["s"], e) for c in C for n in c["names"] for e in c["ev"]}); json.dump(u, open("feat/c_case_keys.json", "w"), ensure_ascii=False); run_pairs(J, "c_cases", u, True)
z = np.load("feat/c_caserules_test.npz"); H = Hudud.load(np.load("awzan_c98c.npz")); pred = H.read([c["rule"] for c in C], z["X"].astype(np.float64), z["L"]); json.dump(dict(test=pred), open("feat/c_pred_names.json", "w"), ensure_ascii=False)
need = sorted({(n, c["s"], e) for c, R in zip(C, pred) for n, _ in R for e in c["ev"]} - set(u)); print("أزواجٌ مستجدّة:", len(need), flush=True)
if need: json.dump(need, open("feat/c_case2_keys.json", "w"), ensure_ascii=False); run_pairs(J, "c_cases2", need, True)
print("تمّ", flush=True)
