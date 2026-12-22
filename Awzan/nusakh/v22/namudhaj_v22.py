"""v22 كما سُجّل في `PREREG_v22.md`: نموذجٌ لغويٌّ أوزانُه قوائمُ شهود (أعدادُ مواضع)، رموزُه بتّاتُ خانات البوّابة.
L: الرمزُ التالي داخل الكلمة على المصحف الخامّ؛ C: علامةُ الآخر بأوزانٍ من وضع MASAQ؛ S: السحبُ الدقيق.
يُشغَّل: python3 -I -B namudhaj_v22.py  (لا يُكتب في نسخة المالك شيء)."""
from __future__ import annotations

import collections
import functools
import json
import math
import os
import re
import sys

D = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, D)
sys.path.insert(1, "/home/claude/saleh1967/alghanem")
import qanun_mirror as Q  # noqa: E402
import tadrib_v21 as T  # noqa: E402

NABT = "ابتثجحخدذرزسشصضطظعغفقكلمنهويء"
HAR = {"\u064e": 0, "\u064f": 1, "\u0650": 2, "\u0652": 3}
FASL = 116
OUT = os.path.join(D, "namudhaj_v22.json")


# ---------- البتّات والقانون ----------
def bitat(a):
    return [(a >> i) & 1 for i in range(7)]


def shahadat(forms):
    import gate.api as G
    C = {}
    for f in forms:
        c = G.enter(f.encode())
        if hasattr(c, "atoms"):
            try:
                C[f] = tuple(4 * NABT.index(a[0]) + HAR[a[1]] for a in c.atoms)
            except (ValueError, KeyError, IndexError):
                C[f] = ("KHARIJ_AN_NABT",)
        else:
            C[f] = ("REFUSAL:" + c.status,)
    return C


def step(q, a):
    return Q.raw_step_c(Q.conflict, q, Q.to_slge(a))


@functools.lru_cache(maxsize=None)
def A(q):
    """المرشَّحُ عند الحالة q: ما لا يُميت، والفصلُ إن كانت q حالةَ وقف."""
    s = [a for a in range(116) if step(q, a) != Q.DEAD]
    if Q.final_waqf(q):
        s.append(FASL)
    return frozenset(s)


def kalima(cells):
    """رموزُ الكلمة وحالاتُها: [(الحالةُ قبل الرمز، الرمز)]، أو None إن أماتها القانون أو لم تنتهِ بوقف."""
    q, out = 0, []
    for a in cells:
        if a not in A(q):
            return None
        out.append((q, a))
        q = step(q, a)
    if FASL not in A(q):
        return None
    out.append((q, FASL))
    return out


# ---------- المودَع: المصحف الخامّ ----------
def kalimat_al_mushaf():
    rows, lines = T.load()
    ayat, gold, st = T.muhadhat(rows, lines)
    forms = sorted({T.ANNOT.sub("", t) for _, T_ in ayat for t in T_})
    C = shahadat(forms)
    return rows, ayat, gold, st, C


# ---------- الأوزان: أعدادُ شهود ----------
K = 3


def ahdath(word_events):
    """أحداثُ الكلمة لكلّ رتبة سياق k: ((k, السياق), الرمز)؛ السياقُ آخرُ k رموزٍ قبله، و-1 أوّلَ الكلمة."""
    syms = [a for _, a in word_events]
    for i, (q, a) in enumerate(word_events):
        prev = [-1] * K + syms[:i]
        for k in range(K + 1):
            yield (k, tuple(prev[len(prev) - k:]) if k else ()), a, q


def addud(events_by_pos):
    """cont[(k, h)][a] = عددُ الشهود."""
    cont = collections.defaultdict(collections.Counter)
    for _, evs in events_by_pos:
        for (kh, a, _) in evs:
            cont[kh][a] += 1
    return cont


