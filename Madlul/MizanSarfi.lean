/-
  Madlul/MizanSarfi.lean — الميزانُ الصرفيّ: الأوزانُ التسعة ومعانيها بأسطر مصادرها المختومة، ومقابلتُها بمرفق المالك، ووصلُها
  بتحويلات الأدوار في `Madlul/Shabaka.lean`.

  **الطلب.** قولُ المالك في الجلسة 2026-12-10 (01:21 بتوقيت عمّان) على مرفقه، وهو اليوم مودَعٌ مختوم «معلومات-سابقة» باسم «الميزان الصرفي
  ومصفوفة الأنماط الثمانية عشر — مرفق المالك» (`mizan_anmat18.txt`، ‏4d67e67d…): «نفذ في mashru واعتمد واختم هذا هو الدستور المحدث».
  وعُرضت عليه أربعةُ أسئلة (فقدُ القابليّة، والنِّسَب، والبداية، ومعنى الختم) فلم يصل جوابُها مرّتين، فمضى البنّاءُ بالخيار الموصى به في
  كلٍّ وأبلغه به: فقدُ القابليّة «لا حكم» (الدستور م13 وم16)، والأنماطُ الثمانية عشر تصنيفٌ ثانٍ يُبنى بعدُ، والبدايةُ جدولُ الأوزان، والمرفقُ
  مرجعٌ مختوم لا مادّةٌ في الدستور. هذه قراءةُ البنّاء تنتظر إمضاءَ المالك؛ وعدُّ القطعة خارج الضابط المجمَّد (جدولٌ بأسطر مصادره وبرهانٌ
  على تحويلاتٍ قائمة، لا دالّةٌ تحكم على نصٍّ مُدخَل) قراءتُه كذلك.

  **ما في الملفّ.**
  (١) `Wazn`: الأوزانُ التسعة بصفوف جدول المرفق (أسطرُه 8–16؛ والصفُّ الأوّل «فَعَلَ / فَعِلَ» وزنٌ واحد كما في المرفق).
  (٢) `asanid`: معاني كلّ وزنٍ في المصادر المختومة، لكلّ معنًى سطرٌ بلفظ مصدره — الكتاب (`sibawayhi.txt`)، واللسانُ في «استحجر».
  (٣) `asanidMilaf`: معاني كلّ وزنٍ في العمود الثاني من جدول المرفق («الدالة الصرفية (نوع القابلية)»)، بلفظه وسطره.
  (٤) المقابلة: `milaf_bila_sanad` (ما في المرفق ولا سطرَ له في `asanid`)، و`kitab_azyad` (ما في المصادر ولم يذكره المرفق).
  (٥) الوصلُ بـ`Madlul/Shabaka.lean`: المعنى الذي له تحويلٌ على الأدوار (`uslubOf`)؛ و«الضابطُ السيبويهيّ» في المرفق (سطرُه 18): أفعَلَ
      ينقل الفاعلَ مفعولًا (`afala_naql`)، وانفعَلَ يجعل المفعولَ فاعلًا ويُسقط الفاعلَ والسبب (`infaala_naql`)؛ والمشاركةُ في `sharik` ذاتُ
      مفعول (`sharik_mafool`) فهي «فاعلته» لا «تفاعلنا» الذي «لا يتعدى الفعل إلى منصوب» (`lazim_kitab`).

  **ما وجده البنّاء في المرفق على المصادر.** «باب الفاعل الذي يتعداه فعله إلى مفعول» (الكتاب س332) لا يذكر فعَلَ ولا أفعَلَ، ولا بابَ في الكتاب
  اسمُه «افتعلت وانفعلت»؛ والمعنى الذي ينسبه المرفقُ إليهما في «باب افتراق فعلت وأفعلت» (س16436–16437) و«باب ما طاوع …» (س16543–16546).
  والمرفقُ يشترط في فاعَلَ «اشتراك x و y» والكتابُ: «وقد تجيء فاعلت لا تريد بها عمل اثنين» (س16576–16577)؛ ويمثّل بـ«استحجر» لشرط
  «التقدير الذهني» واللسانُ: «واستحجر الطين: صار» (س77693).

  **ما لم يُبنَ.** بوّابةُ القابليّة (المرفق، أسطرُه 87–94: الرفضُ بغياب قابليّة) — حكمٌ على تركيبٍ فيلزمه الضابطُ المجمَّد، وحكمُها عند فقد
  القابليّة على قراءة البنّاء «لا حكم» لا رفض (`Jisr/QabiliyyaJins.lean` `laHukm_bila_qabiliyya`)؛ والأنماطُ الثمانية عشر؛ وقراءةُ الوزن من
  الخلايا؛ والوصلُ بالقارئ والمحرّك.

  **الحدود.** المعاني ليست حاصرةً لما في الكتاب: هي ما وجده البنّاء في «باب الفاعل الذي يتعداه فعله» (س332–340) وأبواب الأفعال المزيدة
  (س16436–16663)؛ وما ليس في `asanid` لا يُدّعى غيابُه عن الكتاب إلّا ما بُحث بلفظه: «التدرج» و«تزايد» (0 في `sibawayhi.txt`). و«النسبة»
  في المرفق هي «سميته» في الكتاب (س16470–16471)، و«الاكتساب» في المرفق هو «اكتسب» في الكتاب (س16638)، و«التبادل والتفاعل الثنائي» هو «فاعلته
  فقد كان من غيرك إليك مثل ما كان منك إليه» (س16569): قراءاتُ البنّاء. وتحويلاتُ `Shabaka` كتبها البنّاء (تعيينٌ معلَن هناك)، فالوصلُ وصلٌ
  بنموذج لا برهانٌ على اللغة (الدستور م17).

  **المبرهنات** بالمعيار الموحَّد (`Nizam/Asas.lean`): 3 تعريفيّة (`afala_naql`، `infaala_naql`، `sharik_mafool`: فكُّ `addi`/`tawi`/`sharik`
  وتفكيكُ الحالات)، و5 على الشاهد (`uslubWazn_qiyam`، `milaf_bila_sanad`، `kitab_azyad`، `lazim_kitab`، `asanid_mutamayyiza`). المسلّمات:
  الثلاثُ المسموحة. ويطبع الجدولَ والمقابلةَ التنفيذيُّ `mizan` (`Qari/Mizan.lean`)، ويطابق `tahaqquq/test_mizan.py` الأسطرَ على المودَعات.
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

