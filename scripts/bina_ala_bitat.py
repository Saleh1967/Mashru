#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""مولِّدُ جدول الآلة الدنيا على الخانات: `Nizam/AlaBitatJadwal.lean` من مرآة `SLGE.Law.δ` (`scripts/bina_hankel.py`: `qanun()`).

الثنائيُّ سلسلةُ خانات؛ كلُّ سبعٍ منها رمز (الأعلى أوّلًا)، والرموزُ 117 (الخلايا 116 والحدّ)، وما فوقها إلى الممتنع. فحالةُ القراءة
زوجُ ‎(q، m)‎: حالةُ القانون بعد الرموز التامّة، وما قُرئ من الرمز الجاري بواحدٍ في أوّله (‎1 ≤ m < 128‎). وهنا تُضغط الأزواجُ البالغةُ من
الابتداء بتنعيم مور إلى أصغر آلةٍ على الخانة، وتُرقَّم أصنافُها بالبحث عرضًا من الابتداء (الخانةُ 0 ثمّ 1)، ويُكتب لكلّ صنف:
  naql0، naql1   الصنفُ بعد الخانة 0 وبعد 1 (عشرُ خاناتٍ لكلّ صنفٍ مرصوفةً في عدد: الصنفُ c في الموضع ‎10c‎)؛
  qabulD         القبول (خانةٌ لكلّ صنف)؛
  saffPhi        لكلّ حالةٍ q من 97 عددٌ يرصف أصنافَ ‎(q، m)‎ لكلّ m (عشرُ خاناتٍ؛ والصفُّ صفرٌ لما لا يبلغه الابتداء)؛
  abD، abKhana   أبُ كلّ صنفٍ في شجرة البحث وخانتُه (الأبُ أصغرُ رقمًا)؛
  mawdiD         موضعُ الصنف من الرمز (0–6؛ والميّتُ 7)؛
  masafaD        طولُ أقصر إتمامٍ إلى مقبول (والميّتُ 15)، وkhutaD الخانةُ الأولى منه (0 إن كفت)؛
  fawasil        لكلّ موضعٍ لواحقُ تفرّق بين كلّ صنفين فيه (تُختار طمعًا من أعمدة القبول المبلوغة قلبًا).
الجدولُ دعوى لا برهان: `Nizam/AlaBitat.lean` يبرهن عليه بعينه مطابقةَ القانون، والبلوغَ، والفصلَ، والإتمام، فجدولٌ خاطئٌ لا يُبنى.

التشغيل: python3 -I scripts/bina_ala_bitat.py          (يكتب الملفّ)
         python3 -I scripts/bina_ala_bitat.py --check  (يقارن ولا يكتب؛ يخرج 1 إن اختلف)
         python3 -I scripts/bina_ala_bitat.py --tarmiz (حالاتُ أصغر آلةٍ بأربعة ترميزات، ولا يكتب: العددُ تابعٌ للترميز)
