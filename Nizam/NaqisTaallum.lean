import Nizam.Naqis
import Nabt.RuleLearning

/-!
# مسارُ التعلّم على المتبقّي: وصلُ فضاء الفرضيّات (`Nabt.RuleLearning`) بجبر المتبقّي (`Nizam.Baqi.baqi`)

سندُه طلبُ المالك في الجلسة (2026-12-31، 11:06 بتوقيت عمّان): «… وبناء مسار التعلم للمعرفة المحسوبة والتنبوء بالمفهوم الناقص واستكماله».
وهو بناءُ البنّاء على قطعتين مبنيّتين قبله لا على نصٍّ جديد: `Nabt/RuleLearning.lean` (فضاءُ فرضيّاتٍ منتهٍ تُرشِّحه الملاحظات؛ لا يفترض
أنّ الفرضيّة الصحيحة فيه) و`Nizam/Naqis.lean` (الإكمالُ والمتبقّي واللازم). والوصلُ بينهما هنا تعيينُ البنّاء:

* الفرضيّةُ صيغةٌ موجبةٌ `Sigha` تقول متى يكتمل المفهوم؛ والملاحظةُ «عالمٌ» قناعُ ذرّاته الصادقة `W` بتسميةٍ صادقةٍ أو كاذبة أو مجهولة
  (`Observation Nat`)؛ والمقيِّمُ `taqyim` هو `eval` في `RuleLearning`.
* **الإكمالُ اليقينيّ** `Yaqini`: ما يُكمل **كلَّ** فرضيّةٍ باقية. وهو بالتعريف إكمالُ **وصلِ** الفرضيّات (`jami`)، فالمتبقّي
  `baqi K D (jami fs)` هو الأدنى بالاحتواء من الإكمالات اليقينيّة (`mem_baqi_jami_iff`)، وما يُقرِّره `RuleLearning.consensus` على
  عالمِ `K ∪ s` هو هو (`yaqini_iff_consensus`).
* **المسارُ** `masarTaallum`: ترشيحُ الفضاء بملاحظاتٍ متتالية (`foldl` على `RuleLearning.update`).
* **التنبّؤُ** `Tanabbu`: ذرّةٌ تلزم كلَّ فرضيّةٍ باقية (وكلُّ فرضيّةٍ منها قابلةٌ للإكمال أصلًا)؛ وقناعُها المحسوب `tanabbuMask`.

ما تُثبته المبرهنات (Lean 4.34.1، بلا Mathlib):
1. سلامةُ الإكمال اليقينيّ: إن كانت الفرضيّةُ الصحيحة في الفضاء فكلُّ إكمالٍ يقينيّ يُكمل مفهومَها (`sahih_haqiqi`، و`sahih_consensus` من
   `RuleLearning.consensus_correct_of_true_member`)؛ وبعد مسارٍ من ملاحظاتٍ صادقةٍ كلُّ عنصرٍ في متبقّي الفضاء المُرشَّح إكمالٌ لها (`masar_sahih`).
2. التعلّمُ لا يرفع الكلفة: كلُّ إكمالٍ يقينيٍّ أدنى قبل الترشيح يحوي إكمالًا يقينيًّا أدنى بعده (`taklifa_la_tazid`، `taklifa_masar`)؛ وما كان
   يقينيًّا يبقى يقينيًّا (`yaqini_mono`، `yaqini_update`)، وبعد ملاحظةٍ واحدةٍ اليقينيُّ هو بالضبط ما يُكمل كلَّ فرضيّةٍ صادقةٍ معها
   (`yaqini_update_iff`).
3. التعلّمُ يزيد التنبّؤ: ما تُنُبِّئ به يبقى مُتنبَّأً به بعد كلّ ترشيح (`tanabbu_yazid`، `tanabbu_masar`)، وهو للفرضيّة الصحيحة
   الباقية صحيحٌ (`tanabbu_sahih`)، وقناعُه المحسوب يطابقه (`testBit_tanabbuMask`).
