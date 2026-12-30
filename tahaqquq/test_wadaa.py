#!/usr/bin/env python3
"""ما تودِعه الجملةُ في المعرفة (Nizam/IdaaNass.lean، Nizam/IdaaTaghyir.lean، والأداة `taghyir --nass` و`--qaida` بأسطر `nass` و`nassthunai`).

١. جملٌ بمتوقَّعٍ كُتب باليد من المواصفة (`tahaqquq/wadaa/jumal.txt`)؛ ومعها الواوُ والفاءُ قبلها لا تغيّران ما تودِعه، إلّا ما سُمّي بسببه.
   ومخرجُه كما هو على 36 جملةً قد يخالفه فيها قارئٌ أو يُعلم أنّه ناقصٌ فيها (`tahaqquq/wadaa/khilaf.txt`): حارسُ تراجع.
٢. مولِّداتٌ كُتبت بقواعد التصريف والإعراب (`tahaqquq/wadaa/muwallid.py`): تصريفُ مئة بناء، وأسماءٌ من أوزانٍ شتّى في اثني عشر قالبًا، وألفُ جملةٍ ببذرةٍ ثابتة؛ وما خالفه المحرّكُ منها مكتوبٌ
   بمتوقَّعه وسببه، والمتوقَّعُ فيه «لا حكم» أو أقلُّ ممّا بُنيت عليه الجملة: لا زيادةَ.
٣. النصُّ واقعةً في ملفّ قاعدة: أقوالُ كلّ جملةٍ من متوقَّعها باليد باسمها، والتغييرُ والساقطُ مجموعتاه بإغلاقٍ كُتب هنا، وكلُّ شهادةٍ يُعاد فحصُها؛ والسحبُ باسمها كأنّها لم تُقرأ؛ والاسمان لا يلتبسان.
   والنصُّ ببتّات بايتاته: حكمُه حكمُ النصّ نفسِه، وكلُّ قلبٍ لبتٍّ فيه نصٌّ إذا وفقط إذا قبله فاكُّ UTF-8 الصارم في بايثون، وما ليس نصًّا لا يودِع.
٤. ما بقي موقوفًا بشاهده (`?`)، والمدخلُ المعيب: خروجُ 2 بلا مخرج، وأوّلُ سطر الخطأ سببُه.
والمتوقَّعُ في ١ والمولِّداتُ كتبها البنّاءُ نفسُه، ورأى مخرجَ المحرّك على أكثر الجمل أو نظائرها قبل كتابته، والمستثنَيات في ٢ كُتبت أسبابُها بعد المقابلة: فاتّفاقُها مع المحرّك حارسُ تراجعٍ
ويكشف خطأَ شفرةٍ لا خطأَ فهمٍ مشترك. والشاهدُ المستقلُّ ضابطُه المجمَّد (`tahaqquq/dawabit/wadaa/`).
الطفرات P2143–P2233 (على المحرّك والتغيير والمقارنة والأداة)؛ وقاتلُ كلٍّ يُكتب هنا بعد تشغيلها، لا قبله.
التشغيل: python3 -I tahaqquq/test_wadaa.py
"""
import importlib.util, os, random, subprocess, sys, tempfile, unicodedata
R = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(R, ".lake/build/bin/taghyir")
_s = importlib.util.spec_from_file_location("muwallid", os.path.join(R, "tahaqquq/wadaa/muwallid.py"))
muwallid = importlib.util.module_from_spec(_s)
_s.loader.exec_module(muwallid)
nfail = nchk = 0


def chk(c, m):
    global nfail, nchk
    nchk += 1
    if not c:
        nfail += 1
        if nfail <= 60:
            print("فشل:", m[:600])


def run(naw, nass, ism="q.tsv"):
    with tempfile.TemporaryDirectory() as d:
        p = os.path.join(d, ism)
        with open(p, "w", encoding="utf-8") as f:
            f.write(nass)
        r = subprocess.run([BIN, naw, p], capture_output=True, text=True, encoding="utf-8")
    return r.returncode, r.stdout, r.stderr


# ما تودِعه الجملة: (القوّة، الزمن، علاقاتُها مجموعةً)، أو («لا_يودِع»، السبب، ∅)، أو («لا_حكم»، «»، ∅)
def min_yad(s):
    ras, _, alaqat = s.strip().partition(":")
    a, _, b = ras.partition(" ")
    return a, b, frozenset(x.strip() for x in alaqat.split("؛") if x.strip())


