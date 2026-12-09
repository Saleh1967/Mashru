/-
  Aql/Tafkir.lean — محاكاةُ العمليّة العقليّة: الطريقةُ الواحدة وتمامُها، والأساليبُ قواعدَ عليها، والوسائلُ بما تُثبته.

  **الطلب.** قولُ المالك في الجلسة (2026-12-09، 10:04 بتوقيت عمّان): «اعمل محاكاة للعملية العقلية وأساليب التفكير ووسائل الاساليب
  وضع مواصفة تشمل المقدمات والتعريفات والعمليات والبرهان على القدرة على تغطية أنواع العمليات العقلية كلها»، ومعه أربعةُ مرفقات:
  مواصفةُ نظامٍ معرفيّ (`NABT_Knowledge_Learning_System_Spec_AR.md`)، ومحرّكُ مصفوفاتٍ بايثون (`knowledge_matrix_engine.py`)، ومذكّرتا
  A116. والمواصفةُ في `hawkama/مواصفة_العملية_العقلية.md`؛ ونقلُ المحرّك المرفوع إلى Lean في `Aql/TafkirMuharrik.lean`.

  **السند** (أسطرُ النصّين المختومين بتحويل pandoc: ج1 = `a1.txt` ‏`25a91560…`، ج3 = `a2.txt` ‏`8252ca52…`؛ جُلبا وطابقت بصمتاهما
  المختومة في الجلسة):
  * ج1 س317: العقل «نقل الواقع بواسطة الحس للدماغ ومعلومات سابقة تفسر هذا الواقع» … «أولاً دماغ، وثانياً حواس، وثالثاً واقع، ورابعاً
    معلومات سابقة تتصل بهذا الواقع. فإن فُقد واحد من هذه الأمور الأربعة لا يمكن أن يكون هناك بحث عقلي مطلقاً، وإن كان يمكن أن يكون
    هناك بحث منطقي، ويمكن أن يكون هنالك تخيل وتوهم».
  * ج1 س29: العقلية «الكيفية التي يُربط فيها الواقع بالمعلومات، أو المعلومات بالواقع بقياسها إلى قاعدة واحدة أو قواعد معينة».
  * ج1 س933: «وإنما قلنا طريقة، أي أمراً مقرَّرا دائمياً ولم نقل أسلوباً»،
    والأسلوب «شكل من الأشكال … يختار كل واحد حسب ما يرى من وسيلة لأداء هذا التفسير من حيث الترتيب والتبويب والعرض»؛
    وس383: «للأساليب والوسائل». والسطران في سياقين آخرين: س933 في طريقة تفسير القرآن وأسلوب التأليف فيه، وس383 في تخصيص ما
    يبلّغه الرسولُ عن الله «من تشريع» وغيرِه، وعدمِ شموله «للأساليب والوسائل وأمور الدنيا»؛ فتعديةُ فرق الطريقة والأسلوب والوسيلة إلى
    التفكير كلِّه قراءةُ البنّاء.
  * ج3 س1585: القياس «إثبات مثل حكم معلوم في معلوم آخر لاشتراكهما في علة الحكم عند المثبت» (أحدُ تعاريفَ يسردها في «اصطلاح الأصوليين»).
  * ج3 س1850: «استقراء الشريعة يدل على أنه توجد في الشريعة أحكام معللة، ولا يدل على أن جميع أحكام الشريعة جاءت معللة».
    والسطران في القياس الأصوليّ واستقراء الشريعة؛ فتعديتُهما إلى القياس والاستقراء على أيّ واقعٍ قراءةُ البنّاء.
  * مواصفةُ المالك المرفوعة: §9.1 الأساليب في ستّة بنود (الاستقراء «مع تحديد العينة والنطاق»، الاستنباط، الاستدلال لأفضل تفسير «مع
    حفظ البدائل»، القياس «بعد إثبات العلة المشتركة والفروق المؤثرة»، «المقارنة والتصنيف واكتشاف التناقضات»، الامتناع وطلب المعلومة)؛
    §3 جدولُ أنماط الوجود وطرق إثباتها؛ §9.3 «قد يثبت البرهان نتيجة داخل نسق معرف، لكنه لا يثبت وحده انطباق النسق على واقع خارجي»؛
    §10.1 «تطبق القاعدة عند ترخيص مقدماتها، وتحقق شروطها، وعدم ثبوت المانع، ودخول الحالة في النطاق».
  * ولا يُقرأ هنا كتابُ «التفكير» (`a3.doc`): مختومٌ وبايتاتُه غائبةٌ عن الجلسة؛ فما ينسبه إليه `Aql/Aqliyya.lean` لم يُعَد فحصُه هنا. (ونصُّ المكتبة الشاملة لهذا الكتاب خُتم في #139، ويقول بندُه في CLAUDE.md إنّ نقولَ a3.txt الأربعة فيه بنصّها، ولا اختبارَ يفحص ذلك؛ ولم تُبنَ عليه هذه القطعة.)

  **ما في الملفّ.**
  §١ **الطريقة وتمامُها.** `tariqa`: الربطُ بالأركان الأربعة مقيسًا إلى قاعدةٍ تأخذ المعلومات المتّصلة **جملةً** (`QaidaJamia`؛ وقاعدةُ
     `Aql.Qaida` تأخذها واحدةً واحدة، فهي حالةٌ منها: `aqliyya_tariqa`). و`Amaliyya` حدُّ العمليّة العقليّة كما صيغ من ج1 س317: لا حكمَ
     إن فُقد ركن (الحسّ، الدماغ، الواقع، معلومةٌ متّصلة)؛ وشرطُه الخامس `ittisal` (لا أثرَ لمعلومةٍ لا تتّصل بالواقع) تعيينُ البنّاء من
     «تتصل بهذا الواقع»، لا نصٌّ في س317. **التمام** (`tamam_altariqa`، `amaliyya_iff`): كلُّ عمليّةٍ تستوفي الحدَّ هي الطريقةُ نفسُها
     بقاعدةٍ ما، والعكس. **والقسمةُ** (`taqsim_kull_amaliyya`، كلاسيكيًّا): كلُّ عمليّةٍ على الأركان تقع في إحدى ثلاثٍ على الأقلّ: عقليّةٌ
     بالحدّ؛ أو تُخرج حكمًا مع فقد ركن (وهو ما يذكر س317 إمكانَه بعد فقد ركن: «بحث منطقي … تخيل وتوهم»)؛ أو يختلف حكمُها في حالين لا
     يفترقان إلّا بما لا يتّصل بالواقع (خرقٌ لشرط `ittisal` الذي عيّنه البنّاء، لا من س317).
  §٢ **الأساليب** قواعدُ على الطريقة، من بنود §9.1 الستّة: الاستنباط، الاستقراء، التفسير (الاستدلال لأفضل تفسير)، القياس، المقارنة،
     كشفُ التناقض، والامتناعُ وطلبُ المعلومة. فالسبعةُ بنودُ §9.1 وقد قُسم بندُ «المقارنة والتصنيف واكتشاف التناقضات» اثنين وتُرك
     **التصنيفُ** منه (لم يُبنَ)؛ ولا يُبنى من الاستقراء «تحديد العينة والنطاق» (يُخرج عددَ المؤيّدين وحده)، ولا من القياس «الفروق
     المؤثرة». والجامعُ `jami` لا يردّ فراغًا (`jami_ne_nil`)؛ وعلى الطريقة يُخرج شيئًا متى تمّت الأركانُ واتّصلت معلومة
     (`la_jawab_muallaq`)، وبلا معلومةٍ متّصلة تُخرج الطريقةُ `[]` لا طلبًا. والجامعُ على الطريقة عمليّةٌ عقليّة (`asalib_amaliyya`، من السلامة
     `amaliyya_tariqa`).
  §٣ **الوسائل** بما تُثبته من أنماط الوجود، على جدول المواصفة §3 بقراءةٍ مختصرةٍ مغلقةٍ للوسيلة وحدها (انظر `tusbit`).
  §٤ **المحاكاة** على الماء والثلج: القاعدةُ من قانون `Madlul.Jamad.halaInda` على `Madlul.Jamad.ma` (`qaida_min_jamad`)، والعضويّةُ من
     حرارة العيّنة أوّلَ الرصد؛ وسبعُ جولاتٍ بنتائجها.

  **حدُّ التغطية (مهمّ).** المبرهَنُ تمامُ **الطريقة** بالنسبة إلى حدّ العمليّة العقليّة كما صيغ من ج1 س317 (`Amaliyya`): ما استوفاه
  فهو هي بقاعدةٍ ما. أمّا الأساليبُ فلا يُبرهَن حصرُها هنا: الأسلوبُ بحدّ ج1 س933 (وسياقُه أسلوبُ التأليف في التفسير)
  «شكل من الأشكال … يختار كل واحد حسب ما يرى من وسيلة لأداء هذا التفسير من حيث الترتيب والتبويب والعرض»،
  ولا يحدّد النصُّ عددَها؛ فعدُّها قواعدَ غيرَ محصورة قراءةُ البنّاء. والسبعةُ هنا من بنود المواصفة §9.1 كما سبق (بلا التصنيف)، وكلُّ
  قاعدةٍ أخرى تستوفي الحدّ تدخل الطريقةَ بلا تغييرٍ فيها. وأنّ هذا الحدَّ هو التفكيرُ البشريّ نفسُه دعوى عن العالم لا يبرهنها Lean (الدستور م17). **تعييناتُ البنّاء:**
  صوغُ «تتصل بهذا الواقع» شرطًا نقطيًّا `t w m` وشرطَ `ittisal`؛ والقاعدةُ تأخذ المتّصلَ جملةً؛ وأحكامُ كلّ أسلوبٍ بشروطها في §٢؛ وجعلُ الحسّ
  مقدَّمًا على الاستنتاج (`la_hukm_yunaqid_alhiss`)؛ وجدولُ الوسائل؛ ومثالُ المحاكاة.

  **المبرهناتُ (31) بالمعيار الموحَّد في `Nizam/Asas.lean`:**
  * لكلّ (16): `mufassira_mufassira`، `tamam_altariqa`، `amaliyya_iff`، `taqsim_kull_amaliyya`، `asalib_amaliyya`، `la_jawab_muallaq`،
    `istinbat_salim`، `istiqra_la_yurakhkhis`، `tafsir_la_yurakhkhis`، `tafsir_yahfaz_badail`، `qiyas_salim`، `la_qiyas_bila_illa`،
    `farq_bishahidayn`، `rukhsa_jami`، `la_hukm_yunaqid_alhiss`، `qaida_min_jamad`.
  * تعريفيّة (6): `amaliyya_tariqa`، `aqliyya_tariqa`، `jami_ne_nil`، `mem_tatbiq`، `tatbiq_murakhkhas`، `kull_namat_lahu_wasila`.
  * على الشاهد (9): `burhan_wa_ism_la_yusbitan_mahsus`، `hiss_la_yusbit_suri`، `jawla1_istinbat_istiqra` … `jawla7_talab`.
  بلا sorry ولا axiom ولا native_decide.
-/
import Aql.Aqliyya
import Madlul.Jamad

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace Aql
namespace Tafkir

/-! ## ١. الطريقة وتمامُها -/

section Tariqa

variable {W M H : Type}

/-- القاعدةُ الجامعة: تقيس الواقعَ إلى المعلومات المتّصلة به **جملةً**، فيدخل فيها ما يجمع مقدّمتين فأكثر. -/
structure QaidaJamia (W M H : Type) where
  qis : W → List M → List H

/-- **الطريقة** (ج1 س317، س29): لا حكمَ بلا حسٍّ ودماغٍ وواقعٍ ومعلومةٍ متّصلة؛ وإلّا فالقاعدةُ على المعلومات المتّصلة. -/
def tariqa (t : W → M → Bool) (q : QaidaJamia W M H) (a : Arkan W M) : List H :=
  if a.hiss && a.dimagh then
    match a.waqi with
    | none => []
    | some w => if mufassira t w a.maalumat = [] then [] else q.qis w (mufassira t w a.maalumat)
  else []

/-- **حدُّ العمليّة العقليّة** كما صيغ من ج1 س317: لا حكمَ إن فُقد ركنٌ من الأربعة (الشروط ١–٤)؛ ولا يتغيّر الحكمُ بمعلومةٍ لا تتّصل
    بالواقع (`ittisal`: تعيينُ البنّاء من «تتصل بهذا الواقع»، لا نصٌّ في س317). -/
structure Amaliyya (t : W → M → Bool) (O : Arkan W M → List H) : Prop where
  bila_hiss : ∀ a : Arkan W M, a.hiss = false → O a = []
  bila_dimagh : ∀ a : Arkan W M, a.dimagh = false → O a = []
  bila_waqi : ∀ a : Arkan W M, a.waqi = none → O a = []
  bila_maaluma : ∀ (a : Arkan W M) (w : W), a.waqi = some w → mufassira t w a.maalumat = [] → O a = []
  ittisal : ∀ (a b : Arkan W M) (w : W), a.hiss = true → a.dimagh = true → b.hiss = true → b.dimagh = true →
    a.waqi = some w → b.waqi = some w → mufassira t w a.maalumat = mufassira t w b.maalumat → O a = O b

theorem mufassira_mufassira (t : W → M → Bool) (w : W) (ms : List M) :
    mufassira t w (mufassira t w ms) = mufassira t w ms := by
  simp [mufassira, List.filter_filter]

/-- **سلامةُ الطريقة:** كلُّ قاعدةٍ على الطريقة عمليّةٌ عقليّة بالحدّ. -/
theorem amaliyya_tariqa (t : W → M → Bool) (q : QaidaJamia W M H) : Amaliyya t (tariqa t q) where
  bila_hiss a h := by simp [tariqa, h]
  bila_dimagh a h := by simp [tariqa, h]
  bila_waqi a h := by simp [tariqa, h]
  bila_maaluma a w hw hm := by simp [tariqa, hw, hm]
  ittisal a b w ha hd hb hdb hwa hwb hm := by simp [tariqa, ha, hd, hb, hdb, hwa, hwb, hm]

/-- القاعدةُ المستخرجةُ من عمليّة: حكمُها على أركانٍ تامّة بهذه المعلومات. -/
def qaidaMin (O : Arkan W M → List H) : QaidaJamia W M H := ⟨fun w ms => O ⟨some w, true, true, ms⟩⟩

/-- **تمامُ الطريقة:** كلُّ عمليّةٍ تستوفي حدَّ العمليّة العقليّة هي الطريقةُ نفسُها بقاعدةٍ ما (`qaidaMin O`). -/
theorem tamam_altariqa (t : W → M → Bool) (O : Arkan W M → List H) (h : Amaliyya t O) :
    ∀ a, O a = tariqa t (qaidaMin O) a := by
  intro a
  rcases a with ⟨waqi, hiss, dimagh, ms⟩
  cases hiss
  · rw [h.bila_hiss _ rfl]; simp [tariqa]
  cases dimagh
  · rw [h.bila_dimagh _ rfl]; simp [tariqa]
  cases waqi with
  | none => rw [h.bila_waqi _ rfl]; simp [tariqa]
  | some w =>
    by_cases he : mufassira t w ms = []
    · rw [h.bila_maaluma _ w rfl he]; simp [tariqa, he]
    · simp only [tariqa, Bool.and_self, ite_true, he, ite_false, qaidaMin]
      exact h.ittisal _ _ w rfl rfl rfl rfl rfl rfl (mufassira_mufassira t w ms).symm

/-- **العمليّةُ العقليّة هي الطريقةُ بقاعدة:** الحدُّ يستوفيه ما كان الطريقةَ بقاعدةٍ ما، ولا يستوفيه غيرُه. -/
theorem amaliyya_iff (t : W → M → Bool) (O : Arkan W M → List H) :
    Amaliyya t O ↔ ∃ q : QaidaJamia W M H, O = tariqa t q :=
  ⟨fun h => ⟨qaidaMin O, funext (tamam_altariqa t O h)⟩, fun ⟨q, hq⟩ => hq ▸ amaliyya_tariqa t q⟩

/-- قاعدةُ `Aql.Qaida` (معلومةً واحدةً واحدة) قاعدةٌ جامعةٌ تأخذ كلَّ معلومةٍ على حدة. -/
def minQaida (q : Aql.Qaida W M H) : QaidaJamia W M H := ⟨fun w ms => ms.filterMap (q.qis w)⟩

/-- **`aqliyya` حالةٌ من الطريقة:** العقليّةُ في `Aql/Aqliyya.lean` هي الطريقةُ بالقاعدة `minQaida q`. -/
theorem aqliyya_tariqa (t : W → M → Bool) (q : Aql.Qaida W M H) (a : Arkan W M) :
    aqliyya t q a = tariqa t (minQaida q) a := by
  rcases a with ⟨waqi, hiss, dimagh, ms⟩
  cases waqi with
  | none => simp [aqliyya, tariqa]
  | some w => by_cases he : mufassira t w ms = [] <;> simp [aqliyya, tariqa, minQaida, he]

/-- فقدُ ركن (ج1 س317): لا حسّ، أو لا دماغ، أو لا واقع، أو لا معلومةَ تتّصل بالواقع. -/
def FaqdRukn (t : W → M → Bool) (a : Arkan W M) : Prop :=
  a.hiss = false ∨ a.dimagh = false ∨ a.waqi = none ∨ ∃ w, a.waqi = some w ∧ mufassira t w a.maalumat = []

/-- أركانٌ تامّةٌ في الحالين، والواقعُ واحد، والمعلوماتُ المتّصلة به واحدة. -/
def TasawiMuttasil (t : W → M → Bool) (a b : Arkan W M) : Prop :=
  a.hiss = true ∧ a.dimagh = true ∧ b.hiss = true ∧ b.dimagh = true ∧
    ∃ w, a.waqi = some w ∧ b.waqi = some w ∧ mufassira t w a.maalumat = mufassira t w b.maalumat

/-- **قسمةُ كلّ عمليّةٍ على الأركان** (كلاسيكيًّا): تقع في إحدى ثلاثٍ على الأقلّ: عقليّةٌ بالحدّ (فهي الطريقةُ بقاعدة: `amaliyya_iff`)؛ أو
    تُخرج حكمًا مع فقد ركن (وهو ما يذكر ج1 س317 إمكانَه بعد فقد ركن: «بحث منطقي … تخيل وتوهم»)؛ أو يختلف حكمُها في حالين لا يفترقان إلّا
    بما لا يتّصل بالواقع (خرقٌ لشرط `ittisal` الذي عيّنه البنّاء). -/
theorem taqsim_kull_amaliyya (t : W → M → Bool) (O : Arkan W M → List H) :
    Amaliyya t O ∨ (∃ a, FaqdRukn t a ∧ O a ≠ []) ∨ (∃ a b, TasawiMuttasil t a b ∧ O a ≠ O b) := by
  by_cases h1 : ∃ a, FaqdRukn t a ∧ O a ≠ []
  · exact Or.inr (Or.inl h1)
  by_cases h2 : ∃ a b, TasawiMuttasil t a b ∧ O a ≠ O b
  · exact Or.inr (Or.inr h2)
  refine Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro a ha
    exact Classical.byContradiction fun hne => h1 ⟨a, Or.inl ha, hne⟩
  · intro a ha
    exact Classical.byContradiction fun hne => h1 ⟨a, Or.inr (Or.inl ha), hne⟩
  · intro a ha
    exact Classical.byContradiction fun hne => h1 ⟨a, Or.inr (Or.inr (Or.inl ha)), hne⟩
  · intro a w hw hm
    exact Classical.byContradiction fun hne => h1 ⟨a, Or.inr (Or.inr (Or.inr ⟨w, hw, hm⟩)), hne⟩
  · intro a b w ha hd hb hdb hwa hwb hm
    exact Classical.byContradiction fun hne => h2 ⟨a, b, ⟨ha, hd, hb, hdb, w, hwa, hwb, hm⟩, hne⟩

end Tariqa

/-! ## ٢. الأساليب: قواعدُ على الطريقة (المواصفة §9.1) -/

/-- الأساليبُ السبعة من بنود المواصفة §9.1 الستّة: بندُ «المقارنة والتصنيف واكتشاف التناقضات» قُسم اثنين (`muqarana`، `tanaqud`) وتُرك
    التصنيف (لم يُبنَ). -/
inductive Uslub
  | istinbat     -- الاستنباط: من الكلّيّ إلى الجزئيّ
  | istiqra      -- الاستقراء: من الجزئيّات إلى الكلّيّ (مقترحًا)
  | tafsir       -- الاستدلال لأفضل تفسير: من الأثر إلى أسبابه المرشَّحة (مقترحةً، بحفظ البدائل)
  | qiyas        -- القياس: من جزئيٍّ إلى جزئيٍّ بعلّةٍ مشتركة
  | muqarana     -- المقارنة: الاتّفاقُ والاختلافُ بين جزئيّين
  | tanaqud      -- كشفُ التناقض
  | imtina       -- الامتناعُ وطلبُ المعلومة
  deriving DecidableEq, Repr

section Asalib

variable {A G P : Type} [DecidableEq A] [DecidableEq G] [DecidableEq P]

/-- القضيّة: جزئيّةٌ (فردٌ له صفةٌ أو ليس له)، أو كلّيّةٌ (كلُّ أفراد الجنس لهم الصفة)، أو نسبةُ مقارنةٍ بين فردين في صفة. -/
inductive Qadiyya (A G P : Type) where
  | juziyya (a : A) (p : P) (thubut : Bool)
  | kulliyya (g : G) (p : P)
  | mithl (a b : A) (p : P) (ittifaq : Bool)
  deriving DecidableEq, Repr

/-- المعلومةُ السابقة: قاعدةٌ كلّيّة، أو عضويّةُ فردٍ في جنس، أو حالٌ مشهودةٌ لفرد، أو علّةٌ معلومة (e علّةُ c)، أو مانعٌ (m يمنع c). -/
inductive Maaluma (A G P : Type) where
  | qaida (g : G) (p : P)
  | udwiyya (a : A) (g : G)
  | hala (a : A) (p : P) (thubut : Bool)
  | illa (e c : P)
  | mani (m c : P)
  deriving DecidableEq, Repr

/-- الواقعُ المنقولُ بالحسّ: الفرد، وما وقع عليه الحسُّ من صفاته ثبوتًا أو انتفاءً، ومجالُ البحث (الصفاتُ التي الواقعُ موضوعُها). -/
structure Waqi (A P : Type) where
  fard : A
  mahsus : List (P × Bool)
  majal : List P
  deriving DecidableEq, Repr

/-- نتيجةُ الأسلوب: مرخَّص، أو مقترَحٌ بعدد شواهده، أو ممنوعٌ باسم مانعه، أو تناقض، أو طلبُ معلومة. -/
inductive Natija (A G P : Type) where
  | murakhkhas (q : Qadiyya A G P) (u : Uslub)
  | muqtarah (q : Qadiyya A G P) (u : Uslub) (shawahid : Nat)
  | mamnu (q : Qadiyya A G P) (u : Uslub) (mani : P)
  | tanaqud (a : A) (p : P)
  | talab (a : A)
  deriving DecidableEq, Repr

/-- الأسلوبُ الذي رخّص النتيجة، إن كانت مرخَّصة. -/
def Natija.rukhsa : Natija A G P → Option Uslub
  | .murakhkhas _ u => some u
  | _ => none

/-- **الاتّصال بالواقع:** المعلومةُ تتّصل بالواقع إن كانت صفاتُها في مجاله؛ والعضويّةُ بنيةٌ تتّصل دائمًا. -/
def taalluq (w : Waqi A P) : Maaluma A G P → Bool
  | .qaida _ p => decide (p ∈ w.majal)
  | .udwiyya _ _ => true
  | .hala _ p _ => decide (p ∈ w.majal)
  | .illa e c => decide (e ∈ w.majal) && decide (c ∈ w.majal)
  | .mani m c => decide (m ∈ w.majal) && decide (c ∈ w.majal)

/-- مانعُ الصفة c الثابتُ بالحسّ في الواقع (المواصفة §10.1: «عدم ثبوت المانع»؛ فالمانعُ الذي لم يُحسّ لا يمنع). -/
def maniThabit (w : Waqi A P) (ms : List (Maaluma A G P)) (c : P) : Option P :=
  ms.findSome? fun m => match m with
    | .mani x c' => if c' = c ∧ (x, true) ∈ w.mahsus then some x else none
    | _ => none

/-- تطبيقُ القاعدة على المحسوس: مرخَّصٌ، أو ممنوعٌ باسم مانعه. -/
def tatbiq (w : Waqi A P) (ms : List (Maaluma A G P)) (q : Qadiyya A G P) (c : P) (u : Uslub) : Natija A G P :=
  match maniThabit w ms c with
  | some x => .mamnu q u x
  | none => .murakhkhas q u

/-- **الاستنباط** (كلّيّ ← جزئيّ): الفردُ من الجنس، وكلُّ الجنس له الصفة، فللفرد الصفة؛ ما لم ينفها الحسّ (فذاك تناقض) أو يمنع مانعٌ ثابت. -/
def istinbat1 (w : Waqi A P) (ms : List (Maaluma A G P)) : Maaluma A G P → Maaluma A G P → Option (Natija A G P)
  | .udwiyya a g, .qaida g' p =>
    if a = w.fard ∧ g' = g ∧ (p, false) ∉ w.mahsus then some (tatbiq w ms (.juziyya a p true) p .istinbat) else none
  | _, _ => none

def istinbat (w : Waqi A P) (ms : List (Maaluma A G P)) : List (Natija A G P) :=
  ms.flatMap fun m => ms.filterMap (istinbat1 w ms m)

/-- المؤيّدون والمخالفون: أفرادُ الجنس g المشهودُ لهم بالصفة p ثبوتًا (`b = true`) أو انتفاءً (`b = false`). -/
def shuhud (ms : List (Maaluma A G P)) (g : G) (p : P) (b : Bool) : List A :=
  ms.filterMap fun m => match m with
    | .udwiyya x g' => if g' = g ∧ Maaluma.hala x p b ∈ ms then some x else none
    | _ => none

/-- **الاستقراء** (جزئيّ ← كلّيّ): فردٌ من الجنس مشهودٌ له بالصفة في المعلومات المسجَّلة، ولا مخالفَ فيها (فردٌ من الجنس حالُه المسجَّلةُ
    انتفاءُ الصفة؛ والحسُّ في الواقع لا يُسأل هنا)، فيُقترح الحكمُ على الجنس كلِّه **مقترحًا** بعدد مؤيّديه؛ لا مرخَّصًا: الاستقراءُ يدلّ
    على أنّه توجد أفرادٌ بالصفة، ولا يدلّ على أنّ جميعها كذلك (ج3 س1850، في استقراء الشريعة، وتعديتُه قراءةُ البنّاء). ولا يُسجَّل
    «تحديد العينة والنطاق» (المواصفة §9.1). -/
def istiqra1 (ms : List (Maaluma A G P)) : Maaluma A G P → Maaluma A G P → Option (Natija A G P)
  | .udwiyya b g, .hala b' p true =>
    if b = b' ∧ shuhud ms g p false = [] then some (.muqtarah (.kulliyya g p) .istiqra (shuhud ms g p true).length) else none
  | _, _ => none

def istiqra (ms : List (Maaluma A G P)) : List (Natija A G P) :=
  (ms.flatMap fun m => ms.filterMap (istiqra1 ms m)).eraseDups

/-- **التفسير** (الاستدلال لأفضل تفسير، المواصفة §9.1 «مع حفظ البدائل»): أثرٌ محسوس c، وكلُّ علّةٍ معلومةٍ له e لم ينفها الحسُّ سببٌ
    مرشَّحٌ مقترَح؛ لا يُختار واحدٌ منها. -/
def tafsir1 (w : Waqi A P) : Maaluma A G P → Option (Natija A G P)
  | .illa e c => if (c, true) ∈ w.mahsus ∧ (e, false) ∉ w.mahsus then some (.muqtarah (.juziyya w.fard e true) .tafsir 1) else none
  | _ => none

def tafsir (w : Waqi A P) (ms : List (Maaluma A G P)) : List (Natija A G P) := ms.filterMap (tafsir1 w)

/-- **القياس** (ج3 س1585، في القياس الأصوليّ، وتعديتُه قراءةُ البنّاء): أصلٌ b مشهودٌ له بالحكم c وبالعلّة e، والعلّةُ معلومة، والفرعُ
    (الواقع) محسوسٌ فيه e؛ فيثبت للفرع مثلُ حكم الأصل، ما لم ينفه الحسّ أو يمنع مانعٌ ثابت. ولا قياسَ بلا علّةٍ معلومة
    (`la_qiyas_bila_illa`). و«الفروق المؤثرة» (المواصفة §9.1) لا تُفحص: لم تُبنَ. -/
def qiyas1 (w : Waqi A P) (ms : List (Maaluma A G P)) : Maaluma A G P → Maaluma A G P → Option (Natija A G P)
  | .illa e c, .hala b c' true =>
    if c' = c ∧ b ≠ w.fard ∧ Maaluma.hala b e true ∈ ms ∧ (e, true) ∈ w.mahsus ∧ (c, false) ∉ w.mahsus then
      some (tatbiq w ms (.juziyya w.fard c true) c .qiyas)
    else none
  | _, _ => none

def qiyas (w : Waqi A P) (ms : List (Maaluma A G P)) : List (Natija A G P) :=
  ms.flatMap fun m => ms.filterMap (qiyas1 w ms m)

/-- **المقارنة:** فردٌ مشهودٌ له في صفةٍ أحسّها الواقعُ أيضًا: يتّفقان أو يختلفان؛ ولا اختلافَ إلّا بمشهودين (غيابُ الحسّ ليس نفيًا). -/
def muqarana1 (w : Waqi A P) : Maaluma A G P → List (Natija A G P)
  | .hala b p v =>
    if b ≠ w.fard then
      w.mahsus.filterMap fun pv => if pv.1 = p then some (.murakhkhas (.mithl w.fard b p (pv.2 == v)) .muqarana) else none
    else []
  | _ => []

def muqarana (w : Waqi A P) (ms : List (Maaluma A G P)) : List (Natija A G P) := ms.flatMap (muqarana1 w)

/-- **كشفُ التناقض:** حالٌ مسجَّلةٌ للفرد ينفيها الحسّ، أو قاعدةٌ على جنسه ينفي الحسُّ صفتَها (فالقاعدةُ تُراجَع: المواصفة §2.7). -/
def tanaqud1 (w : Waqi A P) (ms : List (Maaluma A G P)) : Maaluma A G P → List (Natija A G P)
  | .hala a p v => if a = w.fard ∧ (p, !v) ∈ w.mahsus then [.tanaqud a p] else []
  | .qaida g p => if Maaluma.udwiyya w.fard g ∈ ms ∧ (p, false) ∈ w.mahsus then [.tanaqud w.fard p] else []
  | _ => []

def tanaqud (w : Waqi A P) (ms : List (Maaluma A G P)) : List (Natija A G P) := ms.flatMap (tanaqud1 w ms)

/-- الأساليبُ الستّة قبل الامتناع. -/
def ghayrImtina (w : Waqi A P) (ms : List (Maaluma A G P)) : List (Natija A G P) :=
  istinbat w ms ++ istiqra ms ++ tafsir w ms ++ qiyas w ms ++ muqarana w ms ++ tanaqud w ms

/-- **الجامع:** الأساليبُ كلُّها؛ وإن لم يُخرج واحدٌ منها شيئًا فالامتناعُ وطلبُ المعلومة. -/
def jami (w : Waqi A P) (ms : List (Maaluma A G P)) : List (Natija A G P) :=
  if ghayrImtina w ms = [] then [.talab w.fard] else ghayrImtina w ms

/-- القاعدةُ الجامعةُ للأساليب. -/
def qaidaAsalib : QaidaJamia (Waqi A P) (Maaluma A G P) (Natija A G P) := ⟨jami⟩

/-- **الجامعُ على الطريقة عمليّةٌ عقليّة** بالحدّ (`qaidaAsalib`؛ من السلامة `amaliyya_tariqa`). -/
theorem asalib_amaliyya : Amaliyya (taalluq (A := A) (G := G) (P := P)) (tariqa taalluq qaidaAsalib) :=
  amaliyya_tariqa _ _

theorem jami_ne_nil (w : Waqi A P) (ms : List (Maaluma A G P)) : jami w ms ≠ [] := by
  unfold jami; split <;> simp_all

/-- **لا جوابَ معلَّق:** بأركانٍ تامّةٍ ومعلومةٍ متّصلة تُخرج الطريقةُ بالجامع شيئًا دائمًا (حكمًا، أو مقترحًا، أو منعًا، أو تناقضًا، أو
    طلبًا). وشرطُه المعلومةُ المتّصلة: بلا معلومةٍ متّصلة تُخرج الطريقةُ `[]` (`bila_maaluma` في `Amaliyya`)، لا طلبًا. -/
theorem la_jawab_muallaq (a : Arkan (Waqi A P) (Maaluma A G P)) (w : Waqi A P)
    (hh : a.hiss = true) (hd : a.dimagh = true) (hw : a.waqi = some w) (hm : mufassira taalluq w a.maalumat ≠ []) :
    tariqa taalluq qaidaAsalib a ≠ [] := by
  simp only [tariqa, hh, hd, Bool.and_self, ite_true, hw, hm, ite_false, qaidaAsalib]
  exact jami_ne_nil _ _

theorem mem_tatbiq (w : Waqi A P) (ms : List (Maaluma A G P)) (q : Qadiyya A G P) (c : P) (u : Uslub) :
    tatbiq w ms q c u = .murakhkhas q u ∨ ∃ x, tatbiq w ms q c u = .mamnu q u x := by
  unfold tatbiq; split
  · exact Or.inr ⟨_, rfl⟩
  · exact Or.inl rfl

theorem tatbiq_murakhkhas (w : Waqi A P) (ms : List (Maaluma A G P)) (q q' : Qadiyya A G P) (c : P) (u u' : Uslub)
    (h : tatbiq w ms q c u = .murakhkhas q' u') : q' = q ∧ u' = u ∧ maniThabit w ms c = none := by
  unfold tatbiq at h; split at h
  · cases h
  · rename_i hn; cases h; exact ⟨rfl, rfl, hn⟩

/-- **سلامةُ الاستنباط:** كلُّ ما يرخّصه حكمٌ على الفرد المحسوس بقاعدةٍ على جنسٍ هو من أفراده، لم ينفه الحسّ ولا ثبت له مانع. -/
theorem istinbat_salim (w : Waqi A P) (ms : List (Maaluma A G P)) (q : Qadiyya A G P) (u : Uslub)
    (h : Natija.murakhkhas q u ∈ istinbat w ms) :
    u = .istinbat ∧ ∃ g p, q = .juziyya w.fard p true ∧ Maaluma.udwiyya w.fard g ∈ ms ∧ Maaluma.qaida g p ∈ ms ∧
      (p, false) ∉ w.mahsus ∧ maniThabit w ms p = none := by
  simp only [istinbat, List.mem_flatMap, List.mem_filterMap] at h
  obtain ⟨m, hm, m', hm', hf⟩ := h
  cases m <;> cases m' <;> simp only [istinbat1, reduceCtorEq] at hf
  rename_i a g g' p
  split at hf
  · rename_i hc
    obtain ⟨ha, hg, hp⟩ := hc
    cases hf' : tatbiq w ms (.juziyya a p true) p .istinbat <;> rw [hf'] at hf <;> cases hf
    obtain ⟨rfl, rfl, hn⟩ := tatbiq_murakhkhas w ms _ _ _ _ _ hf'
    subst ha; subst hg
    exact ⟨rfl, g', p, rfl, hm, hm', hp, hn⟩
  · cases hf

