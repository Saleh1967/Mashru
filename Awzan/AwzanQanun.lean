import Awzan.AwzanQanunData

/-!
# أصغرُ آلةٍ لقانون الصوت في NABT، في الوصل: 54 حالةً بالضبط

القانونُ منسوخٌ آليًّا بنصّه من `sonaiso/nabt@fe954f9:formal/Nabt/Law.lean`
(`nabt-sound-shape-v1`)، و`Data` مولَّدٌ من `law.json` المثبَّت البصمة بـ`gen_qanun_cert.py`.

## ما يُبرهَن

* `table_conforms`: القانونُ المنسوخ يطابق جدولَ `law.json` خانةً خانة (97 × 116)؛ فالأوزانُ
  المبنيّة على الجدول مبنيّةٌ على القانون نفسه.
* `upper_bound`: آلةٌ بـ54 حالةً (`quotientDFA`) تقبل لغةَ القانون بعينها في الوصل.
* `lower_bound`: كلُّ آلةٍ حتميّةٍ تقبل هذه اللغة لها 54 حالةً فأكثر.
* `law_minimal_states`: الحدُّ الأدنى المكتمل لحالات القانون في الوصل **54**؛ فسياقُ الوزن
  صنفٌ من 54 لا حالةٌ من 97.

## ما لا يُبرهَن

لا شيءَ عن صحّة القانون للعربيّة: الحدُّ الأدنى نسبيٌّ إلى هذا القانون بعينه. والوقفُ له
لغةٌ أخرى (55 صنفًا بالحساب في بايثون، لم يُبرهَن هنا).
-/

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

namespace AwzanQanun

/-! ## القانونُ بنصّه (منسوخ) -/

def toSlgeCarrier : List Nat :=
  [2,26,18,24,9,4,6,17,23,15,19,20,10,21,12,16,22,3,5,25,7,8,13,27,14,1,28,11,0]
def fromSlgeCarrier : List Nat :=
  [28,25,0,17,5,18,6,20,21,4,12,27,14,22,24,9,15,7,2,10,11,13,16,8,3,19,1,23,26]

def toSlge (a : Nat) : Nat := 4 * toSlgeCarrier.getD (a / 4) 0 + a % 4
def fromSlge (a : Nat) : Nat := 4 * fromSlgeCarrier.getD (a / 4) 0 + a % 4

def groups : List Nat :=
  [0,0,0,1,1,2,2,3,4,5,5,5,6,7,8,9,10,10,10,11,11,11,12,12,12,13,14,14,14]
def group (c : Nat) : Nat := groups.getD c 15
def weak (c : Nat) : Bool := c == 2 || c == 11 || c == 28
def conflict (k m : Nat) : Bool := group k == group m && k != m && !weak k && !weak m
def maddOf (h : Nat) : Nat := [2,28,11].getD h 2

/-- Internal SLGE-order transition, including its declared boundary symbol. -/
def rawStep (q a : Nat) : Nat :=
  if 96 ≤ q ∨ 117 ≤ a then 96
  else if a = 116 then (if (1 ≤ q ∧ q ≤ 4) ∨ 67 ≤ q then 37 else if 6 ≤ q ∧ q < 35 then q + 32 else 96)
  else if a / 4 = 2 ∧ (a % 4 < 3 ∨ q ≠ 1) then 96
  else if a % 4 < 3 then
    (if q ≤ 4 ∨ q = 37 then 1 + a % 4
     else if 6 ≤ q ∧ q < 35 then (if a / 4 = q - 6 then 1 + a % 4 else 96)
     else if 38 ≤ q ∧ q < 67 then (if a / 4 = q - 38 then 1 + a % 4 else 96)
     else if 67 ≤ q then (if conflict (q - 67) (a / 4) then 96 else 1 + a % 4)
     else 96)
  else
    (if 1 ≤ q ∧ q ≤ 3 then (if a / 4 = maddOf (q - 1) then 4 else 67 + a / 4)
     else if q = 4 then 6 + a / 4 else if 67 ≤ q then 35
     else if 6 ≤ q ∧ q < 35 then 36 else 96)

def rawCost (q a : Nat) : Nat :=
  if a < 116 ∧ a % 4 = 3 ∧ 1 ≤ q ∧ q ≤ 3 ∧ a / 4 = maddOf (q - 1) then 0
  else if a = 116 then 0 else 1

def finalWasl (q : Nat) : Bool := decide ((1 ≤ q ∧ q ≤ 34) ∨ (67 ≤ q ∧ q < 96))

/-- الانتقالُ على الخانة بترتيب NABT. -/
def step (q a : Nat) : Nat := rawStep q (toSlge a)

open Data

/-! ## المطابقة: القانونُ المنسوخ = الجدولُ الذي تُبنى عليه الأوزان -/

