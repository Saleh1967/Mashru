"""مولِّدُ جدول هانكل للقانون: `Nizam/HankelJadwal.lean` من مرآة `SLGE.Law.δ` (وأحجامُ المخارج من `SLGE/Ladder.lean`).

لكلٍّ من ثلاث لغات — الكلمةُ موقوفًا عليها W (116 خانةً، `Fwaqf`)، والكلمةُ في الوصل L (116، `Fwasl`)، والجملةُ J (117 رمزًا
بالحدّ، `Fwaqf`) — على حالات الآلة السبع والتسعين:
  sinf      صنفُ كلّ حالة (تكافؤُ نيرود على الحالات كلِّها، بتنعيم مور)؛ والأصنافُ المبلوغةُ من الابتداء أوّلًا بترتيب بلوغها عرضًا.
  mumaththil حالةٌ ممثِّلةٌ لكلّ صنف (أصغرُها رقمًا للمبلوغ: أوّلُ ما يبلغه البحثُ عرضًا).
  kalimat   لكلّ صنفٍ مبلوغ أقصرُ كلمةٍ تبلغه (بالبحث عرضًا، والرموزُ تصاعديًّا).
  lawahiq   لواحقُ اختبارٍ تفرّق بين كلّ صنفين (تُبنى طمعًا: a :: v حيث v لاحقةٌ سابقة).
الجدولُ دعوى لا برهان: `Nizam/Hankel.lean` يبرهن عليه بعينه التكافؤَ والفصلَ والإغلاق، فجدولٌ خاطئٌ لا يُبنى.
والحدُّ (الرمز 116) في لغتَي الكلمة إلى الممتنع، وفي الجملة كما في `SLGE.Law.δ`.

التشغيل: python3 -I scripts/bina_hankel.py          (يكتب الملفّ)
         python3 -I scripts/bina_hankel.py --check  (يقارن ولا يكتب؛ يخرج 1 إن اختلف)
"""
import json
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
HADAF = os.path.join(ROOT, "Nizam", "HankelJadwal.lean")
ABJAD = 117


MAKHARIJ = None  # تُقرأ من SLGE/Ladder.lean


def makharij():
    """أحجامُ المخارج `makharijSizes` من نصّ `SLGE/Ladder.lean`."""
    import re
    t = open(os.path.join(ROOT, "SLGE", "Ladder.lean"), encoding="utf-8").read()
    m = re.search(r"def makharijSizes : List Nat := \[([0-9, ]+)\]", t)
    return [int(x) for x in m.group(1).split(",")]


def grp(c, sizes):
    m = 0
    for s in sizes:
        if c < s:
            return m
        c -= s
        m += 1
    return m


def delta(q, a, sizes):
    """مرآةُ `SLGE.Law.δ` (`SLGE/Law.lean`). المرآةُ لا تُصدَّق: فحوصُ الجدول في `Nizam/Hankel.lean` على δ نفسِها في النواة."""
    weak = lambda c: c in (2, 11, 28)
    conflict = lambda k, m: grp(k, sizes) == grp(m, sizes) and k != m and not weak(k) and not weak(m)
    madd = lambda h: 2 if h == 0 else 28 if h == 1 else 11
    if q >= 96 or a >= 117:
        return 96
    if a == 116:
        return 37 if (1 <= q <= 4 or q >= 67) else q + 32 if 6 <= q < 35 else 96
    c, h = a // 4, a % 4
    if c == 2 and (h < 3 or q != 1):
        return 96
    if h < 3:
        if q <= 4 or q == 37:
            return 1 + h
        if 6 <= q < 35:
            return 1 + h if c == q - 6 else 96
        if 38 <= q < 67:
            return 1 + h if c == q - 38 else 96
        if q >= 67:
            return 96 if conflict(q - 67, c) else 1 + h
        return 96
    if 1 <= q <= 3:
        return 4 if c == madd(q - 1) else 67 + c
    if q == 4:
        return 6 + c
    if q >= 67:
        return 35
    if 6 <= q < 35:
        return 36
    return 96


def qanun():
    """القانون: جدولُ δ على 97 حالةً و117 رمزًا، والقبولان (`Fwaqf`، `Fwasl`)."""
    sizes = makharij()
    T = [[delta(q, a, sizes) for a in range(117)] for q in range(97)]
    d = {"final_waqf": [1 <= q <= 36 or 67 <= q < 96 for q in range(97)],
         "final_wasl": [1 <= q <= 34 or 67 <= q < 96 for q in range(97)]}
    return d, T


def jadwal(T, abjad):
    """في لغة الكلمة (abjad = 116) الحدُّ إلى الممتنع، كما في `Nizam.Hankel.khatwa`."""
    return [row[:116] + [row[116] if abjad == 117 else 96] for row in T]


def run(T, q, w):
    for a in w:
        q = T[q][a]
    return q


