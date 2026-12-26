import Dal.Jumla
import Dal.Thulathiyya

/-!
# موضعُ الرمز في الجملة: التركيبُ بأصل كلّ رمز (`Dal/JumlaMawdi.lean`)

**الطلب.** قولُ المالك في الجلسة (2026-12-26، 20:30 بتوقيت عمّان)، جوابًا عن سؤالين عرضهما البنّاء: «(2) وما اللا-متغيّر الواحد (Invariant)
الذي ستضعه بين RawPacket وهذه الحالات الـ83 لضمان أن كل خطوة في Φ تحفظ origin_span دون كسر D_raw؟ أكتبها في مكان واحد.» ثمّ «الموضع في
فرعٍ واحد. موافق فرع واحد».

**ما يُبنى.** تركيبُ الجملة في الوصل عند المالك (`Dal.rakkib` في `Dal/Jumla.lean`: الكلمةُ الأولى بصورة الابتداء `ibtidaForm`، والتالية بهمزة
وصلٍ تسقط بإصلاحٍ من الثلاثة `isqatHamza`، أو بحدّ الكلمة 116) يُعاد هنا **موسومًا**: كلُّ رمزٍ في سلسلة الوصل يحمل أصلَه `Asl` —
خليّةُ الكلمة `i` في موضعها `j` (`khaliya i j`)، أو حدُّ الكلمة (`hadd`)، أو همزةُ الوصل التي يزيدها الابتداء (`hamza`)، أو خليّةُ الكلمة `i`
في موضعها `j` محرَّكةً بالكسر عند التقاء الساكنين (`tahrik i j`). والتركيبُ الموسوم `rakkibT` هو التركيبُ نفسُه إذا أُسقط الوسم
(`rakkibT_rakkib`)، فلا يُغيّر الوسمُ السلسلةَ ولا الإصلاحاتِ ولا الخلل.

**اللا-متغيّر** (`Sahih`): لكلّ رمزٍ في السلسلة الموسومة صدقُ وسمه — خليّةُ الكلمة في موضعها هي خليّتُها بعينها في الكلمة المعطاة
(`ws[i-1]?.khalaya[j]? = some a`)، والحدُّ 116، والهمزةُ حركةٌ قصيرة ولأوّل كلمةٍ همزةُ وصل، والمحرَّكُ خليّةُ الكلمة في موضعها على حاملها
بالكسرة (`4 · (b / 4) + harakatIltiqa`). مبرهنٌ لكلّ جملة (`sahih_rakkibT`). وموضعُ كلّ رمزٍ من المواضع الثلاثة والثمانين موضعُ ما قبله
وحدَه (`mawdi_ramz`، من `Dal.Thulathiyya.mawdi_khatwa`)، وحكمُ الجملة حكمُ موضعها الأخير (`hukm_jumla`، من `mawdi_hukm`).

**فاللا-متغيّرُ الواحد** بين الرموز والمواضع: كلُّ رمزٍ في السلسلة ← أصلُه مسمًّى وصادق (`Sahih`)، وموضعُه قبله `mawdiOf (take n)` دالّةٌ في
الرموز قبله وحدها، وموضعُه بعده `delta83` لموضعه قبله ورمزه. وما قبل الرمز في الكلمة الواحدة (الخليّةُ ← موضعُها في النصّ) في
`Dal.Tahsil.khalaya_muhadhat`؛ والتركيبُ هنا يحفظ أصلَ الخليّة (الكلمةَ والموضع) ولا يقرأ النصّ.

**الوسم.** المبرهناتُ هنا «لكلّ» (استقراءٌ على القوائم، بلا `decide`)، إلّا `shahid_washm` فعلى الشاهد.

**حدُّه.** الوسمُ يبدأ من خلايا الكلمة كما يسلّمها القارئ (`Dal.Kalima`)، لا من النصّ؛ وهمزةُ «أل» وسيطُ المالك كما في `Dal/Jumla.lean`؛
و«لا حكم» و«لا توصل» و«ميّتة» كما هي هناك؛ والسلسلةُ عند الخلل سلسلةٌ موقوفةٌ عنده كما في `rakkib`.
-/

