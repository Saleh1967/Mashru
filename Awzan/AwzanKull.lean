/-
  AwzanKull.lean — كلُّ لفظٍ مكتوب، مهما كان: الاستقراءُ التامّ من نقاط يونيكود إلى المقاطع (`PREREG_v18.md`).

  **المرآة**: قارئُ المكتوب في بايثون منسوخٌ هنا نصًّا بنصّ.

  * `units` و`alts` مرآةُ `rabt116.py`.
  * و`letterAlts` مرآةُ `ighlaq.letter_alts`.
  * ويطابقهما `kull.py` على كلّ كلمات المودَعات الخمسة، وعلى كلّ حرفٍ وعلامةٍ وموضع.

  **ما يُبرهن لكلّ متتاليةٍ منتهيةٍ من نقاط يونيكود، بأيّ طول:**

  * `radd_iff`: لا تُردّ إلّا بسببٍ مسمّى يعرّفه `radd` تعريفًا مستقلًّا، وكلُّ سببٍ مسمّى يردّها.
    والأسباب: رمزٌ ليس حرفًا ولا علامة، أو فراغ، أو علامةٌ قبل كلّ حرف، أو حرفٌ خارج الأبجديّة، أو ألفٌ خنجريّةٌ على غير آ.
  * `alts_salim`: وإن قُرئت فلكلّ موضعٍ بديلٌ على الأقلّ، وكلُّ خانةٍ دون 116.
  * `kull_lafz`: والعدُّ خطوةً خطوةً يساوي عددَ القراءات المرخّصة بالاستيفاء (`bwd_exact`).
    وكلُّ قراءةٍ مرخّصةٍ كلُّ بادئةٍ منها في حال مقطعٍ صحيح (`four_laws`).

  **ولا يُبرهن أنّ كلَّ لفظٍ عربيٍّ تُرخّصه قراءة**: هذا يُقاس على المودَعات (م17).
-/
import Awzan.AwzanTayy

set_option autoImplicit false
set_option maxRecDepth 100000

namespace AwzanKull

open AwzanQanun AwzanQawanin AwzanTayy

/-! ## المكتوب -/

def TATWEEL : Nat := 0x640
def DAG : Nat := 0x670
def SUK : Nat := 0x652
def SHD : Nat := 0x651
def WASLA : Nat := 0x671
def MADDA : Nat := 0x622

/-- حرفٌ يقبله `units`: من ء إلى ي، وألفُ الوصل. وما ليس في الأبجديّة منها يُردّ في `letterAlts`. -/
def isHarf (c : Nat) : Bool := (decide (0x621 ≤ c) && decide (c ≤ 0x64A)) || c == WASLA

def vow (c : Nat) : Option Nat :=
  if c = 0x64E then some 0 else if c = 0x64F then some 1 else if c = 0x650 then some 2 else none

def tan (c : Nat) : Option Nat :=
  if c = 0x64B then some 0 else if c = 0x64C then some 1 else if c = 0x64D then some 2 else none

def isAlama (c : Nat) : Bool := (vow c).isSome || (tan c).isSome || c == SUK || c == SHD || c == DAG

/-- حروفُ `CAR` بترتيب حواملها من 0 إلى 28. -/
def CARt : List Nat :=
  [0x627, 0x628, 0x62A, 0x62B, 0x62C, 0x62D, 0x62E, 0x62F, 0x630, 0x631, 0x632, 0x633, 0x634, 0x635, 0x636,
   0x637, 0x638, 0x639, 0x63A, 0x641, 0x642, 0x643, 0x644, 0x645, 0x646, 0x647, 0x648, 0x64A, 0x621]

/-- الأبجديّة: حروفُ `CAR`، وأإآؤئ، والتاءُ المربوطة، والألفُ المقصورة، وألفُ الوصل. -/
def alphabet : List Nat := CARt ++ [0x623, 0x625, 0x622, 0x624, 0x626, 0x629, 0x649, WASLA]

def idxOf : List Nat → Nat → Option Nat
  | [], _ => none
  | x :: xs, c => if x = c then some 0 else (idxOf xs c).map (· + 1)

/-- `LET`: حاملُ الحرف. -/
def letCar (c : Nat) : Option Nat :=
  if c = 0x623 ∨ c = 0x625 ∨ c = 0x622 ∨ c = 0x624 ∨ c = 0x626 then some 28
  else if c = 0x629 then some 2
  else if c = 0x649 then some 0
  else if c = WASLA then some 0
  else idxOf CARt c

/-- بدائلُ الحرف في الطبقة الأولى (`letter_alts` قبل `tier >= 2`). -/
def baseOf (ch : Nat) (i0 : Bool) : Option (List (List Nat)) :=
  if (ch = 0x627 ∨ ch = WASLA) ∧ i0 = true then some [[112], [113], [114]]
  else if ch = 0x625 then some [[114]]
  else if ch = 0x623 ∨ ch = 0x624 ∨ ch = 0x626 ∨ ch = 0x621 then some [[112], [113], [114], [115]]
  else if ch = 0x649 then some [[0], [1], [2], [3], [108], [109], [110], [111]]
  else if ch = 0x629 then some [[8], [9], [10], [11]]
  else match letCar ch with
    | some c => some [[4 * c], [4 * c + 1], [4 * c + 2], [4 * c + 3]]
    | none => none

/-- زياداتُ الطبقة الثانية: الشدّةُ المطويّة، والتنوينُ المطويّ، والألفُ الفارقة، واللامُ الشمسيّة. -/
def tier2 (t : List Nat) (i ch : Nat) (base : List (List Nat)) : List (List Nat) :=
  let car := (base.headD []).headD 0 / 4
  let b1 := if !([0x627, WASLA, 0x622, 0x649].contains ch) && car != 0 && car != 28 then
      base ++ [[4 * car + 3, 4 * car], [4 * car + 3, 4 * car + 1], [4 * car + 3, 4 * car + 2]] else base
  let last := i + 1 == t.length
  let b2 := if last && !([0x627, 0x649].contains ch) then
      b1 ++ (b1.filter (fun u => decide (u.getLastD 0 % 4 < 3))).map (· ++ [99]) else b1
  let b3 := if last && ch == 0x627 && decide (0 < i) then b2 ++ [[], [99]] else b2
  if ch == 0x644 && i == 1 && [0x627, WASLA].contains (t.headD 0) then b3 ++ [[]] else b3

/-- **`letter_alts`**. -/
def letterAlts (t : List Nat) (i tier : Nat) : Option (List (List Nat)) :=
  if t.getD i 0 = MADDA then some [[112, 3]]
  else (baseOf (t.getD i 0) (i == 0)).map (fun base => if 2 ≤ tier then tier2 t i (t.getD i 0) base else base)

