"""الجبرُ المرخَّص المتدرّج لتوليد المبنيّ (Jisr/MabniJabr.lean والأداة `jabr --mabni`، Qari/Jabr.lean).

**وسمُ التوقّعات.** التوقّعاتُ في ١–٣ كتبها البنّاءُ باليد من قطر الندى والألفيّة **قبل** أن تُشغَّل الأداةُ على هذه المُدخَلات
(الأحكامُ وحدُها، لا نصُّ المخرج: شكلُ الأسطر من رأس `Qari/Jabr.lean`)، وفي ٤ رآها البنّاءُ في المخرج قبل الكتابة (حارسُ تراجع، معلَن).
واستقلالُها أنّها لا تُحسب بالشيفرة المفحوصة. والقطعةُ بنيةٌ تعيد بناءَ أحكامٍ منقولةٍ قوانينَ، لا ضابطَ مجمَّدَ لها (عدُّها خارج البند 2أ
قراءةُ البنّاء تنتظر إمضاءَ المالك).
- الوضعُ المعجميُّ من صفوف `Jisr/MajariKalim.lean` (`mabni`): «من» سكون، و«قد» سكون، و«حيث» فتحٌ وضمّ، و«لو» لا صفَّ له.
- الماضي على الفتح (القطر س55)، ومع واو الجماعة على الضمّ (س55–56)، ومع الضمير المرفوع المتحرّك على السكون (س56)؛ والأمرُ على
  السكون (س59)، والمعتلُّ على حذف آخره (س60)، ومع الواو على حذف النون (س62)؛ والمضارعُ معرب (س68) إلّا مع نون النسوة فيسكن
  (س67) ونون التوكيد المباشرة فيفتح (س67–68)؛ والاسمُ المتمكّن معرب (س47)، والمنادى المفرد المعرفة يُبنى على ما يُرفع به (س272–273)،
  واسمُ «لا» النافية غيرُ المضاف على الفتح (س202–203)؛ و«قبل» معربةٌ منصوبةً نكرةً (الألفيّة س535) ومبنيّةٌ على الضمّ مقطوعةً عن الإضافة
  (القطر س50–51)؛ ولها صفٌّ في جدول MajariKalim (سيبويه س139) فبفئة `ghayrMutamakkin` تُبنى معجميًّا على الضمّ — والفئةُ على عهدة المُدخِل.
- التعارضُ (حرفٌ ومضارعٌ معًا، أو ماضٍ ومضارع، أو نوعان من البناء في رتبةٍ واحدة) «لا حكم»، وبلا وقائع «لا حكم»: تصميمُ القطعة (`hukmMin`)، لا قاعدةُ لغة.

١. `jabr --mabni` على تسعةٍ وعشرين مُدخَلًا: سطرُ `wad` وسطرُ `hukm` بنصّهما، وبالاقتراح سطرُ `iqtirah`.
٢. كلُّ علامةٍ في `hukm` لها سطرُ `maqbul` بسلسلةٍ آخرُها `qanun(…)` (`alama_min_maqbul` مطبَّقةً على المخرج)، ولا سطرَ `maqbul` بلا وقائع.
٣. الموضعُ ووضعُ السطح لا يغيّران الحكم: الأداةُ لا تأخذهما، والمبرهناتُ `hukm_mawdi` و`hukm_wad` و`hukm_tahqiq` و`hukm_maktub` في
   Jisr/MabniJabr.lean بنصّ عبارتها (فحصُ نصٍّ كاشفٌ مع البناء، بلا طفرةٍ تخصّه).
٤. الاستعمالُ الخاطئ يخرج 2 بلا مخرج: واقعةٌ لا تُعرف، و`--iqtirah` بلا صنف، وصنفٌ أو علامةٌ لا تُعرف، وثلاثةُ وسائط بعده، وبلا لفظ.
٥. الأداةُ في lakefile.toml وفي `defaultTargets` (بلا طفرة: lakefile.toml خارج امتدادات الطفرات).
ويفحص، إن حضر المودَعان (MUDAA_DIR/qatr.txt وalfiyya.txt ببصمتيهما المختومتين)، ولا طفرةَ له لأنّ CI بلا مودَع:
٦. الأسانيد: 18 في `asanidQatr` و11 في `asanidAlfiyya` (Jisr/MabniJabr.lean)، كلُّ قطعةٍ في أسطرها داخل نطاق مصدرها، على النصّ
   موصولَ الأسطر بحذف البادئة («~~» أو «# ») وعلامات الصفحات (PageV..P..) والمخطوط (ms..) وتوحيد البياض، وبأدنى مدًى (لا سطرَ
   زائدًا في طرفيه) — طريقةُ `tahaqquq/test_majari.py` ٥ بعينها.

الطفرات (`tahaqquq/tafrat.json`): قاتلُ كلٍّ يُكتب هنا من سجلّ `tafrat_juz.py` بعد تشغيلها، لا قبله.
P1886–P1898 على Jisr/MabniJabr.lean قتلها `lake build` (Jisr/MabniJabr.lean)، وP1899–P1903 على Qari/Jabr.lean قتلها هذا الاختبار؛
سجلُّ `tafrat_juz.py` على شجرة العمل فوق f3c8bea (2026-12-26، 16:40–17:10 UTC تقريبًا؛ قُتلت 18 من 18)، بعد `lake build` كاملًا
على الشجرة (896 عملًا) لئلّا تعيد كلُّ نسخةٍ بناءَ Nizam/Wiratha.lean.
التشغيل: python3 -I tahaqquq/test_mabni.py
"""
import hashlib
import os
import pathlib
import re
import subprocess
import sys