/-- لفظُ الوزن كما في المرفق. -/
def Wazn.lafz : Wazn → String
  | .mujarrad => "فَعَلَ / فَعِلَ" | .faula => "فَعُلَ" | .afala => "أَفْعَلَ" | .faala => "فَعَّلَ" | .faaala => "فَاعَلَ"
  | .infaala => "اِنْفَعَلَ" | .iftaala => "اِفْتَعَلَ" | .tafaala => "تَفَاعَلَ" | .istafala => "اِسْتَفْعَلَ"

/-- الأوزانُ بترتيب المرفق. -/
def awzan : List Wazn := [.mujarrad, .faula, .afala, .faala, .faaala, .infaala, .iftaala, .tafaala, .istafala]

/-- معاني الأوزان: ما في المصادر المختومة (بسطره في `asanid`)، وما في المرفق وحده (`tadarruj`، `sayruraItiqadiyya`). -/
inductive Maana
  | huduth | thubut | tadiya | takthir | nisba | musharakaMutaaddiya | binaa | musharakaLazima
  | mutawaa | ittikhadh | iktisab | tazahur | wijdan | talab | sayrura | tadarruj | sayruraItiqadiyya
deriving DecidableEq, Repr

/-- اسمُ المعنى. -/
def Maana.ism : Maana → String
  | .huduth => "الحدث" | .thubut => "الغريزة" | .tadiya => "التصيير" | .takthir => "التكثير" | .nisba => "النسبة"
  | .musharakaMutaaddiya => "المشاركة المتعدية" | .binaa => "بناءٌ بلا مشاركة" | .musharakaLazima => "المشاركة اللازمة"
  | .mutawaa => "المطاوعة" | .ittikhadh => "الاتخاذ" | .iktisab => "الاكتساب" | .tazahur => "التظاهر" | .wijdan => "الوجدان"
  | .talab => "الطلب" | .sayrura => "الصيرورة" | .tadarruj => "التدرج الجماعي" | .sayruraItiqadiyya => "الصيرورة الاعتقادية"

/-- سندُ معنًى لوزنٍ: الملفُّ المختوم، والسطر، ولفظُه. -/
structure Sanad where
  wazn : Wazn
  maana : Maana
  masdar : String
  satr : Nat
  nass : String
deriving DecidableEq, Repr