def ihtimal(cont, h3, q, a, model):
    """احتمالُ الرمز a؛ كلُّ حدٍّ فيه عددُ شهودٍ أو عددُ رموزٍ مرخَّصة."""
    Aq = A(q)
    if model == "U117":
        return 1 / 117
    if model == "UL":
        return 1 / len(Aq) if a in Aq else 0.0
    if model.startswith("add"):        # شكلُ Lean: (وزن + 1)
        k = int(model[3])
        c = cont.get((k, h3[len(h3) - k:] if k else ()), {})
        if model.endswith("_qanun"):
            if a not in Aq:
                return 0.0
            ca = sum(n for b, n in c.items() if b in Aq)
            return (c.get(a, 0) + 1) / (ca + len(Aq))
        return (c.get(a, 0) + 1) / (sum(c.values()) + 117)
    if model.startswith("wb"):          # Witten–Bell مُقحَم
        qanun = model.endswith("_qanun")
        if qanun and a not in Aq:
            return 0.0
        p, s = (1 / len(Aq), 1.0) if qanun else (1 / 117, 1.0)
        for k in range(K + 1):
            c = cont.get((k, h3[len(h3) - k:] if k else ()))
            if not c:
                continue
            n, t = sum(c.values()), len(c)
            ca = sum(m for b, m in c.items() if b in Aq) if qanun else n
            p = (c.get(a, 0) + t * p) / (n + t)
            s = (ca + t * s) / (n + t)
        return p / s if qanun else p
    raise ValueError(model)


MODELS = ["U117", "UL", "add1", "add1_qanun", "add2", "add2_qanun", "add3", "add3_qanun", "wb3", "wb3_qanun"]


def L(rows, ayat, C):
    tr, te = collections.Counter(), collections.Counter()
    pos_tr, pos_te = [], []
    for i, (p, T_) in enumerate(ayat):
        for j, t in enumerate(T_):
            f = T.ANNOT.sub("", t)
            c = C[f]
            side = te if p[0] % 5 == 0 else tr
            if isinstance(c[0], str):
                side[c[0]] += 1
                continue
            we = kalima(c)
            if we is None:
                side["RAFD_ALQANUN"] += 1
                continue
            side["maqbula"] += 1
            evs = list(ahdath(we))
            (pos_te if p[0] % 5 == 0 else pos_tr).append(((p[0], p[1], j + 1), evs))
    cont = addud(pos_tr)
    bits = {m: 0.0 for m in MODELS}
    n = 0
    for _, evs in pos_te:
        for (kh, a, q) in evs:
            if kh[0] != K:
                continue
            n += 1
            for m in MODELS:
                pr = ihtimal(cont, kh[1], q, a, m)
                bits[m] += -math.log2(pr) if pr > 0 else float("inf")
    return {"tadrib": dict(tr), "qiyas": dict(te), "rumuz_qiyas": n,
            "bit_li_ramz": {m: round(v / n, 4) for m, v in bits.items()}}, cont, pos_tr


# ---------- C: علامةُ الآخر ----------
def unqud(f, n=3):
    cl, cur = [], ""
    for ch in f:
        if ch in T.DIAC and cl:
            cl[-1] += ch
        else:
            cl.append(ch)
    return "".join(cl[-n:])


def mustawayat(ayat, i, j):
    T_ = ayat[i][1]
    f = T.ANNOT.sub("", T_[j])
    prev = T.alama(T_[j - 1]) if j else "BOS"
    return [(1, f), (2, (unqud(f), prev)), (3, T.alama(f))]


def C_tadrib(ayat, gold, idx):
    cnt = collections.defaultdict(collections.Counter)
    shuhud = collections.defaultdict(list)
    for i in idx:
        for j in range(len(ayat[i][1])):
            g = gold.get((i, j))
            if g is None:
                continue
            for lv, key in mustawayat(ayat, i, j):
                cnt[(lv, key)][g] += 1
            shuhud[(1, T.ANNOT.sub("", ayat[i][1][j]), g)].append(ayat[i][0] + (T.muhadhat.kmap[(i, j)],))
    return cnt, shuhud