JADHR = pathlib.Path(__file__).resolve().parent.parent
JABR = JADHR / ".lake/build/bin/jabr"
SHIFRA = JADHR / "Jisr/MabniJabr.lean"
BASMAT_QATR = "2d9241beca1b138187ace8f6782d5eed68f3864f402ec1d5fc90fdeb306ceb9d"
BASMAT_ALFIYYA = "13b351a0a02d9060fdedbb5db568544718eb4e89bef323f5572b8a26c0921ca0"
NITAQ_QATR = (44, 275)
NITAQ_ALFIYYA = (62, 535)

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


def shaghghil(args):
    r = subprocess.run([str(JABR)] + args, capture_output=True, text=True)
    return r.returncode, r.stdout.split("\n")[:-1] if r.stdout else []


# ١. الأحكام بتوقّعاتٍ يدويّة: (اللفظ، الوقائع، سطرُ wad، سطرُ hukm، [الاقتراح، سطرُ iqtirah])
HALAT = [
    ("من", ["fia:ghayrMutamakkin"], "wad\tمن\tsukun", "hukm\tmabni\tmujami\tsukun",
     ["mabni", "sukun"], "iqtirah\tmabni\tsukun\tمرخَّص"),
    ("من", ["fia:ghayrMutamakkin"], "wad\tمن\tsukun", "hukm\tmabni\tmujami\tsukun",
     ["mabni", "fatha"], "iqtirah\tmabni\tfatha\tممتنع"),
    ("من", ["fia:ghayrMutamakkin"], "wad\tمن\tsukun", "hukm\tmabni\tmujami\tsukun",
     ["murab"], "iqtirah\tmurab\t-\tممتنع"),
    ("قد", ["fia:harf"], "wad\tقد\tsukun", "hukm\tmabni\tmujami\tsukun", None, None),
    ("حيث", ["fia:ghayrMutamakkin"], "wad\tحيث\tfatha damma", "hukm\tmabni\tmujami\tdamma fatha", None, None),
    ("لو", ["fia:harf"], "wad\tلو\t-", "hukm\tmabni\tmujami\t-", ["mabni", "sukun"], "iqtirah\tmabni\tsukun\tلا حكم"),
    ("ضرب", ["qalib:madi", "lahiqa:bila"], "wad\tضرب\t-", "hukm\tmabni\tsigha\tfatha", None, None),
    ("ضربوا", ["qalib:madi", "lahiqa:wawJamaa"], "wad\tضربوا\t-", "hukm\tmabni\tsigha\tdamma", None, None),
    ("ضربت", ["qalib:madi", "lahiqa:damirRafMutaharrik"], "wad\tضربت\t-", "hukm\tmabni\tsigha\tsukun", None, None),
    ("ضربا", ["qalib:madi", "lahiqa:alifIthnayn"], "wad\tضربا\t-", "hukm\tlaHukm\t-\t-",
     ["mabni", "fatha"], "iqtirah\tmabni\tfatha\tلا حكم"),
    ("اضرب", ["qalib:amr", "lahiqa:bila", "bunya:sahih"], "wad\tاضرب\t-", "hukm\tmabni\tsigha\tsukun", None, None),
    ("اغز", ["qalib:amr", "lahiqa:bila", "bunya:mutall"], "wad\tاغز\t-", "hukm\tmabni\tsigha\thadhfAkhir", None, None),
    ("قوموا", ["qalib:amr", "lahiqa:wawJamaa"], "wad\tقوموا\t-", "hukm\tmabni\tsigha\thadhfNun", None, None),
    ("يكتب", ["qalib:mudari", "lahiqa:bila"], "wad\tيكتب\t-", "hukm\tmurab\t-\t-", ["mabni", "sukun"], "iqtirah\tmabni\tsukun\tممتنع"),
    ("يكتب", ["qalib:mudari", "lahiqa:bila"], "wad\tيكتب\t-", "hukm\tmurab\t-\t-", ["murab", "damma"], "iqtirah\tmurab\tdamma\tلا حكم"),
    ("يكتب", ["qalib:mudari", "lahiqa:bila"], "wad\tيكتب\t-", "hukm\tmurab\t-\t-", ["murab"], "iqtirah\tmurab\t-\tمرخَّص"),
    ("يكتبن", ["qalib:mudari", "lahiqa:niswa"], "wad\tيكتبن\t-", "hukm\tmabni\tittisal\tsukun", None, None),
    ("لينبذن", ["qalib:mudari", "lahiqa:tawkidMubashir"], "wad\tلينبذن\t-", "hukm\tmabni\tittisal\tfatha", None, None),
    ("زيد", ["fia:ismMutamakkin"], "wad\tزيد\t-", "hukm\tmurab\t-\t-", None, None),
    ("زيد", ["fia:ismMutamakkin", "mawqi:nidaMufradMarifa"], "wad\tزيد\t-", "hukm\tmabni\ttarkibi\tdamma", None, None),
    ("رجل", ["fia:ismMutamakkin", "mawqi:ismLaNafiya"], "wad\tرجل\t-", "hukm\tmabni\ttarkibi\tfatha", None, None),
    # «قبل» لها صفٌّ في `MajariKalim.mabni` (س111 هناك؛ سيبويه س139 «نحو حيث وقبل وبعد»): الضمّ. كان المتوقَّعُ في سطر wad «-» من ذاكرة
    # البنّاء للتصميم، وصُحّح بعد قراءة الصفّ بالأداة: سطرُ wad يطبع الجدولَ لا الحكمَ، والحكمُ (معرب، ثمّ تركيبيٌّ مقطوعًا عن الإضافة) لم يتغيّر.
    ("قبل", ["fia:zarfQablBad"], "wad\tقبل\tdamma", "hukm\tmurab\t-\t-", None, None),
    ("قبل", ["fia:zarfQablBad", "mawqi:qatIdafa"], "wad\tقبل\tdamma", "hukm\tmabni\ttarkibi\tdamma", None, None),
    ("قبل", ["fia:ghayrMutamakkin"], "wad\tقبل\tdamma", "hukm\tmabni\tmujami\tdamma", None, None),
    ("قد", ["fia:harf", "qalib:mudari"], "wad\tقد\tsukun", "hukm\tlaHukm\t-\t-", None, None),
    ("ضرب", ["qalib:madi", "lahiqa:bila", "qalib:mudari"], "wad\tضرب\t-", "hukm\tlaHukm\t-\t-", None, None),
    ("قد", ["fia:harf", "qalib:madi", "lahiqa:bila"], "wad\tقد\tsukun", "hukm\tlaHukm\t-\t-", None, None),
    ("زيد", ["qalib:mudari", "lahiqa:niswa", "fia:ismMutamakkin", "mawqi:nidaMufradMarifa"], "wad\tزيد\t-", "hukm\tlaHukm\t-\t-",
     None, None),
    ("ضرب", [], "wad\tضرب\t-", "hukm\tlaHukm\t-\t-", ["mabni", "sukun"], "iqtirah\tmabni\tsukun\tلا حكم"),
]