/-- **المعاني في المصادر المختومة بأسطرها** (يطابقها `tahaqquq/test_mizan.py` على المودَعات). -/
def asanid : List Sanad := [
  ⟨.mujarrad, .huduth, "sibawayhi.txt", 340, "لأنه إنما يذكر ليدل على الحدث"⟩,
  ⟨.faula, .thubut, "sibawayhi.txt", 16450, "غريزة كقولك خف وثقل ولا تعديهما إلى شيء"⟩,
  ⟨.afala, .tadiya, "sibawayhi.txt", 16437, "فإذا أخبرت أن غيره صيره إلى شيء من هذا قلت أخرجه"⟩,
  ⟨.faala, .tadiya, "sibawayhi.txt", 16441, "فرح وفرحته وإن شئت قلت أفرحته"⟩,
  ⟨.faala, .takthir, "sibawayhi.txt", 16581, "بمنزلة غلقت الأبواب أراد أن يكثر العمل"⟩,
  ⟨.faala, .nisba, "sibawayhi.txt", 16471, "فسقته وزنيته أي سميته بالزنى والفسق"⟩,
  ⟨.faaala, .musharakaMutaaddiya, "sibawayhi.txt", 16569, "إذا قلت فاعلته فقد كان من غيرك إليك مثل ما كان منك إليه"⟩,
  ⟨.faaala, .binaa, "sibawayhi.txt", 16577, "فاعلت لا تريد بها عمل اثنين"⟩,
  ⟨.infaala, .mutawaa, "sibawayhi.txt", 16544, "كسرته فانكسر"⟩,
  ⟨.iftaala, .mutawaa, "sibawayhi.txt", 16545, "وغممته فاغتم"⟩,
  ⟨.iftaala, .ittikhadh, "sibawayhi.txt", 16633, "اشتوى القوم أي اتخذوا شواء"⟩,
  ⟨.iftaala, .iktisab, "sibawayhi.txt", 16638, "وأما اكتسب فهو التصرف والطلب والاجتهاد"⟩,
  ⟨.tafaala, .musharakaLazima, "sibawayhi.txt", 16582, "يكون إلا وأنت تريد فعل اثنين فصاعدا ولا يجوز أن يكون معملا في مفعول"⟩,
  ⟨.tafaala, .tazahur, "sibawayhi.txt", 16588, "وقد يجيء تفاعلت ليريك أنه في حال ليس فيها"⟩,
  ⟨.tafaala, .mutawaa, "sibawayhi.txt", 16550, "وفي فاعلته فتفاعل وذلك نحو ناولته فتناول"⟩,
  ⟨.istafala, .wijdan, "sibawayhi.txt", 16594, "تقول استجدته أي أصبته جيدا"⟩,
  ⟨.istafala, .talab, "sibawayhi.txt", 16597, "وتقول استعطيت أي طلبت العطية"⟩,
  ⟨.istafala, .sayrura, "lisan.txt", 77693, "واستحجر الطين: صار"⟩]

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

/-- **اللزومُ بنصّ الكتاب:** أوزانٌ قال الكتابُ إنّها لا تتعدّى، بسطرها ولفظه. -/
def lazimKitab : List (Wazn × Nat × String) := [
  (.faula, 16450, "ولا تعديهما إلى شيء"),
  (.infaala, 16662, "ليس في الكلام انفعلته"),
  (.tafaala, 16582, "ولا يجوز أن يكون معملا في مفعول")]

/-- معاني الوزن في المصادر بترتيب `asanid`. -/
def maaniKitab (w : Wazn) : List Maana := (asanid.filter (·.wazn == w)).map (·.maana)

/-- معاني الوزن في المرفق بترتيب `asanidMilaf`. -/
def maaniMilaf (w : Wazn) : List Maana := (asanidMilaf.filter (·.wazn == w)).map (·.maana)

/-! ## ٢. الوصلُ بتحويلات الأدوار (`Madlul/Shabaka.lean`) -/

/-- المعنى الذي له تحويلٌ على الأدوار في `Shabaka`؛ وما سواه بلا تحويل. والمشاركةُ اللازمة («تفاعلنا») ليست `sharik` (ذاتَ المفعول). -/
def uslubOf : Maana → Option Uslub
  | .huduth => some .mujarrad
  | .tadiya => some .tadiya
  | .musharakaMutaaddiya => some .musharaka
  | .mutawaa => some .mutawaa
  | .talab => some .talab
  | _ => none

/-- تحويلاتُ الوزن: تحويلاتُ معانيه في المصادر. -/
def uslubWazn (w : Wazn) : List Uslub := (maaniKitab w).filterMap uslubOf

/-- **تحويلاتُ الأوزان التسعة** بترتيب المرفق. -/
theorem uslubWazn_qiyam :
    awzan.map uslubWazn =
      [[.mujarrad], [], [.tadiya], [.tadiya], [.musharaka], [.mutawaa], [.mutawaa], [.mutawaa], [.talab]] := by
  decide

variable {A : Type}

