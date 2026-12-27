"""اختبارُ تناهي اللفظ المفرد: `Jisr/TanahiMufrad.lean` والأداة `mufrad` (`Qari/Mufrad.lean`).

١. العددُ بكلّ طولٍ من عرّافٍ هنا مستقلٍّ عن آلة الحالات: قانونُ المقاطع مكتوبًا قيودًا على السلسلة (لا `δ`)، بتعدادٍ تامٍّ للأطوال 1 و2 و3
   (116³ سلسلة)، ويُقابَل بمخرج `mufrad --adad`. وللأطوال 4–7 بعدٍّ على ذيلِ خليّتين من القيود نفسِها.
٢. مخرجُ الأداة على ثماني كلماتٍ بتوقّعٍ باليد (الحدودُ الأربعة، والاشتقاقُ ونسبُ كلّ خليّة).
٣. الاستعمالُ الخاطئ: خروجٌ بـ2 بلا مخرج.
٤. المبرهناتُ الإحدى والأربعون في Audit.lean، والعددُ في `adad_sabaa` مجموعُ ما حسبه العرّاف.
٥. بالمودَع (إن حضر ببصمته): سندُ حدّ السبعة في الكتاب (س18479–18480) والألفيّة (س1174 وس1178)، وحروفُ الزيادة العشرة (س18541).

الطفرات P1970–P1978 (tafrat_juz.py على ede2640 بلا مودَع، 9 من 9): P1970–P1974 قتلها lake build في Jisr/TanahiMufrad.lean، وP1975–P1978 هذا الاختبار.
وما لا طفرةَ له: ٤ (الأسماءُ في Audit.lean والعددُ في نصّ المبرهنة) و٥ (الأسانيد)، فحصٌ بلا طفرة.
"""
import hashlib, json, os, re, subprocess, sys
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(ROOT, ".lake/build/bin/mufrad")
nfail = nchk = 0


def chk(c, m):
    global nfail, nchk
    nchk += 1
    if not c:
        nfail += 1
        print("فشل:", m)


def run(*a):
    r = subprocess.run([BIN, *a], capture_output=True, text=True)
    return r.returncode, r.stdout


# مخارجُ الحوامل بترتيب `Dal.hawamil` وأحجامِها (سيبويه؛ Dal/Makharij.lean)
AHJAM = [3, 2, 2, 1, 1, 3, 1, 1, 1, 1, 3, 3, 3, 1, 3]
MAKHRAJ = [i for i, n in enumerate(AHJAM) for _ in range(n)]
ALIF, YA, WAW = 2, 11, 28
MADD = {0: ALIF, 1: WAW, 2: YA}


def mamnu(a, b):
    """حاملان مختلفان من مخرجٍ واحد، ليس فيهما حرفُ علّة."""
    return a != b and MAKHRAJ[a] == MAKHRAJ[b] and not {a, b} & {ALIF, YA, WAW}


def nawat(p, c):
    """نوعُ الساكن c بعد متحرّكٍ حالتُه p: مدٌّ أو مُغلِق أو ممتنع (الألفُ لا تكون إلّا مدًّا بعد فتحة)."""
    if MADD[p] == c:
        return "madd"
    return None if c == ALIF else "sakin"


