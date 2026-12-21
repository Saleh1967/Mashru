import SLGE.Tarkib
import Awzan.AwzanIsnad

/-!
# القوالبُ التسعةَ عشر عند المالك مستنفَدةً، والدرجةُ المتعدّدةُ النطاقات لازمةٌ بعدها (v21)

`SLGE.Tarkib` في Mashru (للمالك): ‎19‎ مفتاحًا (`keys_eq`) تولّد ‎298‎ إطارًا (`frames_count`)، بأدوارٍ مسطّحة: المبتدأ ‎0‎،
الخبر ‎1‎، الفعل ‎2‎، الفاعل ‎3‎، المفعول ‎4‎، الجارّ ‎5‎، المجرور ‎6‎، الأداة ‎7‎، المتعلَّق ‎8‎.
**قانونُ الاستنفاد** (`SLGE.Law`، المالك): الدرجةُ إذا استُنفدت ولم تكتمل ألجأت إلى ما فوقها. وهنا: الأطرُ الـ298 كلُّها
لا يجتمع في واحدٍ منها مبتدآن، و«زيدٌ أبوه قائم» (المغني المختوم س8811: «وزيد أبوه قائم») مرخَّصٌ في المولِّد الواحد
بنطاقين؛ فالدرجةُ المتعدّدة النطاقات لازمةٌ بعد القوالب، لا قالبٌ عشرون.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 400000000

namespace AwzanSLGE
open AwzanIsnad AwzanIsnad.Shajara

/-- أدوارُ الأوراق برموز المالك: في الإسناد الفعليّ الفعلُ ‎2‎ والفاعلُ ‎3‎، وفي الاسميّ المبتدأُ ‎0‎ والخبرُ ‎1‎ (والخبرُ الجملةُ
أدوارُ جملته). -/
def adwar : Shajara → List Nat
  | .waraqa _ _ => []
  | .damm .isnad a b _ _ =>
      match a, b with
      | .waraqa _ _, .waraqa _ mb => if mb.qism == .fil then [3, 2] else [0, 1]
      | .waraqa _ _, b => 0 :: adwar b
      | a, _ => adwar a
  | .damm _ a b _ _ => adwar a ++ adwar b

/-- **القوالبُ مستنفَدة**: ‎19‎ مفتاحًا، و‎298‎ إطارًا، ولا إطارَ فيه مبتدآن. -/
theorem qawalib_19 : SLGE.Tarkib.keys.length = 19 ∧ SLGE.Tarkib.framesL.length = 298 ∧
    SLGE.Tarkib.framesL.all (fun f => (f.2.2.map (·.1)).count 0 ≤ 1) = true := by
  decide +kernel

theorem adwar_zayd : adwar (zaydJumla true) = [0, 0, 1] := by decide

theorem adwar_kubraBi (k : Nat) : (adwar (kubraBi k)).count 0 = k + 1 := by
  induction k with
  | zero => decide
  | succ k ih =>
    show (adwar (.damm .isnad zayd (kubraBi k) true false)).count 0 = k + 1 + 1
    have h : adwar (.damm .isnad zayd (kubraBi k) true false) = 0 :: adwar (kubraBi k) := by
      cases k <;> rfl
    rw [h, List.count_cons_self, ih]

/-- **لا قالبَ له**: لا إطارَ من الـ298 أدوارُه أدوارُ «زيدٌ أبوه قائم». -/
theorem la_qalib_lahu : ∀ f ∈ SLGE.Tarkib.framesL, f.2.2.map (·.1) ≠ adwar (zaydJumla true) := by
  intro f hf he
  have h := List.all_eq_true.mp qawalib_19.2.2 f hf
  rw [he, adwar_zayd] at h
  simp at h

/-- **الدرجةُ المتعدّدةُ النطاقات لازمة**: لكلّ عمقٍ ‎k ≥ 1‎ شجرةٌ مرخَّصةٌ حقيقةً أدوارُها خارجَ القوالب الـ19 كلّها. -/
theorem darura_tadmin (k : Nat) (hk : 1 ≤ k) :
    hukm [] (kubraBi k) = .haqiqa ∧ ∀ f ∈ SLGE.Tarkib.framesL, f.2.2.map (·.1) ≠ adwar (kubraBi k) := by
  refine ⟨kubraBi_haqiqa [] k, fun f hf he => ?_⟩
  have h := List.all_eq_true.mp qawalib_19.2.2 f hf
  rw [he, adwar_kubraBi] at h
  simp at h
  omega

end AwzanSLGE