def aqwal(h):
    """خواصُّ الواقعة مكتوبةً بلا اسمها: لكلّ علاقةٍ قول؛ والمنفيُّ قولٌ واحدٌ باجتماعها (علاقاتُه مرتّبةً هنا)."""
    q, z, l = h
    if q == "مثبت":
        return {f"{z}: {a}" for a in l}
    return {f"{z}: ليس معًا ({'، '.join(sorted(l))})"} if q == "منفي" else set()


def rattib(qawl):
    """علاقاتُ المنفيّ مرتّبةً، ليُقابَل القولُ بالقول."""
    a, f, b = qawl.partition(": ليس معًا (")
    return a + f + "، ".join(sorted(b[:-1].split("، "))) + ")" if f else qawl


def min_ada(f, zaid):
    """حكمُ الأداة من خاناته، وعلاقاتُه من أسطر ما زاد (بلا أسمائها)."""
    if f[0] != "يودِع":
        return f[0], f[1] if len(f) > 1 else "", frozenset()
    l = [x.split(": ", 1) for x in zaid]
    chk({z for z, _ in l} <= {f[2]}, f"زمنُ العلاقات {f} {zaid}")
    if f[1] == "منفي":
        chk(len(l) == 1 and l[0][1].startswith("ليس معًا (") and l[0][1].endswith(")"), f"قولُ المنفيّ {zaid}")
        return "منفي", f[2], frozenset(l[0][1][len("ليس معًا ("):-1].split("، "))
    return f[1], f[2], frozenset(a for _, a in l)


def jumal(nusus):
    """أحكامُ الجمل بترتيبها من `--nass`، وما بقي موقوفًا في كلٍّ."""
    c, o, e = run("--nass", "\n".join(nusus) + "\n", "masdar.txt")
    chk(c == 0 and e == "", f"--nass خروج {c}: {e[:200]}")
    asatir = [s.split("\t") for s in o.splitlines()]
    ahkam, zaid, mawquf = [], [], []
    for f in asatir[1:]:
        if f[0] == "jumla":
            chk(f[1] == str(len(ahkam) + 1), f"رقمُ الجملة {f}")
            ahkam.append(f[2:])
            zaid.append([])
            mawquf.append([])
        else:
            chk(f[0] in "+?" and ahkam, f"سطرٌ {f}")
            (zaid if f[0] == "+" else mawquf)[-1].append(f[1] if f[0] == "+" else tuple(f[1:]))
    for a, z in zip(ahkam, zaid):
        chk(a[-1] == str(len(z)) == str(len(set(z))), f"عددُ ما زاد {a} {z}")
    H = [min_ada(a[:-1], z) for a, z in zip(ahkam, zaid)]
    adad = [sum(h[0] in x for h in H) for x in (("مثبت", "منفي"), ("لا_يودِع",), ("لا_حكم",))]
    chk(len(H) == len(nusus) and asatir[0] == ["masdar", "masdar.txt", "jumal", str(len(nusus)), "yudi", str(adad[0]), "la_yudi", str(adad[1]), "la_hukm", str(adad[2])], f"السطرُ الأوّل {asatir[:1]}")
    return H, mawquf


# ١ ------------------------------------------------------------------ باليد
with open(os.path.join(R, "tahaqquq/wadaa/jumal.txt"), encoding="utf-8") as f:
    YAD = [tuple(x.strip() for x in s.split("|")) for s in f.read().splitlines() if s and s[0] not in "#@"]
chk(len(YAD) == len({j for j, _ in YAD}) >= 450, f"١ عددُ الجمل {len(YAD)}")
H = dict(zip([j for j, _ in YAD], jumal([j for j, _ in YAD])[0]))
for j, m in YAD:
    chk(H[j] == min_yad(m), f"١ «{j}»: المتوقَّع {m}، والمخرج {H[j]}")
# الواوُ والفاءُ قبل الجملة رابطان؛ إلّا أن تكون الواوُ قسمًا، أو تصير الكلمةُ بهما لفظًا آخر
RABT = {"وَالْوَلَدِ قَائِمٌ": "الواوُ للقسم", "وَقِفِي فِي الدَّارِ": "اسمٌ من «وقف» بياء المتكلّم"}
SABIQA = [(r + j, j) for j, _ in YAD for r in ("وَ", "فَ") if j[0] not in "اوف"]
for (rj, j), h in zip(SABIQA, jumal([x for x, _ in SABIQA])[0]):
    chk((h == H[j]) != (rj in RABT), f"١ الرابط «{rj}»: {h} ≠ {H[j]}")