/-- **الاستقراءُ لا يرخّص** (ج3 س1850): كلُّ ما يُخرجه مقترَح. -/
theorem istiqra_la_yurakhkhis (ms : List (Maaluma A G P)) : ∀ n ∈ istiqra ms, n.rukhsa = none := by
  intro n hn
  simp only [istiqra, List.mem_eraseDups, List.mem_flatMap, List.mem_filterMap] at hn
  obtain ⟨m, -, m', -, hf⟩ := hn
  cases m <;> cases m' <;> simp only [istiqra1, reduceCtorEq] at hf
  revert hf
  split
  · intro hf
    split at hf
    · cases hf; rfl
    · cases hf
  · intro hf; cases hf

/-- **التفسيرُ لا يرخّص**: أسبابُه المرشَّحة مقترحةٌ كلُّها. -/
theorem tafsir_la_yurakhkhis (w : Waqi A P) (ms : List (Maaluma A G P)) : ∀ n ∈ tafsir w ms, n.rukhsa = none := by
  intro n hn
  simp only [tafsir, List.mem_filterMap] at hn
  obtain ⟨m, _, hf⟩ := hn
  cases m <;> simp only [tafsir1, reduceCtorEq] at hf
  split at hf
  · cases hf; rfl
  · cases hf

/-- **التفسيرُ يحفظ البدائل** (المواصفة §9.1): كلُّ علّةٍ معلومةٍ لأثرٍ محسوس، لم ينفها الحسّ، سببٌ مرشَّحٌ في المخرج. -/
theorem tafsir_yahfaz_badail (w : Waqi A P) (ms : List (Maaluma A G P)) (e c : P)
    (hi : Maaluma.illa e c ∈ ms) (hc : (c, true) ∈ w.mahsus) (he : (e, false) ∉ w.mahsus) :
    Natija.muqtarah (.juziyya w.fard e true) .tafsir 1 ∈ tafsir w ms := by
  simp only [tafsir, List.mem_filterMap]
  exact ⟨_, hi, by simp [tafsir1, hc, he]⟩

