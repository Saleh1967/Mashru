"""بوّابة التحقّق: لا يُقال «تمّ» قبل أن تمرّ كلّها. تعيد 0 إن مرّت، و2 مع السبب إن لم تمرّ.

البنود، بترتيبها (الدستور م2–م4، م8):
  ١. lake build ينجح.
  ٢. لا sorry ولا axiom ولا native_decide في ملفّات Lean (خارج التعليقات)، ومنها مكتبةُ Nabt.
  ٣. Audit.lean يُبنى، وكلّ مبرهنة فيه مسلّماتها من الثلاث: propext، Classical.choice، Quot.sound.
  ٤. عدد المبرهنات المدقّقة لا ينقص عن خطّ الأساس في khatt_asas.json (نقصه حذفٌ يحتاج إذنًا).
      غياب الملفّ أو تلفه أو بطلان العدد فشلٌ مسمّى، لا خطّ أساسٍ صفريّ بديل.
  ٤أ. قائمة الطفرات لا تنقص عن الأساس: كلّ «ism» في tafrat.json عند نقطة التقاء HEAD بالمرجع (TAFRAT_ASAS_REF، وإلّا
      origin/main) حاضرٌ في القائمة الحاليّة، أو مسجَّلٌ في tahaqquq/tafrat_mahdhufa.json بسببٍ وإذن (قرار المالك 2026-10-19:
      دمجان أسقطا طفرات main بلا تعارضٍ ظاهر، ولا شيء كان يكشفه). تعذُّر الأساس فشلٌ مسمّى لا تخطٍّ صامت. وقراءةُ tafrat.json هنا
      وفي ٤ب و٦ وtafrat_juz.py ترفض المفتاحَ المكرَّر في قيد (`json_bila_takrar`، 2026-10-28: قيدان التحما في حلٍّ يدويّ أسقطا الأوّلَ بصمت).
  ٤ب. نصُّ كلّ طفرة. القاعدتان بإذن المالك (2026-10-19 16:16، مكمّلتين لـ٤أ): «min» غيرُ فارغٍ يقع في ملفّه مرّةً واحدة
      (بعدّ المتداخل)، ولا يقع في تعليق. وتنفيذُ «في تعليق» قراءةُ البنّاء: موضعُ «min» في تعليق الأصل أو في بياضٍ بينه، أو
      أثرُ الطفرة لا يتعدّى التعليقَ والأسطرَ الفارغة وبياضَ أواخر الأسطر؛ ويُستثنى رفعُ تعليقٍ بحذف علامته متى أمكن مسحُ
      الناتج وتغيّر ما خارج التعليق. Lean: «--» و«/- -/» متداخلًا؛ بايثون: التعليق والتوثيق (إلّا توثيقَ وحدةٍ يُستعمل
      فيها `__doc__` اسمًا حرًّا)؛ sh: «#». والاستثناءُ وما فوق القاعدتين (الملفُّ داخل المستودع بمساره الحقيقيّ، وامتدادُه
      معروف، والاسمُ غيرُ مكرَّر) اعتُمدت بتوجيهٍ رفعه المالك 2026-10-19 18:02 وأمر بتنفيذه. يجري مع --bila-tafrat أيضًا،
      والبند ٦ لا يكتب طفرةً معيبة. وسلامةُ الماسحات مفحوصةٌ (test_bawwaba.py) لا مبرهنة.
  ٤ج. سجلُّ «ما ضُبطتُ عليه» في CLAUDE.md لا ينقص (قرار المالك 2026-10-21، 12:15–12:16: «موافق على الاصلاح»، ثمّ خيارُ «الاثنان:
      ابنِ فحص البوّابة أيضًا (موصى به)»، و«موصى به» وسمُ البنّاء): كلُّ بندٍ فيه عند الأساس (نقطةِ التقاء ٤أ) حاضرٌ الآن بنصّه، أو
      بصمتُه (sha256 لنصّه) مسجَّلةٌ في tahaqquq/dabt_maadhun.json بسببٍ وإذن — فالإذنُ لنسخةٍ بعينها لا يُعفي ما بعدها، وحقلُ الإذن
      يراجعه المالك في الطلب لا الحارس. سببُه: ثماني دمجاتٍ لـ main في فروعٍ على GitHub (4b4db8f، 43d9179، 5d278a1، dfa7701، 9edde9c،
      b66e004، 79056cf، d3ca615؛ بمسح الدمجات كلّها، `git rev-list --merges --all`) حلّت تعارضَ آخر الملفّ بطرف الفرع فأسقطت من الفرع
      ستّةَ بنودٍ من طرف main، وبلغ فقدُ أربعةٍ منها main. فالتصحيحُ يُضاف بندًا
      جديدًا، وتعديلُ بندٍ قائم يُعدّ غيابًا له. وغيابُ عنوان القسم في الأساس، أو تعذُّرُ الأساس أو قراءتِه، فشلٌ مسمّى.
  ٤د. ما أسقطه حلُّ دمجٍ في الطلب (مقترحُ البنّاء بتفويض المالك في الجلسة 2026-10-28، 17:26: «المشكلة من. Pr 93 وما قبل اعمل انت
      خبير إصلاح شامل ل mashru ولديك توكن سري بتفويض كامل»؛ يسري بعد دمج طلبه): لكلّ دمجٍ في المدى من الأساس (نقطةِ التقاء ٤أ) إلى
      HEAD يحاكي git الدمجَ على أبويه بلا حلّ (`git merge-tree --write-tree`)، ولكلّ ملفٍّ يخالف فيه الدمجُ المودَع المحاكى: لازمُه
      ما دمجه git بلا تعارض كما دمجه (ومنه الحذفُ ونقلُ الملفّ)، وما في كتلة تعارضٍ من طرفيها معًا (أكثرُهما من كلّ عنصر)
      (`saqit_fi_damj`)؛ وما نقص عنه ساقط. والساقطُ الغائبُ عن الشجرة الآن فشلٌ باسم دمجه وملفّه، إلّا ما سُجّل في
      tahaqquq/damj_maadhun.json (damj بادئةُ الدمج، وmilaf، وbasma بصمةُ العنصر، وawwal أوّلُه، وsabab، وidhn). والعناصرُ: الطفراتُ
      بأسمائها (والمحذوفةُ بإذنٍ في tafrat_mahdhufa.json حاضرة)، وخطُّ الأساس بأزواج «ن←م» حضورًا، وما سواهما بأسطره (أقلُّ من ثلاثة
      أحرفٍ لا يُعدّ). وتعذُّرُ المحاكاة (git < 2.38، أو تاريخٌ غيرُ متّصل) أو القراءة فشلٌ مسمّى لا تخطٍّ. سببُه: مسحُ الدمجات كلّها في
      تاريخ main (2026-10-28) وجد حلولَ تعارضٍ في متصفّح GitHub أسقطت ثمانيَ عشرةَ طفرةً لخمس قطع، وبلغ فقدُها main بـ #25 و#28 و#29
      و#31، وبندَ قطعة النِّسَب على الأصناف في CLAUDE.md وREADME.md (#25): الطفراتُ قبل أن يُبنى ٤أ (2026-10-19)، والبندُ خارج نطاق ٤أ
      و٤ج أصلًا؛ وما يُسقطه حلٌّ من طرف الفرع نفسِه (كطفراتٍ للفرع) لا يراه ٤أ وأساسُه طرفُ main. وحدُّه: يرى السقوطَ في حلّ الدمج لا في
      إيداعٍ عاديّ (الحذفُ المقصود إيداعٌ عاديّ)؛ وسطرٌ أعاد الحلُّ صياغتَه في كتلةٍ يُعدّ ساقطًا (فشلٌ نحو الإذن لا نحو المرور)؛ ودمجُ
      الطلب الاصطناعيّ على CI يساوي محاكاتَه فلا يسقط فيه شيء.
  ٠. المودَعات (`hayyi_mudaat`): بلا MUDAA_DIR مجلّدُه `.mudaa/`، ويُجلب إليه بـ`mudaat/jalb.py` كلُّ ما له مصدرٌ ببصمته المختومة،
     ويُطبع ما لا جلبَ له باسمه (٠أ)؛ وMUDAA_MUKHASSAS منه إن لم يُعيَّن. وما له مصدرٌ ولم يُجلب («غائب:»، «مرفوض»، أو تعذّرُ الجلب) فشلٌ
     باسمه، وبه يُرفض البند ٦ (حارسُ المودَعات، رأسُ البند ٦؛ 2026-12-27).
  ٥. اختبارات بايثون (shabaka/test_shabaka.py) تمرّ، إن وُجد المودَع (MUDAA_MUKHASSAS).
  ٥أ. اختبارات خطّ الأساس والتثبيت (tahaqquq/test_bawwaba.py): رفض JSON التالف وحفظ الحدّ، وفحص بديل تثبيت Lean.
  ٥ب. اختبارات المخزن (mawsua/test_mawsua.py): الفاحص التنفيذيّ المبنيّ من Lean يقبل المخزن ويرفض الفاسد.
  ٥ج. بوّابة الإيداع (mudaat/test_idaa.py): لا ختم بلا إذن ولا نوع، ولا تنظيف؛ وإن عُيّن MUDAA_DIR
      طوبقت بصمات ما حضر من المودَعات فيه.
  ٥هـ. القارئ (tahaqquq/test_qari.py): من النصّ المشكول إلى الخلايا والقانون والمقاطع والمخزن.
  ٥و. العوامل (tahaqquq/test_awamil.py): Jisr/AwamilJadwal.lean مطابقٌ لمودَعه إن حضر (MUDAA_AWAMIL أو MUDAA_DIR).
  ٥ز. نقول الأقسام (tahaqquq/test_aqsam.py): اقتباسات Jisr/AqsamAwamil.lean في أسطرها من المودَعات إن حضرت (MUDAA_DIR).
  ٥ح. جدول الأجناس (tahaqquq/test_ajnas.py): المودَع ajnas.tsv ببصمته، ومطابقة جدول Madlul/Tayin.lean له، وشجرة المخصّص إن حضرت.
  ٥ط. القطعة الثانية والنظامان (tahaqquq/test_jamad.py): ajnas_jamad.tsv وnizam_fizya.tsv وnizam_riyadiyyat.tsv ببصماتها، ومطابقة
      Madlul/Wiratha.lean وMadlul/Jamad.lean لها (الشجرة والثوابت وأسماء القوانين) إن حضرت.
  ٥ي. جدول العلاقات (tahaqquq/test_shabaka.py): alaqat.tsv ببصمته، ومطابقة شبكة Madlul/Shabaka.lean له وقرار «السائل شراب» إن حضر.
  ٥ك. جدول الحواسّ الخمس (tahaqquq/test_hawass.py): hawass.tsv ببصمته (مرشّح أو مختوم)، ومطابقة Madlul/Hawass.lean له إن حضر.
  ٥ل. جدول أوّليات العقل (tahaqquq/test_awwaliyyat.py): awwaliyyat.tsv ببصمته (مرشّح أو مختوم)، ومطابقة Aql/Awwaliyyat.lean له إن حضر.
  ٥م. جدول الأزمنة (tahaqquq/test_azmina.py): azmina.tsv ببصمته (مرشّح أو مختوم)، ومطابقة Aql/Azmina.lean له إن حضر.
  ٥ن. جدول التجاور المكانيّ (tahaqquq/test_makan.py): makan.tsv ببصمته (مرشّح أو مختوم)، ومطابقة Aql/Makan.lean له إن حضر.
  ٥س. جدول المرساة (tahaqquq/test_mirsat.py): mirsat.tsv ببصمته (مرشّح أو مختوم)، ومطابقة Aql/Mirsat.lean له إن حضر.
  ٥ع. جدول الرابطة الإسنادية (tahaqquq/test_isnad.py): isnad.tsv ببصمته (مرشّح أو مختوم)، ومطابقة Aql/Isnad.lean له إن حضر.
  ٥ف. جدول الجسر إلى الدالّ (tahaqquq/test_jisrdal.py): jisr_dal.tsv ببصمته (مرشّح أو مختوم)، ومطابقة Jisr/JisrDal.lean له إن حضر.
  ٥ق. جدول النِّسَب على الأصناف (tahaqquq/test_nisab_asnaf.py): nisab_asnaf.tsv ببصمته (مرشّح أو مختوم)، ومطابقة Jisr/NisabAsnaf.lean له إن حضر.
  ٥ر. جدول اللزوم من شبكة المعاجم (tahaqquq/test_luzum.py): نصّ Madlul/JadwalLuzum*.lean، والعيّنة المضمَّنة دائمًا، والمقاييس واللسان
      ببصمتيهما ومطابقة جدول Lean لاختيار المولِّد إن حضرا (MUDAA_DIR).
  ٥ش. فرضية الـ116 (tahaqquq/test_fard116.py): مرآةُ آلة الجذر على أعداد SLGE/Root.lean، وحالاتٌ يدويّة دائمًا؛ وإعادةُ المخرج ومطابقةُ
      Madlul/Fard116Data.lean وMadlul/Fard116Shawahid.lean له بالبايت إن حضر المودَعان.
  ٥ت. أطلس الجسور (tahaqquq/test_atlas.py): كلّ وحدة Lean مسجَّلة بطبقتها في Nizam/atlas.tsv، ووصلُها بالمحرّك مطابقٌ لرسم الاستيراد.
  ٥ث. حوادث الدمج (tahaqquq/test_hawadith.py): على تاريخ git الحقيقيّ، ٤أ يسمّي ما أسقطه 767e09b (7) وfeb12a8 (4)، و٤ج يسمّي بنودَ
      «ما ضُبطتُ عليه» التي أسقطتها الدمجاتُ الثماني، و٤د يسمّي ما أسقطته a79457e و6b2ee00 و5ff4c99؛ بلا تاريخٍ لا يُشغَّل.
  ٥ذ. منفّذ القياس المسجَّل (tahaqquq/test_qiyas_d.py): qiyas_d.py ووضعُ القياس في القارئ على بياناتٍ مصنوعة وكلماتٍ باليد، لا على المرجعين
      (التسجيل المسبق hawkama/tasjil_qiyas_d.md).
  ٥ض. جدول القواعد، صفُّ الأسماء الستّة (tahaqquq/test_qawaid.py): خلايا Jisr/QawaidJadwal.lean (مولَّد) والمولِّدُ نفسُه على صورٍ يدويّة،
      ونصُّ Jisr/QawaidSitta.lean، وأعدادُ القوانين في Nizam/QawaidB.lean (`qawaninB_qiyam`) وأعدادُ «كَتَبَ»/«كُتِبَ» في Dal/Adad.lean
      محسوبةً من الصور اليدوية بصيغة التحليل بحدّيها، دائمًا؛ وqawaid.tsv ببصمته (مرشّح أو مختوم) ومطابقةُ المولَّد له بايتًا واقتباساتُه في
      أسطرها إن حضر.
  ٥ظ. الواقع المختوم والتعريفات (tahaqquq/test_waqi.py): المولِّدُ على جدولٍ يدويّ، وقواعدُ الاستخراج، ورفضُ الحاسّة الفاشلة بلا كتابة،
      ومرآةُ الحكم بأحكامٍ يدويّة قبل الختم وبعده، ونصُّ قاعدة الحكم في Aql/Waqi.lean، دائمًا؛ وwaqi_001.tsv وtaarifat.tsv ببصمتيهما
      (مرشّحين أو مختومين)، والمولَّدُ بايتًا، وكلُّ صفٍّ من سجلّ الحواسّ، والمخرجاتُ الخامّة ببصماتها، وإعادةُ المشاهدات الحتميّة، وأعدادُ
      Aql/WaqiShawahid.lean، والتعريفاتُ مستخرجةً ثانيةً من مصادرها (وثلاثٌ بنصٍّ يدويّ)، إن حضرا.
  ٥ص. ضابطُ باب الجزاء المجمَّد (tahaqquq/test_jaza.py؛ hawkama/منهج_الضوابط.md في طلبه): بصماتُ التجميد، والمولَّدُ بايتًا، وآخرُ نتيجةٍ
      لبصمة الشفرة الحاليّة بأعداد مبرهنتها، وأعدادُ المجال من الحالات نفسها، دائمًا؛ والأسانيدُ في أسطرها إن حضر الكتاب.
  ٥ص٢. ضابطُ نفي الفعل وحروفِ الفعل المجمَّد (tahaqquq/test_nafy.py؛ الكتاب س9755–9787): مثلُ ٥ص على Jisr/NafyFil.lean.
  ٥ص٣. ضابطُ باب الفاء المجمَّد (tahaqquq/test_fa.py؛ الكتاب س8914–9049): مثلُ ٥ص على Jisr/BabFa.lean.
  ٥ص٤. ضابطُ مجاري أواخر الكلم المجمَّد (tahaqquq/test_majari.py؛ الكتاب س111–233): مثلُ ٥ص على Jisr/MajariKalim.lean.
  ٥ص٥. ضابطُ الوقف على أواخر الكلم المتحرّكة المجمَّد (tahaqquq/test_waqf.py؛ الكتاب س17782–17859): مثلُ ٥ص على Dal/WaqfSibawayhi.lean.
  ٥ص٦. ضابطُ بقيّة أبواب الجزاء المجمَّد (tahaqquq/test_jaza2.py؛ الكتاب س9305–9652): مثلُ ٥ص على Jisr/BaqiJaza.lean.
  ٥ص٧. ضابطُ «من النصّ إلى الإطار» المجمَّد لستّة أشكالٍ من ل1 (tahaqquq/test_nass.py؛ القطر والألفية في الأسماء الستّة): مثلُ ٥ص على Jisr/NassItar.lean،
      والمولَّدُ خلاياه من القارئ (`qari --khalaya`)، ووضعُ الإطار في القارئ (`qari --itar`) بتوقّعٍ يدويّ.
  ٥ر٢. شبكةُ الدلالة (tahaqquq/test_tasis.py): الإغلاقُ بالتعريف على صفوف Madlul/JadwalLuzumData.lean بتنفيذٍ مستقلّ (الدورُ فهم–عقل،
      والإغلاقُ من «كتب»، والأساسُ الأدنى)، ومبرهناتُ Madlul/TasisDalala.lean مدقّقة، ومرآةُ الجدول الكامل shabaka/tasis_dalala.py بتوقّعاتٍ
      يدويّة على الصفوف الثلاثين، دائمًا؛ والاقتباساتُ في أسطرها إن حضر المودَع.
  ٥ر٣. التواترُ بشجرة النقل (tahaqquq/test_tawatur.py): شجرةُ مصادر المعاجم الأربعة وأسانيدُها في Madlul/NTP/SilsilaMaajim.lean،
      وتنفيذٌ مستقلٌّ للأسلاف والاستقلال والعدّ بتوقّعاتٍ يدويّة من الخُطَب، دائمًا؛ والأسانيدُ في أسطرها إن حضر المودَع.
  ٥ر٤. جدولُ القسمة (tahaqquq/test_qisma.py): Madlul/QismaJadwal.lean مخرجُ scripts/bina_qisma.py، وبصمتُه بصمةُ qisma.tsv المختومة،
      وتوقّعاتٌ يدويّة على الجذور والآباء والوسم، ومبرهناتُ Madlul/Qisma.lean مدقّقة، دائمًا؛ والجدولُ والنصوصُ في أسطرها إن حضر المودَع.
  ٥ص٨. ضابطُ «صكّ الجملة» المجمَّد (tahaqquq/test_sakk.py؛ الكتاب والمغني والقطر والألفية والشخصيّة ج1 وج3): مثلُ ٥ص على
      Jisr/SakkJumla.lean، وذهبُ NABT الخمسُ والعشرون منقولًا يدويًّا يطابق dhahab25، وبملفّ NABT نفسِه إن حضر.
  ٥ص١٢. ضابطُ أبنية اسمَي الفاعل والمفعول المجمَّد (tahaqquq/test_abniya.py؛ الألفية س594–607 والقطر س358 وس365): مثلُ ٥ص على
      Jisr/Abniya.lean وJisr/AbniyaDabit.lean، بحقلين مسؤولين؛ وإعادةُ bina_cases.py للحالات دائمًا، والأسانيدُ والحالاتُ في أسطرها إن حضر المودَعان.
  ٥ص٩. ضابطُ «الإبدال: الواوُ والياءُ في الكلمة» المجمَّد (tahaqquq/test_ibdal.py؛ الألفيّة 1216–1217 و1222 و1224 و1225–1226 و1238–1239،
      والكتابُ للفهم): مثلُ ٥ص على Jisr/IbdalAlfiyya.lean (قواعدُ Qayd على الخلايا فوق آلة القانون)، والمولَّدُ خلاياه من القارئ وعلى كلمةٍ
      بـ«أل»، وخلايا شواهد الأبيات من القارئ.
  ٥ص١١. ضابطُ الموصول المجمَّد (tahaqquq/test_mawsul.py؛ القطر س137–143 والألفية س146–157): مثلُ ٥ص على Jisr/Mawsul.lean
      وJisr/MawsulDabit.lean، بحقلين مسؤولين (الحكمُ، والدرجةُ لما متوقَّعُه «مقبول»)؛ والأسانيدُ والحالاتُ في أسطرها، وإعادةُ bina_cases.py
      للحالات، إن حضر المودَعان.
  ٥ص٩. ضابطُ أسماء الإشارة المجمَّد (tahaqquq/test_ishara.py؛ القطر س132–135 والألفية س137–144): مثلُ ٥ص على Jisr/Ishara.lean
      وJisr/IsharaDabit.lean؛ والأسانيدُ والحالاتُ في أسطرها إن حضر المودَعان.
  ٥ص١٣. ضابطُ الخبر المجمَّد (tahaqquq/test_khabar.py؛ القطر س157–162 والألفية س177–188): مثلُ ٥ص على Jisr/Khabar.lean
      وJisr/KhabarDabit.lean، بحقلين مسؤولين (الحكمُ، والدرجةُ لما متوقَّعُه «مقبول»)؛ والأسانيدُ والحالاتُ في أسطرها، وإعادةُ bina_cases.py
      للحالات من المصدرين، إن حضر المودَعان.
  ٥ص١٠. ضابطُ الضمير المجمَّد (tahaqquq/test_damir.py؛ القطر س124–128 والألفية س105–119): مثلُ ٥ص على Jisr/Damir.lean
      وJisr/DamirDabit.lean، بحقلين يعدّهما البنّاء (الحكمُ، والدرجةُ لما متوقَّعُه «مقبول»؛ والمواصفةُ لا تجعل الدرجةَ مسؤولةً إلّا وحكمُ المحرّك
      «مقبول» أيضًا)؛ والأسانيدُ والحالاتُ في أسطرها إن حضر المودَعان.
  ٥ت٢. تحصيلُ النصّ ومحاذاتُه (tahaqquq/test_tahsil.py؛ Dal/Tahsil.lean والأداة tahsil): على عرّافٍ مستقلٍّ كتبه مؤلّفٌ لم يقرأ إلّا المواصفة
      (tahaqquq/tahsil/) — بصماتُ المواصفة والعرّاف وحالاته، وحالاتُ الحدود المشتقّةُ باليد، و7000 نصٍّ عشوائيّ، وحكمُ الفاحص على شهادة كلّ
      مقطع، وخلايا القارئ (`qari --khalaya`) على الكلمات المرخَّصة، وأسماءُ الأحكام في المواصفة، دائمًا.
  ٥ت٩. الموصولاتُ مع لامٍ مشدَّدة (tahaqquq/test_al_lam.py؛ `lamBaad` في Dal/Tahsil.lean، #118): المقطعُ الأوّل من 23 حالةً مجمَّدةً على `silsila`؛ وكان
      في IKHTIBARAT_TAFRAT وحده بعد #118، فيردّه test_bawwaba (test_sweep_list_matches_gate_tests) على main (f0bbf07).
  ٥ت٧. سلسلةُ الشهادات (tahaqquq/test_silsila.py؛ Nizam/Silsila.lean والأداة silsila): حكمُ الفاحص على شهادة الجملة ومخرجُها وبدائلُها (مطابَقةٌ على مخرجٍ رآه البنّاء في أكثرها)
      والناقصُ باسم كلمته ومقطعه أو إطاره، وموانعُ الإطار بأحوالها الثلاث، والمواضعُ، واتّساقُ حكم الجملة بـ`qari --itar` وحكمِ الإطار بحكمه بصفّ الستّة،
      والأسانيدُ والربط، دائمًا.
  ٥ت٨. أثرُ العُقَد (tahaqquq/test_athar.py؛ Nizam/Athar.lean والأداة athar): صفوفُ جدول العوامل من صورٍ مشكولةٍ باليد لكلّ صفٍّ ذي صورة، وحكمُ
      الجملة قبل المعجم وبعده والقوّةُ والدعوى والمنطوقُ والقيدُ وعقدةُ المفهوم (حارسُ تراجعٍ على مخرجٍ رآه البنّاء)، واتّساقُ حكمها قبل المعجم
      بـ`silsila` وما بعده بما قبله، واتّساقُ حقول المخرج على ما تقوله المبرهنات (القيدُ ودورُه، والدعوى والإسناد، وشروطُ الخبر)، دائمًا.
  ٥ت١٠. مديرُ الوكلاء (tahaqquq/test_mudir.py؛ Nizam/Mudir.lean والأداة mudir): قرارُ البرومبت بقسمة الطلب على مقام القناة (المجهولُ لا يأمر،
      والنظيرُ لا يقترح، والمحظورُ مرفوضٌ من المالك)، وخطّةُ الوكلاء، والنتيجةُ الجامعة، والمتعلّمُ لا يمسّ mudaat/ ولا mawsua/، والإيصالُ يطابق
      إعادةَ التشغيل ويرفض المغيَّر (حارسُ تراجعٍ على مخرجٍ رآه البنّاء؛ بنيةٌ لا ضابطَ مجمَّد لها)، دائمًا.
  ٥ت١١. تجربةُ الجواب (tahaqquq/test_sual.py؛ tahaqquq/dawabit/sual/): بصماتُ التجميد والمحوِّل، وشروطُ الحالات الشكليّة من المواصفة، وأعدادُ
      natija_1.json وأصنافُها تُعاد من نتائجها بقواعد المواصفة، والمحوِّلُ على مخرجٍ مكتوبٍ باليد بصيغة جدولها (حارسٌ كتبه البنّاء)، دائمًا.
  ٥ت١٢. جلبُ المودَعات (tahaqquq/test_jalb.py؛ mudaat/jalb.py وscripts/bina_jadawil_rabt.py): لا يدخل المجلّدَ ملفٌّ إلّا ببصمته المختومة،
      والمخالفُ والغائبُ والمرشَّحُ بأسمائها، وجدولا الجنس والمثال يُبنيان ببصمتيهما المختومتين، والسجلُّ لا يتغيّر؛ بلا شبكة، دائمًا.
  ٥ت١٣. A116 المستورد (tahaqquq/test_a116.py؛ Saleh1967/Alghanem formal/a116 بإيداعه 9d8fa03): الجداولُ الأربعةُ والثلاثون في jadawil/a116
      وملفّا البيانات = مُخرَجُ a116-jadwal من Lean المبنيّ في Mashru بايتًا (مطابَق)، دائمًا.
  ٥ت١٤. محرّكُ المصفوفات المعرفيّة (tahaqquq/test_tafkir.py؛ Aql/TafkirMuharrik.lean والأداة tafkir): أسطرُ لقطات العرض الأربع وسطرُ الأسرار =
      مخرجُ ملفّ المالك نفسِه (`knowledge_matrix_engine.py --demo`، نسختُه المثبّتة ببصمتها) محوَّلًا (مطابَقٌ على الشاهد)، دائمًا.
  ٥ت١٧. محاكاةُ قواعد العمليّة العقليّة (tahaqquq/test_muhakat.py؛ Aql/Muhakat.lean والمرآة scripts/muhakat_dayn.py): جدولُ السقوف من Lean (#eval) =
      توقّعٌ يدويّ من نصوص التفكير وج3 = المرآة، دائمًا؛ وآيةُ الدَّين (البقرة 282) على المودَعات المختومة إن حضرت: الجملُ والكلماتُ، والوجودُ قطعيٌّ
      حقيقة، والحكمُ بالمدح والذمّ خارجَ النطاق، ولا معنى قطعيّ، والدوافعُ الأربعة مخرجٌ واحد (INV-01)، وأسطرُ الشواهد عناوينُ موادّها، والملخّصُ = natija_1.json.
  ٥ت١٨. الذاكرةُ الدنيا (tahaqquq/test_dhakira.py؛ Nizam/Kifaya.lean §٦ والأداة dhakira): مستوياتُ التنقية وأعدادُها لصيغة «فَتَحَ» = ما سجّله
      نبت ٨ (results/minimal.json، مطابَقٌ على الشاهد)، وثلاثُ صيغٍ باليد، وعلى 135 صيغةً بمفتاحٍ إلى ثلاثة = جدولُ الأزواج بالبحث عرضًا
      (أوّلُ افتراقٍ لكلّ زوج، وعددُ المستويات، والأعداد)، والمعيبُ بخروج 2 وباسم سبب ردّه، دائمًا.
  ٥ت١٩. الجبرُ التدريجيُّ المرخَّص على طبقات SLGE (tahaqquq/test_jabr.py؛ Nizam/JabrTadriji.lean والأداة jabr): أسطرُ `jabr --khalaya`
      على تسع جملٍ (الخانة، والمقطع، والكلمة، والجملة؛ والخانةُ والمقطعُ ثابتا الحكم فيما قطّعه القارئ) و`jabr --lasq` على خمسة
      مُدخَلات، وثمانيةُ استعمالٍ خاطئ يخرج 2 بلا مخرج = حارسُ تراجعٍ على مخرجٍ رآه البنّاء، توقّعاتُه باليد، دائمًا.
  ٥ت٢٠. مصفوفةُ هانكل المرخَّصة (tahaqquq/test_hankel.py؛ Nizam/Hankel.lean والأداة hankel و`scripts/hankel.py`): أعدادُ المبلوغ 55 و54 و83،
      وقبولُ كلماتٍ وأصنافُها باليد، والاستعمالُ الخاطئ، ومقابلةُ أربعة صناديق بالقانون (مرآةُ القانون «مطابق»، وبلا تجاور «مخالف» بدمج،
      وبزيادة قيدٍ «مخالف» بفصل، والممتنعُ «لا حكم») وكلُّ شاهدٍ يُعاد سؤالُه، والجدولُ المودَع مخرجُ المولِّد = حارسُ تراجعٍ على مخرجٍ رآه
      البنّاء، توقّعاتُه باليد، دائمًا.
  ٥ت٢١. ربطُ المفرد بالمفرد وتركيبُ الجملة من الخانات (tahaqquq/test_rabt_mufradat.py؛ Jisr/RabtMufradat.lean وNizam/TarkibKhalaya.lean والأداة rawabit):
      أحكامُ الروابط الأربعةَ عشرَ والتركيب والجملة على قيمٍ مُدخَلة بتوقّعٍ يدويّ من قواعد الإعراب؛ وجملٌ مشكولة بخلايا `qari --khalaya`: التحليلُ المتوقَّع
      بين الجمل المُخرَجة، أو لا جملة؛ والاستعمالُ الخاطئ.
      والوصلُ بقراءة الجملة بالعوامل (`rawabit tahlil`، Nizam/WaslRawabit.lean) بتوقّعٍ من النحو كُتب بعد رؤية المخرج، ووضعُ الدفعة `rawabit dufa`.
  ٥ت٢٢. منفّذُ قياس الروابط على MASAQ (tahaqquq/test_qiyas_rawabit.py؛ tahaqquq/qiyas_rawabit.py، والتسجيلُ hawkama/tasjil_qiyas_rawabit.md):
      على بياناتٍ مصنوعة بلا مودَع ولا قارئ: تصنيفُ الذهب والكلمةُ البسيطة وقراءةُ المخرج، وأعدادُ ق0–ق5 باليد، وحارسُ الإخراج.
  ٥ت٢٣. البتّاتُ واكتمالُ NAND وعقدُ التمثيل والإيصال (tahaqquq/test_bitat.py؛ Nizam/Bitat.lean وNizam/Nand.lean وNizam/AqdTamthil.lean وNizam/Iisal.lean
      والأداة bitat؛ مواصفةُ المالك slge.a116-formal/1.0، 2026-12-10): الخليّةُ بتّاتٍ والعددُ والفكّ = صيغةُ المواصفة بحسابٍ في بايثون؛
      وتعبيرا NAND بالمترجمين (Shannon حتى عرض 8، وDNF حتى عرض 3) وحارسُ الخليّة يقيّمها الاختبارُ في بايثون فتطابق الجدول، وما فوق ذلك
      (DNF بعرض 4، وShannon بعرض 12) يطابقه بتقييم Lean وحده؛ وعددُ عُقَد Shannon ‎4·2^k − 4‎ (نصُّ المواصفة)،
      وعددُ DNF باليد من تعريفه على عرض 0 و1 وحدهما؛ ومثالا البرنامج بالأسباب والإيصال المبنيّان في الأداة محسوبان باليد، دائمًا.
      (كان ٥ت١٩ في الفرع، وصار ٥ت٢٣ عند دمج main فيه لأنّ ٥ت١٨ و٥ت١٩ أخذهما #152 و#153؛ واختبارُ الميزان الصرفيّ في #148 يأخذ ٥ت٢٤.)
  ٥ت٢٤. الميزانُ الصرفيّ (tahaqquq/test_mizan.py؛ Madlul/MizanSarfi.lean والأداة mizan): جداولُ Lean الثلاثة = جداولُ منسوخةٌ باليد، ومخرجُ mizan =
      حسابٌ منها (مرآة)، والمرفقُ مختومٌ ببصمته، واقتباساتُ الرأس ونقولُه من Madlul/Shabaka.lean في الملفّين، والرقمُ بين قوسين الذي يلي مباشرةً
      في Lean اقتباسًا من NUQUL = مداه هناك، دائمًا؛ والأسطرُ واقتباساتُ الرأس وادّعاءاتُ الغياب على المودَعات إن حضرت، ومدى كلّ نقلٍ عابرٍ لسطرين
      أدنى ما يحويه، وحدّا صفوف asanid وlazimKitab عند أوّل السطر (قبله «|» أو قوسان آخرَ السطر الذي قبله فيهما «باب») وآخره.
      (كان ٥ت١٨ في الفرع، وصار ٥ت٢٤ عند دمج main فيه لأنّ ٥ت١٨ أخذها #152 و٥ت٢٣ أخذها #149.)
  ٥ت٢٥. مستخرِجُ تشغيل C2 (tahaqquq/test_c2.py؛ scripts/istikhraj_c2.py): مُثُلٌ مصنوعةٌ بمواصفةٍ مبدَّلة بـ--mawasafa (48 سجلًّا) — سليمٌ وأربعةُ
      أعطابٍ كلٌّ باسمه (هدفٌ يخالف المرجع، خطوةٌ مجموعُها ≠ lm + aux، failed_field ليس أوّلَ المختلف، بوّابةٌ ناجحة بتقييمٍ جزئيّ)، ومفتاحٌ
      مجهولٌ يُردّ، والثوابتُ الحقيقيّة بلا --mawasafa؛ والمرجعُ المستقلّ على الذرّة 32 حالةً باليد؛ وبالمودَع (JAIS_SLGE3_C0.ipynb في MUDAA_DIR)
      فكُّ dev.jsonl 32 صفًّا وإعادةُ عدّ C0 على تنبّؤاتٍ مصنوعةٍ من ذهبه. (الرقمُ ٥ت٢٥ في هذا الفرع من main بعد #148؛ وتأخذه طلباتٌ مفتوحةٌ
      أخرى (#157، #158، #160)، فيُعاد ترقيمُه عند دمج main فيه.)
  ٥ت٢٨. هدفُ التعلّم هو الحساب (tahaqquq/test_hadaf.py؛ scripts/hadaf_taallum.py وNizam/HadafTaallum.lean والأداة bitat: lazim وkamil3؛ قولُ المالك
      2026-12-27، 08:07 و08:21): المولِّدُ يقرأ jadawil/law.json (بصمتُه حارس) ويُخرج الانتقالَ الواحد والثلاثيّاتِ والكلماتِ بمسارها وجبرَ K3؛ والاختبارُ
      يقرأ الجدولَ ثانيةً مستقلًّا، وأعدادُه من Lean (20,430 من wilada_awwal) ومن wasl_khatwa باليد، وشواهدُ ضرورة البتّات التي تطبعها bitat lazim
      تُحقَّق على الجدول المقروء هنا، وkamil3 من Lean = صفوفُ المولِّد على 22 ثلاثيًّا، دائمًا وبلا مودَع. (الرقمُ ٥ت٢٨ لأنّ ٥ت٢٥–٥ت٢٧ في #158–#160.)
  ٥ت٢٧. النقصُ Δ على سلسلة الوراثة (tahaqquq/test_naqs.py؛ Madlul/NaqsWiratha.lean والأداة `jabr --naqs`): مسارُ التعلّق الكامل وأصحابُ
      المقدّمات (malik) وΔ (naqs) وحكمُ دفتر nabt على شجرة القطعتين، والقطعُ في منتصف السلسلة والنافذةُ المحلّيّة والأفعالُ الأربعة، وسجلُّ Δ
      بصيغة JSON يُقرأ ويطابق أسطرَ المخرج، والاستعمالُ الخاطئ يخرج 2 بلا مخرج، دائمًا. توقّعاتُه أعدادُ مبرهنات الشاهد في Lean، وأسطرُه حارسُ
      تراجعٍ على مخرجٍ رآه البنّاء. (٥ت٢٧ باقيةٌ بعد دمج #157 و#158 و#159: أخذت ٥ت٢٥ و٥ت٢٦ و٥ت٣٣.)
  ٥ت٣٣. البرهانُ الجامع بالتركيب (tahaqquq/test_jami.py؛ Nizam/Jami.lean وDal/Thulathiyya.lean وDal/TahsilIktimal.lean وDal/WaqfJisr.lean
      وDal/JumlaMawdi.lean والأداة jabr --jami): على ثماني جملٍ اللا-متغيّرُ (Dal.JumlaMawdi.Sahih) محسوبًا من تعريفه على سطر SILSILA،
      والموضعُ وحكمُ الوقف بمرآة القانون (scripts/bina_hankel.py)، والخلايا والإطاراتُ كما يطبعهما qari (اتّساقٌ بين برنامجين)، والردُّ باسمه،
      وscripts/bina_thulathiyya.py --check يعيد Dal/ThulathiyyaShuhud.lean بايتًا، دائمًا.
  ٥ت٣٤. المعرفةُ المحسوبةُ المرخَّصة على كلّ ثنائيّ (tahaqquq/test_marifa.py؛ Nizam/MarifaMahsuba.lean والأداة marifa؛ قولُ المالك 2026-12-28، 19:12):
      صياغتان للقانون كتبهما البنّاءُ في بايثون (على المقاطع بلا حالات، ورمزًا رمزًا بحالات القانون مسمّاةً وأسبابه) تقابلان `fassir` على كلّ ثنائيٍّ إلى 11
      خانةً (والأحكامُ الثلاثةُ هناك بالأولى وحدها أيضًا) وعلى عشوائيٍّ إلى 140، و`mizan` إلى الطول 70، و`wallid` على الثنائيّات الـ2047 الأولى، وأصنافَ الخانات
      الـ574 والرموز الـ83؛ وscripts/bina_ala_bitat.py --check يعيد Nizam/AlaBitatJadwal.lean بايتًا، و--tarmiz أربعةُ أعدادٍ بأربعة ترميزات؛ وعدُّ
      scripts/marifa_mushaf.py على آيتين مصنوعتين؛ والمُدخَلُ الخاطئ يخرج 2 بلا مخرج، دائمًا وبلا مودَع.
  ٥ت٢٥. استخراجُ سجلّ baseline_v0 من دفتر Colab (tahaqquq/test_nabt65.py؛ scripts/istikhraj_nabt65.py): على دفترٍ مصنوعٍ بصورة الأصل
      (أصولٌ مضمَّنة، تشغيلان، كتلُ SLGE3_FILE بمخرجٍ مقطَّع) يخرج المستخرِجُ 0 والملفّاتُ بايتًا والشهودُ الأربعة صادقةٌ والمقاييسُ المعادةُ والعدُّ
      المتساهل باليد؛ وأربعةُ مداخلَ معيبة (بصمةٌ مزروعة، سطرُ RAW مخالف، sha256 في metrics مخالف، خليّةُ 7 بعددٍ مخالف) كلٌّ يُسمّى ويخرج 1، دائمًا؛
      والمودَعُ `JAIS_SLGE3_C0_baseline_v0.ipynb` إن حضر ببصمته المختومة: مخرجُ المستخرِج عليه = `tahaqquq/nabt65/istikhraj.json` بايتًا.
  ٥ت٢٦. المبنيُّ جبرًا (tahaqquq/test_mabni.py؛ Jisr/MabniJabr.lean والأداة `jabr --mabni`): أحكامُ تسعةٍ وعشرين مُدخَلًا بتوقّعاتٍ يدويّة من القطر
      والألفيّة كُتبت قبل التشغيل، وكلُّ علامةٍ في الحكم لها ادّعاءٌ مقبولٌ بسلسلته في المخرج، والمبرهناتُ الأربع (الموضعُ والسطحُ والتحقيقُ والمكتوبُ
      لا تغيّر الحكم) بنصّها، والاستعمالُ الخاطئ يخرج 2 بلا مخرج، دائمًا؛ والأسانيدُ (18 من القطر و11 من الألفيّة) في أسطرها إن حضر المودَعان.
  ٥ص١٤. ضابطُ «أثر العُقَد» المجمَّد (tahaqquq/test_athar_dabit.py؛ نطاقُ القوّة من الكتاب والمغني والقطر والألفية وج3، ونطاقُ القيد ج3 س1062–1106):
      مثلُ ٥ص، وبصمةُ الشفرة كلُّ ملفٍّ فيه ثابتٌ يبلغه حسابُ natijaHala (SHIFRA، ويحسبها Lean من البيئة المبنيّة فتُقارَن بها)، بحقلٍ مسؤولٍ في
      كلّ حالة (القوّة أو القيد)، دائمًا؛
      والسندُ في أسطره وفاحصُ المؤلّف إن حضرت المودَعات.
  ٥ص١٥. ضابطُ «قراءة الجملة بالعوامل» المجمَّد والسلسلةُ فوقه (tahaqquq/test_tahlil.py؛ القطر في المجال المعلن في wasf.md): مثلُ ٥ص على
      Jisr/Tahlil.lean؛ والأداتان tarkib وrabt (Nizam/Rabt.lean) على جملٍ بتوقّعٍ يدويّ لحكمها وقراءتها، ولعامل الوحدة وحالتها والإسناد وقوّة الجملة
      والإحالة والمفهوم؛ والدلالةُ على جدول لزومٍ مصنوع (اتّساقٌ لا توقّعٌ مستقلّ)، دائمًا؛ والسندُ في أسطره وفاحصُ المؤلّف إن حضر القطر.
  ٥ص١٦. ضابطُ «الحمل من الجنس» المجمَّد (tahaqquq/test_haml_jins.py؛ أقوالُ المالك في masdar.md): مثلُ ٥ص على Jisr/QabiliyyaJins.lean.
  ٥ص١٧. ضابطُ «نواة التوليد» المجمَّد (tahaqquq/test_tawlid.py؛ أقوالُ المالك المرقَّمة نواةً في masdar.md): مثلُ ٥ص على Madlul/Nawat.lean
      وJisr/Tawlid.lean؛ وصفُّ النواة المرشَّح في rabt.
  ٥ت٣. هيكلُ الإنتروبيا (tahaqquq/test_intrubiya.py؛ Jisr/Intrubiya.lean وJisr/IntrubiyaShahada.lean وscripts/intrubiya.py): تعدادٌ صريحٌ لكلمات
      الطول 3 وتجميعٌ حتى 4 يساويان أعدادَ lawCount المنسوخة من Lean، والشهادةُ المولَّدة بالبايت ومتباينتاها بأعدادٍ صحيحة، والمقدِّراتُ على
      توزيعاتٍ باليد، والنقلُ بالجسر قبل الآلة، وجدولُ nabtBridge، والتحصيلُ على كلماتٍ خلاياها باليد، دائمًا؛ وعلى المودَع إن حضر في MUDAA_DIR.
  ٥ت٤. القياسُ المسجَّل لهيكل الإنتروبيا (tahaqquq/test_qiyas_intrubiya.py؛ scripts/qiyas_intrubiya.py وhawkama/tasjil_qiyas_intrubiya.md): الشطرُ
      المحجوب وبصمتُه، وحقولُ البصمات في الوثيقة، والمقاديرُ على كلماتٍ باليد، وحكمُ الفروض حول حدودها؛ والنتيجةُ إن أُودعت تحمل بصماتِ التسجيل.
  ٥ت٥. تدقيقُ مكتبة Nabt المنقولة إلى Mashru (tahaqquq/test_nabt_tadqiq.py؛ AuditNabt.lean): قائمتُها 1592 مبرهنةً مبنيّة، ومسلّماتُ كلِّ تصريحٍ
      تحت Nabt. من الثلاث.
  ٥ت٦. سبقُ التجميد مقيسًا من التاريخ (tahaqquq/test_sabq_tajmid.py؛ tahaqquq/sabq_tajmid.py): لكلّ ضابطٍ مجمَّد إيداعُ الحالات سلفٌ صارمٌ لإيداع
      الشفرة (إلّا الملفَّ الموروث: قبل التجميد بلا تغيّرٍ إليه وبصمتُه المسجَّلة بايتاتُه، ومع شفرةٍ بعده)، وهي سلفٌ للنتيجة الأولى، وبصمةُ الحالات
      واحدةٌ عند التجميد وفي النتيجة والآن؛ وفي صيغة «تجربة الجواب» (الشفرةُ قبل الحالات) التزامُ المحرّك والمحوِّلُ سلفان صارمان للتجميد
      وبصمةُ المحوِّل واحدة؛ على مستودعاتٍ مصنوعة دائمًا، وعلى المستودع إن لم يكن ضحلًا.
  ٥خ. تمامُ التدقيق (tahaqquq/test_tadqiq_tamm.py؛ 2026-10-26؛ مقترحُ البنّاء بأمر المالك العامّ، يسري بعد دمج طلبه): كلُّ مبرهنةٍ عامّةٍ
      في وحدات المشروع (SLGE وDal وMadlul وJisr وAql وNizam وFaahis وQari؛ تصريحٌ تسبق اسمَه في سطره theorem أو lemma) لها `#print axioms`
      في Audit.lean خارج التعليقات — من ملفّات `.ilean` التي يكتبها lake build؛ فالبند ٣ يعدّ ما في Audit.lean، وهذا يمنع أن تُبنى مبرهنةٌ
      ولا تُدقَّق.
  ٥خ٢. الحسابُ الصنفيّ (tahaqquq/test_hisab.py؛ 2026-11-01؛ قولُ المالك، لفظُه ووقتُه 17:56 من ملخّص الجلسة: «… يجب ان تجعل كل المشروع لا يعمل الا وفق هذا الحساب …»، وقراءتُه قراءةُ البنّاء
      تنتظر إمضاءه؛ والقاعدةُ وفحصُها مقترحُ البنّاء، يسري بعد دمج طلبه؛ hawkama/الحساب_الصنفي.md): على بيئة Lean نفسِها لا يعود الجدولُ
      المحذوف بأسمائه الثلاثة (row، tab، tab_eq)، ولكلّ تعريفٍ نوعُه SLGE.Machine حسابٌ صنفيّ
      (SLGE.Hisab)، وكلُّ مبرهنةٍ في قضيّتها عددُ درجةٍ لآلةٍ بأرقامٍ حرفيّة يبلغ برهانُها Hisab.lev_eq أو Hisab.C_eq؛ وعلى مرآة بايثون
      (tahaqquq/hisab_sinfi.py) كلُّ عددٍ في قضايا المالك يساوي الاستنفادَ على المرآة والعدَّ على صفوف الأصناف المقروءة من Lean.
  ٥خ٣. الوراثةُ الصنفيّة للملفّات (tahaqquq/test_wiratha.py؛ 2026-11-01؛ قولُ المالك 19:11 «… كل module يجب ان يكون بالترخيص الجبري المتدرج …»
      واختيارُه «كلُّ ملفّ Lean في المشروع»؛ مقترحُ البنّاء يسري بعد دمج طلبه؛ hawkama/الوراثة_الصنفية.md): Nizam/WahdatJadwal.lean مخرجُ
      scripts/bina_wahdat.py بايتًا، وملفّاتُه وحداتُ الحزمة في lakefile.toml، ومحلّلُ رؤوس Lean نفسُه على كلّ ملفٍّ يطابق استيرادَه، والحساباتُ الصنفيّة في كلّ وحدةٍ على البيئة هي
      jinatKhassa لها؛ والتدرّجُ والترخيصُ والوراثة مبرهنةٌ على هذا الجدول في Nizam/Wiratha.lean، والترخيصُ يصدق على كلّ
      جدولِ استيرادٍ بلا دَور.
  ٥ت١٦. NTP على المخصّص (tahaqquq/test_ntp_mukhassas.py؛ Madlul/NTP/Mukhassas.lean؛ أمرُ المالك 2026-11-21، 13:57): «شبكة NTP من المخصص»
      مختومةٌ وفي jalb.py مولِّدُها؛ وأسطرُ شاهد Lean أسطرٌ في الجدول ونصوصُها في المخصّص عند إزاحاتها؛ و«صنّف» في mudir يطابق قراءةَ بايثون
      للجدول على شاهدَين وعيّنة؛ وبلا مودَعٍ «مودَعٌ غائب».
  ٥ت١٥. SIM-AQL (tahaqquq/test_sim_aql.py؛ Aql/SimAql.lean؛ أمرُ المالك 2026-11-22، 17:14): «التفكير — نصّ المكتبة الشاملة» مختومٌ ويُجلب؛
      ونقولُ رأس SimAql.lean في أسطرها من tafkir.txt وa2.txt بنصّها؛ وسطرُ SIM-AQL في «صنّف» من mudir.
  ٥خ٤. التوظيف (tahaqquq/test_tawzif.py؛ scripts/bina_tawzif.py؛ أمرُ المالك 2026-11-21، 13:57 «لا اريد ان تبقي اي مختوم او مودع او جدول او lean
      خارج التوظيف مطلقا»): tahaqquq/tawzif.json مخرجُ المولِّد بايتًا — لكلّ وحدةٍ من مكتبات lakefile.toml التنفيذيّاتُ التي تبلغها بسلسلة import، ولكلّ
      مودَعٍ الكودُ الذي يذكر ملفَّه وهل يُجلب على CI؛ والسقّاطة: ما ليس موظَّفًا الآن في قوائم tahaqquq/tawzif_asas.json بالاسم، فلا يدخل جديدٌ خارج التوظيف.
  ٥غ. سرعة الفاحص (tahaqquq/test_sura.py؛ س1، 2026-10-24): مضاعفةُ مخزنٍ مولَّد لا تزيد زمنَ المعالج على ثلاثة أضعاف، للفحص وللسؤال —
      يمنع البحثَ الخطّيّ في الأصول أو القوانين (التربيعيّ)، ولا يثبت الخطّيّة. وهو آخرُ IKHTIBARAT_TAFRAT.
  ٦. كلّ طفرة في tafrat.json تُقتل: تُفشل البناء بخطأ Lean في ملفٍّ وسطر (`KHATA_BINA`) أو تُفشل اختبارًا برمزٍ موجب. طفرة تعيش = اختبارٌ مرآة.
     وخروجُ البناء بغير صفرٍ بلا خطأٍ مسمّى (قتلُ المعالج لنفاد الذاكرة؛ وكذلك خطأُ استيرادٍ أو ملفٍّ مفقود بلا سطر — لا طفرةَ اليوم تمسّ
     `import` أو lakefile) أو اختبارٌ قُتل بإشارة: «غيرُ محسومة»، تفشل بها البوّابة باسمها. وحدُّه: اختبارٌ رمزُه موجبٌ قتلٌ ولو كان سببُه
     نفادَ ذاكرةٍ في عمليّةٍ تابعة له أو MemoryError (لا يُشترط سطرُ FAIL/ERROR).
التشغيل: python3 -I tahaqquq/bawwaba.py [--bila-tafrat | --tafrat-faqat] [--qism i/n]
  --bila-tafrat: البنودُ ١–٥ وحدها. --tafrat-faqat: البناءُ ثمّ البند ٦ وحده. --qism i/n: البند ٦ على القسم i من n من tafrat.json
  (ما رتبتُه k وk % n = i − 1). وعلى CI تُجري وظيفةُ «bawwaba» البنودَ ١–٥، وستُّ وظائف «tafrat» البندَ ٦ بأقسامه.
"""
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
MAJALLAT_MAHZURAT = ("A116", "Nabt", "SLGE", "Dal", "Madlul", "Jisr", "Aql", "Nizam", "Faahis", "Qari")
# القتلُ بالبناء يُثبته خطأُ Lean في ملفٍّ وسطر؛ وخروجُ lake بغير صفرٍ بلا هذا (قتلُ المعالج لنفاد الذاكرة يُخرجه هكذا) حالٌ ثالثة: لا قتلٌ
# ولا حياة. وكذلك اختبارٌ قُتل بإشارة (رمزٌ سالب). قاعدةٌ واحدة يقرؤها tafrat_juz.py أيضًا.
KHATA_BINA = r"^error: (\S+?):\d+"


