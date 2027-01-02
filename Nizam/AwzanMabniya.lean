import SLGE.Law
import Dal.Makharij

/-!
# أوزانٌ مبنيّةٌ من المعرفة المحسوبة: شبكةٌ هي القانونُ بعينه

قولُ المالك في الجلسة (2027-01-01، 14:47 بتوقيت عمّان): «اوجد نموذج معرفي له اوزان مبنية على المعرفة المحسوبة والتنبوء بالمفهوم الناقص».
والتصميمُ قرارُ البنّاء.

**الفكرة.** لا تُتعلَّم الأوزانُ هنا؛ تُبنى من آلة المالك `SLGE.Law.δ`. الطبقةُ عتبيّةٌ على حالةٍ واحديّة (one-hot) من 97:
وزنُ الخليّة ‎a‎ من الحالة ‎q‎ إلى ‎q'‎ هو 1 إن كان ‎δ q a = q'‎ وإلّا 0، والعصبونُ ‎q'‎ يشتعل إن بلغ مجموعُه 1.
فكلُّ ما تفعله الشبكةُ على كلّ كلمةٍ هو ما يفعله القانون (`shabaka_hiya_qanun`)، بلا عيّنةٍ ولا تدريب.
ورأسُ النقص مبنيٌّ كذلك: الخلايا التي تُبقي الكلمةَ حيّةً بعد ما قُرئ منها (`tanabbu_iff`)، وهي ما يُتنبَّأ به للموضع الناقص.

وثمّ قولُه (23:01) «ابني … واعد بناء البرهان من lean سيبويه»، فزيد:
* **مخارجُ سيبويه:** مخرجُ الحامل في القانون (`grp`) هو مخرجُه في `Dal/Makharij.lean` (`grp_sibawayhi`)، والمستثنى ا ي و (`weak_sibawayhi`)،
  فالتجاورُ اتّحادُ المخرج عند سيبويه (`conflict_sibawayhi`). وليس التجاورُ بوّابةَ ‎δ‎ الوحيدةَ التي تقرأ الحامل: تقرؤه بوّابةُ الألف
  (‎a / 4 = 2‎)، وبوّابتا التضعيف (تقابلان الحاملَ بالحامل الذي قبله)، وبوّابةُ المدّ على الجدول `SLGE.maddOf` («وسيطٌ معلَن» في رأس
  `SLGE/Law.lean`)، وحواملُه ا و ي بعد الفتحة والضمّة والكسرة (`madd_sibawayhi`). فجدولُ المخارج في الأوزان جدولُ سيبويه، وجدولُ المدّ جدولٌ
  آخر. وقراءةُ «اعد بناء البرهان من lean سيبويه» هذا الوصلَ قراءةُ البنّاء.
* **أقصرُ إكمالٍ إلى الوقف:** `wasil k q` ⟺ إكمالٌ طولُه ‎k‎ فما دون يقف (`wasil_iff`)، و`ikmal` يبني واحدًا صحيحًا (`ikmal_sahih`، `ikmal_isSome`)،
  وأوّلُ ‎k‎ يبلغ فيه الوقفَ يعطي إكمالًا لا أقصرَ منه (`ikmal_aqsar`، `aqsar_ikmal`)؛ والجدولان `wasilJ`/`ikmalJ` هما الطبقاتُ نفسُها محسوبةً
  مرّةً واحدة (`wasilJ_eq`، `ikmalJ_eq`)، وبهما تحسب الأداة `naqis --awzan`.

**ما لا تقوله:** لا شيءَ هنا عن شبكةٍ مدرَّبة؛ والمبنيُّ طبقةُ الدالّ وحدها، وطبقةُ المفهوم في `Nizam/BitaqaNaqis.lean`.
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

/-- الحالةُ بعد أيّ خلايا من حالةٍ دون 97 دون 97. -/
theorem run_lt : ∀ (l : List Nat) (p : Nat), p < 97 → run p l < 97
  | [], _, hp => hp
  | a :: l, _, _ => run_lt l _ (delta_lt _ a)