# ومخرجُه كما هو حيث قد يخالفه قارئٌ للنطاق (كُتب قبل قراءة حالات الضابط): حارسُ تراجع
with open(os.path.join(R, "tahaqquq/wadaa/khilaf.txt"), encoding="utf-8") as f:
    KHILAF = [tuple(x.strip() for x in s.split("|")) for s in f.read().splitlines() if s and s[0] not in "#@"]
chk(len(KHILAF) == 36 and all(len(x) == 3 and all(x) for x in KHILAF), f"١ب عددُ الجمل {len(KHILAF)}")
for (j, m, _), h in zip(KHILAF, jumal([x[0] for x in KHILAF])[0]):
    chk(h == min_yad(m), f"١ب «{j}»: {m} ← {h}")

# ٢ ------------------------------------------------------------------ المولِّدات
# ما للكلمة وجهٌ آخرُ من جذرٍ في المعجمين لم يُولَّد هنا، فالمتوقَّعُ «لا حكم»
WAJH = {
    "قِيلَا قِيلُوا": "أمرٌ من «قيل»", "خِيفَا خِيفُوا": "أمرٌ من «خيف»", "نِيمَا نِيمُوا": "أمرٌ من «نيم»", "عِيدَا عِيدُوا": "أمرٌ من «عيد»", "قِيدَا قِيدُوا": "أمرٌ من «قيد»",
    "حُبَّ حُبَّا حُبُّوا": "أمرٌ من «حبب» بضمّ عينه", "خِفْنَ خِفْنَا": "أمرٌ من «وخف»", "نِمْنَ نِمْنَا": "أمرٌ من «ونم»", "عِدْنَ عِدْنَا": "ماضٍ من «عيد»", "جِدْنَ جِدْنَا": "ماضٍ من «جيد»",
    "ضَعْنَا": "ماضٍ على فَعْنَل من «ضعو»", "أَقِمْنَ أَقِمْنَا": "ماضٍ من «ءقم»", "أَخِفْنَ أَخِفْنَا": "ماضٍ من «ءخف»", "أَعِدْنَ أَعِدْنَا": "ماضٍ من «ءعد»",
    "يَسِرْنَ": "ماضٍ من «يسر»", "يَنَمْنَ": "ماضٍ من «ينم»", "تَبِعْنَ": "ماضٍ من «تبع»", "تَنَمْنَ": "ماضٍ من «تنم»", "تَقُدْنَ": "ماضٍ من «تقد»",
    "انْقَدْنَا": "أمرٌ من «نقد» بضميرٍ منصوب"}
# والجملُ: المتوقَّعُ بعد المقابلة، وسببُه
MUSTATHNA = {
    "يَوْمُهُ قَائِمٌ": ("لا_حكم", "«يَوْمُهُ» مضارعٌ من «ومه»"),
    "ذَهَبَ الْوَلَدُ إِلَى الْعَطْشَانِ": ("لا_حكم", "أقربُ قراءتيه مثنّى «عَطْش» مرفوعًا، ولا يصلح في موضعه"),
    "لَمَّا تَنَمْنَ مِنَ الْمَقُولَيْنِ": ("لا_حكم", "«تَنَمْنَ» ماضٍ من «تنم»، و«لمّا» قبله ظرف"),
    "فَتَنَامُكُمَا قَيْسٌ مِنْ مَطْبَخِ شَدِيدٍ عَلَيْهَا": ("لا_حكم", "«تَنَام» اسمٌ على فَعَال")}
