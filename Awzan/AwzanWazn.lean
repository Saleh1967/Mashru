/-!
# الوزنُ الموروث: كلُّ مرخَّصٍ له وزنٌ محدود، والأوزانُ في كلّ سياقٍ توزيعٌ تامّ (م٨)

تقديرُ ويتن–بِل المتداعي كما في `awzan.py` (`FiberedWB.wb`)، بأعدادٍ طبيعيّةٍ تامّة: لكلّ رمزٍ بسطٌ،
وللسياق مقامٌ مشترك. الدعمُ `S` هو المرخَّصُ وحدَه، فالممتنعُ لا وزنَ له بالبناء.

* `wbStep_total`: إن كان مجموعُ البسوط المقامَ في المستوى الأعمّ، بقي كذلك في الأدقّ.
* `wbStep_pos`: وما كان موجبًا بقي موجبًا.
* `wbChain_ok`: على أيّ سلسلةِ عدّاتٍ (أيّ مودَعٍ، أيّ سياق): التوزيعُ تامٌّ، وكلُّ مرخَّصٍ بسطُه موجب —
  فوزنُه ‎−log₂(بسط/مقام)‎ محدود. فلا «مهمل» بلا وزن: يأخذ كتلتَه من الأعمّ.

لا Mathlib؛ لا sorry؛ لا native_decide؛ لا axiom.
-/

set_option autoImplicit false

namespace AwzanWazn

variable {α : Type}

/-- توزيعٌ بأعدادٍ طبيعيّة: بسطٌ لكلّ رمز، ومقامٌ مشترك. -/
structure Dist (α : Type) where
  num : α → Nat
  den : Nat

def total (S : List α) (f : α → Nat) : Nat := (S.map f).sum

theorem total_add (S : List α) (f g : α → Nat) :
    total S (fun y => f y + g y) = total S f + total S g := by
  induction S with
  | nil => rfl
  | cons x xs ih =>
    simp only [total, List.map_cons, List.sum_cons] at *
    rw [ih]; omega

theorem total_mul_right (S : List α) (f : α → Nat) (k : Nat) :
    total S (fun y => f y * k) = total S f * k := by
  induction S with
  | nil => simp [total]
  | cons x xs ih =>
    simp only [total, List.map_cons, List.sum_cons] at *
    rw [ih, Nat.add_mul]

theorem total_mul_left (S : List α) (f : α → Nat) (k : Nat) :
    total S (fun y => k * f y) = k * total S f := by
  induction S with
  | nil => simp [total]
  | cons x xs ih =>
    simp only [total, List.map_cons, List.sum_cons] at *
    rw [ih, Nat.mul_add]

/-- مجموعٌ موجبٌ ⇒ في `S` رمزٌ عدُّه موجب. -/
theorem exists_pos_of_total_pos (S : List α) (f : α → Nat) (h : 0 < total S f) :
    ∃ y ∈ S, 0 < f y := by
  induction S with
  | nil => simp [total] at h
  | cons x xs ih =>
    simp only [total, List.map_cons, List.sum_cons] at h
    by_cases hx : 0 < f x
    · exact ⟨x, List.mem_cons_self, hx⟩
    · obtain ⟨y, hy, hpos⟩ := ih (by simp only [total]; omega)
      exact ⟨y, List.mem_cons_of_mem _ hy, hpos⟩

/-- خطوةُ ويتن–بِل: ‎(عدّ · مقام + t · بسطُ الأعمّ) / ((n + t) · مقام)‎. -/
def wbStep (S : List α) (cnt : α → Nat) (d : Dist α) : Dist α :=
  if total S cnt = 0 then d
  else ⟨fun y => cnt y * d.den + (S.filter fun z => 0 < cnt z).length * d.num y,
        (total S cnt + (S.filter fun z => 0 < cnt z).length) * d.den⟩

theorem wbStep_total (S : List α) (cnt : α → Nat) (d : Dist α) (h : total S d.num = d.den) :
    total S (wbStep S cnt d).num = (wbStep S cnt d).den := by
  unfold wbStep
  split
  · exact h
  · simp only
    rw [total_add, total_mul_right, total_mul_left, h, Nat.add_mul]

theorem wbStep_pos (S : List α) (cnt : α → Nat) (d : Dist α)
    (h : ∀ y ∈ S, 0 < d.num y) (hd : 0 < d.den) :
    (∀ y ∈ S, 0 < (wbStep S cnt d).num y) ∧ 0 < (wbStep S cnt d).den := by
  unfold wbStep
  split
  · exact ⟨h, hd⟩
  · rename_i hn
    obtain ⟨z, hz, hpos⟩ := exists_pos_of_total_pos S cnt (by omega)
    have ht : 0 < (S.filter fun z => 0 < cnt z).length :=
      List.length_pos_of_mem (List.mem_filter.2 ⟨hz, by simpa using hpos⟩)
    refine ⟨fun y hy => ?_, ?_⟩
    · have := Nat.mul_pos ht (h y hy)
      simp only
      omega
    · exact Nat.mul_pos (by omega) hd

/-- المنتظمُ على المرخَّص: بدايةُ التداعي. -/
def uniform (S : List α) : Dist α := ⟨fun _ => 1, S.length⟩

/-- التداعي: الأدقُّ أوّلًا في القائمة، والأعمُّ بعده، والمنتظمُ تحت الكلّ. -/
def wbChain (S : List α) : List (α → Nat) → Dist α
  | [] => uniform S
  | c :: cs => wbStep S c (wbChain S cs)

/-- **م٨**: لأيّ عدّاتٍ وأيّ سياق، الأوزانُ توزيعٌ تامٌّ على المرخَّص، وكلُّ مرخَّصٍ له وزنٌ محدود. -/
theorem wbChain_ok (S : List α) (hS : S ≠ []) (cs : List (α → Nat)) :
    total S (wbChain S cs).num = (wbChain S cs).den ∧
    (∀ y ∈ S, 0 < (wbChain S cs).num y) ∧ 0 < (wbChain S cs).den := by
  induction cs with
  | nil =>
    refine ⟨?_, fun _ _ => Nat.one_pos, List.length_pos_iff.2 hS⟩
    simp only [wbChain, uniform, total]
    induction S with
    | nil => rfl
    | cons x xs ih =>
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      cases xs with
      | nil => rfl
      | cons y ys => have := ih (by simp); omega
  | cons c cs ih =>
    obtain ⟨htot, hpos, hden⟩ := ih
    exact ⟨wbStep_total S c _ htot, wbStep_pos S c _ hpos hden⟩

end AwzanWazn

#print axioms AwzanWazn.wbStep_total
#print axioms AwzanWazn.wbStep_pos
#print axioms AwzanWazn.wbChain_ok
