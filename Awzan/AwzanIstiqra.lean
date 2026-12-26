import Awzan.AwzanMaqati2c

/-!
# الاستقراءُ التامّ: مقاطعُ كلّ كلمةٍ يرخّصها القانون — بأيّ طول — من الستّة

**آلةُ المقاطع** `dS`: تقرأ الخانات وحالتُها نوعُ المقطع الجاري: 0 بداية، 1–3 cv (بفتحة/ضمّة/كسرة)، 4 cvv، 5 cvc،
6 cvvc، 7 cvcc، 8 cvvcc، 9 باطل. يبدأ المقطعُ عند كلّ خانةٍ متحرّكةٍ وعندها وحدَها (`dS_reset`)، فالتقطيعُ واحد.

**الاستقراء** على طول الكلمة، خطوتُه خانةٌ واحدة (الترخيصُ المتدرّج):
* `sim`: كلُّ انتقالٍ حيٍّ في أصناف القانون (54) انتقالٌ في آلة المقاطع تحت الخريطة `phi`.
* `run_sim`: فبالاستقراء تتطابق الآلتان على كلّ كلمةٍ حيّة، بأيّ طول.
* `wasl_four`: فكلُّ بادئةٍ من كلمةٍ حيّةٍ حالتُها 0…6 — مقاطعُ الوصل cv وcvv وcvc وcvvc لا غير.
* `waqf_six`، `waqf_word`: والوقفُ بإسكان الآخر يُدخل cvcc وcvvcc فقط: مقاطعُ الوقف من الستّة.

حدُّ هذه المبرهنات: الكلمةُ التي تصل خاناتٍ ويُبقيها القانونُ حيّة. أمّا أنّ كلَّ لفظٍ عربيٍّ يصل خاناتٍ ويُبقيه القانون
حيًّا فليس قضيّةً رياضيّة: يُقاس على المودَعات ويُنقض بمثالٍ مسمّى (المادّة ١٧).
-/

set_option autoImplicit false
set_option maxRecDepth 200000
set_option maxHeartbeats 400000000

namespace AwzanIstiqra

open AwzanQanun AwzanQanun.Data AwzanQaida AwzanTabaqat AwzanTawfiq AwzanMaqati2c

/-- مدُّ الحركة v ساكنًا: ا بعد الفتحة (3)، و بعد الضمّة (107)، ي بعد الكسرة (111). -/
def madd (v : Nat) : Nat := if v = 0 then 3 else if v = 1 then 107 else 111

def dS (q a : Nat) : Nat :=
  if q = 9 then 9
  else if a % 4 < 3 then 1 + a % 4
  else if q = 0 then 9
  else if q ≤ 3 then (if a = madd (q - 1) then 4 else if a = 3 then 9 else 5)
  else if q ≤ 6 then (if a = 3 then 9 else q + 2)
  else 9

def runS (q : Nat) : List Nat → Nat
  | [] => q
  | a :: as => runS (dS q a) as

theorem runS_append (q : Nat) (u w : List Nat) : runS q (u ++ w) = runS (runS q u) w := by
  induction u generalizing q with
  | nil => rfl
  | cons a u ih => exact ih _

/-- **يبدأ المقطعُ عند كلّ متحرّك**: حالُ الآلة بعده لا تتعلّق بما قبله. -/
theorem dS_reset (q a : Nat) (hq : q ≠ 9) (ha : a % 4 < 3) : dS q a = 1 + a % 4 := by
  unfold dS; simp [hq, ha]

theorem dS_pos (q a : Nat) : 0 < dS q a := by
  unfold dS
  repeat' split
  all_goals omega

/-- خريطةُ أصناف القانون إلى أنواع المقاطع (من ممثّل كلّ صنف). -/
def phiTable : List Nat := [0, 1, 2, 3, 4, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 9, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5]
def phi (k : Nat) : Nat := phiTable.getD k 9

/-- **المحاكاة**: كلُّ انتقالٍ حيٍّ في أصناف القانون انتقالٌ في آلة المقاطع. -/
theorem sim : ∀ k : Fin 54, ∀ a : Fin 116,
    qT k.val a.val ≠ deadCls → phi (qT k.val a.val) = dS (phi k.val) a.val := by
  decide +kernel

theorem phi_live : ∀ k : Fin 54, k.val ≠ deadCls → phi k.val ≤ 6 := by decide +kernel
theorem phi_start : phi (cls 0) = 0 := by decide

/-- **الاستقراء**: على كلّ كلمةٍ حيّة، بأيّ طول، تتطابق الآلتان. -/
theorem run_sim (k : Nat) (hk : k < 54) (w : List Nat) (hw : ∀ a ∈ w, a < 116) (hl : qrun k w ≠ deadCls) :
    runS (phi k) w = phi (qrun k w) := by
  induction w generalizing k with
  | nil => rfl
  | cons a w ih =>
    have ha : a < 116 := hw a (List.mem_cons.mpr (Or.inl rfl))
    have hw' : ∀ b ∈ w, b < 116 := fun b hb => hw b (List.mem_cons.mpr (Or.inr hb))
    have hl' : qrun (qT k a) w ≠ deadCls := hl
    have hd : qT k a ≠ deadCls := by
      intro e; rw [e, qrun_dead] at hl'; exact hl' rfl
    have e1 : phi (qT k a) = dS (phi k) a := sim ⟨k, hk⟩ ⟨a, ha⟩ hd
    show runS (dS (phi k) a) w = phi (qrun (qT k a) w)
    rw [← e1]
    exact ih (qT k a) (qT_lt k a) hw' hl'

