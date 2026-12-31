import Nizam.NaqisTaallum

/-!
# اختيارُ الشاهد التالي: أدنى الأسوأ على عوالمَ مرشَّحة

سندُه أمرُ المالك في الجلسة (2026-12-31، 17:20 بتوقيت عمّان): «انا اوافق على كل ما تقترح ونفذه بند بند واحذف وطور انت مفوض بالمطلوب … نفذ الرأي الذي اقترحته بكل البنود موافق»؛
والبندُ السادسُ من ذلك الاقتراح تثبيتُ تصميم مسار التعلّم، وقراءةُ البنّاء له «وطوّر» أن يُبنى اختيارُ الشاهد التالي (وهو ما سمّاه
`hawkama/اطار_المفهوم_الناقص.md` §٥ «لم يُبنَ»). فالتصميمُ هنا تعيينُ البنّاء لا نصُّ المرفق.

**التعيين:** الفضاءُ `fs` فرضيّاتٌ متنافسة (`Nizam.NaqisTaallum`)، والمرشَّحُ للسؤال «عالمٌ» `W` قناعُ ذرّاته الصادقة، وجوابُه تسميةُ الفرضيّة الصادقة له
(`taqyim t W` لو كانت `t` الصادقة). فإن كانت `f` هي الصادقة بقي من الفضاء ما يوافقها في تسمية `W` (`saf fs W f`)، و**أسوأُ ما يبقى** `aswa fs W` هو
أكبرُ ذلك على كلّ `f`. والاختيارُ `ikhtar` يأخذ من قائمة المرشَّحين ما أصغرُ أسوئه (وعند التعادل الأسبقُ في القائمة).

ما تُثبته المبرهنات (Lean 4.34.1، بلا Mathlib):
1. حدُّ الكلفة: بعد ملاحظةٍ صادقةٍ على أيّ عالم لا يبقى من الفضاء أكثرُ من `aswa fs W` (`khutwa_hadd`)، والصادقةُ باقيةٌ (`khutwa_baqiya`، من
   `RuleLearning.true_model_survives`)، و`aswa` لا يتجاوز حجمَ الفضاء (`aswa_le_tul`).
2. الأمثليّةُ على المرشَّحين: ما يختاره `ikhtar` منهم وأسوؤُه لا يزيد على أسوأ أيٍّ منهم (`ikhtar_adna`)، وهو منهم (`ikhtar_mem`)، ولا يُرجِع «لا شيء» إلّا للقائمة
   الفارغة (`ikhtar_none_iff`).
3. التقدّم: إن كان بين المرشَّحين عالمٌ يفرّق بين فرضيّتين في الفضاء (`Yufarriq`) فأسوأُ ما يختاره **أقلُّ من حجم الفضاء** (`ikhtar_yufid`)، فكلُّ تسميةٍ صادقةٍ له
   تضيّق الفضاء تضييقًا صارمًا (الجزءُ الثالثُ من `ikhtar_yufid`، من الحدّ `khutwa_hadd`).

وما لا تُثبته: أنّ الخيارَ الطمّاع أمثلُ على **تسلسلٍ** من الملاحظات (أدنى الأسوأ في خطوةٍ واحدة لا يعني أقلَّ عددٍ من الخطوات)، ولا أيَّ حدٍّ لعدد الملاحظات اللازمة،
ولا أنّ بين المرشَّحين من يفرّق كلَّ فرضيّتين (فقد لا يوجد، وعندها `aswa` قد يساوي الحجمَ فلا تقدّم: `shahid_la_tafrid`)، ولا أنّ المرشَّحين عوالمُ
ممكنةٌ فعلًا في المجال، ولا شيئًا عن كلفة السؤال نفسه (كلُّ عالمٍ بالثمن نفسه هنا). والشرطان الخارجيّان في `Nizam.NaqisTaallum` (الصحيحةُ في الفضاء وصدقُ
الملاحظات) يرثهما هذا الملفُّ ولا يُشتقّان. والشواهدُ `shahid_*` أمثلةُ `decide` على فضاءٍ من ثلاث فرضيّاتٍ أو أربع، توضّح الأقوالَ ولا تبرهن عمومها.
-/

namespace Nizam
namespace NaqisIkhtiar

