"""ضابطُ «ما تودِعه المساراتُ الثلاثة» المجمَّد (tahaqquq/dawabit/masarat؛ Nizam/MasaratNass.lean).

يفحص دائمًا:
١. التجميد: بصماتُ wasf.md وcases.json وfahs_cases.py وtaalif.md وbina_cases.py هي المسجَّلة في tajmid.json، وبصماتُ المصادر فيه بصماتُ المودَعات.
٢. المولَّد: Nizam/MasaratDawabit.lean مخرجُ scripts/bina_dawabit_masarat.py بايتًا.
٣. السجلّات: أرقامُها متتاليةٌ من 1، وأوّلُها كما أُودع (NATIJA_1)، وكلٌّ يحمل بصمةَ ما قبله، وكلُّها للحالات المجمَّدة؛
   وآخرُها لبصمات الشفرة الحاليّة (SHIFRA)، وأعدادُه (ihsa، bil_haql، bil_fia، akhta، azwaj) أعدادُ مبرهنات Nizam/MasaratQiyas.lean، وكلُّ اسمٍ في حقل lean مبرهنةٌ هناك.
   ٣د. وSHIFRA هي ما يحسبه Lean من البيئة المبنيّة: كلُّ ملفٍّ فيه ثابتٌ يبلغه حسابُ المخرج أو المقارنة.
٤. المجال: أعدادُه محسوبةٌ من cases.json هنا، وهي قائمةُ مبرهنة `majal`.
٥. والمقارنةُ كُتبت ثانيةً هنا من المواصفة (§القياس): على مخرج الأداة `masarat` في جمل الحالات، فتخرج أعدادُ آخر سجلٍّ وإخفاقاتُه وأزواجُه.
ويفحص، إن حضرت المودَعات (MUDAA_DIR) ببصماتها، ولا طفرةَ له لأنّ وظائف الطفرات بلا مودَع:
٦. كلُّ `sanad.nass` في الحالات في سطره بحذف البادئة وحدها، وفي نطاق المواصفة.
طفرتا المقارنة P2251–P2252 على Nizam/MasaratDabit.lean؛ ولا طفرةَ على هذا الاختبار ولا على المولِّد (كضابط «ما تودِعه الجملة» قبله).
التشغيل: python3 -I tahaqquq/test_masarat_dabit.py
"""
import hashlib
import json
import os
import pathlib
import re
import subprocess
import sys
import tempfile

JADHR = pathlib.Path(__file__).resolve().parent.parent
D = JADHR / "tahaqquq" / "dawabit" / "masarat"
QIYAS = JADHR / "Nizam/MasaratQiyas.lean"
BINA = JADHR / "scripts/bina_dawabit_masarat.py"
ADAT = JADHR / ".lake/build/bin/masarat"
# بصمةُ الشفرة: كلُّ ملفٍّ فيه ثابتٌ يبلغه حسابُ المخرج أو المقارنة (قيمُ التعريفات وأنواعُها، لا أجسامُ المبرهنات ولا أنواعُها)، يحسبه Lean في ٣د.
SHIFRA = ["Dal/Jumla.lean", "Dal/Khaliya.lean", "Dal/Makharij.lean", "Dal/QiraaTahsil.lean", "Dal/Tahsil.lean",
          "Jisr/AdawatJadwal.lean", "Jisr/AwamilJadwal.lean", "Jisr/AwzanJadwal.lean", "Jisr/AwzanJami.lean", "Jisr/FilMuwallad.lean",
          "Jisr/IlalIdgham.lean", "Jisr/Mulhaqat.lean", "Jisr/QawaidJadwal.lean", "Jisr/Tahlil.lean", "Jisr/TanahiMufrad.lean",
          "Jisr/Utur.lean", "Madlul/Fard116.lean", "Madlul/Fard116Data.lean", "Madlul/JidhrMashhud.lean", "Nizam/Athar.lean",
          "Nizam/IdaaNass.lean", "Nizam/MasaratDabit.lean", "Nizam/MasaratNass.lean", "Nizam/Rabt.lean", "Nizam/Silsila.lean",
          "SLGE/Kull.lean", "SLGE/Maqam.lean", "SLGE/Muwahhad.lean", "SLGE/Simat.lean", "SLGE/Simat2.lean",
          "SLGE/Tarkib.lean", "SLGE/TarkibLit.lean"]