/-- **مقاطعُ الوصل أربعة**: لكلّ كلمةٍ يُبقيها القانونُ حيّة — بأيّ طول — كلُّ بادئةٍ منها حالتُها 0…6:
فلا cvcc ولا cvvcc ولا باطلَ فيها. -/
theorem wasl_four (w : List Nat) (hw : ∀ a ∈ w, a < 116) (hl : qrun (cls 0) w ≠ deadCls)
    (p s : List Nat) (hps : w = p ++ s) : runS 0 p ≤ 6 := by
  have hp : ∀ a ∈ p, a < 116 := fun a ha => hw a (by rw [hps]; exact List.mem_append.mpr (Or.inl ha))
  have hlp : qrun (cls 0) p ≠ deadCls := by
    intro e; rw [hps, qrun_append, e, qrun_dead] at hl; exact hl rfl
  have h := run_sim (cls 0) cls0_lt p hp hlp
  rw [phi_start] at h
  rw [h]
  exact phi_live ⟨_, qrun_lt _ cls0_lt p⟩ hlp

/-- والكلمةُ غيرُ الفارغة تنتهي بمقطعٍ تامّ (1…6). -/
theorem wasl_end (w : List Nat) (hne : w ≠ []) (hw : ∀ a ∈ w, a < 116) (hl : qrun (cls 0) w ≠ deadCls) :
    1 ≤ runS 0 w ∧ runS 0 w ≤ 6 := by
  refine ⟨?_, wasl_four w hw hl w [] (List.append_nil w).symm⟩
  cases w with
  | nil => exact absurd rfl hne
  | cons a w =>
    show 1 ≤ runS (dS 0 a) w
    have key : ∀ (q : Nat) (u : List Nat), 0 < q → 0 < runS q u := by
      intro q u hq
      induction u generalizing q with
      | nil => exact hq
      | cons b u ih => exact ih _ (dS_pos q b)
    exact key _ w (dS_pos 0 a)

/-- **الوقف**: إسكانُ آخرٍ متحرّكٍ (غيرِ الألف) بعد مقطعٍ تامّ يعطي مقطعًا من cvv…cvvcc (4…8). -/
theorem waqf_six (q a : Nat) (hq : 1 ≤ q ∧ q ≤ 6) (hc : a / 4 ≠ 0) :
    4 ≤ dS q (4 * (a / 4) + 3) ∧ dS q (4 * (a / 4) + 3) ≤ 8 := by
  have h3 : (4 * (a / 4) + 3) % 4 = 3 := by omega
  have hn : 4 * (a / 4) + 3 ≠ 3 := by omega
  have hq9 : q ≠ 9 := by omega
  have hq0 : q ≠ 0 := by omega
  have hs : ¬ ((4 * (a / 4) + 3) % 4 < 3) := by omega
  unfold dS
  rw [if_neg hq9, if_neg hs, if_neg hq0]
  repeat' split
  all_goals omega

theorem alif_dead : ∀ k : Fin 54, ∀ v : Fin 3, qT k.val v.val = deadCls := by decide +kernel

/-- **الكلمةُ موقوفًا عليها**: كلمةٌ حيّةٌ آخرُها متحرّكٌ وقبلها مقطعٌ تامّ؛ إسكانُ آخرها يُبقي مقاطعَها من الستّة. -/
theorem waqf_word (p : List Nat) (a : Nat) (hne : p ≠ []) (hw : ∀ x ∈ p ++ [a], x < 116)
    (hl : qrun (cls 0) (p ++ [a]) ≠ deadCls) (hv : a % 4 < 3) :
    (∀ u s, p = u ++ s → runS 0 u ≤ 6) ∧
      4 ≤ runS 0 (p ++ [4 * (a / 4) + 3]) ∧ runS 0 (p ++ [4 * (a / 4) + 3]) ≤ 8 := by
  have hp : ∀ x ∈ p, x < 116 := fun x hx => hw x (List.mem_append.mpr (Or.inl hx))
  have hlp : qrun (cls 0) p ≠ deadCls := by
    intro e; rw [qrun_append, e, qrun_dead] at hl; exact hl rfl
  have hc : a / 4 ≠ 0 := by
    intro h0
    have hv3 : a < 3 := by omega
    have e := alif_dead ⟨qrun (cls 0) p, qrun_lt _ cls0_lt p⟩ ⟨a, hv3⟩
    rw [qrun_append] at hl
    exact hl (by show qT (qrun (cls 0) p) a = deadCls; exact e)
  refine ⟨fun u s h => wasl_four p hp hlp u s h, ?_⟩
  rw [runS_append]
  exact waqf_six _ a (wasl_end p hne hp hlp) hc

end AwzanIstiqra

#print axioms AwzanIstiqra.dS_reset
#print axioms AwzanIstiqra.sim
#print axioms AwzanIstiqra.run_sim
#print axioms AwzanIstiqra.wasl_four
#print axioms AwzanIstiqra.wasl_end
#print axioms AwzanIstiqra.waqf_six
#print axioms AwzanIstiqra.waqf_word