namespace Dal
namespace JumlaMawdi

open SLGE SLGE.Law Dal.Thulathiyya

/-! ## ١. الرمزُ الموسوم -/

/-- أصلُ الرمز في سلسلة الوصل. -/
inductive Asl
  /-- خليّةُ الكلمة `i` (من 1) في موضعها `j` (من 0) في خلاياها. -/
  | khaliya (i j : Nat)
  /-- حدُّ الكلمة 116. -/
  | hadd
  /-- همزةُ الوصل التي يزيدها الابتداء (`ibtidaForm`). -/
  | hamza
  /-- خليّةُ الكلمة `i` في موضعها `j` محرَّكةً بالكسر عند التقاء الساكنين (`isqatHamza`، `.tahrik`). -/
  | tahrik (i j : Nat)
  deriving DecidableEq, Repr

/-- الرمزُ الموسوم: الرمزُ وأصلُه. -/
abbrev Ramz := Nat × Asl

/-- وسمُ خلايا الكلمة `i` من الموضع `j`. -/
def washm (i : Nat) : List Nat → Nat → List Ramz
  | [], _ => []
  | a :: l, j => (a, .khaliya i j) :: washm i l (j + 1)

theorem washm_map (i : Nat) : ∀ (l : List Nat) (j : Nat), (washm i l j).map (·.1) = l
  | [], _ => rfl
  | a :: l, j => by simp [washm, washm_map i l (j + 1)]

theorem mem_washm (i : Nat) : ∀ (l : List Nat) (j0 : Nat) (r : Ramz), r ∈ washm i l j0 →
    ∃ j, r.2 = .khaliya i j ∧ j0 ≤ j ∧ l[j - j0]? = some r.1
  | [], _, r, h => by simp [washm] at h
  | a :: l, j0, r, h => by
    simp only [washm, List.mem_cons] at h
    rcases h with rfl | h
    · exact ⟨j0, rfl, Nat.le_refl _, by simp⟩
    · obtain ⟨j, hj, hle, hget⟩ := mem_washm i l (j0 + 1) r h
      refine ⟨j, hj, by omega, ?_⟩
      have : j - j0 = (j - (j0 + 1)) + 1 := by omega
      rw [this, List.getElem?_cons_succ]
      exact hget

/-- صورةُ الابتداء موسومةً: همزةُ الوصل بأصلها `hamza`. -/
def ibtidaFormT (isAl : Bool) : List Ramz → List Ramz
  | a :: m :: rest =>
    if a.1 < 116 ∧ a.1 % 4 = 3 then (waslHaraka isAl m.1, .hamza) :: a :: m :: rest else a :: m :: rest
  | u => u

theorem ibtidaFormT_map (b : Bool) : ∀ (l : List Ramz), (ibtidaFormT b l).map (·.1) = ibtidaForm b (l.map (·.1))
  | [] => rfl
  | [_] => rfl
  | a :: m :: rest => by
    by_cases hc : a.1 < 116 ∧ a.1 % 4 = 3 <;> simp [ibtidaFormT, ibtidaForm, hc]

/-- الكلمةُ الأولى موسومةً (`Dal.ibtida`). -/
def ibtidaT (w : Kalima) : List Ramz :=
  if w.wasl then ibtidaFormT w.al (washm 1 w.khalaya 0) else washm 1 w.khalaya 0

theorem ibtidaT_map (w : Kalima) : (ibtidaT w).map (·.1) = ibtida w := by
  unfold ibtidaT ibtida
  split
  · rw [ibtidaFormT_map, washm_map]
  · exact washm_map 1 w.khalaya 0

/-- أصلُ الخليّة المحرَّكة: خليّةُ كلمةٍ تصير «محرَّكة»، وما سواها كما هو. -/
def tahrikAsl : Asl → Asl
  | .khaliya i j => .tahrik i j
  | x => x