for lafz, haqaiq, wad, hukm, iq, iqs in HALAT:
    args = ["--mabni", lafz] + haqaiq + (["--iqtirah"] + iq if iq else [])
    code, out = shaghghil(args)
    ism = " ".join(args)
    tahaqqaq(code == 0, f"{ism}: خرج {code}")
    tahaqqaq(out[:1] == [wad], f"{ism}: سطرُ wad {out[:1]} لا {wad!r}")
    ahkam = [l for l in out if l.startswith("hukm\t")]
    tahaqqaq(ahkam == [hukm], f"{ism}: hukm {ahkam} لا {hukm!r}")
    iqt = [l for l in out if l.startswith("iqtirah\t")]
    tahaqqaq(iqt == ([iqs] if iqs else []), f"{ism}: iqtirah {iqt} لا {[iqs] if iqs else []}")
    # ٢. كلُّ علامةٍ في الحكم من ادّعاءٍ مقبولٍ بسلسلته، وبلا وقائع لا مقبول
    maqbul = [l.split("\t") for l in out if l.startswith("maqbul\t")]
    if not haqaiq:
        tahaqqaq(maqbul == [], f"{ism}: مقبولٌ بلا وقائع: {maqbul}")
    alamat = hukm.split("\t")[3]
    if alamat != "-":
        for a in alamat.split(" "):
            mawjud = [m for m in maqbul if m[1].endswith(":" + a) and m[2].split(" ")[-1].startswith("qanun(")]
            tahaqqaq(len(mawjud) >= 1, f"{ism}: العلامةُ {a} بلا ادّعاءٍ مقبولٍ بسلسلة")
    for m in maqbul:
        tahaqqaq(m[2].split(" ")[0].startswith("asl(") and m[2].split(" ")[-1].startswith("qanun("),
                 f"{ism}: سلسلةٌ لا تبدأ بأصلٍ وتنتهي بقانون: {m[2]}")

