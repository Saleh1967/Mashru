import Awzan.AwzanQawanin

/-!
# الطيُّ والفكّ على الفضاء المنتهي من الـ116: الجذرُ في القالب، والصيغةُ في الهيكل

* **الطيّ** `fold r p`: حروفُ الجذر r (حواملُ بترتيب SLGE، كلٌّ دون 29) في خانات القالب p — أصلٌ بحالته، أو أصلٌ
  معتلٌّ يظهر خانةً ثابتةً وقيدُه مجموعة، أو أصلٌ محذوفٌ قيدُه مجموعة، أو خانةٌ ثابتة.
* **الفكّ** `unfold w p n`: كلُّ جذرٍ من n حرفًا يطويه p إلى w، **بالاستيفاء على الفضاء المنتهي 29ⁿ**؛ فلا بديلَ يضيع
  (`mem_unfold`). الفكُّ يستردّ الجذرَ بين بدائله (`unfold_fold`)، وكلُّ ما يردّه يطوي إليها (`fold_unfold`).
* **الليف** `fiber w P`: كلُّ (جذرٍ، قالبٍ) من جردٍ P يطوي إلى w (`mem_fiber`) — البدائلُ كلُّها محفوظةٌ حتّى يعيّن الشاهد.
* **شاهد**: «قَالَ» بقالب الأجوف ليفُها جذران بأعيانهما، قول وقيل، ولا ثالث (`qaala_two_roots`).
* **القوانينُ الأربعة على كلّ مطويّ** (`four_laws_fold`).
* **فكُّ الرسم**: لكلّ حرفٍ بدائلُه متتالياتُ خانات؛ والعدُّ الخلفيّ على آلة القانون يساوي عددَ المفكوكات المقبولة
  بالاستيفاء (`bwd_exact`)، لكلّ قناعٍ ولكلّ نهايات.
-/

set_option autoImplicit false

namespace AwzanTayy

open AwzanQawanin

/-- خانةُ القالب. -/
inductive Slot where
  | fixed (a : Nat)
  | rad (i s : Nat)
  | weak (i : Nat) (S : List Nat) (a : Nat)
  | drop (i : Nat) (S : List Nat)

abbrev Pattern := List Slot

def emit (r : List Nat) : Slot → List Nat
  | .fixed a => [a]
  | .rad i s => [4 * r.getD i 0 + s]
  | .weak _ _ a => [a]
  | .drop _ _ => []

/-- **الطيّ**. -/
def fold (r : List Nat) (p : Pattern) : List Nat := p.flatMap (emit r)

def slotOk (r : List Nat) : Slot → Bool
  | .fixed a => decide (a < 116)
  | .rad i s => decide (i < r.length) && decide (s < 4)
  | .weak i S a => decide (i < r.length) && S.contains (r.getD i 0) && decide (a < 116)
  | .drop i S => decide (i < r.length) && S.contains (r.getD i 0)

/-- القالبُ يقبل الجذر: كلُّ خانةٍ في حدّها، وكلُّ معتلٍّ أو محذوفٍ من مجموعته. -/
def wf (r : List Nat) (p : Pattern) : Bool := p.all (slotOk r)

/-- كلُّ الجذور ذات n حرفًا: الفضاءُ المنتهي 29ⁿ. -/
def allRoots : Nat → List (List Nat)
  | 0 => [[]]
  | n + 1 => (List.range 29).flatMap (fun c => (allRoots n).map (fun t => c :: t))

theorem mem_allRoots : ∀ (n : Nat) (r : List Nat), r ∈ allRoots n ↔ r.length = n ∧ ∀ x ∈ r, x < 29 := by
  intro n
  induction n with
  | zero =>
    intro r
    cases r with
    | nil => simp [allRoots]
    | cons c r => simp [allRoots]
  | succ n ih =>
    intro r
    simp only [allRoots, List.mem_flatMap, List.mem_range, List.mem_map]
    constructor
    · rintro ⟨c, hc, t, ht, rfl⟩
      have h := (ih t).1 ht
      refine ⟨by simp [h.1], ?_⟩
      intro x hx
      rcases List.mem_cons.1 hx with e | hx
      · rw [e]; exact hc
      · exact h.2 x hx
    · rintro ⟨hl, h29⟩
      cases r with
      | nil => simp at hl
      | cons c t =>
        refine ⟨c, h29 c (List.mem_cons_self), t, (ih t).2 ⟨by simp at hl; omega, ?_⟩, rfl⟩
        intro x hx; exact h29 x (List.mem_cons_of_mem c hx)

