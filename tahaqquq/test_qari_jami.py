"""القارئُ على الجداول المختومة (`jami`، Qari/Jami.lean) وجدولُ الأدوات والمبنيّات (Jisr/Adawat.lean).

١. الجداولُ المضمَّنة: بصمةُ جدول الأدوات في Lean هي المختومةُ في mudaat/sijill.json «معلومات-سابقة»، وعددُ صفوفه؛ وسبعةُ صفوفٍ منه باليد.
٢. جذورُ أربعَ عشرةَ كلمةً بتوقّعٍ باليد (الجذرُ الصحيح بين المرشَّحين، وما لا يكون منهم)، ومنها المعتلُّ والمدغمُ والرباعيّ.
٣. الجداولُ بالختم وحده: جدولا الجنس والمثال يُبنيان هنا ببصمتيهما المختومتين فيُقرآن بصفّيهما، وما غاب يُسمّى، ونسخةٌ مغيَّرةٌ من جدول الجنس تُترك باسمها ولا تُقرأ.
٤. صفوفُ العوامل المئة والأسماء الستّة، والردُّ باسمه، و«لا حكم»، والاستعمالُ الخاطئ خروجٌ بـ2.
٥. التوليدُ (`--tawlid`): أربعةُ جذوعٍ باليد.
٦. بالمودَعات (إن حضرت): الجداولُ السبعةُ مقروءةٌ كلُّها، وAdawatJadwal.lean وadawat.tsv بايتًا، وأعدادُ القياس على شطرَي القرآن. كاشفٌ بلا طفرة.
QATALA
"""
import hashlib, json, os, re, subprocess, sys, tempfile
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

    # ٣
    jd = os.path.join(TMP, "j")
    os.mkdir(jd)
    subprocess.run([sys.executable, "-I", os.path.join(R, "scripts/bina_jadawil_rabt.py"), jd], check=True, capture_output=True)
    c, o = run(jd, "الْوَلَدُ ذَهَبَ")
    hal = {x[1]: x[2] for x in o if x[0] == "jadwal_hal"}
    chk(c == 0 and hal["جدول الجنس — القطعة الأولى"] == "مختوم مقروء" and hal["جدول اللزوم من شبكة المعاجم"] == "متروك: غائب"
        and hal["جدول الأدوات والمبنيّات — القطعة الأولى"] == "مختوم مضمَّن" and len(hal) == 10, f"٣ أحوالُ الجداول {hal}")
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
            chk([x[2] for x in o if x[0] == "jadwal_hal"] == ["مختوم مضمَّن"] * 3 + ["مختوم مقروء"] * 7, "٦ الجداولُ كلُّها")
        if os.path.exists(os.path.join(D, "quranic-corpus-morphology-0.4.txt")):
            for s, q in (("أ", [2715, 270, 406, 1690]), ("ب", [2651, 274, 418, 1668])):
                r = subprocess.run([sys.executable, "-I", os.path.join(R, "scripts/qiyas_ilal.py"), D, s, "--rasm"], capture_output=True, text=True)
                g = [int(x) for x in re.findall(r"وبعدُ (\d+) من", r.stdout)]
                chk(g == q, f"٦ القياسُ على «{s}»: {g}")
        z = "؛ وعلى المودَعات"
if nfail:
    print(f"القارئ على الجداول: فشل {nfail} من {nchk}")
    sys.exit(1)
print(f"القارئ على الجداول: {nchk}/{nchk}{z}")
