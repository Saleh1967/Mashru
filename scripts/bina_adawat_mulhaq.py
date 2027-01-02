"""«جدولُ الأدوات والمبنيّات — القطعة الثانية (ملحق الجسر: ياء المتكلم، و«ذلكم»)» (adawat_mulhaq.tsv).

صفّان خُتما في حزمة «بتّ» 0.6.1 (maarifa/jisr/mulhaq_adawat.tsv هناك، وسجلُّ ختمه khatm_1.tsv)، ويُكتبان هنا ببايتاتهما كما خُتما:
البصمةُ `BASMA` ثابتةٌ في هذا السكربت، وما خالفها رُدّ. وعمودُ الخلايا فارغٌ كما خُتم: لم تُحسب فيه خلايا القارئ، فالصفُّ يُسمّى برقمه
(«م1»، «م2») لا بخلاياه. **التشكيلُ والصنفُ والبابُ تعيينُ البنّاء** (في «بتّ»)، والختمُ يثبّت البايتات لا صدقَ التعيين.

python3 -I scripts/bina_adawat_mulhaq.py <MUDAA_DIR>                  يفحص ورودَ العبارتين ثمّ يكتب adawat_mulhaq.tsv فيه
python3 -I scripts/bina_adawat_mulhaq.py --check <MUDAA_DIR>          يفحص ورودَ العبارتين ويقابل بايتاتِ الملفّ
python3 -I scripts/bina_adawat_mulhaq.py --lean [--check]             يولّد Jisr/AdawatMulhaqJadwal.lean من الصفّين (أو يقابله)؛ بلا مودَع
وما ليس من هذين الخيارين ممّا أوّلُه شرطتان يُردّ باسمه (خروج 2) ولا يُكتب شيء.

ما يفحصه `sanad`، وما لا يفحصه:
* مصدرُ كلّ صفٍّ حاضرٌ ببصمته (`MASADIR`: بصمتا الكتاب والألفيّة المختومتان في mudaat/sijill.json، يقابلهما tahaqquq/test_aqd.py ٦)،
  وعبارتُه تقع مرّةً في سطره. **ورقمُ السطر مكتوبٌ باليد هنا**، والقطعةُ الأولى (scripts/bina_adawat.py) تستخرجه من مدى بابه: فرق.
* و`SHAHID` (كلمةٌ من العبارة آخرُها هيكلُ اللفظ) مقابلةُ ثوابت هذا السكربت بعضِها ببعض، لا قراءةٌ للمصدر: لا تفشل إلّا إن غُيّرت
  الثوابت. ومعيارُها أضعفُ من معيار القطعة الأولى (الهيكلُ فيها كلمةٌ تامّةٌ في العبارة بسوابقَ مسمّاة).
* فالمفحوصُ **ورودُ اللفظ في سطره**، لا الصنفُ ولا الباب: س9867 من الكتاب آيةٌ في «هذا باب آخر من أبواب أن» (س9866)، وس107 من الألفيّة مثالٌ لما
  في س105–109 (الضميرُ، واتّصالُه، وبناؤه في س109).
* وصنفُ كلّ صفٍّ من أصناف القطعة الأولى (`ASNAF`، يقابلها الاختبارُ بـ Jisr/AdawatJadwal.lean).

عيوبٌ في الصفّين ضبطها المراجعُ المستقلّ بعد الختم وقبل الدفع (2027-01-02). بقيت البايتاتُ كما خُتمت، وتصحيحُها ختمٌ جديد ببصمةٍ أخرى بقرار المالك:
* بابُ «م2»: «تفريعًا» في القطعة الأولى «صورةٌ لا يذكرها السندُ بلفظها» (رأسُ scripts/bina_adawat.py)، وعبارةُ «م2» تذكر «ذلكم» بلفظها. و«كاف الجمع»
  لفظٌ لا يرد في تسعة نصوصٍ مختومة بُحثت، والكافُ اللاحقةُ لاسم الإشارة حرفُ خطابٍ في ثلاثةٍ منها (الكتاب س18348–18349، المغني
  س4138–4139، الجنى الداني س875–881) وفي الألفيّة «حرفا» بلا ذكر الخطاب (س142)، فالجمعُ للمخاطَبين لا للمشار إليه.
* بابُ «م1»: «ياء الإضافة» مصطلحُ الكتاب (منه س6559) لا الألفيّة التي يُسند إليها، وفيها «ياء المتكلم» (س545، س765)؛ ولفظُه «ي» بلا
  تشكيل، وفي سطره ياءٌ أخرى («سلييه») لا صفَّ لها.
الأعمدة: raqm lafz sinf bab ibara masdar satr haykal khalaya
"""
import hashlib
import pathlib
import re
import sys

JADHR = pathlib.Path(__file__).resolve().parent.parent
ISM = "adawat_mulhaq.tsv"
BASMA = "78aa2e28f33b872e8dc43e59f75e42cea927a876c7dcd11fa5c368c095f8517c"
MASADIR = {"sibawayhi.txt": "a160f940bb194e6fe7e6655d2c7f28e41f1fc648c4c5e340cc4e42306d5cb625",
           "alfiyya.txt": "13b351a0a02d9060fdedbb5db568544718eb4e89bef323f5572b8a26c0921ca0"}