nfc = lambda s: unicodedata.normalize("NFC", s)                  # ترتيبُ الشدّة وحركتها لا يفرّق
WAJH = {nfc(w): ("لا_حكم", s) for l, s in WAJH.items() for w in l.split()}
MUSTATHNA = {nfc(j): x for j, x in MUSTATHNA.items()}
mustamal = set()
for ism, l, istithna in (("التصريف", muwallid.afal(), WAJH), ("القوالب", list(muwallid.asma()), MUSTATHNA), ("الجمل", muwallid.jumal(1000, 20261230), MUSTATHNA)):
    H2 = jumal([j for j, _ in l])[0]
    chk(len(l) == {"التصريف": 4892, "القوالب": 2616, "الجمل": 1000}[ism], f"٢ {ism}: {len(l)}")
    for (j, m), h in zip(l, H2):
        x = istithna.get(nfc(j))
        chk(h == min_yad(x[0] if x else m), f"٢ {ism} «{j}»: المتوقَّع {x[0] if x else m}، والمخرج {h}")
        if x:                                                   # المستثنى أقلُّ ممّا بُني عليه، لا زيادةَ فيه
            mustamal.add(nfc(j))
            a, b = min_yad(x[0]), min_yad(m)
            chk(a[0] == "لا_حكم" or a[:2] == b[:2] and a[2] < b[2], f"٢ المستثنى «{j}»")
chk(mustamal == set(WAJH) | set(MUSTATHNA), "٢ مستثنًى لا يقع")

# ٣ ------------------------------------------------------------------ النصُّ واقعةً
def ighlaq(qaw, usul):
    s = set(usul)
    while True:
        z = {n for _, n, m in qaw if n not in s and all(p in s for p in m)}
        if not z:
            return s
        s |= z


def shahada(qaw, mashhud, qawl, nass):
    """الشهادةُ خطوةً خطوة: مشهودٌ، أو نتيجةُ قانونٍ باسمه من مقدّماته بعد أن سبقته؛ وآخرُها القول."""
    sabaqa = []
    for x in nass.split("؛ "):
        n, f, y = x.partition(" ⟸ ")
        if f:
            i, _, m = y.partition("(")
            m = [rattib(p) for p in qasm(m[:-1])]
            if not any(i == a and rattib(n) == b and m == c for a, b, c in qaw) or not all(p in sabaqa for p in m):
                return False
        elif rattib(n) not in mashhud:
            return False
        sabaqa.append(rattib(n))
    return bool(sabaqa) and sabaqa[-1] == qawl


def qasm(s):
    """مقدّماتُ الخطوة مفصولةً بـ«، » خارج الأقواس."""
    l, d = [""], 0
    for i, c in enumerate(s):
        d += (c == "(") - (c == ")")
        if c == "،" and d == 0:
            l.append("")
        elif not (c == " " and l[-1] == "" and len(l) > 1):
            l[-1] += c
    return l


def tashghil(qaw, amal):
    """يقابل مخرجَ `--qaida` بالإغلاق المكتوب هنا؛ وamal: (النوع، الاسم، النصُّ أو الثنائيّ، المتوقَّعُ من النصّ أو None إن لم يكن نصًّا)."""
    nass = "".join(f"qanun\t{a}\t{b}\t" + "\t".join(m) + "\n" for a, b, m in qaw) + "".join("\t".join(x[:3] if x[0] != "sahb" else x[:2]) + "\n" for x in amal)
    c, o, e = run("--qaida", nass)
    chk(c == 0 and e == "", f"٣ خروج {c}: {e[:300]}")
    Q = [(a, rattib(b), [rattib(p) for p in m]) for a, b, m in qaw]
    asatir, i, hal = [s.split("\t") for s in o.splitlines()], 1, {}
    for naw, ism, t, h in amal:
        qabl = ighlaq(Q, set().union(*hal.values()) if hal else set())
        if naw == "sahb":
            hal.pop(ism)
        else:
            hal[ism] = {f"{ism}: {x}" for x in aqwal(h)} if h else set()
        mashhud = set().union(*hal.values()) if hal else set()
        baad = ighlaq(Q, mashhud)
        farq = qabl - baad if naw == "sahb" else baad - qabl
        f = asatir[i] if i < len(asatir) else ["لا سطر"]
        ras = [naw, ism] if naw == "sahb" else ["nass", ism] + (["ليس_نصًّا"] if h is None else ["يودِع", h[0], h[1]] if h[0] in ("مثبت", "منفي") else [x for x in h[:2] if x])
        chk(f == ras + [str(len(farq))], f"٣ {f} ≠ {ras} {len(farq)}")
        i += 1
        s = asatir[i:i + len(farq)]
        i += len(farq)
        chk({rattib(x[1]) for x in s if len(x) > 1} == farq and len(s) == len(farq), f"٣ {naw} {ism}: {s} ≠ {farq}")
        chk(all(x[0] == ("-" if naw == "sahb" else "+") for x in s), f"٣ العلامة {s[:2]}")
        if naw != "sahb":
            chk(all(shahada(Q, mashhud, rattib(x[1]), x[2]) for x in s if len(x) > 2), f"٣ شهادةُ {ism}: {s}")
    chk(i == len(asatir), f"٣ أسطرٌ زائدة {asatir[i:i + 2]}")
    return o


