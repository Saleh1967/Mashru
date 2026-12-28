import Nizam.AlaBitat
import Nizam.Taghtiya

/-!
# أسبابُ الردّ: تسعةٌ تكفي، ولا زائدَ فيها

فروعُ `SLGE.Law.δ` التي تنتهي إلى الميّت سُمّيت تسعةَ أسبابٍ (`Sabab`، `sabab`). **الأسماءُ والقسمةُ تعيينُ البنّاء**؛ والمبرهَنُ مطابقتُها للقانون:
* `sabab_iff`: من كلّ حالةٍ غيرِ الميّت يُردّ الرمزُ إذا وفقط إذا كان له سبب؛ و`sabab_waqi`: كلُّ سببٍ يقع من حالةٍ يبلغها الابتداء.
* `mana_tamm`: المنعُ بالتسعة هو ردُّ القانون بعينه، لكلّ سلسلة رموز؛ و`mana_lazima`: كلُّ مجموعةٍ منها تردّ ما يردّه القانونُ بعينه هي التسعةُ
  كلُّها: لكلّ سببٍ سلسلةٌ لا يردّها غيرُه. وهذا **عدمُ استغناءٍ في هذه القسمة، لا أقلُّ عدد**: القسمةُ اختيارُ البنّاء، وسببٌ واحدٌ جامعٌ يستوفي
  القضيّةَ نفسَها (`MarifaMahsuba.sabab_wahid`).
* `la_suqut_bila_sabab`: وعلى الخانات: إن سقطت القراءةُ عند خانةٍ في وسط رمز، فكلُّ رمزٍ يبدأ بما قُرئ له سببٌ من التسعة (`mem_mumkina`،
  `mem_asbabM`: القائمةُ أسبابُ تلك الرموز بعينها).

المبرهنات 9 بالمعيار الموحَّد (`Nizam/Asas.lean`): بالاستنفاد على مجالٍ منتهٍ 4 (`sabab_iff`، `sabab_waqi`، `mumkinaB`، `raddB`)، والباقي 5 لكلّ سلسلةٍ أو مجموعةِ أسباب.
-/

namespace Nizam.AsbabRadd

open SLGE Nizam.Hankel Nizam.Bitat Nizam.AlaBitat Nizam.AlaBitatJadwal Nizam.Taghtiya.Marifa Dal.ThulathiyyaShuhud

/-- أسبابُ الردّ التسعة: فروعُ `SLGE.Law.δ` التي تنتهي إلى الميّت. الأسماءُ تعيينُ البنّاء. -/
inductive Sabab
  /-- رقمٌ من 117 إلى 127: لا خليّةَ ولا حدّ. -/
  | kharijAbjad
  /-- حدُّ كلمةٍ في أوّل الجملة أو بعد حدّ. -/
  | haddBilaKalima
  /-- وصلٌ بعد ساكنين: الساكنان لا يكونان إلّا في الوقف. -/
  | waslBadSakinayn
  /-- ألفٌ بحركة. -/
  | alifMutaharrika
  /-- ألفٌ ساكنةٌ بعد غير الفتحة. -/
  | alifBadGhayrFatha
  /-- ساكنٌ بعد مدٍّ لم يُدغم في مثله. -/
  | idghamLazim
  /-- مُغلِقُ المقطع وفاتحُ ما بعده حرفان مختلفان من مخرجٍ واحد، ليس أحدُهما حرفَ علّة (`SLGE.Law.conflict`). -/
  | tajawur
  /-- ابتداءُ الكلمة بساكن. -/
  | ibtidaSakin
  /-- ثلاثةُ سواكنَ متوالية. -/
  | thalathSawakin
  deriving DecidableEq, Repr

