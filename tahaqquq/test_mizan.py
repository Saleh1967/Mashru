"""اختبارُ الميزان الصرفيّ: `Madlul/MizanSarfi.lean` والأداة `mizan` (`Qari/Mizan.lean`).

١. دائمًا، بلا مودَع:
   أ. جداولُ Lean الثلاثة (`asanid`، `asanidMilaf`، `lazimKitab`) = جداولُ مكتوبةٌ هنا باليد من أسطر المصادر (الكتاب، اللسان، المرفق)، صفًّا صفًّا
      بالوزن والمعنى والملفّ والسطر واللفظ.
   ب. مخرجُ `.lake/build/bin/mizan` = ما يُحسب في بايثون من الجداول المكتوبة هنا: المعاني بأسطرها، وما في المرفق لا في المصادر، وما في المصادر
      لا في المرفق، والتحويلاتُ من خريطةٍ مكتوبةٍ هنا (حسابٌ مستقلٌّ عن تعريفات Lean، وتوقّعُه من الجداول اليدويّة).
   ج. المرفقُ مختومٌ في `mudaat/sijill.json` ببصمته (4d67e67d…) «معلومات-سابقة»، ومبرهناتُ الملفّ الثماني بأسمائها في Audit.lean.
٢. بالمودَع (إن حضر في MUDAA_DIR أو .mudaa): كلُّ لفظٍ في سطره من `sibawayhi.txt` و`lisan.txt` بعد مطابقة بصمتيهما المختومتين، ومن
   `mizan_anmat18.txt` بعد مطابقة بصمته؛ ولا يجلبه `mudaat/jalb.py`، فيُتخطّى على CI ويُذكر.
الطفرات: P1714–P1720 في tafrat.json. قاتلُها بـ`tahaqquq/tafrat_juz.py` على شجرة الفرع madlul/mizan-sarfi قبل إيداعه الأوّل (2026-12-10، 7 من 7):
   هذا الاختبار لـP1714 (سطرُ أفعَلَ) وP1718 (مقابلةُ الأداة) وP1719 (لفظُ انفعَلَ) وP1720 (سطرُ لزوم انفعَلَ)؛ والبناءُ لـP1715 (`uslubWazn_qiyam`)
   وP1716 (`kitab_azyad`) وP1717 (`milaf_bila_sanad`).
التشغيل: python3 -I tahaqquq/test_mizan.py
"""
import hashlib
import json
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
fails = []


def check(cond, msg):
    if not cond:
        fails.append(msg)


AWZAN = ["mujarrad", "faula", "afala", "faala", "faaala", "infaala", "iftaala", "tafaala", "istafala"]
LAFZ = {"mujarrad": "فَعَلَ / فَعِلَ", "faula": "فَعُلَ", "afala": "أَفْعَلَ", "faala": "فَعَّلَ", "faaala": "فَاعَلَ",
        "infaala": "اِنْفَعَلَ", "iftaala": "اِفْتَعَلَ", "tafaala": "تَفَاعَلَ", "istafala": "اِسْتَفْعَلَ"}
ISM = {"huduth": "الحدث", "thubut": "الغريزة", "tadiya": "التصيير", "takthir": "التكثير", "nisba": "النسبة",
       "musharakaMutaaddiya": "المشاركة المتعدية", "binaa": "بناءٌ بلا مشاركة", "musharakaLazima": "المشاركة اللازمة",
       "mutawaa": "المطاوعة", "ittikhadh": "الاتخاذ", "iktisab": "الاكتساب", "tazahur": "التظاهر", "wijdan": "الوجدان",
       "talab": "الطلب", "sayrura": "الصيرورة", "tadarruj": "التدرج الجماعي", "sayruraItiqadiyya": "الصيرورة الاعتقادية"}
# المعنى الذي له تحويلٌ في Madlul/Shabaka.lean (Uslub): الحدثُ مجرّد، والتصييرُ تعدية، و«فاعلته» مشاركة، والمطاوعةُ، والطلب.
TAHWIL = {"huduth": "المجرد", "tadiya": "التعدية", "musharakaMutaaddiya": "المشاركة", "mutawaa": "المطاوعة", "talab": "الطلب"}

