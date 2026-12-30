"""ضابطُ «ما تودِعه الجملةُ في المعرفة» المجمَّد (hawkama/منهج_الضوابط.md §٤؛ tahaqquq/dawabit/wadaa/).

يفحص، بلا مودَع:
١. التجميد: بصماتُ wasf.md وcases.json وfahs_cases.py وtaalif.md هي المسجَّلة في tajmid.json، وبصماتُ المصادر فيه بصماتُ المودَعات.
٢. المولَّد: Nizam/IdaaDawabit.lean مخرجُ scripts/bina_dawabit_wadaa.py على cases.json بايتًا.
٣. السجلّات: natija_1.json … natija_N.json متتالية، كلٌّ للحالات المجمَّدة. وبصمةُ natija_1.json ثابتةٌ هنا (NATIJA_1)، وكلُّ سجلٍّ بعده يحمل بصمةَ ما قبله.
   وآخرُها لبصمات الشفرة الحاليّة (SHIFRA)، وأعدادُه (ihsa، bil_haql، bil_fia، akhta، azwaj) أعدادُ مبرهنات Nizam/IdaaQiyas.lean، وكلُّ اسمٍ في حقل lean مبرهنةٌ هناك.
   ٣د. وSHIFRA هي ما يحسبه Lean من البيئة المبنيّة: كلُّ ملفٍّ فيه ثابتٌ يبلغه حسابُ المخرج أو المقارنة.
٤. المجال: أعدادُه محسوبةٌ من cases.json هنا، وهي قائمةُ مبرهنة `majal`.
٥. والمقارنةُ كُتبت ثانيةً هنا من المواصفة (§القياس): على مخرج الأداة `taghyir --nass` في جمل الحالات، فتخرج أعدادُ آخر سجلٍّ وإخفاقاتُه وأزواجُه.
ويفحص، إن حضرت المودَعات (MUDAA_DIR) ببصماتها، ولا طفرةَ له لأنّ وظائف الطفرات بلا مودَع:
٦. كلُّ `sanad.nass` في الحالات في سطره بحذف البادئة وحدها، وفي نطاق المواصفة.
التشغيل: python3 -I tahaqquq/test_wadaa_dabit.py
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
D = JADHR / "tahaqquq" / "dawabit" / "wadaa"
QIYAS = JADHR / "Nizam/IdaaQiyas.lean"
BINA = JADHR / "scripts/bina_dawabit_wadaa.py"
ADAT = JADHR / ".lake/build/bin/taghyir"
# بصمةُ الشفرة: كلُّ ملفٍّ فيه ثابتٌ يبلغه حسابُ المخرج أو المقارنة (قيمُ التعريفات وأنواعُها، لا أجسامُ المبرهنات ولا أنواعُها)، يحسبها ٣د بـLean.
SHIFRA = ["Dal/Jumla.lean", "Dal/Khaliya.lean", "Dal/Makharij.lean", "Dal/QiraaTahsil.lean", "Dal/Tahsil.lean", "Jisr/AdawatJadwal.lean", "Jisr/AwamilJadwal.lean",
          "Jisr/AwzanJadwal.lean", "Jisr/AwzanJami.lean", "Jisr/FilMuwallad.lean", "Jisr/IlalIdgham.lean", "Jisr/Mulhaqat.lean", "Jisr/QawaidJadwal.lean",
          "Jisr/Tahlil.lean", "Jisr/TanahiMufrad.lean", "Jisr/Utur.lean", "Madlul/Fard116.lean", "Madlul/Fard116Data.lean", "Madlul/JidhrMashhud.lean",
          "Nizam/Athar.lean", "Nizam/IdaaDabit.lean", "Nizam/IdaaNass.lean", "Nizam/Rabt.lean", "Nizam/Silsila.lean", "SLGE/Kull.lean", "SLGE/Maqam.lean",
          "SLGE/Muwahhad.lean", "SLGE/Simat.lean", "SLGE/Simat2.lean", "SLGE/Tarkib.lean", "SLGE/TarkibLit.lean"]
HISAB = ["makharij", "natayij", "ihsa", "fiHaql", "fiFia", "akhta", "azwaj"]
# يُقرأ بـ `lake env lean --stdin` على البيئة المبنيّة: وحداتُ المشروع التي فيها ثابتٌ يبلغه الحساب.
SHIFRA_LEAN = """import Lean
import Nizam.IdaaDabit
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
""" % ", ".join("`Nizam.IdaaNass.Dabit." + x for x in HISAB)
MASADIR = {
    "sibawayhi.txt": "a160f940bb194e6fe7e6655d2c7f28e41f1fc648c4c5e340cc4e42306d5cb625",
    "qatr.txt": "2d9241beca1b138187ace8f6782d5eed68f3864f402ec1d5fc90fdeb306ceb9d",
    "a2.txt": "8252ca521c91c285b0344b74ab5fc956f088447c8c7811fd5c95c6c2717b8401",
    "mughni.txt": "f37ac2bb4b273f59169053dd0ac2abf50a52846a7e87ddf689ee5c0b87f77e7d",
}
# نطاقُ المواصفة (wasf.md، «المصادر والنطاق»)
NITAQ = {
    "كتاب": ("sibawayhi.txt", [(104, 110), (234, 240), (326, 353), (458, 463), (4206, 4213), (5706, 5714), (9755, 9762), (9782, 9787), (17595, 17603)]),
    "قطر": ("qatr.txt", [(53, 67), (73, 78), (82, 85), (88, 90), (96, 97), (110, 114), (123, 126), (149, 150), (152, 160), (187, 188), (219, 224), (241, 244),
                         (267, 268), (289, 300), (337, 343)]),
    "ج3": ("a2.txt", [(767, 767), (896, 896)]),
    "مغني": ("mughni.txt", [(6114, 6115)]),
}
NATIJA_1 = "d877f14fd1fc47a736cf5e1245742d9388f0a5fb224b0ce58a48ecc2fd86b38d"  # natija_1.json كما أُودع أوّلًا
NS = "Nizam.IdaaNass.Dabit."
LEAN_NATIJA = [NS + x for x in ["majal", "makharij_halat", "natija", "natija_haql", "natija_fia", "akhta_1", "azwaj_1"]]
HUQUL = ["hukm", "quwwa", "zaman", "wadia", "sabab"]
FIAT = ["موجب", "حد", "خارج", "عموم", "غموض"]
FIA_LEAN = ["mujib", "hadd", "kharij", "umum", "ghumud"]
ASNAF = ["sawab", "naqsTaghtiya", "idaaKhati", "imtinaKhati", "tajawuz", "khata", "naqisa", "zaida"]
ALAQAT = ["حدث", "منه", "نائبه", "منصوبه", "عليه", "بحرف", "هو_هو", "كائن"]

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


def majal_json(halat):
    """أعدادُ المجال بترتيب `majalAadad` في Nizam/IdaaDabit.lean."""
    c = lambda p: sum(1 for h in halat if p(h))
    return ([len(halat)] + [c(lambda h: h["fia"] == f) for f in FIAT] + [c(lambda h: h["hukm"] == x) for x in ("يودِع", "لا_يودِع", "لا_حكم")]
            + [c(lambda h: h["quwwa"] == x) for x in ("مثبت", "منفي")] + [c(lambda h: h["zaman"] == x) for x in ("مضى", "حال_أو_مستقبل", "مستقبل", "لا_ذكر")]
            + [c(lambda h: h["sabab"] == x) for x in ("أمر", "نهي", "استفهام", "تنبيه", "تعليق", "مردود")]
            + [c(lambda h: any(a[0] == x for a in h["wadia"] or [])) for x in ALAQAT] + [c(lambda h: h["zawj"] is not None)])


# ٥ — المقارنةُ من المواصفة، على مخرج الأداة
def makhraj_adat(nusus):
    """مخرجُ `taghyir --nass`: لكلّ جملةٍ (الحكم، القوّة، الزمن، السبب، العلاقاتُ مكتوبةً)."""
    with tempfile.TemporaryDirectory() as d:
        p = pathlib.Path(d) / "halat.txt"
        p.write_text("\n".join(nusus) + "\n", encoding="utf-8")
        r = subprocess.run([str(ADAT), "--nass", str(p)], capture_output=True, text=True, encoding="utf-8")
    if r.returncode != 0:
        tahaqqaq(False, f"الأداةُ خرجت {r.returncode}: {r.stderr[:200]}")
        return []
    l = []
    for s in r.stdout.splitlines()[1:]:
        f = s.split("\t")
        if f[0] == "jumla":
            l.append([f[2]] + (f[3:5] + [None] if f[2] == "يودِع" else [None, None, f[3]] if f[2] == "لا_يودِع" else [None] * 3) + [set()])
        elif f[0] == "+":
            a = f[1].split(": ", 1)[1]
            l[-1][4] |= set(a[len("ليس معًا ("):-1].split("، ")) if a.startswith("ليس معًا (") else {a}
    return l


def alaqa_nass(a):
    """علاقةُ cases.json كما تكتبها الأداة."""
    return " ".join(a)


def huqul(h, m):
    """الحقولُ المسؤولةُ في المتوقَّع ونتيجةُ كلٍّ منها، بنصّ §القياس من المواصفة."""
    hukm, quwwa, zaman, sabab, alaqat = m
    if hukm == h["hukm"]:
        q = "sawab"
    elif hukm == "لا_حكم":
        q = "naqsTaghtiya"
    elif hukm == "يودِع":
        q = "idaaKhati"
    else:
        q = "imtinaKhati" if h["hukm"] == "يودِع" else "tajawuz"
    l = [("hukm", q)]
    sawa = lambda a, b: "naqsTaghtiya" if hukm != h["hukm"] else "sawab" if a == b else "khata"
    if h["hukm"] == "يودِع":
        taw = {alaqa_nass(a) for a in h["wadia"]}
        w = "naqsTaghtiya" if hukm != h["hukm"] else "zaida" if alaqat - taw else "naqisa" if taw - alaqat else "sawab"
        l += [("quwwa", sawa(quwwa, h["quwwa"])), ("zaman", sawa(zaman, h["zaman"])), ("wadia", w)]
    elif h["hukm"] == "لا_يودِع":
        l += [("sabab", sawa(sabab, h["sabab"]))]
    return l


# ١. التجميد
tajmid = json.loads((D / "tajmid.json").read_text(encoding="utf-8"))
for milaf, haql in (("wasf.md", "wasf_sha256"), ("cases.json", "cases_sha256"), ("fahs_cases.py", "fahs_cases_sha256"), ("taalif.md", "taalif_sha256")):
    tahaqqaq(sha(D / milaf) == tajmid[haql], f"بصمةُ {milaf} غيرُ المسجَّلة في tajmid.json")
tahaqqaq({x["milaf"]: x["sha256"] for x in tajmid["masadir"]} == MASADIR and len(tajmid["masadir"]) == len(MASADIR), "بصماتُ المصادر في tajmid.json غيرُ بصمات المودَعات")

# ٢. المولَّد
r = subprocess.run([sys.executable, "-I", str(BINA), "--check"], capture_output=True, text=True)
tahaqqaq(r.returncode == 0, "Nizam/IdaaDawabit.lean ليس مخرجَ المولِّد: " + (r.stdout + r.stderr).strip()[-300:])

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
    tahaqqaq(m is not None, f"لا مبرهنةَ {ism} بصيغتها في Nizam/IdaaQiyas.lean")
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
    tahaqqaq(akhir["lean"] == LEAN_NATIJA and all(re.search(r"^theorem %s\b" % re.escape(x[len(NS):]), qiyas, re.M) for x in akhir["lean"]), f"{isim}: حقلُ lean غيرُ مبرهنات Nizam/IdaaQiyas.lean")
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
    print(f"ضابط ما تودِعه الجملة: فشل {len(fashal)}")
    sys.exit(1)
print(f"ضابط ما تودِعه الجملة: {najah}/{najah} — {len(halat)} حالةً، و{len(arqam)} سجلًّا آخرُها natija_{arqam[-1]} لبصمات الشفرة الحاليّة{ziyada}")
