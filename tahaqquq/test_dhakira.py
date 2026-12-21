"""الذاكرةُ الدنيا وكفايتُها (Nizam/Kifaya.lean §٦، والأداة `dhakira` من Qari/Dhakira.lean).

**الوسم.**
١. «مطابَقٌ على الشاهد»: التوقّعاتُ ما سجّله نبت ٨ لصيغة «فَتَحَ» (`results/minimal.json` في NABT_Bits116.zip الذي رفعه المالك 2026-12-21، بصمةُ الحزمة
   2ceac7c3…، وبصمةُ minimal.json فيها 331ba8c9…)، منقولًا هنا بأرقامه لا محسوبًا بشفرة Mashru: الحالاتُ والملاحظاتُ والمستوياتُ والأعدادُ مع الردّ
   (`result`) وبالسحب وحده (`withOnlyDrops`)، وعددُ الجامد 2 (`A.equal(M.refine([]).counts[0],2)` في minimal_check.cjs). فهو يشهد أنّ الأداة تعيد
   ما سجّله نبت على هذه الصيغة، لا أنّها تساويه على كلّ صيغة.
٢. ثلاثُ صيغٍ بمفتاحين حسبها البنّاءُ باليد قبل تشغيل الأداة (A أو B، وA وB، وA وحده): مستوياتُها وأعدادُها في الأنظمة الثلاثة. توقّعاتُها
   مستقلّة، ولا طفرةَ في القائمة تقتلها وحدها (قيمُ المستويات يفحصها ١ على «فَتَحَ»، وتقسيمُها يفحصه ٣)، فلا تُوسم «مفحوصة» وحدها.
٣. «مفحوص»: على كلّ صيغةِ «و» على «أو» بمفتاحٍ إلى ثلاثة (1 + 7 + 127 = 135 صيغة) يُحسب التمييزُ هنا بخوارزميّةٍ أخرى: جدولُ الأزواج —
   الزوجُ بعده 0 إن اختلف جوابُ حالتيه، وبعده d + 1 إن بلغ بتحريرٍ واحدٍ زوجًا بعده d، بالبحث عرضًا على الأزواج لا على الفئات — فيُقارَن به
   عند الأداة أوّلُ مستوًى يفترق فيه كلُّ زوج (شرطُ minimal_check.cjs نفسُه: `levels.findIndex(row=>row[a]!==row[b]) == d.path.length`)، وعددُ
   المستويات (أبعدُ بُعدٍ وواحد)، وعددُ الفئات في كلّ مستوى، للأنظمة الثلاثة (السحبُ والردّ، والسحبُ وحده، ولا تحديث).
٤. «مفحوص»: المدخلُ المعيب يُردّ بخروج 2 ولا يُطبع على المخرج شيء، وأوّلُ خطئه اسمُ سبب الردّ (`dhakira: الاستعمال`، و«ليس عددًا»، و«بين 1 و8»،
   و«لا بند»، و«بندٌ معيب»)؛ والاسمُ لكلّ مدخلٍ مكتوبٌ باليد من شروط الأداة بترتيبها في Qari/Dhakira.lean، والمدخلُ ذو العيبين (["x"]،
   و["0","1"]) باسم أسبقهما كما في رأس ذلك الملفّ.
وحدُّه: ٣ على ثلاثة مفاتيح فما دون، وأنّ التنقيةَ تحسب التمييزَ لكلّ صيغة لم يُبرهَن في Lean.

الطفرات وقاتلُها (بـtafrat_juz.py على 4ae843b وشجرتُه نظيفة، 17:20–17:22 UTC 2026-12-21، 19 من 19). وبعده تغيّر رأسُ Qari/Dhakira.lean (تعليقٌ
وحده) وزيد في ٤ المدخلُ ["3",""] وهذا الرأس، فما يلي قاتلُها على 4ae843b حتى يُعاد التشغيل. يقتلها هذا الاختبار، وأقسامُه التي فشلت
(سكربتٌ في المسوّدة على نسخةٍ منه عند 4ae843b، طفرةً طفرة، ويُحفظ مخرجُه في hawkama/مقابلة_نبت8.md §٣ بعد إعادة التشغيل): P1738 (السحبُ وحده بالتحريرات كلِّها: ١ و٢ و٣)، وP1739 (بتّاتُ الحالة مقلوبة: ١ وحده)، وP1752 (الرخصةُ على البندين الأوّلين
وحدهما: ٣ وحده)؛ ويقتل ٤ وحده P1740 (بندٌ برقمٍ لا يقلّ عن K يُقبل: ["3","0","3"])، وP1753 (لا سقفَ لـK: ["9","0"])، وP1754 (المدخلُ بلا بند:
["3"])، وP1755 (عددُ المفاتيح غيرُ العدديّ يصير 3: ["x"] باسم الردّ، و["x","0"])، وP1756 (لا يُردّ K = 0 باسمه: ["0","1"] باسم الردّ).
ويقتلها البناء — P1741–P1751 (Nizam/Kifaya.lean).
التشغيل: python3 -I tahaqquq/test_dhakira.py
"""
import itertools
import pathlib
import subprocess