def ghayr_mahsum_bina(code, out):
    """سببُ كون خروج `lake build` غيرَ محسوم، أو None: غيرُ صفريّ بلا خطأٍ في ملفٍّ وسطر."""
    if code != 0 and not re.search(KHATA_BINA, out, re.M):
        return f"lake build خرج {code} بلا خطأٍ في ملفٍّ مسمّى"
    return None


def ghayr_mahsum_ikhtibar(x, code):
    """سببُ كون خروج اختبارٍ غيرَ محسوم، أو None: قُتل بإشارة."""
    if code < 0:
        return f"{x} قُتل بالإشارة {-code}"
    return None


# اختباراتُ البند ٦ بترتيبها بعد lake build: قائمةٌ واحدة يقرؤها tafrat_juz.py أيضًا، فلا تفترق الأداتان.
IKHTIBARAT_TAFRAT = (
    "tahaqquq/test_bawwaba.py",
    # مبكّرًا: ثانيةٌ واحدة، ولا يبلغه إلّا Aql/Tafkir*.lean، فلا يغيّر قاتلَ طفرةٍ قبله.
    "tahaqquq/test_tafkir.py",
    # مبكّرًا كذلك: أقلُّ من ثانية، ولا يبلغه إلّا Nizam/Jada.lean وNizam/Kifaya.lean وQari/Dhakira.lean (لا يستوردها غيرُ Audit.lean وبعضُها بعضًا)، فلا يغيّر قاتلَ طفرةٍ قبله.
    "tahaqquq/test_dhakira.py",
    "mawsua/test_mawsua.py",
    "mudaat/test_idaa.py",
    "tahaqquq/test_qari.py",
    "tahaqquq/test_awamil.py",
    "tahaqquq/test_aqsam.py",
    "tahaqquq/test_ajnas.py",
    "tahaqquq/test_jamad.py",
    "tahaqquq/test_shabaka.py",
    "tahaqquq/test_hawass.py",
    "tahaqquq/test_awwaliyyat.py",
    "tahaqquq/test_azmina.py",
    "tahaqquq/test_makan.py",
    "tahaqquq/test_mirsat.py",
    "tahaqquq/test_isnad.py",
    "tahaqquq/test_jisrdal.py",
    "tahaqquq/test_nisab_asnaf.py",
    "tahaqquq/test_luzum.py",
    "tahaqquq/test_fard116.py",
    "tahaqquq/test_atlas.py",
    "tahaqquq/test_hawadith.py",
    "tahaqquq/test_qiyas_d.py",
    "tahaqquq/test_qawaid.py",
    "tahaqquq/test_waqi.py",
    "tahaqquq/test_nabt_bridge.py",
    "tahaqquq/test_jaza.py",
    "tahaqquq/test_nafy.py",
    "tahaqquq/test_fa.py",
    "tahaqquq/test_majari.py",
    "tahaqquq/test_waqf.py",
    "tahaqquq/test_jaza2.py",
    "tahaqquq/test_nass.py",
    "tahaqquq/test_sakk.py",
    "tahaqquq/test_abniya.py",
    # قبل تمام التدقيق: طفرةٌ تزيد مبرهنةً عامّةً في ملفّ المقارنة (P1203) يقتلها فحصُها في test_ibdal.py لا غيابُ سطرها في Audit.lean.
    "tahaqquq/test_ibdal.py",
    "tahaqquq/test_mawsul.py",
    "tahaqquq/test_ishara.py",
    "tahaqquq/test_khabar.py",
    "tahaqquq/test_damir.py",
    "tahaqquq/test_tadqiq_tamm.py",
    "tahaqquq/test_tasis.py",
    "tahaqquq/test_tawatur.py",
    "tahaqquq/test_qisma.py",
    "tahaqquq/test_tahsil.py",
    "tahaqquq/test_al_lam.py",
    "tahaqquq/test_silsila.py",
    "tahaqquq/test_athar.py",
    "tahaqquq/test_athar_dabit.py",
    "tahaqquq/test_tahlil.py",
    "tahaqquq/test_haml_jins.py",
    "tahaqquq/test_tawlid.py",
    "tahaqquq/test_intrubiya.py",
    "tahaqquq/test_qiyas_intrubiya.py",
    "tahaqquq/test_nabt_tadqiq.py",
    "tahaqquq/test_sabq_tajmid.py",
    "tahaqquq/test_mudir.py",
    "tahaqquq/test_ntp_mukhassas.py",
    "tahaqquq/test_sim_aql.py",
    "tahaqquq/test_sual.py",
    "tahaqquq/test_jalb.py",
    "tahaqquq/test_a116.py",
    "tahaqquq/test_tawzif.py",
    "tahaqquq/test_muhakat.py",
    "tahaqquq/test_jabr.py",
    "tahaqquq/test_hankel.py",
    "tahaqquq/test_rabt_mufradat.py",
    "tahaqquq/test_qiyas_rawabit.py",
    # مبكّرًا كذلك: ثانيةٌ واحدة. يبلغ ما يستورده Qari/Bitat: Nizam/Bitat وNand وAqdTamthil وIisal، وDal/Khaliya وDal/Adad وDal/Tamthil،
    # وAql/Mawsua وAql/Qaida، وA116/AmaliyyaHafiza وما تحتها؛ وطفراتُ تلك الملفّات القائمةُ قبله شُغّلت معه بـtafrat_juz.py، وقاتلُها في CLAUDE.md
    # (بندُ «البتّاتُ واكتمالُ NAND وعقدُ التمثيل والإيصال»).
    "tahaqquq/test_bitat.py",
    # مبكّرًا: ثلاثُ ثوانٍ. يقرأ jadawil/law.json وNabt/Law.lean (نصًّا) وDal/WiladaJadhr.lean (نصًّا) ويشغّل scripts/hadaf_taallum.py وbitat
    # (lazim، kamil3: Nizam/HadafTaallum وSLGE/Law وDal/WiladaJadhr). طفراتُ SLGE/Law وDal/WiladaJadhr القائمة يقتلها البناءُ قبله.
    "tahaqquq/test_hadaf.py",
    # مبكّرًا: ثانيةٌ واحدة. يقرأ Madlul/MizanSarfi.lean وMadlul/Shabaka.lean (نصًّا) وAudit.lean وقيدَ المرفق في mudaat/sijill.json، ويشغّل
    # mizan (MizanSarfi وShabaka وQari/Mizan.lean)؛ وطفراتُ Shabaka القائمة (P93–P95) لا تغيّر مخرجَ mizan ولا نصًّا يقرؤه، فلا يتغيّر قاتلُها.
    "tahaqquq/test_mizan.py",
    # مبكّرًا: ثوانٍ. يشغّل scripts/istikhraj_c2.py على مُثُلٍ مصنوعة بلا Lean ولا مودَع (والمودَعُ إن حضر لقسم C0 وحده).
    "tahaqquq/test_c2.py",
    # قبل الأخيرَين: يستورد وحدات المشروع كلَّها في Lean إلّا جذورَ التنفيذيّات السبعةَ عشرَ، فلا يجري إلّا على ما نجا ممّا قبله.
    # مبكّرًا: ثوانٍ معدودة. يشغّل jabr --naqs (Madlul/NaqsWiratha.lean وQari/Jabr.lean) ويقرأ lakefile.toml.
    "tahaqquq/test_naqs.py",
    # ثانيةٌ واحدة. يشغّل jabr --jami (Qari/Jabr.lean: Nizam/Jami وما يستورده) وqari، وscripts/bina_thulathiyya.py على مرآة
    # scripts/bina_hankel.py؛ فطفراتُ المرآة (bina_hankel.py) القائمةُ يقتلها test_hankel.py قبله كما كان.
    "tahaqquq/test_jami.py",
    # مبكّرًا: ثوانٍ. يشغّل scripts/istikhraj_nabt65.py على دفاترَ مصنوعة، ولا يستورد من Lean شيئًا.
    "tahaqquq/test_nabt65.py",
    # مبكّرًا: ثانيةٌ واحدة. يشغّل jabr (Jisr/MabniJabr وNizam/JabrTadriji وJisr/MajariKalim وAql/Qaida وNizam/Phi وما تحتها) ويقرأ
    # Jisr/MabniJabr.lean نصًّا ولakefile.toml؛ وطفراتُ تلك الملفّات القائمة لا تمسّ ما يقرؤه (طفراتُ MajariKalim على jawab والأسانيد لا على mabni).
    "tahaqquq/test_mabni.py",
    # أربعُ ثوانٍ. يشغّل marifa (Nizam/MarifaMahsuba وما يستورده) وscripts/bina_ala_bitat.py على مرآة scripts/bina_hankel.py؛ وطفراتُ القانون
    # القائمةُ (SLGE/Law) يقتلها البناءُ قبله، وطفراتُ المرآة يقتلها test_hankel.py قبله كما كان.
    "tahaqquq/test_marifa.py",
    # قبل الأخيرَين: يستورد وحدات المشروع كلَّها في Lean إلّا جذورَ التنفيذيّات العشرين، فلا يجري إلّا على ما نجا ممّا قبله.
    "tahaqquq/test_wiratha.py",
    # قبل الأخير: يستورد وحدات المشروع كلَّها في Lean، فلا يجري إلّا على ما نجا ممّا قبله.
    "tahaqquq/test_hisab.py",
    # آخرُها عمدًا: نموُّ الزمن (س1) لا يقتل إلّا طفرةً لا تغيّر الدلالة (P466، P467)، فلا يجري إلّا على ما نجا ممّا قبله.
    "tahaqquq/test_sura.py",
)


