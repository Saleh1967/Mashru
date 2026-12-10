/-
  Madlul/MizanSarfi.lean — الميزانُ الصرفيّ: الأوزانُ التسعة ومعانيها بأسطرها في الكتاب، ومقابلتُها بالعمود الثاني من مرفق المالك، ووصلُها
  بتحويلات الأدوار في `Madlul/Shabaka.lean`.

  **الطلب.** قولُ المالك في الجلسة 2026-12-10 (01:21 بتوقيت عمّان) على مرفقه: «نفذ في mashru واعتمد واختم هذا هو الدستور المحدث».
  والمرفقُ اليوم مودَعٌ مختوم «معلومات-سابقة» (`mizan_anmat18.txt`، ‏4d67e67d…)، باسمٍ وضعه البنّاء من ألفاظ المرفق.
  وعُرضت على المالك أربعةُ أسئلة (فقدُ القابليّة، والنِّسَب، والبداية، ومعنى الختم) فلم يصل جوابُها مرّتين، فمضى البنّاءُ بالخيار الموصى به في
  كلٍّ وأبلغه به: فقدُ القابليّة «لا حكم» (الدستور م13 وم16)، والأنماطُ الثمانية عشر تصنيفٌ ثانٍ يُبنى بعدُ، والبدايةُ جدولُ الأوزان، والمرفقُ
  مرجعٌ مختوم. وهذه قراءةُ البنّاء تنتظر إمضاءَ المالك، **وتخالف لفظَه في اثنتين:**
  - قال «هذا هو الدستور المحدث»، وعدّه البنّاءُ مرجعًا لا مادّةً في الدستور.
  - وقال «اعتمد»، والمرفقُ يرفض بغياب القابليّة (أسطرُه 87–94، و«مرفوض ببوابة القابلية» س176)؛ وجعل البنّاءُ فقدَها «لا حكم».
  وعدُّ القطعة خارج الضابط المجمَّد (جدولٌ بأسطر مصادره وبرهانٌ على تحويلاتٍ قائمة، لا دالّةٌ تحكم على نصٍّ مُدخَل) قراءتُه كذلك.

  **ما في الملفّ.**
  (١) `Wazn`: الأوزانُ التسعة بصفوف جدول المرفق (أسطرُه 8–16؛ والصفُّ الأوّل «فَعَلَ / فَعِلَ» وزنٌ واحد كما في المرفق).
  (٢) `asanid`: معاني الأوزان في الكتاب (`sibawayhi.txt`)، لكلّ معنًى سطرٌ بلفظه. وليست كلَّ ما في الأبواب المقروءة (انظر «الحدود»).
  (٣) `asanidMilaf`: معاني الأوزان في العمود الثاني من جدول المرفق (رأسُه س7: «الدالة الصرفية (نوع القابلية \(\Pi \))»)، بلفظه وسطره.
  (٤) المقابلة بين الجدولين وحدهما: `milaf_bila_sanad` (ما في `asanidMilaf` لا في `asanid`)، و`asanid_la_milaf` (ما في `asanid` لا في
      `asanidMilaf`). وأعمدةُ المرفق الأخرى لا تدخل المقابلة؛ ففيها مثلًا «تاء المشاركة/التظاهر» في صفّ تفاعَلَ (س15)، و«أو الحكم بصفة قائمة»
      في صفّ استفعَلَ (س16).
  (٥) الوصلُ بـ`Madlul/Shabaka.lean`: المعنى الذي له تحويلٌ على الأدوار (`uslubOf`). وفي المرفق (س18) «الضابط السيبويهي»:
      - أفعَلَ ينقل الفاعلَ مفعولًا (`afala_naql`).
      - وانفعَلَ يجعل المفعولَ فاعلًا ولا يُبقي فاعلَ الأصل إلّا إن كان هو مفعولَه (`infaala_naql`).
      - والمشاركةُ في `sharik` ذاتُ مفعول (`sharik_mafool`)، فهي «فاعلته» لا «تفاعلنا» الذي «لا يتعدى الفعل إلى منصوب» (س16582–16583).

  **خلافٌ معلَن مع `Madlul/Shabaka.lean`، والقرارُ للمالك.** هناك (س80) `Uslub.musharaka` «المشاركة (فاعَل/تفاعَل)» وفي توثيق `sharik`
  «(لسان س18424: ضاربه، تضاربا)»، و`sharik` لا يكون إلّا بمفعول. والكتابُ في تفاعلت: «ولا يجوز أن يكون معملا في مفعول» (س16582). فلا يُعطى هنا
  تفاعَلَ في معنى المشاركة تحويلَ `sharik` (`uslubOf .musharakaLazima = none`). ولذلك صدقُ `lazim_kitab` في تفاعَلَ فحصُ اتّساقٍ بالبناء، لا كشف.

  **ما وجده البنّاء في المرفق على المصادر.**
  - «هذا باب الفاعل الذي يتعداه فعله إلى مفعول» (الكتاب س332، والبابُ إلى س397) لا يذكر فعَلَ ولا أفعَلَ وزنين.
  - ولا بابَ في الكتاب اسمُه «افتعلت وانفعلت» (0 في `sibawayhi.txt`). وأقربُه: «هذا باب ما طاوع الذي فعله على فعل وهو يكون على انفعل وافتعل»
    (س16543)، و«هذا باب افتراق فعلت وأفعلت في الفعل للمعنى» (س16436).
  - والمرفقُ يجعل فاعَلَ للتبادل: «قابلية التبادل والتفاعل الثنائي» و«كل منهما فاعل ومفعول في آنٍ» (س12)؛ والكتابُ: «وقد تجيء فاعلت لا
    تريد بها عمل اثنين» (س16576–16577).
  - ويمثّل المرفقُ بـ«استحجر» لشرط «قابلية الطلب أو التقدير الذهني» (س16)، واللسانُ: «واستحجر الطين: صار» (س77693).

  **ما لم يُبنَ.** بوّابةُ القابليّة (المرفق، أسطرُه 87–94) — حكمٌ على تركيبٍ فيلزمه الضابطُ المجمَّد، وحكمُها عند فقد القابليّة على قراءة
  البنّاء «لا حكم» لا رفض (`Jisr/QabiliyyaJins.lean` `laHukm_bila_qabiliyya`)؛ والأنماطُ الثمانية عشر؛ وقراءةُ الوزن من الخلايا؛ والوصلُ
  بالقارئ والمحرّك.

  **الحدود.**
  - **المعاني ليست حاصرة.** هي ما سجّله البنّاء من «باب الفاعل الذي يتعداه فعله» (س339–340) وأبواب الأفعال المزيدة (س16436–16666)، وليست كلَّ
    ما فيها. وممّا لم يُسجَّل: «سقيته ورعيته أي قلت له سقاك الله ورعاك الله» (س16472)، و«وقد يجيء فعلت وأفعلت المعنى فيهما واحد» (س16498)،
    و«قد يجيء الشيء على أفعلت لا يستعمل غيره» (س16500)، و«وأغفلت إذا أخبرت أنك تركت شيئا ووصلت غفلتك إليه» (س16507)، و«وقد دخل استفعل ههنا قالوا
    تعظم واستعظم» (س16611). ولا يُدّعى غيابُ معنًى عن الكتاب إلّا ما بُحث بلفظه: «التدرج» و«تزايد» (0 في `sibawayhi.txt`).
  - **أسماءُ المعاني ونسبتُها قراءاتُ البنّاء:**
    - المعنى تسميتُه لما بعد «أي» و«إذا أردت» و«يريد» في النصّ.
    - و«الحدث» للمجرّد من س340، والنصُّ في «الفعل الذي لا يتعدى» عامّةً (س339–340).
    - و«الغريزة» لفَعُلَ من س16450، والنصُّ «فكأنهما غريزة» في «سرع وبطؤ» وحدهما (س16449–16450). وأقربُ نصٍّ عامّ: «كما أن فعلت لا يتعدى إلى
      مفعول» (س16661)، وهو غيرُ مشكول.
    - والأمثلةُ غيرُ مشكولة، فنسبةُ «فرحته» (س16441) و«فسقته» (س16471) إلى فعَّلَ قراءةٌ. وأمّا «كسرته» (س16530) فيعيّنها عنوانُ بابها: «هذا باب
      دخول فعلت على فعلت لا يشركه في ذلك أفعلت» (س16529).
    - ومطابقةُ المرفق: «النسبة» = «سميته» (س16471)، و«الاكتساب» = «اكتسب» (س16638)، و«التبادل» = «فاعلته فقد كان من غيرك إليك مثل ما كان منك
      إليه» (س16569).
    - وعدمُ المطابقة قرارٌ أيضًا: «التدرج الجماعي» غيرُ «فعل اثنين فصاعدا» (س16582)، و«الصيرورة الاعتقادية» غيرُ الوجدان والتحوّل
      (س16594، س16605). ومنهما يخرج `milaf_bila_sanad`.
  - **والوصلُ بنموذج:** تحويلاتُ `Shabaka` كتبها البنّاء (تعيينٌ معلَن هناك)، فالوصلُ وصلٌ بنموذج لا برهانٌ على اللغة (الدستور م17).

  **المبرهنات** بالمعيار الموحَّد (`Nizam/Asas.lean`): 3 تعريفيّة (`afala_naql`، `infaala_naql`، `sharik_mafool`: فكُّ `addi`/`tawi`/`sharik`
  وتفكيكُ الحالات)، و5 على الشاهد (`uslubWazn_qiyam`، `milaf_bila_sanad`، `asanid_la_milaf`، `lazim_kitab`، `asanid_mutamayyiza`). المسلّمات:
  الثلاثُ المسموحة. ويطبع الجدولَ والمقابلةَ التنفيذيُّ `mizan` (`Qari/Mizan.lean`). ويطابق `tahaqquq/test_mizan.py` الأسطرَ على المودَعات،
  وجداولُه في ١ نسخةٌ يدويّة لجداول Lean (مرآة).