open Nizam.Baqi Nizam.NaqisTaallum

/-! ## ١. أسوأُ ما يبقى -/

/-- ما يبقى من الفضاء إن كانت `f` هي الصادقةَ وسُمِّي العالمُ `W`: الفرضيّاتُ الموافقةُ لها في تسميته. -/
def saf (fs : List Sigha) (W : Nat) (f : Sigha) : Nat :=
  (fs.filter fun g => taqyim g W == taqyim f W).length

/-- **أسوأُ ما يبقى** بسؤال العالم `W`: أكبرُ `saf` على فرضيّات الفضاء. -/
def aswa (fs : List Sigha) (W : Nat) : Nat :=
  fs.foldl (fun m f => max m (saf fs W f)) 0

theorem le_foldl_max_acc (l : List Sigha) (g : Sigha → Nat) (m : Nat) :
    m ≤ l.foldl (fun a f => max a (g f)) m := by
  induction l generalizing m with
  | nil => exact Nat.le_refl _
  | cons x l ih =>
    exact Nat.le_trans (Nat.le_max_left m (g x)) (ih (max m (g x)))

theorem le_foldl_max_of_mem {l : List Sigha} {g : Sigha → Nat} {x : Sigha} (hx : x ∈ l) (m : Nat) :
    g x ≤ l.foldl (fun a f => max a (g f)) m := by
  induction l generalizing m with
  | nil => exact absurd hx (by simp)
  | cons y l ih =>
    rcases List.mem_cons.1 hx with rfl | hx
    · exact Nat.le_trans (Nat.le_max_right m (g x)) (le_foldl_max_acc l g _)
    · exact ih hx _

theorem foldl_max_le {l : List Sigha} {g : Sigha → Nat} {b m : Nat} (hm : m ≤ b)
    (h : ∀ x ∈ l, g x ≤ b) : l.foldl (fun a f => max a (g f)) m ≤ b := by
  induction l generalizing m with
  | nil => exact hm
  | cons y l ih =>
    refine ih (Nat.max_le.2 ⟨hm, h y List.mem_cons_self⟩) (fun x hx => h x (List.mem_cons_of_mem _ hx))

theorem le_aswa {fs : List Sigha} {W : Nat} {f : Sigha} (hf : f ∈ fs) : saf fs W f ≤ aswa fs W :=
  le_foldl_max_of_mem hf 0

theorem aswa_le_of {fs : List Sigha} {W b : Nat} (h : ∀ f ∈ fs, saf fs W f ≤ b) : aswa fs W ≤ b :=
  foldl_max_le (Nat.zero_le _) h

theorem saf_le_tul (fs : List Sigha) (W : Nat) (f : Sigha) : saf fs W f ≤ fs.length :=
  List.length_filter_le _ _

theorem aswa_le_tul (fs : List Sigha) (W : Nat) : aswa fs W ≤ fs.length :=
  aswa_le_of (fun f _ => saf_le_tul fs W f)

/-! ## ٢. الخطوةُ: ما يبقى بعد تسميةٍ صادقة -/

/-- الملاحظةُ الصادقةُ لو كانت `t` هي الصادقة: العالمُ `W` بتسميتها. -/
def mulahaza (t : Sigha) (W : Nat) : Nabt.RuleLearning.Observation Nat :=
  .known W (taqyim t W)

/-- عددُ ما يبقى بعد الملاحظة هو `saf` نفسُه (تعريفًا: `update` تصفيةٌ بالاتّفاق في التسمية). -/
theorem length_update_mulahaza (fs : List Sigha) (t : Sigha) (W : Nat) :
    (Nabt.RuleLearning.update taqyim fs (mulahaza t W)).length = saf fs W t := rfl

/-- **حدُّ الكلفة:** بعد ملاحظةٍ صادقةٍ على العالم `W` لا يبقى من الفضاء أكثرُ من `aswa fs W`. -/
theorem khutwa_hadd {fs : List Sigha} {t : Sigha} (ht : t ∈ fs) (W : Nat) :
    (Nabt.RuleLearning.update taqyim fs (mulahaza t W)).length ≤ aswa fs W := by
  rw [length_update_mulahaza]
  exact le_aswa ht