HISAB = ["makharij", "natayij", "ihsa", "fiHaql", "fiFia", "akhta", "azwaj"]
# يُقرأ بـ `lake env lean --stdin` على البيئة المبنيّة: وحداتُ المشروع التي فيها ثابتٌ يبلغه الحساب.
SHIFRA_LEAN = """import Lean
import Nizam.MasaratDabit
open Lean

partial def wahdat (awwal : Array Name) : CoreM (Array Name) := do
  let env ← getEnv
  let mut seen : NameSet := {}
  let mut st : Array Name := awwal
  let mut mods : NameSet := {}
  while st.size > 0 do
    let c := st.back!
    st := st.pop
    if seen.contains c then continue
    seen := seen.insert c
    let some ci := env.find? c | continue
    if let some idx := env.getModuleIdxFor? c then
      mods := mods.insert env.header.moduleNames[idx.toNat]!
    let uses : Array Name := match ci with
      | .thmInfo _ => #[]
      | .defnInfo v => v.type.getUsedConstants ++ v.value.getUsedConstants
      | .opaqueInfo v => v.type.getUsedConstants ++ v.value.getUsedConstants
      | .inductInfo v => v.type.getUsedConstants ++ v.ctors.toArray
      | .ctorInfo v => v.type.getUsedConstants.push v.induct
      | .recInfo v => v.type.getUsedConstants ++ v.all.toArray
      | ci => ci.type.getUsedConstants
    for u in uses do
      if !seen.contains u then st := st.push u
  return mods.toArray

#eval show CoreM Unit from do
  for m in (← wahdat #[%s]) do
    let s := m.toString
    if !(s.startsWith "Init" || s.startsWith "Std" || s.startsWith "Lean") then IO.println s
""" % ", ".join("`Nizam.MasaratNass.Dabit." + x for x in HISAB)
MASADIR = {
    "mughni.txt": "f37ac2bb4b273f59169053dd0ac2abf50a52846a7e87ddf689ee5c0b87f77e7d",
    "qatr.txt": "2d9241beca1b138187ace8f6782d5eed68f3864f402ec1d5fc90fdeb306ceb9d",
    "sibawayhi.txt": "a160f940bb194e6fe7e6655d2c7f28e41f1fc648c4c5e340cc4e42306d5cb625",
    "a2.txt": "8252ca521c91c285b0344b74ab5fc956f088447c8c7811fd5c95c6c2717b8401",
}
# نطاقُ المواصفة (wasf.md، «المصادر والنطاق»)
NITAQ = {
    "مغني": ("mughni.txt", [(5899, 5957), (6302, 6306), (2613, 2614)]),
    "قطر": ("qatr.txt", [(115, 118), (403, 408), (326, 332), (189, 190), (124, 128), (137, 143)]),
    "كتاب": ("sibawayhi.txt", [(9782, 9787)]),
    "ج3": ("a2.txt", [(1100, 1100), (1419, 1419)]),
}
NATIJA_1 = "12078ad62571cf580b7bb694d354665d1fbf60ddc7e72b7fb016e4070ac5d0ec"  # natija_1.json كما أُودع أوّلًا
NS = "Nizam.MasaratNass.Dabit."
LEAN_NATIJA = [NS + x for x in ["majal", "makharij_halat", "natija", "natija_haql", "natija_fia", "akhta_1", "azwaj_1"]]
HUQUL = ["j1", "j2", "haffa", "fajwa", "marsa"]
FIAT = ["موجب", "حد", "خارج", "غموض"]
ASNAF = ["sawab", "naqsTaghtiya", "tajawuz", "khata", "ikhtiyar"]
HAFFAT = ["تعليق", "سببية_ماضية", "امتناع_لوجود", "جمع", "ترتيب_تعقيب", "ترتيب_تراخ", "صلة", "لا_حافة", "لا_حكم"]
FAJAWAT = ["لا_فجوة", "جواب_غائب", "مرجع_غائب", "عائد_غير_ظاهر", "لا_حكم"]
LA = "لا_حكم"

fashal = []
najah = 0


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def tahaqqaq(shart, risala):
    global najah
    if shart:
        najah += 1
    else:
        fashal.append(risala)


def bila_shakl(s):
    """القيمةُ بلا علامات الشكل («مودَعة» ← «مودعة»)؛ و`None` كما هي."""
    return s if s is None else "".join(c for c in s if not ("\u064b" <= c <= "\u0652"))