/-! ## الوحدات والبدائل (`rabt116.units`، `rabt116.alts`) -/

def unitsAux : List Nat → List (Nat × List Nat) → Option (List (Nat × List Nat))
  | [], acc => if acc = [] then none else some (acc.reverse.map (fun u => (u.1, u.2.reverse)))
  | c :: cs, acc =>
    if isHarf c then unitsAux cs ((c, []) :: acc)
    else if isAlama c then
      (match acc with
        | [] => none
        | (h, ms) :: rest => unitsAux cs ((h, c :: ms) :: rest))
    else none

def units (t : List Nat) : Option (List (Nat × List Nat)) := unitsAux (t.filter (· != TATWEEL)) []

def insertU (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x < y then x :: y :: ys else if x = y then y :: ys else y :: insertU x ys

def sortU (l : List Nat) : List Nat := l.foldr insertU []

/-- حواملُ الحرف بالطبقة الأولى. -/
def carriers (rasm : List Nat) (i : Nat) : List Nat :=
  match letterAlts rasm i 1 with
  | none => []
  | some base => sortU (base.filterMap (fun o => o.head?.map (· / 4)))

def NUN : Nat := 4 * 24 + 3

/-- بدائلُ علاماتٍ ms على حاملٍ c. -/
def markOpts (ms : List Nat) (c : Nat) : List (List Nat) :=
  if ms.filterMap tan ≠ [] ∧ ms.contains SHD then [[4 * c + 3, 4 * c + (ms.filterMap tan).headD 0, NUN]]
  else if ms.filterMap tan ≠ [] then [[4 * c + (ms.filterMap tan).headD 0, NUN]]
  else if ms.contains SHD then
    (if ms.filterMap vow = [] then [0, 1, 2] else ms.filterMap vow).map (fun x => [4 * c + 3, 4 * c + x])
  else if ms.contains SUK then [[4 * c + 3]]
  else if ms.filterMap vow ≠ [] then [[4 * c + (ms.filterMap vow).headD 0]]
  else []

def mOpts (rasm : List Nat) (i : Nat) (ms : List Nat) : List (List Nat) := (carriers rasm i).flatMap (markOpts ms)

/-- بدائلُ وحدةٍ واحدة. -/
def alts1 (rasm : List Nat) (i : Nat) (u : Nat × List Nat) : Option (List (List Nat)) :=
  if u.2 = [] ∨ u.1 = MADDA then letterAlts rasm i 2
  else if u.2.contains DAG then none
  else if mOpts rasm i u.2 = [] then none
  else some (mOpts rasm i u.2)

def altsAux (rasm : List Nat) : Nat → List (Nat × List Nat) → Option (List (List (List Nat)))
  | _, [] => some []
  | i, u :: us =>
    match alts1 rasm i u, altsAux rasm (i + 1) us with
    | some a, some r => some (a :: r)
    | _, _ => none

/-- **`alts`**: ليفُ اللفظ المكتوب، أو لا شيء. -/
def alts (t : List Nat) : Option (List (List (List Nat))) :=
  match units t with
  | none => none
  | some U => altsAux (U.map (·.1)) 0 U

/-! ## أسبابُ الردّ: تعريفٌ مستقلّ عن `alts` -/

inductive Radd
  | ghayrMaktub (c : Nat)
  | farigh
  | alamaAwwal
  | harfKharij (c : Nat)
  | khanjariyya (c : Nat)
deriving DecidableEq, Repr

def raddMaktub (t : List Nat) : Option Radd :=
  match t.find? (fun c => !isHarf c && !isAlama c) with
  | some c => some (.ghayrMaktub c)
  | none =>
    match t with
    | [] => some .farigh
    | c :: _ => if isAlama c then some .alamaAwwal else none

def raddU : List (Nat × List Nat) → Option Radd
  | [] => none
  | u :: us =>
    if !(alphabet.contains u.1) then some (.harfKharij u.1)
    else if u.1 != MADDA && u.2.contains DAG then some (.khanjariyya u.1)
    else raddU us

/-- **سببُ الردّ**: أوّلُ ما في المكتوب، ثمّ أوّلُ وحدةٍ بحرفٍ خارج الأبجديّة أو بألفٍ خنجريّة. -/
def radd (t : List Nat) : Option Radd :=
  match raddMaktub (t.filter (· != TATWEEL)) with
  | some r => some r
  | none =>
    match units t with
    | none => none
    | some U => raddU U

/-- ليفُ اللفظ بترتيب SLGE، وهو ما تقرؤه آلةُ القانون. -/
def slge (F : List (List (List Nat))) : List (List (List Nat)) := F.map (·.map (·.map toSlge))

/-- القراءةُ المرخّصة: تختم بالوقف في آلة القانون. -/
def murakhkhas (w : List Nat) : Bool := finalWaqf (runC conflict 0 w)


/-! ## أ. الردُّ بسببٍ مسمّى (`radd_iff`) -/

theorem harf_not_alama (c : Nat) (h : isHarf c = true) : isAlama c = false := by
  unfold isHarf at h
  unfold isAlama vow tan SUK SHD DAG
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, WASLA] at h
  rcases h with ⟨h1, h2⟩ | h
  · repeat' split
    all_goals simp_all <;> omega
  · subst h; decide

def bad (c : Nat) : Bool := !isHarf c && !isAlama c

/-- مع مكدسٍ غيرِ فارغ لا يردّ `unitsAux` إلّا رمزٌ ليس حرفًا ولا علامة. -/
theorem unitsAux_cons_none (s : List Nat) : ∀ (acc : List (Nat × List Nat)), acc ≠ [] →
    (unitsAux s acc = none ↔ ∃ c ∈ s, bad c = true) := by
  induction s with
  | nil => intro acc h; simp [unitsAux, h]
  | cons c cs ih =>
    intro acc hacc
    by_cases hh : isHarf c = true
    · have : bad c = false := by simp [bad, hh]
      simp only [unitsAux, hh, ite_true]
      rw [ih _ (by simp)]
      constructor
      · rintro ⟨x, hx, hb⟩; exact ⟨x, List.mem_cons_of_mem _ hx, hb⟩
      · rintro ⟨x, hx, hb⟩
        rcases List.mem_cons.mp hx with e | e
        · subst e; simp_all
        · exact ⟨x, e, hb⟩
    · by_cases ha : isAlama c = true
      · have : bad c = false := by simp [bad, ha]
        obtain ⟨⟨h, ms⟩, rest, rfl⟩ : ∃ x r, acc = x :: r := by
          cases acc with
          | nil => exact absurd rfl hacc
          | cons x r => exact ⟨x, r, rfl⟩
        simp only [unitsAux, hh, ha, ite_true]
        simp only [Bool.false_eq_true, ite_false]
        rw [ih _ (by simp)]
        constructor
        · rintro ⟨x, hx, hb⟩; exact ⟨x, List.mem_cons_of_mem _ hx, hb⟩
        · rintro ⟨x, hx, hb⟩
          rcases List.mem_cons.mp hx with e | e
          · subst e; simp_all
          · exact ⟨x, e, hb⟩
      · have hb : bad c = true := by simp [bad] at *; exact ⟨hh, ha⟩
        simp only [unitsAux]
        simp only [Bool.not_eq_true] at hh ha
        simp only [hh, ha, Bool.false_eq_true, ite_false]
        exact ⟨fun _ => ⟨c, List.mem_cons_self .., hb⟩, fun _ => trivial⟩

