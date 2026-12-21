import Awzan.AwzanIstiqra

/-!
# القوانينُ الأربعة دالّةٌ واحدة، والأنماطُ تُغلق الفجوات — لكلّ قناعِ تعارض

القانونُ `rawStep` (منسوخٌ في `AwzanQanun`) على 97 حالةً و117 رمزًا: 116 خانةً (بترتيب SLGE) ورمزُ الفصل 116.
يُكتب **دالّةً حرّة** `rawStepF` مع **قناع** تعارضٍ `cf` يُميت التقاءً بعد cvc: `rawStepC cf`. والقانونُ نفسُه هو
`rawStepC conflict` (`law_is_instance`).

* **الابتداء**: لا يُبتدأ بساكن (`ibtida_no_sukun`)؛ وهمزةُ الوصل بأيّ حركةٍ تجعل الكلمةَ في الابتداء كهي في الوصل
  بعد متحرّكٍ بتلك الحركة (`ibtida_hamza`).
* **الوصل**: آلةُ القانون تحاكي آلةَ المقاطع لكلّ قناع (`simC`)، فبالاستقراء على الطول: كلُّ بادئةٍ حيّةٍ مقاطعُها
  من الستّة (`four_laws`). وكلُّ التقاءٍ يُميته القناعُ يُغلقه إدغامُ الإقفال في البداية ما دام القناعُ غيرَ انعكاسيّ
  (`idgham_closes`)، والقانونُ منه (`conflict_irrefl`). والألفُ الساكنةُ بعد ضمّةٍ أو كسرة ميتةٌ لكلّ قناع
  (`alif_silent_dead`): حذفُها هو إغلاقُها.
* **الفصل**: بعد كلمةٍ تامّةٍ يعيد الفصلُ الابتداءَ بعينه (`fasl_reset`)، إلّا إدغامًا معلّقًا يحمله (`fasl_idgham`).
* **الوقف**: نهاياتُ الوقف نهاياتُ الوصل وحالتا cvcc وcvvcc لا غير (`waqf_finals`، مطابقًا لـ law.json).
-/

set_option autoImplicit false
set_option maxRecDepth 200000
set_option maxHeartbeats 400000000

namespace AwzanQawanin

open AwzanQanun AwzanIstiqra

/-- فرعُ القناع: التقاءُ متحرّكٍ بعد cvc (الحالات 67…95). -/
def maskBranch (q a : Nat) : Bool := 67 ≤ q && q < 96 && a < 116 && a % 4 < 3 && a / 4 != 2

/-- القانونُ الحرّ: `rawStep` بلا تعارض. -/
def rawStepF (q a : Nat) : Nat :=
  if 96 ≤ q ∨ 117 ≤ a then 96
  else if a = 116 then (if (1 ≤ q ∧ q ≤ 4) ∨ 67 ≤ q then 37 else if 6 ≤ q ∧ q < 35 then q + 32 else 96)
  else if a / 4 = 2 ∧ (a % 4 < 3 ∨ q ≠ 1) then 96
  else if a % 4 < 3 then
    (if q ≤ 4 ∨ q = 37 then 1 + a % 4
     else if 6 ≤ q ∧ q < 35 then (if a / 4 = q - 6 then 1 + a % 4 else 96)
     else if 38 ≤ q ∧ q < 67 then (if a / 4 = q - 38 then 1 + a % 4 else 96)
     else if 67 ≤ q then 1 + a % 4
     else 96)
  else
    (if 1 ≤ q ∧ q ≤ 3 then (if a / 4 = maddOf (q - 1) then 4 else 67 + a / 4)
     else if q = 4 then 6 + a / 4 else if 67 ≤ q then 35
     else if 6 ≤ q ∧ q < 35 then 36 else 96)

/-- القانونُ بقناعٍ `cf`. -/
def rawStepC (cf : Nat → Nat → Bool) (q a : Nat) : Nat :=
  if maskBranch q a && cf (q - 67) (a / 4) then 96 else rawStepF q a