4. الصحيحُ لا يُسقَط بملاحظةٍ صادقة (`masar_yabqa`، من `RuleLearning.true_model_survives`)، وكلُّ فرضيّةٍ في المسار كانت في الفضاء
   (`mem_masar_subset`).

وما لا تُثبته (وهو شرطٌ لا يُدّعى هنا): أنّ الفرضيّةَ الصحيحة في الفضاء الأوّل، وأنّ الملاحظات صادقة؛ وهما التزامان خارجيّان ورثتهما هذه القطعة
من `RuleLearning` (وشاهدُ سقوط السلامة بدون الأوّل `shahid_la_sahih_bila_asl`). ولا تُثبت أنّ مسارًا ما يبلغ فرضيّةً واحدة، ولا أيّ حدٍّ لعدد
الملاحظات (يلزم تمييزٌ بين كلّ فرضيّتين: لا يُبنى هنا)، ولا أنّ الكلفةَ بالعدد (الأدنى بالاحتواء لا بالعدد، كما في `Nizam/Baqi.lean`)، ولا
نصَّ المرفق «نبت» في قانون العدّاد (لم يُبنَ)، ولا وصلَ `Madlul/NaqsWiratha` و`Nabt/Obligations` بالمتبقّي. والشواهد (`shahid_*`) أمثلةُ
`decide` على فضاءٍ من ثلاث فرضيّاتٍ ذرّيّة: توضّح الأقوال ولا تبرهن عمومها.
-/

namespace Nizam
namespace NaqisTaallum

open Nizam.Baqi Nizam.Naqis

/-! ## ١. الفرضيّةُ والوصل -/

/-- مقيِّمُ الصيغة الموجبة على «عالمٍ» قناعُه `W` (الذرّةُ `i` صادقةٌ فيه إن كان البتُّ `i` من `W` واحدًا). هو `eval`
في `Nabt.RuleLearning` بنموذجه `Sigha` ومُدخله `Nat`. -/
def taqyim (f : Sigha) (W : Nat) : Bool := qima (fun i => W.testBit i) f

/-- وصلُ فضاء الفرضيّات في صيغةٍ واحدة (الفارغُ صادقٌ دائمًا). -/
def jami : List Sigha → Sigha
  | [] => .sadiq
  | f :: fs => .wa f (jami fs)

theorem qima_jami (p : Nat → Bool) : ∀ fs : List Sigha,
    qima p (jami fs) = true ↔ ∀ f ∈ fs, qima p f = true
  | [] => by simp [jami, qima]
  | f :: fs => by
    simp only [jami, qima, Bool.and_eq_true, qima_jami p fs, List.mem_cons, forall_eq_or_imp]

/-! ## ٢. الإكمالُ اليقينيّ -/

/-- **الإكمالُ اليقينيّ:** مجموعةٌ لا تمسّ المنفيَّ `D` وتُكمل **كلَّ** فرضيّةٍ في الفضاء فوق المعلوم `K`. -/
def Yaqini (fs : List Sigha) (K D s : Nat) : Prop :=
  s &&& D = 0 ∧ ∀ f ∈ fs, qima (fun i => (K ||| s).testBit i) f = true

/-- الإكمالُ اليقينيّ هو إكمالُ **وصلِ** الفرضيّات. -/
theorem yaqini_iff_yukmil_jami (fs : List Sigha) (K D s : Nat) :
    Yaqini fs K D s ↔ Yukmil K D (jami fs) s := by
  unfold Yaqini Yukmil
  simp only [qima_jami]

/-- وبصياغةٍ أخرى: إكمالٌ لكلّ فرضيّةٍ على حدة، ولا يمسّ المنفيّ (والشرطُ الأخيرُ صريحٌ لأنّ الفضاء قد يكون فارغًا). -/
theorem yaqini_iff_kull (fs : List Sigha) (K D s : Nat) :
    Yaqini fs K D s ↔ s &&& D = 0 ∧ ∀ f ∈ fs, Yukmil K D f s := by
  unfold Yaqini Yukmil
  constructor
  · rintro ⟨h, hf⟩
    exact ⟨h, fun f hm => ⟨h, hf f hm⟩⟩
  · rintro ⟨h, hf⟩
    exact ⟨h, fun f hm => (hf f hm).2⟩