/-- الصادقةُ باقيةٌ بعد ملاحظتها. -/
theorem khutwa_baqiya {fs : List Sigha} {t : Sigha} (ht : t ∈ fs) (W : Nat) :
    t ∈ Nabt.RuleLearning.update taqyim fs (mulahaza t W) :=
  Nabt.RuleLearning.true_model_survives taqyim fs (mulahaza t W) t ht rfl

/-! ## ٣. التفريقُ والتقدّم -/

/-- العالمُ `W` يفرّق بين فرضيّتين من الفضاء. -/
def Yufarriq (fs : List Sigha) (W : Nat) : Prop :=
  ∃ f ∈ fs, ∃ g ∈ fs, taqyim f W ≠ taqyim g W

/-- مع عالمٍ مفرِّق لكلِّ فرضيّةٍ فرضيّةٌ تخالفها في تسميته، فما يبقى معها أقلُّ من الفضاء. -/
theorem saf_lt_of_yufarriq {fs : List Sigha} {W : Nat} (h : Yufarriq fs W) {f : Sigha}
    (_hf : f ∈ fs) : saf fs W f < fs.length := by
  obtain ⟨a, ha, b, hb, hab⟩ := h
  unfold saf
  apply List.length_filter_lt_length_iff_exists.2
  by_cases hfa : taqyim f W = taqyim a W
  · refine ⟨b, hb, ?_⟩
    intro hc
    apply hab
    have : taqyim b W = taqyim f W := by simpa using hc
    rw [hfa] at this
    exact this.symm
  · refine ⟨a, ha, ?_⟩
    intro hc
    apply hfa
    have : taqyim a W = taqyim f W := by simpa using hc
    exact this.symm

theorem aswa_lt_of_yufarriq {fs : List Sigha} {W : Nat} (h : Yufarriq fs W) :
    aswa fs W < fs.length := by
  have hne : 0 < fs.length := by
    obtain ⟨a, ha, _⟩ := h
    exact List.length_pos_of_mem ha
  have := aswa_le_of (fs := fs) (W := W) (b := fs.length - 1) (fun f hf => by
    have := saf_lt_of_yufarriq h hf
    omega)
  omega

/-! ## ٤. الاختيارُ على قائمة مرشَّحين -/

/-- **اختيارُ الشاهد التالي:** من القائمة ما أصغرُ أسوئه (عند التعادل الأسبقُ). `none` للقائمة الفارغة. -/
def ikhtar (fs : List Sigha) : List Nat → Option Nat
  | [] => none
  | W :: ws =>
    match ikhtar fs ws with
    | none => some W
    | some V => if aswa fs W ≤ aswa fs V then some W else some V

theorem ikhtar_none_iff (fs : List Sigha) (ws : List Nat) : ikhtar fs ws = none ↔ ws = [] := by
  cases ws with
  | nil => simp [ikhtar]
  | cons W ws =>
    simp only [ikhtar]
    cases ikhtar fs ws <;> simp
    split <;> simp

theorem ikhtar_mem {fs : List Sigha} : ∀ {ws : List Nat} {W : Nat}, ikhtar fs ws = some W → W ∈ ws
  | [], W, h => by simp [ikhtar] at h
  | V :: ws, W, h => by
    cases hr : ikhtar fs ws with
    | none =>
      simp [ikhtar, hr] at h
      subst h
      exact List.mem_cons_self
    | some U =>
      by_cases hle : aswa fs V ≤ aswa fs U
      · simp [ikhtar, hr, hle] at h
        subst h
        exact List.mem_cons_self
      · simp [ikhtar, hr, hle] at h
        subst h
        exact List.mem_cons_of_mem _ (ikhtar_mem hr)