/-- **الفكّ بالاستيفاء**. -/
def unfold (w : List Nat) (p : Pattern) (n : Nat) : List (List Nat) :=
  (allRoots n).filter (fun r => wf r p && fold r p == w)

theorem mem_unfold (w : List Nat) (p : Pattern) (n : Nat) (r : List Nat) :
    r ∈ unfold w p n ↔ (r.length = n ∧ ∀ x ∈ r, x < 29) ∧ wf r p = true ∧ fold r p = w := by
  unfold unfold
  rw [List.mem_filter, mem_allRoots]
  simp only [Bool.and_eq_true, beq_iff_eq]

/-- **الفكُّ يستردّ الجذرَ بين بدائله**. -/
theorem unfold_fold (r : List Nat) (p : Pattern) (h29 : ∀ x ∈ r, x < 29) (hw : wf r p = true) :
    r ∈ unfold (fold r p) p r.length :=
  (mem_unfold _ _ _ _).2 ⟨⟨rfl, h29⟩, hw, rfl⟩

/-- **وكلُّ ما يردّه الفكُّ يطوي إلى الصيغة نفسها**. -/
theorem fold_unfold (w : List Nat) (p : Pattern) (n : Nat) (r : List Nat) (h : r ∈ unfold w p n) :
    fold r p = w :=
  ((mem_unfold _ _ _ _).1 h).2.2

/-- **الليفُ على جردٍ من القوالب** (القالبُ مع عدد أصوله). -/
def fiber (w : List Nat) (P : List (Pattern × Nat)) : List (List Nat × Pattern) :=
  P.flatMap (fun pn => (unfold w pn.1 pn.2).map (fun r => (r, pn.1)))

/-- **لا بديلَ يضيع ولا دخيلَ يُزاد**: الليفُ هو كلُّ (جذرٍ، قالبٍ) يطوي إلى الصيغة. -/
theorem mem_fiber (w : List Nat) (P : List (Pattern × Nat)) (r : List Nat) (p : Pattern) :
    (r, p) ∈ fiber w P ↔
      ∃ n, (p, n) ∈ P ∧ (r.length = n ∧ ∀ x ∈ r, x < 29) ∧ wf r p = true ∧ fold r p = w := by
  unfold fiber
  rw [List.mem_flatMap]
  constructor
  · rintro ⟨⟨p', n⟩, hP, hm⟩
    rw [List.mem_map] at hm
    obtain ⟨r', hr', e⟩ := hm
    simp only [Prod.mk.injEq] at e
    obtain ⟨e1, e2⟩ := e
    subst e1; subst e2
    exact ⟨n, hP, (mem_unfold _ _ _ _).1 hr'⟩
  · rintro ⟨n, hP, h⟩
    exact ⟨(p, n), hP, List.mem_map.2 ⟨r, (mem_unfold _ _ _ _).2 h, rfl⟩⟩

/-- قالبُ الأجوف فَعَلَ: الأصلُ الثاني واوٌ أو ياءٌ (28، 11) يظهر ألفًا ساكنة (الخانة 11). -/
def hollow : Pattern := [.rad 0 0, .weak 1 [28, 11] 11, .rad 2 0]

/-- **«قَالَ» ليفُها بقالب الأجوف جذران بأعيانهما ولا ثالث**: قول [7,28,13] وقيل [7,11,13]
(ق=7، و=28، ي=11، ل=13 بترتيب SLGE؛ قَ=28، اْ=11، لَ=52). -/
theorem qaala_two_roots (r : List Nat) :
    r ∈ unfold [28, 11, 52] hollow 3 ↔ r = [7, 28, 13] ∨ r = [7, 11, 13] := by
  rw [mem_unfold]
  constructor
  · rintro ⟨⟨hl, _⟩, hw, hf⟩
    match r, hl with
    | [a, b, c], _ =>
      simp [fold, hollow, emit] at hf
      simp [wf, hollow, slotOk] at hw
      simp only [List.cons.injEq, and_true]
      omega
  · rintro (rfl | rfl) <;> decide