-/
import Madlul.Shabaka

set_option autoImplicit false

namespace Madlul
namespace MizanSarfi
open Shabaka

/-! ## ١. الأوزانُ ومعانيها -/

/-- الأوزانُ التسعة بصفوف جدول المرفق (أسطرُه 8–16). -/
inductive Wazn | mujarrad | faula | afala | faala | faaala | infaala | iftaala | tafaala | istafala
deriving DecidableEq, Repr

/-- لفظُ الوزن كما في المرفق بايتًا (يطابقه `tahaqquq/test_mizan.py` على سطره إن حضر المودَع). -/
def Wazn.lafz : Wazn → String
  | .mujarrad => "فَعَلَ / فَعِلَ" | .faula => "فَعُلَ" | .afala => "أَفْعَلَ" | .faala => "فَعَّلَ" | .faaala => "فَاعَلَ"
  | .infaala => "اِنْفَعَلَ" | .iftaala => "اِفْتَعَلَ" | .tafaala => "تَفَاعَلَ" | .istafala => "اِسْتَفْعَلَ"

/-- الأوزانُ بترتيب المرفق. -/
def awzan : List Wazn := [.mujarrad, .faula, .afala, .faala, .faaala, .infaala, .iftaala, .tafaala, .istafala]

/-- معاني الأوزان: ما في الكتاب (بسطره في `asanid`)، وما في المرفق وحده (`tadarruj`، `sayruraItiqadiyya`). -/
inductive Maana
  | huduth | thubut | tadiya | takthir | nisba | musharakaMutaaddiya | binaa | musharakaLazima
  | mutawaa | ittikhadh | iktisab | tazahur | wijdan | talab
  | taarid | jaalLahu | sahib | istihqaq | hin | tahawwul
  | tadarruj | sayruraItiqadiyya