/-- **سلامةُ القياس** (ج3 س1585): كلُّ ما يرخّصه فرعٌ محسوسٌ فيه علّةُ حكمٍ معلومة، ولها أصلٌ غيرُه مشهودٌ له بالحكم والعلّة. -/
theorem qiyas_salim (w : Waqi A P) (ms : List (Maaluma A G P)) (q : Qadiyya A G P) (u : Uslub)
    (h : Natija.murakhkhas q u ∈ qiyas w ms) :
    u = .qiyas ∧ ∃ e c b, q = .juziyya w.fard c true ∧ Maaluma.illa e c ∈ ms ∧ Maaluma.hala b c true ∈ ms ∧
      Maaluma.hala b e true ∈ ms ∧ b ≠ w.fard ∧ (e, true) ∈ w.mahsus ∧ (c, false) ∉ w.mahsus ∧ maniThabit w ms c = none := by
  simp only [qiyas, List.mem_flatMap, List.mem_filterMap] at h
  obtain ⟨m, hm, m', hm', hf⟩ := h
  cases m <;> cases m' <;> simp only [qiyas1, reduceCtorEq] at hf
  rename_i e c b c' v
  cases v <;> simp only [reduceCtorEq] at hf
  split at hf
  · rename_i hc
    obtain ⟨hcc, hb, hbe, he, hnc⟩ := hc
    cases hf' : tatbiq w ms (.juziyya w.fard c true) c .qiyas <;> rw [hf'] at hf <;> cases hf
    obtain ⟨rfl, rfl, hn⟩ := tatbiq_murakhkhas w ms _ _ _ _ _ hf'
    subst hcc
    exact ⟨rfl, e, c', b, rfl, hm, hm', hbe, hb, he, hnc, hn⟩
  · cases hf

