# -*- coding: utf-8 -*-
"""استخراجُ الجولة الثانية. نصُّ القاعدة يُقرأ مرّتين متتاليتين وتُؤخذ حالاتُ النسخة الثانية: جيس يقرأ من جهةٍ واحدة، فالكلمةُ في النسخة الأولى لا ترى ما بعدها."""
import json, os, sys, numpy as np, time
import istikhraj as I
from istikhraj import Jais, LAY, d, run_pairs, run_whole, case_text, body_hash
r1 = lambda n: [json.loads(l) for l in open(f"maddah/{n}.jsonl", encoding="utf8")]
r2 = lambda n: [json.loads(l) for l in open(f"maddah2/{n}.jsonl", encoding="utf8")]
HD = "القاعدة: "; H2 = "\nالقاعدة نفسها: "
def spans2(J, body):
    pre = HD + body + H2; o = J.tok(pre + body, add_special_tokens=False, return_offsets_mapping=True); W = []; p = len(pre)
    for w in body.split(" "):
        a, z = p, p + len(w); p = z + 1; tk = [i + 1 for i, (x, y) in enumerate(o["offset_mapping"]) if y > a and x < z and y > x]; W.append((min(tk), max(tk) + 1))
    return [J.bos] + o["input_ids"], W
def run_rules2(J, name, texts, B=32):
    if os.path.exists(f"{I.OUT}/{name}.npz"): return
    enc = [spans2(J, x) for x in texts]; order = np.argsort([len(e[0]) for e in enc]); R = [None] * len(enc); t = time.time(); tk = 0
    for b in range(0, len(enc), B):
        ix = order[b:b + B]; H = J.forward([enc[i][0] for i in ix])[LAY]; tk += sum(len(enc[i][0]) for i in ix)
        for k, i in enumerate(ix): R[i] = np.stack([H[k, z - 1].numpy() for _, z in enc[i][1]])
    np.savez(f"{I.OUT}/{name}.npz", X=np.concatenate(R), L=np.array([len(x) for x in R])); print(name, len(enc), f"{tk/(time.time()-t):.0f} رمزًا/ث", flush=True)
# القاعدةُ العامّة لا تذكر الموضوع، فيُذكر في نصّ الرأس المباشر حتّى لا يُحرم ما أُعطيته الشبكة
def case_text2(c): return case_text(dict(c, rule=c["rule"] + (f" والسؤال عن {c['s']}." if c["s"] not in c["rule"] else "")))
pf = lambda R: [(x["span"], x.get("s"), x["ev"]) for x in R]
if __name__ == "__main__":
    J = Jais(layers=[LAY]); stage = sys.argv[1]
    if stage == "tadrib":                 # مادّةُ الجولة الأولى كلُّها (وقد استُهلك اختبارُها) + تدريبُ الثانية ومعايرتُها. لا شيءَ من الاختبار الثاني
        for s in ("train", "cal"): run_rules2(J, "b_rules1_" + s, [x["text"] for x in r1("rules_" + s)])
        for s in ("train", "cal"): run_rules2(J, "b_rules2_" + s, [x["text"] for x in r2("rules_" + s)])
        run_rules2(J, "b_rules1_test", [x["text"] for x in r1("rules_test")]); run_pairs(J, "b_pairs_cal", pf(r2("pairs_cal")), True); run_pairs(J, "b_pairs_train", pf(r2("pairs_train")))
        for s in ("train", "cal"): run_whole(J, "b_whole_" + s, [case_text2(c) for c in r2("cases_" + s)])
        run_rules2(J, "b_caserules_cal", [c["rule"] for c in r2("cases_cal")])
        u = sorted({(n, c["s"], e) for c in r2("cases_cal") for n in c["names"] for e in c["ev"]}); json.dump(u, open("feat/b_casecal_keys.json", "w"), ensure_ascii=False); run_pairs(J, "b_casecal", u, True)
    if stage == "ikhtibar":               # يُستدعى مرّةً بعد ختم التسجيل المسبق الثاني
        run_pairs(J, "b_pairs_test", pf(r2("pairs_test")), True); run_rules2(J, "b_rules2_test", [x["text"] for x in r2("rules_test")]); run_rules2(J, "b_caserules_test", [c["rule"] for c in r2("cases_test")])
        run_whole(J, "b_whole_test", [case_text2(c) for c in r2("cases_test")])
        u = sorted({(n, c["s"], e) for c in r2("cases_test") for n in c["names"] for e in c["ev"]}); json.dump(u, open("feat/b_case_keys.json", "w"), ensure_ascii=False); run_pairs(J, "b_cases", u, True)
        run_rules2(J, "b_sanad_rules", [x["rule"] for x in r1("sanad45")])
        from bina_kharij import NODE
        u = sorted({(n, x["s"], e) for x in r2("qism2") for e in x["ev"] for n in x["names"] + [NODE[k][0] for k in NODE]}); json.dump(u, open("feat/b_qism_keys.json", "w"), ensure_ascii=False); run_pairs(J, "b_qism", u, True)
        lic = sorted({(n, c["s"], e) for c in r2("cases_test") if c["verdict"] == "eligible" for n in c["names"] for e in c["ev"]}); np.random.default_rng(4).shuffle(lic); lic = [tuple(x) for x in lic]; json.dump(lic, open("feat/b_radd_keys.json", "w"), ensure_ascii=False); run_pairs(J, "b_radd", lic, B=17)