r = random.Random(20261230)
MUKHTAR = [YAD[int(r.random() * len(YAD))] for _ in range(160)]
adad_qawanin = 0
for w in range(8):
    # عشرون جملةً بأسمائها (وقد تتكرّر الجملةُ باسمين)، وقوانينُ مقدّماتُها أقوالٌ منها ومن نتائجها، ثمّ سحبٌ وإعادةُ إيداع
    J = [(f"ج{i}", j, H[j]) for i, (j, _) in enumerate(MUKHTAR[20 * w:20 * w + 20])]
    A = sorted(f"{i}: {x}" for i, _, h in J for x in aqwal(h))
    qaw = []
    for k in range(12):
        m = sorted({(A + [q[1] for q in qaw])[int(r.random() * (len(A) + len(qaw)))] for _ in range(1 + int(r.random() * 2))})
        qaw.append((f"ق{k}", f"نتيجة{k}", m))
    adad_qawanin += len(qaw)
    amal = [("nass", i, j, h) for i, j, h in J]
    baqi = [i for i, _, _ in J]
    for _ in range(8):
        i = baqi.pop(int(r.random() * len(baqi)))
        amal.append(("sahb", i, None, None))
        if r.random() < 0.4:
            amal.append(("nass", i) + YAD[int(r.random() * len(YAD))][:1] + (None,))
            amal[-1] = amal[-1][:3] + (H[amal[-1][2]],)
            baqi.append(i)
    # الأقوالُ في القوانين تُكتب كما تكتبها الأداة؛ والمنفيُّ علاقاتُه بترتيبها فيها، فلا يُكتب هنا مقدّمةً إلّا المثبت
    qaw = [(a, b, [p for p in m if "ليس معًا" not in p] or [A[0] if "ليس معًا" not in A[0] else "لا يُشهد"]) for a, b, m in qaw]
    o = tashghil(qaw, amal)
    # كأنّها لم تُقرأ: حالُ آخرِ إيداعٍ بعد السحب حالُه في سجلٍّ لم تكن فيه
    if w < 3:
        i = amal[3][1]
        akhir = ("nass", "أخيرة", MUKHTAR[w][0], H[MUKHTAR[w][0]])
        bila = [x for x in amal if x[1] != i]
        x, y = tashghil(qaw, bila + [amal[3], ("sahb", i, None, None), akhir]), tashghil(qaw, bila + [akhir])
        chk(x[x.rindex("\nnass\tأخيرة"):] == y[y.rindex("\nnass\tأخيرة"):], f"٣ كأنّها لم تُقرأ {i}")
chk(adad_qawanin == 96, "٣ عددُ القوانين")
# النصُّ ببتّات بايتاته
bits = lambda b: "".join(f"{x:08b}" for x in b)
T = [j for j, m in YAD if min_yad(m)[0] in ("مثبت", "منفي")][:60]
tashghil([], [("nassthunai", f"ث{i}", bits(j.encode()), H[j]) for i, j in enumerate(T)])
naqs = maqbul = 0
aqlab, suwar = [], []
for k in range(600):
    b = bits(T[k % 60].encode())
    if k % 4 == 3:
        b = b[:int(r.random() * len(b))]                        # مقطوعًا
    else:
        for _ in range(1 + k % 2):
            i = int(r.random() * len(b))
            b = b[:i] + str(1 - int(b[i])) + b[i + 1:]
    try:
        t = bytes(int(b[i:i + 8], 2) for i in range(0, len(b), 8)).decode("utf-8") if len(b) % 8 == 0 else None
    except UnicodeDecodeError:
        t = None
    if t is not None and any(c in t for c in "\t\n\r"):
        continue
    aqlab.append((f"ق{k}", b, t))
    naqs, maqbul = naqs + (t is None), maqbul + (t is not None)