"""
import collections
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "scripts"))
from bina_hankel import qanun  # noqa: E402

HADAF = os.path.join(ROOT, "Nizam", "AlaBitatJadwal.lean")

# ترتيبُ الكتل: الرموزُ الـ128 اثنتان وثلاثون كتلةً رباعيّة، كلٌّ منها حاملٌ بحالاته الأربع بترتيبها، أو الحدُّ ("H" في أوّلها)، أو فارغة.
MUALAN = list(range(29)) + ["H", None, None]
# ترتيبٌ وُجد بالبحث (المراجعُ المستقلّ، 2026-12-28)، لا يُدّعى أنّه أفضلُها: به تنزل الآلةُ الدنيا عن المعلن.
AKHAR = [None, "H", 2, None, 7, 28, 25, 8, 12, 11, 15, 13, 27, 4, 26, 0, 6, 9, 21, 5, 22, 17, 19, 14, 18, 3, 24, 20, 10, 16, 23, 1]

# وإسنادٌ للقيم رمزًا رمزًا بلا كتل، وُجد بالبحث نفسِه: حالاتُه دون 512، فتكفيه ذاكرةٌ من تسع خاناتٍ ثابتة.
ISNAD = [104, 106, 105, 60, 21, 22, 61, 20, 25, 26, 24, 92, 94, None, None, 93, 4, 6, 5, 76, 78, None, 10, 77, 89, 90, 88, 56, 68, 69, 70, 62,
         64, 66, 65, 112, 1, 2, 113, 0, 53, 54, 52, 28, 30, None, None, 29, 32, 34, 33, 96, 98, None, 8, 97, 57, None, 9, 58, 44, 45, 46, 114,
         40, 42, 41, 48, 109, 110, 49, 108, 13, 14, 12, 84, 86, None, None, 85, 36, 38, 37, 72, 74, None, None, 73, 81, 82, 80, 100, 16, 17, 18, 50,
         31, 59, 35, 55, 23, 7, 111, 39, 99, 75, 3, 67, 15, 87, 79, 19, 43, 83, 71, 91, 107, 51, 27, 95, 101, 11, 116, 102, 115, 103, 47, 63]


def tarmiz(kutal):
    """الرمزُ الذي تدلّ عليه كلُّ قيمةٍ من 128، وNone لما لا يدلّ على شيء."""
    code = []
    for k in kutal:
        code += [116, None, None, None] if k == "H" else [None if k is None else 4 * k + h for h in range(4)]
    return code


def aks(code):
    """القيمُ نفسُها مكتوبةً الأدنى أوّلًا: السبعُ المقروءةُ تدلّ على ما تدلّ عليه معكوستُها."""
    return [code[int(format(i, "07b")[::-1], 2)] for i in range(128)]


def ala(code=None):
    """الأزواجُ البالغةُ وانتقالُها وقبولُها؛ و‎`code`‎ ما تدلّ عليه كلُّ قيمةٍ من 128 (والمعلنُ إن لم يُعطَ)."""
    d, T = qanun()
    F = d["final_waqf"]
    code = tarmiz(MUALAN) if code is None else code

    def khatwa(s, b):
        q, m = s
        m = 2 * m + b
        if m < 128:
            return q, m
        a = code[m - 128]
        return (96 if a is None else T[q][a]), 1

    start = (0, 1)
    rutba = {start: 0}
    kull = [start]
    naql = []
    i = 0
    while i < len(kull):
        row = []
        for b in (0, 1):
            t = khatwa(kull[i], b)
            if t not in rutba:
                rutba[t] = len(kull)
                kull.append(t)
            row.append(rutba[t])
        naql.append(row)
        i += 1
    qabul = [m == 1 and F[q] for q, m in kull]
    return kull, naql, qabul


def adna(naql, qabul):
    """تنعيمُ مور، ثمّ ترقيمُ الأصناف بالبحث عرضًا من صنف الابتداء."""
    n = len(naql)
    P = [int(x) for x in qabul]
    while True:
        ids = {}
        Q = [ids.setdefault((P[s], P[naql[s][0]], P[naql[s][1]]), len(ids)) for s in range(n)]
        if len(ids) == len(set(P)):
            break
        P = Q
    N = len(set(P))
    T, A = [None] * N, [False] * N
    for s in range(n):
        T[P[s]] = (P[naql[s][0]], P[naql[s][1]])
        A[P[s]] = qabul[s]
    raqm = {P[0]: 0}
    order = [P[0]]
    ab = [(0, 0)]
    i = 0
    while i < len(order):
        for b in (0, 1):
            t = T[order[i]][b]
            if t not in raqm:
                raqm[t] = len(order)
                order.append(t)
                ab.append((i, b))
        i += 1
    assert len(order) == N
    sinf = [raqm[P[s]] for s in range(n)]
    T2 = [tuple(raqm[t] for t in T[c]) for c in order]
    A2 = [A[c] for c in order]
    return sinf, T2, A2, ab


def itmam(T, A):
    """طولُ أقصر إتمامٍ لكلّ صنف (قلبًا من المقبول)، والخانةُ الأولى منه."""
    N = len(T)
    d = [0 if A[c] else None for c in range(N)]
    qalb = collections.defaultdict(list)
    for c in range(N):
        for b in (0, 1):
            qalb[T[c][b]].append(c)
    dq = collections.deque(c for c in range(N) if A[c])
    while dq:
        c = dq.popleft()
        for p in qalb[c]:
            if d[p] is None:
                d[p] = d[c] + 1
                dq.append(p)
    kh = [0] * N
    for c in range(N):
        if d[c]:
            kh[c] = 0 if d[T[c][0]] == d[c] - 1 else 1
    return d, kh


def fawasil(T, A, mawdi):
    """لكلّ موضعٍ p لواحقُ طولُها ‎−p‎ على باقي السبع تفرّق بين أصنافه."""
    N = len(T)
    asl = 0
    for c in range(N):
        if A[c]:
            asl |= 1 << c

    def qabl(col, b):
        r = 0
        for c in range(N):
            if col >> T[c][b] & 1:
                r |= 1 << c
        return r

    amida = {asl: ()}
    hafa = [asl]
    while hafa:
        jadid = []
        for col in hafa:
            for b in (0, 1):
                c2 = qabl(col, b)
                if c2 and c2 not in amida:
                    amida[c2] = (b,) + amida[col]
                    jadid.append(c2)
        hafa = jadid
    kull = sorted(amida.items(), key=lambda kv: (len(kv[1]), kv[1]))
    makhraj = []
    for p in range(7):
        items = [(w, col) for col, w in kull if (p + len(w)) % 7 == 0]
        kutal = [[c for c in range(N) if mawdi[c] == p]]
        mukhtar = []
        while any(len(b) > 1 for b in kutal):
            hayy = [b for b in kutal if len(b) > 1]
            afdal = None
            for w, col in items:
                s = 0
                for b in hayy:
                    k = sum(col >> c & 1 for c in b)
                    s += k * (len(b) - k)
                if s and (afdal is None or s * (len(afdal[1]) + 2) > afdal[0] * (len(w) + 2)):
                    afdal = (s, w, col)
            assert afdal, p
            _, w, col = afdal
            mukhtar.append(w)
            jadid = []
            for b in kutal:
                for x in ([c for c in b if col >> c & 1], [c for c in b if not col >> c & 1]):
                    if x:
                        jadid.append(x)
            kutal = jadid
        makhraj.append(mukhtar)
    return makhraj


def rass(xs, w):
    n = 0
    for i, x in enumerate(xs):
        assert 0 <= x < 1 << w
        n |= x << (w * i)
    return n


def jadwal():
    kull, naql, qabul = ala()
    sinf, T, A, ab = adna(naql, qabul)
    N = len(T)
    mayyit = [c for c in range(N) if T[c] == (c, c) and not A[c]]
    assert len(mayyit) == 1
    mayyit = mayyit[0]
    mawdi = [7] * N
    for (q, m), c in zip(kull, sinf):
        if c != mayyit:
            p = m.bit_length() - 1
            assert mawdi[c] in (7, p)
            mawdi[c] = p
    d, kh = itmam(T, A)
    assert d[mayyit] is None and all(x is not None for c, x in enumerate(d) if c != mayyit)
    masafa = [15 if x is None else x for x in d]
    assert max(x for x in d if x is not None) < 15
    saff = [[0] * 128 for _ in range(97)]
    for (q, m), c in zip(kull, sinf):
        saff[q][m] = c
    fw = fawasil(T, A, mawdi)
    return dict(N=N, mayyit=mayyit, T=T, A=A, ab=ab, mawdi=mawdi, masafa=masafa, khuta=kh, saff=saff, fawasil=fw,
                azwaj=len(kull))


def nass(j):
    b = lambda w: "[" + ", ".join("true" if x else "false" for x in w) + "]"
    s = [f"""/-! مولَّدٌ بـ `python3 -I scripts/bina_ala_bitat.py` على مرآة `SLGE.Law.δ` (`scripts/bina_hankel.py`)؛ لا يُحرَّر يدويًّا.