/-- **الجامعة:** حكمُ الشبكة المبنيّة على كلّ كلمةٍ هو حكمُ القانون موقوفًا عليها. -/
theorem shabaka_hiya_qanun (l : List Nat) : qabul (amam (wahid 0) l) = Fwaqf (run 0 l) := by
  rw [amam_wahid l 0 (by decide)]
  exact qabul_wahid _ (run_lt l 0 (by decide))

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

/-! ## مخارجُ سيبويه في الأوزان

بوّابةُ التجاور (`conflict`) هي التي تقرأ مخرجَ الحامل (`grp`)، وهو مخرجُه في جدول سيبويه (ج4 ص431) كما أودعه المالك في `Dal/Makharij.lean`
(`Dal.makhraj`)، وحروفُ العلّة المستثناةُ هي ا ي و بعينها. وغيرُها من بوّابات ‎δ‎ يقرأ الحاملَ نفسَه بلا مخرج: بوّابةُ الألف (‎a / 4 = 2‎)،
وبوّابتا التضعيف (‎a / 4 = q - 6‎، ‎a / 4 = q - 38‎: الحاملُ هو الذي قبله)، وبوّابةُ المدّ (‎a / 4 = maddOf (q - 1)‎) على جدول `SLGE.maddOf`،
«وسيطٌ معلَن» في رأس `SLGE/Law.lean`؛ وحواملُه ا و ي (`madd_sibawayhi`). -/

/-- مخرجُ كلّ حاملٍ في القانون هو مخرجُه عند سيبويه. -/
theorem grp_sibawayhi : ∀ c : Fin 29, grp c.val = (Dal.makhraj c).1 := by decide

/-- المستثنى من التجاور حروفُ العلّة الثلاثة في جدول سيبويه: الألف والياء والواو. -/
theorem weak_sibawayhi : ∀ c : Fin 29, weak c.val = (Dal.harf c == 'ا' || Dal.harf c == 'ي' || Dal.harf c == 'و') := by decide

/-- **التجاور هو اتّحادُ المخرج عند سيبويه** بين حاملين مختلفين ليس أحدُهما حرفَ علّة. -/
theorem conflict_sibawayhi (k m : Fin 29) :
    conflict k.val m.val = ((Dal.makhraj k).1 == (Dal.makhraj m).1 && k.val != m.val && !weak k.val && !weak m.val) := by
  simp only [conflict, grp_sibawayhi k, grp_sibawayhi m]

/-- **حواملُ جدول المدّ** `SLGE.maddOf`: الألفُ بعد الفتحة، والواوُ بعد الضمّة، والياءُ بعد الكسرة، ولا غيرُها. -/
theorem madd_sibawayhi :
    Dal.harf ⟨SLGE.maddOf 0, by decide⟩ = 'ا' ∧ Dal.harf ⟨SLGE.maddOf 1, by decide⟩ = 'و' ∧
      Dal.harf ⟨SLGE.maddOf 2, by decide⟩ = 'ي' ∧ ∀ h, weak (SLGE.maddOf h) = true := by
  refine ⟨by decide, by decide, by decide, fun h => ?_⟩
  unfold SLGE.maddOf
  split
  · rfl
  · split <;> rfl

/-! ## أقصرُ إكمالٍ إلى الوقف (رأسُ النقص، الجزءُ الثاني)

`wasil k q`: من الحالة ‎q‎ يبلغ الوقفَ إكمالٌ طولُه ‎k‎ فما دون، خلاياه دون 116. وهو معرَّفٌ على ‎δ‎، وكلُّ طبقةٍ منه تبحث عن وزنٍ 1 إلى حالةٍ
يبلغ منها ما بقي الوقف (`wasil_awzan`). -/

def wasil : Nat → Nat → Bool
  | 0, q => Fwaqf q
  | k + 1, q => Fwaqf q || (List.range 116).any (fun a => wasil k (δ q a))