deriving DecidableEq, Repr

/-- اسمُ المعنى (تسميةُ البنّاء). -/
def Maana.ism : Maana → String
  | .huduth => "الحدث" | .thubut => "الغريزة" | .tadiya => "التصيير" | .takthir => "التكثير" | .nisba => "النسبة"
  | .musharakaMutaaddiya => "المشاركة المتعدية" | .binaa => "بناءٌ بلا معنى الباب" | .musharakaLazima => "المشاركة اللازمة"
  | .mutawaa => "المطاوعة" | .ittikhadh => "الاتخاذ" | .iktisab => "الاكتساب" | .tazahur => "التظاهر" | .wijdan => "الوجدان"
  | .talab => "الطلب" | .taarid => "التعريض" | .jaalLahu => "الجعل له" | .sahib => "الصيرورة صاحبا" | .istihqaq => "الاستحقاق"
  | .hin => "الدخول في الحين" | .tahawwul => "التحول" | .tadarruj => "التدرج الجماعي"
  | .sayruraItiqadiyya => "الصيرورة الاعتقادية"

/-- سندُ معنًى لوزنٍ: الملفُّ المختوم، والسطر، ولفظُه. -/
structure Sanad where
  wazn : Wazn
  maana : Maana
  masdar : String
  satr : Nat
  nass : String