def qiyam(h):
    """الحقولُ الخمسة من حالةٍ أو بديل، بلا شكل."""
    return [bila_shakl(h[k]) for k in HUQUL]


def majal_json(halat):
    """أعدادُ المجال بترتيب `majalAadad` في Nizam/MasaratDabit.lean."""
    c = lambda p: sum(1 for h in halat if p(h))
    m = lambda h: bila_shakl(h["marsa"])
    return ([len(halat)] + [c(lambda h: h["fia"] == f) for f in FIAT] + [c(lambda h: h["j2"] is not None)]
            + [c(lambda h: bila_shakl(h["haffa"]) == x) for x in HAFFAT] + [c(lambda h: bila_shakl(h["fajwa"]) == x) for x in FAJAWAT]
            + [c(lambda h: m(h) == "لا_مرسى"), c(lambda h: m(h) == "محتمل"), c(lambda h: m(h).startswith("معين:")), c(lambda h: m(h) == LA)]
            + [c(lambda h: h["zawj"] is not None)])


# ٥ — المقارنةُ من المواصفة، على مخرج الأداة
def makhraj_adat(nusus):
    """مخرجُ `masarat`: لكلّ جملةٍ حقولُها الخمسة (و«-» حيث لا جملةَ ثانية)."""
    with tempfile.TemporaryDirectory() as d:
        p = pathlib.Path(d) / "halat.txt"
        p.write_text("\n".join(nusus) + "\n", encoding="utf-8")
        r = subprocess.run([str(ADAT), str(p)], capture_output=True, text=True, encoding="utf-8")
    if r.returncode != 0:
        tahaqqaq(False, f"الأداةُ خرجت {r.returncode}: {r.stderr[:200]}")
        return []
    return [s.split("\t")[1:] for s in r.stdout.splitlines()]


def qarin(e, o):
    return "sawab" if e == o else "naqsTaghtiya" if o == LA else "tajawuz" if e == LA else "khata"


def qarin_gh(a, b, o):
    return qarin(a, o) if a == b else "sawab" if o == LA else "ikhtiyar" if o in (a, b) else "khata"


def huqul(h, m):
    """الحقولُ المسؤولةُ وصنفُ كلٍّ منها، بنصّ §القياس من المواصفة؛ وحيث لا جملةَ ثانيةً في المخرج فهي «لا حكم»."""
    m = [LA if (k == 1 and x == "-") else x for k, x in enumerate(m)]
    j2 = lambda x: LA if x is None else x
    if h["badail"] is None:
        e = qiyam(h)
        return [(k, qarin(j2(e[i]), m[i])) for i, k in enumerate(HUQUL) if not (k == "j2" and e[i] is None)]
    a, b = (qiyam(x) for x in h["badail"])
    return [(k, qarin_gh(j2(a[i]), j2(b[i]), m[i])) for i, k in enumerate(HUQUL) if not (k == "j2" and a[i] is None and b[i] is None)]


# ١. التجميد
tajmid = json.loads((D / "tajmid.json").read_text(encoding="utf-8"))
for milaf, haql in (("wasf.md", "wasf_sha256"), ("cases.json", "cases_sha256"), ("fahs_cases.py", "fahs_cases_sha256"), ("taalif.md", "taalif_sha256"),
                    ("bina_cases.py", "bina_cases_sha256")):
    tahaqqaq(sha(D / milaf) == tajmid[haql], f"بصمةُ {milaf} غيرُ المسجَّلة في tajmid.json")
tahaqqaq({x["milaf"]: x["sha256"] for x in tajmid["masadir"]} == MASADIR and len(tajmid["masadir"]) == len(MASADIR), "بصماتُ المصادر في tajmid.json غيرُ بصمات المودَعات")

# ٢. المولَّد
r = subprocess.run([sys.executable, "-I", str(BINA), "--check"], capture_output=True, text=True)
tahaqqaq(r.returncode == 0, "Nizam/MasaratDawabit.lean ليس مخرجَ المولِّد: " + (r.stdout + r.stderr).strip()[-300:])