theorem getD_lt29 : ∀ (r : List Nat) (i : Nat), (∀ x ∈ r, x < 29) → r.getD i 0 < 29 := by
  intro r
  induction r with
  | nil => intro i _; simp
  | cons x r ih =>
    intro i h
    cases i with
    | zero => simpa using h x (List.mem_cons_self)
    | succ i => simpa using ih i (fun y hy => h y (List.mem_cons_of_mem x hy))

/-- **المطويُّ خاناتٌ من الـ116**. -/
theorem fold_lt (r : List Nat) (p : Pattern) (h29 : ∀ x ∈ r, x < 29) (hw : wf r p = true) :
    ∀ a ∈ fold r p, a < 116 := by
  intro a ha
  unfold fold at ha
  rw [List.mem_flatMap] at ha
  obtain ⟨s, hs, ha⟩ := ha
  have hs' : slotOk r s = true := (List.all_eq_true.1 hw) s hs
  cases s with
  | fixed b => simp [emit] at ha; simp [slotOk] at hs'; omega
  | rad i st =>
    simp only [emit, List.mem_singleton] at ha
    simp [slotOk] at hs'
    have := getD_lt29 r i h29
    omega
  | weak i S b => simp [emit] at ha; simp [slotOk] at hs'; omega
  | drop i S => simp [emit] at ha

/-- **القوانينُ الأربعة على كلّ مطويّ**: الدالّةُ نفسُها، لكلّ قناع. -/
theorem four_laws_fold (cf : Nat → Nat → Bool) (r : List Nat) (p : Pattern) (h29 : ∀ x ∈ r, x < 29)
    (hw : wf r p = true) (hl : runC cf 0 (fold r p) ≠ 96) (pre suf : List Nat) (hps : fold r p = pre ++ suf) :
    runT 0 pre = phiR (runC cf 0 pre) ∧ runT 0 pre ≠ 9 :=
  four_laws cf (fold r p) (fun a ha => by have := fold_lt r p h29 hw a ha; omega) hl pre suf hps

/-! ## فكُّ الرسم: العدُّ على الآلة يساوي الاستيفاء -/

/-- المفكوكاتُ: جداءُ بدائل الحروف. -/
def expand : List (List (List Nat)) → List (List Nat)
  | [] => [[]]
  | A :: rest => A.flatMap (fun u => (expand rest).map (fun v => u ++ v))

/-- العدُّ الخلفيّ من الحالة q. -/
def bwd (fin : Nat → Bool) (cf : Nat → Nat → Bool) : List (List (List Nat)) → Nat → Nat
  | [], q => if fin q then 1 else 0
  | A :: rest, q => (A.map (fun u => bwd fin cf rest (runC cf q u))).sum

theorem countP_flatMap' {α β : Type} (p : β → Bool) (f : α → List β) :
    ∀ l : List α, (l.flatMap f).countP p = (l.map (fun a => (f a).countP p)).sum := by
  intro l
  induction l with
  | nil => rfl
  | cons a l ih => simp [List.flatMap_cons, List.countP_append, ih]

/-- **الليفُ المعدود هو الليفُ المستوفى**: لكلّ بدائلَ ولكلّ حالةٍ ولكلّ قناعٍ ونهايات. -/
theorem bwd_exact (fin : Nat → Bool) (cf : Nat → Nat → Bool) :
    ∀ (alts : List (List (List Nat))) (q : Nat),
      bwd fin cf alts q = (expand alts).countP (fun w => fin (runC cf q w)) := by
  intro alts
  induction alts with
  | nil =>
    intro q
    simp only [bwd, expand]
    cases h : fin q <;> simp [runC, h]
  | cons A rest ih =>
    intro q
    simp only [bwd, expand, countP_flatMap', List.countP_map]
    congr 1
    apply List.map_congr_left
    intro u _
    rw [ih]
    congr 1
    funext v
    simp [Function.comp, runC_append]

end AwzanTayy

#print axioms AwzanTayy.mem_allRoots
#print axioms AwzanTayy.mem_unfold
#print axioms AwzanTayy.unfold_fold
#print axioms AwzanTayy.fold_unfold
#print axioms AwzanTayy.mem_fiber
#print axioms AwzanTayy.qaala_two_roots
#print axioms AwzanTayy.fold_lt
#print axioms AwzanTayy.four_laws_fold
#print axioms AwzanTayy.bwd_exact
