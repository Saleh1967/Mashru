"""يولّد Nizam/MasaratDawabit.lean من حالات ضابط «ما تودِعه المساراتُ الثلاثة» المجمَّدة (tahaqquq/dawabit/masarat/cases.json).

لا حكمَ هنا ولا تصحيح: كلُّ قيمةٍ تُنقل إلى منشئها في Lean بجدولٍ ثابت (بعد حذف علامات الشكل من القيمة وحدها، لأنّ المواصفة
تكتب «مودَعة» و«معلَّقة» و«معيَّن» مشكولة)، وما لا منشئَ له يُرفض باسمه. والجملةُ تُنقل نصًّا كما كُتبت ويقرؤها Lean
(`Nizam.MasaratNass.masarat`). والمخرجُ يطابقه tahaqquq/test_masarat_dabit.py بايتًا.

التشغيل: python3 -I scripts/bina_dawabit_masarat.py [--check]
"""
import hashlib
import json
import pathlib
import re
import sys

JADHR = pathlib.Path(__file__).resolve().parent.parent
HALAT = JADHR / "tahaqquq" / "dawabit" / "masarat" / "cases.json"
MAKHRAJ = JADHR / "Nizam" / "MasaratDawabit.lean"

FIA = {"موجب": ".mujib", "حد": ".hadd", "خارج": ".kharij", "غموض": ".ghumud"}
HAL = {"مودعة مثبت": ".muthbat", "مودعة منفي": ".manfi", "معلقة": ".muallaqa", "قيد": ".qayd", "لا_حكم": ".laHukm"}
HAFFA = {"تعليق": ".taliq", "سببية_ماضية": ".sababiyyaMadiya", "امتناع_لوجود": ".imtinaLiwujud", "جمع": ".jam", "ترتيب_تعقيب": ".tartibTaqib",
         "ترتيب_تراخ": ".tartibTarakhi", "صلة": ".sila", "لا_حافة": ".laHaffa", "لا_حكم": ".laHukm"}
FAJWA = {"لا_فجوة": ".laFajwa", "جواب_غائب": ".jawabGhaib", "مرجع_غائب": ".marjiGhaib", "عائد_غير_ظاهر": ".aidGhayrZahir", "لا_حكم": ".laHukm"}
MARSA = {"لا_مرسى": ".laMarsa", "محتمل": ".muhtamal", "لا_حكم": ".laHukm"}


def bila_shakl(s):
    return "".join(c for c in s if not ("\u064b" <= c <= "\u0652"))


def qima(jadwal, k, mawdi):
    if not isinstance(k, str) or bila_shakl(k) not in jadwal:
        raise SystemExit(f"قيمةٌ لا منشئَ لها: «{k}» في {mawdi}")
    return jadwal[bila_shakl(k)]


def nass_lean(s):
    if not isinstance(s, str) or '"' in s or "\\" in s or "\n" in s:
        raise SystemExit(f"نصٌّ لا يُنقل حرفيًّا إلى سلسلة Lean: «{s}»")
    return '"' + s + '"'


def marsa(k, mawdi):
    m = re.fullmatch(r"معين:([1-9][0-9]*)", bila_shakl(k)) if isinstance(k, str) else None
    return f"(.muayyan {m.group(1)})" if m else qima(MARSA, k, mawdi)


def natija(h, i):
    j2 = "none" if h["j2"] is None else f"(some {qima(HAL, h['j2'], i)})"
    return f"⟨{qima(HAL, h['j1'], i)}, {j2}, {qima(HAFFA, h['haffa'], i)}, {qima(FAJWA, h['fajwa'], i)}, {marsa(h['marsa'], i)}⟩"


def wallid(bayt):
    halat = json.loads(bayt.decode("utf-8"))
    basma = hashlib.sha256(bayt).hexdigest()
    sutur = []
    for h in halat:
        i = h["id"]
        zawj = "none" if h["zawj"] is None else "some " + nass_lean(h["zawj"])
        b = h["badail"]
        if (b is not None) != (h["fia"] == "غموض") or (b is not None and (not isinstance(b, list) or len(b) != 2)):
            raise SystemExit(f"البديلان حيث لا يجبان، أو غائبان حيث يجبان، في {i}")
        badil = "none" if b is None else f"(some ({natija(b[0], i)}, {natija(b[1], i)}))"
        sutur.append(f"  ⟨{nass_lean(i)}, {qima(FIA, h['fia'], i)}, {nass_lean(h['nass'])},\n   {natija(h, i)}, {badil}, {zawj}⟩")
    ras = (
        "import Nizam.MasaratDabit\n\n"
        "/-!\n"
        "# حالاتُ ضابط «ما تودِعه المساراتُ الثلاثة» المجمَّدة — مولَّد\n\n"
        "مولَّدٌ من `tahaqquq/dawabit/masarat/cases.json` بـ `python3 -I scripts/bina_dawabit_masarat.py`؛ لا يُحرَّر يدويًّا.\n"
        f"بصمةُ الحالات: `{basma}`.\n"
        "كتبها مؤلّفٌ مستقلٌّ إجرائيًّا من المواصفة والمصادر، وفي سياقه ما حُقن آليًّا (`tahaqquq/dawabit/masarat/taalif.md`)؛ وجُمّدت قبل الشفرة.\n"
        "والجملةُ نصُّها كما كُتبت؛ والسندُ في الملفّ المصدر.\n"
        "-/\n\n"
        "namespace Nizam.MasaratNass\nnamespace Dabit\n\n"
    )
    jism = "def halat : List Hala := [\n" + ",\n".join(sutur) + "]\n\n"
    khatm = "end Dabit\nend Nizam.MasaratNass\n"
    return (ras + jism + khatm).encode("utf-8")


def main():
    natija_ = wallid(HALAT.read_bytes())
    if "--check" in sys.argv[1:]:
        if not MAKHRAJ.exists() or MAKHRAJ.read_bytes() != natija_:
            print(f"{MAKHRAJ.relative_to(JADHR)} ليس مخرجَ المولِّد بايتًا")
            return 1
        print("مطابق")
        return 0
    MAKHRAJ.write_bytes(natija_)
    print(f"كُتب {MAKHRAJ.relative_to(JADHR)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