# ٣. السجلّات
raqm = lambda p: int(re.search(r"natija_(\d+)\.json$", p.name).group(1))
natayij = sorted(D.glob("natija_*.json"), key=raqm)
arqam = [raqm(p) for p in natayij]
tahaqqaq(bool(arqam) and arqam == list(range(1, len(arqam) + 1)), f"أرقامُ السجلّات غيرُ متتالية من 1: {arqam}")
if natayij:
    tahaqqaq(sha(natayij[0]) == NATIJA_1, "natija_1.json غيرُ ما أُودع أوّلًا")
for k, p in enumerate(natayij):
    n = json.loads(p.read_text(encoding="utf-8"))
    tahaqqaq(n["tashghil"] == k + 1, f"{p.name}: رقمُ التشغيل فيه {n['tashghil']}")
    tahaqqaq(n["cases_sha256"] == tajmid["cases_sha256"], f"{p.name}: لغير الحالات المجمَّدة")
    if k > 0:
        tahaqqaq(n.get("qablaha", {}).get(natayij[k - 1].name) == sha(natayij[k - 1]), f"{p.name} لا يحمل بصمةَ {natayij[k - 1].name}: سجلٌّ قديمٌ تغيّر")

qiyas = QIYAS.read_text(encoding="utf-8")
halat = json.loads((D / "cases.json").read_text(encoding="utf-8"))
akhir = json.loads(natayij[-1].read_text(encoding="utf-8")) if natayij else None


def mubarhana(namat, ism):
    """نصُّ المبرهنة بصيغتها، أو فشلٌ باسمها."""
    m = re.search(namat, qiyas, re.S)
    tahaqqaq(m is not None, f"لا مبرهنةَ {ism} بصيغتها في Nizam/MasaratQiyas.lean")
    return m


adad = lambda s: [int(x) for x in s.split(",")]
ihsaat = lambda s: [adad(t) for t in re.findall(r"⟨([\d, ]+)⟩", s)]
if akhir:
    isim = natayij[-1].name
    tahaqqaq({m: x["sha256"] for m, x in akhir["shifra"].items()} == {m: sha(JADHR / m) for m in SHIFRA}, f"{isim} لغير الشفرة الحاليّة: تغيّر ملفٌّ من SHIFRA بعد آخر تشغيل")
    for namat, ism, haql, mafatih in ((r"theorem natija : ihsa natayijuhu = (⟨[\d, ]+⟩) := by", "natija", "ihsa", None),
                                      (r"theorem natija_haql :(.*?):= by", "natija_haql", "bil_haql", HUQUL),
                                      (r"theorem natija_fia :(.*?):= by", "natija_fia", "bil_fia", FIAT)):
        m = mubarhana(namat, ism)
        if m:
            t = ihsaat(m.group(1))
            taw = [akhir[haql]] if mafatih is None else [akhir[haql][k] for k in mafatih]
            tahaqqaq(t == [[x[a] for a in ASNAF] for x in taw], f"{isim}: {haql} غيرُ مبرهنة {ism}")
    m = mubarhana(r"theorem akhta_1 :\s*akhta natayijuhu = \[(.*?)\] := by", "akhta_1")
    if m:
        tahaqqaq([list(x) for x in re.findall(r'\("(\w+)", \.(\w+), \.(\w+)\)', m.group(1))] == akhir["akhta"], f"{isim}: akhta غيرُ مبرهنة akhta_1")
    m = mubarhana(r"theorem azwaj_1 :\s*azwaj halat \(makharij halat\) = \[(.*?)\] := by", "azwaj_1")
    if m:
        tahaqqaq([[a, b, c == "true", d == "true"] for a, b, c, d in re.findall(r'\("(\w+)", "(\w+)", (true|false), (true|false)\)', m.group(1))] == akhir["azwaj"], f"{isim}: azwaj غيرُ مبرهنة azwaj_1")
    tahaqqaq(akhir["lean"] == LEAN_NATIJA and all(re.search(r"^theorem %s\b" % re.escape(x[len(NS):]), qiyas, re.M) for x in akhir["lean"]), f"{isim}: حقلُ lean غيرُ مبرهنات Nizam/MasaratQiyas.lean")
    tahaqqaq(akhir["halat"] == len(halat), f"{isim}: halat غيرُ ما في cases.json")

    # ٥. المقارنةُ ثانيةً من المواصفة، على مخرج الأداة
    makharij = makhraj_adat([h["nass"] for h in halat])
    tahaqqaq(len(makharij) == len(halat), f"٥ الأداةُ أخرجت {len(makharij)} جملةً لـ{len(halat)} حالة")
    if len(makharij) == len(halat):
        N = [(h["id"], h["fia"], k, x) for h, m in zip(halat, makharij) for k, x in huqul(h, m)]
        c = lambda l: {a: sum(1 for x in l if x[3] == a) for a in ASNAF}
        tahaqqaq(c(N) == akhir["ihsa"], f"٥ الأعدادُ على مخرج الأداة {c(N)} غيرُ {isim}")
        tahaqqaq({k: c([x for x in N if x[2] == k]) for k in HUQUL} == akhir["bil_haql"], f"٥ أعدادُ الحقول على مخرج الأداة غيرُ {isim}")
        tahaqqaq({f: c([x for x in N if x[1] == f]) for f in FIAT} == akhir["bil_fia"], f"٥ أعدادُ الفئات على مخرج الأداة غيرُ {isim}")
        tahaqqaq([[a, k, x] for a, _, k, x in N if x != "sawab"] == akhir["akhta"], f"٥ الإخفاقاتُ على مخرج الأداة غيرُ {isim}")
        B = {h["id"]: (h, m) for h, m in zip(halat, makharij)}
        tam = lambda i: all(x == "sawab" for _, x in huqul(*B[i]))
        z = [[i, h["zawj"], m != B[h["zawj"]][1], tam(i) and tam(h["zawj"])] for i, (h, m) in B.items() if h["zawj"] is not None and i < h["zawj"]]
        tahaqqaq(z == akhir["azwaj"], f"٥ الأزواجُ على مخرج الأداة غيرُ {isim}")