/-- **القانونُ المنسوخ حالةٌ من الدالّة الواحدة**: قناعُه `conflict`. -/
theorem law_is_instance : ∀ q : Fin 97, ∀ a : Fin 117, rawStepC conflict q.val a.val = rawStep q.val a.val := by
  decide +kernel

theorem conflict_irrefl (c : Nat) : conflict c c = false := by unfold conflict; simp

/-- آلةُ المقاطع بترتيب SLGE ومعها رمزُ الفصل: 0 بداية، 1–3 cv، 4 cvv، 5 cvc، 6 cvvc، 7 cvcc، 8 cvvcc، 9 باطل. -/
def dT (q a : Nat) : Nat :=
  if q = 9 then 9
  else if a = 116 then (if 1 ≤ q ∧ q ≤ 6 then 0 else 9)
  else if 117 ≤ a then 9
  else if a % 4 < 3 then 1 + a % 4
  else if q = 0 then 9
  else if q ≤ 3 then (if a / 4 = maddOf (q - 1) then 4 else if a / 4 = 2 then 9 else 5)
  else if q ≤ 6 then (if a / 4 = 2 then 9 else q + 2)
  else 9

/-- خريطةُ حالات القانون إلى أنواع المقاطع. -/
def phiR (q : Nat) : Nat :=
  if q = 0 ∨ q = 37 ∨ (38 ≤ q ∧ q < 67) then 0
  else if 1 ≤ q ∧ q ≤ 4 then q
  else if q = 5 then 5
  else if 6 ≤ q ∧ q < 35 then 6
  else if q = 35 then 7
  else if q = 36 then 8
  else if 67 ≤ q ∧ q < 96 then 5
  else 9

theorem simF : ∀ q : Fin 97, ∀ a : Fin 117,
    rawStepF q.val a.val ≠ 96 → phiR (rawStepF q.val a.val) = dT (phiR q.val) a.val := by
  decide +kernel

/-- **المحاكاةُ لكلّ قناع.** -/
theorem simC (cf : Nat → Nat → Bool) (q a : Nat) (hq : q < 97) (ha : a < 117)
    (hl : rawStepC cf q a ≠ 96) : phiR (rawStepC cf q a) = dT (phiR q) a := by
  unfold rawStepC at hl ⊢
  by_cases hm : (maskBranch q a && cf (q - 67) (a / 4)) = true
  · rw [if_pos hm] at hl; exact absurd rfl hl
  · rw [if_neg hm] at hl ⊢; exact simF ⟨q, hq⟩ ⟨a, ha⟩ hl

theorem stepC_le (cf : Nat → Nat → Bool) (q a : Nat) : rawStepC cf q a ≤ 96 := by
  unfold rawStepC rawStepF
  repeat' split
  all_goals omega

def runC (cf : Nat → Nat → Bool) (q : Nat) : List Nat → Nat
  | [] => q
  | a :: as => runC cf (rawStepC cf q a) as

def runT (q : Nat) : List Nat → Nat
  | [] => q
  | a :: as => runT (dT q a) as

theorem runC_append (cf : Nat → Nat → Bool) (q : Nat) (u w : List Nat) :
    runC cf q (u ++ w) = runC cf (runC cf q u) w := by
  induction u generalizing q with
  | nil => rfl
  | cons a u ih => exact ih _

theorem runC_dead (cf : Nat → Nat → Bool) (w : List Nat) : runC cf 96 w = 96 := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    show runC cf (rawStepC cf 96 a) w = 96
    have : rawStepC cf 96 a = 96 := by unfold rawStepC rawStepF; simp [maskBranch]
    rw [this]; exact ih

