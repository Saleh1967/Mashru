"""يولّد Nizam/IdaaDawabit.lean من حالات ضابط «ما تودِعه الجملةُ في المعرفة» المجمَّدة (tahaqquq/dawabit/wadaa/cases.json).

لا حكمَ هنا ولا تصحيح: كلُّ قيمةٍ تُنقل إلى منشئها في Lean بجدولٍ ثابت، وما لا منشئَ له يُرفض باسمه. والجملةُ تُنقل نصًّا كما كُتبت، والمحرّكُ يقرؤها في Lean
(`Nizam.IdaaNass.idaa`)، فلا قراءةَ هنا. والمخرجُ يطابقه tahaqquq/test_wadaa_dabit.py بايتًا.

التشغيل: python3 -I scripts/bina_dawabit_wadaa.py [--check]
"""
import hashlib
import json
import pathlib
import re
import sys

JADHR = pathlib.Path(__file__).resolve().parent.parent
HALAT = JADHR / "tahaqquq" / "dawabit" / "wadaa" / "cases.json"
MAKHRAJ = JADHR / "Nizam" / "IdaaDawabit.lean"

FIA = {"موجب": ".mujib", "حد": ".hadd", "خارج": ".kharij", "عموم": ".umum", "غموض": ".ghumud"}
QUWWA = {"مثبت": ".muthbat", "منفي": ".manfi"}
ZAMAN = {"مضى": ".mada", "حال_أو_مستقبل": ".halAwMustaqbal", "مستقبل": ".mustaqbal", "لا_ذكر": ".laDhikr"}
SABAB = {"أمر": ".amr", "نهي": ".nahy", "استفهام": ".istifham", "تنبيه": ".tanbih", "تعليق": ".taliq", "مردود": ".mardud"}
SHAKHS = {"متكلم": ".mutakallim", "مخاطب": ".mukhatab", "غائب": ".ghaib"}
HARF = {"من": 35, "إلى": 36, "عن": 37, "على": 38, "في": 39, "ب": 40, "ل": 41, "ك": 42}


def qima(jadwal, k, mawdi):
    if not isinstance(k, str) or k not in jadwal:
        raise SystemExit(f"قيمةٌ لا منشئَ لها: «{k}» في {mawdi}")
    return str(jadwal[k])


def nass_lean(s):
    if not isinstance(s, str) or '"' in s or "\\" in s or "\n" in s:
        raise SystemExit(f"نصٌّ لا يُنقل حرفيًّا إلى سلسلة Lean: «{s}»")
    return '"' + s + '"'


def kalima(k, mawdi):
    m = re.fullmatch(r"k([1-9][0-9]*)", k)
    if not m:
        raise SystemExit(f"كلمةٌ لا رقمَ لها: «{k}» في {mawdi}")
    return m.group(1)


def dhikr(d, mawdi):
    if d in SHAKHS:
        return f"(.damir {SHAKHS[d]})"
    k, f, x = d.partition("+") if isinstance(d, str) else (str(d), "", "")
    if not f:
        return f"(.kalima {kalima(k, mawdi)})"
    if x in SHAKHS:
        return f"(.mudafDamir {kalima(k, mawdi)} {SHAKHS[x]})"
    return f"(.mudaf {kalima(k, mawdi)} {kalima(x, mawdi)})"


def alaqa(a, mawdi):
    match a:
        case ["حدث", k]:
            return f".hadath {kalima(k, mawdi)}"
        case ["منه", d]:
            return f".minhu {dhikr(d, mawdi)}"
        case ["نائبه", d]:
            return f".naibuhu {dhikr(d, mawdi)}"
        case ["منصوبه", d]:
            return f".mansubuhu {dhikr(d, mawdi)}"
        case ["عليه", s]:
            return f".alayhi {qima(SHAKHS, s, mawdi)}"
        case ["بحرف", h, d]:
            return f".biharf {qima(HARF, h, mawdi)} {dhikr(d, mawdi)}"
        case ["هو_هو", m, k]:
            return f".huwaHuwa {dhikr(m, mawdi)} {dhikr(k, mawdi)}"
        case ["كائن", h, m, j]:
            return f".kain {qima(HARF, h, mawdi)} {dhikr(m, mawdi)} {dhikr(j, mawdi)}"
    raise SystemExit(f"علاقةٌ لا منشئَ لها: {a} في {mawdi}")