# من أسطر المصادر كما قرأها البنّاء بالأداة (الكتاب س332–340، س16436–16663؛ اللسان س77693).
KITAB = [
    ("mujarrad", "huduth", "sibawayhi.txt", 340, "لأنه إنما يذكر ليدل على الحدث"),
    ("faula", "thubut", "sibawayhi.txt", 16450, "غريزة كقولك خف وثقل ولا تعديهما إلى شيء"),
    ("afala", "tadiya", "sibawayhi.txt", 16437, "فإذا أخبرت أن غيره صيره إلى شيء من هذا قلت أخرجه"),
    ("faala", "tadiya", "sibawayhi.txt", 16441, "فرح وفرحته وإن شئت قلت أفرحته"),
    ("faala", "takthir", "sibawayhi.txt", 16581, "بمنزلة غلقت الأبواب أراد أن يكثر العمل"),
    ("faala", "nisba", "sibawayhi.txt", 16471, "فسقته وزنيته أي سميته بالزنى والفسق"),
    ("faaala", "musharakaMutaaddiya", "sibawayhi.txt", 16569, "إذا قلت فاعلته فقد كان من غيرك إليك مثل ما كان منك إليه"),
    ("faaala", "binaa", "sibawayhi.txt", 16577, "فاعلت لا تريد بها عمل اثنين"),
    ("infaala", "mutawaa", "sibawayhi.txt", 16544, "كسرته فانكسر"),
    ("iftaala", "mutawaa", "sibawayhi.txt", 16545, "وغممته فاغتم"),
    ("iftaala", "ittikhadh", "sibawayhi.txt", 16633, "اشتوى القوم أي اتخذوا شواء"),
    ("iftaala", "iktisab", "sibawayhi.txt", 16638, "وأما اكتسب فهو التصرف والطلب والاجتهاد"),
    ("tafaala", "musharakaLazima", "sibawayhi.txt", 16582, "يكون إلا وأنت تريد فعل اثنين فصاعدا ولا يجوز أن يكون معملا في مفعول"),
    ("tafaala", "tazahur", "sibawayhi.txt", 16588, "وقد يجيء تفاعلت ليريك أنه في حال ليس فيها"),
    ("tafaala", "mutawaa", "sibawayhi.txt", 16550, "وفي فاعلته فتفاعل وذلك نحو ناولته فتناول"),
    ("istafala", "wijdan", "sibawayhi.txt", 16594, "تقول استجدته أي أصبته جيدا"),
    ("istafala", "talab", "sibawayhi.txt", 16597, "وتقول استعطيت أي طلبت العطية"),
    ("istafala", "sayrura", "lisan.txt", 77693, "واستحجر الطين: صار"),
]
# العمودُ الثاني من جدول المرفق (أسطرُه 8–16).
MILAF = [
    ("mujarrad", "huduth", "mizan_anmat18.txt", 8, "قابلية الحدوث الأصلي"),
    ("faula", "thubut", "mizan_anmat18.txt", 9, "قابلية الثبوت والغريزة"),
    ("afala", "tadiya", "mizan_anmat18.txt", 10, "قابلية التعدية والتصيير السببي"),
    ("faala", "takthir", "mizan_anmat18.txt", 11, "قابلية التكثير والمبالغة"),
    ("faala", "nisba", "mizan_anmat18.txt", 11, "أو النسبة"),
    ("faaala", "musharakaMutaaddiya", "mizan_anmat18.txt", 12, "قابلية التبادل والتفاعل الثنائي"),
    ("infaala", "mutawaa", "mizan_anmat18.txt", 13, "قابلية الانفعال والمطاوعة المحضة"),
    ("iftaala", "iktisab", "mizan_anmat18.txt", 14, "قابلية الاكتساب والمعالجة الذاتية"),
    ("tafaala", "tadarruj", "mizan_anmat18.txt", 15, "قابلية التدرج الجماعي"),
    ("tafaala", "tazahur", "mizan_anmat18.txt", 15, "أو التظاهر"),
    ("istafala", "talab", "mizan_anmat18.txt", 16, "قابلية الطلب"),
    ("istafala", "sayruraItiqadiyya", "mizan_anmat18.txt", 16, "أو الصيرورة الاعتقادية"),
]
LAZIM = [("faula", 16450, "ولا تعديهما إلى شيء"), ("infaala", 16662, "ليس في الكلام انفعلته"),
         ("tafaala", 16582, "ولا يجوز أن يكون معملا في مفعول")]
BASMA_MILAF = "4d67e67d62abef968e45214c818b884bd1f0d037dca06b5e257e9ca50b059cdc"
MUBARHANAT = ["afala_naql", "infaala_naql", "sharik_mafool", "uslubWazn_qiyam", "milaf_bila_sanad", "kitab_azyad",
              "lazim_kitab", "asanid_mutamayyiza"]

# ١أ. جداولُ Lean = الجداولُ المكتوبة هنا.
lean = open(os.path.join(ROOT, "Madlul", "MizanSarfi.lean"), encoding="utf-8").read()


def jadwal(ism):
    m = re.search(r"^def " + ism + r" : List Sanad := \[\n(.*?)\]\n", lean, re.S | re.M)
    if not m:
        fails.append(f"لا جدولَ {ism} في Lean")
        return []
    return [(a, b, c, int(d), e) for a, b, c, d, e in
            re.findall(r'⟨\.(\w+), \.(\w+), "([^"]+)", (\d+), "([^"]+)"⟩', m.group(1))]