theorem run_simC (cf : Nat → Nat → Bool) (q : Nat) (hq : q < 97) (w : List Nat) (hw : ∀ a ∈ w, a < 117)
    (hl : runC cf q w ≠ 96) : runT (phiR q) w = phiR (runC cf q w) := by
  induction w generalizing q with
  | nil => rfl
  | cons a w ih =>
    have ha : a < 117 := hw a (List.mem_cons.mpr (Or.inl rfl))
    have hw' : ∀ b ∈ w, b < 117 := fun b hb => hw b (List.mem_cons.mpr (Or.inr hb))
    have hl' : runC cf (rawStepC cf q a) w ≠ 96 := hl
    have hd : rawStepC cf q a ≠ 96 := by
      intro e; rw [e, runC_dead] at hl'; exact hl' rfl
    have e1 := simC cf q a hq ha hd
    show runT (dT (phiR q) a) w = phiR (runC cf (rawStepC cf q a) w)
    rw [← e1]
    exact ih _ (by have := stepC_le cf q a; omega) hw' hl'

/-- **الاستقراءُ التامّ بالقوانين الأربعة، لكلّ قناع**: لكلّ سلسلةِ كلماتٍ بفواصلها — بأيّ طول — يُبقيها القانونُ حيّة،
كلُّ بادئةٍ منها حالتُها في آلة المقاطع غيرُ باطلة وهي صورةُ حالة القانون. -/
theorem four_laws (cf : Nat → Nat → Bool) (w : List Nat) (hw : ∀ a ∈ w, a < 117) (hl : runC cf 0 w ≠ 96)
    (p s : List Nat) (hps : w = p ++ s) : runT 0 p = phiR (runC cf 0 p) ∧ runT 0 p ≠ 9 := by
  have hp : ∀ a ∈ p, a < 117 := fun a ha => hw a (by rw [hps]; exact List.mem_append.mpr (Or.inl ha))
  have hlp : runC cf 0 p ≠ 96 := by
    intro e; rw [hps, runC_append, e, runC_dead] at hl; exact hl rfl
  have h := run_simC cf 0 (by omega) p hp hlp
  have h0 : phiR 0 = 0 := by decide
  rw [h0] at h
  refine ⟨h, ?_⟩
  rw [h]
  have hle := (by
    have key : ∀ (q : Nat) (u : List Nat), q ≤ 96 → runC cf q u ≤ 96 := by
      intro q u hq
      induction u generalizing q with
      | nil => exact hq
      | cons b u ih => exact ih _ (stepC_le cf q b)
    exact key 0 p (by omega) : runC cf 0 p ≤ 96)
  generalize runC cf 0 p = r at hle hlp
  unfold phiR
  repeat' split
  all_goals omega

/-- نهاياتُ الوصل تعطي cv…cvvc، ونهاياتُ الوقف تزيد cvcc وcvvcc. -/
def finalWaqf (q : Nat) : Bool := finalWasl q || q == 35 || q == 36
def finalWaqfTable : List Bool := [false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, false]

theorem finalWaqf_conforms : ∀ q : Fin 97, finalWaqf q.val = finalWaqfTable.getD q.val false := by
  decide +kernel

theorem waqf_finals : ∀ q : Fin 97,
    (finalWasl q.val = true → 1 ≤ phiR q.val ∧ phiR q.val ≤ 6) ∧
    (finalWaqf q.val = true → 1 ≤ phiR q.val ∧ phiR q.val ≤ 8) ∧
    (finalWaqf q.val = true ∧ finalWasl q.val = false → phiR q.val = 7 ∨ phiR q.val = 8) := by
  decide +kernel

/-- **الابتداء**: لا يُبتدأ بساكنٍ في البداية ولا بعد الفصل، لكلّ قناع. -/
theorem ibtida_no_sukun (cf : Nat → Nat → Bool) : ∀ q : Fin 67, ∀ c : Fin 29,
    (q.val = 0 ∨ 37 ≤ q.val) → rawStepC cf q.val (4 * c.val + 3) = 96 := by
  intro q c hq
  unfold rawStepC
  have hm : maskBranch q.val (4 * c.val + 3) = false := by
    unfold maskBranch; simp <;> omega
  rw [hm]; simp only [Bool.false_and, if_false]
  revert q c hq
  decide +kernel

theorem first_step_free : ∀ c : Fin 29, ∀ v : Fin 3, c.val ≠ 2 →
    rawStepF 0 (4 * c.val + v.val) = 1 + v.val ∧ maskBranch 0 (4 * c.val + v.val) = false := by
  decide +kernel