def run(cmd, cwd=ROOT, timeout=1800):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=timeout)
    return p.returncode, p.stdout + p.stderr


def strip_comments(src):
    """يحذف تعليقات Lean ويُبقي ما سواها. التعليقُ الكتليّ متداخل (`/- … /- … -/ … -/`)، و`/-` و`--` داخل سلسلةٍ نصّيّة
    ("…") ليسا تعليقًا؛ فالسلسلةُ تبقى بحروفها. كانت الصيغةُ السابقة (تعبيران نمطيّان) تقطع المتداخلَ عند أوّل `-/`،
    وتبدأ تعليقًا من `"/-"` في سلسلة فتبتلع ما بعدها حتّى أوّل `-/` — ومنه `sorry` في البند ٢."""
    out, i, n, umq = [], 0, len(src), 0
    while i < n:
        if umq:
            if src.startswith("/-", i):
                umq += 1; i += 2
            elif src.startswith("-/", i):
                umq -= 1; i += 2
            else:
                if src[i] == "\n":
                    out.append("\n")
                i += 1
            continue
        c = src[i]
        if c == '"':
            j = i + 1
            while j < n and src[j] != '"' and src[j] != "\n":
                j += 2 if src[j] == "\\" else 1
            out.append(src[i:j + 1]); i = j + 1
        elif src.startswith("/-", i):
            umq = 1; i += 2
        elif src.startswith("--", i):
            while i < n and src[i] != "\n":
                i += 1
        else:
            out.append(c); i += 1
    return "".join(out)