/-- الإكمالُ اليقينيّ هو إجماعُ `RuleLearning` على عالم `K ∪ s` بالصدق، لفضاءٍ غير فارغ (فالإجماعُ لا يصدر عن فضاءٍ فارغ). -/
theorem yaqini_iff_consensus (fs : List Sigha) (K D s : Nat) :
    (Yaqini fs K D s ∧ fs ≠ []) ↔
      (s &&& D = 0 ∧ Nabt.RuleLearning.consensus taqyim fs (K ||| s) = some true) := by
  rw [Nabt.RuleLearning.consensus_some_iff]
  unfold Yaqini taqyim
  constructor
  · rintro ⟨⟨h, hf⟩, hne⟩
    exact ⟨h, hne, hf⟩
  · rintro ⟨h, hne, hf⟩
    exact ⟨⟨h, hf⟩, hne⟩

/-- **السلامة:** إن كانت الفرضيّةُ الصحيحة `t` في الفضاء فكلُّ إكمالٍ يقينيٍّ يُكمل مفهومَها. -/
theorem sahih_haqiqi {fs : List Sigha} {K D s : Nat} {t : Sigha} (ht : t ∈ fs)
    (h : Yaqini fs K D s) : Yukmil K D t s :=
  ⟨h.1, h.2 t ht⟩

/-- والسلامةُ بإجماع `RuleLearning` نفسِه (`consensus_correct_of_true_member`): إن أجمع الفضاءُ على صدق عالم `K ∪ s` صدق على الصحيحة. -/
theorem sahih_consensus {fs : List Sigha} {K s : Nat} {t : Sigha} (ht : t ∈ fs)
    (h : Nabt.RuleLearning.consensus taqyim fs (K ||| s) = some true) :
    qima (fun i => (K ||| s).testBit i) t = true :=
  Nabt.RuleLearning.consensus_correct_of_true_member taqyim fs (K ||| s) true t ht h

/-- **المتبقّي اليقينيّ:** عنصرُ `baqi K D (jami fs)` إكمالٌ يقينيٌّ لا يحويه إكمالٌ يقينيٌّ أصغرُ منه (بالاحتواء). -/
theorem mem_baqi_jami_iff (fs : List Sigha) (K D x : Nat) :
    x ∈ baqi K D (jami fs) ↔
      Yaqini fs K D x ∧ ∀ y, Yaqini fs K D y → dimn y x = true → y = x := by
  rw [mem_baqi_iff]
  simp only [yaqini_iff_yukmil_jami]

/-! ## ٣. المسارُ: ترشيحُ الفضاء بالملاحظات -/

/-- المسارُ: ترشيحُ الفضاء بملاحظاتٍ متتالية (`RuleLearning.update` على التوالي). -/
def masarTaallum (fs : List Sigha) (os : List (Nabt.RuleLearning.Observation Nat)) : List Sigha :=
  os.foldl (fun g o => Nabt.RuleLearning.update taqyim g o) fs

@[simp] theorem masar_nil (fs : List Sigha) : masarTaallum fs [] = fs := rfl

@[simp] theorem masar_cons (fs : List Sigha) (o : Nabt.RuleLearning.Observation Nat)
    (os : List (Nabt.RuleLearning.Observation Nat)) :
    masarTaallum fs (o :: os) = masarTaallum (Nabt.RuleLearning.update taqyim fs o) os := rfl

/-- كلُّ فرضيّةٍ في المسار كانت في الفضاء الأوّل. -/
theorem mem_masar_subset : ∀ (os : List (Nabt.RuleLearning.Observation Nat)) (fs : List Sigha)
    {f : Sigha}, f ∈ masarTaallum fs os → f ∈ fs
  | [], _, _, h => h
  | o :: os, fs, _, h =>
    Nabt.RuleLearning.update_subset taqyim fs o (mem_masar_subset os _ h)

