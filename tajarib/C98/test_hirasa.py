# -*- coding: utf-8 -*-
"""الحراسةُ بالمجموعات في بايثون = جدولُ Lean صفًّا صفًّا، = تعدادٌ مستقلٌّ لكلّ الإكمالات؛ وثلاثُ طفراتٍ يجب أن تُقتل."""
import mushtarak as M, random
from itertools import product
J = open("lean/jadwal_hirasa.txt").read().split(); V = {"conflict": "C", "blocked": "R", "missing": "P", "eligible": "L"}
SETS = [[k for k in range(3) if (m >> k) & 1] for m in range(1, 8)]
def rows(f):
    for n, m in [(1, 1), (1, 2), (1, 3), (2, 1), (2, 2), (3, 1)]:
        for s in range(2 ** n):
            sg = [1 if (s >> i) & 1 else -1 for i in range(n)]
            for c in range(7 ** (n * m)):
                v, D = f(sg, [[SETS[(c // 7 ** (i * m + j)) % 7] for j in range(m)] for i in range(n)]); yield "-" if v is None else V[v] + "".join("1" if i in D else "0" for i in range(n))
diff = lambda f: sum(a != b for a, b in zip(rows(f), J))
d = diff(M.hirasa); print("صفوف", len(J), "خلاف", d); assert d == 0 and len(list(rows(M.hirasa))) == len(J)
# شاهدٌ مستقلّ: عدُّ الإكمالات كلِّها بدالّة الحكم لا بدالّة الحراسة
r = random.Random(0); bad = 0
for _ in range(4000):
    n, m = r.randint(1, 3), r.randint(1, 3); sg = [r.choice([1, -1]) for _ in range(n)]; S = [[r.choice(SETS) for _ in range(m)] for _ in range(n)]; out = set()
    for f in product(*[x for row in S for x in row]): v, mis, _, _ = M.judge(sg, [list(f[i * m:(i + 1) * m]) for i in range(n)]); out.add((v, tuple(mis) if v == "missing" else ()))
    bad += (out.pop() if len(out) == 1 else (None, ())) != M.hirasa(sg, S)
print("تعدادٌ مستقلّ: 4000 حالة، خلاف", bad); assert bad == 0
def H1(s, S): return M.hirasa(s, [[x if len(x) == 1 else [M.U] for x in r] for r in S])          # ما لم يُحسم يُعدّ «لم يبتّ»
def H2(s, S): return M.hirasa(s, [[x[:1] for x in r] for r in S])                                  # تُؤخذ أوّلُ قيمةٍ في المجموعة
def H3(s, S): v, D = M.hirasa([1] * len(s), S); return v, D                                        # إهمالُ الإشارة
for f in (H1, H2, H3): k = diff(f); print(f.__name__, "مقتولة" if k else "نجت!", k); assert k
