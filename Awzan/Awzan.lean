/-!
# الأوزانُ الليفيّةُ المرخَّصة — المقدّماتُ والمبرهناتُ العامّة

مصدرُ البنية (مقروءٌ في الجلسة، لا من الذاكرة):
* `sonaiso/nabt@fe954f9:formal/Nabt/Cell.lean` — الخانةُ ‎a = 4c + v‎ على ‎Fin 116‎.
* `Saleh1967/mashru@4bb47d0:A116/Cells.lean` — ‎29 × 4 = 116‎.
* `Saleh1967/mashru@4bb47d0:A116/Kraft.lean` — كرافت على شفرة هوفمان.

ما يُبنى هنا عامٌّ لكلّ قانونٍ حتميّ ولكلّ أوزان؛ وشهادةُ القانون الفعليّ في `AwzanQanun.lean`.
لا Mathlib؛ لا sorry؛ لا native_decide؛ لا axiom.
-/

set_option autoImplicit false

namespace Awzan

/-! ## م١ — البتّاتُ تُنفِّذ الإسقاطين: الحاملُ والحالة -/

/-- الحامل: قاعدةُ الحزمة. -/
def base (a : Nat) : Nat := a / 4
/-- الحالة: الليفُ فوق الحامل. -/
def fib (a : Nat) : Nat := a % 4
/-- الطيّ: حاملٌ وحالةٌ في خانةٍ واحدة. -/
def pack (c v : Nat) : Nat := 4 * c + v

theorem base_pack (c v : Nat) (hv : v < 4) : base (pack c v) = c := by
  unfold base pack; omega

theorem fib_pack (c v : Nat) (hv : v < 4) : fib (pack c v) = v := by
  unfold fib pack; omega

theorem pack_base_fib (a : Nat) : pack (base a) (fib a) = a := by
  unfold pack base fib; omega

theorem fib_lt (a : Nat) : fib a < 4 := by
  unfold fib; omega

/-- **البتّات**: على الخانات الـ116 كلّها، الحاملُ إزاحةُ بتّين والحالةُ قناعُ البتّين الأدنيين. -/
theorem bits_are_projections :
    ∀ a : Fin 116, base a.val = a.val >>> 2 ∧ fib a.val = a.val &&& 3 := by
  decide

/-- والطيُّ تقابلٌ بين ‎Fin 29 × Fin 4‎ والخانات. -/
theorem pack_lt (c v : Nat) (hc : c < 29) (hv : v < 4) : pack c v < 116 := by
  unfold pack; omega

/-! ## م٢ — القراءةُ مقطعٌ في الحزمة: كلُّ رفعٍ لقاعدة الحوامل في الألياف -/

/-- رفعُ حاملٍ واحد فوق رفوع ما بعده: أربعُ حالات. -/
def liftOne (c : Nat) (rest : List (List Nat)) : List (List Nat) :=
  rest.map (pack c 0 :: ·) ++ rest.map (pack c 1 :: ·) ++
    rest.map (pack c 2 :: ·) ++ rest.map (pack c 3 :: ·)

/-- المقاطع: كلُّ قراءةٍ قاعدتُها `cs`. -/
def lifts : List Nat → List (List Nat)
  | [] => [[]]
  | c :: cs => liftOne c (lifts cs)

/-- **العدد**: للقاعدة ذات ‎n‎ حاملًا ‎4ⁿ‎ مقطعًا — بتّان لكلّ حامل. -/
theorem lifts_length (cs : List Nat) : (lifts cs).length = 4 ^ cs.length := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp only [lifts, liftOne, List.length_append, List.length_map, ih, List.length_cons,
      Nat.pow_succ]
    omega

/-- **التمام والمنع**: المقطعُ ما كانت قاعدتُه `cs`، لا أكثر ولا أقلّ. -/
theorem mem_lifts_iff (cs : List Nat) (s : List Nat) : s ∈ lifts cs ↔ s.map base = cs := by
  induction cs generalizing s with
  | nil =>
    cases s with
    | nil => simp [lifts]
    | cons a t => simp [lifts]
  | cons c cs ih =>
    constructor
    · intro h
      simp only [lifts, liftOne, List.mem_append, List.mem_map] at h
      rcases h with ((⟨t, ht, rfl⟩ | ⟨t, ht, rfl⟩) | ⟨t, ht, rfl⟩) | ⟨t, ht, rfl⟩ <;>
        (simp only [List.map_cons, (ih t).1 ht]; congr 1; unfold base pack; omega)
    · intro h
      cases s with
      | nil => simp at h
      | cons a t =>
        simp only [List.map_cons, List.cons.injEq] at h
        obtain ⟨ha, ht⟩ := h
        have htm : t ∈ lifts cs := (ih t).2 ht
        have hrepr : a = pack c (fib a) := by rw [← ha]; exact (pack_base_fib a).symm
        have h4 := fib_lt a
        simp only [lifts, liftOne, List.mem_append, List.mem_map]
        rcases (by omega : fib a = 0 ∨ fib a = 1 ∨ fib a = 2 ∨ fib a = 3) with h0 | h1 | h2 | h3
        · exact Or.inl (Or.inl (Or.inl ⟨t, htm, by rw [hrepr, h0]⟩))
        · exact Or.inl (Or.inl (Or.inr ⟨t, htm, by rw [hrepr, h1]⟩))
        · exact Or.inl (Or.inr ⟨t, htm, by rw [hrepr, h2]⟩)
        · exact Or.inr ⟨t, htm, by rw [hrepr, h3]⟩

