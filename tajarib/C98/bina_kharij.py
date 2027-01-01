# -*- coding: utf-8 -*-
"""الموادُّ الأخرى: مراجعُ لم يكتبها البنّاء (XNLI-ar، وسند 116 من nabt)، ومهمّةُ القسم على جدول Mashru (Tayin/Wiratha)."""
import json, os, random, hashlib, re
import pandas as pd
from bina_maddah import dump, OUT
from tawlid import P, N, U, judge
D = os.environ.get("C98_HF", "/home/claude/data/hf/")
LAB = {0: P, 2: N, 1: U}      # entailment / contradiction / neutral

def nli():
    def pick(p, per, seed, mp=230, mh=140):
        d = pd.read_parquet(D + p)[["premise", "hypothesis", "label"]]; d = d[(d.premise.str.len() < mp) & (d.hypothesis.str.len() < mh) & (d.premise.str.len() > 8)]
        return pd.concat([d[d.label == k].sample(per, random_state=seed) for k in (0, 1, 2)])
    tr = [(x, "ar_mnli") for x in pick("ar_mnli.parquet", 1000, 20261229).itertuples()] + [(x, "ar_fever") for x in pick("ar_fever.parquet", 600, 20261229).itertuples()]
    f = lambda x, src, i: dict(id=f"{src}-{i}", span=x.hypothesis.strip(), ev=x.premise.strip(), y=LAB[int(x.label)], src=src)
    tr = [f(x, s, i) for i, (x, s) in enumerate(tr)]
    va = [f(x, "xnli_val", i) for i, x in enumerate(pick("xnli_ar_validation.parquet", 200, 7).itertuples())]
    te = [f(x, "xnli_test", i) for i, x in enumerate(pd.read_parquet(D + "xnli_ar_test.parquet").itertuples())]
    return tr, va, te

def sanad():
    L = {"SUFFICIENT": "eligible", "INCOMPLETE": "missing", "BLOCKED": "blocked"}; rows = []
    for i, x in enumerate(json.load(open(os.environ.get("C98_SANAD", "/home/claude/data/nabt/fresh_sanad.json"), encoding="utf8"))):
        a, b = x["text"].split("،", 1); b = b.strip(); b = b[1:] if b.startswith("و") else b
        rows.append(dict(id=f"{x['group']}-{i}", group=x["group"], rule=a.strip() + ".", ev=[b], verdict=L[x["label"]]))
    return rows

# ---- القسم: المطلوبُ من Madlul.NaqsWiratha.matlub، والوراثةُ من Madlul.Wiratha.shajara ----
PROP = {"taghadhdhi": "يتغذى", "numuw": "ينمو", "mawt": "يموت", "intiqal": "ينتقل من مكانه", "aql": "يعقل"}
MATLUB = {"jamad": dict(taghadhdhi=-1, numuw=-1, intiqal=-1), "nabat": dict(taghadhdhi=1, numuw=1, mawt=1, intiqal=-1),
          "hayawan": dict(taghadhdhi=1, numuw=1, mawt=1, intiqal=1, aql=-1), "insan": dict(taghadhdhi=1, numuw=1, mawt=1, intiqal=1, aql=1)}
NODE = {"hayy": ("كائن حي", ["taghadhdhi", "numuw", "mawt"]), "hayawanJins": ("من جنس الحيوان", ["taghadhdhi", "numuw", "mawt", "intiqal"])}
SAY = {("taghadhdhi", P): ["يتغذى {s} كل يوم", "يأخذ {s} غذاءه مما حوله"], ("taghadhdhi", N): ["لا يتغذى {s} بشيء", "{s} مستغن عن كل غذاء"],
       ("numuw", P): ["ينمو {s} مع الأيام", "يكبر {s} شيئا فشيئا"], ("numuw", N): ["لا ينمو {s} أبدا", "حجم {s} ثابت على حاله"],
       ("mawt", P): ["يموت {s} بعد حين", "عمر {s} ينتهي كما تنتهي الأعمار"], ("mawt", N): ["لا يموت {s}"],
       ("intiqal", P): ["ينتقل {s} من مكان إلى مكان", "يسير {s} في الأرض"], ("intiqal", N): ["لا ينتقل {s} من مكانه", "{s} ثابت في موضعه"],
       ("aql", P): ["يعقل {s} ما يقال له", "يفكر {s} ويحسب ويتكلم"], ("aql", N): ["لا يعقل {s} شيئا", "{s} محروم من العقل"],
       ("hayy", P): ["{s} كائن حي"], ("hayawanJins", P): ["{s} من جنس الحيوان"]}