/-- **`units` يردّ إذا وفقط إذا ردّ المكتوب**: فراغ، أو رمزٌ ليس حرفًا ولا علامة، أو علامةٌ قبل كلّ حرف. -/
theorem unitsAux_nil_none (s : List Nat) :
    unitsAux s [] = none ↔ raddMaktub s ≠ none := by
  cases s with
  | nil => simp [unitsAux, raddMaktub]
  | cons c cs =>
    by_cases hh : isHarf c = true
    · have hna := harf_not_alama c hh
      have : bad c = false := by simp [bad, hh]
      simp only [unitsAux, hh, ite_true]
      rw [unitsAux_cons_none cs _ (by simp)]
      unfold raddMaktub
      cases hf : (c :: cs).find? (fun c => !isHarf c && !isAlama c) with
      | some x =>
        simp only [ne_eq, reduceCtorEq, not_false_eq_true, iff_true]
        have hx := List.find?_some hf
        have hm := List.mem_of_find?_eq_some hf
        rcases List.mem_cons.mp hm with e | e
        · subst e; simp [hh] at hx
        · exact ⟨x, e, hx⟩
      | none =>
        simp only [hna, Bool.false_eq_true, ite_false, ne_eq, not_true_eq_false, iff_false, not_exists, not_and]
        intro x hx hb
        have := List.find?_eq_none.mp hf x (List.mem_cons_of_mem _ hx)
        exact this hb
    · by_cases ha : isAlama c = true
      · simp only [Bool.not_eq_true] at hh
        simp only [unitsAux, hh, ha, Bool.false_eq_true, ite_false, ite_true]
        unfold raddMaktub
        cases hf : (c :: cs).find? (fun c => !isHarf c && !isAlama c) with
        | some x => simp
        | none => simp [ha]
      · simp only [Bool.not_eq_true] at hh ha
        simp only [unitsAux, hh, ha, Bool.false_eq_true, ite_false]
        unfold raddMaktub
        have : (c :: cs).find? (fun c => !isHarf c && !isAlama c) = some c := by
          simp [List.find?, hh, ha]
        simp [this]

theorem units_none_iff (t : List Nat) : units t = none ↔ raddMaktub (t.filter (· != TATWEEL)) ≠ none :=
  unitsAux_nil_none _

def wahdaSaliha (u : Nat × List Nat) : Prop := isHarf u.1 = true ∧ ∀ m ∈ u.2, isAlama m = true