deriving DecidableEq, Repr

/-- **المعاني في الكتاب بأسطرها**، مرتّبةً بالوزن ثمّ بالسطر (يطابقها `tahaqquq/test_mizan.py` على المودَع). -/
def asanid : List Sanad := [
  ⟨.mujarrad, .huduth, "sibawayhi.txt", 340, "لأنه إنما يذكر ليدل على الحدث"⟩,
  ⟨.faula, .thubut, "sibawayhi.txt", 16450, "غريزة كقولك خف وثقل ولا تعديهما إلى شيء"⟩,
  ⟨.afala, .tadiya, "sibawayhi.txt", 16437, "فإذا أخبرت أن غيره صيره إلى شيء من هذا قلت أخرجه"⟩,
  ⟨.afala, .taarid, "sibawayhi.txt", 16479, "على أن تعرضه لأمر وذلك قولك أقتلته أي عرضته للقتل"⟩,
  ⟨.afala, .jaalLahu, "sibawayhi.txt", 16480, "وأقبرته جعلت له قبرا"⟩,
  ⟨.afala, .sahib, "sibawayhi.txt", 16483, "وتقول أجرب الرجل وأنحز وأحال أي صار صاحب"⟩,
  ⟨.afala, .istihqaq, "sibawayhi.txt", 16488, "وأقطع أي قد استحق أن"⟩,
  ⟨.afala, .wijdan, "sibawayhi.txt", 16491, "أحمدته فتقول وجدته مستحقا للحمد مني"⟩,
  ⟨.afala, .hin, "sibawayhi.txt", 16519, "في حين صبح ومساء وسحر"⟩,
  ⟨.faala, .tadiya, "sibawayhi.txt", 16441, "فرح وفرحته وإن شئت قلت أفرحته"⟩,
  ⟨.faala, .nisba, "sibawayhi.txt", 16471, "فسقته وزنيته أي سميته بالزنى والفسق"⟩,
  ⟨.faala, .takthir, "sibawayhi.txt", 16530, "فإذا أردت كثرة العمل قلت كسرته وقطعته"⟩,
  ⟨.faaala, .musharakaMutaaddiya, "sibawayhi.txt", 16569, "إذا قلت فاعلته فقد كان من غيرك إليك مثل ما كان منك إليه"⟩,
  ⟨.faaala, .binaa, "sibawayhi.txt", 16577, "فاعلت لا تريد بها عمل اثنين"⟩,
  ⟨.infaala, .mutawaa, "sibawayhi.txt", 16544, "كسرته فانكسر"⟩,
  ⟨.infaala, .binaa, "sibawayhi.txt", 16663, "وهذا موضع قد يستعمل فيه انفعلت وليس مما"⟩,
  ⟨.iftaala, .mutawaa, "sibawayhi.txt", 16545, "وغممته فاغتم"⟩,
  ⟨.iftaala, .musharakaLazima, "sibawayhi.txt", 16584, "وقد يشركه افتعلنا فتريد بهما معنى واحدا"⟩,
  ⟨.iftaala, .ittikhadh, "sibawayhi.txt", 16633, "اشتوى القوم أي اتخذوا شواء"⟩,
  ⟨.iftaala, .binaa, "sibawayhi.txt", 16635, "وقد يبنى على افتعل ما لا يراد به شيء من ذلك"⟩,
  ⟨.iftaala, .iktisab, "sibawayhi.txt", 16638, "وأما اكتسب فهو التصرف والطلب والاجتهاد"⟩,
  ⟨.tafaala, .mutawaa, "sibawayhi.txt", 16550, "وفي فاعلته فتفاعل وذلك نحو ناولته فتناول"⟩,
  ⟨.tafaala, .musharakaLazima, "sibawayhi.txt", 16582, "يكون إلا وأنت تريد فعل اثنين فصاعدا ولا يجوز أن يكون معملا في مفعول"⟩,
  ⟨.tafaala, .binaa, "sibawayhi.txt", 16586, "وقد يجيء تفاعلت على غير هذا كما جاء عاقبته ونحوها ولا تريد بها"⟩,
  ⟨.tafaala, .tazahur, "sibawayhi.txt", 16588, "وقد يجيء تفاعلت ليريك أنه في حال ليس فيها"⟩,
  ⟨.istafala, .wijdan, "sibawayhi.txt", 16594, "تقول استجدته أي أصبته جيدا"⟩,
  ⟨.istafala, .binaa, "sibawayhi.txt", 16595, "وقد يجيء استفعلت على غير هذا المعنى"⟩,
  ⟨.istafala, .talab, "sibawayhi.txt", 16597, "وتقول استعطيت أي طلبت العطية"⟩,
  ⟨.istafala, .tahawwul, "sibawayhi.txt", 16605, "من حال إلى حال هكذا وذلك قولك استنوق الجمل"⟩]