def load_baseline(path):
    with open(path, encoding="utf-8") as f:
        base = json.load(f)
    if (not isinstance(base, dict)
            or type(base.get("mubarhanat")) is not int
            or base["mubarhanat"] < 0):
        raise ValueError("mubarhanat يجب أن يكون عددًا صحيحًا غير سالب")
    return base["mubarhanat"]


def git(*args):
    p = subprocess.run(["git", *args], cwd=ROOT, capture_output=True, text=True, timeout=120)
    return p.returncode, p.stdout


def json_bila_takrar(text):
    """JSON يُرفض فيه المفتاحُ المكرَّر في كائنٍ واحد (ValueError باسمه): `json.loads` يُبقي آخرَه بصمت، فقيدان التحما في حلّ تعارضٍ
    يدويّ (`{"ism": أ، …، "ism": ب، …}`) يُسقطان القيدَ الأوّل ولا يكسران الصيغة — كذلك سقطت P1034 وP1038 وP1111 من فرع #95."""
    def hook(pairs):
        mafatih = [k for k, _ in pairs]
        mukarrar = sorted({k for k in mafatih if mafatih.count(k) > 1})
        if mukarrar:
            asmaa = [v for k, v in pairs if k == "ism"]
            raise ValueError(f"مفتاحٌ مكرَّر في كائنٍ واحد ({'، '.join(mukarrar)})" + (f": {'، '.join(map(str, asmaa))}" if asmaa else ""))
        return dict(pairs)
    return json.loads(text, object_pairs_hook=hook)


def asmaa_tafrat(text):
    """أسماءُ الطفرات من نصّ tafrat.json؛ ما ليس قائمةَ قيودٍ لكلٍّ منها «ism» نصّيٌّ يُرفض باسمه، وكذلك المفتاحُ المكرَّر في قيد."""
    data = json_bila_takrar(text)
    if not isinstance(data, list) or not all(isinstance(t, dict) and isinstance(t.get("ism"), str) for t in data):
        raise ValueError("tafrat.json يجب أن يكون قائمةً، لكلّ قيدٍ فيها «ism» نصّيّ")
    return [t["ism"] for t in data]


def mahdhufa_maadhuna(text):
    """سجلُّ الحذف المأذون (tahaqquq/tafrat_mahdhufa.json): قائمةُ {ism، sabab، idhn} لا حقلَ فيها فارغ."""
    data = json.loads(text)
    if not isinstance(data, list):
        raise ValueError("tafrat_mahdhufa.json يجب أن يكون قائمة")
    for t in data:
        if not isinstance(t, dict) or not all(isinstance(t.get(k), str) and t[k].strip() for k in ("ism", "sabab", "idhn")):
            raise ValueError(f"قيدُ حذفٍ بلا ism أو sabab أو idhn: {t}")
    return [t["ism"] for t in data]


def tafrat_naqisa(asas, hali, mahdhufa):
    """طفراتُ الأساس الغائبةُ عن القائمة الحاليّة بلا قيدِ حذفٍ مأذون — كلٌّ منها حذفٌ صامت."""
    return sorted(set(asas) - set(hali) - set(mahdhufa))


UNWAN_DABT = "## ما ضُبطتُ عليه"


def bunud_dabt(text):
    """بنودُ قسم «ما ضُبطتُ عليه»: من السطر التالي لعنوانه إلى العنوان التالي «## » أو آخر الملفّ. البندُ سطرٌ أوّلُه «- » وما يليه
    حتّى البند التالي؛ والأسطرُ الفارغة لا تدخل، وبياضُ أواخر الأسطر يُقصّ. وكلُّ سطرٍ غيرِ فارغ لا يبدأ بـ«- » (تتمّةٌ ببياض، أو
    فقرةٌ، أو «### ») يُلحق بالبند قبله، فيُعدّ تغييرًا له — خطأٌ نحو الفشل لا نحو المرور. وغيابُ العنوان خطأٌ مسمّى (ValueError)."""
    lines = [line.rstrip() for line in text.split("\n")]
    if UNWAN_DABT not in lines:
        raise ValueError(f"لا عنوانَ «{UNWAN_DABT}» في CLAUDE.md")
    bunud, cur = [], None
    for line in lines[lines.index(UNWAN_DABT) + 1:]:
        if line.startswith("## "):
            break
        if line.startswith("- "):
            if cur is not None:
                bunud.append("\n".join(cur))
            cur = [line]
        elif line and cur is not None:
            cur.append(line)
    if cur is not None:
        bunud.append("\n".join(cur))
    return bunud


def basma_band(band):
    """بصمةُ البند: sha256 لنصّه كما يقرؤه `bunud_dabt`."""
    return hashlib.sha256(band.encode("utf-8")).hexdigest()


