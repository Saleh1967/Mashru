#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""مولِّدُ شواهد `Dal/ThulathiyyaShuhud.lean` على مرآة `SLGE.Law.δ` (مرآةٌ لإيجاد الشواهد، لا برهان).

المدخلُ مرآةُ القانون في `scripts/bina_hankel.py` (`qanun()`: جدولُ δ على 97 حالةً و117 رمزًا، والقبولُ `Fwaqf`) — المرآةُ نفسُها
التي يُولَّد بها `Nizam/HankelJadwal.lean`؛ والمرآةُ لا تُصدَّق: ما يُولَّد هنا دعوى يبرهنها `Dal/Thulathiyya.lean` بـ`decide` على δ نفسِها
في النواة (وأوّلُ توليدٍ كان على جدول δ المطبوع من Lean في الجلسة، 2026-12-26، فطابقه هذا بالبايت). والمخرجُ ملفُّ Lean فيه:
  - `shuhudHalat`: لكلّ زوجِ حالتين (s < s') كلمتان لا تتمايزان بدمج الحالتين ويختلف قبولُهما (وقفًا من الابتداء)؛
  - `shuhudHawamil`: لكلّ زوجِ حاملين (c < c') كلمتان لا تتمايزان بدمج الحاملين ويختلف قبولُهما؛
  - `mablughHalat`: الحالاتُ البالغة من الابتداء (BFS)، و`wusulHalat`: لكلٍّ أقصرُ كلمةٍ تبلغها.
الشاهدُ لزوجٍ يُحسب بـBFS على آلة الأزواج: من (0, 0) بأزواج رموزٍ يوحّدها الدمج (رمزٌ ورمزٌ، أو رمزان من الحاملين/الحالتين
بالحالة/الحامل نفسِه) حتّى زوجِ حالتين يختلف قبولُهما. فالكلمتان بطولٍ واحد، وإحداهما من الأخرى بتبديل c↔c' (أو s↔s')
في مواضع؛ فدمجُ أيٍّ منهما في الآخر يوحّدهما.
التشغيل: `python3 -I scripts/bina_thulathiyya.py`          (يكتب `Dal/ThulathiyyaShuhud.lean`)
         `python3 -I scripts/bina_thulathiyya.py --check`  (يقارن ولا يكتب؛ يخرج 1 إن اختلف)
"""
import collections
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "scripts"))
from bina_hankel import qanun  # noqa: E402

out_path = os.path.join(ROOT, "Dal", "ThulathiyyaShuhud.lean")
check = "--check" in sys.argv
_d, delta = qanun()
Fw = _d["final_waqf"]
Q, A = len(delta), len(delta[0])
assert Q == 97 and A == 117 and len(Fw) == 97
assert all(delta[96][a] == 96 for a in range(A))


def step(q, a):
    return delta[q][a] if q < 97 and a < 117 else 96


def run(u):
    q = 0
    for a in u:
        q = step(q, a)
    return q


def f(u):
    return Fw[run(u)]


def bfs_pairs(letter_pairs):
    """أقصرُ زوجِ كلمتين (u, u') على أزواج الرموز المعطاة من (0,0) إلى زوجٍ يختلف قبولُه."""
    start = (0, 0)
    prev = {start: None}
    dq = collections.deque([start])
    while dq:
        q, q2 = dq.popleft()
        if Fw[q] != Fw[q2]:
            u, u2 = [], []
            cur = (q, q2)
            while prev[cur] is not None:
                p, (a, a2) = prev[cur]
                u.append(a); u2.append(a2); cur = p
            return u[::-1], u2[::-1]
        for a, a2 in letter_pairs:
            nxt = (step(q, a), step(q2, a2))
            if nxt not in prev:
                prev[nxt] = ((q, q2), (a, a2))
                dq.append(nxt)
    return None


def pairs_same():
    return [(a, a) for a in range(A)]


def shahid_hawamil(c, c2):
    lp = pairs_same() + [(4 * c + s, 4 * c2 + s) for s in range(4)] + [(4 * c2 + s, 4 * c + s) for s in range(4)]
    return bfs_pairs(lp)


def shahid_halat(s, s2):
    lp = pairs_same() + [(4 * c + s, 4 * c + s2) for c in range(29)] + [(4 * c + s2, 4 * c + s) for c in range(29)]
    return bfs_pairs(lp)


def damj_hamil(c, c2, a):
    return 4 * c + a % 4 if a < 116 and a // 4 == c2 else a


def damj_hala(s, s2, a):
    return 4 * (a // 4) + s if a < 116 and a % 4 == s2 else a


shuhud_h = []
for s in range(4):
    for s2 in range(s + 1, 4):
        w = shahid_halat(s, s2)
        assert w is not None, (s, s2)
        u, u2 = w
        for x, y in ((s, s2), (s2, s)):
            assert [damj_hala(x, y, a) for a in u] == [damj_hala(x, y, a) for a in u2]
        assert f(u) != f(u2)
        shuhud_h.append((s, s2, u, u2))

shuhud_c = []
for c in range(29):
    for c2 in range(c + 1, 29):
        w = shahid_hawamil(c, c2)
        assert w is not None, (c, c2)
        u, u2 = w
        for x, y in ((c, c2), (c2, c)):
            assert [damj_hamil(x, y, a) for a in u] == [damj_hamil(x, y, a) for a in u2]
        assert f(u) != f(u2)
        shuhud_c.append((c, c2, u, u2))

# البالغة من الابتداء
word = {0: []}
order = [0]
i = 0
while i < len(order):
    q = order[i]; i += 1
    for a in range(A):
        r = delta[q][a]
        if r not in word:
            word[r] = word[q] + [a]
            order.append(r)
reach = sorted(word)
assert len(reach) == 93 and [q for q in range(97) if q not in word] == [5, 8, 40, 69]
assert all(delta[q][a] in word for q in reach for a in range(A))


def lean_list(l):
    return "[" + ", ".join(str(x) for x in l) + "]"


def lean_sh(entries):
    return "[\n  " + ",\n  ".join(f"({a}, {b}, {lean_list(u)}, {lean_list(u2)})" for a, b, u, u2 in entries) + "]"


maxlen_c = max(len(u) for _, _, u, _ in shuhud_c)
maxlen_h = max(len(u) for _, _, u, _ in shuhud_h)
out = f"""/-! مولَّدٌ بـ `python3 -I scripts/bina_thulathiyya.py` على مرآة `SLGE.Law.δ` (`scripts/bina_hankel.py`)؛ لا يُحرَّر يدويًّا.
شواهدُ `Dal/Thulathiyya.lean`: لكلّ زوجِ حالتين وكلّ زوجِ حاملين كلمتان لا تتمايزان بدمج الزوج ويختلف قبولُهما وقفًا من
الابتداء (الثانيةُ من الأولى بتبديل الزوج في مواضع)، والحالاتُ البالغةُ من الابتداء. دعوى يبرهنها `Dal/Thulathiyya.lean` بـ`decide`. -/

namespace Dal.ThulathiyyaShuhud

/-- شواهدُ الحالات: ‎(s, s', u, u')‎ لكلّ ‎s < s' < 4‎ (6 أزواج؛ أطولُ كلمةٍ {maxlen_h}). -/
def shuhudHalat : List (Nat × Nat × List Nat × List Nat) := {lean_sh(shuhud_h)}

/-- شواهدُ الحوامل: ‎(c, c', u, u')‎ لكلّ ‎c < c' < 29‎ (406 زوجًا؛ أطولُ كلمةٍ {maxlen_c}). -/
def shuhudHawamil : List (Nat × Nat × List Nat × List Nat) := {lean_sh(shuhud_c)}

/-- الحالاتُ البالغةُ من الابتداء (93؛ والغائبةُ 5 و8 و40 و69). -/
def mablughHalat : List Nat := {lean_list(reach)}

/-- لكلّ حالةٍ بالغة أقصرُ كلمةٍ تبلغها من الابتداء (بترتيب `mablughHalat`؛ أطولُها {max(len(word[q]) for q in reach)}). -/
def wusulHalat : List (Nat × List Nat) := [
  {",\n  ".join(f"({q}, {lean_list(word[q])})" for q in reach)}]

end Dal.ThulathiyyaShuhud
"""
if check:
    old = open(out_path, encoding="utf-8").read()
    print("مطابق" if old == out else "مختلف")
    sys.exit(0 if old == out else 1)
open(out_path, "w", encoding="utf-8").write(out)
print(f"halat {len(shuhud_h)} maxlen {maxlen_h}; hawamil {len(shuhud_c)} maxlen {maxlen_c}; reach {len(reach)}")
for s, s2, u, u2 in shuhud_h:
    print("hala", s, s2, u, u2, f(u), f(u2))