/-- **الصحيحُ لا يُسقَط بملاحظاتٍ صادقة:** إن كانت `t` في الفضاء وكلُّ ملاحظةٍ صادقةٌ عليها فهي في الفضاء بعد المسار. -/
theorem masar_yabqa : ∀ (os : List (Nabt.RuleLearning.Observation Nat)) (fs : List Sigha) (t : Sigha),
    t ∈ fs → (∀ o ∈ os, Nabt.RuleLearning.Truthful taqyim t o) → t ∈ masarTaallum fs os
  | [], _, _, ht, _ => ht
  | o :: os, fs, t, ht, h => by
    rw [masar_cons]
    exact masar_yabqa os _ t
      (Nabt.RuleLearning.true_model_survives taqyim fs o t ht (h o (List.mem_cons_self ..)))
      (fun o' ho' => h o' (List.mem_cons_of_mem _ ho'))

/-! ## ٤. التعلّمُ لا يرفع كلفة الاستكمال اليقينيّ -/

/-- اليقينيُّ يبقى يقينيًّا في فضاءٍ أصغر (جزءٍ منه). -/
theorem yaqini_mono {fs gs : List Sigha} (h : ∀ g ∈ gs, g ∈ fs) {K D s : Nat}
    (hy : Yaqini fs K D s) : Yaqini gs K D s :=
  ⟨hy.1, fun g hg => hy.2 g (h g hg)⟩

/-- وبعد ملاحظةٍ واحدة. -/
theorem yaqini_update (fs : List Sigha) (o : Nabt.RuleLearning.Observation Nat) {K D s : Nat}
    (hy : Yaqini fs K D s) : Yaqini (Nabt.RuleLearning.update taqyim fs o) K D s :=
  yaqini_mono (fun _ hg => Nabt.RuleLearning.update_subset taqyim fs o hg) hy