/-- **المعاني في المرفق** (العمودُ الثاني من جدوله)، بسطره في `mizan_anmat18.txt` ولفظِه. -/
def asanidMilaf : List Sanad := [
  ⟨.mujarrad, .huduth, "mizan_anmat18.txt", 8, "قابلية الحدوث الأصلي"⟩,
  ⟨.faula, .thubut, "mizan_anmat18.txt", 9, "قابلية الثبوت والغريزة"⟩,
  ⟨.afala, .tadiya, "mizan_anmat18.txt", 10, "قابلية التعدية والتصيير السببي"⟩,
  ⟨.faala, .takthir, "mizan_anmat18.txt", 11, "قابلية التكثير والمبالغة"⟩,
  ⟨.faala, .nisba, "mizan_anmat18.txt", 11, "أو النسبة"⟩,
  ⟨.faaala, .musharakaMutaaddiya, "mizan_anmat18.txt", 12, "قابلية التبادل والتفاعل الثنائي"⟩,
  ⟨.infaala, .mutawaa, "mizan_anmat18.txt", 13, "قابلية الانفعال والمطاوعة المحضة"⟩,
  ⟨.iftaala, .iktisab, "mizan_anmat18.txt", 14, "قابلية الاكتساب والمعالجة الذاتية"⟩,
  ⟨.tafaala, .tadarruj, "mizan_anmat18.txt", 15, "قابلية التدرج الجماعي"⟩,
  ⟨.tafaala, .tazahur, "mizan_anmat18.txt", 15, "أو التظاهر"⟩,
  ⟨.istafala, .talab, "mizan_anmat18.txt", 16, "قابلية الطلب"⟩,
  ⟨.istafala, .sayruraItiqadiyya, "mizan_anmat18.txt", 16, "أو الصيرورة الاعتقادية"⟩]

