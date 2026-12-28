"""النقصُ Δ على سلسلة الوراثة (Madlul/NaqsWiratha.lean والأداة `jabr --naqs`، Qari/Jabr.lean).

**وسمُ التوقّعات.** كتبها البنّاءُ باليد من شجرة القطعتين `Madlul.Wiratha.shajara` (فصولُها في Madlul/Wiratha.lean) وشروطِ الأقسام
`Tayin.shurut`، وهي أعدادُ مبرهنات الشاهد في Lean نفسِها (`malik_shahid`، `hukm_shahid`، `naqs_shahid`، `qat_shahid`، `nafidha_shahid`،
`sahb_shahid`) — كُتبت المبرهناتُ قبل تشغيل الأداة؛ **وأسطرُ المخرج بنصّها (الفواصلُ والأعمدةُ وصيغةُ JSON) كُتبت بعد أن رأى البنّاءُ
مخرجَ الأداة في الجلسة**، فهي حارسُ تراجعٍ على مخرجٍ رآه؛ واستقلالُها أنّها لا تُحسب بالشيفرة المفحوصة. والقطعةُ بنيةٌ على أحكامٍ قائمة
لا ضابطَ مجمَّدَ لها (عدُّها خارج البند 2أ قراءةُ البنّاء تنتظر إمضاءَ المالك).

المعاني (من رأس Madlul/NaqsWiratha.lean):
- صاحبُ المقدّمة (BindOwner) = `malik`: أعلى عقدةٍ على المسار بتّت الخاصّة؛ للإنسان: الحياةُ الثلاثيّة «الحيّ»، والانتقالُ «الحيوان-الجنس»،
  والعقلُ الإنسانُ نفسُه.
- مسارُ التعلّق الكامل = `masar` بوقودٍ يبلغ الجذر (3)؛ والنافذةُ المحلّيّة وقودٌ أقلّ.
- Δ = `naqs`: المطلوبُ الذي بقي «لا حكم»؛ وحكمُ دفتر nabt: licensed ⟺ `sannif`، rejected ⟺ شاهدٌ سالب، pending ⟺ Δ غيرُ خالٍ بلا سالب،
  ولا conflict أبدًا.
- القطعُ `--qat c` يُسقط أبا c؛ والسحبُ `--sahb o x` يجعل x في فصل o «لا حكم»؛ والتغييرُ `--taghyir o x v` يبتّها v.
- `malik_fi_asl` في JSON: صاحبُ الخاصّة في الشجرة الأصل بمسارها الكامل — به يُسمّى المفهومُ الناقص بعد القطع أو وراء النافذة.

١. المسارُ الكامل للإنسان وأصحابُ مقدّماته، والحكمُ «مرخَّص» بلا Δ (`malik_shahid`، `hukm_shahid`): الأسطرُ كلُّها بنصّها.
٢. القطعُ عند «الحيوان-الجنس»: المسارُ [insan, hayawanJins]، وΔ الإنسان [taghadhdhi, numuw, mawt] وصاحبُها في الأصل «الحيّ»، والحكمُ
   معلَّقٌ لا مردود، وفي JSON البوّابةُ «Verified(K)» والتدخّلُ «withdraw:qat:hayawanJins» (`qat_shahid`).
٣. النافذةُ المحلّيّة: وقودُ 0 يترك أربعًا، و1 ثلاثًا (وصاحبُها في الأصل «الحيّ»)، و2 لا شيء (`nafidha_shahid`).
٤. أصحابُ المقدّمات في عُقَدٍ أخرى: النباتُ الانتقالُ له؛ والجمادُ الموتُ غيرُ مطلوبٍ بلا صاحب (`malik_shahid`).
٥. أحكامُ nabt على عُقَد الشجرة للأقسام الأربعة (`hukm_shahid`، `naqs_shahid`): الأوراقُ مرخَّصةٌ لقسمها ومردودةٌ لغيره (الإنسانُ للحيوان
   بـaql)، و«الحيوان-الجنس» معلَّقٌ [aql] للحيوان والإنسان ومردودٌ للنبات، و«الحيّ» معلَّقٌ [intiqal] للنبات ومردودٌ للجماد (t، n) مع
   Δ [intiqal]، والجذرُ معلَّقٌ بالمطلوب كلِّه.
٦. الأفعالُ الأربعة: السحبُ (`--sahb hayy mawt`) Δ [mawt] معلَّق؛ والتغييرُ إلى القطب المخالف (`--taghyir hayy mawt la`) مردودٌ بصاحبه؛
   والردُّ (`--taghyir hayy mawt naam`) يعيد الترخيص؛ والحفظُ: تغييرُ عقدةٍ خارج المسار (`--taghyir jamad aql la`) أو دون الصاحب
   (`--taghyir insan mawt la`: الموتُ صاحبُه الحيّ فوقه) لا يغيّر الحكم (`hifz_kharij`، `hifz_duna_malik`، `sahb_shahid`).
٧. JSON: يُقرأ بـ`json.loads`، وحقولُه `delta_type`/`failed_rule`/`failed_intervention`/`failed_gate`/`required_evidence`، ومسارُه
   ونقصُه يطابقان أسطرَ المخرج (اتّساقٌ بين سطرين للبرنامج).
٨. الاستعمالُ الخاطئ يخرج 2 بلا مخرج: قسمٌ أو عقدةٌ مجهولة، وقودٌ ليس عددًا، خيارٌ مجهول، سحبٌ بخاصّةٍ مجهولة، تغييرٌ بقطبٍ مجهول، قطعٌ بلا عقدة.
٩. الأداةُ في lakefile.toml وفي `defaultTargets` (بلا طفرة: lakefile.toml خارج امتدادات الطفرات).

الطفرات (`tahaqquq/tafrat.json`) P1904–P1925، وقاتلُها من سجلّ `python3 -I tahaqquq/tafrat_juz.py . P1904… P1925` على شجرة العمل
فوق `f3c8bea` قبل الإيداع (الاختباراتُ فيه 75؛ قُتلت 22 من 22): P1904–P1916 (ثلاثَ عشرةَ على `Madlul/NaqsWiratha.lean`: المطلوبُ، ومرشّحُ
Δ، والمردودُ، والمسارُ، والوراثةُ، وقيمةُ المسار، وصاحبُ المقدّمة، و`naqsMasar`، والقطعُ، والبدلُ، والدفترُ السالب، و`reqQ`) قتلها
`lake build (Madlul/NaqsWiratha.lean)`؛ وP1917–P1925 (تسعٌ على `Qari/Jabr.lean`: صاحبُ الأصل من الشجرة المبدَّلة، ووقودُ الأصل، وبوّابةُ
المعلَّق، وإهمالُ `--qat`، والسحبُ بـ«لا»، ومردودُ الأداة بلا «لا حكم»، ومرورُ الوسيط المجهول، والوقودُ الافتراضيّ، وخروجُ القسم المجهول بصفر)
قتلها هذا الاختبار. ولا يُعزل فحصُ كلٍّ من التسع وحده (سجلُّ `tafrat_juz.py` يسمّي الاختبارَ لا القسم)، معلَن.
التشغيل: python3 -I tahaqquq/test_naqs.py
"""
import json
import pathlib
import subprocess
import sys

