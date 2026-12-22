import Awzan.AwzanQaida

/-!
# الترخيصُ الجبريُّ التدريجيُّ بالحدّ الأدنى المكتمل — الطبقتان cv وcvv

القانونُ هو المنسوخُ في `AwzanQanun` (مطابِقٌ لـ`law.json`)، وأصنافُه أصنافُ أصغر آلة (54).
فعلُ الوحدة `u` (سلسلةُ خانات): صنفُ الحالة بعدها من ممثّل كلّ صنف — `actV u`.

## الطريقة (عامّة لكلّ طبقة)

١. **التوليد**: مرشّحو الطبقة `k+1` = وحداتُ الطبقة `k` المرخَّصة × خانةٌ واحدةٌ بشكل المقطع.
٢. **الترخيص**: المرشَّحُ مرخَّصٌ إن نقل صنفًا حيًّا إلى صنفٍ حيّ؛ وإلّا ممتنع.
٣. **الحدّ الأدنى المكتمل**: وحدتان بفعلٍ واحدٍ متكافئتان في كلّ سياق (`same_action_same_verdict`)، وبفعلين
   مختلفين يفرّقهما سياقٌ صريح (`different_action_distinguishable`). فعددُ الأفعال المختلفة هو الحدُّ الأدنى
   المكتمل للطبقة: لا تمثيلَ أصغرُ يحفظ الترخيص، ولا حاجةَ إلى أكبر.
٤. **التوريث**: فعلُ الوحدة الأعلى دالّةٌ في فعل ما تحتها والخانة المضافة (`graded_inheritance`).
٥. **رقمُ الولادة**: ‎n = 116·r + a‎ لكلّ (موضع r، خانة a) فريدٌ ويُفكّ (`birth_injective`).

## ما يُبرهَن على القانون الفعليّ

* الطبقةُ الأولى (cv): `cv_actions_distinct` — للخانات المرخَّصة الـ113 أفعالٌ مختلفةٌ مثنى مثنى؛ فحدُّها الأدنى
  المكتمل 113 ولا يُدمج منها شيء.
* الطبقةُ الثانية (cvv = cv + مدُّ حركتها): `cvv_candidates_87`، `cvv_licensed_84`، `cvv_forbidden`
  (الألفُ المتحرّكةُ ومدُّها)، و`cvv_same_action_iff_same_carrier`: وحدتان متكافئتان ⟺ حاملُهما واحد؛
  و`cvv_classes_28`: الأصنافُ 28 — فنوعُ المدّ (ا/و/ي) ليفٌ فوق الحامل لا يراه القانون.
-/

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

namespace AwzanTabaqat

open AwzanQanun AwzanQanun.Data AwzanQaida

/-! ## التشغيلُ على أعدادٍ والفعلُ على الأصناف -/

def runN (q : Nat) : List Nat → Nat
  | [] => q
  | a :: as => runN (step q a) as

/-- فعلُ الوحدة: صنفُ ما بعدها من ممثّل كلّ صنف. -/
def actV (u : List Nat) : List Nat := (List.range 54).map fun k => cls (runN (rep k) u)

/-- المرخَّص: ينقل صنفًا حيًّا ما إلى صنفٍ حيّ. -/
def licensedUnit (u : List Nat) : Bool :=
  (List.range 54).any fun k => k != deadCls && cls (runN (rep k) u) != deadCls

theorem runN_toFin (q : Nat) (u : List (Fin 116)) : runN q (u.map Fin.val) = run q u := by
  induction u generalizing q with
  | nil => rfl
  | cons a u ih => exact ih _

/-! ## السلوكُ دالّةٌ في الصنف (من شهادة أصغر آلة) -/

theorem run_class (q : Nat) (hq : q ∈ reach) (w : List (Fin 116)) :
    cls (run q w) = cls (run (rep (cls q)) w) := by
  induction w generalizing q with
  | nil =>
    show cls q = cls (rep (cls q))
    exact ((rep_ok ⟨cls q, cls_lt q hq⟩).2).symm
  | cons a w ih =>
    show cls (run (step q a.val) w) = cls (run (step (rep (cls q)) a.val) w)
    have h1 := reach_closed q hq a
    have hr : rep (cls q) ∈ reach := (rep_ok ⟨cls q, cls_lt q hq⟩).1
    have h2 := reach_closed _ hr a
    rw [ih _ h1, ih _ h2, congr_step q hq a]

theorem final_class (q : Nat) (hq : q ∈ reach) (w : List (Fin 116)) :
    finalWasl (run q w) = finalWasl (run (rep (cls q)) w) := by
  rw [congr_final _ (run_mem q hq w), run_class q hq w]
  have hr : rep (cls q) ∈ reach := (rep_ok ⟨cls q, cls_lt q hq⟩).1
  exact (congr_final _ (run_mem _ hr w)).symm

/-- **وحدتان بفعلٍ واحد متكافئتان في كلّ سياق**: لأيّ بادئةٍ ولاحقة، الحكمُ واحد. -/
theorem same_action_same_verdict (u v : List (Fin 116))
    (h : actV (u.map Fin.val) = actV (v.map Fin.val)) (p w : List (Fin 116)) :
    accepts (p ++ u ++ w) = accepts (p ++ v ++ w) := by
  unfold accepts
  rw [run_append, run_append, run_append, run_append]
  have hp : run 0 p ∈ reach := run_mem 0 start_mem p
  generalize run 0 p = q at hp ⊢
  have hk : cls q < 54 := cls_lt q hp
  have hu : cls (run q u) = cls (run q v) := by
    rw [run_class q hp u, run_class q hp v]
    have hu' := congrArg (fun l => l[cls q]?) h
    simp only [actV, List.getElem?_map, List.getElem?_range hk, Option.map_some,
      Option.some.injEq, runN_toFin] at hu'
    exact hu'
  rw [final_class _ (run_mem q hp u) w, final_class _ (run_mem q hp v) w, hu]