/-- **اللزومُ في معنًى بنصّ الكتاب:** الوزنُ في هذا المعنى لا يتعدّى، بسطره ولفظه.
- فَعُلَ: النصُّ في «سرع وبطؤ» وحدهما (س16449–16450)، وعمومُه على فَعُلَ قراءةُ البنّاء.
- انفعَلَ: ونصُّ الكتاب أنّه لا يتعدّى في معنييه كليهما: «وأي المعنيين عنيت فإنه لا يجيء فيه انفعلته» (س16665–16666).
- تفاعَلَ: في معنى «فعل اثنين» وحده؛ وفي غيره «تقاضيته وتعاطيت منه أمرا قبيحا» (س16587–16588). -/
def lazimKitab : List (Wazn × Maana × Nat × String) := [
  (.faula, .thubut, 16450, "ولا تعديهما إلى شيء"),
  (.infaala, .mutawaa, 16662, "ليس في الكلام انفعلته"),
  (.tafaala, .musharakaLazima, 16582, "ولا يجوز أن يكون معملا في مفعول")]

/-- معاني الوزن في الكتاب بترتيب `asanid`. -/
def maaniKitab (w : Wazn) : List Maana := (asanid.filter (·.wazn == w)).map (·.maana)

/-- معاني الوزن في المرفق بترتيب `asanidMilaf`. -/
def maaniMilaf (w : Wazn) : List Maana := (asanidMilaf.filter (·.wazn == w)).map (·.maana)

/-! ## ٢. الوصلُ بتحويلات الأدوار (`Madlul/Shabaka.lean`) -/

/-- المعنى الذي له تحويلٌ على الأدوار في `Shabaka`؛ وما سواه بلا تحويل. والمشاركةُ اللازمة («تفاعلنا») لا تُعطى `sharik` (ذاتَ المفعول):
خلافٌ معلَن مع تعليق `Uslub.musharaka` في `Shabaka` (رأسُ هذا الملفّ). -/
def uslubOf : Maana → Option Uslub
  | .huduth => some .mujarrad
  | .tadiya => some .tadiya
  | .musharakaMutaaddiya => some .musharaka
  | .mutawaa => some .mutawaa
  | .talab => some .talab
  | _ => none

/-- تحويلاتُ الوزن: تحويلاتُ معانيه في الكتاب. -/
def uslubWazn (w : Wazn) : List Uslub := (maaniKitab w).filterMap uslubOf

/-- **تحويلاتُ الأوزان التسعة** بترتيب المرفق. -/
theorem uslubWazn_qiyam :
    awzan.map uslubWazn =
      [[.mujarrad], [], [.tadiya], [.tadiya], [.musharaka], [.mutawaa], [.mutawaa], [.mutawaa], [.talab]] := by
  decide

variable {A : Type}

/-- **التعديةُ في `Shabaka` تجعل فاعلَ الأصل مفعولًا والسببَ المزيدَ فاعلًا** (المرفق س18؛ الكتاب س16437: «فإذا أخبرت أن غيره صيره إلى
شيء من هذا قلت أخرجه»). -/
theorem afala_naql (i i' : Ikhbar A) (s : A) (h : addi i s = some i') :
    i'.mafool = i.fail ∧ i'.fail = some s ∧ i'.uslub = .tadiya := by
  obtain ⟨⟨ism, luzum⟩, uslub, fail, mafool, sabab⟩ := i
  cases uslub <;> cases luzum <;> cases fail <;> simp [addi] at h <;> subst h <;> exact ⟨rfl, rfl, rfl⟩