BEINGS = ["الزرقوم", "الكندس", "السمهان", "البرقون", "الشنفار", "الطرموح", "القلموس", "الهندار", "المرجوف", "الدلهوس", "العنشوم", "الخيطال"]
def genus():
    r = random.Random(20261229 + 77); rows = []; Q = {"jamad": "جمادا", "nabat": "نباتا", "hayawan": "حيوانا", "insan": "إنسانا"}
    for bi, s in enumerate(BEINGS):
        for qi, q in enumerate(MATLUB):
            req = MATLUB[q]; st = ["full", "cut", "unknown", "refute"][(bi + qi) % 4]; node = {"nabat": "hayy", "hayawan": "hayawanJins", "insan": "hayawanJins"}.get(q)
            use = node if node and r.random() < .7 else None; inh = NODE[use][1] if use else []; E = []
            def say(k, v): E.append((r.choice(SAY[k, v]).format(s=s) + ".", k, v))
            if use: say(use, P)
            for k, g in req.items():
                if k not in inh: say(k, P if g > 0 else N)
            if st == "cut": E.pop(r.randrange(len(E)))                     # القطع: سحبُ شاهدٍ واحد، وقد يكون صاحبَ خواصَّ عدّة
            elif st == "unknown":
                j = r.randrange(len(E)); t, k, v = E[j]; nm = NODE[k][0] if k in NODE else PROP[k]
                E[j] = ((f"لا يعرف أحد هل {s} {nm}" if k in NODE else f"لا يعرف أحد هل {nm} {s}") + ".", k, U)
            elif st == "refute":
                k = r.choice(list(req)); g = req[k]; E = [x for x in E if x[1] != k]; use2 = [x for x in E if x[1] in NODE and k in NODE[x[1]][1]]
                for x in use2: E.remove(x)
                for k2 in (NODE[use2[0][1]][1] if use2 else []):
                    if k2 != k and k2 in req: say(k2, P if req[k2] > 0 else N)
                say(k, N if g > 0 else P) if (k, N if g > 0 else P) in SAY else None
            r.shuffle(E); keys = list(req)
            cells = [[(v if k == p else (P if k in NODE and p in NODE[k][1] and v == P else U)) for _, k, v in E] for p in keys]
            v, mis, rej, conf = judge([req[p] for p in keys], cells)
            rows.append(dict(id=f"{s}-{q}", s=s, q=q, query=f"أيكون {s} {Q[q]}؟", state=st, props=keys, names=[PROP[p] for p in keys], signs=[req[p] for p in keys], ev=[x[0] for x in E], cells=cells, verdict=v, missing=mis, rejected=rej, conflict=conf))
    return rows

if __name__ == "__main__":
    from collections import Counter
    M = json.load(open(f"{OUT}/manifest.json", encoding="utf8")); tr, va, te = nli()
    M["files"]["nli_train"] = dump("nli_train", tr); M["files"]["xnli_val"] = dump("xnli_val", va); M["files"]["xnli_test"] = dump("xnli_test", te)
    s = sanad(); M["files"]["sanad45"] = dump("sanad45", s); print(Counter(x["verdict"] for x in s))
    g = genus(); M["files"]["qism48"] = dump("qism48", g); print(Counter(x["verdict"] for x in g), Counter((x["state"], x["verdict"]) for x in g))
    M["sources"] = dict(xnli="facebook/xnli@b8dd5d7af51114dbda02c0e3f6133f332186418e", ml26="MoritzLaurer/multilingual-NLI-26lang-2mil7@510a233972a0d7ff0f767d82f46e046832c10538", sanad="sonaiso/nabt@e162e41:integrations/fiber116/slge/fresh_sanad.json", c0="JAIS_SLGE3_C0 data (05be96e0…, 03fa9975…)", mashru="Saleh1967/Mashru@628f54c: Madlul/NaqsWiratha.lean, Madlul/Wiratha.lean, Nabt/PropertyEvidence.lean")
    json.dump(M, open(f"{OUT}/manifest.json", "w", encoding="utf8"), ensure_ascii=False, indent=1)
    for x in g[:7]: print(x["query"], x["ev"], "=>", x["verdict"], [x["names"][i] for i in x["missing"]], [x["names"][i] for i in x["rejected"]])
    for x in s[:4]: print(x)