/-- **لا قياسَ بلا علّةٍ معلومة** (ج3 س1585): إن خلت المعلوماتُ من علّة فلا يُخرج القياسُ شيئًا. -/
theorem la_qiyas_bila_illa (w : Waqi A P) (ms : List (Maaluma A G P)) (h : ∀ e c, Maaluma.illa e c ∉ ms) :
    qiyas w ms = [] := by
  simp only [qiyas, List.flatMap_eq_nil_iff, List.filterMap_eq_nil_iff]
  intro m hm m' _
  cases m <;> simp only [qiyas1]
  rename_i e c
  exact absurd hm (h e c)

/-- **المقارنةُ لا تُثبت اختلافًا إلّا بمشهودين:** اختلافُ الفرد عن غيره في صفةٍ يقتضي حالًا مشهودةً للغير وحسًّا للفرد بخلافها. -/
theorem farq_bishahidayn (w : Waqi A P) (ms : List (Maaluma A G P)) (b : A) (p : P)
    (h : Natija.murakhkhas (.mithl w.fard b p false) .muqarana ∈ muqarana w ms) :
    ∃ v, Maaluma.hala b p v ∈ ms ∧ (p, !v) ∈ w.mahsus := by
  simp only [muqarana, List.mem_flatMap] at h
  obtain ⟨m, hm, hn⟩ := h
  cases m <;> simp only [muqarana1, List.not_mem_nil] at hn
  rename_i b' p' v
  split at hn
  · simp only [List.mem_filterMap] at hn
    obtain ⟨⟨q, v'⟩, hq, hf⟩ := hn
    split at hf
    · rename_i hqp
      simp only [Option.some.injEq, Natija.murakhkhas.injEq, Qadiyya.mithl.injEq] at hf
      obtain ⟨⟨_, hbb, hpp, hvv⟩, _⟩ := hf
      simp only at hqp
      subst hbb hpp hqp
      refine ⟨v, hm, ?_⟩
      cases v <;> cases v' <;> simp_all
    · cases hf
  · simp at hn