/-- **أفعَلَ ينقل الفاعلَ مفعولًا** (المرفق، سطرُه 18؛ الكتاب س16437: «فإذا أخبرت أن غيره صيره إلى شيء من هذا قلت أخرجه»): التعديةُ في
`Shabaka` تجعل فاعلَ المجرّد مفعولًا، والسببَ المزيدَ فاعلًا. -/
theorem afala_naql (i i' : Ikhbar A) (s : A) (h : addi i s = some i') :
    i'.mafool = i.fail ∧ i'.fail = some s ∧ i'.uslub = .tadiya := by
  obtain ⟨⟨ism, luzum⟩, uslub, fail, mafool, sabab⟩ := i
  cases uslub <;> cases luzum <;> cases fail <;> simp [addi] at h <;> subst h <;> exact ⟨rfl, rfl, rfl⟩

/-- **انفعَلَ يجعل المفعولَ فاعلًا ويُسقط الفاعل** (المرفق، سطرُه 18؛ الكتاب س16544: «كسرته فانكسر»): المطاوعةُ في `Shabaka` فاعلُها مفعولُ
الأصل، ولا مفعولَ لها ولا سبب، فلا يبقى فيها فاعلُ الأصل إلّا إن كان هو مفعولَه. -/
theorem infaala_naql (i i' : Ikhbar A) (h : tawi i = some i') :
    i'.fail = i.mafool ∧ i'.mafool = none ∧ i'.sabab = none := by
  obtain ⟨⟨ism, luzum⟩, uslub, fail, mafool, sabab⟩ := i
  cases uslub <;> cases luzum <;> cases mafool <;> simp [tawi] at h <;> subst h <;> exact ⟨rfl, rfl, rfl⟩

/-- **المشاركةُ في `Shabaka` ذاتُ مفعول:** `sharik` يُبقي المفعولَ ولا يكون إلّا بمفعول — فهي «فاعلته» (الكتاب س16569). -/
theorem sharik_mafool (i i' : Ikhbar A) (h : sharik i = some i') : i'.mafool = i.mafool ∧ i'.mafool.isSome = true := by
  obtain ⟨⟨ism, luzum⟩, uslub, fail, mafool, sabab⟩ := i
  cases uslub <;> cases luzum <;> cases fail <;> cases mafool <;> simp [sharik] at h <;> subst h <;> exact ⟨rfl, rfl⟩

/-- **اللازمُ بنصّ الكتاب لا يحمل تحويلًا ذا مفعولٍ جديد:** فَعُلَ وانفعَلَ وتفاعَلَ لا تعديةَ فيها ولا `sharik` (ذاتَ المفعول، `sharik_mafool`). -/
theorem lazim_kitab :
    lazimKitab.map (·.1) = [.faula, .infaala, .tafaala] ∧
    lazimKitab.all (fun r => !(uslubWazn r.1).contains .tadiya && !(uslubWazn r.1).contains .musharaka) = true := by
  decide

/-! ## ٣. المقابلةُ بالمرفق -/

/-- **ما في المرفق ولا سطرَ له في `asanid`:** «التدرج الجماعي» في تفاعَلَ، و«الصيرورة الاعتقادية» في استفعَلَ؛ وسائرُ معاني المرفق في المصادر. -/
theorem milaf_bila_sanad :
    awzan.map (fun w => (maaniMilaf w).filter (fun m => !(maaniKitab w).contains m)) =
      [[], [], [], [], [], [], [], [.tadarruj], [.sayruraItiqadiyya]] ∧
    awzan.all (fun w => !(maaniMilaf w).isEmpty) = true := by
  decide

/-- **ما في المصادر ولم يذكره المرفق:** التصييرُ في فعَّلَ (س16441)، والبناءُ بلا مشاركة في فاعَلَ (س16577)، والمطاوعةُ والاتخاذُ في افتعَلَ
(س16545، س16633)، والمشاركةُ اللازمة والمطاوعةُ في تفاعَلَ (س16582، س16550)، والوجدانُ والصيرورةُ في استفعَلَ (س16594، اللسان س77693). -/
theorem kitab_azyad :
    awzan.map (fun w => (maaniKitab w).filter (fun m => !(maaniMilaf w).contains m)) =
      [[], [], [], [.tadiya], [.binaa], [], [.mutawaa, .ittikhadh], [.musharakaLazima, .mutawaa], [.wijdan, .sayrura]] := by
  decide

/-- **لا معنى مكرَّرٌ لوزنٍ في السند**، ولا في المرفق. -/
theorem asanid_mutamayyiza :
    (asanid.map fun r => (r.wazn, r.maana)).Nodup ∧ (asanidMilaf.map fun r => (r.wazn, r.maana)).Nodup := by
  decide

end MizanSarfi
end Madlul