الآلةُ الدنيا لقانون الجملة على الخانات: {j['N']} صنفًا من {j['azwaj']} زوجًا بالغًا ‎(حالةُ القانون، ما قُرئ من الرمز)‎. الجداولُ مرصوفةٌ في أعداد:
خانةُ الصنف c في الموضع ‎w·c‎ بعرض w. دعوى يبرهن عليها `Nizam/AlaBitat.lean` بعينها. -/

namespace Nizam.AlaBitatJadwal

/-- عددُ الأصناف. -/
def adadAsnaf : Nat := {j['N']}
/-- الصنفُ الميّت: لا لاحقةَ تُتمّه. -/
def mayyit : Nat := {j['mayyit']}
/-- الصنفُ بعد الخانة 0 (عرضُه 10). -/
def naql0 : Nat := {rass([t[0] for t in j['T']], 10):#x}
/-- الصنفُ بعد الخانة 1 (عرضُه 10). -/
def naql1 : Nat := {rass([t[1] for t in j['T']], 10):#x}
/-- القبول (عرضُه 1). -/
def qabulD : Nat := {rass([int(x) for x in j['A']], 1):#x}
/-- أبُ الصنف في شجرة البحث من الابتداء (عرضُه 10). -/
def abD : Nat := {rass([a for a, _ in j['ab']], 10):#x}
/-- خانةُ الصنف من أبيه (عرضُه 1). -/
def abKhana : Nat := {rass([b_ for _, b_ in j['ab']], 1):#x}
/-- موضعُ الصنف من الرمز، والميّتُ 7 (عرضُه 3). -/
def mawdiD : Nat := {rass(j['mawdi'], 3):#x}
/-- طولُ أقصر إتمام، والميّتُ 15 (عرضُه 4). -/
def masafaD : Nat := {rass(j['masafa'], 4):#x}
/-- الخانةُ الأولى من أقصر إتمام (عرضُه 1). -/
def khutaD : Nat := {rass(j['khuta'], 1):#x}
/-- لكلّ حالةٍ من 0 إلى 96 أصنافُ ‎(q، m)‎ لكلّ ‎m < 128‎ (عرضُه 10؛ والصفُّ صفرٌ لما لا يبلغه الابتداء). -/
def saffPhi : List Nat := [
  {(','+chr(10)+'  ').join(f"{rass(r, 10):#x}" for r in j['saff'])}]
/-- لكلّ موضعٍ من 0 إلى 6 لواحقُ تفرّق بين كلّ صنفين فيه ({'، '.join(str(len(x)) for x in j['fawasil'])} لاحقة). -/
def fawasil : List (List (List Bool)) := [
  {(','+chr(10)+'  ').join('[' + (','+chr(10)+'   ').join(b(w) for w in x) + ']' for x in j['fawasil'])}]

end Nizam.AlaBitatJadwal
"""]
    return "".join(s)


def main():
    if "--tarmiz" in sys.argv:
        for ism, code in (("المعلن", tarmiz(MUALAN)), ("القيمُ نفسُها، الأدنى أوّلًا", aks(tarmiz(MUALAN))),
                          ("ترتيبٌ آخرُ للحوامل والحدّ", tarmiz(AKHAR)), ("إسنادٌ آخرُ للرموز", ISNAD)):
            _, naql, qabul = ala(code)
            print(f"{ism}\t{len(adna(naql, qabul)[1])}")
        return 0
    j = jadwal()
    out = nass(j)
    if "--check" in sys.argv:
        old = open(HADAF, encoding="utf-8").read() if os.path.exists(HADAF) else ""
        print("مطابق" if old == out else "مختلف")
        return 0 if old == out else 1
    open(HADAF, "w", encoding="utf-8").write(out)
    print(f"أصناف {j['N']}، ميّت {j['mayyit']}، أزواج {j['azwaj']}، أطولُ إتمام {max(x for x in j['masafa'] if x < 15)}، "
          f"لواحق {[len(x) for x in j['fawasil']]}، خاناتُها {sum(len(w) for x in j['fawasil'] for w in x)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