JADHR = pathlib.Path(__file__).resolve().parent.parent
DHAKIRA = JADHR / ".lake" / "build" / "bin" / "dhakira"

# ١ — نبت ٨، results/minimal.json (2ceac7c3… / 331ba8c9…)
NABT_HALAT = ["000", "100", "010", "110", "001", "101", "011", "111"]
NABT_MULAHAZAT = [0, 0, 0, 1, 0, 1, 0, 1]
NABT_KAMIL = [[0, 0, 0, 1, 0, 1, 0, 1], [0, 1, 2, 3, 2, 4, 2, 5], [0, 1, 2, 3, 4, 5, 6, 7]]
NABT_KAMIL_ADAD = [2, 6, 8]
NABT_SAHB = [[0, 0, 0, 1, 0, 1, 0, 1], [0, 0, 0, 1, 0, 2, 0, 3]]
NABT_SAHB_ADAD = [2, 4]
NABT_JAMID_ADAD0 = 2

# ٢ — باليد: المفتاحان A (0) وB (1)، والحالاتُ 00 10 01 11
YADAWI = {
    ("2", "0,1"): {  # A أو B
        "mulahazat": [0, 1, 1, 1],
        "kamil": ([[0, 1, 1, 1], [0, 1, 2, 3]], [2, 4]),
        "sahb_faqat": ([[0, 1, 1, 1], [0, 1, 2, 3]], [2, 4]),
        "jamid": ([[0, 1, 1, 1]], [2]),
    },
    ("2", "0", "1"): {  # A وB
        "mulahazat": [0, 0, 0, 1],
        "kamil": ([[0, 0, 0, 1], [0, 1, 2, 3]], [2, 4]),
        "sahb_faqat": ([[0, 0, 0, 1]], [2]),
        "jamid": ([[0, 0, 0, 1]], [2]),
    },
    ("2", "0"): {  # A وحده: المفتاحُ B لا أثرَ له، فالفئتان في الأنظمة كلّها
        "mulahazat": [0, 1, 0, 1],
        "kamil": ([[0, 1, 0, 1]], [2]),
        "sahb_faqat": ([[0, 1, 0, 1]], [2]),
        "jamid": ([[0, 1, 0, 1]], [2]),
    },
}

MUAYYAB = [
    ([], "dhakira: الاستعمال"),
    (["x"], "dhakira: عددُ المفاتيح ليس عددًا"),
    (["x", "0"], "dhakira: عددُ المفاتيح ليس عددًا"),
    (["0", "1"], "dhakira: عددُ المفاتيح بين 1 و8"),
    (["9", "0"], "dhakira: عددُ المفاتيح بين 1 و8"),
    (["3"], "dhakira: لا بند"),
    (["3", "0", "3"], "dhakira: بندٌ معيب"),
    (["3", ""], "dhakira: بندٌ معيب"),
    (["3", "0,,1"], "dhakira: بندٌ معيب"),
    (["3", "a"], "dhakira: بندٌ معيب"),
]

najah = 0
fashal = []


def tahaqqaq(shart, wasf):
    global najah
    if shart:
        najah += 1
    else:
        fashal.append(wasf)


def shaghghil(args):
    return subprocess.run([str(DHAKIRA), *args], cwd=JADHR, capture_output=True, text=True, timeout=60)


def iqra(stdout):
    """أسطرُ الأداة ← قاموس."""
    d = {}
    for l in stdout.splitlines():
        p = l.split("\t")
        if p[0] in ("kamil", "sahb_faqat", "jamid") and len(p) == 3:
            mus = [[int(x) for x in m.split(",")] for m in p[1].split(" / ")]
            d[p[0]] = (mus, [int(x) for x in p[2].split()])
        elif p[0] == "halat" and len(p) == 2:
            d["halat"] = p[1].split()
        elif p[0] == "mulahazat" and len(p) == 2:
            d["mulahazat"] = [int(x) for x in p[1].split()]
        elif len(p) == 2:
            d[p[0]] = p[1]
    return d


def tahrirat(k, nizam):
    if nizam == "kamil":
        return [(j, on) for j in range(k) for on in (False, True)]
    if nizam == "sahb_faqat":
        return [(j, False) for j in range(k)]
    return []


def tahrir(s, j, on):
    return s | (1 << j) if on else s & ~(1 << j)


