import Awzan.AwzanTayy

/-!
# الدَّينُ في التركيب: الأليافُ تُحمل ولا تُختار، ووفاؤها لا يزيد بنيةً

لكلّ لفظٍ ليفٌ من التحاليل. والتركيبُ دالّةٌ `lic` من اختيارِ تحليلٍ لكلّ لفظٍ إلى بُناه المرخَّصة. والتركيبُ على
الألياف (`comp`) اتّحادُها على جداء الاختيارات (`choose`).

والدَّينُ لفظٌ لم يتعيّن ليفُه بعد، فيُحمل بليفٍ أوسع، أقصاه الفضاءُ المنتهي كلُّه. فالوفاءُ تضييقُ ليف (`sub`).

* `mem_choose`: الاختيارُ في الجداء إذا وفقط إذا كان كلُّ تحليلٍ فيه من ليف لفظه.
* `comp_mem_iff`: البنيةُ مرخَّصةٌ على الألياف إذا وفقط إذا وُجد اختيارٌ منها تُرخِّصها `lic` عليه. فالحسابُ استيفاءٌ
  على فضاءٍ منتهٍ، صحيحٌ تامّ.
* `comp_mono`: **الوفاءُ لا يزيد بنيةً**: ما يُرخَّص بعد وفاء الدين كان مرخَّصًا معه.
* `comp_nil_final`: **ما رُفض مع الدين رُفض بعد وفائه**.
* `wildcard_sub`: الدَّينُ المحمولُ بالفضاء كلِّه يعلو كلَّ وفاء.
-/

set_option autoImplicit false

namespace AwzanDayn

/-- جداءُ الألياف: اختيارُ تحليلٍ واحدٍ لكلّ لفظ. -/
def choose {α : Type} : List (List α) → List (List α)
  | [] => [[]]
  | A :: rest => A.flatMap (fun a => (choose rest).map (fun t => a :: t))

/-- الاختيارُ يوافق الألياف موضعًا موضعًا. -/
def fits {α : Type} : List α → List (List α) → Prop
  | [], [] => True
  | a :: t, A :: F => a ∈ A ∧ fits t F
  | _, _ => False

/-- الوفاء: كلُّ ليفٍ في الأوّل مضمَّنٌ في نظيره من الثاني. -/
def sub {α : Type} : List (List α) → List (List α) → Prop
  | [], [] => True
  | A :: F, B :: D => (∀ x ∈ A, x ∈ B) ∧ sub F D
  | _, _ => False

theorem mem_choose {α : Type} : ∀ (F : List (List α)) (w : List α), w ∈ choose F ↔ fits w F := by
  intro F
  induction F with
  | nil =>
    intro w
    cases w with
    | nil => simp [choose, fits]
    | cons a t => simp [choose, fits]
  | cons A rest ih =>
    intro w
    cases w with
    | nil => simp [choose, fits]
    | cons a t =>
      simp only [choose, List.mem_flatMap, List.mem_map, fits]
      constructor
      · rintro ⟨b, hb, t', ht', e⟩
        injection e with e1 e2
        subst e1; subst e2
        exact ⟨hb, (ih _).1 ht'⟩
      · rintro ⟨ha, ht⟩
        exact ⟨a, ha, t, (ih t).2 ht, rfl⟩

theorem fits_mono {α : Type} : ∀ (w : List α) (F D : List (List α)), fits w F → sub F D → fits w D := by
  intro w
  induction w with
  | nil =>
    intro F D hf hs
    cases F with
    | nil => cases D with
      | nil => trivial
      | cons B D => exact hs
    | cons A F => exact absurd hf (by simp [fits])
  | cons a t ih =>
    intro F D hf hs
    cases F with
    | nil => exact absurd hf (by simp [fits])
    | cons A F =>
      cases D with
      | nil => exact absurd hs (by simp [sub])
      | cons B D => exact ⟨hs.1 a hf.1, ih F D hf.2 hs.2⟩

/-- التركيبُ على الألياف. -/
def comp {α β : Type} (lic : List α → List β) (F : List (List α)) : List β := (choose F).flatMap lic

theorem comp_mem_iff {α β : Type} (lic : List α → List β) (F : List (List α)) (s : β) :
    s ∈ comp lic F ↔ ∃ w, fits w F ∧ s ∈ lic w := by
  unfold comp
  rw [List.mem_flatMap]
  constructor
  · rintro ⟨w, hw, hs⟩; exact ⟨w, (mem_choose F w).1 hw, hs⟩
  · rintro ⟨w, hw, hs⟩; exact ⟨w, (mem_choose F w).2 hw, hs⟩

/-- **الوفاءُ لا يزيد بنيةً**. -/
theorem comp_mono {α β : Type} (lic : List α → List β) (F D : List (List α)) (h : sub F D) :
    ∀ s ∈ comp lic F, s ∈ comp lic D := by
  intro s hs
  obtain ⟨w, hw, hl⟩ := (comp_mem_iff lic F s).1 hs
  exact (comp_mem_iff lic D s).2 ⟨w, fits_mono w F D hw h, hl⟩

/-- **ما رُفض مع الدين رُفض بعد وفائه**. -/
theorem comp_nil_final {α β : Type} (lic : List α → List β) (F D : List (List α)) (h : sub F D)
    (hD : comp lic D = []) : comp lic F = [] := by
  cases hF : comp lic F with
  | nil => rfl
  | cons s rest =>
    have hs : s ∈ comp lic F := by rw [hF]; exact List.mem_cons_self
    have := comp_mono lic F D h s hs
    rw [hD] at this
    exact absurd this (List.not_mem_nil)

/-- **الدَّينُ بالفضاء كلِّه يعلو كلَّ وفاء**: إن كان كلُّ ليفٍ من الفضاء U فهو دون (U، …، U). -/
theorem wildcard_sub {α : Type} (U : List α) : ∀ F : List (List α),
    (∀ A ∈ F, ∀ x ∈ A, x ∈ U) → sub F (F.map (fun _ => U)) := by
  intro F
  induction F with
  | nil => intro _; trivial
  | cons A F ih =>
    intro h
    exact ⟨h A List.mem_cons_self, ih (fun B hB => h B (List.mem_cons_of_mem A hB))⟩

end AwzanDayn

#print axioms AwzanDayn.mem_choose
#print axioms AwzanDayn.fits_mono
#print axioms AwzanDayn.comp_mem_iff
#print axioms AwzanDayn.comp_mono
#print axioms AwzanDayn.comp_nil_final
#print axioms AwzanDayn.wildcard_sub