# ٣. المبرهناتُ الأربع بنصّ عبارتها (فحصُ نصٍّ كاشف)
nass = SHIFRA.read_text(encoding="utf-8")
for ism_m, ibara in [
    ("hukm_mawdi", "hukm { t with mawdi := m } = hukm t := rfl"),
    ("hukm_wad", "hukm { t with wad := w } = hukm t := rfl"),
    ("hukm_tahqiq", "hukm { t with tahqiq := x } = hukm t := rfl"),
    ("hukm_maktub", "hukm { t with maktub := a } = hukm t := rfl"),
]:
    tahaqqaq(f"theorem {ism_m} " in nass and ibara in nass, f"المبرهنةُ {ism_m} ليست بعبارتها في Jisr/MabniJabr.lean")

# ٤. الاستعمالُ الخاطئ
for args in [
    ["--mabni", "من", "fia:zzz"],
    ["--mabni", "من", "fia:ghayrMutamakkin", "qalib:zz"],
    ["--mabni", "من", "fia:harf", "--iqtirah"],
    ["--mabni", "من", "fia:harf", "--iqtirah", "zz"],
    ["--mabni", "من", "fia:harf", "--iqtirah", "mabni", "zz"],
    ["--mabni", "من", "fia:harf", "--iqtirah", "mabni", "sukun", "zz"],
    ["--mabni"],
]:
    code, out = shaghghil(args)
    tahaqqaq(code == 2 and out == [], f"{' '.join(args)}: خرج {code} بمخرج {out}")

# ٥. الأداةُ مبنيّةٌ في lake build
lakefile = (JADHR / "lakefile.toml").read_text(encoding="utf-8")
tahaqqaq('name = "jabr"' in lakefile and re.search(r'defaultTargets\s*=\s*\[[^\]]*"jabr"', lakefile) is not None,
         "jabr ليست في lakefile.toml أو ليست في defaultTargets")

# ٦. الأسانيد على المودَعين
mdir = os.environ.get("MUDAA_DIR")


def nazzif(s):
    s = re.sub(r"^(~~|# )", "", s)
    s = re.sub(r"PageV\d+P\d+|ms\d+", " ", s)
    return re.sub(r"\s+", " ", s).strip()


def fahs_asanid(milaf, basma, nitaq, qaima):
    kitab = pathlib.Path(mdir) / milaf if mdir else None
    if not (kitab and kitab.exists() and sha(kitab) == basma):
        return None
    sutur = kitab.read_text(encoding="utf-8").split("\n")

    def mawsul(a, b):
        return " ".join(nazzif(sutur[i - 1]) for i in range(a, b + 1))

    m = re.search(r"def " + qaima + r"\b.*?\]\n", nass, re.S)
    tahaqqaq(m is not None, f"{qaima} غائبةٌ عن الشفرة")
    asanid = re.findall(r'\("(\w+)", (\d+), (\d+), "([^"]+)"\)', m.group(0) if m else "")
    for qaida, a, b, n in asanid:
        a, b = int(a), int(b)
        tahaqqaq(nitaq[0] <= a <= b <= nitaq[1], f"سندُ {qaida} خارجَ نطاق {milaf}: {a}–{b}")
        tahaqqaq(n in mawsul(a, b), f"سندُ {qaida} ليس في {milaf} س{a}–{b}: «{n}»")
        tahaqqaq(a == b or (n not in mawsul(a + 1, b) and n not in mawsul(a, b - 1)),
                 f"سندُ {qaida} أوسعُ من موضعه في {milaf}: س{a}–{b}")
    return len(asanid)


nq = fahs_asanid("qatr.txt", BASMAT_QATR, NITAQ_QATR, "asanidQatr")
na = fahs_asanid("alfiyya.txt", BASMAT_ALFIYYA, NITAQ_ALFIYYA, "asanidAlfiyya")
if nq is not None and na is not None:
    tahaqqaq(nq == 18 and na == 11, f"عددُ الأسانيد {nq} و{na} لا 18 و11")
    ziyada = f"؛ و{nq} سندًا من القطر و{na} من الألفيّة في أسطرها"
else:
    ziyada = "؛ الأسانيدُ لم تُفحص (المودَعان غائبان)"

if fashal:
    print("\n".join(fashal))
    print(f"المبنيّ جبرًا: فشل {len(fashal)}")
    sys.exit(1)
print(f"المبنيّ جبرًا: {najah} فحصًا على {len(HALAT)} مُدخَلًا{ziyada}")