def rukhsa(F, s):
    return all(any((s >> j) & 1 for j in c) for c in F)


def buud(k, F, edits):
    """جدولُ الأزواج: أقصرُ سلسلةِ تحريرٍ يختلف بعدها الجواب، بالبحث عرضًا."""
    n = 2 ** k
    jawab = [rukhsa(F, s) for s in range(n)]
    d = {(a, b): 0 for a in range(n) for b in range(n) if jawab[a] != jawab[b]}
    L = 0
    while True:
        jadid = {}
        for a in range(n):
            for b in range(n):
                if (a, b) not in d and any((tahrir(a, j, on), tahrir(b, j, on)) in d for j, on in edits):
                    jadid[(a, b)] = L + 1
        if not jadid:
            return d
        d.update(jadid)
        L += 1


def fiat_inda(n, d, i):
    """عددُ الفئات إذا عُدّ الزوجُ متمايزًا ببُعدٍ لا يزيد على i."""
    rumuz = set()
    for a in range(n):
        rumuz.add(min(b for b in range(n) if not (d.get((a, b), i + 1) <= i)))
    return len(rumuz)


def main():
    # ١
    p = shaghghil(["3", "0", "1,2"])
    tahaqqaq(p.returncode == 0, "١ الأداة تعمل على صيغة «فَتَحَ»")
    d = iqra(p.stdout)
    tahaqqaq(d.get("halat") == NABT_HALAT, f"١ الحالات {d.get('halat')}")
    tahaqqaq(d.get("mulahazat") == NABT_MULAHAZAT, f"١ الملاحظات {d.get('mulahazat')}")
    tahaqqaq(d.get("kamil") == (NABT_KAMIL, NABT_KAMIL_ADAD), f"١ مع الردّ {d.get('kamil')}")
    tahaqqaq(d.get("sahb_faqat") == (NABT_SAHB, NABT_SAHB_ADAD), f"١ بالسحب وحده {d.get('sahb_faqat')}")
    tahaqqaq(d.get("jamid", (None, [None]))[1][:1] == [NABT_JAMID_ADAD0], f"١ الجامد {d.get('jamid')}")
    # ٢
    for args, mut in YADAWI.items():
        p = shaghghil(list(args))
        d = iqra(p.stdout)
        tahaqqaq(p.returncode == 0, f"٢ {args} تعمل")
        for key, v in mut.items():
            tahaqqaq(d.get(key) == v, f"٢ {args} {key}: {d.get(key)} ≠ {v}")
    # ٣
    ihsa = 0
    for k in (1, 2, 3):
        n = 2 ** k
        bunud = [c for r in range(1, k + 1) for c in itertools.combinations(range(k), r)]
        for r in range(1, len(bunud) + 1):
            for F in itertools.combinations(bunud, r):
                args = [str(k)] + [",".join(map(str, c)) for c in F]
                p = shaghghil(args)
                d = iqra(p.stdout)
                if p.returncode != 0 or any(x not in d for x in ("kamil", "sahb_faqat", "jamid")):
                    tahaqqaq(False, f"٣ {args} لم تعمل")
                    continue
                ihsa += 1
                for nizam in ("kamil", "sahb_faqat", "jamid"):
                    mus, adad = d[nizam]
                    b = buud(k, F, tahrirat(k, nizam))
                    D = max(b.values())
                    tahaqqaq(len(mus) == D + 1, f"٣ {args} {nizam}: {len(mus)} مستوًى ≠ {D + 1}")
                    tahaqqaq(adad == [fiat_inda(n, b, i) for i in range(D + 1)], f"٣ {args} {nizam}: الأعداد {adad}")
                    for a in range(n):
                        for c in range(a + 1, n):
                            awwal = next((i for i, m in enumerate(mus) if m[a] != m[c]), None)
                            if awwal != b.get((a, c)):
                                tahaqqaq(False, f"٣ {args} {nizam}: ({a},{c}) أوّلُ افتراق {awwal} ≠ {b.get((a, c))}")
    tahaqqaq(ihsa == 135, f"٣ عددُ الصيغ {ihsa} ≠ 135")
    # ٤
    for args, ism in MUAYYAB:
        p = shaghghil(args)
        tahaqqaq(p.returncode == 2 and p.stdout == "", f"٤ {args}: خروج {p.returncode}")
        tahaqqaq(p.stderr.startswith(ism), f"٤ {args}: الردّ {p.stderr.strip()[:60]!r} لا يبدأ بـ {ism!r}")
    for f in fashal[:20]:
        print("فشل:", f)
    print(f"الذاكرة الدنيا (dhakira): {najah}/{najah + len(fashal)}، و{ihsa} صيغةً على جدول الأزواج")
    raise SystemExit(1 if fashal else 0)


if __name__ == "__main__":
    main()
