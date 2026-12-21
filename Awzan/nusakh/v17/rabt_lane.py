"""لين وسيطًا في سلّم الربط (`PREREG_v16.md` أ، وتعديلُه قبل القياس).

جذعُ المخصّص A، وصيغةُ لين F، ولفظُ AWN B، كلُّها بدائلُ بالدالّة `alts` نفسِها.

| الدرجة | الشرط |
|---|---|
| ل1 | التقاطعُ الثلاثيّ غيرُ فارغٍ في كلّ موضع |
| ل2 | ولهذا التقاطع إكمالٌ مرخَّص (`fiber_dp`) |
| ل3 | وجذرُ F في لين هو جذرُ B في AWN، بالحوامل |

وتُقرأ صيغةُ لين بإملاء المخصّص وAWN قبل التقاطع (`imla`): المضعَّفُ المكتوب حرفين موضعٌ واحد، و«ءَاْ» «آ».
وكلتاهما إعادةُ تقطيعٍ لا تغيّر تسلسلَ الخانات. ودرجةُ الربط أعلى ما بلغه بأيّ صيغة.
"""
from __future__ import annotations

import gzip
import os
import sys
from collections import Counter, defaultdict

sys.path.insert(0, "/home/claude/awzan16")
import rabt116 as RB  # noqa: E402

LANE = "/home/claude/saleh1967/alghanem/corpora/lane/lane-root-keys.tsv"
OUT = "/home/claude/awzan17"
SUK, FATHA = "\u0652", "\u064e"


def lane_forms():
    """(صيغةٌ موصولةُ الحروف بعلاماتها، جذورُها بالحوامل). وجذرُ لين يكتب الهمزة ألفًا، و`car` يعيدها همزة."""
    out = []
    for ln in open(LANE, encoding="utf-8"):
        units, roots = ln.rstrip("\n").split("\t")
        form = "".join(units.split(" "))
        out.append((form, tuple(tuple(RB.T.car(ch) for ch in r) for r in roots.split(" "))))
    return out


def _wasl(a, b):
    out = []
    for x in a:
        for y in b:
            if x + y not in out:
                out.append(x + y)
    return out


def imla(form: str, tadil: bool = True):
    """صيغةُ لين بإملاء المخصّص وAWN: [(رسمٌ إملائيّ، بدائل)]. وبلا تعديلٍ تُعاد كما هي."""
    U, Fa = RB.units(form), RB.alts(form)
    if U is None or Fa is None:
        return []
    if not tadil:
        return [("".join(u[0] for u in U), Fa)]
    var = [([], [])]
    i = 0
    while i < len(U):
        ch, ms = U[i]
        nx = U[i + 1] if i + 1 < len(U) else None
        if nx and ms == SUK and nx[0] == ch:                       # (1) المضعَّف
            o = _wasl(Fa[i], Fa[i + 1])
            var = [(l + [ch], b + [o]) for l, b in var]
            i += 2
            continue
        if nx and ch == "ء" and ms == FATHA and nx == ["ا", SUK]:   # (2) الممدودة
            o = _wasl(Fa[i], Fa[i + 1])
            madd = [(l + ["آ"], b + [o]) for l, b in var]
            var = madd if i == 0 else madd + [(l + [ch, "ا"], b + [Fa[i], Fa[i + 1]]) for l, b in var]
            i += 2
            continue
        var = [(l + [ch], b + [Fa[i]]) for l, b in var]
        i += 1
    return [("".join(l), b) for l, b in var]


def taqatu3(A, F, B):
    if not (len(A) == len(F) == len(B)):
        return None
    return RB.taqatu(RB.taqatu(A, F), B)


def daraja_lane(A, F, B, roots_F, root_B):
    """أعلى درجةٍ من ل1–ل3، أو 0 إن لم تبلغ ل1."""
    I3 = taqatu3(A, F, B)
    if I3 is None or not all(I3):
        return 0
    if RB.layf(I3) == 0:
        return 1
    if root_B is not None and root_B in roots_F:
        return 3
    return 2


def jidhr_nass(r):
    return "".join(RB.I.CAR[c] for c in r)


def build(tadil: bool = True, name: str = "rawabit.tsv.gz"):
    forms = lane_forms()
    var, idx = [], defaultdict(list)
    for form, rs in forms:
        for rasm, F in imla(form, tadil):
            k = len(var)
            var.append((form, F, rs))
            for key in RB.skeleton_key(rasm):
                idx[key].append(k)
    A_c, B_c, rows = {}, {}, []
    with gzip.open("/home/claude/awzan16/rawabit/awn_kalima/rawabit.tsv.gz", "rt", encoding="utf-8") as f:
        head = next(f).rstrip("\n").split("\t")
        for l in f:
            r = l.rstrip("\n").split("\t")
            st, lafz, root = r[2], r[4], r[8]
            A = A_c.setdefault(st, RB.alts(st))
            B = B_c.setdefault(lafz, RB.alts(lafz))
            rootB = RB.root_cells(root) if root != "-" else None
            best, bf, br, seen = 0, "-", "-", set()
            if A is not None and B is not None:
                for key in RB.skeleton_key(st):
                    for k in idx.get(key, ()):
                        if k in seen:
                            continue
                        seen.add(k)
                        form, F, rs = var[k]
                        d = daraja_lane(A, F, B, rs, rootB)
                        if d > best:
                            best, bf, br = d, form, " ".join(jidhr_nass(x) for x in rs)
                        if best == 3:
                            break
                    if best == 3:
                        break
            rows.append(r + [str(best), bf, br])
    os.makedirs(f"{OUT}/rawabit/awn_kalima_lane", exist_ok=True)
    with gzip.open(f"{OUT}/rawabit/awn_kalima_lane/{name}", "wt", encoding="utf-8") as f:
        f.write("\t".join(head + ["daraja_lane", "sigha_lane", "judhur_lane"]) + "\n")
        for r in rows:
            f.write("\t".join(r) + "\n")
    return rows


def khulasa(rows):
    c = Counter(r[11] for r in rows)
    top = defaultdict(int)
    for r in rows:
        top[r[0]] = max(top[r[0]], int(r[11]))
    return dict(sorted(c.items())), sum(1 for v in top.values() if v == 3)


if __name__ == "__main__":
    if "--qabla" in sys.argv:
        print("قبل التعديل", khulasa(build(False, "rawabit_qabla_altadil.tsv.gz")))
    print("بعد التعديل", khulasa(build(True)))
