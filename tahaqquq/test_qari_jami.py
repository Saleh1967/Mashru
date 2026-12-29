"""القارئُ على الجداول المختومة (`jami`، Qari/Jami.lean) وجدولُ الأدوات والمبنيّات (Jisr/Adawat.lean).

١. الجداولُ المضمَّنة: بصمةُ جدول الأدوات في Lean هي المختومةُ في mudaat/sijill.json «معلومات-سابقة»، وعددُ صفوفه؛ وسبعةُ صفوفٍ منه باليد.
٢. جذورُ أربعَ عشرةَ كلمةً بتوقّعٍ باليد (الجذرُ الصحيح بين المرشَّحين، وفي خمسٍ منها جذرٌ لا يكون منهم)، ومنها المعتلُّ والمدغمُ والرباعيّ؛
   وصورُ `tahaqquq/ilal_amthila.txt` يُردّ كلٌّ منها إلى جذره إلّا «سَيِّد» و«مَيِّت» (وزنُ «فَيْعِل» ليس في الجدول المختوم) وما يردّه القارئ (همزةُ وصلٍ بحركتها).
٣. الجداولُ بالختم وحده: جدولا الجنس والمثال يُبنيان هنا ببصمتيهما المختومتين فيُقرآن بصفّيهما، وما غاب يُسمّى، ونسخةٌ مغيَّرةٌ من جدول الجنس تُترك باسمها ولا تُقرأ.
٤. صفوفُ العوامل المئة والأسماء الستّة، والردُّ باسمه، و«لا حكم»، والاستعمالُ الخاطئ خروجٌ بـ2.
٥. التوليدُ (`--tawlid`): أربعةُ جذوعٍ باليد.
٦. بالمودَعات (إن حضرت): الجداولُ السبعةُ مقروءةٌ كلُّها بلا صفٍّ من المرجع المحجوب، وAdawatJadwal.lean وadawat.tsv بايتًا، وأعدادُ hawkama/قياس_الأوزان.md §٥ على شطرَي
   القرآن بالقراءتين (حارسُ تراجعٍ منسوخٌ من مخرج الأداة). كاشفٌ بلا طفرة.
الطفرات (شُغّلت معزولةً على نسخةٍ بلا مودَع 2026-12-28): هذا الاختبارُ يقتل P2000–P2006.
"""
import hashlib, json, os, re, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor
R = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(R, ".lake/build/bin/jami")
D = os.environ.get("MUDAA_DIR", "")
nfail = nchk = 0


def chk(c, m):
    global nfail, nchk
    nchk += 1
    if not c:
        nfail += 1
        print("فشل:", m)


def run(*a):
    r = subprocess.run([BIN, *a], capture_output=True, text=True)
    return r.returncode, [l.split("\t") for l in r.stdout.splitlines()]


def mil(t):
    p = os.path.join(TMP, "x")
    open(p, "w", encoding="utf-8").write(t)
    return p


