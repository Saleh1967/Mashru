"""فكُّ الرسم: لكلّ وحدةٍ (حرفٍ وعلاماته) بدائلُ من متتاليات الخانات (NABT)، والعدُّ على آلة القانون الخام بنهايات الوقف.
العدُّ هو `bwd_exact` (AwzanTayy) أماميًّا. البدائلُ معلنة، وما لا تحويه (الألفُ المحذوفةُ رسمًا) يُسمّى ولا يُخمَّن."""
import re, sys
from collections import Counter
sys.path.insert(0, "/home/claude/awzan7")
import ighlaq as I

UNIT = re.compile("([\u0621-\u063A\u0641-\u064A\u0671])([\u064B-\u0652\u0670]*)")
V = {"\u064e": 0, "\u064f": 1, "\u0650": 2, "\u0652": 3, "\u064b": 0, "\u064c": 1, "\u064d": 2}
SUN = set("تثدذرزسشصضطظلن")
NUN = 4 * 24 + 3
T = [[I.raw(q, 4 * I.TS[a // 4] + a % 4, I.conflict) for a in range(116)] for q in range(97)]
FIN = [I.FINAL_WAQF(q) for q in range(97)]


def units(t):
    return UNIT.findall(t.replace("\u0640", ""))


def article_lam(us):                       # موضعُ لام التعريف إن وُجدت: ال… أو [وفبك]ال… أو لل…
    L = [u[0] for u in us]
    if len(L) > 2 and L[0] in "اٱ" and L[1] == "ل":
        return 1
    if len(L) > 3 and L[0] in "وفبك" and L[1] in "اٱ" and L[2] == "ل":
        return 2
    if len(L) > 2 and L[0] == "ل" and L[1] == "ل":
        return 1
    return None


def unit_alts(us, i, tier, lam):
    L, M = us[i]
    n = len(us)
    if L == "آ":
        return [[4 * 28 + 0, 3]]
    if L in "اى" and "\u064b" in M:
        return [[NUN]]                                     # مقعدُ تنوين الفتح
    if L in "اٱ" and i == 0:
        cars, forced = [28], [0, 1, 2]                     # ألفُ الابتداء همزة (alif_vowel_dead، ibtida_no_sukun)
    elif L == "ٱ":
        return [[]]
    elif L == "إ":
        cars, forced = [28], [2]
    elif L in "أؤئء":
        cars, forced = [28], None
    elif L == "ى":
        cars, forced = [0, 27], None
    elif L == "ة":
        cars, forced = [2], None
    elif L in I.LET:
        cars, forced = [I.LET[L]], None
    else:
        return None
    st = [V[m] for m in M if m in V]
    states = st[:1] if st else (forced if forced is not None else [0, 1, 2, 3])
    sh, tan, dag = "\u0651" in M, any(m in "\u064b\u064c\u064d" for m in M), "\u0670" in M
    alts = []
    for c in cars:
        for s in states:
            alts.append(([4 * c + 3] if sh else []) + [4 * c + s] + ([NUN] if tan else []) + ([3] if dag else []))
    plain = not M
    if L == "ا" and i == 1 and us[0][0] in "وفبك" and plain:
        alts.append([])                                    # همزةُ وصلٍ بعد سابقة: ساقطةٌ في الدرج
    if lam is not None and i == lam and plain and i + 1 < n and us[i + 1][0] in SUN:
        alts.append([])                                    # لامٌ شمسيّة
    if lam is not None and i == lam + 1 and L in SUN and not sh:
        alts += [[4 * c + 3] + u for c in cars for u in alts if u]   # الشمسيُّ يُدغم فيه
    if tier >= 2 and plain:
        car = cars[0]
        if car not in (0, 28) and L not in "ى":
            alts += [[4 * car + 3, 4 * car + s] for s in range(3)]      # شدّةٌ مطويّة
        if i == n - 1 and L not in "اى":
            alts += [u + [NUN] for u in list(alts) if u and u[-1] % 4 < 3]   # تنوينٌ مطويّ
        if i == n - 1 and L == "ا" and i > 0:
            alts += [[], [NUN]]                              # ألفٌ فارقةٌ أو مقعدُ تنوين
    return alts


def alts_of(t, tier=1):
    us = units(t)
    if not us or "".join(u[0] + u[1] for u in us) != t.replace("\u0640", ""):
        return None
    lam = article_lam(us)
    out = []
    for i in range(len(us)):
        a = unit_alts(us, i, tier, lam)
        if a is None:
            return None
        out.append(a)
    return out


def count(alts):                            # العدُّ الأماميّ على الآلة الخام
    cnt = {0: 1}
    for A in alts:
        nxt = Counter()
        for q, k in cnt.items():
            for u in A:
                r = q
                for a in u:
                    r = T[r][a]
                    if r == 96:
                        break
                if r != 96:
                    nxt[r] += k
        cnt = nxt
        if not cnt:
            return 0
    return sum(k for q, k in cnt.items() if FIN[q])


def fiber(t):
    for tier in (1, 2):
        a = alts_of(t, tier)
        if a is None:
            return 0, -1
        n = count(a)
        if n:
            return n, tier
    return 0, 0