/-- **وبفعلين مختلفين يفرّقهما سياقٌ صريح**: وصولٌ إلى ممثّل صنفٍ، ثمّ الكلمةُ المميِّزة. -/
theorem different_action_distinguishable (u v : List (Fin 116)) (k : Fin 54)
    (h : cls (runN (rep k.val) (u.map Fin.val)) ≠ cls (runN (rep k.val) (v.map Fin.val))) :
    ∃ p w : List (Fin 116), accepts (p ++ u ++ w) ≠ accepts (p ++ v ++ w) := by
  have hr : rep k.val ∈ reach := (rep_ok k).1
  rw [runN_toFin, runN_toFin] at h
  have hiu : cls (run (rep k.val) u) < 54 := cls_lt _ (run_mem _ hr u)
  have hiv : cls (run (rep k.val) v) < 54 := cls_lt _ (run_mem _ hr v)
  let i : Fin 54 := ⟨cls (run (rep k.val) u), hiu⟩
  let j : Fin 54 := ⟨cls (run (rep k.val) v), hiv⟩
  have hij : i ≠ j := fun e => h (congrArg Fin.val e)
  refine ⟨access k.val, dist i.val j.val, ?_⟩
  unfold accepts
  rw [run_append, run_append, run_append, run_append, access_ok k]
  rw [final_class _ (run_mem _ hr u), final_class _ (run_mem _ hr v)]
  have hri := (rep_ok i).2
  have hrj := (rep_ok j).2
  exact dist_ok i j hij

/-! ## التوريث -/

/-- **التوريث المتدرّج**: إن اتّحد فعلا وحدتين اتّحد فعلا امتداديهما بأيّ خانة. -/
theorem graded_inheritance (u v : List (Fin 116))
    (h : ∀ q ∈ reach, cls (run q u) = cls (run q v)) (a : Fin 116) :
    ∀ q ∈ reach, cls (run q (u ++ [a])) = cls (run q (v ++ [a])) := by
  intro q hq
  rw [run_append, run_append, run_class _ (run_mem q hq u) [a],
    run_class _ (run_mem q hq v) [a], h q hq]

/-! ## رقمُ الولادة: موضعٌ وخانة -/

theorem birth_injective (r r' a a' : Nat) (ha : a < 116) (ha' : a' < 116)
    (h : 116 * r + a = 116 * r' + a') : r = r' ∧ a = a' := by
  constructor <;> omega

/-! ## الطبقةُ الأولى: cv (خانةٌ واحدة) -/

def cvCells : List Nat := (List.range 116).filter licensableCell

theorem cvCells_length : cvCells.length = 113 := licensable_113

/-- **للخانات الـ113 أفعالٌ مختلفةٌ مثنى مثنى**: الحدُّ الأدنى المكتمل للطبقة الأولى 113. -/
theorem cv_actions_distinct : (cvCells.map fun a => actV [a]).Nodup := by
  decide +kernel

/-! ## الطبقةُ الثانية: cvv (حركةٌ ثمّ مدُّها) -/

/-- مدُّ الحركة: الألفُ للفتحة، والواوُ للضمّة، والياءُ للكسرة — ساكنةً (ترتيبُ NABT: ا=0، و=26، ي=27). -/
def maddOf (v : Nat) : Nat := if v = 0 then 3 else if v = 1 then 4 * 26 + 3 else 4 * 27 + 3

def cvvCandidates : List (List Nat) :=
  ((List.range 116).filter fun a => a % 4 < 3).map fun a => [a, maddOf (a % 4)]

def cvvLicensed : List (List Nat) := cvvCandidates.filter licensedUnit

theorem cvv_candidates_87 : cvvCandidates.length = 87 := by decide

theorem cvv_licensed_84 : cvvLicensed.length = 84 := by decide +kernel

/-- الممتنعُ ثلاثةٌ بأعيانها: الألفُ المتحرّكةُ ومدُّها. -/
theorem cvv_forbidden :
    cvvCandidates.filter (fun u => !licensedUnit u) = [[0, 3], [1, 107], [2, 111]] := by
  decide +kernel

/-- **وحدتا cvv متكافئتان ⟺ حاملُهما واحد**: نوعُ المدّ ليفٌ لا يراه القانون. -/
theorem cvv_same_action_iff_same_carrier :
    cvvLicensed.all (fun u => cvvLicensed.all fun v =>
      (actV u == actV v) == (u.headD 0 / 4 == v.headD 0 / 4)) = true := by
  decide +kernel

/-- **الأصنافُ 28**: عددُ الحوامل المختلفة بين وحدات cvv المرخَّصة. -/
theorem cvv_classes_28 : (cvvLicensed.map fun u => u.headD 0 / 4).eraseDups.length = 28 := by
  decide +kernel

end AwzanTabaqat

#print axioms AwzanTabaqat.same_action_same_verdict
#print axioms AwzanTabaqat.different_action_distinguishable
#print axioms AwzanTabaqat.graded_inheritance
#print axioms AwzanTabaqat.birth_injective
#print axioms AwzanTabaqat.cv_actions_distinct
#print axioms AwzanTabaqat.cvv_licensed_84
#print axioms AwzanTabaqat.cvv_forbidden
#print axioms AwzanTabaqat.cvv_same_action_iff_same_carrier
#print axioms AwzanTabaqat.cvv_classes_28