/-- **الطبقةُ على الأوزان:** يبلغ الوقفَ بـ‎k + 1‎ إن وقف، أو كان وزنٌ 1 بخليّةٍ دون 116 إلى حالةٍ يبلغ منها بـ‎k‎. -/
theorem wasil_awzan (k q : Nat) :
    wasil (k + 1) q = true ↔ Fwaqf q = true ∨ ∃ a < 116, ∃ q', W a q q' = 1 ∧ wasil k q' = true := by
  simp only [wasil, Bool.or_eq_true, List.any_eq_true, List.mem_range]
  constructor
  · rintro (h | ⟨a, ha, h⟩)
    · exact .inl h
    · exact .inr ⟨a, ha, δ q a, by simp [W], h⟩
  · rintro (h | ⟨a, ha, q', hw, h⟩)
    · exact .inl h
    · refine .inr ⟨a, ha, ?_⟩
      have : δ q a = q' := by unfold W at hw; split at hw <;> simp_all
      rw [this]; exact h

/-- إكمالٌ يُبنى من الطبقات نفسها: أوّلُ خليّةٍ تُبقي الوصولَ ممكنًا. -/
def ikmal : Nat → Nat → Option (List Nat)
  | 0, q => if Fwaqf q then some [] else none
  | k + 1, q =>
    if Fwaqf q then some []
    else match (List.range 116).find? (fun a => wasil k (δ q a)) with
      | some a => (ikmal k (δ q a)).map (a :: ·)
      | none => none

/-- **الطبقاتُ صادقةٌ وتامّة:** يبلغ ‎q‎ الوقفَ بإكمالٍ طولُه ‎k‎ فما دون إذا وفقط إذا كان `wasil k q`. -/
theorem wasil_iff : ∀ (k q : Nat), wasil k q = true ↔
    ∃ w : List Nat, w.length ≤ k ∧ (∀ a ∈ w, a < 116) ∧ Fwaqf (run q w) = true
  | 0, q => by
    constructor
    · intro h; exact ⟨[], by simp, by simp, by simpa [wasil, run] using h⟩
    · rintro ⟨w, hl, -, hf⟩
      have : w = [] := List.eq_nil_of_length_eq_zero (by omega)
      subst this; simpa [wasil, run] using hf
  | k + 1, q => by
    simp only [wasil, Bool.or_eq_true, List.any_eq_true, List.mem_range]
    constructor
    · rintro (h | ⟨a, ha, h⟩)
      · exact ⟨[], by simp, by simp, by simpa [run] using h⟩
      · obtain ⟨w, hl, hw, hf⟩ := (wasil_iff k (δ q a)).1 h
        refine ⟨a :: w, by simp; omega, ?_, by simpa [run] using hf⟩
        intro b hb
        rcases List.mem_cons.1 hb with rfl | hb
        · exact ha
        · exact hw b hb
    · rintro ⟨w, hl, hw, hf⟩
      cases w with
      | nil => exact Or.inl (by simpa [run] using hf)
      | cons a w =>
        refine Or.inr ⟨a, hw a (by simp), (wasil_iff k (δ q a)).2 ⟨w, ?_, ?_, ?_⟩⟩
        · simp at hl; omega
        · exact fun b hb => hw b (List.mem_cons_of_mem a hb)
        · simpa [run] using hf

/-- ما يُخرجه `ikmal` إكمالٌ حقيقيّ: طولُه ‎k‎ فما دون، وخلاياه دون 116، ويقف عليه القانون. -/
theorem ikmal_sahih : ∀ (k q : Nat) (w : List Nat), ikmal k q = some w →
    w.length ≤ k ∧ (∀ a ∈ w, a < 116) ∧ Fwaqf (run q w) = true
  | 0, q, w, h => by
    unfold ikmal at h
    split at h
    · rename_i hf; cases h; exact ⟨by simp, by simp, by simpa [run] using hf⟩
    · cases h
  | k + 1, q, w, h => by
    unfold ikmal at h
    split at h
    · rename_i hf; cases h; exact ⟨by simp, by simp, by simpa [run] using hf⟩
    · split at h
      · rename_i a hfind
        obtain ⟨v, hv, rfl⟩ := Option.map_eq_some_iff.1 h
        obtain ⟨hl, hw, hf⟩ := ikmal_sahih k (δ q a) v hv
        have ha : a < 116 := List.mem_range.1 (List.mem_of_find?_eq_some hfind)
        refine ⟨by simp; omega, ?_, by simpa [run] using hf⟩
        intro b hb
        rcases List.mem_cons.1 hb with rfl | hb
        · exact ha
        · exact hw b hb
      · cases h

/-- ولا يخطئ `ikmal` حيث يوجد إكمال: يُخرج إكمالًا إذا وفقط إذا كان `wasil k q`. -/
theorem ikmal_isSome : ∀ (k q : Nat), (ikmal k q).isSome = wasil k q
  | 0, q => by
    unfold ikmal wasil
    by_cases hf : Fwaqf q = true <;> simp [hf]
  | k + 1, q => by
    rw [ikmal, wasil]
    by_cases hf : Fwaqf q = true
    · simp [hf]
    · have hf' : Fwaqf q = false := by simpa using hf
      rw [hf']
      simp only [Bool.false_or, Bool.false_eq_true, ite_false]
      cases hfind : (List.range 116).find? (fun a => wasil k (δ q a)) with
      | some a =>
        have hw : wasil k (δ q a) = true :=
          @List.find?_some _ (fun a => wasil k (δ q a)) a (List.range 116) hfind
        have hmem : a ∈ List.range 116 := List.mem_of_find?_eq_some hfind
        rw [Option.isSome_map, ikmal_isSome k (δ q a), hw]
        exact (List.any_eq_true.2 ⟨a, hmem, hw⟩).symm
      | none =>
        rw [Option.isSome_none]
        symm
        apply List.any_eq_false.2
        intro a ha
        have := List.find?_eq_none.1 hfind a ha
        simpa using this

/-! ### الطبقاتُ جدولًا (للحساب): كلُّ طبقةٍ 97 قيمةً تُحسب من التي قبلها مرّةً واحدة -/

/-- جدولُ `wasil k` على الحالات السبع والتسعين. -/
def wasilJ : Nat → List Bool
  | 0 => (List.range 97).map Fwaqf
  | k + 1 =>
    let t := wasilJ k
    (List.range 97).map (fun q => Fwaqf q || (List.range 116).any (fun a => t.getD (δ q a) false))

theorem getD_range_map (f : Nat → Bool) (q : Nat) (hq : q < 97) : ((List.range 97).map f).getD q false = f q := by
  rw [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hq]; rfl

theorem any_tatabuq {l : List Nat} {f g : Nat → Bool} (h : ∀ a ∈ l, f a = g a) : l.any f = l.any g := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    simp only [List.any_cons]
    rw [h x (by simp), ih (fun a ha => h a (List.mem_cons_of_mem x ha))]

/-- **الجدولُ هو الطبقات:** لكلّ حالةٍ دون 97. -/
theorem wasilJ_eq : ∀ (k q : Nat), q < 97 → (wasilJ k).getD q false = wasil k q
  | 0, q, hq => by rw [wasilJ, getD_range_map _ q hq]; rfl
  | k + 1, q, hq => by
    rw [wasilJ, getD_range_map _ q hq, wasil]
    congr 1
    apply any_tatabuq
    intro a _
    exact wasilJ_eq k (δ q a) (delta_lt q a)

/-- الإكمالُ بالجدول. -/
def ikmalJ : Nat → Nat → Option (List Nat)
  | 0, q => if Fwaqf q then some [] else none
  | k + 1, q =>
    if Fwaqf q then some []
    else
      let t := wasilJ k
      match (List.range 116).find? (fun a => t.getD (δ q a) false) with
      | some a => (ikmalJ k (δ q a)).map (a :: ·)
      | none => none

/-- **الإكمالُ بالجدول هو `ikmal` بعينه** لكلّ حالةٍ دون 97. -/
theorem ikmalJ_eq : ∀ (k q : Nat), q < 97 → ikmalJ k q = ikmal k q
  | 0, q, _ => by rw [ikmalJ, ikmal]
  | k + 1, q, hq => by
    rw [ikmalJ, ikmal]
    simp only []
    have hf : (fun a => (wasilJ k).getD (δ q a) false) = (fun a => wasil k (δ q a)) :=
      funext fun a => wasilJ_eq k (δ q a) (delta_lt q a)
    rw [hf]
    split
    · rfl
    · split
      · rename_i a _
        rw [ikmalJ_eq k (δ q a) (delta_lt q a)]
      · rfl

/-- **الأقصر:** إن لم يبلغ الوقفَ إكمالٌ أقصرُ من ‎k‎ فما يُخرجه `ikmal k` طولُه ‎k‎ بعينه، ولا إكمالَ أقصر منه. -/
theorem ikmal_aqsar (k q : Nat) (w : List Nat) (h : ikmal k q = some w) (hj : ∀ j < k, wasil j q = false) :
    w.length = k ∧ ∀ v : List Nat, (∀ a ∈ v, a < 116) → Fwaqf (run q v) = true → k ≤ v.length := by
  obtain ⟨hl, hw, hf⟩ := ikmal_sahih k q w h
  have adna : ∀ v : List Nat, (∀ a ∈ v, a < 116) → Fwaqf (run q v) = true → k ≤ v.length := by
    intro v hv hfv
    apply Decidable.byContradiction
    intro hlt
    have := (wasil_iff v.length q).2 ⟨v, Nat.le_refl _, hv, hfv⟩
    rw [hj v.length (by omega)] at this
    exact absurd this (by decide)
  exact ⟨Nat.le_antisymm hl (adna w hw hf), adna⟩

/-- أوّلُ ‎k‎ من ‎i‎ فصاعدًا (بوقود ‎f‎) يبلغ فيه ‎q‎ الوقف، بالجدول. -/
def aqsarJ (q : Nat) : Nat → Nat → Option Nat
  | 0, _ => none
  | f + 1, i => if (wasilJ i).getD q false then some i else aqsarJ q f (i + 1)

theorem aqsarJ_sahih (q : Nat) (hq : q < 97) : ∀ (f i k : Nat), aqsarJ q f i = some k →
    i ≤ k ∧ wasil k q = true ∧ ∀ j, i ≤ j → j < k → wasil j q = false
  | 0, _, _, h => by simp [aqsarJ] at h
  | f + 1, i, k, h => by
    unfold aqsarJ at h
    by_cases hw : (wasilJ i).getD q false = true
    · simp only [hw, ite_true] at h
      cases h
      exact ⟨Nat.le_refl _, by rw [← wasilJ_eq _ q hq]; exact hw, fun j h1 h2 => absurd h2 (by omega)⟩
    · simp only [hw] at h
      obtain ⟨h1, h2, h3⟩ := aqsarJ_sahih q hq f (i + 1) k h
      refine ⟨by omega, h2, fun j hij hjk => ?_⟩
      by_cases e : j = i
      · subst e
        rw [← wasilJ_eq _ q hq]
        simpa using hw
      · exact h3 j (by omega) hjk

/-- **الأقصرُ محسوبًا:** ما يُخرجه `aqsarJ q n 0` ثمّ `ikmal` إكمالٌ لا أقصرَ منه. -/
theorem aqsar_ikmal (q n k : Nat) (hq : q < 97) (h : aqsarJ q n 0 = some k) (w : List Nat) (hi : ikmal k q = some w) :
    w.length = k ∧ ∀ v : List Nat, (∀ a ∈ v, a < 116) → Fwaqf (run q v) = true → k ≤ v.length := by
  obtain ⟨-, -, h3⟩ := aqsarJ_sahih q hq n 0 k h
  exact ikmal_aqsar k q w hi (fun j hj => h3 j (Nat.zero_le _) hj)

end Nizam.AwzanMabniya