def yaqbal(l):
    """القانونُ على السلسلة: كلُّ مقطعٍ متحرّكٌ (غيرُ ألف) تتبعه سواكنُه."""
    i, n = 0, len(l)
    qabl = None                                     # مُغلِقُ المقطع السابق ونوعُه
    while i < n:
        c, h = divmod(l[i], 4)
        if h == 3 or c == ALIF:
            return False
        if qabl:
            naw, k = qabl
            if naw == "cvc" and mamnu(k, c):
                return False
            if naw == "cvvc" and k != c:            # ساكنٌ بعد مدٍّ لا يُوصل إلّا بإدغام
                return False
            if naw == "akhir":
                return False
        i += 1
        s = []
        while i < n and l[i] % 4 == 3:
            s.append(l[i] // 4)
            i += 1
        if not s:
            qabl = None
            continue
        t = nawat(h, s[0])
        if t is None or (len(s) > 1 and ALIF in s[1:]):
            return False
        if t == "madd":
            if len(s) == 1:
                qabl = None
            elif len(s) == 2:
                qabl = ("cvvc", s[1])
            elif len(s) == 3:
                qabl = ("akhir", 0)
            else:
                return False
        else:
            if len(s) == 1:
                qabl = ("cvc", s[0])
            elif len(s) == 2:
                qabl = ("akhir", 0)
            else:
                return False
    return n > 0


def adad_kull(nmax):
    """العدُّ بالطول بتجميع المقاطع: للمقطع مبدؤه (حامل) ومُغلِقُه، بلا رقم حالة."""
    haw = [c for c in range(29) if c != ALIF]
    # f[n][x]: عددُ السلاسل بطول n المقبولةُ وقفًا بعد سياق x؛ السياق: None أو ("cvc",k) أو ("cvvc",k)
    f = {}

    def F(n, x):
        if n == 0:
            return 1
        if (n, x) in f:
            return f[n, x]
        if x is None:
            m = 28
        elif x[0] == "cvc":
            m = sum(1 for c in haw if not mamnu(x[1], c))
        else:
            m = 1
        t = 0
        for h in range(3):
            t += F(n - 1, None)
            if n >= 2:
                t += F(n - 2, None)                                             # مدّ
                t += sum(F(n - 2, ("cvc", k)) for k in haw if k != MADD[h])     # ساكن
            if n >= 3:
                t += sum(F(n - 3, ("cvvc", k)) for k in haw)                    # مدٌّ ثمّ ساكن
            if n == 3:
                t += 27 * 28 if h else 28 * 28                                  # ساكنان آخرًا
            if n == 4:
                t += 28 * 28                                                    # مدٌّ وساكنان آخرًا
        f[n, x] = m * t
        return f[n, x]
    return [0] + [F(n, None) for n in range(1, nmax + 1)]


def main():
    if not os.path.exists(BIN):
        print("test_tanahi: الأداة غير مبنيّة (lake build mufrad)")
        return 1
    # ١
    kull = adad_kull(7)
    tam = [0, sum(yaqbal([a]) for a in range(116)), sum(yaqbal([a, b]) for a in range(116) for b in range(116)),
           sum(yaqbal([a, b, c]) for a in range(116) if a % 4 < 3 for b in range(116) for c in range(116))]
    chk(kull[:4] == tam, f"العرّافان مختلفان: {kull[:4]} {tam}")
    rc, out = run("--adad", "7")
    chk(rc == 0 and out.splitlines() == [f"tul\t{i}\t{c}" for i, c in enumerate(kull)] + [f"majmu\t{sum(kull)}"],
        "العددُ بالطول يخالف العرّاف")
    # ٢: الخليّة = 4×الحامل + الحالة، والحواملُ بترتيب Dal: ك=8 ت=18 ب=26 و=28 ق=7 ل=13 د=17 ء=0 ا=2
    B = {
        "32,72,104": ("نعم\tنعم\tنعم\tنعم", ["-\t8,18,26\t-\tأصل1 أصل2 أصل3"]),                                   # كَتَبَ
        "112,32,11,72,104,75": ("نعم\tنعم\tنعم\tنعم", ["112\t8,18,26\t75\tسابقة أصل1 زيادة أصل2 أصل3 لاحقة"]),    # وَكَاتَبَتْ
        "32,75,72,104": ("نعم\tنعم\tنعم\tنعم", ["-\t8,18,26\t-\tأصل1 أصل2 أصل2 أصل3"]),                          # كَتَّبَ
        "0,35,72,104": ("نعم\tنعم\tنعم\tنعم", ["-\t8,18,26\t-\tزيادة أصل1 أصل2 أصل3"]),                          # أَكْتَبَ
        "28,11,55,73": ("نعم\tلا\tلا\tلا", None),                                                                # قَالْتُ
        "106,59,75": ("نعم\tلا\tلا\tنعم", None),                                                               # بِنْتْ: وقفٌ لا وصل
        "68,75": ("نعم\tنعم\tنعم\tنعم", None),                                                                 # دَتْ: التجاورُ يمنعه الوصلُ بنفسه لا الفصل
        "35,72,104": ("لا\tلا\tلا\tلا", None),                                                                    # كْتَبَ
    }
    rc, out = run(*B)
    tawaqqu = []
    for k, (h, ds) in B.items():
        tawaqqu.append(f"hudud\t{k}\t{h}")
        tawaqqu += [f"ishtiqaq\t{d}" for d in ds] if ds else ["ishtiqaq\tلا"]
    chk(rc == 0 and out.splitlines() == tawaqqu, "مخرجُ الكلمات:\n" + out)
    # ٣
    for a in ([], ["x"], ["--adad"], ["--adad", "13"], ["32", "1,,2"]):
        rc, out = run(*a)
        chk(rc == 2 and out == "", f"استعمالٌ خاطئ {a}: {rc}")
    # ٤
    src = open(os.path.join(ROOT, "Jisr/TanahiMufrad.lean"), encoding="utf-8").read()
    aud = open(os.path.join(ROOT, "Audit.lean"), encoding="utf-8").read().splitlines()
    thm = re.findall(r"^theorem (\w+)", src, re.M)
    chk(len(thm) == 41, f"عددُ المبرهنات {len(thm)}")
    for t in thm:
        chk(f"#print axioms Jisr.TanahiMufrad.{t}" in aud, f"{t} ليست في Audit.lean")
    m = re.search(r"\(murakhkhasHatta 7\)\.length = (\d+)", src)
    chk(m and int(m.group(1)) == sum(kull), "العددُ في adad_sabaa غيرُ مجموع العرّاف")
    # ٥
    d = os.environ.get("MUDAA_DIR") or os.path.join(ROOT, ".mudaa")
    sij = open(os.path.join(ROOT, "mudaat/sijill.json"), encoding="utf-8").read()
    tukhutti = []
    for f, mada in (("sibawayhi.txt", [(18479, 18480, "فالثلاثة أكثر ما تبلغ بالزيادة سبعة أحرف وهي أقصى الغاية"), (18541, 18541, "وهي عشرة أحرف")]),
                    ("alfiyya.txt", [(1174, 1174, "وإن يزد فيه فما سبعا عدا"), (1178, 1178, "وإن يزد فيه فما ستا عدا")])):
        p = os.path.join(d, f)
        if not os.path.exists(p):
            tukhutti.append(f)
            continue
        b = open(p, "rb").read()
        chk(hashlib.sha256(b).hexdigest() in sij, f"{f} ليس مختومًا ببصمته")
        L = b.decode("utf-8").split("\n")
        for a, z, q in mada:
            s = " ".join(re.sub(r"^(~~|# )", "", x) for x in L[a - 1:z])
            chk(q in s, f"{f} س{a}: {q}")
    print(f"test_tanahi: {nchk} فحصًا، {nfail} فشل" + (f"؛ تُخطّي السندُ في {'، '.join(tukhutti)}" if tukhutti else "؛ والسندُ في أسطره"))
    return 1 if nfail else 0


if __name__ == "__main__":
    sys.exit(main())