NUSUS = {t: h for t, h in zip([t for t in dict.fromkeys(t for _, _, t in aqlab if t)], jumal([t for t in dict.fromkeys(t for _, _, t in aqlab if t)])[0])}
tashghil([], [("nassthunai", i, b, None if t is None else NUSUS[t] if t else ("لا_حكم", "", frozenset())) for i, b, t in aqlab if b])
chk(naqs > 150 and maqbul > 150, f"٣ عددُ المقلوبات {naqs} {maqbul}")
# الاسمان لا يلتبسان: القولُ باسم جملته، والجملةُ نفسُها باسمين واقعتان
c, o, e = run("--qaida", "nass\tأ\tذَهَبَ زَيْدٌ\nnass\tب\tذَهَبَ زَيْدٌ\nsahb\tأ\n")
chk(o.splitlines() == ["usul\t0\tqawanin\t0\thal\t0", "nass\tأ\tيودِع\tمثبت\tمضى\t2", "+\tأ: مضى: حدث k1\tأ: مضى: حدث k1", "+\tأ: مضى: منه k2\tأ: مضى: منه k2",
                       "nass\tب\tيودِع\tمثبت\tمضى\t2", "+\tب: مضى: حدث k1\tب: مضى: حدث k1", "+\tب: مضى: منه k2\tب: مضى: منه k2", "sahb\tأ\t2", "-\tأ: مضى: حدث k1", "-\tأ: مضى: منه k2"], f"٣ الاسمان: {o}")

# ٤ ------------------------------------------------------------------ الموقوفُ، والمدخلُ المعيب
GHAIB, MUKHATAB = ("من الغائب", "شاهدُ تعيين"), ("من المخاطب", "شاهدُ تعيين")
for j, m in {"ذَهَبَ زَيْدٌ": [], "ضَرَبَ زَيْدٌ الرَّجُلَ": [("وقع الفعلُ على k3", "شاهدُ سياق")], "ضَرَبَهُ زَيْدٌ": [GHAIB], "ضَرَبَ غُلَامَهُ": [("وقع الفعلُ على k2+غائب", "شاهدُ سياق"), GHAIB],
             "ضَرَبْتَهُ": [MUKHATAB, GHAIB], "كِتَابُكَ جَدِيدٌ": [MUKHATAB], "لَمْ يَذْهَبْ زَيْدٌ": [("أيُّ علاقاتها انتفى", "شاهدُ تفصيل")], "لَمْ يَضْرِبْ زَيْدٌ الرَّجُلَ": [("أيُّ علاقاتها انتفى", "شاهدُ تفصيل")],
             "اضْرِبْهُ": [], "ذَهَبَ زَيْدٍ": []}.items():
    g = jumal([j])[1][0]
    chk(sorted(g) == sorted(m), f"٤ الموقوفُ في «{j}»: {g}")
c, o, e = run("--nass", "# تعليق\n\nذَهَبَ زَيْدٌ\n", "نصّ.txt")
chk(c == 0 and o.splitlines()[:2] == ["masdar\tنصّ.txt\tjumal\t1\tyudi\t1\tla_yudi\t0\tla_hukm\t0", "jumla\t1\tيودِع\tمثبت\tمضى\t2"], f"٤ ما يُتجاوز: {o}")
for nass, sabab in (("nass\tأ\n", "سطرٌ لا يُعرف"), ("nass\t\tذَهَبَ\n", "حقلٌ فارغ"), ("nass\tأ\t\n", "حقلٌ فارغ"), ("nassthunai\tأ\t0120\n", "ليس ثنائيًّا"), ("nassthunai\tأ\t\n", "حقلٌ فارغ"),
                    ("nass\tأ\tذَهَبَ\nnass\tأ\tخَرَجَ\n", "اسمٌ مودَعٌ لم يُسحب"), ("waqia\tأ\tق\nnassthunai\tأ\t01\n", "اسمٌ مودَعٌ لم يُسحب"), ("nass\tأ\tذَهَبَ\nsahb\tب\n", "سحبُ اسمٍ غيرِ مودَع")):
    c, o, e = run("--qaida", nass)
    chk((c, o) == (2, "") and e.startswith("taghyir: " + sabab), f"٤ «{sabab}»: {c} {o[:80]} {e[:200]}")
r2 = subprocess.run([BIN, "--nass", os.path.join(R, "ghaib.txt")], capture_output=True, text=True, encoding="utf-8")
chk((r2.returncode, r2.stdout) == (2, "") and r2.stderr.startswith("taghyir: ملفٌّ لا يُقرأ"), f"٤ ملفٌّ غائب: {r2}")

print(f"test_wadaa: {nchk - nfail}/{nchk}")
sys.exit(1 if nfail else 0)