def dabt_maadhun(text):
    """سجلُّ الإذن (tahaqquq/dabt_maadhun.json): قائمةُ {basma، awwal، sabab، idhn} — basma بصمةُ نسخة البند المأذونِ تغييرُها أو
    حذفُها (64 خانةً ستّ‑عشريّة)، وawwal سطرُها الأوّل للقارئ — لا حقلَ فيها فارغ."""
    data = json.loads(text)
    if not isinstance(data, list):
        raise ValueError("dabt_maadhun.json يجب أن يكون قائمة")
    for t in data:
        if not isinstance(t, dict) or not all(isinstance(t.get(k), str) and t[k].strip() for k in ("basma", "awwal", "sabab", "idhn")):
            raise ValueError(f"قيدُ إذنٍ بلا basma أو awwal أو sabab أو idhn: {t}")
        if not re.fullmatch(r"[0-9a-f]{64}", t["basma"]):
            raise ValueError(f"basma ليست sha256: {t['basma']}")
    return [t["basma"] for t in data]


def dabt_naqis(asas, hali, maadhun):
    """بنودُ الأساس التي ليست في الحاليّ بنصّها ولا إذنَ لبصمتها — أسطرُها الأولى بترتيبها في الأساس."""
    hali, maadhun = set(hali), set(maadhun)
    return [b.split("\n")[0] for b in asas if b not in hali and basma_band(b) not in maadhun]


# ٤د. ما أسقطه دمجٌ في مدى الطلب: العناصرُ بحسب الملفّ، وقاعدةُ العدّ، والحضورُ في الشجرة الآن، والإذن.
MILAF_TAFRAT = "tahaqquq/tafrat.json"
MILAF_KHATT = "tahaqquq/khatt_asas.json"
ZAWJ_KHATT = re.compile(r"\d+←\d+")


def anasir(path, text):
    """عناصرُ الملفّ التي يُعدّ سقوطُها (Counter)، أو None لملفٍّ ثنائيّ: الطفراتُ بأسمائها (وإن فسد JSON فبكلّ «"ism": "…"» فيه)،
    وخطُّ الأساس بأزواج «ن←م» في نصّه (حضورًا لا عددًا)، وما سواهما بأسطره؛ والسطرُ أقلُّ من ثلاثة أحرفٍ بعد قصّ البياض لا يُعدّ.
    والملفُّ الغائب لا عناصرَ له."""
    from collections import Counter
    if text is None:
        return Counter()
    if "\0" in text[:8000]:
        return None
    if path == MILAF_TAFRAT:
        try:
            return Counter(asmaa_tafrat(text))
        except ValueError:
            return Counter(re.findall(r'"ism"\s*:\s*"([^"]+)"', text))
    if path == MILAF_KHATT:
        return Counter(set(ZAWJ_KHATT.findall(text)))
    return Counter(l for l in text.splitlines() if len(l.strip()) >= 3)


def kutal_taarud(text):
    """يقسم نصَّ الدمج المحاكى (`git merge-tree --write-tree`) إلى ما خارج كتل التعارض وكتلها: (النصُّ خارجها، [(طرفٌ، طرف)…]).
    الكتلةُ من سطرٍ أوّلُه «<<<<<<< » إلى سطرٍ أوّلُه «>>>>>>> »، وطرفاها قبل «=======» وبعده؛ وقسمُ نقطة الالتقاء («||||||| » إلى
    «=======»، في أسلوب diff3) لا يدخل أحدَ الطرفين."""
    kharij, kutal, hal, a, b = [], [], 0, [], []
    for line in text.split("\n"):
        if hal == 0 and line.startswith("<<<<<<< "):
            hal, a, b = 1, [], []
        elif hal == 1 and line.startswith("||||||| "):
            hal = 3
        elif hal in (1, 3) and line == "=======":
            hal = 2
        elif hal == 2 and line.startswith(">>>>>>> "):
            kutal.append(("\n".join(a), "\n".join(b)))
            hal = 0
        elif hal == 1:
            a.append(line)
        elif hal == 2:
            b.append(line)
        elif hal == 0:
            kharij.append(line)
    return "\n".join(kharij), kutal


def saqit_fi_damj(path, muhaka, damj):
    """ما أسقطه حلُّ الدمج: muhaka نصُّ الملفّ في الدمج الذي يحاكيه git بلا حلّ (`git merge-tree --write-tree`، بكتل تعارضه)،
    وdamj نصُّه في الدمج المودَع (None للغائب). لازمُ الدمج من كلّ عنصر: عددُه خارج كتل التعارض، ولكلّ كتلةٍ أكثرُ الطرفين منه —
    فما دمجه git بلا تعارض لازمٌ كما دمجه (ومنه حذفُ طرفٍ ونقلُ ملفّ)، وما في كتلةٍ لازمٌ من الطرفين معًا. وخطُّ الأساس حضورًا لا
    عددًا. يعيد ما نقص عن لازمه بترتيبٍ ثابت، و[] لملفٍّ ثنائيّ."""
    from collections import Counter
    if muhaka is None:
        return []
    kharij, kutal = kutal_taarud(muhaka)
    lazim, hadir = anasir(path, kharij), anasir(path, damj)
    if lazim is None or hadir is None:
        return []
    for a, b in kutal:
        ca, cb = anasir(path, a) or Counter(), anasir(path, b) or Counter()
        for x in set(ca) | set(cb):
            lazim[x] += max(ca[x], cb[x])
    if path == MILAF_KHATT:
        lazim, hadir = Counter(set(lazim)), Counter(set(hadir))
    return sorted(x for x in lazim if hadir[x] < lazim[x])


def git_b(*args):
    """git بمخرجٍ بايتيّ (لنصوص الملفّات)."""
    p = subprocess.run(["git", "-c", "core.quotePath=false", *args], cwd=ROOT, capture_output=True, timeout=120)
    return p.returncode, p.stdout


def shajara(sha):
    """{المسار: بصمة الكائن} لكائنات الشجرة النصّيّة والثنائيّة (blob) في الإيداع sha."""
    code, out = git_b("ls-tree", "-r", "-z", sha)
    if code != 0:
        raise ValueError(f"تعذّرت قراءة شجرة {sha[:7]}")
    d = {}
    for rec in out.decode("utf-8", "replace").split("\0"):
        if rec:
            meta, path = rec.split("\t", 1)
            _, naw, obj = meta.split()
            if naw == "blob":
                d[path] = obj
    return d


def saqit_fi_mada(asas_sha, ras="HEAD"):
    """لكلّ دمجٍ بأبوين في المدى asas_sha..ras (`git rev-list --merges`): ما أسقطه حلُّه (`saqit_fi_damj`) من كلّ ملفٍّ يخالف فيه
    الدمجُ المودَع الدمجَ المحاكى (`git merge-tree --write-tree` على الأبوين). يعيد (قائمةَ (الدمج، الملفّ، العنصر)، عددَ الدمجات).
    وتعذُّرُ السرد أو القراءة أو المحاكاة خطأٌ مسمّى (ValueError)، لا تخطٍّ."""
    code, out = git("rev-list", "--merges", f"{asas_sha}..{ras}")
    damjat = out.split()
    if code != 0 or not all(re.fullmatch(r"[0-9a-f]{40}", d) for d in damjat):
        raise ValueError(f"تعذّر سردُ الدمجات في {asas_sha[:7]}..{ras}")
    nusus = {}

    def nass(obj):
        if obj is None:
            return None
        if obj not in nusus:
            c, b = git_b("cat-file", "blob", obj)
            if c != 0:
                raise ValueError(f"تعذّرت قراءة الكائن {obj[:7]}")
            nusus[obj] = b.decode("utf-8", "replace")
        return nusus[obj]

    natija = []
    for damj in damjat:
        c, ps = git("rev-list", "--parents", "-n", "1", damj)
        abawan = ps.split()[1:]
        if c != 0 or not abawan:
            raise ValueError(f"تعذّرت قراءة أبوَي {damj[:7]}")
        if len(abawan) != 2:
            continue
        c, mt = git_b("-c", "merge.conflictStyle=merge", "merge-tree", "--write-tree", "--no-messages", *abawan)
        shajara_m = mt.decode("utf-8", "replace").split("\n", 1)[0].strip()
        if c not in (0, 1) or not re.fullmatch(r"[0-9a-f]{40}", shajara_m):
            raise ValueError(f"تعذّرت محاكاةُ الدمج {damj[:7]} (git merge-tree --write-tree، git ≥ 2.38)")
        tmuh, tm = shajara(shajara_m), shajara(damj)
        for path in sorted(set(tmuh) | set(tm)):
            if tmuh.get(path) == tm.get(path):
                continue
            for x in saqit_fi_damj(path, nass(tmuh.get(path)), nass(tm.get(path))):
                natija.append((damj, path, x))
    return natija, len(damjat)


def damj_maadhun(text):
    """سجلُّ الإذن (tahaqquq/damj_maadhun.json): قائمةُ {damj، milaf، basma، awwal، sabab، idhn} — damj بادئةُ الدمج (سبعُ خاناتٍ
    فأكثر)، وbasma بصمةُ العنصر الساقط (sha256 لنصّه)، وawwal أوّلُه للقارئ — لا حقلَ فيها فارغ."""
    data = json.loads(text)
    if not isinstance(data, list):
        raise ValueError("damj_maadhun.json يجب أن يكون قائمة")
    for t in data:
        if not isinstance(t, dict) or not all(isinstance(t.get(k), str) and t[k].strip()
                                              for k in ("damj", "milaf", "basma", "awwal", "sabab", "idhn")):
            raise ValueError(f"قيدُ إذنٍ بلا damj أو milaf أو basma أو awwal أو sabab أو idhn: {t}")
        if not re.fullmatch(r"[0-9a-f]{7,40}", t["damj"]) or not re.fullmatch(r"[0-9a-f]{64}", t["basma"]):
            raise ValueError(f"damj أو basma ليست بصمة: {t['damj']} / {t['basma']}")
    return [(t["damj"], t["milaf"], t["basma"]) for t in data]


def saqit_ghaib(saqit, hali, maadhun):
    """من الساقط (`saqit_fi_mada`) ما ليس حاضرًا الآن ولا إذنَ له: hali دالّةٌ من المسار إلى عناصره الآن (Counter أو مجموعة)،
    والإذنُ يطابق الدمجَ ببادئته والملفَّ وبصمةَ العنصر. يعيد القائمةَ بترتيبها بلا تكرار."""
    out, seen = [], set()
    for damj, path, x in saqit:
        if x in hali(path) or (damj, path, x) in seen:
            continue
        b = hashlib.sha256(x.encode("utf-8")).hexdigest()
        if any(damj.startswith(d) and m == path and bb == b for d, m, bb in maadhun):
            continue
        seen.add((damj, path, x))
        out.append((damj, path, x))
    return out


# ٤ب. نصُّ الطفرة. القاعدتان بإذن المالك (2026-10-19 16:16، مكمّلتين لـ٤أ): «min» يقع في ملفّه مرّةً واحدة، ولا يقع في
# تعليق. سببُهما: P152_joinTrailing_bila_fasil وقع «min»ها أوّلًا في تعليقٍ فعاشت، و`replace(min, ila, 1)` يصيب أوّلَ موضعٍ
# وحده — فإن تكرّر النصّ أو وقع في تعليقٍ صارت الطفرةُ تفحص غيرَ ما سُمّيت له. والتعليقُ يُفحص بوجهين (قراءةُ البنّاء): موضعُ
# «min» في تعليق الأصل أو في بياضٍ بين تعليقه، أو أثرُ الطفرة لا يتعدّى التعليق (يُطرح التعليق من الأصل والمطفَّر ويُقارن
# الباقيان بلا أسطرٍ فارغة ولا بياضِ أواخر — `musawwa`)؛ ورفعُ التعليق بحذف علامته يُقبل متى أمكن مسحُ الناتج وتغيّر ما
# خارج التعليق (التوجيه: «إذا كان الأثر تغييرًا تنفيذيًا حقيقيًا»؛ الفحصُ هنا نحويّ، والأثرُ السلوكيّ يحكم به البند ٦ بالقتل).
# وما فوق القاعدتين: الحقولُ نصوص، والملفُّ داخل المستودع (المطلقُ و«..» مرفوضان، والحكمُ على المسار الحقيقيّ فلا هروبَ
# برابطٍ رمزيّ)، وامتدادُه ممّا تُعرف فيه قاعدةُ التعليق (.lean .py .sh، وبلا تعليق .tsv .json؛ وما سواها مرفوضٌ باسمه)،
# والاسمُ غيرُ مكرَّر بلا استثناء. اعتُمدت هي والاستثناءُ بتوجيهٍ رفعه المالك (2026-10-19 18:02) وأمر بتنفيذه.
# وسلامةُ الماسحات «مفحوصة» (tahaqquq/test_bawwaba.py بطفراته) لا «مبرهنة»: كفايتُها لكلّ صيغةٍ آتية غيرُ مبرهنة.
# حدودُ الماسحات (معلنة): Lean — النصوصُ المُدرَجة بلا «!» (throwError "…{…}…") لا يُعرف إدراجُها، فنصٌّ فيها يُغلق داخل
# إدراجٍ يُرفض الملفُّ «نصٌّ لم يُغلق» (فشلٌ مسمّى لا قبولٌ صامت). sh — لا يُعرف من الإسناد إلّا «#» في أوّل كلمة والاقتباس
# بأنواعه والـheredoc. بايثون — التوثيقُ جملةُ نصٍّ قائمة (من ast)، إلّا توثيقَ الوحدة إن استُعمل `__doc__` اسمًا حرًّا فيها.

LUGHAT_BILA_TAALIQ = {".tsv", ".json"}


def _taaliq_lean(s):
    """مواضعُ التعليق في نصّ Lean: «--» إلى آخر السطر، و«/- … -/» متداخلًا؛ خارج النصوص (والخامِ منها r#"…"#)، والحروف،
    والأسماء «…»، والنصوص المُدرَجة (s!/m!/f!)."""
    n, spans = len(s), []
    harf = re.compile(r"'(?:\\(?:u\{[0-9a-fA-F]+\}|x[0-9a-fA-F]{2}|.)|[^\\'\n])'")
    kham = re.compile(r'r(#*)"')

    def ism_qabl(i):
        return i > 0 and (s[i - 1].isalnum() or s[i - 1] in "_'!?.")

    def nass(i, mudraj):            # s[i] == '"'؛ يعيد ما بعد الإغلاق
        j = i + 1
        while j < n:
            c = s[j]
            if c == "\\":
                j += 2
            elif c == '"':
                return j + 1
            elif c == "{" and mudraj:
                j = shifra(j + 1, True)
            else:
                j += 1
        raise ValueError("نصٌّ لم يُغلق")

    def shifra(i, ila_qaws):        # يمسح الشيفرة حتّى «}» المقابلة (ila_qaws) أو آخر الملفّ
        umq = 0
        while i < n:
            m = kham.match(s, i) if s[i] == "r" and not ism_qabl(i) else None
            if s.startswith("/-", i):
                j, d = i + 2, 1
                while j < n and d:
                    if s.startswith("/-", j):
                        d, j = d + 1, j + 2
                    elif s.startswith("-/", j):
                        d, j = d - 1, j + 2
                    else:
                        j += 1
                if d:
                    raise ValueError("تعليقٌ كتليّ لم يُغلق")
                spans.append((i, j))
                i = j
            elif s.startswith("--", i):
                j = s.find("\n", i)
                j = n if j < 0 else j
                spans.append((i, j))
                i = j
            elif m:
                ghalq = '"' + m.group(1)
                j = s.find(ghalq, m.end())
                if j < 0:
                    raise ValueError("نصٌّ خامٌ لم يُغلق")
                i = j + len(ghalq)
            elif s[i] == "«":
                j = s.find("»", i + 1)
                if j < 0:
                    raise ValueError("اسمٌ «…» لم يُغلق")
                i = j + 1
            elif s[i] == '"':
                i = nass(i, i > 1 and s[i - 1] == "!" and (s[i - 2].isalnum() or s[i - 2] == "_"))
            elif s[i] == "'" and not ism_qabl(i) and harf.match(s, i):
                i = harf.match(s, i).end()
            elif s[i] == "{":
                umq, i = umq + 1, i + 1
            elif s[i] == "}":
                if umq == 0 and ila_qaws:
                    return i + 1
                umq, i = max(umq - 1, 0), i + 1
            else:
                i += 1
        if ila_qaws:
            raise ValueError("إدراجٌ في نصٍّ لم يُغلق")
        return i

    shifra(0, False)
    return spans