/-- **المطاوعةُ في `Shabaka` فاعلُها مفعولُ الأصل، ولا مفعولَ لها ولا سبب** (المرفق س18؛ الكتاب س16544: «كسرته فانكسر»)؛ فلا يبقى فيها
فاعلُ الأصل إلّا إن كان هو مفعولَه. -/
theorem infaala_naql (i i' : Ikhbar A) (h : tawi i = some i') :
    i'.fail = i.mafool ∧ i'.mafool = none ∧ i'.sabab = none := by
  obtain ⟨⟨ism, luzum⟩, uslub, fail, mafool, sabab⟩ := i
  cases uslub <;> cases luzum <;> cases mafool <;> simp [tawi] at h <;> subst h <;> exact ⟨rfl, rfl, rfl⟩

/-- **المشاركةُ في `Shabaka` ذاتُ مفعول:** `sharik` يُبقي المفعولَ ولا يكون إلّا بمفعول. -/
theorem sharik_mafool (i i' : Ikhbar A) (h : sharik i = some i') : i'.mafool = i.mafool ∧ i'.mafool.isSome = true := by
  obtain ⟨⟨ism, luzum⟩, uslub, fail, mafool, sabab⟩ := i
  cases uslub <;> cases luzum <;> cases fail <;> cases mafool <;> simp [sharik] at h <;> subst h <;> exact ⟨rfl, rfl⟩

/-- **اللازمُ في معنًى بنصّ الكتاب:** فَعُلَ في الغريزة، وانفعَلَ في المطاوعة، وتفاعَلَ في المشاركة اللازمة؛ كلٌّ منها صفٌّ في `asanid`، ولا
تحويلَ له تعديةً ولا `sharik`. وهو فحصُ اتّساقٍ بالبناء: `uslubOf` لا يعطي هذه المعاني تحويلًا ذا مفعولٍ جديد بتعريفه، لا كشف. -/
theorem lazim_kitab :
    lazimKitab.map (fun r => (r.1, r.2.1)) = [(.faula, .thubut), (.infaala, .mutawaa), (.tafaala, .musharakaLazima)] ∧
    lazimKitab.all (fun r => asanid.any (fun s => s.wazn == r.1 && s.maana == r.2.1) &&
      uslubOf r.2.1 != some .tadiya && uslubOf r.2.1 != some .musharaka) = true := by
  decide

/-! ## ٣. المقابلةُ بالعمود الثاني من المرفق -/

/-- **ما في `asanidMilaf` لا في `asanid`:** «التدرج الجماعي» في تفاعَلَ، و«الصيرورة الاعتقادية» في استفعَلَ؛ ولكلّ وزنٍ معنًى في المرفق. -/
theorem milaf_bila_sanad :
    awzan.map (fun w => (maaniMilaf w).filter (fun m => !(maaniKitab w).contains m)) =
      [[], [], [], [], [], [], [], [.tadarruj], [.sayruraItiqadiyya]] ∧
    awzan.all (fun w => !(maaniMilaf w).isEmpty) = true := by
  decide

/-- **ما في `asanid` لا في `asanidMilaf`** (العمودُ الثاني وحده؛ والمرفقُ يذكر في غيره «تاء المشاركة» لتفاعَلَ و«الحكم بصفة قائمة»
لاستفعَلَ). -/
theorem asanid_la_milaf :
    awzan.map (fun w => (maaniKitab w).filter (fun m => !(maaniMilaf w).contains m)) =
      [[], [], [.taarid, .jaalLahu, .sahib, .istihqaq, .wijdan, .hin], [.tadiya], [.binaa], [.binaa],
       [.mutawaa, .musharakaLazima, .ittikhadh, .binaa], [.mutawaa, .musharakaLazima, .binaa], [.wijdan, .binaa, .tahawwul]] := by
  decide

/-- **لا معنى مكرَّرٌ لوزنٍ في السند**، ولا في المرفق. -/
theorem asanid_mutamayyiza :
    (asanid.map fun r => (r.wazn, r.maana)).Nodup ∧ (asanidMilaf.map fun r => (r.wazn, r.maana)).Nodup := by
  decide

end MizanSarfi
end Madlul
