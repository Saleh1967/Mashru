#!/usr/bin/env python3
"""التغييرُ المعرفيّ (Nizam/TaghyirMarifi.lean، Nizam/AtharTaghyir.lean، والأداة `taghyir` = Qari/Taghyir.lean).

١. أمثلةٌ باليد على ملفّ قاعدة: الواقعةُ بشهاداتها المختصرة، والتكرارُ، والسحبُ، والترتيب، ومثالُ المرفق على قواعده؛ والثنائيُّ واقعةً: المقبولُ بما وُضع له،
   والناقصُ والمردودُ لا يزيدان، وكلُّ ثنائيٍّ من خانةٍ إلى سبعٍ واقعة، والمقبولُ منها بصياغةٍ كُتبت هنا (خليّةٌ دون 116 متحرّكةٌ حاملُها ليس الألف).
٢. عرّافٌ مستقلٌّ كُتب هنا (إغلاقٌ على مجموعاتٍ بلا سلسلة، لا نقلَ لدوالّ Lean): قواعدُ عشوائيّةٌ ببذرةٍ ثابتة، والتغييرُ والساقطُ مجموعتاه، وكلُّ شهادةٍ
   يُعاد فحصُها هنا خطوةً خطوة: كلُّ قولٍ فيها أصلٌ أو شاهدٌ أو نتيجةُ قانونٍ في الملفّ سبقته مقدّماتُه، وآخرُها القولُ نفسُه.
٣. جدولُ المبرهنات: عددُ الساقط بسحب كلّ مبرهنةٍ هو عددُ ما يبلغها في الصلات معكوسةً (بحثٌ على الرسم، لا مسحة)، على `jadawil/mubarhanat.tsv` كلِّه وعلى جدولٍ
   باليد؛ والأسماءُ بـ`--ism`؛ وأثرُ الوحدات خارجها.
٤. المدخلُ المعيب: خروجُ 2 بلا مخرج، وأوّلُ سطر الخطأ سببُه.
٥. الاقتباساتُ من الكتب المختومة في `hawkama/المعرفة_المحسوبة_المرخصة.md` بأسطرها، إن حضر المودَع.
والعرّافُ وصياغةُ المقبول كتبهما البنّاءُ نفسُه، فاتّفاقُهما مع الأداة يكشف خطأَ نقلٍ لا خطأَ فهمٍ مشترك.
الطفرات P2099–P2116 (قُتلت 18 من 18 بـ`tafrat_juz.py` على 19e697d بلا مودَع، 2026-12-29؛ وما تغيّر بعده وثائقُ وهذا الرأس لا شفرة):
- يقتلها البناء: P2099–P2103 في `Nizam/TaghyirMarifi.lean`، وP2104–P2106 في `Nizam/TaghyirBurhan.lean`، وP2107–P2109 في `Nizam/AtharTaghyir.lean`.
- ويقتلها هذا الاختبار، والفحصُ القاتل من تشغيله على نسخةٍ لكلّ طفرة: P2110 وP2111 بـ١ و٢ معًا، وP2112 وP2115 بـ٣، وP2113 وP2116 بـ٤، وP2114 بـ١. ولا طفرةَ
  تعزل ٢ ولا ٥.
التشغيل: python3 -I tahaqquq/test_taghyir.py
"""
import os, random, re, subprocess, sys, tempfile
R = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(R, ".lake/build/bin/taghyir")
nfail = nchk = 0


def chk(c, m):
    global nfail, nchk
    nchk += 1
    if not c:
        nfail += 1
        print("فشل:", m[:600])


def run(*a):
    r = subprocess.run([BIN, *a], capture_output=True, text=True, encoding="utf-8")
    return r.returncode, r.stdout, r.stderr


def milaf(nass):
    with tempfile.TemporaryDirectory() as d:
        p = os.path.join(d, "q.tsv")
        with open(p, "w", encoding="utf-8") as f:
            f.write(nass)
        return run("--qaida", p)


if not os.path.exists(BIN):
    print("الأداة taghyir غيرُ مبنيّة")
    sys.exit(1)