/-- سببُ ردّ الرمز ‎a‎ من حالة القانون ‎q‎، أو لا سبب. -/
def sabab (q a : Nat) : Option Sabab :=
  if 117 ≤ a then some .kharijAbjad
  else if a = 116 then
    (if (1 ≤ q ∧ q ≤ 4) ∨ 67 ≤ q ∨ (6 ≤ q ∧ q < 35) then none
     else if q = 5 ∨ q = 35 ∨ q = 36 then some .waslBadSakinayn
     else some .haddBilaKalima)
  else if a / 4 = 2 ∧ a % 4 < 3 then some .alifMutaharrika
  else if a / 4 = 2 ∧ q ≠ 1 then some .alifBadGhayrFatha
  else if a % 4 < 3 then
    (if q ≤ 4 ∨ q = 37 then none
     else if 6 ≤ q ∧ q < 35 then (if a / 4 = q - 6 then none else some .idghamLazim)
     else if 38 ≤ q ∧ q < 67 then (if a / 4 = q - 38 then none else some .idghamLazim)
     else if 67 ≤ q then (if Law.conflict (q - 67) (a / 4) then some .tajawur else none)
     else some .waslBadSakinayn)
  else
    (if (1 ≤ q ∧ q ≤ 4) ∨ 67 ≤ q ∨ (6 ≤ q ∧ q < 35) then none
     else if q = 5 ∨ q = 35 ∨ q = 36 then some .thalathSawakin
     else some .ibtidaSakin)

/-- **الأسبابُ التسعةُ حاصرة:** من كلّ حالةٍ غيرِ الميّت، يُردّ الرمزُ إذا وفقط إذا كان له سبب. -/
theorem sabab_iff : ∀ q < 96, ∀ a < 128, (Law.δ q a = 96 ↔ (sabab q a).isSome = true) := by decide +kernel

/-- وكلُّ سببٍ منها واقعٌ من حالةٍ يبلغها الابتداء: لا اسمَ زائد. -/
theorem sabab_waqi : ∀ s : Sabab, ∃ q ∈ mablughHalat, q < 96 ∧ ∃ a < 128, sabab q a = some s := by
  intro s
  cases s
  · exact ⟨0, by decide, by decide, 117, by decide, by decide⟩
  · exact ⟨0, by decide, by decide, 116, by decide, by decide⟩
  · exact ⟨35, by decide, by decide, 116, by decide, by decide⟩
  · exact ⟨0, by decide, by decide, 8, by decide, by decide⟩
  · exact ⟨2, by decide, by decide, 11, by decide, by decide⟩
  · exact ⟨6, by decide, by decide, 4, by decide, by decide⟩
  · exact ⟨67, by decide, by decide, 4, by decide, by decide⟩
  · exact ⟨0, by decide, by decide, 3, by decide, by decide⟩
  · exact ⟨35, by decide, by decide, 3, by decide, by decide⟩

/-! ## ٢. التسعةُ تكفي ولا يُستغنى عن واحدٍ منها -/

/-- المنعُ ببعض الأسباب: يُردّ الرمزُ إن كان سببُه فيها، وتمضي القراءةُ بالقانون. -/
def yumna (R : Sabab → Bool) : Nat → List Nat → Bool
  | _, [] => false
  | q, a :: l => (match sabab q a with | some r => R r | none => false) || yumna R (Law.δ q a) l

/-- **التسعةُ تكفي:** المنعُ بها كلِّها هو ردُّ القانون بعينه. -/
theorem mana_tamm : ∀ (l : List Nat) (q : Nat), q < 96 → (∀ a ∈ l, a < 128) →
    (yumna (fun _ => true) q l = true ↔ Law.run q l = 96)
  | [], q, hq, _ => ⟨fun h => Bool.noConfusion h, fun h => by have : q = 96 := h; omega⟩
  | a :: l, q, hq, h => by
    have ha := h a (List.mem_cons_self ..)
    have hi := sabab_iff q hq a ha
    show ((match sabab q a with | some r => (fun _ => true) r | none => false) || yumna _ (Law.δ q a) l) = true ↔
      Law.run (Law.δ q a) l = 96
    cases e : sabab q a with
    | some r =>
      rw [e] at hi
      rw [hi.mpr rfl, Law.run_dead]
      simp
    | none =>
      rw [e] at hi
      have hd : Law.δ q a ≠ 96 := fun x => Bool.noConfusion (hi.mp x)
      have hl := Law.δ_le q a
      rw [← mana_tamm l (Law.δ q a) (by omega) (fun x hx => h x (List.mem_cons_of_mem _ hx))]
      simp