theorem unitsAux_salim (s : List Nat) : ∀ (acc U : List (Nat × List Nat)), (∀ u ∈ acc, wahdaSaliha u) →
    unitsAux s acc = some U → U ≠ [] ∧ ∀ u ∈ U, wahdaSaliha u := by
  induction s with
  | nil =>
    intro acc U hacc h
    simp only [unitsAux] at h
    split at h
    · exact absurd h (by simp)
    · rename_i hne
      injection h with h
      subst h
      refine ⟨by simpa using hne, ?_⟩
      intro u hu
      simp only [List.mem_map, List.mem_reverse] at hu
      obtain ⟨v, hv, rfl⟩ := hu
      exact ⟨(hacc v hv).1, fun m hm => (hacc v hv).2 m (List.mem_reverse.mp hm)⟩
  | cons c cs ih =>
    intro acc U hacc h
    simp only [unitsAux] at h
    split at h
    · rename_i hh
      exact ih _ U (by
        intro u hu
        rcases List.mem_cons.mp hu with e | e
        · subst e; exact ⟨hh, by simp⟩
        · exact hacc u e) h
    · split at h
      · rename_i _ ha
        split at h
        · exact absurd h (by simp)
        · rename_i h' ms rest
          exact ih _ U (by
            intro u hu
            rcases List.mem_cons.mp hu with e | e
            · subst e
              have := hacc (h', ms) (List.mem_cons_self ..)
              refine ⟨this.1, fun m hm => ?_⟩
              rcases List.mem_cons.mp hm with e2 | e2
              · subst e2; exact ha
              · exact this.2 m e2
            · exact hacc u (List.mem_cons_of_mem _ e)) h
      · exact absurd h (by simp)

theorem units_salim (t : List Nat) (U : List (Nat × List Nat)) (h : units t = some U) :
    U ≠ [] ∧ ∀ u ∈ U, wahdaSaliha u :=
  unitsAux_salim _ [] U (by simp) h

/-! ### الحرف: ما في الأبجديّة له بدائل، وما خارجها لا بدائلَ له -/

theorem idxOf_none : ∀ (l : List Nat) (c : Nat), c ∉ l → idxOf l c = none
  | [], _, _ => rfl
  | x :: xs, c, h => by
    have hx : x ≠ c := fun e => h (e ▸ List.mem_cons_self ..)
    have hxs : c ∉ xs := fun e => h (List.mem_cons_of_mem _ e)
    simp [idxOf, hx, idxOf_none xs c hxs]

theorem baseOf_none_of_not_mem (ch : Nat) (b : Bool) (h : ch ∉ alphabet) : baseOf ch b = none := by
  have ne : ∀ x ∈ alphabet, ch ≠ x := fun x hx e => h (e ▸ hx)
  have hC : ch ∉ CARt := fun e => h (List.mem_append_left _ e)
  have h627 := ne 0x627 (by decide); have h671 := ne 0x671 (by decide); have h625 := ne 0x625 (by decide)
  have h623 := ne 0x623 (by decide); have h624 := ne 0x624 (by decide); have h626 := ne 0x626 (by decide)
  have h621 := ne 0x621 (by decide); have h649 := ne 0x649 (by decide); have h629 := ne 0x629 (by decide)
  have h622 := ne 0x622 (by decide)
  simp [baseOf, letCar, WASLA, h627, h671, h625, h623, h624, h626, h621, h649, h629, h622, idxOf_none CARt ch hC]

/-- شكلُ بدائل الطبقة الأولى: غيرُ فارغة، وكلُّ بديلٍ غيرُ فارغ، وكلُّ خانةٍ دون 116. -/
def shakl (o : Option (List (List Nat))) : Bool :=
  match o with
  | none => false
  | some base => !base.isEmpty && base.all (fun u => !u.isEmpty && u.all (· < 116))

theorem baseOf_shakl_mem : ∀ ch ∈ alphabet, ∀ b : Bool, shakl (baseOf ch b) = true := by decide

theorem shakl_spec (base : List (List Nat)) (h : shakl (some base) = true) :
    base ≠ [] ∧ ∀ u ∈ base, u ≠ [] ∧ ∀ a ∈ u, a < 116 := by
  simp only [shakl, Bool.and_eq_true, Bool.not_eq_true', List.isEmpty_eq_false_iff, List.all_eq_true,
    decide_eq_true_eq] at h
  exact ⟨h.1, fun u hu => ⟨(h.2 u hu).1, (h.2 u hu).2⟩⟩

theorem baseOf_none_iff (ch : Nat) (b : Bool) : baseOf ch b = none ↔ ch ∉ alphabet := by
  constructor
  · intro h hm
    have := baseOf_shakl_mem ch hm b
    rw [h] at this; simp [shakl] at this
  · exact baseOf_none_of_not_mem ch b

theorem baseOf_some (ch : Nat) (b : Bool) (base : List (List Nat)) (h : baseOf ch b = some base) :
    base ≠ [] ∧ ∀ u ∈ base, u ≠ [] ∧ ∀ a ∈ u, a < 116 := by
  have hm : ch ∈ alphabet := Classical.byContradiction fun hn => by
    rw [baseOf_none_of_not_mem ch b hn] at h; exact absurd h (by simp)
  have := baseOf_shakl_mem ch hm b
  rw [h] at this
  exact shakl_spec base this

/-- **زياداتُ الطبقة الثانية لا تُخرج خانةً عن الـ116 ولا تُفرغ البدائل.** -/
theorem tier2_salim (t : List Nat) (i ch : Nat) (base : List (List Nat)) (hne : base ≠ [])
    (hb : ∀ u ∈ base, u ≠ [] ∧ ∀ a ∈ u, a < 116) :
    tier2 t i ch base ≠ [] ∧ ∀ u ∈ tier2 t i ch base, ∀ a ∈ u, a < 116 := by
  have hcar : (base.headD []).headD 0 < 116 := by
    obtain ⟨o, rest, rfl⟩ : ∃ o rest, base = o :: rest := by
      cases base with
      | nil => exact absurd rfl hne
      | cons o rest => exact ⟨o, rest, rfl⟩
    have ho := hb o (List.mem_cons_self ..)
    obtain ⟨a, as, rfl⟩ : ∃ a as, o = a :: as := by
      cases o with
      | nil => exact absurd rfl ho.1
      | cons a as => exact ⟨a, as, rfl⟩
    simpa using ho.2 a (List.mem_cons_self ..)
  generalize hc : (base.headD []).headD 0 / 4 = car at *
  have hcar' : car ≤ 28 := by omega
  unfold tier2
  simp only [hc]
  have hb' : ∀ u ∈ base, ∀ a ∈ u, a < 116 := fun u hu => (hb u hu).2
  -- كلُّ خطوةٍ تُلحق بدائلَ خاناتُها دون 116
  have step1 : ∀ u ∈ (if !([0x627, WASLA, 0x622, 0x649].contains ch) && car != 0 && car != 28 then
      base ++ [[4 * car + 3, 4 * car], [4 * car + 3, 4 * car + 1], [4 * car + 3, 4 * car + 2]] else base),
      ∀ a ∈ u, a < 116 := by
    split
    · intro u hu a ha
      rcases List.mem_append.mp hu with e | e
      · exact hb' u e a ha
      · simp at e; rcases e with rfl | rfl | rfl <;> simp at ha <;> omega
    · exact hb'
  have ne1 : (if !([0x627, WASLA, 0x622, 0x649].contains ch) && car != 0 && car != 28 then
      base ++ [[4 * car + 3, 4 * car], [4 * car + 3, 4 * car + 1], [4 * car + 3, 4 * car + 2]] else base) ≠ [] := by
    split
    · simp
    · exact hne
  generalize (if !([0x627, WASLA, 0x622, 0x649].contains ch) && car != 0 && car != 28 then
      base ++ [[4 * car + 3, 4 * car], [4 * car + 3, 4 * car + 1], [4 * car + 3, 4 * car + 2]] else base) = b1
    at step1 ne1
  have step2 : ∀ u ∈ (if (i + 1 == t.length) && !([0x627, 0x649].contains ch) then
      b1 ++ (b1.filter (fun u => decide (u.getLastD 0 % 4 < 3))).map (· ++ [99]) else b1), ∀ a ∈ u, a < 116 := by
    split
    · intro u hu a ha
      rcases List.mem_append.mp hu with e | e
      · exact step1 u e a ha
      · simp only [List.mem_map, List.mem_filter] at e
        obtain ⟨v, ⟨hv, _⟩, rfl⟩ := e
        rcases List.mem_append.mp ha with e2 | e2
        · exact step1 v hv a e2
        · simp at e2; omega
    · exact step1
  have ne2 : (if (i + 1 == t.length) && !([0x627, 0x649].contains ch) then
      b1 ++ (b1.filter (fun u => decide (u.getLastD 0 % 4 < 3))).map (· ++ [99]) else b1) ≠ [] := by
    split
    · intro e; exact ne1 (List.append_eq_nil_iff.mp e).1
    · exact ne1
  generalize (if (i + 1 == t.length) && !([0x627, 0x649].contains ch) then
      b1 ++ (b1.filter (fun u => decide (u.getLastD 0 % 4 < 3))).map (· ++ [99]) else b1) = b2 at step2 ne2
  have step3 : ∀ u ∈ (if (i + 1 == t.length) && ch == 0x627 && decide (0 < i) then b2 ++ [[], [99]] else b2),
      ∀ a ∈ u, a < 116 := by
    split
    · intro u hu a ha
      rcases List.mem_append.mp hu with e | e
      · exact step2 u e a ha
      · simp at e; rcases e with rfl | rfl <;> simp at ha; omega
    · exact step2
  have ne3 : (if (i + 1 == t.length) && ch == 0x627 && decide (0 < i) then b2 ++ [[], [99]] else b2) ≠ [] := by
    split
    · simp
    · exact ne2
  generalize (if (i + 1 == t.length) && ch == 0x627 && decide (0 < i) then b2 ++ [[], [99]] else b2) = b3 at step3 ne3
  split
  · refine ⟨by simp, ?_⟩
    intro u hu a ha
    rcases List.mem_append.mp hu with e | e
    · exact step3 u e a ha
    · simp at e; subst e; simp at ha
  · exact ⟨ne3, step3⟩

theorem letterAlts_none_iff (t : List Nat) (i tier : Nat) :
    letterAlts t i tier = none ↔ t.getD i 0 ∉ alphabet := by
  unfold letterAlts
  by_cases hm : t.getD i 0 = MADDA
  · simp only [hm, ite_true]
    simp [MADDA, alphabet, CARt]
  · simp only [hm, ite_false]
    cases hb : baseOf (t.getD i 0) (i == 0) with
    | none => simp only [Option.map_none, true_iff]; exact (baseOf_none_iff _ _).mp hb
    | some base =>
      simp only [Option.map_some, reduceCtorEq, false_iff, Classical.not_not]
      exact Classical.byContradiction fun hn => by rw [baseOf_none_of_not_mem _ _ hn] at hb; exact absurd hb (by simp)

theorem letterAlts_salim (t : List Nat) (i tier : Nat) (L : List (List Nat)) (h : letterAlts t i tier = some L) :
    L ≠ [] ∧ ∀ u ∈ L, ∀ a ∈ u, a < 116 := by
  unfold letterAlts at h
  by_cases hm : t.getD i 0 = MADDA
  · simp only [hm, ite_true, Option.some.injEq] at h
    subst h; refine ⟨by simp, ?_⟩; intro u hu a ha; simp at hu; subst hu; simp at ha; omega
  · simp only [hm, ite_false] at h
    cases hb : baseOf (t.getD i 0) (i == 0) with
    | none => rw [hb] at h; exact absurd h (by simp)
    | some base =>
      rw [hb] at h
      simp only [Option.map_some, Option.some.injEq] at h
      subst h
      have := baseOf_some _ _ base hb
      split
      · exact tier2_salim t i _ base this.1 this.2
      · exact ⟨this.1, fun u hu => (this.2 u hu).2⟩

/-- بدائلُ الطبقة الأولى كلُّها غيرُ فارغة (والطبقةُ الثانية هي التي تُلحق [] للألف الفارقة واللام الشمسيّة). -/
theorem letterAlts1_nonempty (t : List Nat) (L : List (List Nat)) (i : Nat) (h : letterAlts t i 1 = some L) :
    L ≠ [] ∧ ∀ u ∈ L, u ≠ [] := by
  unfold letterAlts at h
  by_cases hm : t.getD i 0 = MADDA
  · simp only [hm, ite_true, Option.some.injEq] at h
    subst h; simp
  · simp only [hm, ite_false] at h
    cases hb : baseOf (t.getD i 0) (i == 0) with
    | none => rw [hb] at h; exact absurd h (by simp)
    | some base =>
      rw [hb] at h
      simp only [Option.map_some, Option.some.injEq, show ¬ (2 ≤ 1) by omega, ite_false] at h
      subst h
      have := baseOf_some _ _ base hb
      exact ⟨this.1, fun u hu => (this.2 u hu).1⟩

theorem mem_insertU (x y : Nat) : ∀ l : List Nat, y ∈ insertU x l ↔ y = x ∨ y ∈ l
  | [] => by simp [insertU]
  | z :: zs => by
    unfold insertU
    by_cases h1 : x < z
    · simp [h1]
    · by_cases h2 : x = z
      · subst h2
        simp only [h1, ite_true, ite_false, List.mem_cons]
        constructor
        · intro h; exact Or.inr h
        · intro h; rcases h with h | h
          · exact Or.inl h
          · exact h
      · simp only [h1, h2, ite_false, List.mem_cons, mem_insertU x y zs]
        constructor
        · intro h; rcases h with h | h | h
          · exact Or.inr (Or.inl h)
          · exact Or.inl h
          · exact Or.inr (Or.inr h)
        · intro h; rcases h with h | h | h
          · exact Or.inr (Or.inl h)
          · exact Or.inl h
          · exact Or.inr (Or.inr h)

theorem mem_sortU (y : Nat) : ∀ l : List Nat, y ∈ sortU l ↔ y ∈ l
  | [] => by simp [sortU]
  | x :: xs => by
    show y ∈ insertU x (sortU xs) ↔ y ∈ x :: xs
    rw [mem_insertU, mem_sortU y xs]; simp

theorem carriers_ne (rasm : List Nat) (i : Nat) (h : rasm.getD i 0 ∈ alphabet) : carriers rasm i ≠ [] := by
  unfold carriers
  cases hl : letterAlts rasm i 1 with
  | none => exact absurd ((letterAlts_none_iff rasm i 1).mp hl) (by simpa using h)
  | some L =>
    dsimp only
    obtain ⟨hne, hu⟩ := letterAlts1_nonempty rasm L i hl
    obtain ⟨o, rest, rfl⟩ : ∃ o rest, L = o :: rest := by
      cases L with
      | nil => exact absurd rfl hne
      | cons o rest => exact ⟨o, rest, rfl⟩
    obtain ⟨a, as, ho⟩ : ∃ a as, o = a :: as := by
      have := hu o (List.mem_cons_self ..)
      cases o with
      | nil => exact absurd rfl this
      | cons a as => exact ⟨a, as, rfl⟩
    intro e
    have : a / 4 ∈ sortU ((o :: rest).filterMap (fun o => o.head?.map (· / 4))) := by
      rw [mem_sortU, List.mem_filterMap]; exact ⟨o, List.mem_cons_self .., by simp [ho]⟩
    rw [e] at this; simp at this

theorem carriers_le (rasm : List Nat) (i c : Nat) (h : c ∈ carriers rasm i) : c ≤ 28 := by
  unfold carriers at h
  cases hl : letterAlts rasm i 1 with
  | none => rw [hl] at h; simp at h
  | some L =>
    rw [hl] at h
    dsimp only at h
    rw [mem_sortU, List.mem_filterMap] at h
    obtain ⟨o, ho, hc⟩ := h
    have hs := (letterAlts_salim rasm i 1 L hl).2 o ho
    cases o with
    | nil => simp at hc
    | cons a as => simp at hc; have := hs a (List.mem_cons_self ..); omega

/-! ### الوحدة: ما يردّها حرفٌ خارج الأبجديّة أو ألفٌ خنجريّة، ولا غير -/

theorem vow_le (m x : Nat) (h : vow m = some x) : x ≤ 2 := by
  unfold vow at h; repeat' split at h
  all_goals (first | (injection h with h; omega) | exact absurd h (by simp))

theorem tan_le (m x : Nat) (h : tan m = some x) : x ≤ 2 := by
  unfold tan at h; repeat' split at h
  all_goals (first | (injection h with h; omega) | exact absurd h (by simp))

theorem headD_le (l : List Nat) (h : ∀ x ∈ l, x ≤ 2) : l.headD 0 ≤ 2 := by
  cases l with
  | nil => simp
  | cons x xs => simpa using h x (List.mem_cons_self ..)

theorem alama_haraka (m : Nat) (h : isAlama m = true) (hd : m ≠ DAG) :
    (vow m).isSome = true ∨ (tan m).isSome = true ∨ m = SUK ∨ m = SHD := by
  unfold isAlama at h
  simp only [Bool.or_eq_true, beq_iff_eq] at h
  rcases h with (((h | h) | h) | h) | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inr (Or.inr h))
  · exact absurd h hd

