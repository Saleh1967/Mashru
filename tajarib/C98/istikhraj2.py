# -*- coding: utf-8 -*-
"""بعد تدريب قارئ الحدود: خلايا المطلوبات كما قُرئت من النصّ الخامّ، وإعادةُ قراءةٍ بترتيبٍ ودُفعاتٍ أخرى للسحب والردّ."""
import json, numpy as np, random, time
from mushtarak import *
from istikhraj import *
Z = np.load("awzan_c98.npz"); H = Qari(Z["hW"], Z["hb"], Z["hmu"], Z["hsd"])
def tags(name, texts):
    z = np.load(f"feat/{name}.npz"); L = np.log(H.proba(z["X"].astype(np.float64)) + 1e-12); o = 0; R = []
    for t, m in zip(texts, z["L"]): R.append(names_of(t, viterbi(L[o:o + m]))); o += m
    return R
if __name__ == "__main__":
    pred = {s: tags("caserules_" + s, [c["rule"] for c in rd("cases_" + s)]) for s in ("cal", "test")}; pred["sanad"] = tags("sanad_rules", [x["rule"] for x in rd("sanad45")])
    json.dump(pred, open("feat/pred_names.json", "w"), ensure_ascii=False)
    have = {tuple(x) for x in json.load(open("feat/case_keys.json"))}
    need = sorted({(n, c["s"], e) for s in ("cal", "test") for c, R in zip(rd("cases_" + s), pred[s]) for n, _ in R for e in c["ev"]} - have)
    json.dump(need, open("feat/case2_keys.json", "w"), ensure_ascii=False)
    sk = sorted({(n, None, e) for x, R in zip(rd("sanad45"), pred["sanad"]) for n, _ in R for e in x["ev"]}, key=str); json.dump(sk, open("feat/sanad_keys.json", "w"), ensure_ascii=False)
    J = Jais(layers=[LAY]); print("مطلوباتٌ مقروءةٌ جديدة:", len(need), "| سند:", len(sk), flush=True)
    if need: run_pairs(J, "cases2", need, True)
    run_pairs(J, "sanad", sk, True)
    # الردّ: قراءةٌ ثانيةٌ لكلّ خلايا القضايا المرخَّصة في الاختبار، بترتيبٍ عشوائيٍّ ودفعةٍ من 17
    lic = sorted({(n, c["s"], e) for c in rd("cases_test") if c["verdict"] == "eligible" for n in c["names"] for e in c["ev"]}); r = random.Random(4); r.shuffle(lic); json.dump(lic, open("feat/radd_keys.json", "w"), ensure_ascii=False)
    X = np.zeros((len(lic), 2, d), np.float32); enc = [J.encode_segments(ptext(*p)) for p in lic]
    for b in range(0, len(lic), 17):
        ix = range(b, min(b + 17, len(lic))); hs = J.forward([enc[i][0] for i in ix])[LAY]
        for k, i in enumerate(ix): n = len(enc[i][0]); a, z = enc[i][1][1]; X[i, 0] = hs[k, n - 1].numpy(); X[i, 1] = hs[k, a:z].mean(0).numpy()
    np.savez("feat/radd.npz", X=X); print("radd", len(lic), flush=True)
