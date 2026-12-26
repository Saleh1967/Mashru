"""اختبارُ الميزان الصرفيّ: `Madlul/MizanSarfi.lean` والأداة `mizan` (`Qari/Mizan.lean`).

١. دائمًا، بلا مودَع (مرآة: الجداولُ هنا منسوخةٌ باليد من جداول Lean ومن أسطر المصادر، فتكشف تغييرَ أحدهما بلا الآخر، ولا تشهد على صحّتهما):
   أ. جداولُ Lean الثلاثة (`asanid`، `asanidMilaf`، `lazimKitab`) = الجداولُ هنا، صفًّا صفًّا بالوزن والمعنى والملفّ وأوّل السطر وآخره واللفظ.
   ب. مخرجُ `.lake/build/bin/mizan` = ما يُحسب في بايثون من الجداول هنا: المعاني بأسطرها، وما في المرفق لا في الأسانيد، وما في الأسانيد
      لا في المرفق، والتحويلاتُ من خريطةٍ هنا.
   ج. المرفقُ مختومٌ في `mudaat/sijill.json` ببصمته (4d67e67d…) «معلومات-سابقة»، ومبرهناتُ الملفّ الثماني بأسمائها في Audit.lean، وكلُّ اقتباسٍ
      في `NUQUL` و`NUQUL_KHAM` وكلُّ ما يُدّعى غيابُه حاضرٌ بين «» في ملفّ Lean كلّه (الرأس وتوثيق التعريفات)، وما يُنقل من `Madlul/Shabaka.lean`
      (`SHABAKA`) حاضرٌ في الملفّين. والرقمُ المكتوب في Lean بعد اقتباسٍ من `NUQUL` يليه مباشرةً («(سa)» أو «(سa–b)»، وقد يسبقه اسمُ المصدر)
      = مداه في `NUQUL`؛ وما لم يلِ اقتباسَه مباشرةً رقمٌ، وأرقامُ CLAUDE.md، لا يقابلها الاختبار.
٢. بالمودَع (إن حضر في MUDAA_DIR أو .mudaa)، بعد مطابقة البصمة المختومة لكلّ ملفّ — وهذا وحده شاهدٌ من خارج الشفرة:
   - كلُّ لفظٍ في `asanid` و`lazimKitab` في أسطره موصولةً من `sibawayhi.txt`، وكلُّ لفظٍ في `asanidMilaf` ولفظُ كلّ وزنٍ في سطره من
     `mizan_anmat18.txt`؛
   - وكلُّ اقتباسٍ في `NUQUL` في أسطره موصولةً (بحذف بادئات OpenITI وعلامات الصفحة والمخطوط)، و`NUQUL_KHAM` في سطره الخامّ؛ ومدى كلّ نقلٍ في `NUQUL`
     و`asanid` و`lazimKitab` عابرٍ لسطرين أدنى ما يحويه (لا يحويه بلا سطره الأوّل ولا بلا الأخير)؛
   - وصفوفُ `asanid` و`lazimKitab` بحدّين آليّين: لا يبدأ اللفظُ أوّلَ سطره إلّا وقبله «|» أو عنوانُ باب (قوسان آخرَ السطر الذي قبله فيهما «باب»)،
     ولا ينتهي آخرَ سطره إلّا مسمًّى في `NIHAYA_SATR` بما يليه. يكشفان القطعَ عند حدّ السطر وحده (ومن صفوف `asanid` التسعةَ عشرَ التي غيّرها
     3420537 عن لفظها في e105868 يكشفان عشرةً على لفظها فيه، ومن صفوف `lazimKitab` الأربعة لا شيء، بتشغيلٍ في جلسة البنّاء)؛ والقطعُ وسطَ السطر يُفحص بالقراءة
     (القاعدتان الرابعةُ والخامسة في بند 2026-12-10 من «ما ضُبطتُ عليه» في CLAUDE.md)؛
   - وما يُدّعى غيابُه عن الكتاب (`GHAIB`) غائبٌ عن نصّه موصولًا، و`GHAIB_MADA` عن مداه.
   ولا يجلب `mudaat/jalb.py` المرفقَ، فيُتخطّى على CI ويُذكر.
الطفرات: P1871–P1879 في tafrat.json (كانت P1714–P1722 حتى دمج main بعد #149، وأُعيد ترقيمُها لتصادم الأرقام مع طفرات الأوزان v21 هناك؛ أسماؤها بلا الرقم كما كانت، وسجلّاتُها أدناه بأرقامها القديمة: P1714 = P1871 … P1722 = P1879). قاتلُها في رأس هذا الملفّ بعد تشغيلها بـ`tahaqquq/tafrat_juz.py` (انظر «سجلُّ الطفرات» أدناه). وبلا طفرة:
فحوصُ ١ج على الاقتباسات (الطفرةُ في تعليقٍ ترفضها البوّابةُ ٤ب)، وفحوصُ ١ج الأخرى (قيدُ المرفق في السجلّ، وأسطرُ Audit.lean، وأنّ الأسماءَ الثمانية
مبرهناتٌ في الملفّ، وبصمةُ المرفق في رأس Lean، ومقابلةُ أرقام Lean بـ`NUQUL`)، وفحوصُ ٢ ومنها الحدّان الآليّان (وظائفُ tafrat بلا مودَع).
سجلُّ الطفرات: بـ`tafrat_juz.py` على 44608b0 بلا مودَع (MUDAA_DIR غيرُ معيَّن و.mudaa منقول، كوظائف tafrat على CI)؛ والسجلُّ `/tmp/tafrat_mizan8.log`
في جلسة البنّاء (خارج المستودع)، وفي رأسه HEAD والبيئة: قُتلت 9 من 9 — هذا الاختبار لـP1714 وP1718 وP1719 وP1720 وP1721 (ولا يسجّل tafrat_juz أيُّ فحصٍ
فيه قتلها)؛ والبناءُ لـP1715 وP1716 وP1717 وP1722. والمبرهنةُ المكسورة في سجلٍّ ثانٍ على 44608b0 (`/tmp/kasr_mizan8.log`، وفي رأسه HEAD): يطبّق سكربتٌ
خارج المستودع الطفرةَ ويشغّل `lake env lean Madlul/MizanSarfi.lean` ويسمّي التصريحَ الذي قبل سطر كلّ خطأ — P1715 `uslubWazn_qiyam`، وP1716
`asanid_la_milaf`، وP1717 `milaf_bila_sanad` و`asanid_la_milaf`، وP1722 `lazim_kitab`. وقبله سجلّاتٌ على 75af279 و3420537 وe105868 وc95f5a0 و80cd124
(`/tmp/tafrat_mizan7.log` و6 و5 و4 و3) بالقتلة أنفسِهم؛ ونصوصُ الطفرات على 75af279 هي هي، ونصُّ P1719 غيرُه على الأربعة قبله، ونصُّ P1716 وP1722
غيرُه على الثلاثة الأخيرة، ونصُّ P1720 غيرُه على c95f5a0 و80cd124.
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
LAFZ = {"mujarrad": "فَعَلَ / فَعِلَ", "faula": "فَعُلَ", "afala": "أَفْعَلَ", "faala": "فَعَّلَ", "faaala": "فَاعَلَ",
        "infaala": "اِنْفَعَلَ", "iftaala": "اِفْتَعَلَ", "tafaala": "تَفَاعَلَ", "istafala": "اِسْتَفْعَلَ"}
ISM = {"huduth": "الحدث", "thubut": "الغريزة", "tadiya": "التصيير", "takthir": "التكثير", "nisba": "النسبة",
       "musharakaMutaaddiya": "المشاركة المتعدية", "binaa": "بناءٌ بلا معنى الباب", "musharakaLazima": "المشاركة اللازمة",
       "mutawaa": "المطاوعة", "ittikhadh": "الاتخاذ", "iktisab": "الاكتساب", "tazahur": "التظاهر", "wijdan": "الوجدان",
       "talab": "الطلب", "taarid": "التعريض", "jaalLahu": "الجعل له", "sahib": "الصيرورة صاحبا", "istihqaq": "الاستحقاق",
       "hin": "الدخول في الحين", "tahawwul": "التحول", "tadarruj": "التدرج الجماعي",
       "sayruraItiqadiyya": "الصيرورة الاعتقادية"}
# المعنى الذي له تحويلٌ في Madlul/Shabaka.lean (Uslub).
TAHWIL = {"huduth": "المجرد", "tadiya": "التعدية", "musharakaMutaaddiya": "المشاركة", "mutawaa": "المطاوعة", "talab": "الطلب"}

KITAB = [
    ("mujarrad", "huduth", "sibawayhi.txt", 339, 340,
     "وأعلم أن الفعل الذي لا يتعدى الفاعل يتعدى إلى اسم الحدثان الذي أخذ منه لأنه إنما يذكر ليدل على الحدث"),
    ("faula", "thubut", "sibawayhi.txt", 16449, 16450,
     "وأما سرع وبطؤ فكأنهما غريزة كقولك خف وثقل ولا تعديهما إلى شيء كما تقول طولت الأمر وعجلته"),
    ("afala", "tadiya", "sibawayhi.txt", 16437, 16438,
     "تقول دخل وخرج وجلس فإذا أخبرت أن غيره صيره إلى شيء من هذا قلت أخرجه وأدخله وأجلسه"),
    ("afala", "taarid", "sibawayhi.txt", 16478, 16479, "وتجيء أفعلته على أن تعرضه لأمر وذلك قولك أقتلته أي عرضته للقتل"),
    ("afala", "jaalLahu", "sibawayhi.txt", 16479, 16480, "ويجيء مثل قبرته وأقبرته فقبرته دفنته وأقبرته جعلت له قبرا"),
    ("afala", "sahib", "sibawayhi.txt", 16483, 16484, "وتقول أجرب الرجل وأنحز وأحال أي صار صاحب جرب وحيال ونحاز في ماله"),
    ("afala", "istihqaq", "sibawayhi.txt", 16488, 16489,
     "ومثل هذا أصرم النخل وأمضغ وأحصد الزرع وأجز النخل وأقطع أي قد استحق أن تفعل به هذه الأشياء"),
    ("afala", "wijdan", "sibawayhi.txt", 16490, 16491, "فأما أحمدته فتقول وجدته مستحقا للحمد مني"),
    ("afala", "hin", "sibawayhi.txt", 16518, 16519,
     "وتقول أصبحنا وأمسينا وأسحرنا وأفجرنا وذلك إذا صرت في حين صبح ومساء وسحر"),
    ("faala", "tadiya", "sibawayhi.txt", 16440, 16441,
     "وقد يجيء الشيء على فعلت فيشرك أفعلت كها أنهما قد يشتركان في غير هذا وذلك قولك فرح وفرحته وإن شئت قلت أفرحته"),
    ("faala", "nisba", "sibawayhi.txt", 16470, 16471,
     "فأما خطأته فإنما أردت سميته مخطئا كما أنك حيث قلت فسقته وزنيته أي سميته بالزنى والفسق"),
    ("faala", "takthir", "sibawayhi.txt", 16530, 16530, "تقول كسرتها وقطعتها فإذا أردت كثرة العمل قلت كسرته وقطعته ومزقته"),
    ("faaala", "musharakaMutaaddiya", "sibawayhi.txt", 16569, 16570,
     "اعلم أنك إذا قلت فاعلته فقد كان من غيرك إليك مثل ما كان منك إليه حين قلت فاعلته"),
    ("faaala", "binaa", "sibawayhi.txt", 16576, 16577,
     "وقد تجيء فاعلت لا تريد بها عمل اثنين ولكنهم بنوا عليه الفعل كما بنوه على أفعلت"),
    ("infaala", "mutawaa", "sibawayhi.txt", 16543, 16543, "هذا باب ما طاوع الذي فعله على فعل وهو يكون على انفعل وافتعل"),
    ("infaala", "binaa", "sibawayhi.txt", 16663, 16665,
     "وهذا موضع قد يستعمل فيه انفعلت وليس مما طاوع فعلت نحو كسرته فانكسر ولا يقولون في ذا طلقته فانطلق ولكنه بمنزلة ذهب ومضى"),
    ("iftaala", "mutawaa", "sibawayhi.txt", 16543, 16543, "هذا باب ما طاوع الذي فعله على فعل وهو يكون على انفعل وافتعل"),
    ("iftaala", "musharakaLazima", "sibawayhi.txt", 16584, 16584, "وقد يشركه افتعلنا فتريد بهما معنى واحدا"),
    ("iftaala", "ittikhadh", "sibawayhi.txt", 16633, 16633, "تقول اشتوى القوم أي اتخذوا شواء"),
    ("iftaala", "binaa", "sibawayhi.txt", 16635, 16635, "وقد يبنى على افتعل ما لا يراد به شيء من ذلك"),
    ("iftaala", "iktisab", "sibawayhi.txt", 16638, 16638, "وأما اكتسب فهو التصرف والطلب والاجتهاد"),
    ("tafaala", "mutawaa", "sibawayhi.txt", 16549, 16550,
     "ونظير هذا فعلته فتفعل نحو كسرته فتكسر وعشيته فتعشى وغديته فتغدى وفي فاعلته فتفاعل وذلك نحو ناولته فتناول"),
    ("tafaala", "musharakaLazima", "sibawayhi.txt", 16581, 16583,
     "وأما تفاعلت فلا يكون إلا وأنت تريد فعل اثنين فصاعدا ولا يجوز أن يكون معملا في مفعول ولا يتعدى الفعل إلى منصوب"),
    ("tafaala", "binaa", "sibawayhi.txt", 16586, 16587,
     "وقد يجيء تفاعلت على غير هذا كما جاء عاقبته ونحوها ولا تريد بها الفعل من اثنتين"),
    ("tafaala", "tazahur", "sibawayhi.txt", 16588, 16588, "وقد يجيء تفاعلت ليريك أنه في حال ليس فيها"),
    ("istafala", "wijdan", "sibawayhi.txt", 16594, 16594, "تقول استجدته أي أصبته جيدا"),
    ("istafala", "binaa", "sibawayhi.txt", 16595, 16595, "وقد يجيء استفعلت على غير هذا المعنى"),
    ("istafala", "talab", "sibawayhi.txt", 16597, 16597, "وتقول استعطيت أي طلبت العطية"),
    ("istafala", "tahawwul", "sibawayhi.txt", 16604, 16605,
     "وقالوا في التحول من حال إلى حال هكذا وذلك قولك استنوق الجمل واستتيست الشاة"),
]
# العمودُ الثاني من جدول المرفق (أسطرُه 8–16).
MILAF = [
    ("mujarrad", "huduth", "mizan_anmat18.txt", 8, 8, "قابلية الحدوث الأصلي"),
    ("faula", "thubut", "mizan_anmat18.txt", 9, 9, "قابلية الثبوت والغريزة"),
    ("afala", "tadiya", "mizan_anmat18.txt", 10, 10, "قابلية التعدية والتصيير السببي"),
    ("faala", "takthir", "mizan_anmat18.txt", 11, 11, "قابلية التكثير والمبالغة"),
    ("faala", "nisba", "mizan_anmat18.txt", 11, 11, "أو النسبة"),
    ("faaala", "musharakaMutaaddiya", "mizan_anmat18.txt", 12, 12, "قابلية التبادل والتفاعل الثنائي"),
    ("infaala", "mutawaa", "mizan_anmat18.txt", 13, 13, "قابلية الانفعال والمطاوعة المحضة"),
    ("iftaala", "iktisab", "mizan_anmat18.txt", 14, 14, "قابلية الاكتساب والمعالجة الذاتية"),
    ("tafaala", "tadarruj", "mizan_anmat18.txt", 15, 15, "قابلية التدرج الجماعي"),
    ("tafaala", "tazahur", "mizan_anmat18.txt", 15, 15, "أو التظاهر"),
    ("istafala", "talab", "mizan_anmat18.txt", 16, 16, "قابلية الطلب"),
    ("istafala", "sayruraItiqadiyya", "mizan_anmat18.txt", 16, 16, "أو الصيرورة الاعتقادية"),
]
# (الوزن، المعنى، أوّلُ سطر، آخرُ سطر، اللفظ).
LAZIM = [("faula", "thubut", 16449, 16450, "وأما سرع وبطؤ فكأنهما غريزة كقولك خف وثقل ولا تعديهما إلى شيء كما تقول طولت الأمر وعجلته"),
         ("infaala", "mutawaa", 16665, 16666, "وأي المعنيين عنيت فإنه لا يجيء فيه انفعلته"),
         ("infaala", "binaa", 16662, 16662, "فمن ذلك انفعلت ليس في الكلام انفعلته"),
         ("tafaala", "musharakaLazima", 16581, 16583,
          "وأما تفاعلت فلا يكون إلا وأنت تريد فعل اثنين فصاعدا ولا يجوز أن يكون معملا في مفعول ولا يتعدى الفعل إلى منصوب")]
# صفٌّ ينتهي بآخر سطره في الكتاب (وقد تستمرّ جملتُه): لا يُقبل إلّا مسمًّى هنا بما يليه في السطر التالي.
NIHAYA_SATR = {340: "ألا ترى", 16441: "وغرم", 16519: "وأما صبحنا", 16577: "وذلك قولهم", 16584: "وذلك قولهم", 16635: "كما بنوا"}
# اقتباساتُ رأس Lean وتوثيقه: (الملفّ، أوّلُ سطر، آخرُ سطر، النصّ).
NUQUL = [
    ("sibawayhi.txt", 332, 332, "هذا باب الفاعل الذي يتعداه فعله إلى مفعول"),
    ("sibawayhi.txt", 339, 339, "الفعل الذي لا يتعدى"),
    ("sibawayhi.txt", 16143, 16143, "هذا باب ايضا في الخصال التي تكون في الأشياء"),
    ("sibawayhi.txt", 16144, 16144, "أما ما كان حسنا أو قبحا فإنه مما يبنى فعله على فعل يفعل"),
    ("sibawayhi.txt", 16248, 16248, "هذا باب علم كل فعل تعداك إلى غيرك"),
    ("sibawayhi.txt", 16252, 16253, "وذلك فعل يفعل نحو كرم يكرم وليس في الكلام فعلته متعديا"),
    ("sibawayhi.txt", 16254, 16254, "ويبين بالرابع مالا يتعدى وهو فعل يفعل"),
    ("sibawayhi.txt", 16252, 16252, "كرم يكرم"),
    ("sibawayhi.txt", 16436, 16436, "هذا باب افتراق فعلت وأفعلت في الفعل للمعنى"),
    ("sibawayhi.txt", 16437, 16437, "فإذا أخبرت أن غيره صيره إلى شيء من هذا قلت أخرجه"),
    ("sibawayhi.txt", 16441, 16441, "فرحته"),
    ("sibawayhi.txt", 16449, 16450, "فكأنهما غريزة"),
    ("sibawayhi.txt", 16449, 16449, "سرع وبطؤ"),
    ("sibawayhi.txt", 16450, 16450, "خف وثقل"),
    ("sibawayhi.txt", 16471, 16471, "فسقته"),
    ("sibawayhi.txt", 16471, 16471, "سميته"),
    ("sibawayhi.txt", 16472, 16472, "سقيته ورعيته أي قلت له سقاك الله ورعاك الله"),
    ("sibawayhi.txt", 16498, 16498, "وقد يجيء فعلت وأفعلت المعنى فيهما واحد"),
    ("sibawayhi.txt", 16500, 16500, "قد يجيء الشيء على أفعلت لا يستعمل غيره"),
    ("sibawayhi.txt", 16507, 16507, "وأغفلت إذا أخبرت أنك تركت شيئا ووصلت غفلتك إليه"),
    ("sibawayhi.txt", 16529, 16529, "هذا باب دخول فعلت على فعلت لا يشركه في ذلك أفعلت"),
    ("sibawayhi.txt", 16530, 16530, "كسرته"),
    ("sibawayhi.txt", 16530, 16530, "كثرة العمل"),
    ("sibawayhi.txt", 16543, 16543, "هذا باب ما طاوع الذي فعله على فعل وهو يكون على انفعل وافتعل"),
    ("sibawayhi.txt", 16544, 16544, "كسرته فانكسر"),
    ("sibawayhi.txt", 16545, 16545, "وغممته فاغتم"),
    ("sibawayhi.txt", 16569, 16569, "فاعلته فقد كان من غيرك إليك مثل ما كان منك إليه"),
    ("sibawayhi.txt", 16576, 16577, "وقد تجيء فاعلت لا تريد بها عمل اثنين"),
    ("sibawayhi.txt", 16581, 16581, "وتعطينا بمنزلة غلقت الأبواب أراد أن يكثر العمل"),
    ("sibawayhi.txt", 16581, 16583,
     "وأما تفاعلت فلا يكون إلا وأنت تريد فعل اثنين فصاعدا ولا يجوز أن يكون معملا في مفعول ولا يتعدى الفعل إلى منصوب"),
    ("sibawayhi.txt", 16583, 16583, "ففي تفاعلنا يلفظ بالمعنى الذي كان في فاعلته"),
    ("sibawayhi.txt", 16582, 16582, "فعل اثنين فصاعدا"),
    ("sibawayhi.txt", 16587, 16588, "وتقاضيته وتعاطيت منه أمرا قبيحا"),
    ("sibawayhi.txt", 16611, 16611, "وقد دخل استفعل ههنا قالوا تعظم واستعظم"),
    ("sibawayhi.txt", 16629, 16629, "عمل بعد عمل في مهلة"),
    ("sibawayhi.txt", 16631, 16631, "مهلة وعمل بعد عمل"),
    ("sibawayhi.txt", 16632, 16632, "هذا باب موضع افتعلت"),
    ("sibawayhi.txt", 16638, 16638, "اكتسب"),
    ("sibawayhi.txt", 16662, 16662, "فمن ذلك انفعلت ليس في الكلام انفعلته"),
    ("sibawayhi.txt", 16662, 16663, "نحو انطلقت وانكمشت وانجردت وانسلك"),
    ("sibawayhi.txt", 16450, 16450, "ولا تعديهما إلى شيء"),
    ("sibawayhi.txt", 16145, 16145, "قبح يقبح"),
    ("sibawayhi.txt", 16151, 16151, "نضر وجهه ينضر"),
    ("sibawayhi.txt", 16151, 16151, "خرج يخرج"),
    ("sibawayhi.txt", 16225, 16226, "عقل يعقل"),
    ("sibawayhi.txt", 16227, 16227, "في باب عجز يعجز"),
    ("sibawayhi.txt", 16249, 16250, "على فعل يفعل وفعل يفعل وفعل يفعل وذلك نحو ضرب يضرب وقتل يقتل ولقم يلقم"),
    ("sibawayhi.txt", 16151, 16152, "فبنوه على فعل يفعل مثل خرج يخرج لأن هذا فعل لا يتعداك إلى غيرك"),
    ("sibawayhi.txt", 16227, 16227, "لأنه مثله في أنه لا يتعدى الفاعل"),
    ("sibawayhi.txt", 16663, 16664, "وليس مما طاوع فعلت"),
    ("sibawayhi.txt", 16665, 16666, "وأي المعنيين عنيت فإنه لا يجيء فيه انفعلته"),
    ("sibawayhi.txt", 16665, 16665, "ذهب ومضى"),
    ("sibawayhi.txt", 16665, 16665, "كما أن افتقر بمنزلة ضعف"),
    ("lisan.txt", 77693, 77693, "واستحجر الطين: صار"),
    ("mizan_anmat18.txt", 7, 7, "الدالة الصرفية (نوع القابلية \\(\\Pi \\))"),
    ("mizan_anmat18.txt", 12, 12, "قابلية التبادل والتفاعل الثنائي"),
    ("mizan_anmat18.txt", 12, 12, "كل منهما فاعل ومفعول في آنٍ"),
    ("mizan_anmat18.txt", 15, 15, "تاء المشاركة/التظاهر"),
    ("mizan_anmat18.txt", 16, 16, "قابلية الطلب أو التقدير الذهني"),
    ("mizan_anmat18.txt", 16, 16, "استحجر"),
    ("mizan_anmat18.txt", 16, 16, "أو الحكم بصفة قائمة"),
    ("mizan_anmat18.txt", 15, 15, "قابلية التدرج الجماعي"),
    ("mizan_anmat18.txt", 18, 18, "الضابط السيبويهي"),
    ("mizan_anmat18.txt", 18, 18, "ينقل المرفوع ليصير منصوباً"),
    ("mizan_anmat18.txt", 18, 18, "يسقط الفاعل الأصلي ويجعل المنصوب مرفوعاً"),
    ("mizan_anmat18.txt", 20, 20, "للأنماط الـ 18"),
    ("mizan_anmat18.txt", 176, 176, "مرفوض ببوابة القابلية"),
]
# اقتباساتٌ بنصّ السطر الخامّ (فيها علامةُ مخطوطٍ يحذفها الوصل): (الملفّ، السطر، النصّ).
NUQUL_KHAM = [("sibawayhi.txt", 372, "هذا ms014 باب الفاعل"), ("sibawayhi.txt", 373, "الذي يتعداه فعله إلى مفعولين")]
# ما يُدّعى غيابُه عن مدًى من الكتاب: (أوّلُ سطر، آخرُ سطر، النصّ).
GHAIB_MADA = [(332, 371, "أفعل")]
# ما يُنقل من `Madlul/Shabaka.lean` في رأس Lean (بلا مودَع).
SHABAKA = ["المشاركة (فاعَل/تفاعَل)", "(لسان س18424: ضاربه، تضاربا)", "فاعلان كلٌّ فاعلٌ ومفعول"]
# ما يُدّعى غيابُه عن الكتاب في رأس Lean.
GHAIB = ["افتعلت وانفعلت", "التدرج", "تزايد"]
BASMA_MILAF = "4d67e67d62abef968e45214c818b884bd1f0d037dca06b5e257e9ca50b059cdc"
MUBARHANAT = ["afala_naql", "infaala_naql", "sharik_mafool", "uslubWazn_qiyam", "milaf_bila_sanad", "asanid_la_milaf",
              "lazim_kitab", "asanid_mutamayyiza"]

# ١أ. جداولُ Lean = الجداولُ هنا.
lean = open(os.path.join(ROOT, "Madlul", "MizanSarfi.lean"), encoding="utf-8").read()


def jadwal(ism):
    m = re.search(r"^def " + ism + r" : List Sanad := \[\n(.*?)\]\n", lean, re.S | re.M)
    if not m:
        fails.append(f"لا جدولَ {ism} في Lean")
        return []
    return [(a, b, c, int(d), int(e), f) for a, b, c, d, e, f in
            re.findall(r'⟨\.(\w+), \.(\w+), "([^"]+)", (\d+), (\d+),\s*"([^"]+)"⟩', m.group(1))]


check(jadwal("asanid") == KITAB, "asanid في Lean لا يطابق الجدولَ هنا")
check(jadwal("asanidMilaf") == MILAF, "asanidMilaf في Lean لا يطابق الجدولَ هنا")
m = re.search(r"^def lazimKitab : .*?:= \[\n(.*?)\]\n", lean, re.S | re.M)
lz = [(a, b, int(c), int(d), e) for a, b, c, d, e in
      re.findall(r'\(\.(\w+), \.(\w+), (\d+), (\d+),\s*"([^"]+)"\)', m.group(1))] if m else []
check(lz == LAZIM, "lazimKitab في Lean لا يطابق الجدولَ هنا")

# ١ب. مخرجُ mizan = الحسابُ هنا من الجداول هنا.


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
        "كتاب: " + wasl([f"{ISM[r[1]]}@{r[2]}:{r[3] if r[3] == r[4] else f'{r[3]}–{r[4]}'}" for r in k]),
        "مرفق: " + wasl([f"{ISM[r[1]]}@{r[3]}" for r in f]),
        "في المرفق لا في الأسانيد: " + wasl([ISM[x] for x in fm if x not in km]),
        "في الأسانيد لا في المرفق: " + wasl([ISM[x] for x in km if x not in fm]),
        "تحويلات: " + wasl([TAHWIL[x] for x in km if x in TAHWIL]),
    ]))
for w, mn, a, b, _ in LAZIM:
    tawaqqu.append(f"لازم\t{LAFZ[w]}\t{ISM[mn]}\tsibawayhi.txt:{a if a == b else f'{a}–{b}'}")
exe = os.path.join(ROOT, ".lake", "build", "bin", "mizan")
if not os.path.exists(exe):
    fails.append("لا ثنائيَّ mizan: شغّل lake build mizan")
else:
    r = subprocess.run([exe], capture_output=True, text=True)
    out = r.stdout.rstrip("\n").split("\n")
    check(r.returncode == 0 and out == tawaqqu,
          "مخرجُ mizan لا يطابق الحسابَ هنا:\n" + "\n".join(f"  - {a}\n  + {b}" for a, b in zip(tawaqqu, out) if a != b))

# ١ج. الختمُ والتدقيق والاقتباسات في الرأس.
sijill = json.load(open(os.path.join(ROOT, "mudaat", "sijill.json"), encoding="utf-8"))["sijill"]
mk = {x["milaf"]: x for x in sijill}
q = mk.get("mizan_anmat18.txt", {})
check(q.get("sha256") == BASMA_MILAF and q.get("naw") == "معلومات-سابقة" and q.get("hala") == "مختوم", "قيدُ المرفق في السجلّ")
check(BASMA_MILAF[:8] in lean, "رأسُ Lean لا يذكر بصمةَ المرفق")
audit = open(os.path.join(ROOT, "Audit.lean"), encoding="utf-8").read()
for n in MUBARHANAT:
    check(f"#print axioms Madlul.MizanSarfi.{n}\n" in audit, f"{n} ليست في Audit.lean")
    check(re.search(r"^theorem " + n + r"\b", lean, re.M) is not None, f"{n} ليست مبرهنةً في الملفّ")
lean1 = re.sub(r"\s+", " ", lean)
for t in [x[3] for x in NUQUL] + [x[2] for x in NUQUL_KHAM] + [x[2] for x in GHAIB_MADA] + GHAIB + SHABAKA:
    check(f"«{t}»" in lean1, f"«{t}» ليس في ملفّ Lean (رأسه أو توثيقه)")
# والرقمُ المكتوب في Lean بعد اقتباسٍ من NUQUL يليه مباشرةً «(سa)» أو «(سa–b)» (وقد يسبقه اسمُ المصدر) = مداه في NUQUL.
for milaf, a, b, t in NUQUL:
    for m in re.finditer(re.escape(f"«{t}»") + r" \((?:الكتاب |المرفق |اللسان )?س(\d+)(?:–(\d+))?[)،؛]", lean1):
        x, y = int(m.group(1)), int(m.group(2) or m.group(1))
        check((x, y) == (a, b), f"«{t[:40]}» في Lean بـس{x}–{y}، وفي NUQUL س{a}–{b}")
shabaka = re.sub(r"\s+", " ", open(os.path.join(ROOT, "Madlul", "Shabaka.lean"), encoding="utf-8").read())
for t in SHABAKA:
    check(t in shabaka, f"«{t}» ليس في Madlul/Shabaka.lean")

# ٢. بالمودَع.
d = os.environ.get("MUDAA_DIR") or os.path.join(ROOT, ".mudaa")
tukhatta = []


def mawsul(asatir, a, b):
    """الأسطرُ a..b موصولةً بحذف بادئتَي OpenITI («~~» و«# ») وعلامات الصفحة (PageV..P..) والمخطوط (ms..)."""
    xs = []
    for s in asatir[a - 1:b]:
        s = re.sub(r"^(~~|# )", "", s)
        s = re.sub(r"\s*\b(PageV\d+P\d+|ms\d+)\b", "", s)
        xs.append(s.strip())
    return " ".join(xs)


nusus = {}
for milaf in ["sibawayhi.txt", "lisan.txt", "mizan_anmat18.txt"]:
    p = os.path.join(d, milaf)
    if not os.path.exists(p):
        tukhatta.append(milaf)
        continue
    b = open(p, "rb").read()
    if hashlib.sha256(b).hexdigest() != mk[milaf]["sha256"]:
        fails.append(f"{milaf}: البصمةُ غيرُ المختومة")
        continue
    nusus[milaf] = b.decode("utf-8").split("\n")

if "sibawayhi.txt" in nusus:
    asatir = nusus["sibawayhi.txt"]
    # صفوفُ asanid وlazimKitab: اللفظُ في أسطره موصولةً بأدنى مداه؛ ولا يبدأ أوّلَ سطره إلّا وقبله حدٌّ («|» أو عنوانُ باب: قوسان آخرَ السطر الذي قبله فيهما «باب»)،
    # ولا ينتهي آخرَ سطره إلّا مسمًّى في NIHAYA_SATR بما يليه. (حدودٌ آليّة تكشف القطعَ عند حدّ السطر، لا عند غيره.)
    for a, b, t in [(r[3], r[4], r[5]) for r in KITAB] + [(r[2], r[3], r[4]) for r in LAZIM]:
        j = mawsul(asatir, a, b)
        check(t in j, f"sibawayhi.txt س{a}–{b}: «{t}» ليس في الأسطر موصولةً")
        if a < b:
            check(t not in mawsul(asatir, a + 1, b) and t not in mawsul(asatir, a, b - 1), f"sibawayhi.txt س{a}–{b}: المدى أوسعُ من «{t}»")
        qabl = mawsul(asatir, a - 1, a - 1)
        unwan = re.search(r"\(([^()]*)\)$", qabl)
        check(not j.startswith(t) or qabl.endswith("|") or (unwan is not None and "باب" in unwan.group(1)),
              f"sibawayhi.txt س{a}: «{t[:30]}…» يبدأ أوّلَ السطر وقبله في جملته «…{qabl[-30:]}»")
        if j.endswith(t):
            bad = mawsul(asatir, b + 1, b + 1)
            check(b in NIHAYA_SATR and bad.startswith(NIHAYA_SATR[b]),
                  f"sibawayhi.txt س{b}: «…{t[-30:]}» ينتهي آخرَ السطر، وبعده «{bad[:30]}…» غيرُ مسمًّى في NIHAYA_SATR")
    kull = mawsul(asatir, 1, len(asatir))
    for t in GHAIB:
        check(t not in kull, f"«{t}» في الكتاب، والرأسُ يدّعي غيابَه")
    for a, b, t in GHAIB_MADA:
        check(t not in mawsul(asatir, a, b), f"«{t}» في الكتاب س{a}–{b}، والرأسُ يدّعي غيابَه")
    for milaf, n, t in NUQUL_KHAM:
        check(t in asatir[n - 1], f"sibawayhi.txt س{n}: «{t}» ليس في السطر")
if "mizan_anmat18.txt" in nusus:
    asatir = nusus["mizan_anmat18.txt"]
    for r in MILAF:
        check(r[3] == r[4] and r[5] in asatir[r[3] - 1], f"mizan_anmat18.txt س{r[3]}: «{r[5]}» ليس في السطر")
    for i, w in enumerate(AWZAN):
        check(LAFZ[w] in asatir[7 + i], f"mizan_anmat18.txt س{8 + i}: لفظُ الوزن «{LAFZ[w]}» ليس في السطر بايتًا")
for milaf, a, b, t in NUQUL:
    if milaf in nusus:
        check(t in mawsul(nusus[milaf], a, b), f"{milaf} س{a}–{b}: «{t}» ليس في الأسطر موصولةً")
        # والمدى أدنى ما يحويه: لا يحويه بلا سطره الأوّل ولا بلا الأخير.
        if a < b:
            check(t not in mawsul(nusus[milaf], a + 1, b) and t not in mawsul(nusus[milaf], a, b - 1),
                  f"{milaf} س{a}–{b}: المدى أوسعُ من «{t}»")

if fails:
    print("فشل:")
    for x in fails:
        print(" ", x)
    sys.exit(1)
print("الميزان الصرفي: الجداولُ والمخرجُ والختمُ مطابقة" +
      (f"؛ وتُخطّي ما غاب: {'، '.join(tukhatta)}" if tukhatta else "؛ والأسطرُ والاقتباساتُ على المودَعات"))