/-! ## م٣ — القانونُ آلةٌ حتميّة؛ والمرخَّصُ من المقاطع ما قبلته -/

/-- قانونٌ حتميّ: حالةُ بدء، وانتقال، ونهاياتٌ مقبولة. الموتُ حالةٌ ماصّةٌ غيرُ مقبولة. -/
structure Qanun where
  start : Nat
  step : Nat → Nat → Nat
  final : Nat → Bool

def Qanun.run (L : Qanun) : Nat → List Nat → Nat
  | q, [] => q
  | q, a :: as => L.run (L.step q a) as

def Qanun.accepts (L : Qanun) (s : List Nat) : Bool := L.final (L.run L.start s)

theorem Qanun.run_append (L : Qanun) (q : Nat) (u w : List Nat) :
    L.run q (u ++ w) = L.run (L.run q u) w := by
  induction u generalizing q with
  | nil => rfl
  | cons a u ih => exact ih (L.step q a)

/-- المقاطعُ المرخَّصة: فضاءُ المرشّحين الذي يحدّده القانونُ وحده. -/
def licensed (L : Qanun) (cs : List Nat) : List (List Nat) := (lifts cs).filter L.accepts

theorem mem_licensed (L : Qanun) (cs s : List Nat) :
    s ∈ licensed L cs ↔ s.map base = cs ∧ L.accepts s = true := by
  simp [licensed, List.mem_filter, mem_lifts_iff]

/-- **ميزانيّةُ القانون**: المرخَّصُ لا يزيد على ‎4ⁿ‎؛ فالقانونُ يحسم ‎2n − log₂|S|‎ بتًّا. -/
theorem licensed_le (L : Qanun) (cs : List Nat) : (licensed L cs).length ≤ 4 ^ cs.length := by
  have h := List.length_filter_le L.accepts (lifts cs)
  rw [lifts_length] at h
  exact h

/-! ## م٤ — الأوزانُ ترتّب ولا ترخّص، لأيّ أوزانٍ كانت -/

/-- أخفُّ عنصرٍ وزنًا؛ وعند التساوي الأسبق. -/
def argminBy (w : List Nat → Nat) : List (List Nat) → Option (List Nat)
  | [] => none
  | s :: rest =>
    match argminBy w rest with
    | none => some s
    | some t => if w t < w s then some t else some s

/-- القائمةُ غيرُ الفارغة لها أخفُّ عنصرٍ دائمًا. -/
theorem argminBy_cons_some (w : List Nat → Nat) (s : List Nat) (rest : List (List Nat)) :
    ∃ t, argminBy w (s :: rest) = some t := by
  simp only [argminBy]
  cases argminBy w rest with
  | none => exact ⟨s, rfl⟩
  | some t => by_cases h : w t < w s <;> simp [h]

theorem argminBy_spec (w : List Nat → Nat) :
    ∀ (l : List (List Nat)) (s : List Nat), argminBy w l = some s →
      s ∈ l ∧ ∀ t ∈ l, w s ≤ w t := by
  intro l
  induction l with
  | nil => intro s h; simp [argminBy] at h
  | cons x rest ih =>
    intro s h
    simp only [argminBy] at h
    cases hr : argminBy w rest with
    | none =>
      rw [hr] at h
      cases h
      have hnil : rest = [] := by
        cases rest with
        | nil => rfl
        | cons y ys =>
          obtain ⟨t, ht⟩ := argminBy_cons_some w y ys
          rw [ht] at hr
          cases hr
      subst hnil
      simp
    | some t =>
      rw [hr] at h
      obtain ⟨htm, htle⟩ := ih t hr
      by_cases hlt : w t < w x
      · simp only [hlt, ite_true, Option.some.injEq] at h
        subst h
        refine ⟨List.mem_cons_of_mem _ htm, ?_⟩
        intro u hu
        rcases List.mem_cons.mp hu with rfl | hu
        · omega
        · exact htle u hu
      · simp only [hlt, ite_false, Option.some.injEq] at h
        subst h
        refine ⟨List.mem_cons_self, ?_⟩
        intro u hu
        rcases List.mem_cons.mp hu with rfl | hu
        · exact Nat.le_refl _
        · have := htle u hu; omega