def C_qarar(cnt, ayat, i, j):
    Cn = T.MURASHSHAH[T.alama(ayat[i][1][j])]
    for lv, key in mustawayat(ayat, i, j):
        c = cnt.get((lv, key))
        if not c:
            continue
        best = max(Cn, key=lambda s: (c.get(s, 0), -T.TARTIB_AWWAL.index(s)))
        if c.get(best, 0) > 0:
            return best, lv, c[best]
    return next(s for s in T.TARTIB_AWWAL if s in Cn), 0, 0


def C(ayat, gold):
    allx = range(len(ayat))
    tr = [i for i in allx if ayat[i][0][0] % 5 != 0]
    te = [i for i in allx if ayat[i][0][0] % 5 == 0]
    cnt, shuhud = C_tadrib(ayat, gold, tr)
    ok = n = khuruj = 0
    by_lv = collections.Counter()
    ok_lv = collections.Counter()
    mithal = None
    for i in te:
        for j in range(len(ayat[i][1])):
            g = gold.get((i, j))
            if g is None:
                continue
            s, lv, w = C_qarar(cnt, ayat, i, j)
            n += 1
            ok += s == g
            by_lv[lv] += 1
            ok_lv[lv] += s == g
            khuruj += s not in T.MURASHSHAH[T.alama(ayat[i][1][j])]
            if mithal is None and lv == 1 and s == g and w >= 3:
                f = T.ANNOT.sub("", ayat[i][1][j])
                mithal = {"mawdi": ayat[i][0] + (T.muhadhat.kmap[(i, j)],), "sura": f, "hukm": T.HALAT[s], "wazn": w,
                          "shuhud_awwal": shuhud[(1, f, s)][:3]}
    return {"kalimat": n, "diqqa": round(ok / n, 4), "khuruj": khuruj,
            "mustawa": {str(k): {"n": by_lv[k], "diqqa": round(ok_lv[k] / max(by_lv[k], 1), 4)} for k in sorted(by_lv)},
            "mithal": mithal}, cnt


# ---------- S: السحبُ الدقيق ----------
def S(pos_tr, cont, ayat, gold, sura=2):
    sub = collections.defaultdict(collections.Counter, {k: collections.Counter(v) for k, v in cont.items()})
    for p, evs in pos_tr:
        if p[0] == sura:
            for (kh, a, _) in evs:
                sub[kh][a] -= 1
    sub = {k: +v for k, v in sub.items() if +v}
    re_ = addud([x for x in pos_tr if x[0][0] != sura])
    L_ok = sub == {k: v for k, v in re_.items() if v}
    tr = [i for i in range(len(ayat)) if ayat[i][0][0] % 5 != 0]
    cnt, _ = C_tadrib(ayat, gold, tr)
    cnt2 = collections.defaultdict(collections.Counter, {k: collections.Counter(v) for k, v in cnt.items()})
    for i in tr:
        if ayat[i][0][0] != sura:
            continue
        for j in range(len(ayat[i][1])):
            g = gold.get((i, j))
            if g is not None:
                for lv, key in mustawayat(ayat, i, j):
                    cnt2[(lv, key)][g] -= 1
    cnt2 = {k: +v for k, v in cnt2.items() if +v}
    re2, _ = C_tadrib(ayat, gold, [i for i in tr if ayat[i][0][0] != sura])
    C_ok = cnt2 == {k: v for k, v in re2.items() if v}
    return {"sura": sura, "L_mutasawi": L_ok, "C_mutasawi": C_ok,
            "L_ahdath": sum(len(v) for v in cont.values()), "C_ahdath": sum(len(v) for v in cnt.values())}


def main():
    rows, ayat, gold, st, Cc = kalimat_al_mushaf()
    o = {"muhadhat": st}
    o["L"], cont, pos_tr = L(rows, ayat, Cc)
    o["C"], _ = C(ayat, gold)
    o["S"] = S(pos_tr, cont, ayat, gold)
    o["bitat_rajia"] = all(sum(b << i for i, b in enumerate(bitat(a))) == a for a in range(117))
    json.dump(o, open(OUT, "w", encoding="utf-8"), ensure_ascii=False, indent=1, default=list)
    print(json.dumps(o, ensure_ascii=False, indent=1, default=list))


if __name__ == "__main__":
    main()