/-- **ما يصير يقينيًّا بملاحظةٍ:** بعدها اليقينيُّ بالضبط ما يُكمل كلَّ فرضيّةٍ صادقةٍ مع الملاحظة. -/
theorem yaqini_update_iff (fs : List Sigha) (K D s : Nat)
    (o : Nabt.RuleLearning.Observation Nat) :
    Yaqini (Nabt.RuleLearning.update taqyim fs o) K D s ↔
      s &&& D = 0 ∧ ∀ f ∈ fs, Nabt.RuleLearning.Truthful taqyim f o → Yukmil K D f s := by
  unfold Yaqini Yukmil
  constructor
  · rintro ⟨h, hf⟩
    exact ⟨h, fun f hm ht =>
      ⟨h, hf f ((Nabt.RuleLearning.mem_update_iff taqyim fs o f).2 ⟨hm, ht⟩)⟩⟩
  · rintro ⟨h, hf⟩
    refine ⟨h, fun f hm => ?_⟩
    obtain ⟨hm', ht⟩ := (Nabt.RuleLearning.mem_update_iff taqyim fs o f).1 hm
    exact (hf f hm' ht).2

/-- **الكلفةُ لا ترتفع:** في فضاءٍ أصغر يحوي كلُّ إكمالٍ يقينيٍّ أدنى للأكبر إكمالًا يقينيًّا أدنى للأصغر. -/
theorem taklifa_la_tazid {fs gs : List Sigha} (h : ∀ g ∈ gs, g ∈ fs) {K D x : Nat}
    (hx : x ∈ baqi K D (jami fs)) : ∃ y ∈ baqi K D (jami gs), dimn y x = true := by
  have h1 : Yaqini fs K D x := (yaqini_iff_yukmil_jami fs K D x).2 (yukmil_baqi hx)
  exact yukmil_kamil ((yaqini_iff_yukmil_jami gs K D x).1 (yaqini_mono h h1))

/-- وعلى امتداد مسارٍ بكلّ ملاحظاته، صادقةً أو لا. -/
theorem taklifa_masar (fs : List Sigha) (os : List (Nabt.RuleLearning.Observation Nat)) {K D x : Nat}
    (hx : x ∈ baqi K D (jami fs)) :
    ∃ y ∈ baqi K D (jami (masarTaallum fs os)), dimn y x = true :=
  taklifa_la_tazid (fun _ hg => mem_masar_subset os fs hg) hx

/-- **سلامةُ المسار:** إن كانت الصحيحةُ في الفضاء وكلُّ ملاحظةٍ صادقةٌ عليها، فكلُّ عنصرٍ في متبقّي الفضاء المُرشَّح إكمالٌ لمفهومها. -/
theorem masar_sahih {fs : List Sigha} {os : List (Nabt.RuleLearning.Observation Nat)} {t : Sigha}
    (ht : t ∈ fs) (hs : ∀ o ∈ os, Nabt.RuleLearning.Truthful taqyim t o) {K D x : Nat}
    (hx : x ∈ baqi K D (jami (masarTaallum fs os))) : Yukmil K D t x :=
  sahih_haqiqi (masar_yabqa os fs t ht hs)
    ((yaqini_iff_yukmil_jami _ K D x).2 (yukmil_baqi hx))

/-! ## ٥. التنبّؤ -/

/-- **المتنبَّأ به:** الذرّةُ `i` تلزم كلَّ فرضيّةٍ في الفضاء — وكلُّ فرضيّةٍ قابلةٌ للإكمال أصلًا، فلا يُنبَّأ بلازمٍ لفرضيّةٍ ممتنعة. -/
def Tanabbu (fs : List Sigha) (K D i : Nat) : Prop :=
  ∀ f ∈ fs, (∃ s, Yukmil K D f s) ∧ ∀ s, Yukmil K D f s → s.testBit i = true

/-- إن كانت الصحيحةُ في الفضاء فالتنبّؤُ لها صحيح. -/
theorem tanabbu_sahih {fs : List Sigha} {K D i : Nat} {t : Sigha} (ht : t ∈ fs)
    (h : Tanabbu fs K D i) :
    (∃ s, Yukmil K D t s) ∧ ∀ s, Yukmil K D t s → s.testBit i = true :=
  h t ht

/-- **التعلّمُ يزيد التنبّؤ:** في فضاءٍ أصغر يبقى المتنبَّأُ به متنبَّأً به. -/
theorem tanabbu_yazid {fs gs : List Sigha} (h : ∀ g ∈ gs, g ∈ fs) {K D i : Nat}
    (ht : Tanabbu fs K D i) : Tanabbu gs K D i :=
  fun g hg => ht g (h g hg)

/-- وعلى امتداد المسار. -/
theorem tanabbu_masar (fs : List Sigha) (os : List (Nabt.RuleLearning.Observation Nat)) {K D i : Nat}
    (ht : Tanabbu fs K D i) : Tanabbu (masarTaallum fs os) K D i :=
  tanabbu_yazid (fun _ hg => mem_masar_subset os fs hg) ht

/-- قناعُ المتنبَّأ به: ما يشترك فيه اللازمُ المحسوبُ (`lazimMask`) لكلّ فرضيّةٍ في الفضاء. -/
def tanabbuMask (fs : List Sigha) (K D : Nat) : Nat :=
  lazimMask (fs.map fun f => lazimMask (baqi K D f))

/-- **القناعُ المحسوب هو التنبّؤ:** لفضاءٍ غير فارغٍ كلُّ فرضيّةٍ فيه قابلةٌ للإكمال، بتُّ القناع `i` واحدٌ ⟺ `i` متنبَّأٌ بها. -/
theorem testBit_tanabbuMask {fs : List Sigha} (hne : fs ≠ []) {K D : Nat}
    (hf : ∀ f ∈ fs, baqi K D f ≠ []) (i : Nat) :
    (tanabbuMask fs K D).testBit i = true ↔ Tanabbu fs K D i := by
  unfold tanabbuMask Tanabbu
  have hne' : fs.map (fun f => lazimMask (baqi K D f)) ≠ [] := by
    intro h
    exact hne (List.map_eq_nil_iff.1 h)
  rw [testBit_lazimMask hne', List.forall_mem_map]
  constructor
  · intro h f hm
    exact ⟨(yumkin_ikmal_iff K D f).2 (hf f hm), (lazimMask_kull_ikmal (hf f hm) i).1 (h f hm)⟩
  · intro h f hm
    exact (lazimMask_kull_ikmal (hf f hm) i).2 (h f hm).2

/-! ## ٦. الشواهد: فضاءٌ من ثلاث فرضيّاتٍ ذرّيّة -/

/-- ثلاثُ فرضيّاتٍ ذرّيّة: «الذرّة 0»، «الذرّة 1»، «الذرّة 2» كلٌّ وحدَها تُكمل المفهوم. -/
def fada3 : List Sigha := [.dharra 0, .dharra 1, .dharra 2]

/-- قبل أيّ ملاحظة: الإكمالُ اليقينيُّ الأدنى يحوي الذرّاتِ الثلاث. -/
theorem shahid_qabl : baqi 0 0 (jami fada3) = [7] := by decide

/-- بعد ملاحظةٍ واحدة: عالمٌ ذرّته 0 وحدَها صادقةٌ والمفهومُ فيه مكتمل: تسقط فرضيّتا الذرّتين الأخريين فيهبط الإكمالُ إلى الذرّة 0. -/
theorem shahid_malahaza_wahida :
    masarTaallum fada3 [.known 1 true] = [.dharra 0] ∧
    baqi 0 0 (jami (masarTaallum fada3 [.known 1 true])) = [1] := by decide

/-- مسارٌ من ملاحظتين: الكلفةُ 7 ثمّ 3 ثمّ 1 (بالقناع)، تتناقص ولا تعلو. -/
theorem shahid_masar_mutadarrij :
    baqi 0 0 (jami (masarTaallum fada3 [.known 3 true])) = [3] ∧
    baqi 0 0 (jami (masarTaallum fada3 [.known 3 true, .known 1 true])) = [1] := by decide

/-- والتنبّؤ: في الفضاء كلِّه لا ذرّةَ تلزم كلَّ فرضيّة (قناعٌ صفر)، وبعد مسارِ الملاحظتين تلزم الذرّةُ 0. -/
theorem shahid_tanabbu :
    tanabbuMask fada3 0 0 = 0 ∧
    tanabbuMask (masarTaallum fada3 [.known 3 true, .known 1 true]) 0 0 = 1 := by decide

/-- السلامةُ على الشاهد: الصحيحةُ «الذرّة 0»، وملاحظتاها صادقتان عليها، فكلُّ عنصرٍ في متبقّي المسار يُكمل مفهومها. -/
theorem shahid_masar_sahih :
    ∀ x ∈ baqi 0 0 (jami (masarTaallum fada3 [.known 3 true, .known 1 true])),
      Yukmil 0 0 (.dharra 0) x := by
  intro x hx
  refine masar_sahih (t := .dharra 0) (by decide) ?_ hx
  intro o ho
  simp only [List.mem_cons, List.not_mem_nil, or_false] at ho
  rcases ho with rfl | rfl
  · show taqyim (.dharra 0) 3 = true
    decide
  · show taqyim (.dharra 0) 1 = true
    decide

/-- **شرطُ السلامة لا يُحذف:** إن لم تكن الصحيحةُ في الفضاء فإكمالٌ يقينيٌّ للفضاء قد لا يُكمل مفهومَها
(الفضاءُ «الذرّة 0» وحدها، والصحيحةُ «الذرّة 1»). -/
theorem shahid_la_sahih_bila_asl :
    Yaqini [.dharra 0] 0 0 1 ∧ ¬ Yukmil 0 0 (.dharra 1) 1 := by
  constructor
  · unfold Yaqini
    decide
  · unfold Yukmil
    decide

end NaqisTaallum
end Nizam