/-- **وسمُ الرخصة في الجامع:** كلُّ نتيجةٍ مرخَّصةٍ في الجامع وسمُها الاستنباطُ أو القياسُ أو المقارنة، لا غير (فلا يحمل الاستقراءُ
    ولا التفسيرُ رخصة). -/
theorem rukhsa_jami (w : Waqi A P) (ms : List (Maaluma A G P)) (n : Natija A G P) (u : Uslub)
    (hn : n ∈ jami w ms) (hu : n.rukhsa = some u) : u = .istinbat ∨ u = .qiyas ∨ u = .muqarana := by
  cases n with
  | murakhkhas q u' =>
    simp only [Natija.rukhsa, Option.some.injEq] at hu
    subst hu
    unfold jami at hn
    split at hn
    · simp at hn
    · simp only [ghayrImtina, List.mem_append] at hn
      rcases hn with ((((h | h) | h) | h) | h) | h
      · exact Or.inl (istinbat_salim w ms q u' h).1
      · exact absurd (istiqra_la_yurakhkhis ms _ h) (by simp [Natija.rukhsa])
      · exact absurd (tafsir_la_yurakhkhis w ms _ h) (by simp [Natija.rukhsa])
      · exact Or.inr (Or.inl (qiyas_salim w ms q u' h).1)
      · simp only [muqarana, List.mem_flatMap] at h
        obtain ⟨m, _, hm⟩ := h
        cases m <;> simp only [muqarana1, List.not_mem_nil] at hm
        split at hm
        · simp only [List.mem_filterMap] at hm
          obtain ⟨_, _, hf⟩ := hm
          split at hf
          · cases hf; exact Or.inr (Or.inr rfl)
          · cases hf
        · simp at hm
      · simp only [tanaqud, List.mem_flatMap] at h
        obtain ⟨m, _, hm⟩ := h
        cases m <;> simp only [tanaqud1, List.not_mem_nil] at hm
        all_goals (split at hm <;> simp at hm)
  | _ => simp [Natija.rukhsa] at hu

/-- **الحسُّ مقدَّمٌ على الاستنتاج:** لا يرخّص الجامعُ للفرد المحسوس صفةً على خلاف ما أحسّه. -/
theorem la_hukm_yunaqid_alhiss (w : Waqi A P) (ms : List (Maaluma A G P)) (p : P) (v : Bool) (u : Uslub)
    (h : Natija.murakhkhas (.juziyya w.fard p v) u ∈ jami w ms) : (p, !v) ∉ w.mahsus := by
  unfold jami at h
  split at h
  · simp at h
  · simp only [ghayrImtina, List.mem_append] at h
    rcases h with ((((h | h) | h) | h) | h) | h
    · obtain ⟨_, g, p', hq, _, _, hp, _⟩ := istinbat_salim w ms _ u h
      simp only [Qadiyya.juziyya.injEq] at hq
      obtain ⟨_, rfl, rfl⟩ := hq
      exact hp
    · exact absurd (istiqra_la_yurakhkhis ms _ h) (by simp [Natija.rukhsa])
    · exact absurd (tafsir_la_yurakhkhis w ms _ h) (by simp [Natija.rukhsa])
    · obtain ⟨_, e, c, b, hq, _, _, _, _, _, hc, _⟩ := qiyas_salim w ms _ u h
      simp only [Qadiyya.juziyya.injEq] at hq
      obtain ⟨_, rfl, rfl⟩ := hq
      exact hc
    · simp only [muqarana, List.mem_flatMap] at h
      obtain ⟨m, _, hm⟩ := h
      cases m <;> simp only [muqarana1, List.not_mem_nil] at hm
      split at hm
      · simp only [List.mem_filterMap] at hm
        obtain ⟨_, _, hf⟩ := hm
        split at hf <;> simp at hf
      · simp at hm
    · simp only [tanaqud, List.mem_flatMap] at h
      obtain ⟨m, _, hm⟩ := h
      cases m <;> simp only [tanaqud1, List.not_mem_nil] at hm
      all_goals (split at hm <;> simp at hm)

end Asalib

/-! ## ٣. الوسائل بما تُثبته (جدول المواصفة §3) -/

/-- أنماطُ الوجود (المواصفة §3). -/
inductive Namat | waqiiMahsus | hadathi | aqli | ijtimai | suri | lughawi
  deriving DecidableEq, Repr

/-- الوسائل: طرقُ الإثبات في عمود «طرق الإثبات الملائمة» من جدول المواصفة §3. -/
inductive Wasila
  | mushahada | qiyasKammi | athar          -- واقعيٌّ محسوس: مشاهدة، قياس، أثرٌ قابلٌ للتتبّع
  | shahidWuqu                             -- حدثيّ: شاهدٌ على الوقوع
  | tarif | tamyiz | istidlal              -- عقليّ: تعريف، تمييز، استدلال
  | qawaid | sijill | mumarasa             -- اجتماعيّ: قواعدُ موثّقة، سجلّات، ممارسةٌ معتمدة
  | burhan                                 -- صوريّ: تعريفاتٌ وبراهين داخل النسق
  | nass | mujam | siyaq | tarikhIstimal   -- لغويّ: نصوص، معاجم، سياق، تاريخُ استعمال
  deriving DecidableEq, Repr

/-- ما تُثبته الوسيلةُ وحدها من أنماط الوجود، على عمود «طرق الإثبات الملائمة» في جدول المواصفة §3، بثلاث قراءاتٍ للبنّاء:
    (١) **مختصر:** صفُّ الحدثيّ «أطراف الحدث، الزمن، المكان، شاهد على الوقوع» أُخذ منه الشاهدُ وحده؛ (٢) **مغلق:** ما لم يُذكر في صفٍّ لا
    يُثبت نمطَه (والجدولُ يعدّ «الملائمة» ولا يقول إنّ غيرَها لا يُثبت)؛ (٣) **وحدها:** الوسيلةُ منفردة، واجتماعُ وسيلتين لم يُبنَ. -/
def tusbit : Namat → Wasila → Bool
  | .waqiiMahsus, w => w == .mushahada || w == .qiyasKammi || w == .athar
  | .hadathi, w => w == .shahidWuqu
  | .aqli, w => w == .tarif || w == .tamyiz || w == .istidlal
  | .ijtimai, w => w == .qawaid || w == .sijill || w == .mumarasa
  | .suri, w => w == .tarif || w == .burhan
  | .lughawi, w => w == .nass || w == .mujam || w == .siyaq || w == .tarikhIstimal

/-- لكلّ نمطِ وجودٍ وسيلةٌ تُثبته. -/
theorem kull_namat_lahu_wasila : ∀ n : Namat, ∃ w, tusbit n w = true := by
  intro n; cases n
  · exact ⟨.mushahada, rfl⟩
  · exact ⟨.shahidWuqu, rfl⟩
  · exact ⟨.tarif, rfl⟩
  · exact ⟨.qawaid, rfl⟩
  · exact ⟨.burhan, rfl⟩
  · exact ⟨.nass, rfl⟩

/-- **البرهانُ وحده لا يُثبت الواقعيَّ المحسوس** (المواصفة §9.3: «لا يثبت وحده»)، **ولا المعجمُ والنصّ وحدهما** («لا يستنتج الوجود من
    الاسم وحده»، §2.1) — على قراءة `tusbit` المغلقة. -/
theorem burhan_wa_ism_la_yusbitan_mahsus :
    tusbit .waqiiMahsus .burhan = false ∧ tusbit .waqiiMahsus .mujam = false ∧ tusbit .waqiiMahsus .nass = false := by decide

/-- **ولا المشاهدةُ والقياسُ الكمّيّ يُثبتان الصوريّ** — من قراءة `tusbit` المغلقة وحدها؛ لا نصَّ عليه في المواصفة. -/
theorem hiss_la_yusbit_suri : tusbit .suri .mushahada = false ∧ tusbit .suri .qiyasKammi = false := by decide

/-! ## ٤. المحاكاة: الماءُ والثلج على قانون `Madlul.Jamad`

  القاعدة: كلُّ ماءٍ حرارتُه بين عتبتَي ذوبه وغليانه سائل (صياغةُ البنّاء)، من قانون `halaInda` على `ma` (عتبتاه 0 و100 في
  `Madlul/Jamad.lean`): `qaida_min_jamad`. والعضويّةُ فيه تُحسب من حرارة العيّنة أوّلَ الرصد، `t` في `arkan` (`udwiyyaBilHarara`).
  والصفةُ `hararaFawqDhawb` **تعرُّضُ العيّنة لحرٍّ فوق عتبة الذوب** (حرارةُ ما حولها)، لا حرارتُها أوّلَ الرصد؛ فعيّنةٌ عند −5°م (جامدةٌ
  بقانون الجماد) قد يُحسّ تعرّضُها له. والأفرادُ والصفاتُ أسماءٌ مبنيّةٌ للمثال. -/

inductive Fard | ayyina1 | ayyina2 | ayyina3 | mukaab | hajar
  deriving DecidableEq, Repr

inductive Jins | maaBaynAlatabatayn
  deriving DecidableEq, Repr

inductive Sifa | sail | dhawban | hararaFawqDhawb | lawn | ghitaAzil
  deriving DecidableEq, Repr

open Madlul.Jamad in
/-- **القاعدةُ من قانون الجماد:** كلُّ حرارةٍ بين عتبتَي الماء (0 و100) حالُه عندها سائل. -/
theorem qaida_min_jamad : ∀ t : Int, 0 ≤ t → t < 100 → halaInda ma t = some .sail := by
  intro t h0 h1
  have h0' : ¬ t < 0 := Int.not_lt.mpr h0
  simp [halaInda, ma, h0', h1]

open Madlul.Jamad in
/-- العضويّةُ في الجنس `maaBaynAlatabatayn` (اسمٌ مبنيٌّ للمثال) من حرارة العيّنة أوّلَ الرصد وقانون الجماد. -/
def udwiyyaBilHarara (f : Fard) (t : Int) : List (Maaluma Fard Jins Sifa) :=
  if halaInda ma t = some .sail then [.udwiyya f .maaBaynAlatabatayn] else []

/-- المعلوماتُ السابقة في المحاكاة. -/
def maalumatAsas : List (Maaluma Fard Jins Sifa) :=
  [ .qaida .maaBaynAlatabatayn .sail                       -- القاعدة (`qaida_min_jamad`)
  , .udwiyya .ayyina2 .maaBaynAlatabatayn, .hala .ayyina2 .sail true   -- حالتان مشهودتان للاستقراء
  , .udwiyya .ayyina3 .maaBaynAlatabatayn, .hala .ayyina3 .sail true
  , .illa .hararaFawqDhawb .dhawban                        -- علّةٌ معلومة: الحرارةُ فوق الذوب علّةُ الذوبان
  , .hala .mukaab .dhawban true, .hala .mukaab .hararaFawqDhawb true    -- أصلُ القياس
  , .mani .ghitaAzil .dhawban                              -- مانع: الغطاءُ العازل يمنع الذوبان
  , .hala .hajar .lawn true ]                               -- معلومةٌ خارج مجال البحث

def majalAsas : List Sifa := [.sail, .dhawban, .hararaFawqDhawb, .ghitaAzil]

/-- الواقعُ والأركان. -/
def arkan (f : Fard) (t : Int) (mahsus : List (Sifa × Bool)) (hiss : Bool := true) : Arkan (Waqi Fard Sifa) (Maaluma Fard Jins Sifa) :=
  ⟨some ⟨f, mahsus, majalAsas⟩, hiss, true, udwiyyaBilHarara f t ++ maalumatAsas⟩

def tashghil (f : Fard) (t : Int) (mahsus : List (Sifa × Bool)) (hiss : Bool := true) : List (Natija Fard Jins Sifa) :=
  tariqa taalluq qaidaAsalib (arkan f t mahsus hiss)

/-- **الجولة ١** — عيّنةٌ عند 5°م بلا حسٍّ لحالها: استنباطُ «سائل» مرخَّصًا من القاعدة والعضويّة، واستقراءُ القاعدة نفسِها مقترحةً بشاهدين
    (والعيّنةُ نفسُها لا تُعدّ شاهدًا: حالُها لم يُشهد)، ولا شيءَ غيرُهما. -/
theorem jawla1_istinbat_istiqra :
    tashghil .ayyina1 5 [] =
      [.murakhkhas (.juziyya .ayyina1 .sail true) .istinbat, .muqtarah (.kulliyya .maaBaynAlatabatayn .sail) .istiqra 2] := by
  decide

/-- **الجولة ٢** — العيّنةُ نفسُها والحسُّ ينفي أنّها سائل: لا استنباطَ بخلاف الحسّ، بل تناقضٌ يُراجَع به القاعدة. -/
theorem jawla2_tanaqud :
    tashghil .ayyina1 5 [(.sail, false)] =
      [.muqtarah (.kulliyya .maaBaynAlatabatayn .sail) .istiqra 2,
       .murakhkhas (.mithl .ayyina1 .ayyina2 .sail false) .muqarana, .murakhkhas (.mithl .ayyina1 .ayyina3 .sail false) .muqarana,
       .tanaqud .ayyina1 .sail] := by
  decide

/-- **الجولة ٣** — العيّنةُ حرارتُها أوّلَ الرصد −5°م (فليست من الجنس)، ويُحسّ تعرّضُها لحرٍّ فوق عتبة الذوب، ولم يُشهد ذوبانُها: القياسُ
    على الأصل (المكعّب، المشهودِ له بالعلّة والحكم) يرخّص ذوبانَها. -/
theorem jawla3_qiyas :
    tashghil .ayyina1 (-5) [(.hararaFawqDhawb, true)] =
      [.muqtarah (.kulliyya .maaBaynAlatabatayn .sail) .istiqra 2,
       .murakhkhas (.juziyya .ayyina1 .dhawban true) .qiyas,
       .murakhkhas (.mithl .ayyina1 .mukaab .hararaFawqDhawb true) .muqarana] := by
  decide

/-- **الجولة ٤** — والغطاءُ العازلُ محسوسٌ عليه: يُمنع القياسُ باسم مانعه. -/
theorem jawla4_mani :
    tashghil .ayyina1 (-5) [(.hararaFawqDhawb, true), (.ghitaAzil, true)] =
      [.muqtarah (.kulliyya .maaBaynAlatabatayn .sail) .istiqra 2,
       .mamnu (.juziyya .ayyina1 .dhawban true) .qiyas .ghitaAzil,
       .murakhkhas (.mithl .ayyina1 .mukaab .hararaFawqDhawb true) .muqarana] := by
  decide

/-- **الجولة ٥** — العيّنةُ نفسُها (−5°م أوّلَ الرصد) يُحسّ ذوبانُها: التفسيرُ يقترح سببَه المرشَّح (التعرّض لحرٍّ فوق الذوب) ولا
    يرخّصه. -/
theorem jawla5_tafsir :
    tashghil .ayyina1 (-5) [(.dhawban, true)] =
      [.muqtarah (.kulliyya .maaBaynAlatabatayn .sail) .istiqra 2,
       .muqtarah (.juziyya .ayyina1 .hararaFawqDhawb true) .tafsir 1,
       .murakhkhas (.mithl .ayyina1 .mukaab .dhawban true) .muqarana] := by
  decide

/-- **الجولة ٦** — بلا حسٍّ: لا حكمَ أصلًا (ج1 س317). -/
theorem jawla6_bila_hiss : tashghil .ayyina1 5 [] (hiss := false) = [] := by decide

/-- **الجولة ٧** — مجالُ البحث اللونُ والغطاء، والمعلومةُ المتّصلةُ عضويّةٌ وحدها بلا قاعدة: الامتناعُ وطلبُ المعلومة؛ ومعلومةُ المانع
    عن الذوبان لا تتّصل بهذا المجال (الذوبانُ خارجه) فلا أثرَ لها. وفي الجولات ١–٥ لا تتّصل معلومةُ لون الحجر بمجال الماء. -/
theorem jawla7_talab :
    tariqa taalluq qaidaAsalib (⟨some ⟨.ayyina1, [(.lawn, true)], [.lawn, .ghitaAzil]⟩, true, true,
      [.mani .ghitaAzil .dhawban, .udwiyya .ayyina1 .maaBaynAlatabatayn]⟩ : Arkan (Waqi Fard Sifa) (Maaluma Fard Jins Sifa)) =
      [.talab .ayyina1] := by
  decide

end Tafkir
end Aql