/-- **همزةُ الوصل تُغلق فجوة الساكن الأوّل**: الكلمةُ بهمزةٍ متحرّكةٍ (ءَ/ءُ/ءِ: الحاملُ 0) في الابتداء حكمُها حكمُها
بعد أيّ متحرّكٍ بالحركة نفسها، لكلّ قناع. -/
theorem ibtida_hamza (cf : Nat → Nat → Bool) (c : Fin 29) (v : Fin 3) (hc : c.val ≠ 2) (w : List Nat) :
    runC cf 0 (v.val :: w) = runC cf 0 ((4 * c.val + v.val) :: w) := by
  show runC cf (rawStepC cf 0 v.val) w = runC cf (rawStepC cf 0 (4 * c.val + v.val)) w
  have h0 := first_step_free ⟨0, by omega⟩ v (by simp)
  have h1 := first_step_free c v hc
  simp only [Nat.mul_zero, Nat.zero_add] at h0
  unfold rawStepC
  rw [h0.2, h1.2]
  simp only [Bool.false_and, if_false]
  rw [h0.1, h1.1]

/-- **الإدغامُ يُغلق كلَّ التقاءٍ يُميته القناع**: بعد cvc بإقفالٍ c يُقبل المتحرّكُ بحامل c نفسه، ما دام القناعُ
غيرَ انعكاسيّ. -/
theorem idgham_closes (cf : Nat → Nat → Bool) (hirr : ∀ c, cf c c = false) (c : Fin 29) (v : Fin 3) (hc : c.val ≠ 2) :
    rawStepC cf (67 + c.val) (4 * c.val + v.val) = 1 + v.val := by
  unfold rawStepC
  have e : (67 + c.val - 67) = c.val := by omega
  have e2 : (4 * c.val + v.val) / 4 = c.val := by omega
  rw [e, e2, hirr c]
  simp only [Bool.and_false, if_false]
  revert c v hc
  decide +kernel

/-- **الألفُ الساكنةُ بعد ضمّةٍ أو كسرةٍ ميتةٌ لكلّ قناع** (ألفُ «مِائَة» والفارقةُ بعد واوٍ متحرّكة). -/
theorem alif_silent_dead (cf : Nat → Nat → Bool) : rawStepC cf 2 11 = 96 ∧ rawStepC cf 3 11 = 96 := by
  unfold rawStepC; simp [maskBranch]; decide

/-- **الفصل يعيد الابتداء**: بعد كلمةٍ تامّة (غير إدغامٍ معلّق) الفصلُ إلى 37، و37 هي البدايةُ بعينها لكلّ خانة. -/
theorem fasl_reset (cf : Nat → Nat → Bool) : (∀ q : Fin 96, (1 ≤ q.val ∧ q.val ≤ 4 ∨ 67 ≤ q.val) →
    rawStepC cf q.val 116 = 37) ∧ (∀ a : Fin 116, rawStepC cf 37 a.val = rawStepC cf 0 a.val) := by
  constructor
  · intro q hq
    unfold rawStepC
    have hm : maskBranch q.val 116 = false := by unfold maskBranch; simp
    rw [hm]; simp only [Bool.false_and, if_false]
    revert q hq; decide +kernel
  · intro a
    unfold rawStepC
    have h1 : maskBranch 37 a.val = false := by unfold maskBranch; simp
    have h2 : maskBranch 0 a.val = false := by unfold maskBranch; simp
    rw [h1, h2]; simp only [Bool.false_and, if_false]
    revert a; decide +kernel

/-- **وإدغامٌ معلّقٌ يعبر الفصل**: بعد cvvc يحمل الفصلُ وجوبَ البداية بحامل الإقفال. -/
theorem fasl_idgham (cf : Nat → Nat → Bool) : ∀ q : Fin 35, 6 ≤ q.val → rawStepC cf q.val 116 = q.val + 32 := by
  intro q hq
  unfold rawStepC
  have hm : maskBranch q.val 116 = false := by unfold maskBranch; simp
  rw [hm]; simp only [Bool.false_and, if_false]
  revert q hq; decide +kernel