/-- **ولا يُستغنى عن واحدٍ منها:** كلُّ مجموعةٍ من الأسباب تردّ ما يردّه القانونُ بعينه هي التسعةُ كلُّها. -/
theorem mana_lazima (R : Sabab → Bool)
    (h : ∀ l, (∀ a ∈ l, a < 128) → (yumna R 0 l = true ↔ Law.run 0 l = 96)) : ∀ r, R r = true := by
  have key : ∀ (l : List Nat) (r : Sabab), (∀ a ∈ l, a < 128) → Law.run 0 l = 96 →
      (yumna R 0 l = R r) → R r = true := fun l r hl hr e => by rw [← e]; exact (h l hl).mpr hr
  intro r
  cases r
  · exact key [117] _ (by decide) (by decide) (by simp [yumna, show sabab 0 117 = some .kharijAbjad by decide])
  · exact key [116] _ (by decide) (by decide) (by simp [yumna, show sabab 0 116 = some .haddBilaKalima by decide])
  · exact key [0, 3, 3, 116] _ (by decide) (by decide) (by
      simp [yumna, show sabab 0 0 = none by decide, show Law.δ 0 0 = 1 by decide, show sabab 1 3 = none by decide,
        show Law.δ 1 3 = 67 by decide, show sabab 67 3 = none by decide, show Law.δ 67 3 = 35 by decide,
        show sabab 35 116 = some .waslBadSakinayn by decide])
  · exact key [8] _ (by decide) (by decide) (by simp [yumna, show sabab 0 8 = some .alifMutaharrika by decide])
  · exact key [1, 11] _ (by decide) (by decide) (by
      simp [yumna, show sabab 0 1 = none by decide, show Law.δ 0 1 = 2 by decide, show sabab 2 11 = some .alifBadGhayrFatha by decide])
  · exact key [0, 11, 3, 4] _ (by decide) (by decide) (by
      simp [yumna, show sabab 0 0 = none by decide, show Law.δ 0 0 = 1 by decide, show sabab 1 11 = none by decide,
        show Law.δ 1 11 = 4 by decide, show sabab 4 3 = none by decide, show Law.δ 4 3 = 6 by decide,
        show sabab 6 4 = some .idghamLazim by decide])
  · exact key [0, 3, 4] _ (by decide) (by decide) (by
      simp [yumna, show sabab 0 0 = none by decide, show Law.δ 0 0 = 1 by decide, show sabab 1 3 = none by decide,
        show Law.δ 1 3 = 67 by decide, show sabab 67 4 = some .tajawur by decide])
  · exact key [3] _ (by decide) (by decide) (by simp [yumna, show sabab 0 3 = some .ibtidaSakin by decide])
  · exact key [0, 3, 3, 3] _ (by decide) (by decide) (by
      simp [yumna, show sabab 0 0 = none by decide, show Law.δ 0 0 = 1 by decide, show sabab 1 3 = none by decide,
        show Law.δ 1 3 = 67 by decide, show sabab 67 3 = none by decide, show Law.δ 67 3 = 35 by decide,
        show sabab 35 3 = some .thalathSawakin by decide])

/-! ## ٣. الردُّ عند خانة -/

/-- رموزُ ما قُرئ: كلُّ رمزٍ تبدأ خاناتُه السبعُ بما قُرئ منه. (‎`m`‎ ما قُرئ وأوّلُه 1 زائدة؛ والتامُّ 128 فما فوق.) -/
def mumkina : Nat → Nat → List Nat
  | 0, m => [m - 128]
  | f + 1, m => if m < 128 then mumkina f (2 * m) ++ mumkina f (2 * m + 1) else [m - 128]

/-- أسبابُ ردّ ما قُرئ: سببُ كلّ رمزٍ ممكن، بلا تكرار. -/
def asbabM (q m : Nat) : List Sabab := ((mumkina 7 m).filterMap (sabab q)).eraseDups

