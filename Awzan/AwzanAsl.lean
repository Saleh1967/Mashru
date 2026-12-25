import Awzan.AwzanIsnad

/-! # الأصلُ الواحد لـSLGE (v21، بطلب المالك 2026-12-21 12:41: «احفظ sin²+cos²=1 … واشتقّ الباقي بخطوةٍ أو خطوتين»)

النظيرُ: في المثلّثات تعريفان (الجيبُ = المقابل/الوتر، وجيبُ التمام = المجاور/الوتر) ومتطابقةٌ واحدة، والباقي مشتقّ.
- **التعريفاتُ** من الأسطر المختومة (في `AwzanIsnad`): `lafzB` على الورقة (قانون 116)، وعلى العقدة `tasawwurM` و`ibtidaM`
  (س1569) و`rabtM` (س1466) و`maniM` (س1556، س3972).
- **المتطابقةُ الواحدة** `R`: تُرخَّص الشجرةُ إذا رُخِّصت عقدتُها ورُخِّص جزآها.
- **المشتقّات** بالاستقراء البنيويّ على الشجرة، كلٌّ بخطوةٍ أو خطوتين.
-/

namespace AwzanAsl
open AwzanIsnad

/-- التعريفاتُ مجموعةً على عقدةٍ واحدة. -/
def L (n : Nisba) (a b : Shajara) (r q : Bool) : Bool :=
  tasawwurM n a b && ibtidaM n a b q && rabtM n b r && (maniM n a b).isNone

/-- **المتطابقةُ الواحدة**. -/
def R : Shajara → Bool
  | .waraqa k m => lafzB (.waraqa k m)
  | .damm n a b r q => L n a b r q && R a && R b

theorem isNone_or {α : Type} (x y : Option α) : (x.or y).isNone = (x.isNone && y.isNone) := by cases x <;> rfl

/-- إعادةُ ترتيب أربعة عشر حدًّا منطقيًّا (لا معنى فيها): ما تجمعه الطبقاتُ على الشجرة كلّها هو ما تجمعه العقدةُ وجزآها. -/
theorem shakl (lA lB tN tA tB iN iA iB rN rA rB mA mB mN : Bool) :
    (lA && lB && (tN && tA && tB) && (iN && iA && iB) && (rN && rA && rB) && (mA && (mB && mN))) =
    (tN && iN && rN && mN && (lA && tA && iA && rA && mA) && (lB && tB && iB && rB && mB)) := by
  apply Bool.eq_iff_iff.mpr; simp only [Bool.and_eq_true]
  constructor <;> intro h <;> simp_all

/-- **الجسر** (استقراءٌ واحد): الترخيصُ المتدرّج ذو الطبقات الخمس هو المتطابقةُ نفسُها. -/
theorem asl : ∀ t : Shajara, rukhsaB t = R t
  | .waraqa k m => by simp [rukhsaB, R, kullAqd, awwalMani]
  | .damm n a b r q => by
    simp only [R, L, ← asl a, ← asl b, rukhsaB, lafzB, kullAqd, awwalMani, isNone_or]
    exact shakl ..

/-! ## المشتقّات -/

/-- ١. الحكم (خطوة). -/
theorem hukm_iff (s : Sijill) (t : Shajara) : hukm s t = .haqiqa ↔ R t = true := by rw [hukm_haqiqa_iff, asl]

/-- ٢. الوراثة: جزءُ المرخَّص مرخَّص (خطوة). -/
theorem wiratha {n a b r q} (h : R (.damm n a b r q) = true) : R a = true ∧ R b = true := by
  simp only [R, Bool.and_eq_true] at h; exact ⟨h.1.2, h.2⟩

/-- ٣. التوليد: هو المولِّدُ الكسوريّ كلُّه — عقدةٌ مرخَّصةٌ على جزأين مرخَّصين (خطوة). -/
theorem tawlid {n a b r q} (hL : L n a b r q = true) (ha : R a = true) (hb : R b = true) :
    R (.damm n a b r q) = true := by simp [R, hL, ha, hb]

/-- ٤. الحدّ الأدنى المكتمل: كلُّ ورقةٍ في مرخَّصٍ لفظٌ مرخَّص (خطوتان: استقراءٌ ثمّ الوراثة). -/
theorem awraq_murakhkhasa : ∀ (t : Shajara), R t = true → ∀ x ∈ t.awraq, lafzB (.waraqa x.1 x.2) = true
  | .waraqa k m, h, x, hx => by simp [Shajara.awraq] at hx; subst hx; exact h
  | .damm n a b r q, h, x, hx => by
    have ⟨ha, hb⟩ := wiratha h
    simp only [Shajara.awraq] at hx
    split at hx <;> simp only [List.mem_append] at hx <;>
      rcases hx with hx | hx <;> first | exact awraq_murakhkhasa a ha x hx | exact awraq_murakhkhasa b hb x hx

theorem L_kubraBi : ∀ k, L .isnad zayd (kubraBi k) true false = true
  | 0 => rfl
  | _ + 1 => rfl

/-- ٥. الارتدادُ بلا حدّ (خطوتان: التوليدُ بالاستقراء على العمق). -/
theorem R_kubraBi : ∀ k, R (kubraBi k) = true
  | 0 => by decide +kernel
  | k + 1 => tawlid (L_kubraBi k) (by decide +kernel) (R_kubraBi k)

/-- ٦. لا حصرَ في قالب (خطوتان: المرخَّصُ الأعمقُ من كلّ عضوٍ في القائمة ليس فيها). -/
theorem la_hasr' (Q : List Shajara) : ∃ t, R t = true ∧ t ∉ Q := by
  refine ⟨kubraBi (Q.map Shajara.umq).sum, R_kubraBi _, fun h => ?_⟩
  have := le_sum_of_mem' _ _ (List.mem_map_of_mem (f := Shajara.umq) h)
  rw [umq_kubraBi] at this; omega

/-- ٧. القيمُ الخاصّة (نظيرُ جيب 30°): كلُّ تعريفٍ لازم، بزوجين لا يختلفان إلّا فيه (خطوة: حسابٌ من التعريفات). -/
theorem qiyam_khassa :
    (R (zaydJumla true), R (zaydJumla false)) = (true, false) ∧                                          -- الربط س1466
    (R (.damm .isnad zayd qaim false false), R (.damm .isnad qaim zayd false false)) = (true, false) ∧       -- الابتداء س1569
    (R (.damm .isnad qital yawm false false), R (.damm .isnad zayd yawm false false)) = (true, false) ∧      -- الزمان س1556
    (R (zarfFi .mubham), R (zarfFi .mukhtass)) = (true, false) ∧                                          -- المكان س3972
    R (.damm .isnad jalasa zayd false false) = false ∧                                                    -- القسم
    R (.damm .isnad (.waraqa [4 * 1 + 3] ⟨.ism, true, true, false, false, .la⟩) qaim false false) = false := by  -- اللفظ
  decide +kernel

end AwzanAsl