check(jadwal("asanid") == KITAB, "asanid في Lean لا يطابق جدولَ المصادر المكتوب هنا")
check(jadwal("asanidMilaf") == MILAF, "asanidMilaf في Lean لا يطابق جدولَ المرفق المكتوب هنا")
m = re.search(r"^def lazimKitab : .*?:= \[\n(.*?)\]\n", lean, re.S | re.M)
lz = [(a, int(b), c) for a, b, c in re.findall(r'\(\.(\w+), (\d+), "([^"]+)"\)', m.group(1))] if m else []
check(lz == LAZIM, "lazimKitab في Lean لا يطابق جدولَ اللزوم المكتوب هنا")

# ١ب. مخرجُ mizan = الحسابُ هنا من الجداول اليدويّة.


def wasl(xs):
    return "|".join(xs) if xs else "-"


tawaqqu = []
for w in AWZAN:
    k = [r for r in KITAB if r[0] == w]
    f = [r for r in MILAF if r[0] == w]
    km = [r[1] for r in k]
    fm = [r[1] for r in f]
    tawaqqu.append("\t".join([
        LAFZ[w],
        "كتاب: " + wasl([f"{ISM[r[1]]}@{r[2]}:{r[3]}" for r in k]),
        "مرفق: " + wasl([f"{ISM[r[1]]}@{r[3]}" for r in f]),
        "في المرفق لا في المصادر: " + wasl([ISM[x] for x in fm if x not in km]),
        "في المصادر لا في المرفق: " + wasl([ISM[x] for x in km if x not in fm]),
        "تحويلات: " + wasl([TAHWIL[x] for x in km if x in TAHWIL]),
    ]))
for w, n, _ in LAZIM:
    tawaqqu.append(f"لازم\t{LAFZ[w]}\tsibawayhi.txt:{n}")
exe = os.path.join(ROOT, ".lake", "build", "bin", "mizan")
if not os.path.exists(exe):
    fails.append("لا ثنائيَّ mizan: شغّل lake build mizan")
else:
    r = subprocess.run([exe], capture_output=True, text=True)
    out = r.stdout.rstrip("\n").split("\n")
    check(r.returncode == 0 and out == tawaqqu,
          "مخرجُ mizan لا يطابق الحسابَ هنا:\n" + "\n".join(f"  - {a}\n  + {b}" for a, b in zip(tawaqqu, out) if a != b))
    # ما يشهد به الحسابُ هنا (لا يُقرأ من Lean): ما في المرفق ولا سطرَ له، وما زاد في المصادر.
    check([w for w in AWZAN if [r[1] for r in MILAF if r[0] == w and r[1] not in [x[1] for x in KITAB if x[0] == w]]]
          == ["tafaala", "istafala"], "ما في المرفق بلا سند")

# ١ج. الختمُ والتدقيق.
sijill = json.load(open(os.path.join(ROOT, "mudaat", "sijill.json"), encoding="utf-8"))["sijill"]
mk = {x["milaf"]: x for x in sijill}
q = mk.get("mizan_anmat18.txt", {})
check(q.get("sha256") == BASMA_MILAF and q.get("naw") == "معلومات-سابقة" and q.get("hala") == "مختوم", "قيدُ المرفق في السجلّ")
check(BASMA_MILAF[:8] in lean, "رأسُ Lean لا يذكر بصمةَ المرفق")
audit = open(os.path.join(ROOT, "Audit.lean"), encoding="utf-8").read()
for n in MUBARHANAT:
    check(f"#print axioms Madlul.MizanSarfi.{n}\n" in audit, f"{n} ليست في Audit.lean")
    check(re.search(r"^theorem " + n + r"\b", lean, re.M) is not None, f"{n} ليست مبرهنةً في الملفّ")

# ٢. بالمودَع.
d = os.environ.get("MUDAA_DIR") or os.path.join(ROOT, ".mudaa")
tukhatta = []
for milaf, rows in [("sibawayhi.txt", [r for r in KITAB if r[2] == "sibawayhi.txt"] +
                     [(w, None, "sibawayhi.txt", n, t) for w, n, t in LAZIM]),
                    ("lisan.txt", [r for r in KITAB if r[2] == "lisan.txt"]),
                    ("mizan_anmat18.txt", MILAF)]:
    p = os.path.join(d, milaf)
    if not os.path.exists(p):
        tukhatta.append(milaf)
        continue
    b = open(p, "rb").read()
    if hashlib.sha256(b).hexdigest() != mk[milaf]["sha256"]:
        fails.append(f"{milaf}: البصمةُ غيرُ المختومة")
        continue
    asatir = b.decode("utf-8").split("\n")
    for r in rows:
        check(r[4] in asatir[r[3] - 1], f"{milaf} س{r[3]}: «{r[4]}» ليس في السطر")

if fails:
    print("فشل:")
    for x in fails:
        print(" ", x)
    sys.exit(1)
print("الميزان الصرفي: الجداولُ والمخرجُ والختمُ مطابقة" +
      (f"؛ وتُخطّي ما غاب: {'، '.join(tukhatta)}" if tukhatta else "؛ والأسطرُ على المودَعات"))