theorem argminBy_isSome (w : List Nat → Nat) (l : List (List Nat)) :
    (argminBy w l).isSome = true ↔ l ≠ [] := by
  cases l with
  | nil => simp [argminBy]
  | cons x rest =>
    obtain ⟨t, ht⟩ := argminBy_cons_some w x rest
    simp [ht]

/-- القراءة: أخفُّ مقطعٍ مرخَّص. -/
def read (L : Qanun) (w : List Nat → Nat) (cs : List Nat) : Option (List Nat) :=
  argminBy w (licensed L cs)

/-- **السلامة**: ما تخرجه الأوزانُ قاعدتُه المعطاة ومرخَّصٌ — فالأوزانُ لا تغيّر الحروف ولا ترخّص. -/
theorem read_sound (L : Qanun) (w : List Nat → Nat) (cs s : List Nat)
    (h : read L w cs = some s) : s.map base = cs ∧ L.accepts s = true :=
  (mem_licensed L cs s).1 (argminBy_spec w _ s h).1

/-- **الأمثليّة**: لا مقطعَ مرخَّصًا أخفُّ منه. -/
theorem read_optimal (L : Qanun) (w : List Nat → Nat) (cs s : List Nat)
    (h : read L w cs = some s) :
    ∀ t, t.map base = cs → L.accepts t = true → w s ≤ w t := by
  intro t ht ha
  exact (argminBy_spec w _ s h).2 t ((mem_licensed L cs t).2 ⟨ht, ha⟩)

/-- **وجودُ القراءة لا يتعلّق بالأوزان**: يوجد جوابٌ ⟺ يوجد مقطعٌ مرخَّص. -/
theorem read_isSome_iff (L : Qanun) (w : List Nat → Nat) (cs : List Nat) :
    (read L w cs).isSome = true ↔ ∃ s, s.map base = cs ∧ L.accepts s = true := by
  unfold read
  rw [argminBy_isSome]
  constructor
  · intro hne
    obtain ⟨s, hs⟩ := List.exists_mem_of_ne_nil _ hne
    exact ⟨s, (mem_licensed L cs s).1 hs⟩
  · rintro ⟨s, hs⟩ hnil
    have := (mem_licensed L cs s).2 hs
    rw [hnil] at this
    simp at this

/-! ## م٥ — كرافت ليفيًّا: صلاحُ شفرة الخانة موروثٌ من القاعدة والألياف -/

theorem sum_map_mul_right {α : Type} (l : List α) (f : α → Nat) (k : Nat) :
    (l.map fun x => f x * k).sum = (l.map f).sum * k := by
  induction l with
  | nil => simp
  | cons x xs ih => simp [List.sum_cons, ih, Nat.add_mul]

theorem sum_map_mul_left {α : Type} (l : List α) (f : α → Nat) (k : Nat) :
    (l.map fun x => k * f x).sum = k * (l.map f).sum := by
  induction l with
  | nil => simp
  | cons x xs ih => simp [List.sum_cons, ih, Nat.mul_add]

theorem sum_map_le {α : Type} (l : List α) (f g : α → Nat) (h : ∀ x ∈ l, f x ≤ g x) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have h1 := h x (List.mem_cons_self)
    have h2 := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    omega

theorem sum_map_congr {α : Type} (l : List α) (f g : α → Nat) (h : ∀ x ∈ l, f x = g x) :
    (l.map f).sum = (l.map g).sum := by
  rw [List.map_congr_left h]

/-- جزءُ الأُسّ: ‎2^((K+J) − (lb+lf)) = 2^(K−lb) · 2^(J−lf)‎ حين ‎lb ≤ K‎ و‎lf ≤ J‎. -/
theorem pow_split (K J lb lf : Nat) (hb : lb ≤ K) (hf : lf ≤ J) :
    2 ^ ((K + J) - (lb + lf)) = 2 ^ (K - lb) * 2 ^ (J - lf) := by
  rw [← Nat.pow_add]
  congr 1
  omega