/-- أسبابُ ما قُرئ هي أسبابُ الرموز الممكنة بعينها. -/
theorem mem_asbabM {q m : Nat} {r : Sabab} : r ∈ asbabM q m ↔ ∃ a ∈ mumkina 7 m, sabab q a = some r := by
  unfold asbabM
  rw [List.mem_eraseDups, List.mem_filterMap]

def shartMumkina (k : Nat) : Bool :=
  (kullTul k).all fun p =>
    (mumkina 7 (2 ^ k + qima p)).all (fun a => Nat.blt a 128 && p.isPrefixOf (bitat 7 a)) &&
    (List.range 128).all fun a => !(p.isPrefixOf (bitat 7 a)) || (mumkina 7 (2 ^ k + qima p)).any (Nat.beq a)

theorem mumkinaB : (List.range 8).all shartMumkina = true := by decide +kernel

/-- الرموزُ الممكنةُ بعد ما قُرئ: كلُّ رمزٍ تبدأ خاناتُه السبعُ بما قُرئ، ولا غيرَها. -/
theorem mem_mumkina {p : List Bool} (h : p.length ≤ 7) (a : Nat) :
    a ∈ mumkina 7 (2 ^ p.length + qima p) ↔ a < 128 ∧ p <+: bitat 7 a := by
  have t := List.all_eq_true.mp (List.all_eq_true.mp mumkinaB p.length (List.mem_range.mpr (by omega))) p
    ((mem_kullTul _ _).mpr rfl)
  rw [Bool.and_eq_true] at t
  constructor
  · intro ha
    have := List.all_eq_true.mp t.1 a ha
    rw [Bool.and_eq_true] at this
    exact ⟨Nat.le_of_ble_eq_true this.1, List.isPrefixOf_iff_prefix.mp this.2⟩
  · rintro ⟨ha, hp⟩
    have := List.all_eq_true.mp t.2 a (List.mem_range.mpr ha)
    rw [List.isPrefixOf_iff_prefix.mpr hp, Bool.not_true, Bool.false_or] at this
    obtain ⟨x, hx, e⟩ := List.any_eq_true.mp this
    rw [beq_iff.mp e]; exact hx

def shartRadd (q : Nat) : Bool :=
  (List.range 128).all fun m => Nat.beq m 0 || Nat.beq (phi (q, m)) mayyit ||
    [false, true].all fun b =>
      !Nat.beq (phi (khatwaB (q, m) b)) mayyit ||
        ((mumkina 7 (2 * m + b.toNat)).all (fun a => (sabab q a).isSome) && !(asbabM q (2 * m + b.toNat)).isEmpty)

theorem raddB : mablughHalat.all shartRadd = true := by decide +kernel

/-- **لا سقوطَ بلا سبب:** إن سقطت القراءةُ عند خانةٍ فلكلّ رمزٍ تبدأ خاناتُه بما قُرئ سببٌ من التسعة، والقائمةُ غيرُ فارغة. -/
theorem la_suqut_bila_sabab {q m : Nat} (h : Baligh (q, m)) (hd : phi (q, m) ≠ mayyit) (b : Bool)
    (hk : phi (khatwaB (q, m) b) = mayyit) :
    (∀ a ∈ mumkina 7 (2 * m + b.toNat), (sabab q a).isSome = true) ∧ asbabM q (2 * m + b.toNat) ≠ [] := by
  obtain ⟨h1, h2, h3⟩ := h
  simp only at h1 h2 h3
  have t := List.all_eq_true.mp (List.all_eq_true.mp raddB q h1) m (List.mem_range.mpr h3)
  rw [beq_false_iff.mpr (by omega : m ≠ 0), beq_false_iff.mpr hd, Bool.false_or, Bool.false_or] at t
  have t2 := List.all_eq_true.mp t b (by cases b <;> decide)
  rw [beq_iff.mpr hk] at t2
  simp only [Bool.not_true, Bool.false_or, Bool.and_eq_true, Bool.not_eq_true'] at t2
  refine ⟨List.all_eq_true.mp t2.1, fun e => ?_⟩
  rw [e] at t2
  exact Bool.noConfusion t2.2

end Nizam.AsbabRadd