def hukm(h, i):
    """المتوقَّعُ من نوع مخرج المحرّك؛ والحقولُ التي لا تجب خاليةٌ (null) وإلّا رُفضت."""
    wajib = {"يودِع": ("quwwa", "zaman", "wadia"), "لا_يودِع": ("sabab",), "لا_حكم": ()}
    if h["hukm"] not in wajib:
        raise SystemExit(f"حكمٌ لا منشئَ له: «{h['hukm']}» في {i}")
    for haql in ("quwwa", "zaman", "wadia", "sabab"):
        if (h[haql] is not None) != (haql in wajib[h["hukm"]]):
            raise SystemExit(f"الحقلُ «{haql}» حيث لا يجب، أو غائبٌ حيث يجب، في {i}")
    if h["hukm"] == "لا_حكم":
        return ".laHukm"
    if h["hukm"] == "لا_يودِع":
        return f".laYudi {qima(SABAB, h['sabab'], i)}"
    if not isinstance(h["wadia"], list) or not h["wadia"]:
        raise SystemExit(f"قائمةٌ خاليةٌ في {i}")
    return f".yudi {qima(QUWWA, h['quwwa'], i)} {qima(ZAMAN, h['zaman'], i)} [" + ", ".join(alaqa(a, i) for a in h["wadia"]) + "]"


def wallid(bayt):
    halat = json.loads(bayt.decode("utf-8"))
    basma = hashlib.sha256(bayt).hexdigest()
    sutur = []
    for h in halat:
        i = h["id"]
        zawj = "none" if h["zawj"] is None else "some " + nass_lean(h["zawj"])
        sutur.append(f"  ⟨{nass_lean(i)}, {qima(FIA, h['fia'], i)}, {nass_lean(h['nass'])},\n   {hukm(h, i)}, {zawj}⟩")
    ras = (
        "import Nizam.IdaaDabit\n\n"
        "/-!\n"
        "# حالاتُ ضابط «ما تودِعه الجملةُ في المعرفة» المجمَّدة — مولَّد\n\n"
        "مولَّدٌ من `tahaqquq/dawabit/wadaa/cases.json` بـ `python3 -I scripts/bina_dawabit_wadaa.py`؛ لا يُحرَّر يدويًّا.\n"
        f"بصمةُ الحالات: `{basma}`.\n"
        "كتبها مؤلّفٌ مستقلٌّ إجرائيًّا من المواصفة والمصادر، وفي سياقه ما حُقن آليًّا (`tahaqquq/dawabit/wadaa/taalif.md`)؛ وجُمّدت ببصمتها في `tahaqquq/dawabit/wadaa/tajmid.json` قبل الشفرة.\n"
        "والجملةُ نصُّها كما كُتبت؛ والسندُ والبديلان في الملفّ المصدر.\n"
        "-/\n\n"
        "namespace Nizam.IdaaNass\nnamespace Dabit\n\n"
    )
    jism = "def halat : List Hala := [\n" + ",\n".join(sutur) + "]\n\n"
    khatm = "end Dabit\nend Nizam.IdaaNass\n"
    return (ras + jism + khatm).encode("utf-8")


def main():
    natija = wallid(HALAT.read_bytes())
    if "--check" in sys.argv[1:]:
        if not MAKHRAJ.exists() or MAKHRAJ.read_bytes() != natija:
            print(f"{MAKHRAJ.relative_to(JADHR)} ليس مخرجَ المولِّد بايتًا")
            return 1
        print("مطابق")
        return 0
    MAKHRAJ.write_bytes(natija)
    print(f"كُتب {MAKHRAJ.relative_to(JADHR)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