theorem table_conforms : ∀ q : Fin 97, ∀ a : Fin 116,
    step q.val a.val = (lawTable.getD q.val []).getD a.val 0 := by
  decide +kernel

theorem final_conforms : ∀ q : Fin 97, finalWasl q.val = finalWaslTable.getD q.val false := by
  decide +kernel

/-! ## التشغيلُ واللغة -/

def run (q : Nat) : List (Fin 116) → Nat
  | [] => q
  | a :: as => run (step q a.val) as

theorem run_append (q : Nat) (u w : List (Fin 116)) : run q (u ++ w) = run (run q u) w := by
  induction u generalizing q with
  | nil => rfl
  | cons a u ih => exact ih _

/-- لغةُ القانون في الوصل: الكلمةُ مقبولةٌ إن انتهت في نهايةٍ وصليّة. -/
def accepts (u : List (Fin 116)) : Bool := finalWasl (run 0 u)

/-! ## الشهادة -/

def cls (q : Nat) : Nat := clsTable.getD q 54
def rep (i : Nat) : Nat := repTable.getD i 0
def access (i : Nat) : List (Fin 116) := accessTable.getD i []
def dist (i j : Nat) : List (Fin 116) := (distTable.getD i []).getD j []

theorem start_mem : (0 : Nat) ∈ reach := by decide

theorem reach_closed : ∀ q ∈ reach, ∀ a : Fin 116, step q a.val ∈ reach := by
  decide +kernel

theorem rep_ok : ∀ i : Fin 54, rep i.val ∈ reach ∧ cls (rep i.val) = i.val := by
  decide +kernel

theorem congr_final : ∀ q ∈ reach, finalWasl q = finalWasl (rep (cls q)) := by
  decide +kernel

theorem congr_step : ∀ q ∈ reach, ∀ a : Fin 116,
    cls (step q a.val) = cls (step (rep (cls q)) a.val) := by
  decide +kernel

theorem cls_lt : ∀ q ∈ reach, cls q < 54 := by
  decide +kernel

theorem access_ok : ∀ i : Fin 54, run 0 (access i.val) = rep i.val := by
  decide +kernel

theorem dist_ok : ∀ i j : Fin 54, i ≠ j →
    finalWasl (run (rep i.val) (dist i.val j.val)) ≠ finalWasl (run (rep j.val) (dist i.val j.val)) := by
  decide +kernel

theorem run_mem (q : Nat) (hq : q ∈ reach) (u : List (Fin 116)) : run q u ∈ reach := by
  induction u generalizing q with
  | nil => exact hq
  | cons a u ih => exact ih _ (reach_closed q hq a)

/-! ## الآلةُ الحتميّةُ العامّة -/

structure DFA (k : Nat) where
  start : Fin k
  step : Fin k → Fin 116 → Fin k
  final : Fin k → Bool

def DFA.run {k : Nat} (D : DFA k) : Fin k → List (Fin 116) → Fin k
  | s, [] => s
  | s, a :: as => D.run (D.step s a) as

def DFA.accepts {k : Nat} (D : DFA k) (u : List (Fin 116)) : Bool := D.final (D.run D.start u)

theorem DFA.run_append {k : Nat} (D : DFA k) (s : Fin k) (u w : List (Fin 116)) :
    D.run s (u ++ w) = D.run (D.run s u) w := by
  induction u generalizing s with
  | nil => rfl
  | cons a u ih => exact ih _

/-! ## الحدُّ الأعلى: آلةُ الأصناف -/

theorem qstep_lt : ∀ i : Fin 54, ∀ a : Fin 116, cls (step (rep i.val) a.val) < 54 := by
  decide +kernel

/-- آلةُ الأصناف الأربعة والخمسين. -/
def quotientDFA : DFA 54 where
  start := ⟨cls 0, by decide⟩
  step := fun i a => ⟨cls (step (rep i.val) a.val), qstep_lt i a⟩
  final := fun i => finalWasl (rep i.val)

theorem quotient_run (q : Nat) (hq : q ∈ reach) (u : List (Fin 116)) :
    (quotientDFA.run ⟨cls q, cls_lt q hq⟩ u).val = cls (run q u) := by
  induction u generalizing q with
  | nil => rfl
  | cons a u ih =>
    have hstep : quotientDFA.step ⟨cls q, cls_lt q hq⟩ a
        = ⟨cls (step q a.val), cls_lt _ (reach_closed q hq a)⟩ := by
      apply Fin.ext
      show cls (step (rep (cls q)) a.val) = cls (step q a.val)
      exact (congr_step q hq a).symm
    show (quotientDFA.run (quotientDFA.step ⟨cls q, cls_lt q hq⟩ a) u).val = cls (run (step q a.val) u)
    rw [hstep]
    exact ih _ (reach_closed q hq a)

