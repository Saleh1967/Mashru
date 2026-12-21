import Awzan.AwzanQanun

/-!
# القاعدةُ الموسَّعة: توافيقُ الـ116 كلُّها بحكم القانون — جانبُ البرهان

القانونُ هو المنسوخُ في `AwzanQanun` (مطابِقٌ لـ`law.json`: `table_conforms`)، وأصنافُه الـ54 هي أصنافُ
أصغر آلة (`law_minimal_states`). والمرخَّصُ في حالةٍ: ما أدخل صنفًا حيًّا (غيرَ صنف الموت).

## ما يُبرهَن (عدٌّ تامٌّ على المجال المنتهي، لا عيّنة)

* `licensable_113`: من الـ116 تُرخَّص **113** خانةً في حالةٍ مبلوغةٍ ما.
* `forbidden_are_vowelled_alif`: والممتنعُ ثلاثٌ بأعيانها: الألفُ بالفتحة والضمّة والكسرة (0، 1، 2).
* `start_allowed_84`: يُبتدأ بـ**84** خانةً؛ والممتنعُ ابتداءً 32 = 29 ساكنًا + 3 ألفاتٍ متحرّكة.
* `allowed_pairs_2213`: من توافيق (صنف × خانة) الـ‎54 × 116 = 6264‎ يرخّص القانونُ **2213**.

أمّا «مستعمل/مهمل» فقياسٌ على المودَع (`qaida116.py`) لا برهان.
-/

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

namespace AwzanQaida

open AwzanQanun AwzanQanun.Data

/-- صنفُ الموت. -/
def deadCls : Nat := cls 96

/-- المرخَّصُ في حالة: ما أدخل صنفًا حيًّا. -/
def allowedAt (q a : Nat) : Bool := cls (step q a) != deadCls

/-- خانةٌ مرخَّصةٌ في حالةٍ مبلوغةٍ ما. -/
def licensableCell (a : Nat) : Bool := reach.any fun q => allowedAt q a

theorem licensable_113 : ((List.range 116).filter licensableCell).length = 113 := by
  decide +kernel

theorem forbidden_are_vowelled_alif :
    (List.range 116).filter (fun a => !licensableCell a) = [0, 1, 2] := by
  decide +kernel

theorem start_allowed_84 : ((List.range 116).filter (allowedAt 0)).length = 84 := by
  decide +kernel

/-- توافيقُ (صنف، خانة) المرخَّصة: الصنفُ حيٌّ والخانةُ مرخَّصةٌ من ممثّله. -/
def allowedPairs : List (Nat × Nat) :=
  (List.range 54).flatMap fun k =>
    ((List.range 116).filter fun a => k != deadCls && allowedAt (rep k) a).map fun a => (k, a)

theorem allowed_pairs_2213 : allowedPairs.length = 2213 := by
  decide +kernel

/-- والحكمُ على الصنف لا على الممثّل: كلُّ حالةٍ مبلوغةٍ في الصنف ترخّص ما يرخّصه ممثّلُه بعينه. -/
theorem allowed_is_class_property : ∀ q ∈ reach, ∀ a : Fin 116,
    allowedAt q a.val = allowedAt (rep (cls q)) a.val := by
  decide +kernel

end AwzanQaida

#print axioms AwzanQaida.licensable_113
#print axioms AwzanQaida.forbidden_are_vowelled_alif
#print axioms AwzanQaida.start_allowed_84
#print axioms AwzanQaida.allowed_pairs_2213
#print axioms AwzanQaida.allowed_is_class_property
