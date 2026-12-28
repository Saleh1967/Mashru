"""المعرفةُ المحسوبةُ المرخَّصة على كلّ ثنائيّ: الأداةُ `marifa` (Qari/Marifa.lean) ودوالُّ `Nizam/MarifaMahsuba.lean`.

العرّافُ كتبه البنّاءُ نفسُه في بايثون بصياغتين للقانون، فاتّفاقُهما مع Lean يكشف خطأَ نقلٍ لا خطأَ فهمٍ مشترك:
- `murakhkhas` صياغةٌ أخرى بلا حالات: الجملةُ كلماتٌ، والكلمةُ مقاطعُ (متحرّكٌ وسواكنُه)، وشروطُها على المقاطع المتجاورة. وعليها وحدها أحكامُ ٣أ
  الثلاثة على كلّ ثنائيٍّ إلى 11 خانة، ومعرفةُ المقبول في ٣ و٦.
- `khutwa` إعادةُ كتابةٍ للقاعدة رمزًا رمزًا بحالات `SLGE/Law.lean` مسمّاةً بدل أرقامها، ومعها سببُ المنع بالاسم. وعليها ٣ (الأسبابُ والأطول)
  و٤ و٥؛ وتوافقُ الأولى على ما في ١.
والمخارجُ مكتوبةٌ باليد من جدول المالك (سيبويه، خمسةَ عشرَ مخرجًا). وما يفحصه (بلا مودَع):
١. الصياغتان تتّفقان: على كلّ سلسلةٍ إلى ثلاثة رموزٍ من أبجديّةٍ مختارة، وعلى آلاف السلاسل العشوائيّة (بذرةٌ ثابتة).
٢. حالاتٌ باليد: حكمُ كلٍّ منها وخانتُه وأسبابُه في الأداة؛ ولكلّ سببٍ من التسعة سلسلةُ رموزٍ يقف عندها العرّافُ به (فحصٌ للعرّاف لا للأداة: وأسبابُ
   الأداة عند خانةٍ قد تكون أكثر). (وتوقّعان منها أخطأتُهما في الكتابة الأولى فردّهما أوّلُ تشغيل، وصُحّحا بحساب الرموز التي تبدأ بما قُرئ لا بنسخ
   المخرج: «117» ابتداءً كان «عند 7 بسببٍ واحد» والرموزُ 116–119 كلُّها ممنوعةٌ منذ الخامسة؛ و«0,3,3,116» كانت بأسباب الفرع 0 والخانةُ 1 فرموزُها
   64–127 ولا ألفَ فيها.)
٣. `fassir` على كلّ ثنائيٍّ إلى 11 خانة، وعلى 1500 عشوائيٍّ إلى 140: المقبولُ ⟺ سبعاتٌ تامّةٌ ترخّصها `murakhkhas`؛ والناقصُ يُتمّه المذكورُ
   ولا إتمامَ أقصر (بحثٌ بالعرض على العرّاف)؛ والمردودُ عند أوّل خانةٍ لا يُتمّ منها، وأسبابُه أسبابُ كلّ رمزٍ يبدأ بما قُرئ.
   ٣أ. والأحكامُ الثلاثةُ إلى 11 خانة بالصياغة الأولى وحدها، بالاستنفاد: أقصرُ إتمامٍ وخانةُ الردّ (والردُّ مفحوصٌ على كلّ رمزٍ وكلّ رمزين، وعلى ثلاثةٍ
   ثانيها وثالثُها من أبجديّة ١).
٤. `mizan` = عدُّ العرّاف خانةً خانة إلى الطول 70، ومجموعُه ‎2ⁿ‎؛ وعند 7 و14 و21 أعدادٌ معروفةٌ في المشروع بغير هذا الطريق: 84
   (`SLGE.Law.cell_count`)، و9436 (`Jisr.Utur.itar_dal_anmat_2`)، و1059184 = 1052128 (ثلاثُ خلايا: `Jisr/IntrubiyaShahada.lean`) + ‎84²‎
   (خليّتان بينهما حدّ).
٥. أصنافُ العرّاف بعد تصغيره (تجزئةٌ مكتوبةٌ غيرَ التي في المولِّد) 574، منها ميّتٌ واحد؛ وأطولُ إتمامٍ أدنى 9؛ وأصنافُه على الرموز بلا ترميز 83.
٦. `wallid` على الثنائيّات كلّها إلى 10 خانات (2047) = الكتاباتُ المرخَّصةُ الأولى بترتيب الطول ثمّ الأبجديّة، يعدّها العرّاف؛ والعنوانُ يُستردّ،
   وعلى عشوائيٍّ إلى 300 خانة ذهابًا وإيابًا.
٧. المولِّدُ `scripts/bina_ala_bitat.py --check`: «مطابق»؛ و`--tarmiz`: 574 بالترميز المعلن، و864 بالقيم نفسِها الأدنى أوّلًا، و530 بترتيبٍ آخر للحوامل
   والحدّ، و459 بإسنادٍ آخر للرموز (والأعدادُ بعدّ العرّاف أيضًا؛ وعكسُ الخانات هنا مكتوبٌ غيرَ الذي في المولِّد).
٨. المُدخَلُ الخاطئ: خروجٌ بـ2 بلا مخرج.
٩. عدُّ `scripts/marifa_mushaf.py` (`ihsa`) على آيتين مصنوعتين: كلمةٌ مقبولة، وعلامةُ `<sel>`، واثنتان لا تتحوّلان بسببين، واثنتان يردّهما القانون بسببين
   (وتوقّعُ سببَي المردود كُتب بعد رؤية مخرجهما على نصّ المصحف، ومعه اشتقاقُه من القاعدة).
الطفرات P2032–P2060 (قُتلت 29 من 29 بـ`tafrat_juz.py` على 5c62eba، 2026-12-28؛ وما تغيّر بعده رؤوسٌ ووثائقُ لا شفرة):
- يقتلها البناء: P2032–P2034 في `Nizam/Taghtiya.lean`، وP2035–P2037 في `Nizam/AlaBitat.lean`، وP2038–P2039 في `Nizam/AsbabRadd.lean`، وP2040–P2042 في
  `Nizam/TarqimThunai.lean`، وP2043–P2047 وP2055 وP2059 وP2060 في `Nizam/MarifaMahsuba.lean`.
- ويقتلها هذا الاختبار، والفحصُ القاتل من تشغيله على نسخةٍ لكلّ طفرة: P2048 بـ٢ و٣ معًا، وP2049 بـ٤، وP2050 وP2051 بـ٨، وP2052 بـ٧ (`--check`)، وP2053 وP2054 بـ٩،
  وP2056–P2058 بـ٧ (`--tarmiz`). ولا طفرةَ تعزل ١ و٣أ و٥ و٦.
ما لا يفحصه: المبرهناتُ نفسُها (البناءُ وAudit.lean).
التشغيل: python3 -I tahaqquq/test_marifa.py
"""
import itertools
import pathlib
import random
import subprocess
import sys
import tempfile