JADHR = pathlib.Path(__file__).resolve().parent.parent
BIN = JADHR / ".lake" / "build" / "bin" / "jabr"
najah, fashal = 0, []

KH = ["taghadhdhi", "numuw", "mawt", "intiqal", "aql"]


def tahaqqaq(shart, wasf):
    global najah
    if shart:
        najah += 1
    else:
        fashal.append(wasf)


def shaghghil(*args):
    r = subprocess.run([str(BIN), *args], capture_output=True, text=True, timeout=600)
    return r.returncode, r.stdout


def naqs(*args):
    """يشغّل `jabr --naqs` ويعيد (الرمز، الأسطر، قاموسُ الأسطر الموسومة، JSON أو None)."""
    code, out = shaghghil("--naqs", *args)
    lines = out.splitlines()
    rows = {}
    khassa = {}
    js = None
    for l in lines:
        f = l.split("\t")
        if f[0] == "khassa":
            khassa[f[1]] = f[2:]
        elif f[0] == "json":
            try:
                js = json.loads(f[1])
            except json.JSONDecodeError:
                js = None
        else:
            rows[f[0]] = f[1:]
    rows["khassa"] = khassa
    return code, lines, rows, js


def main():
    if not BIN.exists():
        print(f"FAIL الأداة غير مبنيّة: {BIN} (lake build jabr)")
        sys.exit(1)

    # ١ — المسارُ الكامل للإنسان: الأسطرُ بنصّها (كُتبت بعد رؤية المخرج؛ ومحتواها من malik_shahid وhukm_shahid).
    code, lines, rows, js = naqs("insan", "insan")
    tahaqqaq(code == 0, f"١ jabr --naqs insan insan خرج {code}")
    tahaqqaq(lines[:9] == [
        "masar\tinsan\tinsan hayawanJins hayy mawjud",
        "khassa\ttaghadhdhi\tnaam\thayy\tnaam\thayy",
        "khassa\tnumuw\tnaam\thayy\tnaam\thayy",
        "khassa\tmawt\tnaam\thayy\tnaam\thayy",
        "khassa\tintiqal\tnaam\thayawanJins\tnaam\thayawanJins",
        "khassa\taql\tnaam\tinsan\tnaam\tinsan",
        "hukm\tlicensed",
        "naqs\t",
        "mardud\t",
    ], f"١ أسطرُ insan/insan: {lines[:9]}")
    tahaqqaq(len(lines) == 10 and lines[9].startswith("json\t"), f"١ السطرُ العاشر json: {lines[9:]}")
    tahaqqaq(js is not None and js["delta_type"] == "licensed" and js["naqs"] == [] and js["mardud"] == []
             and js["failed_gate"] == "none" and js["failed_intervention"] == "none" and js["required_evidence"] == []
             and js["failed_rule"] == "shurut:insan" and js["waqud"] == 3, f"١ JSON insan/insan: {js}")

    # ٢ — القطعُ في منتصف السلسلة (qat_shahid).
    code, lines, rows, js = naqs("insan", "insan", "--qat", "hayawanJins")
    tahaqqaq(code == 0 and rows["masar"] == ["insan", "insan hayawanJins"], f"٢ مسارُ القطع: {rows.get('masar')}")
    tahaqqaq(rows["naqs"] == ["taghadhdhi numuw mawt"] and rows["hukm"] == ["pending"] and rows["mardud"] == [""],
             f"٢ Δ بعد القطع: {rows.get('naqs')} {rows.get('hukm')} {rows.get('mardud')}")
    for x in ("taghadhdhi", "numuw", "mawt"):
        tahaqqaq(rows["khassa"][x] == ["naam", "-", "laHukm", "hayy"], f"٢ {x} بعد القطع: {rows['khassa'].get(x)}")
    tahaqqaq(rows["khassa"]["intiqal"] == ["naam", "hayawanJins", "naam", "hayawanJins"]
             and rows["khassa"]["aql"] == ["naam", "insan", "naam", "insan"], f"٢ ما دون القطع باقٍ: {rows['khassa']}")
    tahaqqaq(js is not None and js["delta_type"] == "pending" and js["failed_gate"] == "Verified(K)"
             and js["failed_intervention"] == "withdraw:qat:hayawanJins"
             and js["naqs"] == [{"khassa": x, "matlub": "naam", "malik_fi_asl": "hayy"} for x in ("taghadhdhi", "numuw", "mawt")]
             and js["required_evidence"] == [f"{x}=naam@hayy" for x in ("taghadhdhi", "numuw", "mawt")]
             and js["mardud"] == [] and js["masar"] == ["insan", "hayawanJins"], f"٢ JSON القطع: {js}")

    # ٣ — النافذةُ المحلّيّة (nafidha_shahid).
    for w, dq, hukm in ((0, "taghadhdhi numuw mawt intiqal", "pending"), (1, "taghadhdhi numuw mawt", "pending"),
                        (2, "", "licensed")):
        code, lines, rows, js = naqs("insan", "insan", "--waqud", str(w))
        tahaqqaq(code == 0 and rows["naqs"] == [dq] and rows["hukm"] == [hukm] and js is not None and js["waqud"] == w,
                 f"٣ وقود {w}: {rows.get('naqs')} {rows.get('hukm')}")
        if w == 1:
            tahaqqaq(rows["masar"] == ["insan", "insan hayawanJins"]
                     and all(js["naqs"][i]["malik_fi_asl"] == "hayy" for i in range(3))
                     and js["failed_intervention"] == "none", f"٣ النافذة 1: صاحبُ الناقص وراءها الحيّ: {js}")

    # ٤ — أصحابُ المقدّمات في النبات والجماد (malik_shahid).
    code, lines, rows, js = naqs("nabat", "nabat")
    tahaqqaq(code == 0 and rows["khassa"]["intiqal"] == ["la", "nabat", "la", "nabat"] and rows["hukm"] == ["licensed"],
             f"٤ النبات: {rows.get('khassa')} {rows.get('hukm')}")
    code, lines, rows, js = naqs("jamad", "jamad")
    tahaqqaq(code == 0 and rows["khassa"]["mawt"] == ["-", "-", "laHukm", "-"] and rows["khassa"]["aql"] == ["-", "-", "laHukm", "-"]
             and rows["hukm"] == ["licensed"] and rows["naqs"] == [""], f"٤ الجماد: {rows.get('khassa')} {rows.get('hukm')}")

    # ٥ — أحكامُ nabt على عُقَد الشجرة (hukm_shahid، naqs_shahid).
    AHKAM = [
        ("insan", "insan", "licensed", "", ""),
        ("hayawan", "insan", "rejected", "", "aql"),
        ("hayawan", "hayawan", "licensed", "", ""),
        ("nabat", "nabat", "licensed", "", ""),
        ("jamad", "jamad", "licensed", "", ""),
        ("hayawan", "hayawanJins", "pending", "aql", ""),
        ("insan", "hayawanJins", "pending", "aql", ""),
        ("nabat", "hayawanJins", "rejected", "", "intiqal"),
        ("nabat", "hayy", "pending", "intiqal", ""),
        ("jamad", "hayy", "rejected", "intiqal", "taghadhdhi numuw"),
        ("insan", "hayy", "pending", "intiqal aql", ""),
        ("insan", "mawjud", "pending", "taghadhdhi numuw mawt intiqal aql", ""),
        ("jamad", "mawjud", "pending", "taghadhdhi numuw intiqal", ""),
    ]
    for q, n, hukm, dq, mr in AHKAM:
        code, lines, rows, js = naqs(q, n)
        tahaqqaq(code == 0 and rows["hukm"] == [hukm] and rows["naqs"] == [dq] and rows["mardud"] == [mr]
                 and js is not None and js["delta_type"] == hukm,
                 f"٥ {q}/{n}: {rows.get('hukm')} {rows.get('naqs')} {rows.get('mardud')} لا {hukm} [{dq}] [{mr}]")
        tahaqqaq(js is not None and js["failed_gate"] == {"licensed": "none", "pending": "Verified(K)", "rejected": "HardVerify"}[hukm],
                 f"٥ بوّابةُ {q}/{n}: {js and js['failed_gate']}")
    code, lines, rows, js = naqs("hayawan", "insan")
    tahaqqaq(js is not None and js["mardud"] == [{"khassa": "aql", "matlub": "la", "qima": "naam", "malik": "insan"}]
             and rows["khassa"]["aql"] == ["la", "insan", "naam", "insan"], f"٥ المردودُ بصاحبه: {js}")

    # ٦ — الأفعالُ الأربعة.
    code, lines, rows, js = naqs("insan", "insan", "--sahb", "hayy", "mawt")
    tahaqqaq(code == 0 and rows["naqs"] == ["mawt"] and rows["hukm"] == ["pending"] and rows["khassa"]["mawt"] == ["naam", "-", "laHukm", "hayy"]
             and js is not None and js["failed_intervention"] == "withdraw:sahb:hayy:mawt"
             and js["naqs"] == [{"khassa": "mawt", "matlub": "naam", "malik_fi_asl": "hayy"}], f"٦ السحب: {rows} {js}")
    code, lines, rows, js = naqs("insan", "insan", "--taghyir", "hayy", "mawt", "la")
    tahaqqaq(code == 0 and rows["hukm"] == ["rejected"] and rows["mardud"] == ["mawt"] and rows["naqs"] == [""]
             and rows["khassa"]["mawt"] == ["naam", "hayy", "la", "hayy"]
             and js is not None and js["failed_intervention"] == "change:taghyir:hayy:mawt:la" and js["failed_gate"] == "HardVerify"
             and js["mardud"] == [{"khassa": "mawt", "matlub": "naam", "qima": "la", "malik": "hayy"}], f"٦ التغييرُ المخالف: {rows} {js}")
    code, lines, rows, js = naqs("insan", "insan", "--taghyir", "hayy", "mawt", "naam")
    tahaqqaq(code == 0 and rows["hukm"] == ["licensed"] and rows["naqs"] == [""] and rows["mardud"] == [""]
             and js is not None and js["delta_type"] == "licensed", f"٦ الردّ: {rows}")
    code, lines, rows, js = naqs("insan", "insan", "--taghyir", "jamad", "aql", "la")
    tahaqqaq(code == 0 and rows["hukm"] == ["licensed"] and rows["khassa"]["aql"] == ["naam", "insan", "naam", "insan"],
             f"٦ الحفظُ خارج المسار: {rows}")
    code, lines, rows, js = naqs("insan", "insan", "--taghyir", "insan", "mawt", "la")
    tahaqqaq(code == 0 and rows["hukm"] == ["licensed"] and rows["khassa"]["mawt"] == ["naam", "hayy", "naam", "hayy"],
             f"٦ الحفظُ دون الصاحب: {rows}")

    # ٧ — اتّساقُ JSON مع الأسطر (بين سطرين للبرنامج).
    for args in (("insan", "insan"), ("insan", "insan", "--qat", "hayawanJins"), ("jamad", "hayy"), ("insan", "mawjud")):
        code, lines, rows, js = naqs(*args)
        tahaqqaq(js is not None and js["masar"] == rows["masar"][1].split() and [d["khassa"] for d in js["naqs"]] == rows["naqs"][0].split()
                 and [d["khassa"] for d in js["mardud"]] == rows["mardud"][0].split() and js["delta_type"] == rows["hukm"][0]
                 and set(js) == {"delta_type", "qism", "uqda", "waqud", "masar", "naqs", "mardud", "failed_rule", "failed_intervention",
                                 "failed_gate", "required_evidence"}, f"٧ JSON {' '.join(args)}: {js}")

    # ٨ — الاستعمالُ الخاطئ.
    for args in (["--naqs", "zayd", "insan"], ["--naqs", "insan", "zayd"], ["--naqs", "insan", "insan", "--waqud", "x"],
                 ["--naqs", "insan", "insan", "--foo"], ["--naqs", "insan", "insan", "--sahb", "hayy", "foo"],
                 ["--naqs", "insan", "insan", "--taghyir", "hayy", "mawt", "maybe"], ["--naqs", "insan", "insan", "--qat"],
                 ["--naqs", "insan"]):
        code, out = shaghghil(*args)
        tahaqqaq(code == 2 and out == "", f"٨ jabr {' '.join(args)}: خرج {code} ومخرجُه {out!r}")

    # ٩ — الأداةُ في lakefile.toml وdefaultTargets.
    lake = (JADHR / "lakefile.toml").read_text(encoding="utf-8")
    hadaf = [l for l in lake.splitlines() if l.startswith("defaultTargets")]
    tahaqqaq('name = "jabr"' in lake and len(hadaf) == 1 and '"jabr"' in hadaf[0], "٩ الأداةُ jabr ليست في lakefile.toml أو defaultTargets")

    if fashal:
        print("\n".join("FAIL " + x for x in fashal))
        sys.exit(1)
    print(f"test_naqs: {najah} فحصًا نجح (المسارُ الكامل، والقطعُ، والنافذةُ، وثلاثةَ عشرَ حكمًا، والأفعالُ الأربعة، وثمانيةُ استعمالٍ خاطئ؛ "
          "توقّعاتٌ من مبرهنات الشاهد، وأسطرٌ كُتبت بعد رؤية المخرج)")


if __name__ == "__main__":
    main()