theorem markOpts_ne (ms : List Nat) (c : Nat) (hne : ms ≠ []) (hm : ∀ m ∈ ms, isAlama m = true)
    (hd : ms.contains DAG = false) : markOpts ms c ≠ [] := by
  obtain ⟨m, hmm⟩ : ∃ m, m ∈ ms := by
    cases ms with
    | nil => exact absurd rfl hne
    | cons m _ => exact ⟨m, List.mem_cons_self ..⟩
  have hdm : m ≠ DAG := by
    intro e; subst e; simp at hd; exact hd hmm
  unfold markOpts
  rcases alama_haraka m (hm m hmm) hdm with h | h | h | h
  · have hv : ms.filterMap vow ≠ [] := by
      intro e
      obtain ⟨x, hx⟩ := Option.isSome_iff_exists.mp h
      have : x ∈ ms.filterMap vow := List.mem_filterMap.mpr ⟨m, hmm, hx⟩
      rw [e] at this; simp at this
    repeat' split
    all_goals simp_all
  · have ht : ms.filterMap tan ≠ [] := by
      intro e
      obtain ⟨x, hx⟩ := Option.isSome_iff_exists.mp h
      have : x ∈ ms.filterMap tan := List.mem_filterMap.mpr ⟨m, hmm, hx⟩
      rw [e] at this; simp at this
    repeat' split
    all_goals simp_all
  · have hs : ms.contains SUK = true := by subst h; exact List.contains_iff_mem.mpr hmm
    repeat' split
    all_goals simp_all
  · have hs : ms.contains SHD = true := by subst h; exact List.contains_iff_mem.mpr hmm
    repeat' split
    all_goals simp_all

