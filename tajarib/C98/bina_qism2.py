# -*- coding: utf-8 -*-
"""القسمُ مرّةً ثانية على جدول Mashru نفسِه (Madlul.NaqsWiratha.matlub، وMadlul.Wiratha.shajara): اثنا عشر اسمًا مخترَعًا آخر، وعباراتٌ أخرى كلُّها. لا شيءَ من بابه في التدريب."""
import json, random, sys
import bina_kharij as K
from bina2 import dump
from tawlid import P, N, U, judge
SAY = {("taghadhdhi", P): ["يأكل {s} ويشرب", "يمتص {s} قوته من الأرض"], ("taghadhdhi", N): ["{s} لا يأكل ولا يشرب", "ما عرف {s} طعاما قط"],
       ("numuw", P): ["يزداد {s} طولا كل سنة", "كان {s} صغيرا فكبر"], ("numuw", N): ["{s} لا يكبر", "بقي {s} على حجمه ألف سنة"],
       ("mawt", P): ["سيموت {s} يوما", "ل{s} أجل ينتهي إليه"], ("mawt", N): ["{s} لا يموت"],
       ("intiqal", P): ["يمشي {s} حيث يشاء", "رحل {s} إلى واد آخر"], ("intiqal", N): ["{s} لا يبرح مكانه", "يبقى {s} حيث وضع"],
       ("aql", P): ["يستدل {s} ويتدبر ويحسب", "{s} عاقل"], ("aql", N): ["{s} لا يعقل", "{s} بلا عقل"],
       ("hayy", P): ["{s} من الكائنات الحية"], ("hayawanJins", P): ["{s} نوع من أنواع الحيوان"]}
B = ["الصنطور", "البرغوال", "الكندلوس", "الجلحوم", "الفرناط", "الدعبور", "الشمهور", "الزنبال", "القرطوس", "الهبنون", "العرقاص", "الطنجوم"]
def genus(seed=20261231):
    r = random.Random(seed); rows = []; Q = {"jamad": "جمادا", "nabat": "نباتا", "hayawan": "حيوانا", "insan": "إنسانا"}; NODE, PROP, MAT = K.NODE, K.PROP, K.MATLUB
    for bi, s in enumerate(B):
        for qi, q in enumerate(MAT):
            req = MAT[q]; st = ["full", "cut", "unknown", "refute"][(bi + qi) % 4]; node = {"nabat": "hayy", "hayawan": "hayawanJins", "insan": "hayawanJins"}.get(q); use = node if node and r.random() < .7 else None; inh = NODE[use][1] if use else []; E = []
            say = lambda k, v: E.append((r.choice(SAY[k, v]).format(s=s) + ".", k, v))
            if use: say(use, P)
            for k, g in req.items():
                if k not in inh: say(k, P if g > 0 else N)
            if st == "cut": E.pop(r.randrange(len(E)))
            elif st == "unknown":
                j = r.randrange(len(E)); t, k, v = E[j]; nm = NODE[k][0] if k in NODE else PROP[k]; E[j] = ((f"لم يتبين هل {s} {nm}" if k in NODE else f"لم يتبين هل {nm} {s}") + ".", k, U)
            elif st == "refute":
                k = r.choice(list(req)); g = req[k]; E = [x for x in E if x[1] != k]; u2 = [x for x in E if x[1] in NODE and k in NODE[x[1]][1]]
                for x in u2: E.remove(x)
                for k2 in (NODE[u2[0][1]][1] if u2 else []):
                    if k2 != k and k2 in req: say(k2, P if req[k2] > 0 else N)
                say(k, N if g > 0 else P)
            r.shuffle(E); keys = list(req); cells = [[(v if k == p else (P if k in NODE and p in NODE[k][1] and v == P else U)) for _, k, v in E] for p in keys]; v, mis, rej, conf = judge([req[p] for p in keys], cells)
            rows.append(dict(id=f"{s}-{q}", s=s, q=q, query=f"أيكون {s} {Q[q]}؟", state=st, props=keys, names=[PROP[p] for p in keys], signs=[req[p] for p in keys], ev=[x[0] for x in E], cells=cells, verdict=v, missing=mis, rejected=rej, conflict=conf))
    return rows
if __name__ == "__main__":
    from collections import Counter
    g = genus(); M = json.load(open("maddah2/manifest.json", encoding="utf8")); M["files"]["qism2"] = dump("qism2", g); json.dump(M, open("maddah2/manifest.json", "w", encoding="utf8"), ensure_ascii=False, indent=1); print(Counter(x["verdict"] for x in g), Counter((x["state"], x["verdict"]) for x in g))
