"""مرآةُ `AwzanTarkib.lean` (v20) بايثونيّةً، تُكتب من نصّ المالك لا من مخرج Lean، ثمّ تُطابَق بجدول `TarkibJadwal.lean`.

* `ATHAR`: أصنافُ الأثر الثلاثة عشر بأثرها الأوّل والثاني وقسم معمولها، من تعليقات `A116/Awamil.lean` (للمالك).
* `ITAR`: الأُطُر من التعليقات نفسها؛ و`ismi`/`mizaj`/`shibh` الصورُ الثلاث؛ و`anmat` توليدُ الأشجار بالقوّة لا بالصيغة.
* `mutabaqa()`: يطابق النواتجَ المئة والصورَ والأنماطَ الأساسيّة والأعدادَ بمخرج Lean.
"""
from __future__ import annotations

import csv
import json
import re
import sys

AWAMIL = "/home/claude/saleh1967/alghanem/corpora/awamil/awamil.tsv"
JADWAL_LOG = "/tmp/lb21_TarkibJadwal.lean.log"

R, N, J, Z = "raf", "nasb", "jarr", "jazm"
# (الأوّل، الثاني، قسمُ المعمول) — من تعليق المالك على كلّ مُنشئ
ATHAR = {
    "nasbRaf": (N, R, "ism"), "rafNasb": (R, N, "ism"), "nasbNasb": (N, N, "ism"), "rafTawil": (R, None, "ism"),
    "jarr": (J, None, "ism"), "jarrOrNasb": (J, None, "ism"), "tabi": (None, None, None),
    "jazmFil": (Z, None, "fil"), "nasbFil": (N, None, "fil"), "jarrOrNasbFil": (J, N, "ism"),
    "jazmFilayn": (Z, Z, "fil"), "nida": (N, None, "ism"), "none": (None, None, None),
}
TSV = {"NASB_RAF": "nasbRaf", "RAF_NASB": "rafNasb", "NASB_NASB": "nasbNasb", "RAF_TAWIL": "rafTawil", "JARR": "jarr",
       "JARR_OR_NASB": "jarrOrNasb", "TABI": "tabi", "JAZM_FIL": "jazmFil", "NASB_FIL": "nasbFil",
       "JARR_OR_NASB_FIL": "jarrOrNasbFil", "JAZM_FILAYN": "jazmFilayn", "NIDA": "nida", "NONE": "none"}
ITAR = {"nasbRaf": ["ismiyya"], "rafNasb": ["ismiyya"], "nasbNasb": ["ismiyya"], "rafTawil": ["ismiyya"],
        "jarr": ["shibh"], "jarrOrNasb": ["shibh"], "jarrOrNasbFil": ["shibh", "filiyya"], "jazmFil": ["filiyya"],
        "nasbFil": ["filiyya"], "jazmFilayn": ["filiyya"], "nida": ["nida"], "tabi": ["tabi"], "none": ["la"]}
CLASSES = list(ATHAR)
AMILAT = ["ibtida", "tajarrud"] + CLASSES          # العواملُ الخمسة عشر


def rows():
    with open(AWAMIL, encoding="utf-8") as f:
        return [(r["amil"], TSV[r["athar"]]) for r in csv.DictReader(f, delimiter="\t")]


def ismi(g):
    """علامتا ركنَي الاسميّة: الابتداءُ (رفع، رفع)، وكادُ ككان، والنواسخُ بأوّلها وثانيها."""
    if g == "ibtida":
        return (R, R)
    if g == "rafTawil":
        return (R, N)
    if g in ATHAR and "ismiyya" in ITAR[g]:
        a, b, _ = ATHAR[g]
        return (a, b) if a and b else None
    return None


def mizaj(g):
    if g == "tajarrud":
        return R
    if g == "jarrOrNasbFil":
        return ATHAR[g][1]
    if g in ATHAR and ITAR[g] == ["filiyya"]:
        return ATHAR[g][0]
    return None


def shibh(g):
    return ATHAR[g][0] if g in ATHAR and "shibh" in ITAR[g] else None


def count(cls):
    return sum(1 for _, a in rows() if a == cls)


def wazn(g):
    return count(g) if g in ATHAR else 1


# ---------- الأشجار: توليدٌ بالقوّة ----------
def ismiB(g):
    return ismi(g) is not None and g != "rafTawil"


def asas():
    out = [("mufrad", g) for g in AMILAT if ismiB(g)]
    out += [("shibh", g, s) for g in AMILAT if ismiB(g) for s in AMILAT if shibh(s)]
    afal = ["madi", "amr"] + [("mudari", g) for g in AMILAT if mizaj(g)]
    out += [("fil", f, k) for f in afal for k in range(3)]
    return out