theorem mOpts_eq_nil (rasm : List Nat) (i : Nat) (ms : List Nat) (hne : ms ≠ []) (hm : ∀ m ∈ ms, isAlama m = true)
    (hd : ms.contains DAG = false) : mOpts rasm i ms = [] ↔ rasm.getD i 0 ∉ alphabet := by
  unfold mOpts
  constructor
  · intro e hin
    obtain ⟨c, hc⟩ : ∃ c, c ∈ carriers rasm i := by
      have := carriers_ne rasm i hin
      cases hh : carriers rasm i with
      | nil => exact absurd hh this
      | cons c _ => exact ⟨c, List.mem_cons_self ..⟩
    obtain ⟨o, ho⟩ : ∃ o, o ∈ markOpts ms c := by
      have := markOpts_ne ms c hne hm hd
      cases hh : markOpts ms c with
      | nil => exact absurd hh this
      | cons o _ => exact ⟨o, List.mem_cons_self ..⟩
    have : o ∈ (carriers rasm i).flatMap (markOpts ms) := List.mem_flatMap.mpr ⟨c, hc, ho⟩
    rw [e] at this; simp at this
  · intro hn
    have : carriers rasm i = [] := by
      unfold carriers
      rw [(letterAlts_none_iff rasm i 1).mpr hn]
    rw [this]; rfl

