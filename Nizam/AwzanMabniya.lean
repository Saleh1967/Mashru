import SLGE.Law

/-!
# أوزانٌ مبنيّةٌ من المعرفة المحسوبة: شبكةٌ هي القانونُ بعينه

قولُ المالك في الجلسة (2027-01-01، 14:47 بتوقيت عمّان): «اوجد نموذج معرفي له اوزان مبنية على المعرفة المحسوبة والتنبوء بالمفهوم الناقص».
والتصميمُ قرارُ البنّاء.

**الفكرة.** لا تُتعلَّم الأوزانُ هنا؛ تُبنى من آلة المالك `SLGE.Law.δ`. الطبقةُ عتبيّةٌ على حالةٍ واحديّة (one-hot) من 97:
وزنُ الخليّة ‎a‎ من الحالة ‎q‎ إلى ‎q'‎ هو 1 إن كان ‎δ q a = q'‎ وإلّا 0، والعصبونُ ‎q'‎ يشتعل إن بلغ مجموعُه 1.
فكلُّ ما تفعله الشبكةُ على كلّ كلمةٍ هو ما يفعله القانون (`shabaka_hiya_qanun`)، بلا عيّنةٍ ولا تدريب.
ورأسُ النقص مبنيٌّ كذلك: الخلايا التي تُبقي الكلمةَ حيّةً بعد ما قُرئ منها (`tanabbu_iff`)، وهي ما يُتنبَّأ به للموضع الناقص.

**ما لا تقوله:** لا شيءَ هنا عن شبكةٍ مدرَّبة؛ والمبنيُّ طبقةُ الدالّ وحدها.
-/

namespace Nizam.AwzanMabniya
open SLGE.Law

/-- عددُ الحالات. -/
def N : Nat := 97

