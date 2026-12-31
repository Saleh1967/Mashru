import Nizam.Baqi

/-!
# جبرُ المفهوم الناقص: تحديثُ المعلوم، واللازمُ والممكن، واستكمالُ الإصلاح

**الطلب.** المالك في الجلسة (2026-12-31، 11:06 بتوقيت عمّان؛ لفظُه ووقتُه من الجلسة بعد ضغطها)، ومعه مرفقٌ «نبت • ما قبل وعلاقته بما
بعد» (`SLGE_Matrices_AR.html`، خارج المستودع): «… وفق تعلم منطق من المرفق slge للمعرفة المحسوبة وجبر رياضي للمفهوم الناقص في كل مجال من
المعرفة المحسوبة والتنبوء بالمفهوم الناقص واستكماله لتحقيق أهداف المشروع وبناء مسار التعلم …». والتصميمُ وتعييناتُه قرارُ البنّاء، والتحليلُ
في `hawkama/اطار_المفهوم_الناقص.md`.

**ما كان.** «المتبقّي» (أصغرُ إصلاح) مبنيٌّ في `Nizam/Baqi.lean` على أقنعة البتّات: `baqi K D f` عائلةُ المجموعات الدنيا التي تُكمل الصيغةَ
الموجبة `f` فوق المعلوم `K` بلا ذرّةٍ من المنفيّ `D`، وبرهانُه سليمٌ (`baqi_sahih`) تامٌّ (`baqi_kamil`) أدنى (`baqi_adna`). والمرفقُ يسمّي
هذا «أصغر إصلاح» ويصفه قانونًا لا يحتاج إلى إعادة تعلّم عند تغيّر الشاهد: «تُعدَّل عدّاداتُ الصفوف التي تحتوي العمودَ المتغيّر فقط». ولم يكن في
المستودع: (١) وصفُ `baqi` بأنّه **الأدنى في الإكمالات** وحدَه، (٢) قانونُ ما يصير إليه المتبقّي حين يُضاف شاهد، (٣) «اللازم» و«الممكن» من
المتبقّي، (٤) أنّ السحبَ لا يُشتقّ من المتبقّي وحده.

**ما يُبرهَن هنا لكلّ صيغةٍ وكلّ معلومٍ ومنفيّ** (بلا فرضٍ على الصيغة؛ والأسماءُ هي المكتوبةُ في هذا الملفّ):
- `mem_baqi_iff` (وسندُه `yukmil_baqi` و`yukmil_kamil` و`yukmil_aqsa`، و`mem_adna_iff` للقائمة): `x ∈ baqi K D f` إذا وفقط إذا كان `x` إكمالًا لا يحويه
  إكمالٌ أصغرُ منه. فالمتبقّي **يُعرَّف بالدلالة وحدَها** والصيغةُ الإجرائيّةُ (`adna` و`flatMap`) تطابقها؛ و`yumkin_ikmal_iff`: الإكمالُ ممكنٌ ⟺ المتبقّي غيرُ فارغ.
- `baqi_zid_iff` (وسندُه `yukmil_zid` و`yukmil_qat`): **قانونُ التحديث**: إن أُضيف المعلومُ `S` (لا يمسّ المنفيَّ) فمتبقّي `K ∪ S` هو الأدنى من
  `{y ∖ S : y ∈ baqi K D f}`؛ فلا يُعاد حسابُه من الصيغة، ويُحسب من المتبقّي القديم وحدَه؛ و`baqi_zid_min`: لا يُخترع عنصرٌ.
- `istikmal_khutwa` و`istikmal_tamm`: من اتّبع إصلاحًا أدنى `x` فأضاف جزءَه `S` بقي `x ∖ S` إصلاحًا أدنى، وإن أضاف كلَّه صار الإكمالُ `0` (P).
- `lazim_iff_kull_ikmal` و`lazimMask_kull_ikmal`: **اللازمُ** (ما يشترك فيه كلُّ إصلاحٍ أدنى) هو بالضبط ما يشترك فيه **كلُّ** إكمال؛ فهو التنبّؤُ اليقينيّ، وما
  عداه بدائل (المرفق: «أيّ علاقة تسمح باستخراج نتيجة» لا «سبب وحيد»)؛ و`fard_iff_aqall`: المتبقّي مفردٌ ⟺ للصيغة أقلُّ إكمال.
- `la_yufid_ghayr_mumkin` و`mumkin_muaththir` و`mumkinMask_iff`: **الممكنُ** (ما في بعض الإصلاحات الدنيا): ما خرج عنه حذفُه من أيّ إكمالٍ يُبقيه إكمالًا،
  وما دخل فيه حذفُه من إصلاحٍ أدنى يُفسده.