# ١ ------------------------------------------------------------------ باليد
MURFAQ = """# مثالُ المرفق (§7) على قواعده
qanun\tفاعليّة\tضارب\tحدث\tفاعل
qanun\tمفعوليّة\tمضروب\tحدث\tمفعول
qanun\tمطلق\tقوّة\tحدث\tنمط المطلق
qanun\tمرّة\tمتكرّر\tحدث\tنمط المرّة
waqia\tضربًا شديدًا\tحدث\tفاعل\tمفعول\tنمط المطلق\tشديد
waqia\tهي ثانيةً\tحدث\tفاعل\tمفعول\tنمط المطلق\tشديد
waqia\tضربةً\tنمط المرّة
sahb\tالفاعل\tفاعل
"""
c, o, e = milaf(MURFAQ)
chk(c == 0 and e == "", f"١ خروج {c}: {e}")
chk(o.splitlines() == [
    "usul\t0\tqawanin\t4\thal\t0",
    "waqia\tضربًا شديدًا\t8",
    "+\tحدث\tحدث", "+\tفاعل\tفاعل", "+\tمفعول\tمفعول", "+\tنمط المطلق\tنمط المطلق", "+\tشديد\tشديد",
    "+\tضارب\tحدث؛ فاعل؛ ضارب ⟸ فاعليّة(حدث، فاعل)",
    "+\tمضروب\tحدث؛ مفعول؛ مضروب ⟸ مفعوليّة(حدث، مفعول)",
    "+\tقوّة\tحدث؛ نمط المطلق؛ قوّة ⟸ مطلق(حدث، نمط المطلق)",
    "waqia\tهي ثانيةً\t0",
    "waqia\tضربةً\t2",
    "+\tنمط المرّة\tنمط المرّة",
    "+\tمتكرّر\tحدث؛ نمط المرّة؛ متكرّر ⟸ مرّة(حدث، نمط المرّة)",
    "sahb\tالفاعل\t2", "-\tفاعل", "-\tضارب"], "١ مثالُ المرفق:\n" + o)

# سلسلةٌ من خطوتين، وقانونٌ مكتوبٌ قبل ما يحتاج إليه، وطريقان إلى نتيجةٍ فلا يُسقطها سحبُ أحدهما
SILSILA = """asl\tأ
qanun\tق٢\tج\tب
qanun\tق١\tب\tأ\tو
qanun\tق٣\tج\tز
waqia\tو١\tو
waqia\tو٢\tز
sahb\tس١\tو
sahb\tس٢\tز
"""
c, o, e = milaf(SILSILA)
chk(o.splitlines() == [
    "usul\t1\tqawanin\t3\thal\t1",
    "waqia\tو١\t3", "+\tو\tو", "+\tب\tأ؛ و؛ ب ⟸ ق١(أ، و)", "+\tج\tأ؛ و؛ ب ⟸ ق١(أ، و)؛ ج ⟸ ق٢(ب)",
    "waqia\tو٢\t1", "+\tز\tز",
    "sahb\tس١\t2", "-\tو", "-\tب",
    "sahb\tس٢\t2", "-\tز", "-\tج"], "١ السلسلة والطريقان:\n" + o)

# والسحبُ من الأصول نفسِها، والحالُ بعده تبقى لما بعده
c, o, e = milaf("asl\tأ\nqanun\tق\tب\tأ\nsahb\tس\tأ\nwaqia\tو\tأ\n")
chk(o.splitlines() == ["usul\t1\tqawanin\t1\thal\t2", "sahb\tس\t2", "-\tأ", "-\tب", "waqia\tو\t2", "+\tأ\tأ", "+\tب\tأ؛ ب ⟸ ق(أ)"], "١ سحبٌ ثمّ ردّ:\n" + o)

# والثنائيُّ واقعةً: «كَتَبَ» 32 ثمّ 72 ثمّ 104، كلٌّ في سبع خاناتٍ أعلاها أوّلًا
KTB = "".join(format(x, "07b") for x in (32, 72, 104))
THUNAI = f"""wadaa\t{KTB}\tكتب\tماضٍ
qanun\tق\tحدث\tكتب\tماضٍ
thunai\tأ\t{KTB}
thunai\tب\t{KTB}
thunai\tج\t{KTB[:-1]}
thunai\tد\t{'1' * 7}
thunai\tه\t{format(108, '07b')}
"""
c, o, e = milaf(THUNAI)
chk(c == 0 and o.splitlines() == [
    "usul\t0\tqawanin\t1\thal\t0",
    "thunai\tأ\tmaqbul\t3", "+\tكتب\tكتب", "+\tماضٍ\tماضٍ", "+\tحدث\tكتب؛ ماضٍ؛ حدث ⟸ ق(كتب، ماضٍ)",
    "thunai\tب\tmaqbul\t0", "thunai\tج\tnaqis\t0", "thunai\tد\tmardud\t0", "thunai\tه\tmaqbul\t0"], "١ الثنائيُّ واقعةً:\n" + o + e)