def anmat(d):
    base = asas()
    if d == 0:
        return base
    prev = anmat(d - 1)
    mud = [t for t in base if t[0] == "fil" and isinstance(t[1], tuple)]
    return base + [("jumla", g, t) for g in AMILAT if ismiB(g) for t in prev] + [("jumla", "rafTawil", t) for t in mud]


def waznJ(t):
    if t[0] == "mufrad":
        return wazn(t[1])
    if t[0] == "shibh":
        return wazn(t[1]) * wazn(t[2])
    if t[0] == "jumla":
        return wazn(t[1]) * waznJ(t[2])
    f = t[1]
    return wazn(f[1]) if isinstance(f, tuple) else 1


def sadr(g):
    return {"nasbRaf": [("harf", None)], "rafNasb": [("fil", None)], "rafTawil": [("fil", None)],
            "nasbNasb": [("fil", None), ("ism", R)]}.get(g, [])


def nasaq(t):
    if t[0] == "mufrad":
        a, b = ismi(t[1])
        return sadr(t[1]) + [("ism", a), ("ism", b)]
    if t[0] == "shibh":
        return sadr(t[1]) + [("ism", ismi(t[1])[0]), ("harf", None), ("ism", shibh(t[2]))]
    if t[0] == "jumla":
        return sadr(t[1]) + [("ism", ismi(t[1])[0])] + nasaq(t[2])
    f, k = t[1], t[2]
    m = mizaj(f[1]) if isinstance(f, tuple) else None
    return [("fil", m), ("ism", R)] + [("ism", N)] * k


# ---------- المطابقة بمخرج Lean ----------
def lean_lines():
    txt = open(JADWAL_LOG, encoding="utf-8").read()
    return re.findall(r'"((?:NATIJA|ISMI|MIZAJ|SHIBH|ASAS|ADAD)\\t[^"]*)"', txt)


def _irab(x):
    return "Option.none" if x is None else f"some (A116.Qism.Irab.{x})"


def _lean_ramz(r):
    q, m = r
    mm = "none" if m is None else f"some (A116.Qism.Irab.{m})"
    return f"(A116.Tarkib.Qism.{q}, {mm})"


def mutabaqa():
    L = [l.split("\\t") for l in lean_lines()]
    out = {}
    nat = [l[1:] for l in L if l[0] == "NATIJA"]
    mine = []
    for name, a in rows():
        f, s, t = ATHAR[a]
        it = "[" + ", ".join(f"AwzanTarkib.Itar.{i}" for i in ITAR[a]) + "]"
        tq = "none" if t is None else f"some (A116.Tarkib.Qism.{t})"
        mine.append([name, it, _irab(f).replace("Option.none", "none"), _irab(s).replace("Option.none", "none"), tq])
    out["natija"] = (len(nat), sum(1 for x, y in zip(nat, mine) if x == y))
    ismiL = [l[1] for l in L if l[0] == "ISMI"]
    ismiM = [f"(A116.Qism.Irab.{a}, A116.Qism.Irab.{b})" for g in AMILAT for p in [ismi(g)] if p for a, b in [p]]
    out["ismi"] = ismiL == ismiM
    out["mizaj"] = [l[1] for l in L if l[0] == "MIZAJ"] == [f"A116.Qism.Irab.{mizaj(g)}" for g in AMILAT if mizaj(g)]
    out["shibh"] = [l[1] for l in L if l[0] == "SHIBH"] == [f"A116.Qism.Irab.{shibh(g)}" for g in AMILAT if shibh(g)]
    sq = lambda x: re.sub(r"(\\n|\s)+", "", x)          # Lean يكسر الأسطرَ الطويلة في `repr`
    asL = [(sq(l[2]), int(l[3])) for l in L if l[0] == "ASAS"]
    asM = [(sq("[" + ", ".join(_lean_ramz(r) for r in nasaq(t)) + "]"), waznJ(t)) for t in asas()]
    out["asas"] = (len(asL), sum(1 for x, y in zip(asL, asM) if x == y))
    adL = {int(l[1]): (int(l[2]), int(l[3])) for l in L if l[0] == "ADAD"}
    adM = {}
    for d in range(5):
        A = anmat(d)
        adM[d] = (len(set(A)), sum(waznJ(t) for t in A))
        assert len(set(A)) == len(A)
    out["adad"] = {d: (adL[d], adM[d], adL[d] == adM[d]) for d in adL}
    return out


if __name__ == "__main__":
    print(json.dumps(mutabaqa(), ensure_ascii=False, indent=1, default=str))
    sys.exit(0)