- `mem_baqi_masarat` و`wirath_ikmal`: تعريفُ المرفق لـ«أصغر إصلاح» (الباقي من كلّ مسارٍ بعد طرح الحيّ ثمّ الأدنى بالاحتواء) هو `baqi` على صيغةٍ من مسارات،
  ومسارُ الابن الحاملُ مسارَ أبيه يورّث اكتمالَه إلى الأب.
- `sahb_la_yustantaj`: **على الشاهد**: صيغتان لهما متبقٍّ واحد عند معلومٍ واحد ويفترق متبقّياهما بعد سحب شاهد؛ فالسحبُ يلزمه حملُ الطرق (المصفوفة
  `U` في المرفق) لا المتبقّي وحده.

**لا يُدّعى:** أنّ الصيغةَ الموجبةَ تمثّل معرفةً لغويّةً أو واقعيّة (الذرّاتُ أسماءُ شواهد معطاة)؛ ولا أنّ أقلَّ إصلاحٍ بالاحتواء أرخصُه ولا أنّه الوحيد
(يقوله المرفق نفسُه، §٢)؛ ولا الكلفة (الحجمُ الأسّيّ للعائلة معلَن في `Nizam/Baqi.lean`)؛ ولا السحبَ نفسَه (`Nizam/TaghyirMarifi.lean`)؛ ولا ربطَ الذرّات بمودَعاتٍ مختومة.
بلا ثغرةٍ في البرهان ولا مسلَّمةٍ جديدة، ولا تقييمٍ أصليٍّ في `decide`.
-/

namespace Nizam
namespace Naqis

open Nizam.Baqi

/-! ## ١. الأقنعة: الطرحُ والتناظر -/

/-- ما في `y` دون ما في `S`. -/
def qat (S y : Nat) : Nat := y ^^^ (y &&& S)

theorem qat_bit (S y j : Nat) : (qat S y).testBit j = (y.testBit j && !S.testBit j) := by
  unfold qat
  simp only [Nat.testBit_xor, Nat.testBit_and]
  cases y.testBit j <;> cases S.testBit j <;> rfl

theorem dimn_antisym {x y : Nat} (h1 : dimn x y = true) (h2 : dimn y x = true) : x = y := by
  apply Nat.eq_of_testBit_eq
  intro i
  have a := (dimn_iff x y).1 h1 i
  have b := (dimn_iff y x).1 h2 i
  cases hx : x.testBit i <;> cases hy : y.testBit i <;> simp_all

theorem dimn_aw_yamin (x y : Nat) : dimn x (x ||| y) = true :=
  (dimn_iff _ _).2 fun i h => by simp [Nat.testBit_or, h]

theorem dimn_aw_yasar (x y : Nat) : dimn y (x ||| y) = true :=
  (dimn_iff _ _).2 fun i h => by simp [Nat.testBit_or, h]

theorem dimn_qat (S y : Nat) : dimn (qat S y) y = true :=
  (dimn_iff _ _).2 fun i h => by
    rw [qat_bit] at h
    simp only [Bool.and_eq_true] at h
    exact h.1