/-- الوزن: 1 إن نقلت الخليّةُ ‎a‎ الحالةَ ‎q‎ إلى ‎q'‎. -/
def W (a q q' : Nat) : Nat := if δ q a = q' then 1 else 0

/-- المتّجهُ الواحديّ للحالة ‎p‎. -/
def wahid (p : Nat) : Nat → Nat := fun i => if i = p then 1 else 0

/-- مجموعُ ما يدخل العصبونَ ‎q'‎ من الحالات السبع والتسعين. -/
def majmu (a : Nat) (h : Nat → Nat) (q' : Nat) : Nat :=
  ((List.range N).map (fun q => W a q q' * h q)).sum

/-- خطوةُ الطبقة العتبيّة. -/
def khatwa (a : Nat) (h : Nat → Nat) : Nat → Nat :=
  fun q' => if 1 ≤ majmu a h q' then 1 else 0

/-- تمريرُ الكلمة خليّةً خليّة. -/
def amam (h : Nat → Nat) (l : List Nat) : Nat → Nat := l.foldl (fun h a => khatwa a h) h

/-- القراءةُ الأخيرة: يُقبل الموقوفُ عليه إن اشتعل عصبونٌ حالتُه وقفٌ. -/
def qabul (h : Nat → Nat) : Bool := (List.range N).any (fun q => h q == 1 && Fwaqf q)

/-- رأسُ النقص: الخلايا التي لا تُميت الآلةَ بعد الحالة المشتعلة. -/
def tanabbu (h : Nat → Nat) : List Nat :=
  (List.range 116).filter (fun a => (List.range 96).any (fun q => khatwa a h q == 1))

theorem majmu_wahid_aux (f : Nat → Nat) (p : Nat) :
    ∀ n, ((List.range n).map (fun q => f q * (if q = p then 1 else 0))).sum = if p < n then f p else 0
  | 0 => by simp
  | n + 1 => by
    rw [List.range_succ, List.map_append, List.sum_append, majmu_wahid_aux f p n]
    by_cases h1 : p < n
    · have : n ≠ p := by omega
      simp [h1, this, show p < n + 1 by omega]
    · by_cases h2 : p = n
      · subst h2; simp
      · have : n ≠ p := fun e => h2 e.symm
        simp [h1, this, show ¬ p < n + 1 by omega]

theorem delta_lt (q a : Nat) : δ q a < 97 := by
  unfold δ; repeat (first | omega | split)

/-- الطبقةُ على الحالة ‎p‎ هي القانونُ: تُشعل ‎δ p a‎ وحدها. -/
theorem khatwa_wahid (a p : Nat) (hp : p < 97) : khatwa a (wahid p) = wahid (δ p a) := by
  funext q'
  have hN : p < N := hp
  have e := majmu_wahid_aux (fun q => W a q q') p N
  simp only [hN, ite_true] at e
  show (if 1 ≤ majmu a (wahid p) q' then 1 else 0) = _
  unfold majmu wahid
  rw [e]
  simp only [W]
  by_cases h : δ p a = q'
  · simp [h]
  · have : q' ≠ δ p a := fun e => h e.symm
    simp [h, this]

/-- لكلّ كلمةٍ ولكلّ حالةٍ دون 97: تمريرُها في الشبكة هو ‎run‎ القانون. -/
theorem amam_wahid (l : List Nat) : ∀ (p : Nat), p < 97 → amam (wahid p) l = wahid (run p l) := by
  induction l with
  | nil => intro p _; simp only [amam, List.foldl_nil, run]
  | cons a l ih =>
    intro p hp
    have h1 : amam (wahid p) (a :: l) = amam (khatwa a (wahid p)) l := by
      simp only [amam, List.foldl_cons]
    have h2 : run p (a :: l) = run (δ p a) l := by simp only [run]
    rw [h1, h2, khatwa_wahid a p hp]
    exact ih (δ p a) (delta_lt p a)

theorem qabul_wahid (q : Nat) (hq : q < 97) : qabul (wahid q) = Fwaqf q := by
  unfold qabul wahid
  cases hF : Fwaqf q
  · simp only [List.any_eq_false, List.mem_range]
    intro i _
    by_cases e : i = q
    · subst e; simp [hF]
    · simp [e]
  · simp only [List.any_eq_true, List.mem_range]
    exact ⟨q, (hq : q < N), by simp [hF]⟩

/-- **الجامعة:** حكمُ الشبكة المبنيّة على كلّ كلمةٍ هو حكمُ القانون موقوفًا عليها. -/
theorem shabaka_hiya_qanun (l : List Nat) : qabul (amam (wahid 0) l) = Fwaqf (run 0 l) := by
  rw [amam_wahid l 0 (by decide)]
  exact qabul_wahid _ (delta_lt_run l)
where
  delta_lt_run : ∀ (l : List Nat), run 0 l < 97 := fun l => by
    cases l with
    | nil => decide
    | cons a l => exact run_lt l (δ 0 a) (delta_lt 0 a)
  run_lt : ∀ (l : List Nat) (p : Nat), p < 97 → run p l < 97
    | [], _, hp => hp
    | a :: l, _, _ => run_lt l _ (delta_lt _ a)

/-- رأسُ النقص على الحالة ‎p‎: المتنبَّأُ به كلُّ خليّةٍ دون 116 لا تُميت الآلة. -/
theorem tanabbu_iff (p a : Nat) (hp : p < 97) : a ∈ tanabbu (wahid p) ↔ a < 116 ∧ δ p a ≠ 96 := by
  have hk : ∀ b, khatwa b (wahid p) = wahid (δ p b) := fun b => khatwa_wahid b p hp
  have hl := delta_lt p a
  simp only [tanabbu, List.mem_filter, List.mem_range, hk, wahid, List.any_eq_true]
  constructor
  · rintro ⟨h1, q, hq, h2⟩
    refine ⟨h1, ?_⟩
    by_cases e : q = δ p a
    · omega
    · simp [e] at h2
  · rintro ⟨h1, h2⟩
    exact ⟨h1, δ p a, by omega, by simp⟩

end Nizam.AwzanMabniya