def asnaf(T, F):
    """تنعيمُ مور على الحالات كلِّها؛ ثمّ ترقيمٌ: المبلوغُ من 0 أوّلًا بترتيب البحث عرضًا، ثمّ غيرُ المبلوغ بأصغر حالاته."""
    n = len(T)
    P = [int(F[q]) for q in range(n)]
    while True:
        sig = [(P[q],) + tuple(P[T[q][a]] for a in range(ABJAD)) for q in range(n)]
        ids = {}
        Q = [ids.setdefault(sig[q], len(ids)) for q in range(n)]
        if len(ids) == len(set(P)):
            break
        P = Q
    # البحث عرضًا
    kalima = {0: []}
    saff = [0]
    for q in saff:
        for a in range(ABJAD):
            r = T[q][a]
            if r not in kalima:
                kalima[r] = kalima[q] + [a]
                saff.append(r)
    raqm, mum, kal = {}, [], []
    for q in saff:
        if P[q] not in raqm:
            raqm[P[q]] = len(raqm)
            mum.append(q)
            kal.append(kalima[q])
    mablugh = len(raqm)
    for q in range(n):
        if P[q] not in raqm:
            raqm[P[q]] = len(raqm)
            mum.append(q)
    return [raqm[P[q]] for q in range(n)], mum, kal, mablugh


def lawahiq(T, F, sinf, mum):
    """لواحقُ تفرّق بين كلّ صنفين: نبدأ بالفارغة، ونزيد a :: v ما دام صنفان بتوقيعٍ واحد."""
    S = [[]]
    K = len(mum)

    def tawqi(q):
        return tuple(F[run(T, q, v)] for v in S)

    while True:
        tw = {}
        for c in range(K):
            tw.setdefault(tawqi(mum[c]), []).append(c)
        if len(tw) == K:
            return S
        zada = False
        for grp in tw.values():
            if len(grp) < 2 or zada:
                continue
            c0 = grp[0]
            for c1 in grp[1:]:
                for a in range(ABJAD):
                    x, y = T[mum[c0]][a], T[mum[c1]][a]
                    for v in list(S):
                        if F[run(T, x, v)] != F[run(T, y, v)]:
                            S.append([a] + v)
                            zada = True
                            break
                    if zada:
                        break
                if zada:
                    break
        if not zada:
            raise SystemExit("تعذّر الفصل: صنفان بلا لاحقةٍ مفرِّقة")


def qaima(xs):
    return "[" + ", ".join(str(x) for x in xs) + "]"


def qaimat(xss):
    return "[" + ", ".join(qaima(x) for x in xss) + "]"


def nass():
    d, T0 = qanun()
    out = ["/-! مولَّدٌ بـ `python3 -I scripts/bina_hankel.py` على مرآة `SLGE.Law.δ`؛ لا يُحرَّر يدويًّا.",
           "جدولُ هانكل للقانون: أصنافُ نيرود لحالات الآلة، وممثِّلوها، وكلماتُ المبلوغ منها، ولواحقُ الفصل.",
           "دعوى يبرهن عليها `Nizam/Hankel.lean` بعينها. -/",
           "", "namespace Nizam.HankelJadwal", ""]
    for ism, abjad, haql in (("W", 116, "final_waqf"), ("L", 116, "final_wasl"), ("J", 117, "final_waqf")):
        T = jadwal(T0, abjad)
        F = [bool(x) for x in d[haql]]
        sinf, mum, kal, mablugh = asnaf(T, F)
        S = lawahiq(T, F, sinf, mum)
        out += [f"/-- صنفُ كلّ حالةٍ من 0 إلى 96 (الأبجديّة {abjad}، والقبول {haql}). -/",
                f"def sinf{ism} : List Nat := {qaima(sinf)}",
                f"/-- ممثِّلُ كلّ صنف ({len(mum)} صنفًا، المبلوغُ منها {mablugh}). -/",
                f"def mumaththil{ism} : List Nat := {qaima(mum)}",
                f"/-- عددُ الأصناف المبلوغة من الابتداء. -/",
                f"def mablugh{ism} : Nat := {mablugh}",
                f"/-- أقصرُ كلمةٍ تبلغ كلَّ صنفٍ مبلوغ. -/",
                f"def kalimat{ism} : List (List Nat) := {qaimat(kal)}",
                f"/-- لواحقُ الفصل ({len(S)}). -/",
                f"def lawahiq{ism} : List (List Nat) := {qaimat(S)}", ""]
    out += ["end Nizam.HankelJadwal", ""]
    return "\n".join(out)


def main():
    t = nass()
    if "--check" in sys.argv[1:]:
        if not os.path.exists(HADAF) or open(HADAF, encoding="utf-8").read() != t:
            print("يخالف المولَّد")
            sys.exit(1)
        print("مطابق")
        return
    open(HADAF, "w", encoding="utf-8").write(t)
    print(HADAF)


if __name__ == "__main__":
    main()