/-- **الألفُ لا تحمل حركة**: خانةُ الألف المتحرّكة (الحاملُ 2 بترتيب SLGE) ميتةٌ في كلّ حالةٍ ولكلّ قناع —
فـ«ى» المحرّكةُ لا تُقرأ ألفًا، وعلامةُ الألف المجرّدة ليست لها؛ فيبقى من بدائلها ما سواها. -/
theorem alif_vowel_dead (cf : Nat → Nat → Bool) : ∀ q : Fin 97, ∀ v : Fin 3, rawStepC cf q.val (8 + v.val) = 96 := by
  intro q v
  have e : (8 + v.val) / 4 = 2 := by omega
  have hm : maskBranch q.val (8 + v.val) = false := by unfold maskBranch; simp [e]
  unfold rawStepC; rw [hm]; simp only [Bool.false_and, if_false]
  revert q v; decide +kernel

/-- **حركةُ همزة الوصل لا تغيّر الحكم**: ما لم يكن ما بعدها حرفَ مدٍّ ساكنًا (ا، ي، و: الحواملُ 2، 11، 28)
فالحكمُ واحدٌ لكلّ حركةٍ ولكلّ قناع — فلا تُختار حركتُها ليُحكم. -/
theorem wasl_haraka_free (cf : Nat → Nat → Bool) (v1 v2 : Fin 3) (a : Fin 116)
    (ha : ¬ (a.val % 4 = 3 ∧ (a.val / 4 = 2 ∨ a.val / 4 = 11 ∨ a.val / 4 = 28))) (w : List Nat) :
    runC cf 0 (v1.val :: a.val :: w) = runC cf 0 (v2.val :: a.val :: w) := by
  show runC cf (rawStepC cf (rawStepC cf 0 v1.val) a.val) w = runC cf (rawStepC cf (rawStepC cf 0 v2.val) a.val) w
  have h1 := first_step_free ⟨0, by omega⟩ v1 (by simp)
  have h2 := first_step_free ⟨0, by omega⟩ v2 (by simp)
  simp only [Nat.mul_zero, Nat.zero_add] at h1 h2
  have e1 : rawStepC cf 0 v1.val = 1 + v1.val := by
    unfold rawStepC; rw [h1.2]; simp only [Bool.false_and, if_false]; exact h1.1
  have e2 : rawStepC cf 0 v2.val = 1 + v2.val := by
    unfold rawStepC; rw [h2.2]; simp only [Bool.false_and, if_false]; exact h2.1
  rw [e1, e2]
  have key : ∀ (u1 u2 : Fin 3) (b : Fin 116),
      ¬ (b.val % 4 = 3 ∧ (b.val / 4 = 2 ∨ b.val / 4 = 11 ∨ b.val / 4 = 28)) →
      rawStepF (1 + u1.val) b.val = rawStepF (1 + u2.val) b.val := by decide +kernel
  have m1 : maskBranch (1 + v1.val) a.val = false := by unfold maskBranch; simp <;> omega
  have m2 : maskBranch (1 + v2.val) a.val = false := by unfold maskBranch; simp <;> omega
  unfold rawStepC; rw [m1, m2]; simp only [Bool.false_and, if_false]
  rw [key v1 v2 a ha]

end AwzanQawanin

#print axioms AwzanQawanin.law_is_instance
#print axioms AwzanQawanin.simC
#print axioms AwzanQawanin.four_laws
#print axioms AwzanQawanin.waqf_finals
#print axioms AwzanQawanin.finalWaqf_conforms
#print axioms AwzanQawanin.ibtida_no_sukun
#print axioms AwzanQawanin.ibtida_hamza
#print axioms AwzanQawanin.idgham_closes
#print axioms AwzanQawanin.alif_silent_dead
#print axioms AwzanQawanin.fasl_reset
#print axioms AwzanQawanin.fasl_idgham
#print axioms AwzanQawanin.alif_vowel_dead
#print axioms AwzanQawanin.wasl_haraka_free