# ٣د. بصمةُ الشفرة محسوبةٌ: ما يبلغه الحسابُ هو SHIFRA
try:
    r = subprocess.run(["lake", "env", "lean", "--stdin"], input=SHIFRA_LEAN, cwd=JADHR, capture_output=True, text=True, timeout=900)
    if r.returncode != 0:
        tahaqqaq(False, "تعذّر حسابُ SHIFRA بـLean: " + (r.stdout + r.stderr)[-400:])
    else:
        hisab = sorted(x.replace(".", "/") + ".lean" for x in r.stdout.split() if x)
        tahaqqaq(hisab == sorted(SHIFRA), f"SHIFRA غيرُ ما يبلغه الحساب: زائدٌ {sorted(set(SHIFRA) - set(hisab))}، ناقصٌ {sorted(set(hisab) - set(SHIFRA))}")
except (FileNotFoundError, subprocess.TimeoutExpired) as e:
    tahaqqaq(False, f"تعذّر حسابُ SHIFRA بـlake: {e}")

# ٤. المجال من cases.json وحده
m = mubarhana(r"theorem majal : majalAadad halat = \[([\d, ]+)\]", "majal")
if m:
    tahaqqaq(adad(m.group(1)) == majal_json(halat), f"majal {adad(m.group(1))} غيرُ ما في cases.json {majal_json(halat)}")

# ٦. السندُ على المودَع
mdir = os.environ.get("MUDAA_DIR")
if mdir and all((pathlib.Path(mdir) / f).exists() and sha(pathlib.Path(mdir) / f) == b for f, b in MASADIR.items()):
    sutur = {m: (pathlib.Path(mdir) / f).read_text(encoding="utf-8").split("\n") for m, (f, _) in NITAQ.items()}
    nh = 0
    for h in halat:
        for s in h["sanad"] or []:
            nh += 1
            m, k = s["masdar"], s["satr"]
            tahaqqaq(m in NITAQ and any(a <= k <= b for a, b in NITAQ[m][1]) and s["nass"] in re.sub(r"^(~~|# |### \| )", "", sutur[m][k - 1]),
                     f"٦ سندُ {h['id']} ليس في {m} س{k} بحذف البادئة وحدها، أو خارجَ النطاق")
    ziyada = f"؛ و{nh} سندًا للحالات في أسطرها"
else:
    ziyada = "؛ السندُ لم يُفحص (المودَعات غائبة)"

if fashal:
    print("\n".join(x[:600] for x in fashal))
    print(f"ضابط المسارات الثلاثة: فشل {len(fashal)}")
    sys.exit(1)
print(f"ضابط المسارات الثلاثة: {najah}/{najah} — {len(halat)} حالةً، و{len(arqam)} سجلًّا آخرُها natija_{arqam[-1]} لبصمات الشفرة الحاليّة{ziyada}")