def _taaliq_py(s):
    """مواضعُ التعليق في نصّ بايثون: رموزُ COMMENT (tokenize)، والنصُّ القائمُ جملةً وحده — التوثيق (ast)؛ إلّا توثيقَ
    الوحدة إن استُعمل `__doc__` اسمًا حرًّا فيها، فهو سلوكٌ لا تعليق."""
    import ast
    import io
    import tokenize
    bidayat = [0]                           # tokenize وast يعدّان الأسطر بـ«\n» وحده
    for satr in s.split("\n"):
        bidayat.append(bidayat[-1] + len(satr) + 1)
    asturb = [satr.encode("utf-8") for satr in s.split("\n")]

    def mawdi(satr, amud):                  # tokenize: عمودٌ بالحروف
        return bidayat[satr - 1] + amud

    def mawdi_b(satr, bayt):                # ast: عمودٌ بالبايتات
        return bidayat[satr - 1] + len(asturb[satr - 1][:bayt].decode("utf-8"))

    try:
        rumuz = list(tokenize.generate_tokens(io.StringIO(s, newline="\n").readline))
        shajara = ast.parse(s)
    except (tokenize.TokenError, SyntaxError, ValueError) as e:
        raise ValueError(f"تعذّر تحليل بايثون: {e}")
    spans = [(mawdi(*t.start), mawdi(*t.end)) for t in rumuz if t.type == tokenize.COMMENT]
    doc_mustamal = any(isinstance(u, ast.Name) and u.id == "__doc__" for u in ast.walk(shajara))   # اسمٌ حرّ لا صفة
    for u in ast.walk(shajara):
        if isinstance(u, ast.Expr) and isinstance(u.value, ast.Constant) and isinstance(u.value.value, str):
            if doc_mustamal and isinstance(shajara, ast.Module) and shajara.body and shajara.body[0] is u:
                continue
            spans.append((mawdi_b(u.lineno, u.col_offset), mawdi_b(u.end_lineno, u.end_col_offset)))
    return sorted(spans)


def _taaliq_sh(s):
    """مواضعُ التعليق في نصّ sh: «#» في أوّل كلمةٍ إلى آخر السطر، خارج الاقتباس ('…'، "…"، $'…') وأجسام الـheredoc."""
    n, i, spans, muallaq = len(s), 0, [], []
    heredoc = re.compile(r"<<(-?)\s*(['\"]?)([A-Za-z_][A-Za-z0-9_]*)\2")
    aqwas, ghalq = [], {}    # «$(» يُغلق داخل الكلمة؛ وغيرُه عاملٌ يبدأ بعده تعليق
    while i < n:
        c = s[i]
        m = heredoc.match(s, i) if c == "<" and not s.startswith("<<<", i) else None
        if s.startswith("<<<", i):
            i += 3
        elif s.startswith("$(", i):
            aqwas.append("$(")
            i += 2
        elif c == "(":
            aqwas.append("(")
            i += 1
        elif c == ")":
            ghalq[i] = aqwas.pop() if aqwas else "("
            i += 1
        elif m:
            muallaq.append((m.group(3), bool(m.group(1))))
            i = m.end()
        elif c == "\n" and muallaq:
            i += 1
            for kalima, tab in muallaq:      # أجسامُ الـheredoc بترتيبها حتّى سطر الإغلاق
                while True:
                    if i >= n:
                        raise ValueError(f"heredoc لم يُغلق: {kalima}")
                    j = s.find("\n", i)
                    j = n if j < 0 else j
                    satr = s[i:j]
                    i = min(j + 1, n)
                    if (satr.lstrip("\t") if tab else satr) == kalima:
                        break
            muallaq = []
        elif c == "\\":
            i += 2
        elif c == "$" and s.startswith("$'", i):
            j = i + 2
            while j < n and s[j] != "'":
                j += 2 if s[j] == "\\" else 1
            if j >= n:
                raise ValueError("اقتباسٌ $'…' لم يُغلق")
            i = j + 1
        elif c == "'":
            j = s.find("'", i + 1)
            if j < 0:
                raise ValueError("اقتباسٌ مفردٌ لم يُغلق")
            i = j + 1
        elif c == '"':
            j = i + 1
            while j < n and s[j] != '"':
                j += 2 if s[j] == "\\" else 1
            if j >= n:
                raise ValueError("اقتباسٌ مزدوجٌ لم يُغلق")
            i = j + 1
        elif c == "#" and (i == 0 or s[i - 1] in " \t\n;|&(" or ghalq.get(i - 1) == "("):
            j = s.find("\n", i)
            j = n if j < 0 else j
            spans.append((i, j))
            i = j
        else:
            i += 1
    return spans


# الأنواعُ المدعومة لملفّ الطفرة، حاصرةً (التوجيه: «حصر امتدادات ملفات الطفرات» — «موافق، مع تعريف واضح للأنواع المدعومة» (س194)):
# امتدادٌ له ماسحُ تعليق، أو امتدادٌ لا تعليق فيه. يُقارن الامتدادُ بحروفه كما هي («.LEAN» غيرُ «.lean»)، وما سواها مرفوضٌ باسمه.
LUGHAT_TAALIQ = {".lean": _taaliq_lean, ".py": _taaliq_py, ".sh": _taaliq_sh}
ANWA_MADUMA = frozenset(LUGHAT_TAALIQ) | frozenset(LUGHAT_BILA_TAALIQ)


def mawadi_taaliq(s, imtidad):
    """مواضعُ التعليق [بداية، نهاية) في نصٍّ بلغة امتداده؛ وامتدادٌ ليس في ANWA_MADUMA يُرفض باسمه."""
    if imtidad in LUGHAT_TAALIQ:
        return LUGHAT_TAALIQ[imtidad](s)
    if imtidad in LUGHAT_BILA_TAALIQ:
        return []
    raise ValueError(f"امتدادٌ لا تُعرف فيه قاعدةُ التعليق: {imtidad or '(بلا امتداد)'}")


def bila_taaliq(s, mawadi_t):
    """النصُّ وكلُّ تعليقٍ فيه مسافةٌ واحدة."""
    qita, i = [], 0
    for a, b in mawadi_t:
        qita += [s[i:a], " "]
        i = b
    return "".join(qita + [s[i:]])


def musawwa(t):
    """الباقي بعد طرح التعليق بلا أسطرٍ فارغة ولا بياضٍ في أواخر الأسطر — ويبقى بياضُ أوائلها (إزاحةُ بايثون معنى)."""
    return "\n".join(l.rstrip() for l in t.split("\n") if l.strip())


def mawadi(s, min_):
    """مواضعُ «min» في النصّ كلُّها، المتداخلةُ منها أيضًا."""
    out, i = [], s.find(min_)
    while i >= 0:
        out.append(i)
        i = s.find(min_, i + 1)
    return out


def masar_tafra(t, root):
    """مسارُ ملفّ الطفرة الحقيقيّ إن كان داخل root، وإلّا None (المسار المطلق و«..» والرابطُ الرمزيّ إلى الخارج)."""
    milaf = t["milaf"]
    if os.path.isabs(milaf) or ".." in milaf.replace("\\", "/").split("/"):
        return None
    jidhr = os.path.realpath(root)
    p = os.path.realpath(os.path.join(root, milaf))
    return p if os.path.commonpath([jidhr, p]) == jidhr and p != jidhr else None


def ayb_tafra(t, root):
    """عيبُ نصّ الطفرة نصًّا مسمًّى، أو None إن سلمت (القاعدتان وما فوقهما: انظر رأس ٤ب)."""
    if not isinstance(t, dict) or not all(isinstance(t.get(k), str) for k in ("ism", "milaf", "min", "ila")):
        return "قيدٌ بلا ism أو milaf أو min أو ila نصّيّ"
    milaf = t["milaf"]
    try:
        p = masar_tafra(t, root)
    except ValueError as e:
        return f"مسارٌ لا يُقرأ: {e}"
    if p is None:
        return f"الملفّ خارج المستودع: {milaf}"
    if not t["min"]:
        return "«min» فارغ"
    try:
        with open(p, encoding="utf-8") as f:
            s = f.read()
    except (OSError, ValueError) as e:              # UnicodeDecodeError فرعٌ من ValueError
        return f"تعذّرت قراءة {milaf}: {e}"
    m = mawadi(s, t["min"])
    if len(m) != 1:
        return f"«min» يقع في {milaf} {len(m)} مرّة لا مرّةً واحدة"
    imtidad = os.path.splitext(milaf)[1]
    try:
        tm = mawadi_taaliq(s, imtidad)
    except ValueError as e:
        return f"تعذّر تعيين التعليق في {milaf}: {e}"
    bad, nih = m[0], m[0] + len(t["min"])
    fi_t = [False] * len(s)
    for a, b in tm:
        fi_t[a:b] = [True] * (b - a)
    # «min» في تعليق: كلُّ حرفٍ منه في تعليقٍ أو بياضٌ بين تعليقين، وفيه حرفُ تعليقٍ واحدٌ على الأقلّ
    fi_taaliq = any(fi_t[bad:nih]) and all(fi_t[i] or s[i].isspace() for i in range(bad, nih))
    mutaffar = s[:bad] + t["ila"] + s[nih:]
    try:
        sawa = musawwa(bila_taaliq(mutaffar, mawadi_taaliq(mutaffar, imtidad))) == musawwa(bila_taaliq(s, tm))
    except ValueError:
        sawa = None     # المطفَّر لا يُمسح (أفسد تعليقًا أو نصًّا): الحكمُ بالموضع وحده
    if fi_taaliq and sawa is not False:
        return "«min» يقع في تعليق"
    if sawa:
        return "الطفرة لا تغيّر إلّا تعليقًا"
    # تغيّرت الشيفرة: ومنه رفعُ تعليقٍ بحذف علامته متى أمكن مسحُ الناتج؛ أو أُفسدت بنيتُها من موضعٍ خارج التعليق
    return None


def uyub_tafrat(tafrat, root):
    """عيوبُ القائمة: كلُّ اسمٍ مكرَّر، وكلُّ طفرةٍ معيبةٍ نصًّا — «اسم: عيب»."""
    uyub, raa = [], set()
    for t in tafrat:
        ism = t.get("ism") if isinstance(t, dict) else None
        if isinstance(ism, str):
            if ism in raa:
                uyub.append(f"{ism}: اسمٌ مكرَّر")
            raa.add(ism)
        ayb = ayb_tafra(t, root)
        if ayb:
            uyub.append(f"{ism if isinstance(ism, str) else repr(ism)}: {ayb}")
    return uyub


# البند ٦ على وظائف متوازية (قرار المالك 2026-10-28: اختار من سؤالٍ متعدّد الخيارات «الاثنان (موصى به)»، ونصُّ الخيار من البنّاء):
# «--qism i/n» يأخذ من tafrat.json ما رتبتُه (من الصفر) تساوي i−1 بقياس n، فالأقسامُ n منفصلةٌ وتغطّي القائمةَ كلَّها
# (test_shards_cover_the_list_once)؛ و«--tafrat-faqat» يبني ثمّ يُجري البند ٦ وحده (test_shard_only_runs_its_part). ووظيفةُ
# «bawwaba» على CI تُجري الباقي بـ--bila-tafrat. والبند ٦ يحتاج تاريخَ الحوادث: test_hawadith.py يتخطّى نفسَه بخروج 0 إن غاب
# (الاستنساخُ الضحل على CI)، وP237 لا يقتلها غيرُه؛ فيُشغَّل في المستودع قبل الطفرات، وإن تخطّى نفسَه أو فشل على الشجرة بلا طفرة
# رُفض البند ٦ باسمه (test_missing_history_is_refused، test_failing_hawadith_is_refused). والشرطُ شرطُه هو لا «المستودعُ ضحل»:
# المستودعُ المحلّيّ ضحلٌ وفيه تاريخُ الحوادث. وسائرُ اختبارات البند ٦ على الشجرة بلا طفرة يُجريها البند ٥ (وعلى CI وظيفةُ bawwaba،
# وخطوةُ jam تشترط نجاحَها).
# **وحارسُ المودَعات** (2026-12-27؛ مقترحُ البنّاء بتفويض المالك 07:46 «اعطيك كل الصلاحيات والاذن من انا المالك»، ردًّا على فكّ عقدة
# CI؛ يسري بعد دمج طلبه): اختباراتٌ من البند ٦ تتخطّى نفسَها بخروج 0 إن غاب مودَعُها (٥و، ٥ح … ٥ت١٦)، فطفرةٌ قاتلُها فيها وحده
# تعيش إن لم يُجلب المودَع، ويُطبع القسمُ «قُتلت N من N» كاذبًا؛ ضُبط على CI في الطلبين #157 (P1703) و#161 (P1658) حين ردّ
# raw.githubusercontent.com 503 لأحدَ عشرَ مودَعًا في وظائف tafrat. فإن سمّى الجلبُ (`hayyi_mudaat`) مودَعًا له مصدرٌ لم يُجلب أو
# رُفض («غائب: …»، «مرفوض: …» — لا «غائبٌ بلا جلب»: بايتاتُه عند المالك وحده)، أو لم يجرِ الجلبُ أصلًا، رُفض البند ٦ باسمه
# قبل أيّ طفرة (test_missing_fetchable_deposit_refuses_item_6، test_owner_only_deposits_do_not_refuse، test_fetch_not_run_refuses)،
# وفشلت البوّابةُ في وضعيها (البند ٠ باسم ما غاب). والقتلُ بلا مودَع يُعزل محلّيًّا بـtafrat_juz.py على MUDAA_DIR فارغ كما كان.
TAKHATTI_HAWADITH = "حوادث الدمج: لم يُشغَّل"
WASAIT = ("--bila-tafrat", "--tafrat-faqat", "--qism")


def khiyarat(args):
    """(faqat، qism) من وسائط البوّابة: qism زوجٌ (i، n) أو None بلا --qism. وكلُّ وسيطٍ غيرِ الثلاثة (وقيمةِ --qism)، و--qism
    مكرَّرًا أو بلا «i/n» أو بقسمٍ خارج 1..n، و--bila-tafrat مع أحد الآخرَين: ValueError مسمّى."""
    baqi = list(args)
    qism = None
    if baqi.count("--qism") > 1:
        raise ValueError("--qism مكرَّر")
    if "--qism" in baqi:
        k = baqi.index("--qism")
        qima = baqi[k + 1] if k + 1 < len(baqi) else ""
        m = re.fullmatch(r"([0-9]+)/([0-9]+)", qima)
        if not m:
            raise ValueError(f"--qism يحتاج «i/n» (أعدادًا)، لا «{qima}»")
        i, n = int(m.group(1)), int(m.group(2))
        if not 1 <= i <= n:
            raise ValueError(f"--qism {qima}: القسمُ بين 1 و{n}")
        qism = (i, n)
        del baqi[k:k + 2]
    majhul = [a for a in baqi if a not in WASAIT]
    if majhul:
        raise ValueError("وسيطٌ لا يُعرف: " + "، ".join(majhul))
    faqat = "--tafrat-faqat" in baqi
    if "--bila-tafrat" in baqi and (faqat or qism):
        raise ValueError("--bila-tafrat يترك البند ٦، فلا يجتمع مع --tafrat-faqat ولا --qism")
    return faqat, qism


def qism_tafrat(tafrat, i, n):
    """القسمُ i من n: ما رتبتُه k في القائمة وk % n = i − 1."""
    return [t for k, t in enumerate(tafrat) if k % n == i - 1]