with tempfile.TemporaryDirectory() as TMP:
    # ١
    nass = open(os.path.join(R, "Jisr/AdawatJadwal.lean"), encoding="utf-8").read()
    m = {x["milaf"]: x for x in json.load(open(os.path.join(R, "mudaat/sijill.json"), encoding="utf-8"))["sijill"]}["adawat.tsv"]
    chk(re.search(r'def basma : String := "(\w+)"', nass)[1] == m["sha256"] and m["hala"] == "مختوم" and m["naw"] == "معلومات-سابقة", "١ بصمةُ الأدوات أو ختمُها")
    sf = re.findall(r'^  ⟨\d+, "([^"]+)", \d+, "([^"]+)", "([^"]+)", \[([\d, ]+)\]⟩', nass, re.M)
    chk(len(sf) == 271, f"١ عددُ الصفوف {len(sf)}")
    # الخليّةُ 4×الحامل + الحالة: م 27، ن 14، ء 0، ل 13، ا 2، ث 24، و 28، ه 1
    for w, k in (("مِنْ", "110, 59"), ("إِنَّ", "2, 59, 56"), ("لَمْ", "52, 111"), ("ثُمَّ", "97, 111, 108"), ("إِلَى", "2, 52, 11"), ("هُوَ", "5, 112"), ("نَا", "56, 11")):
        chk(any(x[0] == w and x[3] == k for x in sf), f"١ صفُّ «{w}» وخلاياه")

    # ٢
    J = [("قَالَ", "ف:قول", None), ("بَاعَ", "ف:بيع", None), ("يَقُولُونَ", "ف:قول", "ف:كول"), ("يَعِدُ", "ف:وعد", None), ("مُسْتَقِيمٌ", "ا:قوم", "ف:قوم"), ("مَدَّ", "ف:مدد", None),
         ("قُلْنَ", "ف:قول", None), ("رَمَوْا", "ف:رمي", None), ("مُدَّكِرٍ", "ا:ذكر", None), ("دَحْرَجَ", "ف:دحرج", None), ("قَاضٍ", "ا:قضي", None), ("ذَهَبَتْ", "ف:ذهب", None),
         ("وَالْكِتَابِ", "ا:كتب", "ف:كتب"), ("الْقَلَمَ", "ا:قلم", "ف:قلم")]
    c, o = run("--judhur", mil("".join(w + "\n" for w, *_ in J)))
    chk(c == 0 and [x[0] for x in o] == [w for w, *_ in J], "٢ أسطرُ المخرج")
    for (w, n, l), x in zip(J, o):
        k = x[2].split()
        chk(n in k and l not in k, f"٢ «{w}»: {x[2]}")

    A = [l.split("|") for l in open(os.path.join(R, "tahaqquq/ilal_amthila.txt"), encoding="utf-8").read().split("\n") if l.strip() and l[0] != "#"]
    Q = [(w, ("ف:" if a[0] == "ف" else "ا:") + a[1].replace(" ", "")) for a in A for w in a[4].split("،")]
    p = mil("".join(w + "\n" for w, _ in Q))
    o, k = run("--judhur", p)[1], run("--khalaya", p)[1]
    B = [w for (w, j), x, y in zip(Q, o, k) if not y[1].startswith("مردودة") and j not in x[2].split()]
    chk(len(o) == len(Q) == 212 and B == ["سَيِّدُ", "مَيِّتُ"], f"٢ الأمثلةُ التي لا يخرج جذرُها: {B}")

    # ٣
    jd = os.path.join(TMP, "j")
    os.mkdir(jd)
    subprocess.run([sys.executable, "-I", os.path.join(R, "scripts/bina_jadawil_rabt.py"), jd], check=True, capture_output=True)
    c, o = run(jd, "الْوَلَدُ ذَهَبَ")
    hal = {x[1]: x[2] for x in o if x[0] == "jadwal_hal"}
    chk(c == 0 and hal["جدول الجنس — القطعة الأولى"] == "مختوم مقروء" and hal["جدول اللزوم من شبكة المعاجم"] == "متروك: غائب"
        and hal["جدول الأدوات والمبنيّات — القطعة الأولى"] == "مختوم مضمَّن" and len(hal) == 13, f"٣ أحوالُ الجداول {hal}")
    S = [x for x in o if x[0] == "jadwal"]
    chk(S == [["jadwal", "جدول الجنس — القطعة الأولى", "ولد", "1", "إنسان | الوليد: الصبي حين يولد"],
              ["jadwal", "جدول المثال — القطعة الأولى", "ذهب", "1", "السير | الذهاب: السير والمرور"]], f"٣ صفّا الجدولين {S}")
    p = os.path.join(jd, "jins.tsv")
    b = open(p, "rb").read()
    open(p, "wb").write(b.replace("إنسان".encode(), "حيوان".encode()))
    c, o = run(jd, "الْوَلَدُ")
    chk(any(x[0] == "jadwal_hal" and x[1].startswith("جدول الجنس") and "غيرُ المختومة" in x[2] for x in o) and not any(x[0] == "jadwal" for x in o), "٣ جدولٌ مغيَّرٌ قُرئ")

    # ٤
    c, o = run(TMP, "مِنْ أَبِي كتب تْتْتْ")
    chk(["amil", "35", "من"] in o and any(x[0] == "adat" and x[2:5] == ["مِنْ", "حرف", "جرّ"] for x in o), "٤ «مِنْ» عاملًا وأداة")
    chk(["sitta", "أب", "جرّ"] in o, "٤ «أَبِي» من الستّة")
    chk(any(x[0] == "kalima" and x[1] == "كتب" and x[2].startswith("مردودة: حرف بلا حركة") for x in o), "٤ الردُّ باسمه")
    chk(o[-1][0] == "la_hukm" and [x[0] for x in o].count("la_hukm") == 1, "٤ لا حكم")
    chk(run("--ghalat", "x")[0] == 2 and run()[0] == 2, "٤ الاستعمالُ الخاطئ")

    c, o = run(TMP, "أَمْسِ تَحْتَ")
    chk(["jadwal", "جدول الأزمنة", "أمس", "1", "-1 يوم | ماضٍ"] in o and ["jadwal", "جدول التجاور المكانيّ", "تحت", "1", "تحت | نقيضُه فوق"] in o, "٤ ألفاظُ الزمن والجهة")

    # ٥ الجذعُ أزواجُ حاملٍ×10 + حالة: «بَاعَ» من ب ي ع، «يَعِدُ» من و ع د، «كَتَبَ» من ك ت ب، و«كَتَبَ» من ق و ل لا
    c, o = run("--tawlid", mil("1\t26,11,3\t260,23,30\n2\t28,3,17\t110,32,171\n3\t8,18,26\t80,180,260\n4\t7,28,13\t80,180,260\n"))
    chk(o == [["1", "إعلال العين"], ["2", "حذف الواو فاءً"], ["3", "نعم"], ["4", "لا"]], f"٥ التوليد {o}")

    z = "؛ المودَعات غائبة"
    if D and os.path.exists(os.path.join(D, "adawat.tsv")) and os.path.exists(os.path.join(D, "sibawayhi.txt")):
        for a in ([D, "--check"], [D, "--lean", "--check"]):
            r = subprocess.run([sys.executable, "-I", os.path.join(R, "scripts/bina_adawat.py"), *a], capture_output=True, text=True)
            chk(r.returncode == 0, "٦ bina_adawat: " + (r.stdout + r.stderr)[-300:])
        if os.path.exists(os.path.join(D, "luzum_mujam.tsv")) and os.path.exists(os.path.join(D, "tashkil_mujam.tsv")):
            c, o = run(D, "كِتَابٌ")
            chk([x[2] for x in o if x[0] == "jadwal_hal"] == ["مختوم مضمَّن"] * 3 + ["مضمَّن بلا بصمةٍ تُقابَل"] * 3 + ["مختوم مقروء"] * 7, "٦ الجداولُ كلُّها")
            c, o = run(D, "كَتَبَ")
            chk(not any("quranic" in y or "MASAQ" in y for x in o for y in x), "٦ صفٌّ من المرجع المحجوب")
        if os.path.exists(os.path.join(D, "quranic-corpus-morphology-0.4.txt")):
            Q4 = (("أ", [], [2704, 2718, 2740, 269, 271, 303, 257, 406, 413, 645, 1536, 1828]), ("ب", [], [2637, 2654, 2674, 274, 275, 307, 273, 418, 422, 660, 1504, 1821]),
                  ("أ", ["--rasm"], [2701, 2715, 2736, 268, 270, 302, 257, 406, 413, 677, 1690, 1775]), ("ب", ["--rasm"], [2634, 2651, 2669, 273, 274, 306, 273, 418, 422, 688, 1668, 1767]))
            with ThreadPoolExecutor(min(4, os.cpu_count() or 1)) as majma:   # معًا: هي أكثرُ زمن هذا الاختبار
                N4 = list(majma.map(lambda x: subprocess.run([sys.executable, "-I", os.path.join(R, "scripts/qiyas_ilal.py"), D, x[0], *x[1]], capture_output=True, text=True), Q4))
            for (s, a, q), r in zip(Q4, N4):
                g = [int(x) for t in re.findall(r"قبلُ (\d+) وبعدُ (\d+) من (\d+)", r.stdout) for x in t]
                chk(g == q, f"٦ القياسُ على «{s}»: {g}")
        z = "؛ وعلى المودَعات"
_o = subprocess.run([BIN, "--ilal"], capture_output=True, text=True)
_L = [l.split("\t") for l in _o.stdout.splitlines()]
chk(_o.returncode == 0 and ["mithal", "قول", "28,11,52", "إعلال العين"] in _L and ["hala", "A39", "زيادة"] in _L and _L[-1] == ["ihsa", "86 0 3 0 0"] and sum(l[0] == "hala" for l in _L) == 89, "٧ أمثلةُ الإعلال وحالاتُ ضابطه (كاشف)")
if nfail:
    print(f"القارئ على الجداول: فشل {nfail} من {nchk}")
    sys.exit(1)
print(f"القارئ على الجداول: {nchk}/{nchk}{z}")