JADHR = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(JADHR / "scripts"))
MARIFA = JADHR / ".lake" / "build" / "bin" / "marifa"

HAWAMIL = "ءهاعحغخقكجشيضلنرطدتزسصظذثفبمو"
MAKHARIJ = ["ءها", "عح", "غخ", "ق", "ك", "جشي", "ض", "ل", "ن", "ر", "طدت", "زسص", "ظذث", "ف", "بمو"]
MAKHRAJ = {c: i for i, g in enumerate(MAKHARIJ) for c in g}
ALIF, YA, WAW = "ا", "ي", "و"
MADD = {0: ALIF, 1: WAW, 2: YA}
HARAKAT = "\u064e\u064f\u0650\u0652"
HADD = 116

najah = 0
fashal = []


def tahaqqaq(shart, wasf):
    global najah
    if shart:
        najah += 1
    else:
        fashal.append(wasf)


def tajawur(k, c):
    return k != c and MAKHRAJ[k] == MAKHRAJ[c] and not {k, c} & {ALIF, YA, WAW}


# ———— الصورةُ الأولى: كلماتٌ ومقاطع ————
def murakhkhas(rumuz):
    kalimat = [[]]
    for a in rumuz:
        if a > HADD:
            return False
        if a == HADD:
            kalimat.append([])
        else:
            kalimat[-1].append((HAWAMIL[a // 4], a % 4))
    maqati = []  # (متحرّك، حركته، سواكنه، أأوّلُ كلمةٍ بعد حدّ)
    for i, kalima in enumerate(kalimat):
        if not kalima or kalima[0][1] == 3:
            return False
        for j, (c, h) in enumerate(kalima):
            if h < 3:
                if c == ALIF:
                    return False
                maqati.append((c, h, [], j == 0 and i > 0))
            else:
                maqati[-1][2].append(c)
    for i, (c, h, sawakin, _) in enumerate(maqati):
        mamdud = bool(sawakin) and sawakin[0] == MADD[h]
        baqi = sawakin[1:] if mamdud else sawakin
        if ALIF in baqi or len(baqi) > 2:
            return False
        if i + 1 == len(maqati):
            continue
        tali, _, _, kalima_jadida = maqati[i + 1]
        if len(baqi) == 2:
            return False
        if len(baqi) == 1:
            if mamdud:
                if tali != baqi[0]:
                    return False
            elif not kalima_jadida and tajawur(baqi[0], tali):
                return False
    return True


# ———— الصورةُ الثانية: رمزًا رمزًا بحالةٍ مسمّاةٍ وسبب ————
IBTIDA = ("ibtida",)


def khutwa(hal, a):
    naw = hal[0]
    if a > HADD:
        return None, "kharijAbjad"
    if a == HADD:
        if naw in ("haraka", "madd", "mughlaq"):
            return ("hadd",), None
        if naw == "muallaq":
            return ("haddMuallaq", hal[1]), None
        return None, "waslBadSakinayn" if naw == "sakinan" else "haddBilaKalima"
    c, h = HAWAMIL[a // 4], a % 4
    if c == ALIF:
        if h < 3:
            return None, "alifMutaharrika"
        return (("madd",), None) if hal == ("haraka", 0) else (None, "alifBadGhayrFatha")
    if h < 3:
        if naw in ("muallaq", "haddMuallaq") and hal[1] != c:
            return None, "idghamLazim"
        if naw == "mughlaq" and tajawur(hal[1], c):
            return None, "tajawur"
        if naw == "sakinan":
            return None, "waslBadSakinayn"
        return ("haraka", h), None
    if naw == "haraka":
        return (("madd",) if MADD[hal[1]] == c else ("mughlaq", c)), None
    if naw == "madd":
        return ("muallaq", c), None
    if naw in ("mughlaq", "muallaq"):
        return ("sakinan",), None
    return None, "thalathSawakin" if naw == "sakinan" else "ibtidaSakin"


WAQF = {"haraka", "madd", "mughlaq", "muallaq", "sakinan"}


def yuqbal(hal):
    return hal is not None and hal[0] in WAQF


# حالةُ القراءة خانةً خانة: (حالُ القانون، ما قُرئ من الرمز نصًّا)؛ وNone ميّت.
def tabdi(hal, p):
    return [int(p + "".join(t), 2) for t in itertools.product("01", repeat=7 - len(p))]


def khana(s, b):
    if s is None:
        return None
    hal, p = s
    p += b
    if len(p) == 7:
        hal, _ = khutwa(hal, int(p, 2))
        return None if hal is None else (hal, "")
    return (hal, p)


def banaa():
    """الحالاتُ البالغةُ كلُّها وانتقالاتُها، ثمّ بُعدُ كلٍّ عن القبول بالعرض من المقبول."""
    awwal = (IBTIDA, "")
    halat, saff = {awwal}, [awwal]
    while saff:
        s = saff.pop()
        for b in "01":
            t = khana(s, b)
            if t not in halat:
                halat.add(t)
                if t is not None:
                    saff.append(t)
    halat.add(None)
    abaa = {}
    for s in halat:
        for b in "01":
            abaa.setdefault(khana(s, b), []).append(s)
    bud = {s: 0 for s in halat if s is not None and s[1] == "" and yuqbal(s[0])}
    hadd = list(bud)
    while hadd:
        jadid = []
        for t in hadd:
            for s in abaa.get(t, []):
                if s not in bud:
                    bud[s] = bud[t] + 1
                    jadid.append(s)
        hadd = jadid
    return halat, bud


def tasghir(halat, bud):
    """عددُ الأصناف بالتجزئة: القبولُ أوّلًا ثمّ الانتقالان حتى تثبت."""
    sinf = {s: int(bud.get(s, -1) == 0) for s in halat}
    while True:
        tawqi = {s: (sinf[s], sinf[khana(s, "0")], sinf[khana(s, "1")]) for s in halat}
        ism = {t: i for i, t in enumerate(sorted(set(tawqi.values())))}
        jadid = {s: ism[tawqi[s]] for s in halat}
        if len(ism) == len(set(sinf.values())):
            return jadid
        sinf = jadid


def adad_bi_tarmiz(ramz):
    """عددُ أصناف العرّاف على الخانات إذا دلّت كلُّ قيمةٍ من 128 على ‎`ramz`‎ منها (وNone لا تدلّ على شيء)."""
    def khana_bi(s, b):
        if s is None:
            return None
        hal, p = s[0], s[1] + b
        if len(p) < 7:
            return (hal, p)
        a = ramz[int(p, 2)]
        hal = None if a is None else khutwa(hal, a)[0]
        return None if hal is None else (hal, "")
    halat, saff = {None}, [(IBTIDA, "")]
    while saff:
        s = saff.pop()
        if s not in halat:
            halat.add(s)
            saff += [khana_bi(s, "0"), khana_bi(s, "1")]
    ila = {s: (khana_bi(s, "0"), khana_bi(s, "1")) for s in halat}
    sinf = {s: s is not None and s[1] == "" and yuqbal(s[0]) for s in halat}
    while True:
        ism = {}
        jadid = {s: ism.setdefault((sinf[s], sinf[ila[s][0]], sinf[ila[s][1]]), len(ism)) for s in halat}
        if len(ism) == len(set(sinf.values())):
            return len(ism)
        sinf = jadid


def shaghghil(*wasait):
    r = subprocess.run([str(MARIFA), *wasait], capture_output=True, text=True, timeout=600)
    return r.returncode, r.stdout, r.stderr


def malaf(awamir):
    with tempfile.TemporaryDirectory(prefix="marifa_") as d:
        p = pathlib.Path(d) / "awamir.txt"
        p.write_text("\n".join(awamir) + "\n", encoding="utf-8")
        rc, out, err = shaghghil("malaf", str(p))
    if rc != 0:
        return None, err
    return [satr.split("\t") for satr in out.splitlines()], err


def katib(rumuz):
    return "".join(format(a, "07b") for a in rumuz)


def nass(bs):
    return bs or "-"


def main():
    if not MARIFA.exists():
        print("test_marifa: الأداة غير مبنيّة (.lake/build/bin/marifa)")
        return 1
    rnd = random.Random(20261228)

    # ١. الصورتان
    def bi_khutwa(rumuz):
        hal = IBTIDA
        for a in rumuz:
            hal, _ = khutwa(hal, a)
            if hal is None:
                return False
        return yuqbal(hal)

    abjad = [0, 1, 2, 3, 4, 7, 11, 8, 44, 47, 112, 115, 67, 68, 71, 72, 104, 107, 108, 116, 117]
    khilaf = [l for n in range(4) for l in itertools.product(abjad, repeat=n) if murakhkhas(l) != bi_khutwa(l)]
    tahaqqaq(khilaf == [], f"١ خلافُ الصورتين على القصار: {len(khilaf)}، أوّلُه {khilaf[:2]}")

    def ashwai(tul):
        hal, l = IBTIDA, []
        while len(l) < tul:
            a = rnd.randrange(117)
            t, _ = khutwa(hal, a)
            if t is None and rnd.random() < 0.97:
                continue
            l.append(a)
            if t is None:
                break
            hal = t
        return l
    salasil = [ashwai(rnd.randrange(1, 22)) for _ in range(4000)]
    khilaf = [l for l in salasil if murakhkhas(l) != bi_khutwa(l)]
    tahaqqaq(khilaf == [], f"١ خلافُ الصورتين على العشوائيّ: {len(khilaf)}، أوّلُه {khilaf[:1]}")
    tahaqqaq(sum(map(murakhkhas, salasil)) > 1000, "١ العيّنةُ بلا مرخَّصٍ كافٍ")

    # ٢. باليد
    yadawi = [
        ("jumla 32,72,104", ["maqbul", "32,72,104", "كَتَبَ"]),
        ("jumla 0,11,3", ["maqbul", "0,11,3", "ءَاْءْ"]),
        ("jumla 32,72,104,116,0", ["maqbul", "32,72,104,116,0", "كَتَبَ ءَ"]),
        ("fassir -", ["naqis", "0000000"]),
        ("jumla 32,72,104,116", ["naqis", "0000000"]),
        ("jumla 0,11,7,116", ["naqis", "0000100"]),          # حدٌّ بعد مدٍّ وساكنٍ (الهاء): لا يليه إلّا الهاءُ متحرّكةً
        ("jumla 117", ["mardud", "5", {"haddBilaKalima", "kharijAbjad"}]),   # 11101: 116–119، وكلُّها ممنوعةٌ ابتداءً
        ("jumla 0,117", ["mardud", "14", {"kharijAbjad"}]),                  # وبعد كلمةٍ 116 جائز، فلا يُعرف إلّا بالخانة الأخيرة
        ("jumla 116", ["mardud", "5", {"haddBilaKalima", "kharijAbjad"}]),
        ("jumla 0,3,3,116", ["mardud", "22", {"waslBadSakinayn", "thalathSawakin", "kharijAbjad"}]),  # 1: 64–127، لا ألفَ فيها
        ("jumla 8", ["mardud", "5", {"alifMutaharrika", "alifBadGhayrFatha"}]),
        ("jumla 1,11", ["mardud", "12", {"alifMutaharrika", "alifBadGhayrFatha"}]),
        ("jumla 0,11,3,4", ["mardud", "27", {"idghamLazim"}]),
        ("jumla 0,3,4", ["mardud", "20", {"tajawur"}]),
        ("jumla 3", ["mardud", "7", {"ibtidaSakin"}]),
        ("jumla 0,3,3,3", ["mardud", "22", {"waslBadSakinayn", "thalathSawakin", "alifMutaharrika", "alifBadGhayrFatha"}]),  # 0: 0–63
    ]
    makhraj, err = malaf([x for x, _ in yadawi])
    if makhraj is None:
        print(f"test_marifa: {err.strip()}")
        return 1
    for (amr, tawaqqu), hqul in zip(yadawi, makhraj):
        hasil = hqul[1:1 + len(tawaqqu)]
        if tawaqqu[0] == "mardud":
            hasil = [hqul[1], hqul[2], set(hqul[3].split(","))]
        tahaqqaq(hasil == tawaqqu, f"٢ {amr}: {hqul} ≠ {tawaqqu}")
    # لكلّ سببٍ سلسلةُ رموزٍ يقف عندها العرّافُ به (فحصٌ للعرّاف لا للأداة)
    wahid = {"kharijAbjad": [117], "haddBilaKalima": [116], "waslBadSakinayn": [0, 3, 3, 116], "alifMutaharrika": [8],
             "alifBadGhayrFatha": [1, 11], "idghamLazim": [0, 11, 3, 4], "tajawur": [0, 3, 4], "ibtidaSakin": [3],
             "thalathSawakin": [0, 3, 3, 3]}
    for ism, l in wahid.items():
        hal, sabab = IBTIDA, []
        for a in l:
            hal, s = khutwa(hal, a)
            sabab.append(s)
        tahaqqaq(hal is None and sabab == [None] * (len(l) - 1) + [ism], f"٢ شاهدُ {ism}: {sabab}")
    rc, out, _ = shaghghil("asbab")
    tahaqqaq(rc == 0 and [x.split("\t")[0] for x in out.splitlines()] == list(wahid), "٢ asbab: التسعةُ بأسمائها وترتيبها")

    # ٣. كلُّ ثنائيٍّ قصير، وعشوائيٌّ أطول
    halat, bud = banaa()

    def masar(bs):
        s, saqta = (IBTIDA, ""), None
        for i, b in enumerate(bs):
            q = s
            s = khana(s, b)
            if s not in bud:
                return None, i + 1, (q[0], q[1] + b)
        return s, None, None

    thunaiyat = ["".join(t) for n in range(12) for t in itertools.product("01", repeat=n)]
    for _ in range(1500):
        bs = katib(ashwai(rnd.randrange(1, 21)))
        bs = bs[:rnd.randrange(len(bs) + 1)] if rnd.random() < 0.5 else bs
        if bs and rnd.random() < 0.3:
            i = rnd.randrange(len(bs))
            bs = bs[:i] + ("1" if bs[i] == "0" else "0") + bs[i + 1:]
        thunaiyat.append(bs)
    makhraj, err = malaf([f"fassir {nass(bs)}" for bs in thunaiyat])
    adad = {"maqbul": 0, "naqis": 0, "mardud": 0}
    khata = []
    maqbulat = []
    for bs, h in zip(thunaiyat, makhraj or []):
        s, saqta, inda = masar(bs)
        adad[h[1]] += 1
        rumuz = [int(bs[i:i + 7], 2) for i in range(0, len(bs), 7)] if len(bs) % 7 == 0 else None
        yurakhkhas = rumuz is not None and murakhkhas(rumuz)
        ok = h[0] == nass(bs) and (h[1] == "maqbul") == yurakhkhas
        if h[1] == "maqbul":
            ok = ok and h[2] == ",".join(map(str, rumuz)) and h[3] == "".join(
                " " if a == HADD else HAWAMIL[a // 4] + HARAKAT[a % 4] for a in rumuz)
            maqbulat.append(bs)
        elif h[1] == "naqis":
            tamm = bs + h[2]
            ok = ok and s is not None and len(h[2]) == bud[s] and len(tamm) % 7 == 0 and murakhkhas(
                [int(tamm[i:i + 7], 2) for i in range(0, len(tamm), 7)])
        else:
            asbab = {khutwa(inda[0], a)[1] for a in tabdi(*inda)} if inda else set()
            ok = ok and saqta == int(h[2]) and None not in asbab and set(h[3].split(",")) == asbab
        if not ok:
            khata.append((bs, h))
    tahaqqaq(makhraj is not None and len(makhraj) == len(thunaiyat), f"٣ fassir: {len(makhraj or [])} سطرًا؛ {err.strip()}")
    tahaqqaq(khata == [], f"٣ fassir: {len(khata)} خلافًا، أوّلُه {khata[:1]}")
    tahaqqaq(min(adad.values()) > 300, f"٣ العيّنةُ لا تبلغ الأحكامَ الثلاثة: {adad}")

    # ٣أ. بالصياغة الأولى وحدها، بلا حالات
    wahida = [murakhkhas((a,)) for a in range(128)]
    ithnan = [[murakhkhas((a, b)) for b in range(128)] for a in range(128)]
    thalath = {}

    def tul_itmam(bs):
        """طولُ أقصر إتمامٍ إلى مرخَّص بالاستنفاد: الرمزُ الجاري، ثمّ رمزٌ بعده؛ وNone إن لم يوجد."""
        n = len(bs) // 7
        tamm, baqi = [int(bs[7 * i:7 * i + 7], 2) for i in range(n)], bs[7 * n:]
        if baqi == "" and tamm and wahida[tamm[0]]:
            return 0
        mumkin = tabdi(None, baqi)
        if any(wahida[a] if n == 0 else ithnan[tamm[0]][a] for a in mumkin):
            return 7 - len(baqi)
        for a in mumkin:
            if n == 0:
                if any(ithnan[a]):
                    return 14 - len(baqi)
            elif a in abjad:
                k = (tamm[0], a)
                if k not in thalath:
                    thalath[k] = any(murakhkhas((*k, b)) for b in abjad)
                if thalath[k]:
                    return 14 - len(baqi)
        return None

    qisar = {bs: tul_itmam(bs) for bs in thunaiyat[:4095]}
    khata = []
    for bs, h in zip(thunaiyat[:4095], makhraj or []):
        tul = qisar[bs]
        if tul is None:
            ok = h[1] == "mardud" and int(h[2]) == next(i for i in range(len(bs) + 1) if qisar[bs[:i]] is None)
        elif tul == 0:
            ok = h[1] == "maqbul"
        else:
            tamm = bs + h[2]
            ok = h[1] == "naqis" and len(h[2]) == tul and murakhkhas([int(tamm[i:i + 7], 2) for i in range(0, len(tamm), 7)])
        if not ok:
            khata.append((bs, tul, h))
    tahaqqaq(len(qisar) == 4095 and khata == [], f"٣أ بلا حالات: {len(khata)} خلافًا، أوّلُه {khata[:1]}")

    # ٤. الميزان
    tawzi = {(IBTIDA, ""): 1}
    mutawaqqa = []
    for n in range(71):
        maq = sum(k for s, k in tawzi.items() if s is not None and bud.get(s) == 0)
        mar = sum(k for s, k in tawzi.items() if s not in bud)
        mutawaqqa.append([str(n), str(maq), str(2 ** n - maq - mar), str(mar), str(2 ** n)])
        jadid = {}
        for s, k in tawzi.items():
            for b in "01":
                t = khana(s, b)
                jadid[t] = jadid.get(t, 0) + k
        tawzi = jadid
    makhraj, err = malaf([f"mizan {n}" for n in range(71)])
    tahaqqaq(makhraj == mutawaqqa, f"٤ mizan: {[(x, y) for x, y in zip(makhraj or [], mutawaqqa) if x != y][:1]}")
    tahaqqaq([mutawaqqa[7 * i][1] for i in (1, 2, 3)] == ["84", "9436", str(1052128 + 84 * 84)], "٤ أعدادُ الأطوال 7 و14 و21")

    # ٥. الأصناف
    sinf = tasghir(halat, bud)
    tahaqqaq(len(set(sinf.values())) == 574, f"٥ الأصناف: {len(set(sinf.values()))}")
    tahaqqaq(len({sinf[s] for s in halat if s not in bud}) == 1, "٥ الميّتُ صنفٌ واحد")
    tahaqqaq(max(bud.values()) == 9, f"٥ أطولُ إتمامٍ أدنى: {max(bud.values())}")

    hudud = [s[0] for s in halat if s is not None and s[1] == ""] + [None]
    intiqal = {h: [None if h is None else khutwa(h, a)[0] for a in range(117)] for h in hudud}
    sinf = {h: yuqbal(h) for h in hudud}
    while True:
        tawqi = {h: (sinf[h], tuple(sinf[t] for t in intiqal[h])) for h in hudud}
        ism = {t: i for i, t in enumerate(dict.fromkeys(tawqi.values()))}
        if len(ism) == len(set(sinf.values())):
            break
        sinf = {h: ism[tawqi[h]] for h in hudud}
    tahaqqaq(len(ism) == 83, f"٥ الأصنافُ على الرموز: {len(ism)}")

    # ٦. التوليد
    awail = [katib(l) for n in (1, 2) for l in itertools.product(range(128), repeat=n) if murakhkhas(l)][:2047]
    anawin = ["".join(t) for n in range(11) for t in itertools.product("01", repeat=n)]
    makhraj, err = malaf([f"wallid {nass(a)}" for a in anawin])
    khata = [(a, h) for i, (a, h) in enumerate(zip(anawin, makhraj or []))
             if h[0] != nass(a) or h[1] != str(i) or h[2] != awail[i] or h[5] != nass(a)]
    tahaqqaq(makhraj is not None and len(makhraj) == 2047 and khata == [], f"٦ wallid: {len(khata)} خلافًا، أوّلُه {khata[:1]}")
    tiwal = ["".join(rnd.choice("01") for _ in range(rnd.randrange(20, 301))) for _ in range(25)]
    makhraj, err = malaf([f"wallid {a}" for a in tiwal])
    ok = makhraj is not None and len(makhraj) == len(tiwal)
    for a, h in zip(tiwal, makhraj or []):
        k = h[2]
        ok = ok and h[5] == a and len(k) % 7 == 0 and murakhkhas([int(k[i:i + 7], 2) for i in range(0, len(k), 7)])
    tahaqqaq(ok, "٦ wallid على العشوائيّ: العنوانُ أو الترخيص")
    ayyina = rnd.sample(maqbulat, 60)
    unwan, err = malaf([f"unwan {bs}" for bs in ayyina])
    iyab, err = malaf([f"wallid {h[2]}" for h in unwan or []] or ["fassir -"])
    tahaqqaq(unwan is not None and iyab is not None and [h[2] for h in iyab] == ayyina
             and [h[1] for h in iyab] == [h[1] for h in unwan], "٦ عنوانُ المقبول لا يعيده")

    # ٧. المولِّد
    r = subprocess.run([sys.executable, "-I", str(JADHR / "scripts" / "bina_ala_bitat.py"), "--check"], capture_output=True, text=True,
                       timeout=600, cwd=JADHR)
    tahaqqaq(r.returncode == 0 and "مطابق" in r.stdout, f"٧ bina_ala_bitat --check: {(r.stdout + r.stderr).strip()[-200:]}")
    r = subprocess.run([sys.executable, "-I", str(JADHR / "scripts" / "bina_ala_bitat.py"), "--tarmiz"], capture_output=True, text=True,
                       timeout=600, cwd=JADHR)
    import bina_ala_bitat
    mutawaqqa = []
    mualan = list(range(117)) + [None] * 11
    maqlub = [mualan[sum((i >> k & 1) << (6 - k) for k in range(7))] for i in range(128)]
    for ramz in (mualan, maqlub, bina_ala_bitat.tarmiz(bina_ala_bitat.AKHAR), bina_ala_bitat.ISNAD):
        tahaqqaq(len(ramz) == 128 and sorted(a for a in ramz if a is not None) == list(range(117)), "٧ الترتيبُ يُسقط رمزًا أو يكرّره")
        mutawaqqa.append(str(adad_bi_tarmiz(ramz)))
    tahaqqaq(r.returncode == 0 and [x.split("\t")[1] for x in r.stdout.splitlines()] == mutawaqqa == ["574", "864", "530", "459"],
             f"٧ --tarmiz: {r.stdout!r} ≠ {mutawaqqa}")

    # ٨. المُدخَلُ الخاطئ
    for wasait in (["fassir", "012"], ["fassir", ""], ["jumla", "128"], ["jumla", "0,x"], ["mizan", "1001"], ["raqm", "x"],
                   ["majhul", "0"], ["fassir", "0", "2"], ["unwan", "0"], []):
        rc, out, err = shaghghil(*wasait)
        tahaqqaq(rc == 2 and out == "" and err.startswith("خطأ: "), f"٨ {wasait}: rc={rc} out={out!r}")

    # ٩. عدُّ `scripts/marifa_mushaf.py` على آيتين مصنوعتين، والتوقّعُ باليد
    import marifa_mushaf
    adad_k, alamat, maqbul, muallaq, marfud = marifa_mushaf.ihsa({"1": "كَتَبَ <sel> اكْتُبْ حم", "2": "بَسَطتَ لِلنَّاسِ"})
    tahaqqaq((adad_k, alamat, maqbul) == (5, 1, 1), f"٩ الأعداد: {adad_k} {alamat} {maqbul}")
    tahaqqaq({k: dict(v) for k, v in muallaq.items()} == {"قاعدة همزة الوصل": {"اكْتُبْ": 1}, "حرف بلا حركة في غير آخر الكلمة": {"حم": 1}},
             f"٩ غيرُ المحوَّل: {dict(muallaq)}")
    tahaqqaq({k: dict(v) for k, v in marfud.items()} == {
        "tajawur": {"بَسَطتَ": 1},  # طاءٌ ساكنةٌ ثمّ تاءٌ من مخرجها
        # لامٌ ساكنةٌ (بلا علامة) ونونٌ ساكنة، فالخانةُ 0 بعدهما رموزُ 0–63: متحرّكٌ وساكنٌ وألفٌ بحركةٍ وألفٌ ساكنة، ولا حدَّ فيها
        "waslBadSakinayn,thalathSawakin,alifMutaharrika,alifBadGhayrFatha": {"لِلنَّاسِ": 1}}, f"٩ المردود: {dict(marfud)}")

    for w in fashal:
        print(f"فشل: {w}")
    print(f"test_marifa: {najah} فحصًا، {len(fashal)} فشل؛ ثنائيّات التفسير {len(thunaiyat)} {adad}")
    return 1 if fashal else 0


if __name__ == "__main__":
    sys.exit(main())