KULL = [format(i, f"0{n}b") for n in range(1, 8) for i in range(2 ** n)]
MAQBUL = {format(4 * h + k, "07b") for h in range(29) for k in range(3) if h != 2}   # الألفُ ثالثُ الحوامل (Dal/Makharij.lean)
chk(len(KULL) == 254 and len(MAQBUL) == 84, "١ عددُ الثنائيّات")
for badhra in (1, 2):
    saff = KULL * 2
    random.Random(badhra).shuffle(saff)
    c, o, e = milaf("".join(f"wadaa\t{b}\tق{b}\n" for b in sorted(MAQBUL)) + "".join(f"thunai\tو\t{b}\n" for b in saff))
    ruia, muntazar = set(), []
    for b in saff:
        jadid = b in MAQBUL and b not in ruia
        hukm = "maqbul" if b in MAQBUL else "naqis" if len(b) < 7 and any(m.startswith(b) for m in MAQBUL) else "mardud"
        muntazar.append(f"thunai\tو\t{hukm}\t{int(jadid)}")
        if jadid:
            muntazar.append(f"+\tق{b}\tق{b}")
        ruia.add(b)
    chk(c == 0 and o.splitlines()[1:] == muntazar, f"١ كلُّ ثنائيٍّ إلى سبع خاناتٍ (البذرة {badhra})")


# ٢ ------------------------------------------------------------------ العرّاف
def ighlaq(qaw, usul):
    hal = set(usul)
    while True:
        zad = {n for _, n, m in qaw if n not in hal and set(m) <= hal}
        if not zad:
            return hal
        hal |= zad


def fahs_shahada(qaw, mashhud, qawl, nass):
    """كلُّ خطوةٍ في الشهادة: أصلٌ أو شاهد، أو نتيجةُ قانونٍ في الملفّ سبقت مقدّماتُه؛ وآخرُها القول."""
    thabit, akhir = set(), None
    for k in nass.split("؛ "):
        g = re.fullmatch(r"(\S+) ⟸ (\S+)\((.*)\)", k)
        if g:
            m = tuple(g[3].split("، ")) if g[3] else ()
            if (g[2], g[1], m) not in qaw or not set(m) <= thabit:
                return False
            akhir = g[1]
        else:
            if k not in mashhud:
                return False
            akhir = k
        thabit.add(akhir)
    return akhir == qawl