/-- **الوحدةُ تُردّ إذا وفقط إذا كان حرفُها خارج الأبجديّة، أو كانت عليه ألفٌ خنجريّة وليس آ.** -/
theorem alts1_none_iff (rasm : List Nat) (i : Nat) (u : Nat × List Nat) (hch : rasm.getD i 0 = u.1)
    (hm : ∀ m ∈ u.2, isAlama m = true) :
    alts1 rasm i u = none ↔ u.1 ∉ alphabet ∨ (u.1 ≠ MADDA ∧ DAG ∈ u.2) := by
  unfold alts1
  by_cases h0 : u.2 = [] ∨ u.1 = MADDA
  · simp only [h0, ite_true]
    rw [letterAlts_none_iff, hch]
    constructor
    · exact Or.inl
    · intro h
      rcases h with h | ⟨h1, h2⟩
      · exact h
      · rcases h0 with h0 | h0
        · rw [h0] at h2; simp at h2
        · exact absurd h0 h1
  · have hne : u.2 ≠ [] := fun e => h0 (Or.inl e)
    have hmd : u.1 ≠ MADDA := fun e => h0 (Or.inr e)
    simp only [h0, ite_false]
    by_cases hd : u.2.contains DAG = true
    · simp only [hd, ite_true, true_iff]
      exact Or.inr ⟨hmd, List.contains_iff_mem.mp hd⟩
    · have hd' : u.2.contains DAG = false := by simpa using hd
      simp only [hd', Bool.false_eq_true, ite_false]
      have key := mOpts_eq_nil rasm i u.2 hne hm hd'
      rw [hch] at key
      by_cases he : mOpts rasm i u.2 = []
      · simp only [he, ite_true, true_iff]; exact Or.inl (key.mp he)
      · simp only [he, ite_false, reduceCtorEq, false_iff, not_or, not_and, Classical.not_not]
        refine ⟨Classical.byContradiction fun hn => he (key.mpr hn), fun _ hD => ?_⟩
        simp at hd; exact hd hD

theorem altsAux_none_iff (rasm : List Nat) : ∀ (U : List (Nat × List Nat)) (i : Nat),
    altsAux rasm i U = none ↔ ∃ k, ∃ h : k < U.length, alts1 rasm (i + k) U[k] = none := by
  intro U
  induction U with
  | nil => intro i; simp [altsAux]
  | cons u us ih =>
    intro i
    simp only [altsAux]
    cases h1 : alts1 rasm i u with
    | none =>
      simp only [true_iff]
      exact ⟨0, by simp, by simpa using h1⟩
    | some a =>
      cases h2 : altsAux rasm (i + 1) us with
      | none =>
        simp only [true_iff]
        obtain ⟨k, hk, hk'⟩ := (ih (i + 1)).mp h2
        exact ⟨k + 1, by simp; omega, by simpa [Nat.add_assoc, Nat.add_comm 1 k] using hk'⟩
      | some r =>
        simp only [reduceCtorEq, false_iff, not_exists]
        intro k hk hk'
        cases k with
        | zero => simp at hk'; rw [h1] at hk'; exact absurd hk' (by simp)
        | succ k =>
          have : altsAux rasm (i + 1) us = none :=
            (ih (i + 1)).mpr ⟨k, by simp at hk; omega, by simpa [Nat.add_assoc, Nat.add_comm 1 k] using hk'⟩
          rw [h2] at this; exact absurd this (by simp)

theorem raddU_ne_none_iff : ∀ U : List (Nat × List Nat),
    raddU U ≠ none ↔ ∃ u ∈ U, u.1 ∉ alphabet ∨ (u.1 ≠ MADDA ∧ DAG ∈ u.2)
  | [] => by simp [raddU]
  | u :: us => by
    simp only [raddU]
    by_cases h1 : alphabet.contains u.1 = true
    · simp only [h1, Bool.not_true, Bool.false_eq_true, ite_false]
      by_cases h2 : (u.1 != MADDA && u.2.contains DAG) = true
      · simp only [h2, ite_true, ne_eq, reduceCtorEq, not_false_eq_true, true_iff]
        simp only [Bool.and_eq_true, bne_iff_ne, ne_eq] at h2
        exact ⟨u, List.mem_cons_self .., Or.inr ⟨h2.1, List.contains_iff_mem.mp h2.2⟩⟩
      · simp only [h2, Bool.false_eq_true, ite_false]
        rw [raddU_ne_none_iff us]
        constructor
        · rintro ⟨v, hv, hh⟩; exact ⟨v, List.mem_cons_of_mem _ hv, hh⟩
        · rintro ⟨v, hv, hh⟩
          rcases List.mem_cons.mp hv with e | e
          · subst e
            exfalso
            rcases hh with hh | ⟨hh1, hh2⟩
            · exact hh (List.contains_iff_mem.mp h1)
            · apply h2; simp only [Bool.and_eq_true, bne_iff_ne, ne_eq]
              exact ⟨hh1, List.contains_iff_mem.mpr hh2⟩
          · exact ⟨v, e, hh⟩
    · simp only [Bool.not_eq_true] at h1
      simp only [h1, Bool.not_false, ite_true, ne_eq, reduceCtorEq, not_false_eq_true, true_iff]
      exact ⟨u, List.mem_cons_self .., Or.inl (fun hm => by simp at h1; exact h1 hm)⟩

/-- **لا يُردّ مكتوبٌ إلّا بسببٍ مسمّى، وكلُّ سببٍ مسمّى يردّه**: لكلّ متتاليةٍ من نقاط يونيكود، بأيّ طول. -/
theorem radd_iff (t : List Nat) : alts t = none ↔ radd t ≠ none := by
  unfold alts radd
  cases hu : units t with
  | none =>
    have hr := (units_none_iff t).mp hu
    simp only [true_iff]
    cases hm : raddMaktub (t.filter (· != TATWEEL)) with
    | none => exact absurd hm hr
    | some r => simp
  | some U =>
    have hr : raddMaktub (t.filter (· != TATWEEL)) = none := by
      cases hm : raddMaktub (t.filter (· != TATWEEL)) with
      | none => rfl
      | some r => exact absurd ((units_none_iff t).mpr (by simp [hm])) (by simp [hu])
    simp only [hr]
    have hs := units_salim t U hu
    rw [altsAux_none_iff, raddU_ne_none_iff]
    constructor
    · rintro ⟨k, hk, hk'⟩
      have hch : (U.map (·.1)).getD (0 + k) 0 = U[k].1 := by simp [List.getElem?_eq_getElem hk]
      refine ⟨U[k], List.getElem_mem hk, ?_⟩
      exact (alts1_none_iff _ _ _ hch (hs.2 _ (List.getElem_mem hk)).2).mp hk'
    · rintro ⟨v, hv, hh⟩
      obtain ⟨k, hk, rfl⟩ := List.mem_iff_getElem.mp hv
      have hch : (U.map (·.1)).getD (0 + k) 0 = U[k].1 := by simp [List.getElem?_eq_getElem hk]
      exact ⟨k, hk, (alts1_none_iff _ _ _ hch (hs.2 _ (List.getElem_mem hk)).2).mpr hh⟩

/-! ## ب. سلامةُ الليف (`alts_salim`) -/

theorem markOpts_lt (ms : List Nat) (c : Nat) (hc : c ≤ 28) : ∀ o ∈ markOpts ms c, ∀ a ∈ o, a < 116 := by
  have ht : (ms.filterMap tan).headD 0 ≤ 2 :=
    headD_le _ (fun x hx => by obtain ⟨m, _, hm⟩ := List.mem_filterMap.mp hx; exact tan_le m x hm)
  have hv : ∀ x ∈ ms.filterMap vow, x ≤ 2 := fun x hx => by
    obtain ⟨m, _, hm⟩ := List.mem_filterMap.mp hx; exact vow_le m x hm
  have hv0 : (ms.filterMap vow).headD 0 ≤ 2 := headD_le _ hv
  have hxs : ∀ x ∈ (if ms.filterMap vow = [] then [0, 1, 2] else ms.filterMap vow), x ≤ 2 := by
    intro x hx
    split at hx
    · simp at hx; omega
    · exact hv x hx
  unfold markOpts
  generalize (ms.filterMap tan).headD 0 = t0 at ht ⊢
  generalize (ms.filterMap vow).headD 0 = v0 at hv0 ⊢
  generalize (if ms.filterMap vow = [] then [0, 1, 2] else ms.filterMap vow) = xs at hxs ⊢
  have hN : NUN = 99 := rfl
  intro o ho a ha
  split at ho
  · simp only [List.mem_singleton] at ho; subst ho
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with rfl | rfl | rfl <;> omega
  · split at ho
    · simp only [List.mem_singleton] at ho; subst ho
      simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
      rcases ha with rfl | rfl <;> omega
    · split at ho
      · simp only [List.mem_map] at ho
        obtain ⟨x, hx, rfl⟩ := ho
        have := hxs x hx
        simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
        rcases ha with rfl | rfl <;> omega
      · split at ho
        · simp only [List.mem_singleton] at ho; subst ho
          simp only [List.mem_singleton] at ha; omega
        · split at ho
          · simp only [List.mem_singleton] at ho; subst ho
            simp only [List.mem_singleton] at ha; omega
          · simp at ho

theorem alts1_salim (rasm : List Nat) (i : Nat) (u : Nat × List Nat) (A : List (List Nat))
    (h : alts1 rasm i u = some A) : A ≠ [] ∧ ∀ o ∈ A, ∀ a ∈ o, a < 116 := by
  unfold alts1 at h
  by_cases h0 : u.2 = [] ∨ u.1 = MADDA
  · simp only [h0, ite_true] at h
    exact letterAlts_salim rasm i 2 A h
  · simp only [h0, ite_false] at h
    by_cases hd : u.2.contains DAG = true
    · simp only [hd, ↓reduceIte] at h; exact absurd h (by simp)
    · simp only [hd, Bool.false_eq_true, ite_false] at h
      by_cases he : mOpts rasm i u.2 = []
      · simp only [he, ↓reduceIte] at h; exact absurd h (by simp)
      · simp only [he, ite_false, Option.some.injEq] at h
        subst h
        refine ⟨he, ?_⟩
        intro o ho
        obtain ⟨c, hc, hoc⟩ := List.mem_flatMap.mp ho
        exact markOpts_lt u.2 c (carriers_le rasm i c hc) o hoc

theorem altsAux_salim (rasm : List Nat) : ∀ (U : List (Nat × List Nat)) (i : Nat) (F : List (List (List Nat))),
    altsAux rasm i U = some F → ∀ A ∈ F, A ≠ [] ∧ ∀ o ∈ A, ∀ a ∈ o, a < 116 := by
  intro U
  induction U with
  | nil => intro i F h; simp [altsAux] at h; subst h; simp
  | cons u us ih =>
    intro i F h
    simp only [altsAux] at h
    cases h1 : alts1 rasm i u with
    | none => rw [h1] at h; exact absurd h (by simp)
    | some a =>
      cases h2 : altsAux rasm (i + 1) us with
      | none => rw [h1, h2] at h; exact absurd h (by simp)
      | some r =>
        rw [h1, h2] at h
        injection h with h
        subst h
        intro A hA
        rcases List.mem_cons.mp hA with e | e
        · subst e; exact alts1_salim rasm i u A h1
        · exact ih (i + 1) r h2 A e

/-- **الليفُ سليم**: لكلّ موضعٍ بديلٌ على الأقلّ، وكلُّ خانةٍ دون 116. -/
theorem alts_salim (t : List Nat) (F : List (List (List Nat))) (h : alts t = some F) :
    ∀ A ∈ F, A ≠ [] ∧ ∀ o ∈ A, ∀ a ∈ o, a < 116 := by
  unfold alts at h
  cases hu : units t with
  | none => rw [hu] at h; exact absurd h (by simp)
  | some U => rw [hu] at h; exact altsAux_salim _ U 0 F h

/-! ## ج. التركيب: كلُّ لفظٍ مكتوب، مهما كان -/

theorem toSlge_lt : ∀ a : Fin 116, toSlge a.val < 116 := by decide

theorem mem_expand_cell : ∀ (G : List (List (List Nat))) (w : List Nat), w ∈ expand G →
    ∀ a ∈ w, ∃ A ∈ G, ∃ u ∈ A, a ∈ u := by
  intro G
  induction G with
  | nil => intro w hw a ha; simp [expand] at hw; subst hw; simp at ha
  | cons A rest ih =>
    intro w hw a ha
    simp only [expand, List.mem_flatMap, List.mem_map] at hw
    obtain ⟨u, hu, v, hv, rfl⟩ := hw
    rcases List.mem_append.mp ha with e | e
    · exact ⟨A, List.mem_cons_self .., u, hu, e⟩
    · obtain ⟨B, hB, x, hx, hax⟩ := ih v hv a e
      exact ⟨B, List.mem_cons_of_mem _ hB, x, hx, hax⟩

theorem slge_lt (F : List (List (List Nat))) (hF : ∀ A ∈ F, ∀ o ∈ A, ∀ a ∈ o, a < 116) :
    ∀ A ∈ slge F, ∀ o ∈ A, ∀ a ∈ o, a < 116 := by
  intro A hA o ho a ha
  simp only [slge, List.mem_map] at hA
  obtain ⟨A', hA', rfl⟩ := hA
  simp only [List.mem_map] at ho
  obtain ⟨o', ho', rfl⟩ := ho
  simp only [List.mem_map] at ha
  obtain ⟨b, hb, rfl⟩ := ha
  exact toSlge_lt ⟨b, hF A' hA' o' ho' b hb⟩

/-- **كلُّ لفظٍ مكتوب، مهما كان، بأيّ طول.**

* إمّا أن يُردّ بسببٍ مسمّى (`radd_iff`).
* وإمّا أن يُقرأ ليفًا:
  * لكلّ موضعٍ فيه بديل.
  * والعدُّ الخلفيّ خطوةً خطوةً يساوي عددَ القراءات المرخّصة بالاستيفاء.
  * وكلُّ قراءةٍ مرخّصةٍ كلُّ بادئةٍ منها في حال مقطعٍ صحيحٍ من آلة المقاطع، صورةً لحال القانون. -/
theorem kull_lafz (t : List Nat) :
    (alts t = none ↔ radd t ≠ none) ∧
    ∀ F, alts t = some F →
      (∀ A ∈ F, A ≠ []) ∧
      bwd finalWaqf conflict (slge F) 0 = (expand (slge F)).countP murakhkhas ∧
      ∀ w ∈ expand (slge F), murakhkhas w = true →
        ∀ p s, w = p ++ s → runT 0 p = phiR (runC conflict 0 p) ∧ runT 0 p ≠ 9 := by
  refine ⟨radd_iff t, fun F hF => ⟨fun A hA => (alts_salim t F hF A hA).1, bwd_exact finalWaqf conflict (slge F) 0, ?_⟩⟩
  intro w hw hm p s hps
  have hcell := slge_lt F (fun A hA => (alts_salim t F hF A hA).2)
  have hw' : ∀ a ∈ w, a < 117 := by
    intro a ha
    obtain ⟨A, hA, o, ho, hao⟩ := mem_expand_cell (slge F) w hw a ha
    have := hcell A hA o ho a hao
    omega
  have hl : runC conflict 0 w ≠ 96 := by
    intro e
    unfold murakhkhas at hm
    rw [e] at hm
    exact absurd hm (by decide)
  exact four_laws conflict w hw' hl p s hps

/-! ## د. شواهد (`decide`) -/

/-- «قَالَ» تُقرأ، وقراءاتُها المرخّصة واحدة. -/
theorem shahid_qala : (alts [0x642, 0x64E, 0x627, 0x644, 0x64E]).map (fun F => bwd finalWaqf conflict (slge F) 0) =
    some 1 := by decide

/-- «جَاءَ» بمدّة المصحف (U+0653) تُردّ باسمها: ليست حرفًا ولا علامةً في الأبجديّة. -/
theorem shahid_madda : radd [0x62C, 0x64E, 0x627, 0x653, 0x621, 0x64E] = some (.ghayrMaktub 0x653) := by decide

/-- وحرفٌ خارج الأبجديّة (ػ U+063B) يُردّ باسمه. -/
theorem shahid_kharij : radd [0x628, 0x63B, 0x628] = some (.harfKharij 0x63B) := by decide

end AwzanKull
