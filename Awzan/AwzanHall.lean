import Awzan.AwzanMaqati2c

/-!
# التوفيقُ المتسلسل: الكلمةُ المحلولةُ في 2c مرخَّصةٌ بلا طبقة الجذر

كلمةٌ تتحلّل إلى مقاطعَ من الطبقات الأربع (cv، cvv، cvc، cvvc) وكلُّ التقاءٍ بين مقطعين فيها مقبول:
فعلُها صورةُ ‎mkQ‎ (بدايةُ أوّلها، ونهايتُها حيّة)، فهي مرخَّصة. لا يُعدّ سياقٌ ولا يُطلب جذر.
وهو ما يُفحص به حلُّ الأدوات والأسماء المبنيّة على المودَع (`hall_adawat.py`): الالتقاءاتُ وحدها.
-/

set_option autoImplicit false
set_option maxRecDepth 200000
set_option maxHeartbeats 400000000

namespace AwzanHall

open AwzanQanun AwzanQanun.Data AwzanQaida AwzanTabaqat AwzanTawfiq AwzanMaqati2c

/-- التقاءاتُ سلسلة مقاطع: كلُّ مقطعٍ تُقبل بدايتُه بعد نهاية سابقه. -/
def junctionsOk : List (List Nat) → Bool
  | [] => true
  | [_] => true
  | u :: w :: rest => domQ (onset w) (tgtQ u) && junctionsOk (w :: rest)

/-- **التوفيقُ المتسلسل**: فعلُ السلسلة صورةُ ‎mkQ‎ ونهايتُها حيّة. -/
theorem chain (u : List Nat) (rest : List (List Nat)) (hu : u ∈ syll) (hr : ∀ w ∈ rest, w ∈ syll)
    (hj : junctionsOk (u :: rest) = true) :
    actQ (u ++ rest.flatten) = mkQ (onset u) (tgtQ (u ++ rest.flatten)) ∧
      tgtQ (u ++ rest.flatten) ≠ deadCls := by
  induction rest generalizing u with
  | nil =>
    obtain ⟨a, _, t⟩ := syll_form u hu
    simp only [List.flatten_nil, List.append_nil]
    exact ⟨a, t⟩
  | cons w rest ih =>
    have hw : w ∈ syll := hr w (List.mem_cons.mpr (Or.inl rfl))
    have hr' : ∀ x ∈ rest, x ∈ syll := fun x hx => hr x (List.mem_cons.mpr (Or.inr hx))
    simp only [junctionsOk, Bool.and_eq_true] at hj
    obtain ⟨hd, hj'⟩ := hj
    obtain ⟨aW, tW⟩ := ih w hw hr' hj'
    obtain ⟨aU, _, _⟩ := syll_form u hu
    have hlt : tgtQ u < 54 := qrun_lt _ cls0_lt u
    have e := tawfiq u (w ++ rest.flatten) (onset u) (tgtQ u) (onset w) (tgtQ (w ++ rest.flatten)) hlt aU aW
    rw [if_pos hd] at e
    have ht : tgtQ (u ++ (w ++ rest.flatten)) = tgtQ (w ++ rest.flatten) := by
      have h1 : tgtQ (u ++ (w ++ rest.flatten)) = qrun (tgtQ u) (w ++ rest.flatten) := qrun_append _ u _
      have h2 : qrun (tgtQ u) (w ++ rest.flatten) = (actQ (w ++ rest.flatten)).getD (tgtQ u) deadCls :=
        (actQ_getD _ _ hlt).symm
      rw [h1, h2, aW, mkQ_get _ _ _ hlt, hd]
      rfl
    rw [List.flatten_cons]
    exact ⟨by rw [ht]; exact e, by rw [ht]; exact tW⟩

/-- **فهي مرخَّصة.** -/
theorem chain_licensed (u : List Nat) (rest : List (List Nat)) (hu : u ∈ syll) (hr : ∀ w ∈ rest, w ∈ syll)
    (hj : junctionsOk (u :: rest) = true) : licensedQ (u ++ rest.flatten) = true := by
  obtain ⟨a, t⟩ := chain u rest hu hr hj
  obtain ⟨_, oU, _⟩ := syll_form u hu
  rw [licensedQ_of_mk _ (onset u) _ oU a]
  simpa using t

end AwzanHall

#print axioms AwzanHall.chain
#print axioms AwzanHall.chain_licensed