rng = random.Random(20261229)
adad_waqai = adad_zaid = adad_saqit = 0
for hala in range(120):
    n = rng.randint(3, 14)
    P = [f"ق{i}" for i in range(n)]
    qaw = []
    for i in range(rng.randint(0, 2 * n)):
        qaw.append((f"ن{i}", rng.choice(P), tuple(rng.sample(P, rng.randint(0 if rng.random() < 0.05 else 1, min(3, n))))))
    usul = rng.sample(P, rng.randint(0, n // 3))
    satr = [f"asl\t{x}" for x in usul] + ["\t".join(("qanun", a, b, *m)) for a, b, m in qaw]
    ahdath = []
    for j in range(rng.randint(1, 5)):
        naw = "sahb" if rng.random() < 0.4 else "waqia"
        ahdath.append((naw, f"و{j}", rng.sample(P, rng.randint(1, min(3, n)))))
    rng.shuffle(satr)
    c, o, e = milaf("\n".join(satr + ["\t".join((a, b, *w)) for a, b, w in ahdath]) + "\n")
    chk(c == 0, f"٢ خروج {c}: {e}")
    asatir = o.splitlines()
    A = set(usul)
    chk(asatir[0] == f"usul\t{len(usul)}\tqawanin\t{len(qaw)}\thal\t{len(ighlaq(qaw, A))}", "٢ سطرُ الحال " + asatir[0])
    i = 1
    for naw, ism, w in ahdath:
        qabl = ighlaq(qaw, A)
        B = A | set(w) if naw == "waqia" else A - set(w)
        baad = ighlaq(qaw, B)
        farq = baad - qabl if naw == "waqia" else qabl - baad
        chk(asatir[i] == f"{naw}\t{ism}\t{len(farq)}", f"٢ {hala} {asatir[i]} ≠ {naw} {ism} {len(farq)}")
        satrs = [x.split("\t") for x in asatir[i + 1:i + 1 + len(farq)]]
        chk({x[1] for x in satrs} == farq and len(satrs) == len(farq), f"٢ {hala} {ism}: {satrs} ≠ {farq}")
        if naw == "waqia":
            chk(all(x[0] == "+" and fahs_shahada(qaw, B, x[1], x[2]) for x in satrs), f"٢ شهادة {hala} {ism}: {satrs}")
            adad_waqai += 1
            adad_zaid += len(farq)
        else:
            chk(all(x[0] == "-" for x in satrs), f"٢ علامةُ السحب {satrs}")
            adad_saqit += len(farq)
        i += 1 + len(farq)
        A = B
    chk(i == len(asatir), "٢ أسطرٌ زائدة")
chk(adad_waqai > 100 and adad_zaid > 200 and adad_saqit > 50, f"٢ العيّنةُ ضعيفة: {adad_waqai} {adad_zaid} {adad_saqit}")

# ٣ ------------------------------------------------------------------ جدولُ المبرهنات
RAS = "raqm\trutba\tism\twahda\tfurud\tmuqaddimat"


def balig(M):
    """لكلّ صفٍّ: ما يبلغه في الصلات معكوسةً، ومعه هو."""
    ila = [[] for _ in M]
    for i, m in enumerate(M):
        for x in m:
            ila[x].append(i)
    out = []
    for t in range(len(M)):
        marra, saff = {t}, [t]
        while saff:
            for y in ila[saff.pop()]:
                if y not in marra:
                    marra.add(y)
                    saff.append(y)
        out.append(marra)
    return out


J = [l.split("\t") for l in open(os.path.join(R, "jadawil/mubarhanat.tsv"), encoding="utf-8").read().split("\n")[1:] if l]
M = [[int(x) for x in f[5].split(",")] if f[5] != "-" else [] for f in J]
B = balig(M)
JAD = os.path.join(R, "jadawil/mubarhanat.tsv")
c, o, e = run("--jadwal", JAD, "--adad")
chk(c == 0 and o.splitlines() == [f"{i}\t{len(b)}" for i, b in enumerate(B)], f"٣ أعدادُ الساقط ({c}) {e}")
a = max(range(len(B)), key=lambda i: (len(B[i]), -i))
c, o, e = run("--jadwal", JAD, "--ism", J[a][2])
chk(c == 0 and set(o.splitlines()) == {J[i][2] for i in B[a]} and len(o.splitlines()) == len(B[a]), "٣ أسماءُ الساقط")
c, o, e = run("--jadwal", JAD)
T = [x.split("\t") for x in o.splitlines()]
fi = lambda x, y: sum(x <= len(b) <= y for b in B)
chk(c == 0 and T[0] == ["mubarhanat", str(len(J)), "silat", str(sum(map(len, M))), "bila_sahb", "0"], "٣ السطرُ الأوّل " + o[:200])
chk(T[1] == ["wahdaha", str(fi(1, 1)), "2-10", str(fi(2, 10)), "11-100", str(fi(11, 100)), "101+", str(fi(101, len(J)))], "٣ التوزيع")
martab = sorted(range(len(B)), key=lambda i: (-len(B[i]), i))[:12]
chk(T[2:14] == [["mubarhana", str(len(B[i])), J[i][2]] for i in martab], "٣ أكثرُها حملًا")
W = {}
for i, f in enumerate(J):
    W.setdefault(f[3], []).append(i)
atharW = {w: len(set().union(*(B[i] for i in l))) - len(l) for w, l in W.items()}
chk(T[14] == ["wahadat", str(len(W)), "la_tahmil", str(sum(v == 0 for v in atharW.values()))], "٣ الوحدات")
chk(T[15:] == [["wahda", str(v), w, str(len(W[w]))] for w, v in sorted(atharW.items(), key=lambda t: (-t[1], t[0].encode()))[:12]], "٣ أثرُ الوحدات")

YAD = RAS + "\n0\t0\tا\tو١\t0\t-\n1\t0\tب\tو١\t0\t-\n2\t1\tج\tو٢\t0\t0,1\n3\t2\tد\tو٢\t0\t2\n4\t1\tه\tو٣\t0\t1\n"
with tempfile.TemporaryDirectory() as d:
    p = os.path.join(d, "j.tsv")

    def jadwal(nass, *a):
        with open(p, "w", encoding="utf-8") as f:
            f.write(nass)
        return run("--jadwal", p, *a)

    chk(jadwal(YAD, "--adad") == (0, "0\t3\n1\t4\n2\t2\n3\t1\n4\t1\n", ""), "٣ الجدولُ باليد")
    c, o, e = jadwal(YAD)
    chk("wahadat\t3\tla_tahmil\t2" in o and "wahda\t3\tو١\t2" in o, "٣ وحداتُ الجدول باليد: " + o)
    chk(jadwal(YAD, "--ism", "ج")[1].split() == ["ج", "د"], "٣ --ism باليد")

    # ٤ -------------------------------------------------------------- المعيب
    for nass, sabab in [
        ("", "رأسُ الجدول غيرُ المعروف"),
        (YAD.replace("raqm", "رقم"), "رأسُ الجدول غيرُ المعروف"),
        (YAD.replace("2\t1\tج", "7\t1\tج"), "رقمُ الصفّ ليس موضعَه (سطر 4)"),
        (YAD.replace("\t0,1\n", "\t0,2\n"), "مقدّمةٌ ليست قبل صفّها (سطر 4)"),
        (YAD.replace("\t0,1\n", "\t0,س\n"), "مقدّمةٌ ليست رقمًا (سطر 4)"),
        (YAD.replace("\tو٣\t0\t1\n", "\tو٣\t0\n"), "حقولُ الصفّ ليست ستّة (سطر 6)"),
    ]:
        c, o, e = jadwal(nass)
        chk((c, o) == (2, "") and e.startswith("taghyir: " + sabab), f"٤ «{sabab}»: {c} {o[:80]} {e[:200]}")
    c, o, e = jadwal(YAD, "--ism", "غائب")
    chk((c, o) == (2, "") and e.startswith("taghyir: لا مبرهنةَ بهذا الاسم: غائب"), "٤ اسمٌ غائب")
    c, o, e = jadwal(YAD, "--akhar")
    chk((c, o) == (2, "") and e.startswith("taghyir: الاستعمال"), "٤ وسيطٌ مجهول")
for nass, sabab in [
    ("asl\t\n", "حقلٌ فارغ (سطر 1)"),
    ("asl\tأ\nasl\tأ\tب\n", "سطرٌ لا يُعرف (سطر 2)"),
    ("aslu\tأ\n", "سطرٌ لا يُعرف (سطر 1)"),
    ("qanun\tق\n", "سطرٌ لا يُعرف (سطر 1)"),
    ("waqia\tو\n", "واقعةٌ بلا قول (سطر 1)"),
    ("thunai\tو\t012\n", "ليس ثنائيًّا (سطر 1)"),
    ("thunai\tو\t01\t1\n", "سطرٌ لا يُعرف (سطر 1)"),
    ("wadaa\t01\tق\n", "وضعٌ لثنائيٍّ غيرِ مقبول (سطر 1)"),
    (f"wadaa\t{KTB}\tق\nwadaa\t{KTB}\tك\n", "وضعٌ مكرَّر (سطر 2)"),
    ("asl\tأ\n\n# شرح\nsahb\tس\n", "سحبٌ بلا قول (سطر 4)"),
]:
    c, o, e = milaf(nass)
    chk((c, o) == (2, "") and e.startswith("taghyir: " + sabab), f"٤ «{sabab}»: {c} {o[:80]} {e[:200]}")
for a in [(), ("--qaida",), ("--jadwal",), ("--qaida", "/la/yujad")]:
    c, o, e = run(*a)
    chk((c, o) == (2, "") and e.startswith("taghyir: " + ("ملفٌّ لا يُقرأ" if len(a) == 2 else "الاستعمال")), f"٤ {a}: {c} {e[:120]}")

# ٥ ------------------------------------------------------------------ الاقتباسات
MUDAA = os.environ.get("MUDAA_DIR") or os.path.join(R, ".mudaa")
WATHIQA = open(os.path.join(R, "hawkama/المعرفة_المحسوبة_المرخصة.md"), encoding="utf-8").read()
IQTIBAS = re.findall(r"«([^«»]+)» \(`([a-z0-9]+\.txt)` س(\d+)\)", WATHIQA)
fuhis = 0
for nass, kitab, satr in IQTIBAS:
    p = os.path.join(MUDAA, kitab)
    if os.path.exists(p):
        with open(p, encoding="utf-8") as f:
            chk(nass in f.read().split("\n")[int(satr) - 1], f"٥ «{nass}» ليس في {kitab} س{satr}")
        fuhis += 1
print(f"٥ اقتباسات: {len(IQTIBAS)}، فُحص منها على المودَع {fuhis}")
print(f"test_taghyir: {nchk - nfail}/{nchk}")
sys.exit(1 if nfail else 0)