def bunud_2_5(report, fails):
    """البنود ٢–٥د: تُكتب في report وfails. تُترك كلُّها مع --tafrat-faqat (وظائفُ الطفرات المتوازية على CI)."""
    bad = []
    # A116 مكتبةٌ في lakefile.toml وفي defaultTargets، وتعدّها test_tadqiq_tamm.py وtest_wiratha.py وbina_wahdat.py؛ وجذرا A116.lean
    # وNabt.lean خارج المجلّدات. فالمسحُ على الحزمة كلّها لا على تسعة مجلّداتٍ منها.
    milaffat = [os.path.join(ROOT, f) for f in ("A116.lean", "Nabt.lean") if os.path.exists(os.path.join(ROOT, f))]
    for d in MAJALLAT_MAHZURAT:
        for root, _, fs in os.walk(os.path.join(ROOT, d)):
            milaffat += [os.path.join(root, f) for f in fs if f.endswith(".lean")]
    for p in milaffat:
        f = os.path.relpath(p, ROOT)
        src = strip_comments(open(p, encoding="utf-8").read())
        for w in ("sorry", "native_decide"):
            if re.search(rf"\b{w}\b", src):
                bad.append(f"{f}: {w}")
        if re.search(r"^\s*axiom\s", src, re.M):
            bad.append(f"{f}: axiom")
    report.append(f"٢ المحظورات: {len(bad)}")
    if bad:
        fails.append("محظورات: " + "، ".join(bad))

    code, out = run(["lake", "env", "lean", "Audit.lean"])
    lines = [l for l in out.splitlines() if "depends on axioms" in l or "does not depend" in l]
    nonstd = []
    for l in lines:
        m = re.search(r"\[(.*)\]", l)
        if m and not set(x.strip() for x in m.group(1).split(",")) <= ALLOWED:
            nonstd.append(l)
    report.append(f"٣ التدقيق: {len(lines)} مبرهنة، خارج المسموح {len(nonstd)}")
    if code != 0 or nonstd:
        fails.append("التدقيق: " + ("\n".join(nonstd) or out[-800:]))

    base_p = os.path.join(ROOT, "tahaqquq", "khatt_asas.json")
    try:
        baseline = load_baseline(base_p)
    except (OSError, ValueError) as e:
        report.append("٤ خطّ الأساس: تعذّرت قراءة khatt_asas.json")
        fails.append(f"خطّ الأساس khatt_asas.json غير صالح: {e}")
    else:
        report.append(f"٤ خطّ الأساس: {baseline} ← الآن {len(lines)}")
        if len(lines) < baseline:
            fails.append(f"نقص عدد المبرهنات المدقّقة من {baseline} إلى {len(lines)}")

    # ٤أ. قائمة الطفرات لا تنقص عن الأساس إلّا بقيدٍ مأذون (قرار المالك 2026-10-19). الأساسُ نقطةُ التقاء HEAD بالمرجع
    # (TAFRAT_ASAS_REF، وإلّا origin/main): في CI على الطلب هو قاعدةُ الدمج نفسُها، فيُكشف ما أسقطه دمجٌ بلا تعارض.
    marja = os.environ.get("TAFRAT_ASAS_REF") or "origin/main"
    try:
        code, mb = git("merge-base", "HEAD", marja)
        asas_sha = mb.strip()
        if code != 0 or not asas_sha:
            raise ValueError(f"تعذّر حساب نقطة التقاء HEAD بـ{marja} (اجلب {marja} أو عيّن TAFRAT_ASAS_REF)")
        code, txt = git("show", f"{asas_sha}:tahaqquq/tafrat.json")
        if code != 0:
            raise ValueError(f"تعذّرت قراءة tafrat.json عند {asas_sha[:7]}")
        asas = asmaa_tafrat(txt)
        with open(os.path.join(ROOT, "tahaqquq", "tafrat.json"), encoding="utf-8") as f:
            hali = asmaa_tafrat(f.read())
        mp = os.path.join(ROOT, "tahaqquq", "tafrat_mahdhufa.json")
        mahdhufa = []
        if os.path.exists(mp):
            with open(mp, encoding="utf-8") as f:
                mahdhufa = mahdhufa_maadhuna(f.read())
    except (OSError, ValueError, subprocess.SubprocessError) as e:
        report.append("٤أ قائمة الطفرات: لم تُقارَن بالأساس")
        fails.append(f"حراسة قائمة الطفرات: {e}")
    else:
        naqisa = tafrat_naqisa(asas, hali, mahdhufa)
        report.append(f"٤أ قائمة الطفرات: الأساس {asas_sha[:7]} ({len(asas)}) ← الآن {len(hali)}؛ غائبٌ بلا إذن {len(naqisa)}")
        if naqisa:
            fails.append("طفراتٌ في الأساس غابت بلا قيدٍ في tahaqquq/tafrat_mahdhufa.json: " + "، ".join(naqisa))

    # ٤ب. نصُّ كلّ طفرة: مرّةً واحدة في ملفّها، وتغييرٌ خارج التعليق، واسمٌ غير مكرَّر (يجري مع --bila-tafrat أيضًا).
    try:
        with open(os.path.join(ROOT, "tahaqquq", "tafrat.json"), encoding="utf-8") as f:
            tafrat_kull = json_bila_takrar(f.read())
        if not isinstance(tafrat_kull, list):
            raise ValueError("tafrat.json ليس قائمة")
    except (OSError, ValueError) as e:
        report.append("٤ب نصوص الطفرات: لم تُفحص")
        fails.append(f"نصوص الطفرات: {e}")
    else:
        uyub = uyub_tafrat(tafrat_kull, ROOT)
        report.append(f"٤ب نصوص الطفرات: {len(tafrat_kull)} طفرة، معيبةٌ {len(uyub)}")
        if uyub:
            fails.append("طفراتٌ معيبةُ النصّ:\n" + "\n".join(uyub))

    # ٤ج. سجلُّ «ما ضُبطتُ عليه» لا ينقص عن الأساس نفسِه (قرار المالك 2026-10-21): كلُّ بندٍ فيه حاضرٌ الآن بنصّه أو مأذون.
    try:
        code, mb = git("merge-base", "HEAD", marja)
        asas_d_sha = mb.strip()
        if code != 0 or not asas_d_sha:
            raise ValueError(f"تعذّر حساب نقطة التقاء HEAD بـ{marja} (اجلب {marja} أو عيّن TAFRAT_ASAS_REF)")
        code, txt = git("show", f"{asas_d_sha}:CLAUDE.md")
        if code != 0:
            raise ValueError(f"تعذّرت قراءة CLAUDE.md عند {asas_d_sha[:7]}")
        asas_d = bunud_dabt(txt)
        cp = os.path.join(ROOT, "CLAUDE.md")
        hali_d = []   # لا CLAUDE.md فلا بنود: يُسمّى كلُّ بندٍ في الأساس
        if os.path.exists(cp):
            with open(cp, encoding="utf-8") as f:
                hali_d = bunud_dabt(f.read())
        mp = os.path.join(ROOT, "tahaqquq", "dabt_maadhun.json")
        maadhun_d = []
        if os.path.exists(mp):
            with open(mp, encoding="utf-8") as f:
                maadhun_d = dabt_maadhun(f.read())
    except (OSError, ValueError, subprocess.SubprocessError) as e:
        report.append("٤ج سجلّ ما ضُبطتُ عليه: لم يُقارَن بالأساس")
        fails.append(f"حراسة سجلّ ما ضُبطتُ عليه: {e}")
    else:
        naqis_d = dabt_naqis(asas_d, hali_d, maadhun_d)
        report.append(f"٤ج سجلّ ما ضُبطتُ عليه: الأساس {asas_d_sha[:7]} ({len(asas_d)} بندًا) ← الآن {len(hali_d)}؛ "
                      f"غائبٌ أو مغيَّرٌ بلا إذن {len(naqis_d)}")
        if naqis_d:
            fails.append("بنودٌ في «ما ضُبطتُ عليه» عند الأساس غابت أو تغيّرت بلا قيدٍ ببصمتها في tahaqquq/dabt_maadhun.json: "
                         + "؛ ".join(b[:100] for b in naqis_d))

    # ٤د. ما أسقطه دمجٌ في مدى الطلب (من نقطة التقاء ٤أ إلى HEAD) وغاب عن الشجرة الآن، بلا إذنٍ في tahaqquq/damj_maadhun.json.
    try:
        code, mb = git("merge-base", "HEAD", marja)
        asas_m_sha = mb.strip()
        if code != 0 or not asas_m_sha:
            raise ValueError(f"تعذّر حساب نقطة التقاء HEAD بـ{marja} (اجلب {marja} أو عيّن TAFRAT_ASAS_REF)")
        saqit, md = saqit_fi_mada(asas_m_sha)
        mp = os.path.join(ROOT, "tahaqquq", "tafrat_mahdhufa.json")
        mahdhufa_m = []
        if os.path.exists(mp):
            with open(mp, encoding="utf-8") as f:
                mahdhufa_m = mahdhufa_maadhuna(f.read())
        mp = os.path.join(ROOT, "tahaqquq", "damj_maadhun.json")
        maadhun_m = []
        if os.path.exists(mp):
            with open(mp, encoding="utf-8") as f:
                maadhun_m = damj_maadhun(f.read())
        hadir = {}

        def hali_m(path):
            if path not in hadir:
                p = os.path.join(ROOT, path)
                t = None
                if os.path.isfile(p):
                    with open(p, encoding="utf-8", errors="replace") as f:
                        t = f.read()
                a = anasir(path, t) or set()
                hadir[path] = set(a) | (set(mahdhufa_m) if path == MILAF_TAFRAT else set())
            return hadir[path]
        ghaib_m = saqit_ghaib(saqit, hali_m, maadhun_m)
    except (OSError, ValueError, subprocess.SubprocessError) as e:
        report.append("٤د ما أسقطته الدمجات: لم يُفحص")
        fails.append(f"حراسة ما أسقطته الدمجات: {e}")
    else:
        report.append(f"٤د ما أسقطته الدمجات: {md} دمجًا في المدى من {asas_m_sha[:7]}؛ ساقطٌ {len(saqit)}، "
                      f"منه غائبٌ الآن بلا إذن {len(ghaib_m)}")
        if ghaib_m:
            fails.append("ما أسقطه دمجٌ في الطلب وغاب بلا قيدٍ في tahaqquq/damj_maadhun.json:\n"
                         + "\n".join(f"  {d[:7]} {p}: {x[:120]}" for d, p, x in ghaib_m[:60])
                         + (f"\n  … و{len(ghaib_m) - 60} غيرها" if len(ghaib_m) > 60 else ""))

    code, out = run([sys.executable, "-I", "tahaqquq/test_bawwaba.py"])
    report.append(f"٥أ اختبارات خطّ الأساس والتثبيت: {'مرّت' if code == 0 else 'فشلت'}")
    if code != 0:
        fails.append("اختبارات خطّ الأساس والتثبيت فشلت:\n" + out[-800:])

    mudaa = os.environ.get("MUDAA_MUKHASSAS")
    if mudaa and os.path.exists(mudaa):
        code, out = run([sys.executable, "-I", "shabaka/test_shabaka.py", mudaa])
        report.append(f"٥ اختبارات الشبكة: {out.strip().splitlines()[-1] if out.strip() else '?'}")
        if code != 0:
            fails.append("اختبارات الشبكة فشلت:\n" + out[-800:])
    else:
        report.append("٥ اختبارات الشبكة: لم تُشغَّل (المودَع غير حاضر؛ عيّن MUDAA_MUKHASSAS)")

    code, out = run([sys.executable, "-I", "mawsua/test_mawsua.py"])
    report.append(f"٥ب اختبارات المخزن: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبارات المخزن فشلت:\n" + out[-800:])

    code, out = run([sys.executable, "-I", "mudaat/test_idaa.py"])
    report.append(f"٥ج بوّابة الإيداع: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبارات الإيداع فشلت:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_qari.py"])
    report.append(f"٥هـ القارئ: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبارات القارئ فشلت:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_awamil.py"])
    report.append(f"٥و العوامل: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار العوامل فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_aqsam.py"])
    report.append(f"٥ز نقول الأقسام: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار نقول الأقسام فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_ajnas.py"])
    report.append(f"٥ح جدول الأجناس: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار جدول الأجناس فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_jamad.py"])
    report.append(f"٥ط القطعة الثانية والنظامان: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار القطعة الثانية والنظامين فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_shabaka.py"])
    report.append(f"٥ي جدول العلاقات: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار جدول العلاقات فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_hawass.py"])
    report.append(f"٥ك جدول الحواسّ: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار جدول الحواسّ فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_awwaliyyat.py"])
    report.append(f"٥ل جدول الأوّليات: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار جدول الأوّليات فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_azmina.py"])
    report.append(f"٥م جدول الأزمنة: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار جدول الأزمنة فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_makan.py"])
    report.append(f"٥ن جدول التجاور المكانيّ: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار جدول التجاور المكانيّ فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_mirsat.py"])
    report.append(f"٥س جدول المرساة: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار جدول المرساة فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_isnad.py"])
    report.append(f"٥ع جدول الرابطة الإسنادية: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار جدول الرابطة الإسنادية فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_jisrdal.py"])
    report.append(f"٥ف جدول الجسر إلى الدالّ: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار جدول الجسر إلى الدالّ فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_nisab_asnaf.py"])
    report.append(f"٥ق جدول النِّسَب على الأصناف: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار جدول النِّسَب على الأصناف فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_luzum.py"])
    report.append(f"٥ر جدول اللزوم: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار جدول اللزوم فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_fard116.py"])
    report.append(f"٥ش فرضية الـ116: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار فرضية الـ116 فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_atlas.py"])
    report.append(f"٥ت أطلس الجسور: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار أطلس الجسور فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_hawadith.py"])
    report.append(f"٥ث {out.strip().splitlines()[-1] if out.strip() else 'حوادث الدمج: ?'}")
    if code != 0:
        fails.append("اختبار حادثتي الدمج فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_qiyas_d.py"])
    report.append(f"٥ذ منفّذ القياس المسجَّل: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار منفّذ القياس المسجَّل فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_qawaid.py"])
    report.append(f"٥ض جدول القواعد (الأسماء الستّة): {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار جدول القواعد فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_waqi.py"])
    report.append(f"٥ظ الواقع المختوم والتعريفات: {out.strip().splitlines()[-1] if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار الواقع المختوم فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_nabt_bridge.py"])
    report.append(f"٥ NABT الجسر التنفيذي: {'نجح' if code == 0 else 'فشل'}")
    if code != 0:
        fails.append("اختبار جسر NABT فشل:\n" + out[-1500:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_jaza.py"])
    report.append(f"٥ص {out.strip().splitlines()[-1] if out.strip() else 'ضابط باب الجزاء: ?'}")
    if code != 0:
        fails.append("اختبار ضابط باب الجزاء فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_nafy.py"])
    report.append(f"٥ص٢ {out.strip().splitlines()[-1] if out.strip() else 'ضابط نفي الفعل: ?'}")
    if code != 0:
        fails.append("اختبار ضابط نفي الفعل فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_fa.py"])
    report.append(f"٥ص٣ {out.strip().splitlines()[-1] if out.strip() else 'ضابط باب الفاء: ?'}")
    if code != 0:
        fails.append("اختبار ضابط باب الفاء فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_majari.py"])
    report.append(f"٥ص٤ {out.strip().splitlines()[-1] if out.strip() else 'ضابط مجاري أواخر الكلم: ?'}")
    if code != 0:
        fails.append("اختبار ضابط مجاري أواخر الكلم فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_waqf.py"])
    report.append(f"٥ص٥ {out.strip().splitlines()[-1] if out.strip() else 'ضابط الوقف: ?'}")
    if code != 0:
        fails.append("اختبار ضابط الوقف فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_jaza2.py"])
    report.append(f"٥ص٦ {out.strip().splitlines()[-1] if out.strip() else 'ضابط بقيّة أبواب الجزاء: ?'}")
    if code != 0:
        fails.append("اختبار ضابط بقيّة أبواب الجزاء فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_nass.py"])
    report.append(f"٥ص٧ {out.strip().splitlines()[-1] if out.strip() else 'ضابط من النصّ إلى الإطار: ?'}")
    if code != 0:
        fails.append("اختبار ضابط من النصّ إلى الإطار فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_sakk.py"])
    report.append(f"٥ص٨ {out.strip().splitlines()[-1] if out.strip() else 'ضابط صكّ الجملة: ?'}")
    if code != 0:
        fails.append("اختبار ضابط صكّ الجملة فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_abniya.py"])
    report.append(f"٥ص١٢ {out.strip().splitlines()[-1] if out.strip() else 'ضابط الأبنية: ?'}")
    if code != 0:
        fails.append("اختبار ضابط الأبنية فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_mawsul.py"])
    report.append(f"٥ص١١ {out.strip().splitlines()[-1] if out.strip() else 'ضابط الموصول: ?'}")
    if code != 0:
        fails.append("اختبار ضابط الموصول فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_ishara.py"])
    report.append(f"٥ص٩ {out.strip().splitlines()[-1] if out.strip() else 'ضابط أسماء الإشارة: ?'}")
    if code != 0:
        fails.append("اختبار ضابط أسماء الإشارة فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_khabar.py"])
    report.append(f"٥ص١٣ {out.strip().splitlines()[-1] if out.strip() else 'ضابط الخبر: ?'}")
    if code != 0:
        fails.append("اختبار ضابط الخبر فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_damir.py"])
    report.append(f"٥ص١٠ {out.strip().splitlines()[-1] if out.strip() else 'ضابط الضمير: ?'}")
    if code != 0:
        fails.append("اختبار ضابط الضمير فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_tasis.py"])
    report.append(f"٥ر٢ {out.strip().splitlines()[-1] if out.strip() else 'شبكة الدلالة: ?'}")
    if code != 0:
        fails.append("اختبار شبكة الدلالة فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_tawatur.py"])
    report.append(f"٥ر٣ {out.strip().splitlines()[-1] if out.strip() else 'التواتر بشجرة النقل: ?'}")
    if code != 0:
        fails.append("اختبار التواتر بشجرة النقل فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_qisma.py"])
    report.append(f"٥ر٤ {out.strip().splitlines()[-1] if out.strip() else 'جدول القسمة: ?'}")
    if code != 0:
        fails.append("اختبار جدول القسمة فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_tahsil.py"])
    report.append(f"٥ت٢ {out.strip().splitlines()[-1] if out.strip() else 'التحصيل: ?'}")
    if code != 0:
        fails.append("اختبار التحصيل فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_al_lam.py"])
    report.append(f"٥ت٩ {out.strip().splitlines()[-1] if out.strip() else 'الموصولات مع لامٍ مشدَّدة: ?'}")
    if code != 0:
        fails.append("اختبار الموصولات مع لامٍ مشدَّدة فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_silsila.py"])
    report.append(f"٥ت٧ {out.strip().splitlines()[-1] if out.strip() else 'سلسلة الشهادات: ?'}")
    if code != 0:
        fails.append("اختبار سلسلة الشهادات فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_athar.py"])
    report.append(f"٥ت٨ {out.strip().splitlines()[-1] if out.strip() else 'أثر العقد: ?'}")
    if code != 0:
        fails.append("اختبار أثر العقد فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_mudir.py"])
    report.append(f"٥ت١٠ {out.strip().splitlines()[-1] if out.strip() else 'مدير الوكلاء: ?'}")
    if code != 0:
        fails.append("اختبار مدير الوكلاء فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_sual.py"])
    report.append(f"٥ت١١ {out.strip().splitlines()[-1] if out.strip() else 'تجربة الجواب: ?'}")
    if code != 0:
        fails.append("اختبار تجربة الجواب فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_ntp_mukhassas.py"])
    report.append(f"٥ت١٦ {out.strip().splitlines()[-1] if out.strip() else 'NTP على المخصّص: ?'}")
    if code != 0:
        fails.append("اختبار NTP على المخصّص فشل:\n" + out[-1500:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_sim_aql.py"])
    report.append(f"٥ت١٥ {out.strip().splitlines()[-1] if out.strip() else 'SIM-AQL: ?'}")
    if code != 0:
        fails.append("اختبار SIM-AQL فشل:\n" + out[-1500:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_jalb.py"])
    report.append(f"٥ت١٢ {out.strip().splitlines()[-1] if out.strip() else 'جلب المودَعات: ?'}")
    if code != 0:
        fails.append("اختبار جلب المودَعات فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_a116.py"])
    report.append(f"٥ت١٣ {out.strip().splitlines()[-1] if out.strip() else 'A116: ?'}")
    if code != 0:
        fails.append("اختبار A116 المستورد فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_tafkir.py"])
    report.append(f"٥ت١٤ {out.strip().splitlines()[-1] if out.strip() else 'محرّك المصفوفات المعرفيّة: ?'}")
    if code != 0:
        fails.append("اختبار محرّك المصفوفات المعرفيّة فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_muhakat.py"])
    report.append(f"٥ت١٧ {out.strip().splitlines()[-1] if out.strip() else 'محاكاة العقل: ?'}")
    if code != 0:
        fails.append("اختبار محاكاة العقل فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_dhakira.py"])
    report.append(f"٥ت١٨ {out.strip().splitlines()[-1] if out.strip() else 'الذاكرة الدنيا: ?'}")
    if code != 0:
        fails.append("اختبار الذاكرة الدنيا فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_jabr.py"])
    report.append(f"٥ت١٩ {out.strip().splitlines()[-1] if out.strip() else 'الجبر التدريجي: ?'}")
    if code != 0:
        fails.append("اختبار الجبر التدريجي فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_hankel.py"])
    report.append(f"٥ت٢٠ {out.strip().splitlines()[-1] if out.strip() else 'مصفوفة هانكل: ?'}")
    if code != 0:
        fails.append("اختبار مصفوفة هانكل فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_rabt_mufradat.py"])
    report.append(f"٥ت٢١ {out.strip().splitlines()[-1] if out.strip() else 'ربط المفرد بالمفرد: ?'}")
    if code != 0:
        fails.append("اختبار ربط المفرد بالمفرد فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_qiyas_rawabit.py"])
    report.append(f"٥ت٢٢ {out.strip().splitlines()[-1] if out.strip() else 'قياس الروابط: ?'}")
    if code != 0:
        fails.append("اختبار منفّذ قياس الروابط فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_bitat.py"])
    report.append(f"٥ت٢٣ {out.strip().splitlines()[-1] if out.strip() else 'البتّات وNAND: ?'}")
    if code != 0:
        fails.append("اختبار البتّات وNAND فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_mizan.py"])
    report.append(f"٥ت٢٤ {out.strip().splitlines()[-1] if out.strip() else 'الميزان الصرفي: ?'}")
    if code != 0:
        fails.append("اختبار الميزان الصرفي فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_c2.py"])
    report.append(f"٥ت٢٥ {out.strip().splitlines()[-1] if out.strip() else 'مستخرج C2: ?'}")
    if code != 0:
        fails.append("اختبار مستخرج تشغيل C2 فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_hadaf.py"])
    report.append(f"٥ت٢٨ {out.strip().splitlines()[-1] if out.strip() else 'هدف التعلّم: ?'}")
    if code != 0:
        fails.append("اختبار هدف التعلّم فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_naqs.py"])
    report.append(f"٥ت٢٧ {out.strip().splitlines()[-1] if out.strip() else 'نقص الوراثة: ?'}")
    if code != 0:
        fails.append("اختبار نقص الوراثة فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_jami.py"])
    report.append(f"٥ت٣٣ {out.strip().splitlines()[-1] if out.strip() else 'البرهان الجامع: ?'}")
    if code != 0:
        fails.append("اختبار البرهان الجامع فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_marifa.py"])
    report.append(f"٥ت٣٤ {out.strip().splitlines()[-1] if out.strip() else 'المعرفة المحسوبة: ?'}")
    if code != 0:
        fails.append("اختبار المعرفة المحسوبة على كلّ ثنائيّ فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_nabt65.py"])
    report.append(f"٥ت٢٥ {out.strip().splitlines()[-1] if out.strip() else 'استخراج baseline_v0: ?'}")
    if code != 0:
        fails.append("اختبار استخراج baseline_v0 فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_mabni.py"])
    report.append(f"٥ت٢٦ {out.strip().splitlines()[-1] if out.strip() else 'المبني جبرا: ?'}")
    if code != 0:
        fails.append("اختبار المبني جبرا فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_athar_dabit.py"])
    report.append(f"٥ص١٤ {out.strip().splitlines()[-1] if out.strip() else 'ضابط أثر العقد: ?'}")
    if code != 0:
        fails.append("اختبار ضابط أثر العقد فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_tahlil.py"])
    report.append(f"٥ص١٥ {out.strip().splitlines()[-1] if out.strip() else 'ضابط قراءة الجملة: ?'}")
    if code != 0:
        fails.append("اختبار ضابط قراءة الجملة بالعوامل فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_haml_jins.py"])
    report.append(f"٥ص١٦ {out.strip().splitlines()[-1] if out.strip() else 'ضابط الحمل من الجنس: ?'}")
    if code != 0:
        fails.append("اختبار ضابط الحمل من الجنس فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_tawlid.py"])
    report.append(f"٥ص١٧ {out.strip().splitlines()[-1] if out.strip() else 'ضابط نواة التوليد: ?'}")
    if code != 0:
        fails.append("اختبار ضابط نواة التوليد فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_intrubiya.py"])
    report.append(f"٥ت٣ {out.strip().splitlines()[-1] if out.strip() else 'الإنتروبيا: ?'}")
    if code != 0:
        fails.append("اختبار هيكل الإنتروبيا فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_ibdal.py"])
    report.append(f"٥ص٩ {out.strip().splitlines()[-1] if out.strip() else 'ضابط الإبدال: ?'}")
    if code != 0:
        fails.append("اختبار ضابط الإبدال فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_qiyas_intrubiya.py"])
    report.append(f"٥ت٤ {out.strip().splitlines()[-1] if out.strip() else 'القياسُ المسجَّل: ?'}")
    if code != 0:
        fails.append("اختبار القياس المسجَّل فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_nabt_tadqiq.py"])
    report.append(f"٥ت٥ {out.strip().splitlines()[-1] if out.strip() else 'تدقيق Nabt: ?'}")
    if code != 0:
        fails.append("اختبار تدقيق Nabt فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_sabq_tajmid.py"])
    report.append(f"٥ت٦ {out.strip().splitlines()[-1] if out.strip() else 'سبقُ التجميد: ?'}")
    if code != 0:
        fails.append("اختبار سبق التجميد فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_tadqiq_tamm.py"])
    report.append(f"٥خ {out.strip().splitlines()[-1] if out.strip() else 'تمامُ التدقيق: ?'}")
    if code != 0:
        fails.append("اختبار تمام التدقيق فشل:\n" + out[-800:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_wiratha.py"])
    report.append(f"٥خ٣ {out.strip().splitlines()[-1] if out.strip() else 'الوراثةُ الصنفيّة: ?'}")
    if code != 0:
        fails.append("اختبار الوراثة الصنفيّة فشل:\n" + out[-1500:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_tawzif.py"])
    report.append(f"٥خ٤ {out.strip().splitlines()[-1] if out.strip() else 'التوظيف: ?'}")
    if code != 0:
        fails.append("اختبار التوظيف فشل:\n" + out[-1500:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_hisab.py"])
    report.append(f"٥خ٢ {out.strip().splitlines()[-1] if out.strip() else 'الحسابُ الصنفيّ: ?'}")
    if code != 0:
        fails.append("اختبار الحساب الصنفيّ فشل:\n" + out[-1500:])
    code, out = run([sys.executable, "-I", "tahaqquq/test_sura.py"])
    report.append(f"٥غ سرعة الفاحص (نموٌّ غير تربيعيّ): {' · '.join(out.strip().splitlines()) if out.strip() else '?'}")
    if code != 0:
        fails.append("اختبار نموّ زمن الفاحص فشل:\n" + out[-800:])
    mdir = os.environ.get("MUDAA_DIR")
    if mdir and os.path.isdir(mdir):
        code, out = run([sys.executable, "-I", "mudaat/idaa.py", "tahaqqaq", mdir])
        report.append(f"٥د بصمات المودَعات الحاضرة: {out.count('مطابق')} مطابق، {out.count('تغيّر')} تغيّر")
        if code != 0:
            fails.append("مودَع تغيّرت بصمته:\n" + out)


def ijlab(d):
    """مخرجُ `mudaat/jalb.py` على المجلّد d سطورًا (عمليّةٌ منفصلة بمهلة ساعة). يُستبدل في الاختبار."""
    r = subprocess.run([sys.executable, "-I", os.path.join(ROOT, "mudaat", "jalb.py"), d], cwd=ROOT,
                       capture_output=True, text=True, timeout=3600)
    return r.stdout.strip().splitlines()


def hayyi_mudaat(report, fails):
    """٠. المودَعات قبل كلّ شيء (أمرُ المالك 2026-11-20، 05:57: «لا زال كل شي لم يسجل ومعظم النتائج صفر … نفذ كل ما يلزم»):
    إن لم يُعيَّن MUDAA_DIR فمجلّدُه `.mudaa/` في المستودع (لا يُرفع: .gitignore)، ويجلب `mudaat/jalb.py` إليه كلَّ ما له مصدرٌ ببصمته
    المختومة؛ وMUDAA_MUKHASSAS من MUDAA_DIR إن حضر المخصّص فيه. وما لا جلبَ له يُطبع باسمه (لا يُفترض ولا يُصنع).
    ويعيد ما له مصدرٌ ولم يُجلب (أسطرَ «غائب:» و«مرفوض»، أو تعذّرَ الجلب نفسِه) — فشلٌ في البند ٠ باسمه، وبه يُرفض البند ٦ (حارسُ
    المودَعات، رأسُ البند ٦)؛ و«غائبٌ بلا جلب» (بايتاتُه عند المالك وحده) ليس منه."""
    if not os.environ.get("MUDAA_DIR"):
        os.environ["MUDAA_DIR"] = os.path.join(ROOT, ".mudaa")
    d = os.environ["MUDAA_DIR"]
    os.makedirs(d, exist_ok=True)
    try:
        sutur = ijlab(d)
        khulasa = sutur[-1] if sutur else "?"
        marfud = [l for l in sutur if l.startswith("مرفوض") or l.startswith("غائب:")]
        report.append(f"٠ المودَعات: {khulasa}" + (f"؛ لم يُجلب: {' · '.join(marfud)}" if marfud else ""))
        ghaib = [l.split(":", 1)[1].split("—")[0].strip() for l in sutur if l.startswith("غائبٌ بلا جلب")]
        if ghaib:
            report.append(f"٠أ مختومٌ لا مصدرَ لجلبه (بايتاتُه عند المالك وحده): {'، '.join(ghaib)}")
        if not any(l.startswith("الجلب:") for l in sutur):
            marfud = marfud + ["الجلبُ لم يطبع خلاصتَه (الجلب: …)"]
    except (OSError, subprocess.TimeoutExpired) as e:
        report.append(f"٠ المودَعات: لم يُشغَّل الجلب ({e})")
        marfud = [f"لم يُشغَّل الجلب ({e})"]
    if marfud:
        fails.append("البند ٠: مودَعاتٌ لها مصدرٌ لم تُجلب (فاختباراتُها تتخطّى نفسَها ولا تقتل طفراتِها): " + " · ".join(marfud))
    m = os.path.join(d, "mukhassas.txt")
    if not os.environ.get("MUDAA_MUKHASSAS") and os.path.exists(m):
        os.environ["MUDAA_MUKHASSAS"] = m
    return marfud


def main():
    try:
        faqat, qism = khiyarat(sys.argv[1:])
    except ValueError as e:
        print(f"البوّابة: {e}", file=sys.stderr, flush=True)
        sys.exit(2)
    fails, report = [], []
    naqs_mudaat = hayyi_mudaat(report, fails)
    # تنقيةُ المبنيّ القديم قبل البناء (بروتوكول الدمج ٣): أثرٌ في .lake لوحدةٍ بلا مصدر يُرضي lake env lean ويخدع ٣ و٥خ؛
    # ضُبط على main في 37593b9، وفي نسخة test_khattaf (وحدةٌ مؤقّتة تُحذف بعد بنائها). فتُحذف هنا، وما بقي منها يرفضه ٥خ باسمه.
    run([sys.executable, "-I", "scripts/tanqiyat_bina.py"])
    code, out = run(["lake", "build"])
    report.append(f"١ البناء: {'نجح' if code == 0 else 'فشل'}")
    if code != 0:
        fails.append("lake build فشل:\n" + out[-1500:])

    if faqat:
        report.append("٢–٥ تُركت بطلب (--tafrat-faqat)")
    else:
        bunud_2_5(report, fails)

    if "--bila-tafrat" not in sys.argv:
        with open(os.path.join(ROOT, "tahaqquq", "tafrat.json"), encoding="utf-8") as f:
            tafrat = json_bila_takrar(f.read())
        if qism:
            tafrat = qism_tafrat(tafrat, *qism)
        code_h, out_h = run([sys.executable, "-I", "tahaqquq/test_hawadith.py"])
        rufida6 = code_h != 0 or TAKHATTI_HAWADITH in out_h   # البند ٦ مرفوضٌ باسمه: بلا تاريخ الحوادث، أو بلا مودَعٍ له مصدر
        if rufida6:
            report.append("٦ الطفرات: لم تُشغَّل (test_hawadith.py لم يجرِ ويمرّ على الشجرة بلا طفرة)")
            fails.append("البند ٦ يحتاج test_hawadith.py يجري ويمرّ على الشجرة بلا طفرة (تاريخُ الحوادث، fetch-depth: 0)، وP237 لا "
                         f"يقتلها غيرُه؛ خرج {code_h}:\n" + out_h[-400:])
            tafrat = []
        elif naqs_mudaat:   # حارسُ المودَعات (رأسُ البند ٦): طفرةٌ قاتلُها اختبارٌ يتخطّى نفسَه بغياب مودَعٍ ليست مقتولة
            rufida6 = True
            report.append(f"٦ الطفرات: لم تُشغَّل (مودَعاتٌ لها مصدرٌ لم تُجلب: {' · '.join(naqs_mudaat)})")
            fails.append("البند ٦ يحتاج كلَّ مودَعٍ له مصدر (اختباراتُه تتخطّى نفسَها بغيابه فتعيش طفراتُها بصمت)؛ أعد الجلب "
                         "(mudaat/jalb.py) أو عيّن MUDAA_DIR وفيه المودَعات")
            tafrat = []
        alive, ghayr = [], []
        for t in tafrat:
            tmp = tempfile.mkdtemp()
            dst = os.path.join(tmp, "p")
            # تُنسخ مخرجات البناء (.lake) أيضًا ليكون بناء الطفرة تدريجيًّا لا من الصفر
            shutil.copytree(ROOT, dst, ignore=shutil.ignore_patterns("__pycache__", "mustakshif", "jalsa_haqiqiyya_out"))
            # لا كتابةَ بطفرةٍ معيبة: يُحكم على المستودع نفسِه (النسخُ يحوّل الرابطَ الرمزيّ ملفًّا)، ثمّ على النسخة
            ayb = ayb_tafra(t, ROOT) or ayb_tafra(t, dst)
            if ayb:
                ism = t.get("ism") if isinstance(t, dict) else repr(t)
                alive.append(f"{ism} (٤ب: {ayb})")
                shutil.rmtree(tmp)
                continue
            path = masar_tafra(t, dst)
            s = open(path, encoding="utf-8").read()
            open(path, "w", encoding="utf-8").write(s.replace(t["min"], t["ila"], 1))
            code, out = run(["lake", "build"], cwd=dst)
            sabab_ghayr = ghayr_mahsum_bina(code, out)
            for x in IKHTIBARAT_TAFRAT:
                if code != 0:
                    break
                code, _ = run([sys.executable, "-I", x], cwd=dst)
                sabab_ghayr = ghayr_mahsum_ikhtibar(x, code)
            if sabab_ghayr:
                ghayr.append(f"{t['ism']} ({sabab_ghayr})")
            elif code == 0:
                alive.append(t["ism"])
            shutil.rmtree(tmp)
        wasf = f" (القسم {qism[0]} من {qism[1]})" if qism else ""
        if not rufida6:
            report.append(f"٦ الطفرات{wasf}: قُتلت {len(tafrat) - len(alive) - len(ghayr)} من {len(tafrat)}"
                          + (f"، وغيرُ محسومة {len(ghayr)}" if ghayr else ""))
        if alive:
            fails.append("طفرات عاشت: " + "، ".join(alive))
        if ghayr:
            fails.append("طفرات غيرُ محسومة (لا قتلٌ ولا حياة؛ تُعاد): " + "، ".join(ghayr))
    else:
        report.append("٦ الطفرات: تُركت بطلب (--bila-tafrat)")

    print("\n".join(report), flush=True)   # التقرير أوّلًا ثمّ الأسباب، بترتيبٍ واحد حين يُجمع المخرجان (2>&1) في الخطّاف
    if fails:
        print("\n".join(fails), file=sys.stderr, flush=True)
        sys.exit(2)
    sys.exit(0)


if __name__ == "__main__":
    main()