UMUD = ["raqm", "lafz", "sinf", "bab", "ibara", "masdar", "satr", "haykal", "khalaya"]
ASNAF = ["حرف", "اسم مبنيّ", "اسم", "اسم فعل", "اسم صوت", "مصدر", "فعل جامد", "فعل ناقص"]
SUFUF = [
    ["م1", "ي", "اسم مبنيّ", "ضمير متّصل للمتكلّم (ياء الإضافة)", "كالياء والكاف من ابني أكرمك", "alfiyya.txt", "107", "ي", ""],
    ["م2", "ذَلِكُمْ", "اسم مبنيّ", "إشارة للبعد بكاف الجمع تفريعًا", "ذلكم وأن الله موهن", "sibawayhi.txt", "9867", "ذلكم", ""]]
# الكلمةُ الشاهدةُ في عبارة كلّ صفّ: «ابني» آخرُها ياءُ المتكلّم، و«ذلكم» اللفظُ نفسُه.
SHAHID = {"م1": "ابني", "م2": "ذلكم"}


def nass():
    """بايتاتُ الجدول كما خُتم؛ وما خالف البصمةَ رُدّ."""
    t = ("\n".join("\t".join(r) for r in [UMUD] + SUFUF) + "\n").encode("utf-8")
    if hashlib.sha256(t).hexdigest() != BASMA:
        raise SystemExit("FAIL الصفوفُ لا تعيد البصمةَ المختومة " + BASMA)
    return t


def sanad(nusus):
    """أخطاءُ السند بأسمائها. `nusus`: اسمُ المصدر ← أسطرُه (أو None إن غاب أو خالف بصمتَه)."""
    akhta = []
    for raqm, lafz, sinf, bab, ib, f, satr, h, khal in SUFUF:
        if sinf not in ASNAF:
            akhta.append(f"{raqm}: صنفٌ ليس من أصناف القطعة الأولى «{sinf}»")
        if re.sub(r"[\u064b-\u0652\u0670]", "", lafz) != h:
            akhta.append(f"{raqm}: الهيكلُ «{h}» ليس لفظَه بلا حركة")
        s = nusus.get(f)
        if s is None:
            akhta.append(f"{raqm}: المصدرُ غائبٌ أو بغير بصمته المختومة: {f}")
            continue
        n = int(satr)
        if not (1 <= n <= len(s)) or s[n - 1].count(ib) != 1:
            akhta.append(f"{raqm}: «{ib}» لا تقع مرّةً في {f}:{satr}")
            continue
        w = SHAHID.get(raqm, "")
        if not w.endswith(h) or w not in ib.split():
            akhta.append(f"{raqm}: الشاهدُ «{w}» ليس كلمةً في عبارته آخرُها «{h}»")
    return akhta


def masadir(d):
    out = {}
    for f, b in MASADIR.items():
        p = pathlib.Path(d) / f
        raw = p.read_bytes() if p.is_file() else None
        out[f] = raw.decode("utf-8").split("\n") if raw is not None and hashlib.sha256(raw).hexdigest() == b else None
    return out


def lean():
    rows = [dict(zip(UMUD, r)) for r in SUFUF]
    o = ["import Jisr.AdawatJadwal", "", "/-", "  Jisr/AdawatMulhaqJadwal.lean — مولَّدٌ بـ `python3 -I scripts/bina_adawat_mulhaq.py --lean` من صفوف المولِّد (ثوابتُه، بلا مودَع)، وبصمتُها بصمةُ المودَع المختوم",
         f"  «جدول الأدوات والمبنيّات — القطعة الثانية (ملحق الجسر: ياء المتكلم، و«ذلكم»)» ({ISM}، {BASMA}): يردّ المولِّدُ ما خالفها قبل الكتابة. لا يُحرَّر يدويًّا.", "-/", "",
         "namespace Jisr.AdawatMulhaq", "",
         "/-- صفٌّ من الملحق: رقمُه كما خُتم، ولفظُه، ورقمُ صنفه في `Jisr.Adawat.asnaf`، وبابُه، وسندُه. ولا خلايا: عمودُها فارغٌ في المودَع. -/",
         "structure Saff where", "  raqm : String", "  lafz : String", "  sinf : Nat", "  bab : String", "  sanad : String", "deriving DecidableEq, Repr", "",
         f'def basma : String := "{BASMA}"', "", "def jadwal : List Saff := ["]
    o.append(",\n".join(f'  ⟨"{r["raqm"]}", "{r["lafz"]}", {ASNAF.index(r["sinf"])}, "{r["bab"]}", "{r["masdar"]}:{r["satr"]}"⟩' for r in rows) + "]")
    return "\n".join(o) + "\n\nend Jisr.AdawatMulhaq\n"


def main():
    majhul = [x for x in sys.argv[1:] if x.startswith("--") and x not in ("--lean", "--check")]
    if majhul:
        print("FAIL خيارٌ مجهول: " + "، ".join(majhul))
        return 2
    a = [x for x in sys.argv[1:] if not x.startswith("--")]
    if "--lean" in sys.argv:
        nass()
        t, q = lean(), JADHR / "Jisr/AdawatMulhaqJadwal.lean"
        if "--check" in sys.argv:
            ok = q.is_file() and q.read_text(encoding="utf-8") == t
            print("مطابق" if ok else "FAIL Jisr/AdawatMulhaqJadwal.lean")
            return 0 if ok else 1
        q.write_text(t, encoding="utf-8")
        return 0
    if len(a) != 1:
        print(__doc__)
        return 2
    t = nass()
    akhta = sanad(masadir(a[0]))
    if akhta:
        print("\n".join(akhta))
        return 1
    p = pathlib.Path(a[0]) / ISM
    if "--check" in sys.argv:
        ok = p.is_file() and p.read_bytes() == t
        print(("مطابق " if ok else "FAIL ") + BASMA)
        return 0 if ok else 1
    p.write_bytes(t)
    print(BASMA, len(SUFUF))
    return 0


if __name__ == "__main__":
    sys.exit(main())