/-- **كرافت الليفيّ**: إن صلحت شفرةُ القاعدة (‎Σ 2^(K−ℓ_b) ≤ 2^K‎) وصلحت شفرةُ كلّ ليف
(‎Σ 2^(J−ℓ_v) ≤ 2^J‎)، صلحت شفرةُ الخانة ذات الطول ‎ℓ_b + ℓ_v‎. -/
theorem fibered_kraft {β γ : Type} (K J : Nat) (B : List β) (F : β → List γ)
    (lb : β → Nat) (lf : β → γ → Nat)
    (hlb : ∀ b ∈ B, lb b ≤ K) (hlf : ∀ b ∈ B, ∀ x ∈ F b, lf b x ≤ J)
    (hB : (B.map fun b => 2 ^ (K - lb b)).sum ≤ 2 ^ K)
    (hF : ∀ b ∈ B, ((F b).map fun x => 2 ^ (J - lf b x)).sum ≤ 2 ^ J) :
    (B.map fun b => ((F b).map fun x => 2 ^ ((K + J) - (lb b + lf b x))).sum).sum
      ≤ 2 ^ (K + J) := by
  have step1 : ∀ b ∈ B,
      ((F b).map fun x => 2 ^ ((K + J) - (lb b + lf b x))).sum
        = 2 ^ (K - lb b) * ((F b).map fun x => 2 ^ (J - lf b x)).sum := by
    intro b hb
    rw [← sum_map_mul_left]
    apply sum_map_congr
    intro x hx
    exact pow_split K J (lb b) (lf b x) (hlb b hb) (hlf b hb x hx)
  rw [sum_map_congr B _ _ step1]
  have step2 : (B.map fun b => 2 ^ (K - lb b) * ((F b).map fun x => 2 ^ (J - lf b x)).sum).sum
      ≤ (B.map fun b => 2 ^ (K - lb b) * 2 ^ J).sum := by
    apply sum_map_le
    intro b hb
    exact Nat.mul_le_mul_left _ (hF b hb)
  have step3 : (B.map fun b => 2 ^ (K - lb b) * 2 ^ J).sum = (B.map fun b => 2 ^ (K - lb b)).sum * 2 ^ J :=
    sum_map_mul_right B (fun b => 2 ^ (K - lb b)) (2 ^ J)
  have step4 : (B.map fun b => 2 ^ (K - lb b)).sum * 2 ^ J ≤ 2 ^ K * 2 ^ J :=
    Nat.mul_le_mul_right _ hB
  rw [Nat.pow_add]
  omega

/-- **والتمامُ موروثٌ كذلك**: شفرتان تامّتان (بالتساوي) تُخرجان شفرةَ خانةٍ تامّة. -/
theorem fibered_kraft_eq {β γ : Type} (K J : Nat) (B : List β) (F : β → List γ)
    (lb : β → Nat) (lf : β → γ → Nat)
    (hlb : ∀ b ∈ B, lb b ≤ K) (hlf : ∀ b ∈ B, ∀ x ∈ F b, lf b x ≤ J)
    (hB : (B.map fun b => 2 ^ (K - lb b)).sum = 2 ^ K)
    (hF : ∀ b ∈ B, ((F b).map fun x => 2 ^ (J - lf b x)).sum = 2 ^ J) :
    (B.map fun b => ((F b).map fun x => 2 ^ ((K + J) - (lb b + lf b x))).sum).sum
      = 2 ^ (K + J) := by
  have step1 : ∀ b ∈ B,
      ((F b).map fun x => 2 ^ ((K + J) - (lb b + lf b x))).sum = 2 ^ (K - lb b) * 2 ^ J := by
    intro b hb
    rw [← hF b hb, ← sum_map_mul_left]
    apply sum_map_congr
    intro x hx
    exact pow_split K J (lb b) (lf b x) (hlb b hb) (hlf b hb x hx)
  rw [sum_map_congr B _ _ step1, sum_map_mul_right, hB, Nat.pow_add]

/-! ## م٦ — طولُ الوصف يتجزّأ على الحزمة: قاعدةٌ ثمّ ليف -/

/-- طولُ خانةٍ في سياق: طولُ حاملها ثمّ طولُ حالتها فوقه. -/
def cellLen (lb : Nat → Nat) (lf : Nat → Nat → Nat) (a : Nat) : Nat :=
  lb (base a) + lf (base a) (fib a)

/-- **التجزّؤ**: طولُ القراءة = بتّاتُ الحروف + بتّاتُ الحركات، فكلُّ بتٍّ منسوبٌ إلى طبقته. -/
theorem total_split (lb : Nat → Nat) (lf : Nat → Nat → Nat) (s : List Nat) :
    (s.map (cellLen lb lf)).sum
      = (s.map fun a => lb (base a)).sum + (s.map fun a => lf (base a) (fib a)).sum := by
  induction s with
  | nil => simp
  | cons a s ih =>
    simp only [List.map_cons, List.sum_cons, ih, cellLen]
    omega

end Awzan

#print axioms Awzan.bits_are_projections
#print axioms Awzan.lifts_length
#print axioms Awzan.mem_lifts_iff
#print axioms Awzan.licensed_le
#print axioms Awzan.read_sound
#print axioms Awzan.read_optimal
#print axioms Awzan.read_isSome_iff
#print axioms Awzan.fibered_kraft
#print axioms Awzan.fibered_kraft_eq
#print axioms Awzan.total_split