/-- **الأمثليّةُ على المرشَّحين:** أسوأُ ما يختاره لا يزيد على أسوأ أيٍّ منهم. -/
theorem ikhtar_adna {fs : List Sigha} : ∀ {ws : List Nat} {W : Nat}, ikhtar fs ws = some W →
    ∀ V ∈ ws, aswa fs W ≤ aswa fs V
  | [], W, h, V, hV => by simp at hV
  | X :: ws, W, h, V, hV => by
    cases hr : ikhtar fs ws with
    | none =>
      simp [ikhtar, hr] at h
      subst h
      have : ws = [] := (ikhtar_none_iff fs ws).1 hr
      subst this
      simp at hV
      subst hV
      exact Nat.le_refl _
    | some U =>
      by_cases hle : aswa fs X ≤ aswa fs U
      · simp [ikhtar, hr, hle] at h
        subst h
        rcases List.mem_cons.1 hV with rfl | hV
        · exact Nat.le_refl _
        · exact Nat.le_trans hle (ikhtar_adna hr V hV)
      · simp [ikhtar, hr, hle] at h
        subst h
        rcases List.mem_cons.1 hV with rfl | hV
        · omega
        · exact ikhtar_adna hr V hV

/-- **الخطوةُ المختارة:** لأيّ فرضيّةٍ صادقةٍ في الفضاء، ما اختاره `ikhtar` يُبقيها، ولا يبقى من الفضاء بعد تسميته الصادقة أكثرُ من أسوأ أيّ مرشَّح. -/
theorem ikhtar_khutwa {fs : List Sigha} {ws : List Nat} {W : Nat} (h : ikhtar fs ws = some W)
    {t : Sigha} (ht : t ∈ fs) :
    W ∈ ws ∧ t ∈ Nabt.RuleLearning.update taqyim fs (mulahaza t W) ∧
      (∀ V ∈ ws, (Nabt.RuleLearning.update taqyim fs (mulahaza t W)).length ≤ aswa fs V) :=
  ⟨ikhtar_mem h, khutwa_baqiya ht W,
    fun V hV => Nat.le_trans (khutwa_hadd ht W) (ikhtar_adna h V hV)⟩

/-- **التقدّم:** إن كان بين المرشَّحين عالمٌ مفرِّق فما يختاره يضيّق الفضاءَ تضييقًا صارمًا مهما كانت الصادقةُ. -/
theorem ikhtar_yufid {fs : List Sigha} {ws : List Nat} (h : ∃ V ∈ ws, Yufarriq fs V) :
    ∃ W, ikhtar fs ws = some W ∧ aswa fs W < fs.length ∧
      ∀ t ∈ fs, (Nabt.RuleLearning.update taqyim fs (mulahaza t W)).length < fs.length := by
  obtain ⟨V, hV, hy⟩ := h
  cases hc : ikhtar fs ws with
  | none =>
    have := (ikhtar_none_iff fs ws).1 hc
    subst this
    simp at hV
  | some W =>
    have hlt : aswa fs W < fs.length :=
      Nat.lt_of_le_of_lt (ikhtar_adna hc V hV) (aswa_lt_of_yufarriq hy)
    exact ⟨W, rfl, hlt, fun t ht => Nat.lt_of_le_of_lt (khutwa_hadd ht W) hlt⟩

/-! ## ٥. على الشاهد -/

/-- أربعُ فرضيّاتٍ ذرّيّة «٠»…«٣»: العالمُ 3 (الذرّتان ٠ و١ صادقتان) يقسمها نصفين، والعالمان 1 و2 يقسمانها واحدةً وثلاثًا. -/
def fada4 : List Sigha := [.dharra 0, .dharra 1, .dharra 2, .dharra 3]

theorem shahid_tawazun : ikhtar fada4 [1, 2, 3] = some 3 := by decide

theorem shahid_aswa : aswa fada4 1 = 3 ∧ aswa fada4 3 = 2 := by decide

/-- ثلاثُ فرضيّاتٍ ذرّيّة: العالمان 0 و7 لا يفرّقان (كلُّها كاذبةٌ فيهما أو كلُّها صادقة)، فيُفضَّل عليهما العالمُ 1. -/
theorem shahid_yufarriq : ikhtar fada3 [0, 7, 1, 3] = some 1 := by decide

/-- حدُّ الاختيار: إن لم يكن بين المرشَّحين مفرِّقٌ فالأسوأُ هو الحجمُ كلُّه — يُرجَع عالمٌ ولا تقدّم. -/
theorem shahid_la_tafrid : ikhtar fada3 [0, 7] = some 0 ∧ aswa fada3 0 = fada3.length := by decide

end NaqisIkhtiar
end Nizam