/-- **الحدُّ الأعلى**: آلةُ الأصناف تقبل لغةَ القانون بعينها. -/
theorem upper_bound (u : List (Fin 116)) : quotientDFA.accepts u = accepts u := by
  unfold DFA.accepts accepts
  have h := quotient_run 0 start_mem u
  have hs : quotientDFA.start = ⟨cls 0, cls_lt 0 start_mem⟩ := rfl
  rw [hs]
  show finalWasl (rep (quotientDFA.run ⟨cls 0, cls_lt 0 start_mem⟩ u).val) = finalWasl (run 0 u)
  rw [h]
  exact (congr_final _ (run_mem 0 start_mem u)).symm

/-! ## الحدُّ الأدنى: مبدأُ الحمام (منقولٌ من `Saleh1967/mashru:A116/Fiber.lean`) -/

private theorem nodup_map_of_injOn {α γ : Type} (s : α → γ) :
    ∀ (l : List α), l.Nodup → (∀ x ∈ l, ∀ y ∈ l, s x = s y → x = y) → (l.map s).Nodup
  | [], _, _ => List.nodup_nil
  | x :: xs, hl, hinj => by
    rw [List.nodup_cons] at hl
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, nodup_map_of_injOn s xs hl.2 fun u hu v hv => hinj u (by simp [hu]) v
      (by simp [hv])⟩
    intro hm
    obtain ⟨y, hy, hxy⟩ := List.mem_map.1 hm
    have : y = x := hinj y (by simp [hy]) x (by simp) hxy
    exact hl.1 (this ▸ hy)

private theorem nodup_nat_length_le : ∀ (n : Nat) (l : List Nat), l.Nodup → (∀ x ∈ l, x < n) →
    l.length ≤ n
  | 0, [], _, _ => Nat.le_refl 0
  | 0, x :: _, _, h => absurd (h x (by simp)) (Nat.not_lt_zero x)
  | n + 1, l, hl, h => by
    by_cases hn : n ∈ l
    · have hlen := List.length_erase_of_mem hn
      have ih := nodup_nat_length_le n (l.erase n) (hl.erase n) fun x hx => by
        have ⟨hne, hmem⟩ := (hl.mem_erase_iff).1 hx
        have := h x hmem
        omega
      have : 0 < l.length := List.length_pos_of_mem hn
      omega
    · have ih := nodup_nat_length_le n l hl fun x hx => by
        have := h x hx
        have : x ≠ n := fun e => hn (e ▸ hx)
        omega
      omega

theorem pigeonhole {n k : Nat} (f : Fin n → Fin k) (hf : ∀ i j, f i = f j → i = j) : n ≤ k := by
  have hnd : ((List.finRange n).map fun i => (f i).val).Nodup :=
    nodup_map_of_injOn (fun i => (f i).val) (List.finRange n) (List.nodup_finRange n)
      fun x _ y _ h => hf x y (Fin.ext h)
  have := nodup_nat_length_le k _ hnd fun x hx => by
    obtain ⟨i, _, rfl⟩ := List.mem_map.1 hx
    exact (f i).isLt
  simpa using this

/-- **الحدُّ الأدنى**: كلُّ آلةٍ تقبل لغةَ القانون في الوصل لها 54 حالةً فأكثر. -/
theorem lower_bound (k : Nat) (D : DFA k) (hD : ∀ u, D.accepts u = accepts u) : 54 ≤ k := by
  let f : Fin 54 → Fin k := fun i => D.run D.start (access i.val)
  apply pigeonhole f
  intro i j h
  apply Classical.byContradiction
  intro hij
  have hd := dist_ok i j hij
  have e1 : D.accepts (access i.val ++ dist i.val j.val)
      = D.accepts (access j.val ++ dist i.val j.val) := by
    unfold DFA.accepts
    rw [DFA.run_append, DFA.run_append]
    show D.final (D.run (f i) _) = D.final (D.run (f j) _)
    rw [h]
  rw [hD, hD] at e1
  unfold accepts at e1
  rw [run_append, run_append, access_ok i, access_ok j] at e1
  exact hd e1

/-- **الحدُّ الأدنى المكتمل**: لحالات القانون في الوصل 54 بالضبط. -/
theorem law_minimal_states :
    (∃ D : DFA 54, ∀ u, D.accepts u = accepts u) ∧
    ∀ k (D : DFA k), (∀ u, D.accepts u = accepts u) → 54 ≤ k :=
  ⟨⟨quotientDFA, upper_bound⟩, lower_bound⟩

end AwzanQanun

#print axioms AwzanQanun.table_conforms
#print axioms AwzanQanun.upper_bound
#print axioms AwzanQanun.lower_bound
#print axioms AwzanQanun.law_minimal_states
