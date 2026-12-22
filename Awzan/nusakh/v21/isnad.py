"""مرآةُ `AwzanIsnad.lean` (v21) بايثونيّةً من نصّ الأسطر المختومة، تُطابَق بجدول `JadwalIsnad.lean` المولَّد من Lean.

الشجرة: ("w", اسمُ الورقة) أو ("d", النسبة، أ، ب، رابط، تقديم)؛ والنسبة: "isnad" أو ("taqyid", القيد) أو "idafa" أو ("atf", العطف).
"""
from __future__ import annotations

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import qanun_mirror as Q  # noqa: E402

JADWAL = "/tmp/jadwal_isnad.txt"

# (الخانات، (القسم، معرفة، محسوس، حدث، زمان، مكان)) — كما في Lean
AWRAQ = {
    "zayd": ([40, 111, 29, 99], ("ism", True, True, False, False, "la")),
    "qaim": ([80, 3, 114, 93, 99], ("ism", False, True, False, False, "la")),
    "yawm": ([112, 91, 108, 107, 92], ("ism", True, False, False, True, "la")),
    "qital": ([112, 91, 82, 8, 3, 89], ("ism", True, False, True, False, "la")),
    "jalasa": ([16, 88, 44], ("fil", False, False, True, False, "la")),
    "amam": ([112, 92, 3, 92], ("ism", False, True, False, False, "mubham")),
    "masjid": ([92, 47, 18, 28, 99], ("ism", False, True, False, False, "mukhtass")),
}
QISM, MARIFA, MAHSUS, HADATH, ZAMAN, MAKAN = range(6)
NISAB = ["isnad", ("taqyid", "zarf"), ("taqyid", "naat"), ("taqyid", "hal"), "idafa", ("atf", "wa"), ("atf", "fa")]
FLAGS = [(False, False), (False, True), (True, False), (True, True)]
ORDER = ["zayd", "qaim", "yawm", "qital", "jalasa", "amam", "masjid"]


def ras(t):
    return AWRAQ[t[1]][1] if t[0] == "w" else ras(t[2])


def jumla(t):
    return t[0] == "d" and t[1] == "isnad"


def shibh(t):
    return t[0] == "d" and t[1] == "idafa" and ras(t[2])[QISM] == "harf"


def awraq(t):
    if t[0] == "w":
        return [t[1]]
    return awraq(t[3]) + awraq(t[2]) if t[5] else awraq(t[2]) + awraq(t[3])


def lafzB(t):
    if t[0] == "w":
        k = AWRAQ[t[1]][0]
        return Q.final_waqf(Q.run_c(Q.conflict, 0, [Q.to_slge(a) for a in k]))
    return lafzB(t[2]) and lafzB(t[3])


def tasawwur(n, a, b):
    if n == "isnad":
        return ras(a)[QISM] == "ism" and (ras(b)[QISM] != "harf" or shibh(b))
    if n == "idafa":
        return ras(a)[QISM] != "fil" and (ras(b)[QISM] == "ism" or (jumla(b) and ras(a)[ZAMAN]))
    if n[0] == "taqyid":
        return ras(b)[QISM] != "harf" or shibh(b) or jumla(b)
    return jumla(a) == jumla(b)


def ibtida(n, a, b, q):
    if n != "isnad":
        return True
    khass = a[0] == "d" and (a[1] == ("taqyid", "naat") or a[1] == "idafa")
    return ras(b)[QISM] == "fil" or ras(a)[MARIFA] or khass or (q and shibh(b))


def rabt(n, b, r):
    if n == "isnad" or n in (("taqyid", "hal"), ("taqyid", "naat")):
        return (not jumla(b)) or r
    return True


def mani(n, a, b):
    if n == "isnad":
        if ras(b)[ZAMAN] and ras(b)[QISM] == "ism" and not jumla(b) and ras(a)[MAHSUS]:
            return "س1556: اسمُ زمانٍ خبرٌ عن جثّة"
    if n == ("taqyid", "zarf"):
        if not ras(b)[ZAMAN] and ras(b)[MAKAN] == "mukhtass":
            return "س3972: المكانُ المختصّ لا يُنصب ظرفًا"
    return None


def kull(p, t):
    if t[0] == "w":
        return True
    return p(*t[1:]) and kull(p, t[2]) and kull(p, t[3])


def awwal_mani(t):
    if t[0] == "w":
        return None
    return awwal_mani(t[2]) or awwal_mani(t[3]) or mani(t[1], t[2], t[3])


def hukm(t, sijill=()):
    if not lafzB(t):
        return "L:lafz:قانون116"
    if not kull(lambda n, a, b, r, q: tasawwur(n, a, b), t):
        return "L:tasawwur:قسمُ الطرف"
    if not kull(lambda n, a, b, r, q: ibtida(n, a, b, q), t):
        return "L:ibtida:س1569: نكرةٌ بلا مسوِّغ"
    if not kull(lambda n, a, b, r, q: rabt(n, b, r), t):
        return "L:rabt:س1466: جملةٌ بلا رابط"
    m = awwal_mani(t)
    if m is None:
        return "H"
    for k, v in sijill:
        if k == m:
            return "M:" + v
    return "L:malumat:" + m


def hadath_at(t, i):
    """مواضعُ الأحداث بترقيمٍ يبدأ من i (كما في `ahdath`)."""
    if t[0] == "w":
        return [i] if AWRAQ[t[1]][1][HADATH] else []
    a, b, q = t[2], t[3], t[5]
    if q:
        return hadath_at(a, i + len(awraq(b))) + hadath_at(b, i)
    return hadath_at(a, i) + hadath_at(b, i + len(awraq(a)))


def qabl(i, t):
    if t[0] == "w":
        return []
    n, a, b, q = t[1], t[2], t[3], t[5]
    if q:
        return qabl(i + len(awraq(b)), a) + qabl(i, b)
    lok = []
    if n in (("atf", "fa"), ("atf", "thumma")):
        lok = [(x, y) for x in hadath_at(a, i) for y in hadath_at(b, i + len(awraq(a)))]
    return lok + qabl(i, a) + qabl(i + len(awraq(a)), b)


def umq1():
    return [("d", n, ("w", a), ("w", b), r, q) for n in NISAB for a in ORDER for b in ORDER for r, q in FLAGS]


def umq2():
    return [("d", "isnad", ("w", a), t, r, False) for a in ORDER for t in umq1() for r in (True, False)]


def mutabaqa():
    lines = open(JADWAL, encoding="utf-8").read().split("\n")
    H = [l for l in lines if l and not l.startswith("Q ")]
    Qs = [l[2:] for l in lines if l.startswith("Q ")]
    T = umq1() + umq2()
    mine = [hukm(t) for t in T]
    qm = ["[" + ", ".join(f"({x}, {y})" for x, y in qabl(0, t)) + "]" for t in umq1()]
    return {"ashjar": len(T), "lean": len(H), "hukm_mutabiq": sum(a == b for a, b in zip(H, mine)),
            "qabl_mutabiq": sum(a == b for a, b in zip(Qs, qm)), "qabl_lean": len(Qs)}


if __name__ == "__main__":
    print(mutabaqa())
