# -*- coding: utf-8 -*-
"""الطبقةُ المحسوبة في بايثون = الجدولُ المطبوع من Lean، صفًّا صفًّا؛ وأربعُ طفراتٍ يجب أن يقتلها الجدول."""
import sys, mushtarak as M
J = open("lean/jadwal.txt").read().split(); V = {"conflict": "C", "blocked": "R", "missing": "P", "eligible": "L"}
def rows(f):
    for n, m in [(1, 1), (1, 2), (1, 3), (2, 1), (2, 2), (2, 3), (3, 1), (3, 2)]:
        for s in range(2 ** n):
            sg = [1 if (s >> i) & 1 else -1 for i in range(n)]
            for c in range(4 ** (n * m)):
                v, naq, _, _ = f(sg, [[(c >> 2 * (i * m + j)) & 3 for j in range(m)] for i in range(n)]); yield V[v] + "".join("1" if i in naq else "0" for i in range(n))
def diff(f): return sum(a != b for a, b in zip(rows(f), J))
d = diff(M.judge); print("صفوف", len(J), "خلاف", d); assert d == 0 and len(list(rows(M.judge))) == len(J)
def T1(s, c): v = M.judge(s, c); return ("blocked",) + v[1:] if v[0] == "conflict" else v                 # التعارضُ يُعدّ منعًا
def T2(s, c): return M.judge([1] * len(s), c)                                                            # إهمالُ إشارة المانع
def T3(s, c): v = M.judge(s, c); return ("eligible",) + v[1:] if v[0] == "missing" and len(v[1]) == 1 else v   # ناقصٌ واحدٌ يُتسامح فيه
def T4(s, c): return M.judge(s, [[M.P if x == M.X_ else x for x in r] for r in c])                          # «لم تُقرأ» تُعدّ إثباتًا
for f in (T1, T2, T3, T4): k = diff(f); print(f.__name__, "مقتولة" if k else "نجت!", k); assert k
