# -*- coding: utf-8 -*-
"""مادّةُ الاختبار الثالث (C98c): ستّةَ عشر إطارًا جديدًا (atur4)، وقوالبُ قواعدَ وشواهدَ لم تَرد في الجولتين. لا تدريبَ هنا: تدريبُ الثالثة هو مادّةُ الأولى والثانية كلُّها وقد استُهلكت.
يُستبعد قالبا «كلُّ من…» و«إلّا من…»: ذيلُ جملة الحكم فيهما يصحّ ردُّه إلى المطلوب («لا يقيد إلا من أمضى سنة تدريب في نقابة المهندسين»)، فالمرجعُ الذي كتبتُه لهما في الثانية ملتبسٌ لا يحسمه النصّ."""
import json, os, random, hashlib
import tawlid2 as T2, bina2 as B2
from tawlid2 import P, N, U
from atur4 import F3
SEED3 = 20270101; OUT = os.environ.get("C98C_MADDAH", "maddah3"); os.makedirs(OUT, exist_ok=True)
C3 = [("K22", "العبرة في {Gm} ب", "gen", 0, ""), ("K23", "{Gm} رهن ", "gen", 0, ""), ("K24", "{Gneg} إلا بعد ", "gen", 1, ""), ("K25", "إنما {G} ب", "gen", 0, ""), ("K26", "يكفي {LGm} ", "nom", 0, "")]
B3 = [("B15", " ويفسد ذلك ", "nom"), ("B16", " ولا عبرة بذلك إن ", "past")]; T2.SEP.update({"B15", "B16"})
E3 = {P: [("a17", "شهد الشهود أن {svo}"), ("a18", "المحضر صريح في أن {svo}"), ("a19", "لا شك أن {svo}")], N: [("d18", "المحضر صريح في أن {nsvo}"), ("d19", "وهم من ظن أن {svo}"), ("d20", "لم يحدث أن {svo}")],
      U: [("u18", "تضاربت الروايات في {mas}"), ("u19", "نقل عن مجهول أن {svo}"), ("u20", "الملف الذي فيه خبر {mas} مفقود"), ("u21", "هل {hal}؟ لا جواب بعد")]}
B2.FR.update({x["id"]: x for x in F3}); B2.SP["test"] = [x["id"] for x in F3]; B2.NEW["test"] = (C3, B3, E3)
B2.KA = [k for k in T2.C_TR + T2.C_HO if k[0] not in T2.AMM]; B2.BA = [b for b in T2.B_TR + T2.B_HO if b[0] not in T2.AMB]; B2.EA = {v: T2.E_TR[v] + T2.E_HO[v] for v in (P, N, U)}; B2.EC = E3
def dump(name, rows): b = "".join(json.dumps(x, ensure_ascii=False, sort_keys=True) + "\n" for x in rows).encode("utf8"); open(f"{OUT}/{name}.jsonl", "wb").write(b); h = hashlib.sha256(b).hexdigest(); print(f"{name:12s}{len(rows):5d}  {h[:16]}"); return dict(rows=len(rows), sha256=h)
if __name__ == "__main__":
    from collections import Counter
    M = dict(seed=SEED3, frames=B2.SP["test"], test_only=[x[0] for L in (C3, B3, E3[P], E3[N], E3[U]) for x in L], files={}); p = B2.pairs("test", random.Random(SEED3)); M["files"]["pairs_test"] = dump("pairs_test", p); print("  ", Counter("PNU"[x["y"]] for x in p), Counter(x["kind"] for x in p))
    M["files"]["rules_test"] = dump("rules_test", B2.rules("test", random.Random(SEED3 + 1), 1)); c = B2.cases("test", 15, random.Random(SEED3 + 2)); M["files"]["cases_test"] = dump("cases_test", c); print("  ", Counter(x["verdict"] for x in c), Counter(x["ho"] for x in c)); json.dump(M, open(f"{OUT}/manifest.json", "w", encoding="utf8"), ensure_ascii=False, indent=1)
    # فحصُ العربيّة على إطارٍ قديمٍ لا على إطارات الاختبار
    from atur import F; r = random.Random(0)
    for k in C3: print(T2.rule(F[1], "سامي", T2.reqs_of(F[1]), k, r.choice(B3))[0])
    for v in (P, N, U): print([T2.ev(F[1]["c"][0], "سامي", t, False) for _, t in E3[v]])