/-- سقوطُ همزة الوصل موسومًا (`Dal.isqatHamza` بعينه على الرموز). -/
def isqatHamzaT (l v : List Ramz) : Option (List Ramz × Islah) :=
  if !sakinAwwal (v.map (·.1)) then none else
  let q := run 0 (l.map (·.1))
  if 1 ≤ q ∧ q ≤ 3 then some (l ++ v, .la)
  else if q = 4 then some (l.dropLast ++ v, .hadhfMadd)
  else if 67 ≤ q ∧ q < 96 then
    match l.getLast? with
    | some a => if a.1 < 116 then some (l.dropLast ++ (4 * (a.1 / 4) + harakatIltiqa, tahrikAsl a.2) :: v, .tahrik) else none
    | none => none
  else none

/-- إسقاطُ الوسم عن نتيجة السقوط. -/
def isqatIslah (p : List Ramz × Islah) : List Nat × Islah := (p.1.map (·.1), p.2)

theorem isqatHamzaT_map (l v : List Ramz) :
    (isqatHamzaT l v).map isqatIslah = isqatHamza (l.map (·.1)) (v.map (·.1)) := by
  unfold isqatHamzaT isqatHamza
  by_cases h0 : sakinAwwal (v.map (·.1)) = true
  · simp only [h0, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    by_cases h1 : 1 ≤ run 0 (l.map (·.1)) ∧ run 0 (l.map (·.1)) ≤ 3
    · simp [h1, isqatIslah]
    · simp only [h1, ↓reduceIte]
      by_cases h2 : run 0 (l.map (·.1)) = 4
      · simp [h2, isqatIslah, List.map_dropLast]
      · simp only [h2, ↓reduceIte]
        by_cases h3 : 67 ≤ run 0 (l.map (·.1)) ∧ run 0 (l.map (·.1)) < 96
        · simp only [h3, and_self, List.getLast?_map]
          cases hl : l.getLast? with
          | none => rfl
          | some a =>
            simp only [Option.map_some]
            by_cases ha : a.1 < 116
            · simp [ha, isqatIslah, List.map_dropLast]
            · simp [ha]
        · simp [h3]
  · simp [h0]

/-! ## ٢. التركيبُ الموسوم -/

structure NatijaT where
  silsila : List Ramz := []
  islahat : List (Nat × Islah) := []
  khalal : Option Khalal := none
  deriving DecidableEq, Repr

/-- إسقاطُ الوسم. -/
def isqat (n : NatijaT) : Natija := { silsila := n.silsila.map (·.1), islahat := n.islahat, khalal := n.khalal }

/-- `Dal.rakkibAux` على الرموز الموسومة: الحدُّ بأصله `hadd`، وخلايا الكلمة `i` بوسمها. -/
def rakkibAuxT : List Ramz → List (Nat × Islah) → Nat → List Kalima → NatijaT
  | l, ms, _, [] => { silsila := l, islahat := ms }
  | l, ms, i, w :: ws =>
    if w.wasl then
      match isqatHamzaT l (washm i w.khalaya 0) with
      | none => { silsila := l, islahat := ms, khalal := some (.laHukm i) }
      | some (l', s) =>
        if run 0 (l'.map (·.1)) = 96 then { silsila := l', islahat := ms ++ [(i, s)], khalal := some (.mayyita i) }
        else rakkibAuxT l' (ms ++ [(i, s)]) (i + 1) ws
    else if run 0 (l.map (·.1) ++ [116]) = 96 then { silsila := l, islahat := ms, khalal := some (.laTusal (i - 1)) }
    else if run 0 (l.map (·.1) ++ 116 :: w.khalaya) = 96 then
      { silsila := l ++ (116, .hadd) :: washm i w.khalaya 0, islahat := ms, khalal := some (.mayyita i) }
    else rakkibAuxT (l ++ (116, .hadd) :: washm i w.khalaya 0) ms (i + 1) ws

/-- `Dal.rakkib` موسومًا. -/
def rakkibT : List Kalima → NatijaT
  | [] => { khalal := some .farigha }
  | w :: ws =>
    if run 0 (ibtida w) = 96 then { silsila := ibtidaT w, khalal := some (.mayyita 1) }
    else rakkibAuxT (ibtidaT w) [] 2 ws

theorem map_hadd_washm (l : List Ramz) (i : Nat) (w : Kalima) :
    (l ++ (116, Asl.hadd) :: washm i w.khalaya 0).map (·.1) = l.map (·.1) ++ 116 :: w.khalaya := by
  simp [washm_map]

/-- **الوسمُ لا يغيّر التركيب**: إسقاطُ الوسم عن `rakkibAuxT` هو `rakkibAux`. -/
theorem rakkibAuxT_isqat : ∀ (ws : List Kalima) (l : List Ramz) (ms : List (Nat × Islah)) (i : Nat),
    isqat (rakkibAuxT l ms i ws) = rakkibAux (l.map (·.1)) ms i ws
  | [], l, ms, i => rfl
  | w :: ws, l, ms, i => by
    by_cases hw : w.wasl = true
    · have hm := isqatHamzaT_map l (washm i w.khalaya 0)
      rw [washm_map] at hm
      simp only [rakkibAuxT, rakkibAux, hw, ↓reduceIte]
      cases hT : isqatHamzaT l (washm i w.khalaya 0) with
      | none =>
        rw [hT] at hm
        simp only [Option.map_none] at hm
        rw [← hm]
        rfl
      | some p =>
        rw [hT] at hm
        simp only [Option.map_some] at hm
        rw [← hm]
        obtain ⟨l', s⟩ := p
        simp only [isqatIslah]
        by_cases h96 : run 0 (l'.map (·.1)) = 96
        · simp [h96, isqat]
        · simp only [h96, ↓reduceIte]
          exact rakkibAuxT_isqat ws l' (ms ++ [(i, s)]) (i + 1)
    · simp only [Bool.not_eq_true] at hw
      simp only [rakkibAuxT, rakkibAux, hw, Bool.false_eq_true, ↓reduceIte]
      by_cases h1 : run 0 (l.map (·.1) ++ [116]) = 96
      · simp [h1, isqat]
      · simp only [h1, ↓reduceIte]
        by_cases h2 : run 0 (l.map (·.1) ++ 116 :: w.khalaya) = 96
        · simp [h2, isqat, washm_map]
        · simp only [h2, ↓reduceIte]
          rw [rakkibAuxT_isqat ws _ ms (i + 1), map_hadd_washm]

/-- **الوسمُ لا يغيّر التركيب**: إسقاطُ الوسم عن `rakkibT` هو `rakkib`؛ فالسلسلةُ والإصلاحاتُ والخللُ واحدة. -/
theorem rakkibT_rakkib : ∀ (ws : List Kalima), isqat (rakkibT ws) = rakkib ws
  | [] => rfl
  | w :: ws => by
    simp only [rakkibT, rakkib]
    by_cases h : run 0 (ibtida w) = 96
    · simp [h, isqat, ibtidaT_map]
    · simp only [h, ↓reduceIte]
      rw [rakkibAuxT_isqat ws _ [] 2, ibtidaT_map]

theorem silsila_rakkibT (ws : List Kalima) : (rakkibT ws).silsila.map (·.1) = (rakkib ws).silsila := by
  have := rakkibT_rakkib ws
  rw [← this]
  rfl

/-! ## ٣. اللا-متغيّر: صدقُ أصل كلّ رمز -/

/-- صدقُ وسم الرمز على الجملة `ws`. -/
def Sahih (ws : List Kalima) : Ramz → Prop
  | (a, .khaliya i j) => ∃ w, ws[i - 1]? = some w ∧ w.khalaya[j]? = some a
  | (a, .hadd) => a = 116
  | (a, .hamza) => a < 3 ∧ ∃ w, ws[0]? = some w ∧ w.wasl = true
  | (a, .tahrik i j) => ∃ w b, ws[i - 1]? = some w ∧ w.khalaya[j]? = some b ∧ a = 4 * (b / 4) + harakatIltiqa

theorem sahih_washm {ws : List Kalima} {i : Nat} {w : Kalima} (hw : ws[i - 1]? = some w) :
    ∀ r ∈ washm i w.khalaya 0, Sahih ws r := by
  intro r hr
  obtain ⟨j, hj, _, hget⟩ := mem_washm i w.khalaya 0 r hr
  obtain ⟨x, s⟩ := r
  simp only at hj
  subst hj
  exact ⟨w, hw, by simpa using hget⟩

theorem sahih_ibtidaFormT {ws : List Kalima} {w : Kalima} (hw : ws[0]? = some w) (hwasl : w.wasl = true) (b : Bool) :
    ∀ (l : List Ramz), (∀ r ∈ l, Sahih ws r) → ∀ r ∈ ibtidaFormT b l, Sahih ws r
  | [], _ => by simp [ibtidaFormT]
  | [a], h => by simpa [ibtidaFormT] using h
  | a :: m :: rest, h => by
    intro r hr
    by_cases hc : a.1 < 116 ∧ a.1 % 4 = 3
    · simp only [ibtidaFormT, hc, and_self, ↓reduceIte, List.mem_cons] at hr
      rcases hr with rfl | hr
      · exact ⟨waslHaraka_lt b m.1, w, hw, hwasl⟩
      · exact h r (by simp only [List.mem_cons]; exact hr)
    · simp only [ibtidaFormT, hc, ↓reduceIte] at hr
      exact h r hr

theorem sahih_ibtidaT {ws : List Kalima} {w : Kalima} (hw : ws[0]? = some w) : ∀ r ∈ ibtidaT w, Sahih ws r := by
  intro r hr
  unfold ibtidaT at hr
  split at hr
  · exact sahih_ibtidaFormT hw (by assumption) w.al _ (sahih_washm (i := 1) (by simpa using hw)) r hr
  · exact sahih_washm (i := 1) (by simpa using hw) r hr

/-- الخليّةُ المحرَّكة صادقةُ الوسم إذا صدق وسمُ أصلها. -/
theorem sahih_tahrik {ws : List Kalima} {a : Ramz} (ha : Sahih ws a) (hlt : a.1 < 116) :
    Sahih ws (4 * (a.1 / 4) + harakatIltiqa, tahrikAsl a.2) := by
  obtain ⟨x, s⟩ := a
  cases s with
  | khaliya i j =>
    obtain ⟨w, hw, hx⟩ := ha
    exact ⟨w, x, hw, hx, rfl⟩
  | hadd =>
    have : x = 116 := ha
    omega
  | hamza =>
    obtain ⟨hx, hw⟩ := ha
    refine ⟨?_, hw⟩
    show 4 * (x / 4) + harakatIltiqa < 3
    unfold harakatIltiqa
    omega
  | tahrik i j =>
    obtain ⟨w, b, hw, hb, hx⟩ := ha
    refine ⟨w, b, hw, hb, ?_⟩
    show 4 * (x / 4) + harakatIltiqa = 4 * (b / 4) + harakatIltiqa
    unfold harakatIltiqa at hx ⊢
    omega

theorem sahih_isqatHamzaT {ws : List Kalima} {l v l' : List Ramz} {s : Islah}
    (hl : ∀ r ∈ l, Sahih ws r) (hv : ∀ r ∈ v, Sahih ws r) (h : isqatHamzaT l v = some (l', s)) :
    ∀ r ∈ l', Sahih ws r := by
  have hcat : ∀ r ∈ l ++ v, Sahih ws r := by
    intro r hr
    rcases List.mem_append.1 hr with hr | hr
    · exact hl r hr
    · exact hv r hr
  have hcat' : ∀ r ∈ l.dropLast ++ v, Sahih ws r := by
    intro r hr
    rcases List.mem_append.1 hr with hr | hr
    · exact hl r (List.dropLast_subset l hr)
    · exact hv r hr
  unfold isqatHamzaT at h
  by_cases h0 : sakinAwwal (v.map (·.1)) = true
  · simp only [h0, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at h
    by_cases h1 : 1 ≤ run 0 (l.map (·.1)) ∧ run 0 (l.map (·.1)) ≤ 3
    · simp only [h1, and_self, ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨hl', _⟩ := h
      subst hl'
      exact hcat
    · simp only [h1, ↓reduceIte] at h
      by_cases h2 : run 0 (l.map (·.1)) = 4
      · simp only [h2, ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at h
        obtain ⟨hl', _⟩ := h
        subst hl'
        exact hcat'
      · simp only [h2, ↓reduceIte] at h
        by_cases h3 : 67 ≤ run 0 (l.map (·.1)) ∧ run 0 (l.map (·.1)) < 96
        · simp only [h3, and_self, ↓reduceIte] at h
          cases hlast : l.getLast? with
          | none => simp [hlast] at h
          | some a =>
            simp only [hlast] at h
            by_cases ha : a.1 < 116
            · simp only [ha, ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at h
              obtain ⟨hl', _⟩ := h
              subst hl'
              intro r hr
              rcases List.mem_append.1 hr with hr | hr
              · exact hl r (List.dropLast_subset l hr)
              · simp only [List.mem_cons] at hr
                rcases hr with rfl | hr
                · have hamem : a ∈ l := by
                    obtain ⟨ys, hys⟩ := List.getLast?_eq_some_iff.1 hlast
                    rw [hys]
                    simp
                  exact sahih_tahrik (hl a hamem) ha
                · exact hv r hr
            · simp [ha] at h
        · simp [h3] at h
  · simp [h0] at h

/-- **اللا-متغيّر يُحفظ في كلّ خطوة** من التركيب: إذا صدق وسمُ ما رُكّب، والكلماتُ الباقية ذيلُ الجملة من الكلمة `i`، صدق وسمُ السلسلة كلِّها. -/
theorem sahih_rakkibAuxT (ws₀ : List Kalima) : ∀ (ws : List Kalima) (l : List Ramz) (ms : List (Nat × Islah)) (i : Nat),
    1 ≤ i → ws₀.drop (i - 1) = ws → (∀ r ∈ l, Sahih ws₀ r) → ∀ r ∈ (rakkibAuxT l ms i ws).silsila, Sahih ws₀ r
  | [], l, ms, i, _, _, hl => by
    intro r hr
    exact hl r hr
  | w :: ws, l, ms, i, hi, hdrop, hl => by
    have hw : ws₀[i - 1]? = some w := by
      have := congrArg (fun t : List Kalima => t[0]?) hdrop
      simpa [List.getElem?_drop] using this
    have hws : ws₀.drop i = ws := by
      have := congrArg (List.drop 1) hdrop
      rw [List.drop_drop] at this
      rw [show i - 1 + 1 = i by omega] at this
      simpa using this
    have hwash := sahih_washm (ws := ws₀) hw
    by_cases hwasl : w.wasl = true
    · simp only [rakkibAuxT, hwasl, ↓reduceIte]
      cases hT : isqatHamzaT l (washm i w.khalaya 0) with
      | none => exact hl
      | some p =>
        obtain ⟨l', s⟩ := p
        have hl' := sahih_isqatHamzaT hl hwash hT
        by_cases h96 : run 0 (l'.map (·.1)) = 96
        · simp only [h96, ↓reduceIte]
          exact hl'
        · simp only [h96, ↓reduceIte]
          exact sahih_rakkibAuxT ws₀ ws l' (ms ++ [(i, s)]) (i + 1) (by omega) (by simpa using hws) hl'
    · simp only [Bool.not_eq_true] at hwasl
      simp only [rakkibAuxT, hwasl, Bool.false_eq_true, ↓reduceIte]
      have hcat : ∀ r ∈ l ++ (116, Asl.hadd) :: washm i w.khalaya 0, Sahih ws₀ r := by
        intro r hr
        rcases List.mem_append.1 hr with hr | hr
        · exact hl r hr
        · simp only [List.mem_cons] at hr
          rcases hr with rfl | hr
          · exact rfl
          · exact hwash r hr
      by_cases h1 : run 0 (l.map (·.1) ++ [116]) = 96
      · simp only [h1, ↓reduceIte]
        exact hl
      · simp only [h1, ↓reduceIte]
        by_cases h2 : run 0 (l.map (·.1) ++ 116 :: w.khalaya) = 96
        · simp only [h2, ↓reduceIte]
          exact hcat
        · simp only [h2, ↓reduceIte]
          exact sahih_rakkibAuxT ws₀ ws _ ms (i + 1) (by omega) (by simpa using hws) hcat

/-- **اللا-متغيّر على كلّ جملة**: كلُّ رمزٍ في سلسلة الوصل الموسومة صادقُ الأصل. -/
theorem sahih_rakkibT : ∀ (ws : List Kalima), ∀ r ∈ (rakkibT ws).silsila, Sahih ws r
  | [] => by intro r hr; simp [rakkibT] at hr
  | w :: ws => by
    have hw : (w :: ws)[0]? = some w := rfl
    simp only [rakkibT]
    by_cases h : run 0 (ibtida w) = 96
    · simp only [h, ↓reduceIte]
      exact sahih_ibtidaT hw
    · simp only [h, ↓reduceIte]
      exact sahih_rakkibAuxT (w :: ws) ws (ibtidaT w) [] 2 (by omega) rfl (sahih_ibtidaT hw)

/-! ## ٤. الموضع: من الرمز إلى المواضع الثلاثة والثمانين -/

/-- موضعُ الرمز `n` في السلسلة بعد ما قبله: `delta83` لموضع ما قبله ورمزِه (`Dal.Thulathiyya.mawdi_khatwa`). -/
theorem mawdi_ramz (s : List Nat) (n : Nat) (hn : n < s.length) :
    mawdiOf (s.take (n + 1)) = delta83 (mawdiOf (s.take n)) s[n] := by
  rw [List.take_add_one, List.getElem?_eq_getElem hn]
  exact mawdi_khatwa (s.take n) s[n]

/-- حكمُ الجملة وقفًا حكمُ موضعها الأخير (`Dal.Thulathiyya.mawdi_hukm`). -/
theorem hukm_jumla (ws : List Kalima) :
    f ((rakkibT ws).silsila.map (·.1)) = F83 (mawdiOf ((rakkibT ws).silsila.map (·.1))) :=
  mawdi_hukm _

/-- حكمُ الجملة الموسومة حكمُ `Dal.rakkib` بعينه. -/
theorem hukm_rakkib (ws : List Kalima) : f ((rakkibT ws).silsila.map (·.1)) = f (rakkib ws).silsila := by
  rw [silsila_rakkibT]

/-! ## ٥. على الشاهد -/

/-- «ذَهَبَ الْوَلَدُ» بخلايا القارئ (`qari --khalaya`: `92,4,104;0;0|55,112,52,69;1;1`): الكلمةُ الثانية بهمزة وصلٍ تسقط بعد متحرّك
(`Islah.la`)؛ أصولُ الرموز بأسمائها، ولا خلل، والحكمُ وقفًا مقبول. -/
def dhahaba : Kalima := ⟨[92, 4, 104], false, false⟩
def alwaladu : Kalima := ⟨[55, 112, 52, 69], true, true⟩

theorem shahid_washm :
    (rakkibT [dhahaba, alwaladu]).silsila =
      [(92, .khaliya 1 0), (4, .khaliya 1 1), (104, .khaliya 1 2),
       (55, .khaliya 2 0), (112, .khaliya 2 1), (52, .khaliya 2 2), (69, .khaliya 2 3)] ∧
    (rakkibT [dhahaba, alwaladu]).islahat = [(2, .la)] ∧ (rakkibT [dhahaba, alwaladu]).khalal = none ∧
    f ((rakkibT [dhahaba, alwaladu]).silsila.map (·.1)) = true := by decide +kernel

end JumlaMawdi
end Dal