theorem dimn_qat_aw (S y : Nat) : dimn y (S ||| qat S y) = true :=
  (dimn_iff _ _).2 fun i h => by
    simp only [Nat.testBit_or, qat_bit, h, Bool.true_and, Bool.or_eq_true, Bool.not_eq_true']
    cases S.testBit i <;> simp

theorem dimn_qat_min (S t s : Nat) (h : dimn t (S ||| s) = true) : dimn (qat S t) s = true :=
  (dimn_iff _ _).2 fun i hi => by
    have h1 := (dimn_iff _ _).1 h i
    rw [qat_bit] at hi
    simp only [Bool.and_eq_true, Bool.not_eq_true'] at hi
    have := h1 hi.1
    simp only [Nat.testBit_or, Bool.or_eq_true] at this
    rcases this with hS | hs
    · rw [hi.2] at hS; exact absurd hS (by simp)
    · exact hs

theorem dimn_min_qat (S t s : Nat) (h : dimn (qat S t) s = true) : dimn t (S ||| s) = true :=
  (dimn_iff _ _).2 fun i hi => by
    have h1 := (dimn_iff _ _).1 h i
    simp only [Nat.testBit_or, Bool.or_eq_true]
    cases hS : S.testBit i
    · right
      apply h1
      rw [qat_bit]; simp [hi, hS]
    · left; rfl

theorem qat_nafs (x : Nat) : qat x x = 0 := by
  apply Nat.eq_of_testBit_eq
  intro i
  rw [qat_bit, Nat.zero_testBit]
  cases x.testBit i <;> rfl

theorem qat_munfasil {S x : Nat} (h : S &&& x = 0) : qat S x = x := by
  apply Nat.eq_of_testBit_eq
  intro i
  have := congrArg (fun n => n.testBit i) h
  simp only [Nat.testBit_and, Nat.zero_testBit] at this
  rw [qat_bit]
  cases hx : x.testBit i <;> cases hS : S.testBit i <;> simp_all

theorem aw_and_zero {a b D : Nat} : (a ||| b) &&& D = 0 ↔ a &&& D = 0 ∧ b &&& D = 0 := by
  constructor
  · intro h
    constructor <;> apply Nat.eq_of_testBit_eq <;> intro i <;>
      have := congrArg (fun n => n.testBit i) h <;>
      simp only [Nat.testBit_and, Nat.testBit_or, Nat.zero_testBit] at this ⊢ <;>
      cases ha : a.testBit i <;> cases hb : b.testBit i <;> cases hd : D.testBit i <;> simp_all
  · rintro ⟨h1, h2⟩
    apply Nat.eq_of_testBit_eq
    intro i
    have e1 := congrArg (fun n => n.testBit i) h1
    have e2 := congrArg (fun n => n.testBit i) h2
    simp only [Nat.testBit_and, Nat.testBit_or, Nat.zero_testBit] at e1 e2 ⊢
    cases ha : a.testBit i <;> cases hb : b.testBit i <;> cases hd : D.testBit i <;> simp_all

theorem and_zero_dimn {x y D : Nat} (hx : x &&& D = 0) (h : dimn y x = true) : y &&& D = 0 := by
  apply Nat.eq_of_testBit_eq
  intro i
  have e := congrArg (fun n => n.testBit i) hx
  have hy := (dimn_iff _ _).1 h i
  simp only [Nat.testBit_and, Nat.zero_testBit] at e ⊢
  cases hyb : y.testBit i <;> cases hd : D.testBit i <;> simp_all


/-! ## ٢. الإكمال والأدنى منه -/

/-- **إكمالٌ** للصيغة `f` فوق المعلوم `K`: مجموعةٌ لا تمسّ المنفيَّ `D` وتصدق بها الصيغةُ مع `K`. -/
def Yukmil (K D : Nat) (f : Sigha) (s : Nat) : Prop :=
  s &&& D = 0 ∧ qima (fun i => (K ||| s).testBit i) f = true

theorem yukmil_baqi {K D : Nat} {f : Sigha} {x : Nat} (h : x ∈ baqi K D f) : Yukmil K D f x :=
  let ⟨q, d⟩ := baqi_sahih K D f x h
  ⟨d, q⟩

theorem yukmil_kamil {K D : Nat} {f : Sigha} {s : Nat} (h : Yukmil K D f s) :
    ∃ x ∈ baqi K D f, dimn x s = true :=
  baqi_kamil K D f s h.1 h.2

/-- الإكمالُ رتيبٌ: ما أحاط بإكمالٍ ولم يمسّ المنفيَّ إكمالٌ. -/
theorem yukmil_aqsa {K D : Nat} {f : Sigha} {s t : Nat} (h : Yukmil K D f s)
    (hst : dimn s t = true) (ht : t &&& D = 0) : Yukmil K D f t := by
  refine ⟨ht, qima_ratiba _ _ (fun i hi => ?_) f h.2⟩
  have := (dimn_iff _ _).1 hst i
  simp only [Nat.testBit_or, Bool.or_eq_true] at hi ⊢
  exact hi.imp id this

/-- **المتبقّي يُعرَّف بالدلالة وحدَها:** عنصرُه إكمالٌ لا يحويه إكمالٌ أصغرُ منه. فالصيغةُ الإجرائيّةُ
(`adna` و`flatMap` في `Nizam/Baqi.lean`) تطابق «الأدنى بالاحتواء من الإكمالات». -/
theorem mem_baqi_iff (K D : Nat) (f : Sigha) (x : Nat) :
    x ∈ baqi K D f ↔ Yukmil K D f x ∧ ∀ y, Yukmil K D f y → dimn y x = true → y = x := by
  constructor
  · intro hx
    refine ⟨yukmil_baqi hx, fun y hy hyx => ?_⟩
    obtain ⟨z, hz, hzy⟩ := yukmil_kamil hy
    have hzx : z = x := baqi_adna K D f z hz x hx (dimn_trans hzy hyx)
    subst hzx
    exact dimn_antisym hyx hzy
  · rintro ⟨hx, hmin⟩
    obtain ⟨z, hz, hzx⟩ := yukmil_kamil hx
    have := hmin z (yukmil_baqi hz) hzx
    rw [this] at hz
    exact hz

theorem mem_adna_iff {l : List Nat} {x : Nat} :
    x ∈ adna l ↔ x ∈ l ∧ ∀ y ∈ l, dimn y x = true → y = x := by
  unfold adna
  rw [List.mem_filter]
  apply and_congr_right
  intro _
  simp only [Bool.not_eq_true', List.any_eq_false, Bool.and_eq_true, bne_iff_ne, not_and, ne_eq]
  constructor
  · intro h y hy hyx
    exact Classical.byContradiction fun hne => h y hy hyx hne
  · intro h y hy hyx hne
    exact hne (h y hy hyx)

/-- هل يمكن إكمالُها أصلًا؟ ⟺ المتبقّي غيرُ فارغ (⟺ الحكمُ ليس «ممتنعًا»). -/
theorem yumkin_ikmal_iff (K D : Nat) (f : Sigha) :
    (∃ s, Yukmil K D f s) ↔ baqi K D f ≠ [] := by
  constructor
  · rintro ⟨s, hs⟩ h
    obtain ⟨x, hx, _⟩ := yukmil_kamil hs
    rw [h] at hx
    exact absurd hx (by simp)
  · intro h
    cases hb : baqi K D f with
    | nil => exact absurd hb h
    | cons x xs => exact ⟨x, yukmil_baqi (by rw [hb]; simp)⟩

/-! ## ٣. قانونُ التحديث: ما يبقى من المتبقّي حين يُضاف معلوم -/

/-- إضافةُ `S` إلى المعلوم تُنقل إلى الإكمال: إكمالُ `s` فوق `K ∪ S` هو إكمالُ `S ∪ s` فوق `K`. -/
theorem yukmil_zid {K D : Nat} {f : Sigha} {S : Nat} (hS : S &&& D = 0) (s : Nat) :
    Yukmil (K ||| S) D f s ↔ Yukmil K D f (S ||| s) := by
  unfold Yukmil
  rw [aw_and_zero, Nat.or_assoc]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨⟨hS, h1⟩, h2⟩
  · rintro ⟨⟨_, h1⟩, h2⟩; exact ⟨h1, h2⟩

/-- ما يُطرح منه المعلومُ الجديد يبقى إكمالًا فوق المعلوم الأوسع. -/
theorem yukmil_qat {K D : Nat} {f : Sigha} {S y : Nat} (hS : S &&& D = 0) (hy : Yukmil K D f y) :
    Yukmil (K ||| S) D f (qat S y) := by
  rw [yukmil_zid hS]
  exact yukmil_aqsa hy (dimn_qat_aw S y)
    ((aw_and_zero).2 ⟨hS, and_zero_dimn hy.1 (dimn_qat S y)⟩)

/-- **قانونُ التحديث:** إن أُضيف المعلومُ `S` (لا يمسّ المنفيَّ) فمتبقّي `K ∪ S` هو الأدنى من
`{y ∖ S : y ∈ متبقّي K}`. فالتحديثُ يُحسب من المتبقّي القديم وحدَه، لا من الصيغة. -/
theorem baqi_zid_iff (K D : Nat) (f : Sigha) {S : Nat} (hS : S &&& D = 0) (x : Nat) :
    x ∈ baqi (K ||| S) D f ↔ x ∈ adna ((baqi K D f).map (qat S)) := by
  rw [mem_baqi_iff, mem_adna_iff]
  constructor
  · rintro ⟨hx, hmin⟩
    have hx' := (yukmil_zid hS x).1 hx
    obtain ⟨y, hy, hyx⟩ := yukmil_kamil hx'
    have hq : dimn (qat S y) x = true := dimn_qat_min S y x hyx
    have hqy : Yukmil (K ||| S) D f (qat S y) := yukmil_qat hS (yukmil_baqi hy)
    have hxe : qat S y = x := hmin _ hqy hq
    refine ⟨List.mem_map.2 ⟨y, hy, hxe⟩, fun z hz hzx => ?_⟩
    obtain ⟨y', hy', rfl⟩ := List.mem_map.1 hz
    exact hmin _ (yukmil_qat hS (yukmil_baqi hy')) hzx
  · rintro ⟨hxm, hmin⟩
    obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hxm
    refine ⟨yukmil_qat hS (yukmil_baqi hy), fun z hz hzx => ?_⟩
    have hz' := (yukmil_zid hS z).1 hz
    obtain ⟨y', hy', hy'z⟩ := yukmil_kamil hz'
    have h1 : dimn (qat S y') z = true := dimn_qat_min S y' z hy'z
    have h2 : qat S y' = qat S y :=
      hmin _ (List.mem_map.2 ⟨y', hy', rfl⟩) (dimn_trans h1 hzx)
    rw [h2] at h1
    exact dimn_antisym hzx h1

/-- **خطوةُ الاستكمال:** من اتّبع إصلاحًا أدنى `x` فأضاف جزءَه `S` بقي `x ∖ S` إصلاحًا أدنى. -/
theorem istikmal_khutwa {K D : Nat} {f : Sigha} {x S : Nat} (hx : x ∈ baqi K D f)
    (hSx : dimn S x = true) : qat S x ∈ baqi (K ||| S) D f := by
  have hS : S &&& D = 0 := and_zero_dimn (baqi_sahih K D f x hx).2 hSx
  rw [baqi_zid_iff K D f hS, mem_adna_iff]
  refine ⟨List.mem_map.2 ⟨x, hx, rfl⟩, fun z hz hzx => ?_⟩
  obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hz
  -- y ≤ S ∪ qat S y ≤ S ∪ qat S x = x، وكلاهما أدنى
  have h1 : dimn y x = true := by
    refine (dimn_iff _ _).2 fun i hi => ?_
    have a := (dimn_iff _ _).1 (dimn_qat_aw S y) i hi
    have b := (dimn_iff _ _).1 hzx
    have c := (dimn_iff _ _).1 hSx
    simp only [Nat.testBit_or, Bool.or_eq_true] at a
    rcases a with a | a
    · exact c i a
    · have := (dimn_iff _ _).1 (dimn_qat S x) i (b i a)
      exact this
  have : y = x := baqi_adna K D f y hy x hx h1
  rw [this]

/-- إن اتُّبع الإصلاحُ كلُّه صار المتبقّي `[∅]`-حاويًا: الصيغةُ صادقةٌ بالمعلوم الجديد. -/
theorem istikmal_tamm {K D : Nat} {f : Sigha} {x : Nat} (hx : x ∈ baqi K D f) :
    0 ∈ baqi (K ||| x) D f := by
  have := istikmal_khutwa hx (dimn_nafs x)
  rwa [qat_nafs] at this

/-- كلُّ عنصرٍ من المتبقّي الجديد بقيّةُ عنصرٍ من القديم (لا يُخترع شيءٌ). -/
theorem baqi_zid_min {K D : Nat} {f : Sigha} {S x : Nat} (hS : S &&& D = 0)
    (hx : x ∈ baqi (K ||| S) D f) : ∃ y ∈ baqi K D f, qat S y = x := by
  have := adna_min ((baqi_zid_iff K D f hS x).1 hx)
  obtain ⟨y, hy, e⟩ := List.mem_map.1 this
  exact ⟨y, hy, e⟩

/-! ## ٤. اللازمُ والممكن -/

/-- **اللازم:** ذرّةٌ في كلّ إصلاحٍ أدنى. هو بالضبط ما يشترك فيه **كلُّ** إكمال (لا الأدنى وحدَه)؛
فهو التنبّؤُ اليقينيّ بالناقص، وما عداه بدائلُ. -/
theorem lazim_iff_kull_ikmal (K D : Nat) (f : Sigha) (i : Nat) :
    (∀ x ∈ baqi K D f, x.testBit i = true) ↔ (∀ s, Yukmil K D f s → s.testBit i = true) := by
  constructor
  · intro h s hs
    obtain ⟨x, hx, hxs⟩ := yukmil_kamil hs
    exact (dimn_iff _ _).1 hxs i (h x hx)
  · intro h x hx
    exact h x (yukmil_baqi hx)

/-- **الممكن:** ذرّةٌ في بعض الإصلاحات الدنيا. وما ليس بممكنٍ لا يفيد: حذفُه من أيّ إكمالٍ يُبقيه إكمالًا. -/
theorem la_yufid_ghayr_mumkin (K D : Nat) (f : Sigha) (i : Nat)
    (h : ∀ x ∈ baqi K D f, x.testBit i = false) (s : Nat) (hs : Yukmil K D f s) :
    Yukmil K D f (qat (1 <<< i) s) := by
  obtain ⟨x, hx, hxs⟩ := yukmil_kamil hs
  have hxq : dimn x (qat (1 <<< i) s) = true := by
    refine (dimn_iff _ _).2 fun j hj => ?_
    rw [qat_bit]
    have hjs := (dimn_iff _ _).1 hxs j hj
    have hji : j ≠ i := by
      rintro rfl
      have := h x hx
      rw [this] at hj
      exact absurd hj (by simp)
    have : (1 <<< i).testBit j = false := by
      have := Aqd.bit_wahid (r := i) (j := j)
      cases hb : (1 <<< i).testBit j
      · rfl
      · exact absurd (this.1 hb) hji
    rw [this, hjs]; rfl
  exact yukmil_aqsa (yukmil_baqi hx) hxq
    (and_zero_dimn hs.1 (dimn_qat _ _))

/-- **الممكنُ مؤثِّر:** ذرّةٌ في إصلاحٍ أدنى يفسد الإكمالُ إن حُذفت منه. فـ«الممكن» ليس أقلَّ من «ما قد يهمّ». -/
theorem mumkin_muaththir (K D : Nat) (f : Sigha) (i : Nat) {x : Nat} (hx : x ∈ baqi K D f)
    (hi : x.testBit i = true) : ¬ Yukmil K D f (qat (1 <<< i) x) := by
  intro hy
  have hxy : dimn (qat (1 <<< i) x) x = true := dimn_qat _ _
  have := ((mem_baqi_iff K D f x).1 hx).2 _ hy hxy
  have h2 := congrArg (fun n => n.testBit i) this
  simp only [qat_bit] at h2
  have hb : (1 <<< i).testBit i = true := by
    have := Aqd.bit_wahid (r := i) (j := i); exact this.2 rfl
  rw [hb, hi] at h2
  simp at h2

/-- **المفرد:** إن كان للصيغة أقلُّ إكمالٍ (يحويه كلُّ إكمال) فالمتبقّي هو هو وحدَه — وعكسُه. -/
theorem fard_iff_aqall (K D : Nat) (f : Sigha) (x : Nat) :
    (∀ z, z ∈ baqi K D f ↔ z = x) ↔
      (Yukmil K D f x ∧ ∀ s, Yukmil K D f s → dimn x s = true) := by
  constructor
  · intro h
    have hx : x ∈ baqi K D f := (h x).2 rfl
    refine ⟨yukmil_baqi hx, fun s hs => ?_⟩
    obtain ⟨z, hz, hzs⟩ := yukmil_kamil hs
    rw [(h z).1 hz] at hzs
    exact hzs
  · rintro ⟨hx, hall⟩ z
    constructor
    · intro hz
      have hxb : x ∈ baqi K D f :=
        (mem_baqi_iff K D f x).2 ⟨hx, fun y hy hyx => dimn_antisym hyx (hall y hy)⟩
      exact (baqi_adna K D f x hxb z hz (hall z (yukmil_baqi hz))).symm
    · rintro rfl
      exact (mem_baqi_iff K D f z).2 ⟨hx, fun y hy hyx => dimn_antisym hyx (hall y hy)⟩

/-! ## ٥. السحبُ لا يُشتقّ من المتبقّي وحدَه (على الشاهد) -/

/-- صيغتان مختلفتان لهما متبقٍّ واحد عند معلومٍ واحد (`K = {0,1}`: كلاهما صادقٌ فالمتبقّي `[∅]`)، ويفترق
متبقّياهما بعد سحب الذرّة `0` (`K' = {1}`). فمن المتبقّي وحدَه لا يُعلَم ما بعد السحب: السحبُ يلزمه حملُ
الطرق (المصفوفةُ `U` في المرفق)، وهو ما يحمله `Nizam/TaghyirMarifi.lean`. -/
theorem sahb_la_yustantaj :
    baqi 3 0 (.dharra 0) = baqi 3 0 (.dharra 1) ∧
    baqi (qat 1 3) 0 (.dharra 0) ≠ baqi (qat 1 3) 0 (.dharra 1) := by decide


/-! ## ٦. الصيغةُ مجموعَ مسارات: تعريفُ المرفق لـ«أصغر إصلاح» هو `baqi` -/

/-- قناعُ مسارٍ: اتّحادُ ذرّاته. -/
def maskOf : List Nat → Nat
  | [] => 0
  | i :: p => (1 <<< i) ||| maskOf p

/-- مسارٌ: اجتماعُ ذرّاته (صيغةٌ موجبة). -/
def masar : List Nat → Sigha
  | [] => .sadiq
  | i :: p => .wa (.dharra i) (masar p)

/-- صيغةٌ من مسارات: فصلُها (لا يلزم من الصيغة إلّا أحدُها). والفارغةُ كاذبة. -/
def sighaOf : List (List Nat) → Sigha
  | [] => .kadhib
  | p :: ps => .aw (masar p) (sighaOf ps)

theorem testBit_maskOf (p : List Nat) (j : Nat) : (maskOf p).testBit j = true ↔ j ∈ p := by
  induction p with
  | nil => simp [maskOf]
  | cons i p ih =>
    simp only [maskOf, Nat.testBit_or, Bool.or_eq_true, Aqd.bit_wahid, ih, List.mem_cons]

theorem qima_masar (T : Nat) (p : List Nat) :
    qima (fun i => T.testBit i) (masar p) = true ↔ dimn (maskOf p) T = true := by
  induction p with
  | nil => simp [masar, qima, maskOf, dimn]
  | cons i p ih =>
    rw [dimn_iff] at ih ⊢
    simp only [masar, qima, Bool.and_eq_true, ih]
    constructor
    · rintro ⟨hi, h⟩ j hj
      simp only [maskOf, Nat.testBit_or, Bool.or_eq_true, Aqd.bit_wahid] at hj
      rcases hj with rfl | hj
      · exact hi
      · exact h j hj
    · intro h
      refine ⟨h i ?_, fun j hj => h j ?_⟩
      · simp [maskOf, Nat.testBit_or]
      · simp [maskOf, Nat.testBit_or, hj]

theorem qima_sighaOf (T : Nat) (ps : List (List Nat)) :
    qima (fun i => T.testBit i) (sighaOf ps) = true ↔ ∃ p ∈ ps, dimn (maskOf p) T = true := by
  induction ps with
  | nil => simp [sighaOf, qima]
  | cons p ps ih =>
    simp only [sighaOf, qima, Bool.or_eq_true, qima_masar, ih, List.mem_cons]
    constructor
    · rintro (h | ⟨q, hq, h⟩)
      · exact ⟨p, Or.inl rfl, h⟩
      · exact ⟨q, Or.inr hq, h⟩
    · rintro ⟨q, rfl | hq, h⟩
      · exact Or.inl h
      · exact Or.inr ⟨q, hq, h⟩

/-- **الباقي من كلّ مسارٍ بعد طرح الحيّ** (تعريفُ المرفق، §«أصغر إصلاح»)، ما لم يمسّ المنفيَّ. -/
def baqiMasarat (K D : Nat) (ps : List (List Nat)) : List Nat :=
  (ps.map fun p => qat K (maskOf p)).filter fun r => r &&& D == 0

theorem mem_baqiMasarat {K D : Nat} {ps : List (List Nat)} {r : Nat} :
    r ∈ baqiMasarat K D ps ↔ r &&& D = 0 ∧ ∃ p ∈ ps, qat K (maskOf p) = r := by
  unfold baqiMasarat
  simp only [List.mem_filter, List.mem_map, beq_iff_eq]
  constructor
  · rintro ⟨⟨p, hp, rfl⟩, h⟩; exact ⟨h, p, hp, rfl⟩
  · rintro ⟨h, p, hp, rfl⟩; exact ⟨⟨p, hp, rfl⟩, h⟩

theorem dimn_mask_qat (K m : Nat) : dimn m (K ||| qat K m) = true :=
  (dimn_iff _ _).2 fun i hi => by
    simp only [Nat.testBit_or, qat_bit, hi, Bool.true_and, Bool.or_eq_true, Bool.not_eq_true']
    cases K.testBit i <;> simp

theorem yukmil_sighaOf {K D : Nat} {ps : List (List Nat)} {s : Nat} :
    Yukmil K D (sighaOf ps) s ↔ s &&& D = 0 ∧ ∃ p ∈ ps, dimn (maskOf p) (K ||| s) = true := by
  unfold Yukmil
  rw [qima_sighaOf]

/-- **`baqi` هو «أصغر إصلاح» في المرفق:** متبقّي صيغةٍ من مسارات = الأدنى بالاحتواء من
«الباقي من كلّ مسارٍ بعد طرح الحيّ» (المرفقُ §٢: «الباقي من كلّ مسار بعد طرح ما هو حيّ، ثمّ تُحذف كلُّ بقيّةٍ تحوي
أصغرَ منها»). وهو أدنى بالاحتواء لا أرخص ولا وحيد (قولُ المرفق نفسِه). -/
theorem mem_baqi_masarat (K D : Nat) (ps : List (List Nat)) (x : Nat) :
    x ∈ baqi K D (sighaOf ps) ↔ x ∈ adna (baqiMasarat K D ps) := by
  rw [mem_baqi_iff, mem_adna_iff]
  -- كلُّ بقيّةٍ مسارٍ (غيرِ ماسّةٍ بالمنفيّ) إكمال
  have hrem : ∀ p ∈ ps, qat K (maskOf p) &&& D = 0 → Yukmil K D (sighaOf ps) (qat K (maskOf p)) :=
    fun p hp hD => yukmil_sighaOf.2 ⟨hD, p, hp, dimn_mask_qat K _⟩
  constructor
  · rintro ⟨hx, hmin⟩
    obtain ⟨hD, p, hp, hpx⟩ := yukmil_sighaOf.1 hx
    have hle : dimn (qat K (maskOf p)) x = true := dimn_qat_min K _ x hpx
    have hDr : qat K (maskOf p) &&& D = 0 := and_zero_dimn hD hle
    have heq : qat K (maskOf p) = x := hmin _ (hrem p hp hDr) hle
    refine ⟨mem_baqiMasarat.2 ⟨hD, p, hp, heq⟩, fun y hy hyx => ?_⟩
    obtain ⟨hDy, q, hq, rfl⟩ := mem_baqiMasarat.1 hy
    exact hmin _ (hrem q hq hDy) hyx
  · rintro ⟨hx, hmin⟩
    obtain ⟨hD, p, hp, rfl⟩ := mem_baqiMasarat.1 hx
    refine ⟨hrem p hp hD, fun z hz hzx => ?_⟩
    obtain ⟨hDz, q, hq, hqz⟩ := yukmil_sighaOf.1 hz
    have hle : dimn (qat K (maskOf q)) z = true := dimn_qat_min K _ z hqz
    have hDr : qat K (maskOf q) &&& D = 0 := and_zero_dimn hDz hle
    have h2 : qat K (maskOf q) = qat K (maskOf p) :=
      hmin _ (mem_baqiMasarat.2 ⟨hDr, q, hq, rfl⟩) (dimn_trans hle hzx)
    rw [h2] at hle
    exact dimn_antisym hzx hle


/-- **الوراثةُ في المرفق (الخاصّةُ الكسريّة):** مسارُ الابن يحمل مسارَ أبيه، فاكتمالُ الابن يستلزم اكتمالَ الأب
(وما نقص الأبَ ينقص الابنَ). -/
theorem wirath_ikmal {K D : Nat} {a b : List Nat} (h : dimn (maskOf a) (maskOf b) = true)
    (hb : 0 ∈ baqi K D (masar b)) : 0 ∈ baqi K D (masar a) := by
  rw [P_iff] at hb ⊢
  simp only [qima_masar] at hb ⊢
  exact dimn_trans h hb

/-! ## ٧. اللازمُ والممكن أقنعةً محسوبة -/

/-- قناعُ ما يشترك فيه كلُّ عنصرٍ من القائمة (فارغةٌ للقائمة الفارغة). -/
def lazimMask : List Nat → Nat
  | [] => 0
  | x :: xs => xs.foldl (· &&& ·) x

/-- قناعُ اتّحاد عناصر القائمة. -/
def mumkinMask (l : List Nat) : Nat := l.foldl (· ||| ·) 0

private theorem foldl_and_bit (xs : List Nat) (a i : Nat) :
    (xs.foldl (· &&& ·) a).testBit i = (a.testBit i && xs.all fun x => x.testBit i) := by
  induction xs generalizing a with
  | nil => simp
  | cons x xs ih =>
    simp only [List.foldl_cons, ih, Nat.testBit_and, List.all_cons]
    cases a.testBit i <;> cases x.testBit i <;> simp

private theorem foldl_or_bit (xs : List Nat) (a i : Nat) :
    (xs.foldl (· ||| ·) a).testBit i = (a.testBit i || xs.any fun x => x.testBit i) := by
  induction xs generalizing a with
  | nil => simp
  | cons x xs ih =>
    simp only [List.foldl_cons, ih, Nat.testBit_or, List.any_cons]
    cases a.testBit i <;> cases x.testBit i <;> simp

theorem testBit_lazimMask {l : List Nat} (h : l ≠ []) (i : Nat) :
    (lazimMask l).testBit i = true ↔ ∀ x ∈ l, x.testBit i = true := by
  cases l with
  | nil => exact absurd rfl h
  | cons x xs =>
    simp only [lazimMask, foldl_and_bit, Bool.and_eq_true, List.all_eq_true, List.mem_cons,
      forall_eq_or_imp]

theorem testBit_mumkinMask (l : List Nat) (i : Nat) :
    (mumkinMask l).testBit i = true ↔ ∃ x ∈ l, x.testBit i = true := by
  unfold mumkinMask
  rw [foldl_or_bit]
  simp [List.any_eq_true]

/-- **اللازمُ المحسوب:** إن أمكن الإكمالُ فالقناعُ الذي تطبعه الأداةُ هو ما يشترك فيه كلُّ إكمال. -/
theorem lazimMask_kull_ikmal {K D : Nat} {f : Sigha} (h : baqi K D f ≠ []) (i : Nat) :
    (lazimMask (baqi K D f)).testBit i = true ↔ ∀ s, Yukmil K D f s → s.testBit i = true := by
  rw [testBit_lazimMask h, lazim_iff_kull_ikmal]

/-- **الممكنُ المحسوب:** الذرّةُ في بعض الإصلاحات الدنيا ⟺ قناعُ الاتّحاد. -/
theorem mumkinMask_iff (K D : Nat) (f : Sigha) (i : Nat) :
    (mumkinMask (baqi K D f)).testBit i = true ↔ ∃ x ∈ baqi K D f, x.testBit i = true :=
  testBit_mumkinMask _ _

end Naqis
end Nizam
