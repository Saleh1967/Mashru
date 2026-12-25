/-
  AwzanFasl.lean — الفصلُ المشهود وسلّمُ المراتب بالتداخل (`PREREG_v17.md`).

  **أ. الفصلُ إصابةُ الفروق** (من المرفق «أوزان 19»): M تميّز x من y إذا كان فيها مقدّمةٌ لـx ليست لـy.

  * `la_tamyiz_bila_fasl`: لا تمييزَ لمن كانت مقدّماتُه كلُّها لمنافسه. وهذا «ما اختلفا في فصلٍ فهما اثنان» معكوسًا.
  * `kull_yumayyiz`، `ziyada_la_tusqit`، `fasl_mawjud`: مقدّماتُ x كلُّها فصلٌ متى وُجد لكلّ منافسٍ فرق، والزيادةُ لا تُسقط فصلًا.

  **ب. القاعدة R**: الموروثُ من الشجرة يُقلب بشاهدين من أسرتين مستقلّتين إذا لم يشهد له شاهد، ويتعارض بهما إذا شهد له واحد.

  * `qalb_bishahidayn`: لا قلبَ إلّا بشاهدين للمنافس، ولا شاهدَ للموروث.
  * `kam_sahb`: السحبُ يمحو صوتَ أسرته وحدها.
  * `thabat_iff`: القلبُ يثبت لسحب كلّ أسرةٍ بمفردها إذا وفقط إذا شهدت الأسرُ الثلاث.
  * `sarima_aadiyya`: كلُّ قلبٍ صارمٍ قلبٌ عاديّ.
  * `sahb_al_munafis_la_yuhdith`: سحبُ شاهدٍ للمنافس لا يُحدث قلبًا.
  * `tafkik_alfaqid`: تفكيكُ الفاقد في المرفق صادقٌ لكلّ أعدادٍ صحيحة، فلا يشهد لنظامٍ بعينه.

  **ج. التداخل**: s يتداخل في r إذا كان ما اجتمع في صنفٍ من s مجتمعًا في صنفٍ من r. وهذا «الجزءُ أصغرُ من الكلّ» على المودَع.

  * `tadakhul_mutaaddi`: التداخلُ متعدٍّ، فالسلسلةُ المتداخلة خطوةً خطوةً متداخلةٌ كلُّها.
  * `muwaffaq_yatadakhal`: بعد التوفيق يتداخل المرشّحُ في أبيه تداخلًا تامًّا، لكلّ اختيارٍ للأب.
  * `muwaffaq_la_yashab`: والتوفيقُ لا يسحب شيئًا ممّا كان أبوه أبَ صنفه.

  الوسم: مبرهن (لكلّ). ولا يُبرهن هنا أنّ قاعدةً ما صوابٌ في اللغة (م17).
-/
set_option autoImplicit false

namespace AwzanFasl

/-! ## أ. الفصلُ إصابةُ الفروق -/

section Fasl
variable {P : Type}

/-- M تميّز x من y: فيها مقدّمةٌ لـx ليست لـy. -/
def yumayyiz (M Ax Ay : List P) : Prop := ∃ p ∈ M, p ∈ Ax ∧ p ∉ Ay

/-- **لا تمييزَ بلا فصل**: مَن كانت مقدّماتُه كلُّها لمنافسه لا تميّزه منه مجموعةٌ من مقدّماته. -/
theorem la_tamyiz_bila_fasl (M Ax Ay : List P) (hM : ∀ p ∈ M, p ∈ Ax) (h : ∀ p ∈ Ax, p ∈ Ay) :
    ¬ yumayyiz M Ax Ay := by
  intro ⟨p, hp, hx, hy⟩
  exact hy (h p (hM p hp))

/-- مقدّماتُ x كلُّها تميّزها متى كان لها فرقٌ عن منافسها. -/
theorem kull_yumayyiz (Ax Ay : List P) (h : ∃ p ∈ Ax, p ∉ Ay) : yumayyiz Ax Ax Ay := by
  obtain ⟨p, hp, hy⟩ := h
  exact ⟨p, hp, hp, hy⟩

/-- **الزيادةُ لا تُسقط التمييز**. -/
theorem ziyada_la_tusqit (M M' Ax Ay : List P) (h : ∀ p ∈ M, p ∈ M') (hm : yumayyiz M Ax Ay) :
    yumayyiz M' Ax Ay := by
  obtain ⟨p, hp, hx, hy⟩ := hm
  exact ⟨p, h p hp, hx, hy⟩

/-- الفصلُ ضدّ المنافسين كلّهم: M تقطع كلَّ فرق. -/
def fasl (M Ax : List P) (Rivals : List (List P)) : Prop := ∀ Ay ∈ Rivals, yumayyiz M Ax Ay

/-- **الفصلُ موجود** إذا كان لكلّ منافسٍ فرق: ومقدّماتُ x كلُّها فصل. -/
theorem fasl_mawjud (Ax : List P) (Rivals : List (List P)) (h : ∀ Ay ∈ Rivals, ∃ p ∈ Ax, p ∉ Ay) :
    fasl Ax Ax Rivals :=
  fun Ay hy => kull_yumayyiz Ax Ay (h Ay hy)

/-- **ولا فصلَ** إذا كان منافسٌ واحدٌ يحمل مقدّماتِ x كلَّها. -/
theorem la_fasl (M Ax : List P) (Rivals : List (List P)) (hM : ∀ p ∈ M, p ∈ Ax)
    (h : ∃ Ay ∈ Rivals, ∀ p ∈ Ax, p ∈ Ay) : ¬ fasl M Ax Rivals := by
  intro hf
  obtain ⟨Ay, hy, hsub⟩ := h
  exact la_tamyiz_bila_fasl M Ax Ay hM hsub (hf Ay hy)

end Fasl

/-! ## ب. القاعدة R والسحب -/

inductive Fia | dhat | mana
deriving DecidableEq, Repr

def akhar : Fia → Fia
  | .dhat => .mana
  | .mana => .dhat

/-- شهاداتُ الأسر الثلاث المستقلّة عن الشجرة: WN-ملفّ، وAR-وزن، وMK-صيغة. -/
structure Shuhud where
  wn : Option Fia
  ar : Option Fia
  mukh : Option Fia
deriving DecidableEq, Repr

def bi (o : Option Fia) (v : Fia) : Nat := if o = some v then 1 else 0

/-- عددُ الأسر الشاهدة لقيمة. -/
def kam (w : Shuhud) (v : Fia) : Nat := bi w.wn v + bi w.ar v + bi w.mukh v

inductive Natija | mawruth | maqlub (v : Fia) | taarud
deriving DecidableEq, Repr

/-- **القاعدة R** للموروث v. -/
def qaida (v : Fia) (w : Shuhud) : Natija :=
  if 2 ≤ kam w (akhar v) then (if kam w v = 0 then .maqlub (akhar v) else .taarud) else .mawruth

/-- **والصارمة**: لا يُقلب إلّا بأسرتين من خارج WordNet كلّه (AR وMK). -/
def qaidaSarima (v : Fia) (w : Shuhud) : Natija :=
  if w.ar = some (akhar v) ∧ w.mukh = some (akhar v) then
    (if kam w v = 0 then .maqlub (akhar v) else .taarud)
  else .mawruth

inductive Usra | wn | ar | mukh
deriving DecidableEq, Repr

/-- السحب: تُمحى شهادةُ أسرة. -/
def sahb : Usra → Shuhud → Shuhud
  | .wn, w => { w with wn := none }
  | .ar, w => { w with ar := none }
  | .mukh, w => { w with mukh := none }

/-- شهادةُ الأسرة f. -/
def haql : Usra → Shuhud → Option Fia
  | .wn, w => w.wn
  | .ar, w => w.ar
  | .mukh, w => w.mukh

/-- **السحبُ يمحو صوتَ أسرته وحدها**: ما بعد السحب مع صوت المسحوبة هو ما قبله. -/
theorem bi_none (v : Fia) : bi none v = 0 := by simp [bi]

theorem kam_sahb (f : Usra) (w : Shuhud) (v : Fia) : kam (sahb f w) v + bi (haql f w) v = kam w v := by
  cases f <;> simp only [sahb, kam, haql, bi_none] <;> omega

/-- **لا قلبَ إلّا بشاهدين للمنافس، ولا شاهدَ للموروث**. -/
theorem qalb_bishahidayn (v u : Fia) (w : Shuhud) (h : qaida v w = .maqlub u) :
    u = akhar v ∧ 2 ≤ kam w u ∧ kam w v = 0 := by
  unfold qaida at h
  split at h
  · split at h
    · injection h with h; subst h; exact ⟨rfl, by assumption, by assumption⟩
    · exact absurd h (by simp)
  · exact absurd h (by simp)

theorem kam_le_3 (w : Shuhud) (v : Fia) : kam w v ≤ 3 := by
  unfold kam bi; split <;> split <;> split <;> omega

/-- القلبُ يثبت لكلّ سحب: يبقى بعد سحب كلّ أسرةٍ بمفردها. -/
def thabit (v : Fia) (w : Shuhud) : Prop :=
  qaida v (sahb .wn w) = .maqlub (akhar v) ∧ qaida v (sahb .ar w) = .maqlub (akhar v) ∧
  qaida v (sahb .mukh w) = .maqlub (akhar v)

/-- **القلبُ ثابتٌ إذا وفقط إذا شهدت الأسرُ الثلاث**. -/
theorem thabat_iff (v : Fia) (w : Shuhud) (h : qaida v w = .maqlub (akhar v)) :
    thabit v w ↔ kam w (akhar v) = 3 := by
  unfold thabit
  obtain ⟨a, b, c⟩ := w
  revert h
  cases v <;> cases a <;> (try rename_i x; cases x) <;> cases b <;> (try rename_i x; cases x) <;>
    cases c <;> (try rename_i x; cases x) <;> decide

/-- **كلُّ قلبٍ صارمٍ قلبٌ عاديّ**. -/
theorem sarima_aadiyya (v u : Fia) (w : Shuhud) (h : qaidaSarima v w = .maqlub u) : qaida v w = .maqlub u := by
  obtain ⟨a, b, c⟩ := w
  revert h
  cases v <;> cases u <;> cases a <;> (try rename_i x; cases x) <;> cases b <;> (try rename_i x; cases x) <;>
    cases c <;> (try rename_i x; cases x) <;> decide

/-- **سحبُ شاهدٍ للمنافس لا يُحدث قلبًا**: إذا لم يكن مقلوبًا، وكانت الأسرةُ المسحوبةُ تشهد للمنافس، فلا قلبَ بعد سحبها. -/
theorem sahb_al_munafis_la_yuhdith (v : Fia) (w : Shuhud) (f : Usra)
    (hf : (f = .wn ∧ w.wn = some (akhar v)) ∨ (f = .ar ∧ w.ar = some (akhar v)) ∨ (f = .mukh ∧ w.mukh = some (akhar v)))
    (h : qaida v w ≠ .maqlub (akhar v)) : qaida v (sahb f w) ≠ .maqlub (akhar v) := by
  obtain ⟨a, b, c⟩ := w
  revert h hf
  cases f <;> cases v <;> cases a <;> (try rename_i x; cases x) <;> cases b <;> (try rename_i x; cases x) <;>
    cases c <;> (try rename_i x; cases x) <;> decide

/-- **تفكيكُ الفاقد في المرفق صادقٌ لكلّ أعداد**: N−H = (N−C)+(C−D)+(D−H) هويّةٌ حسابيّة، فبرهانُها لا يشهد لنظام. -/
theorem tafkik_alfaqid (N C D H : Int) : N - H = (N - C) + (C - D) + (D - H) := by omega

/-! ## ج. التداخل والتوفيق -/

section Tadakhul
variable {I : Type}

/-- s يتداخل في r على W: ما اجتمعا في صنفٍ من s اجتمعا في صنفٍ من r. -/
def yatadakhal (s r : I → Option Nat) (W : List I) : Prop :=
  ∀ a ∈ W, ∀ b ∈ W, s a ≠ none → s a = s b → r a = r b

/-- **التداخلُ متعدٍّ** إذا كان ما عُيِّن في s معيَّنًا في r. -/
theorem tadakhul_mutaaddi (s r q : I → Option Nat) (W : List I) (h1 : yatadakhal s r W) (h2 : yatadakhal r q W)
    (hr : ∀ a ∈ W, s a ≠ none → r a ≠ none) : yatadakhal s q W := by
  intro a ha b hb hs he
  exact h2 a ha b hb (hr a ha hs) (h1 a ha b hb hs he)

/-- التوفيق: m أبٌ مختارٌ لكلّ صنف، وما خالف أبوه أبَ صنفه سُحب («الفصلُ لا ينقض الجنس»). -/
def muwaffaq (s r : I → Option Nat) (m : Nat → Option Nat) (a : I) : Option Nat :=
  match s a with
  | none => none
  | some c => if r a = m c then some c else none

/-- **الموفَّقُ يتداخل في أبيه تداخلًا تامًّا**، لكلّ اختيارٍ للأب. -/
theorem muwaffaq_yatadakhal (s r : I → Option Nat) (m : Nat → Option Nat) (W : List I) :
    yatadakhal (muwaffaq s r m) r W := by
  intro a _ b _ hn he
  unfold muwaffaq at hn he
  cases hsa : s a with
  | none => simp [hsa] at hn
  | some c =>
    cases hsb : s b with
    | none =>
        simp only [hsa, hsb] at hn he
        by_cases hra : r a = m c
        · rw [if_pos hra] at he; exact absurd he (by simp)
        · rw [if_neg hra] at hn; exact absurd rfl hn
    | some d =>
        simp only [hsa, hsb] at hn he
        by_cases hra : r a = m c
        · by_cases hrb : r b = m d
          · rw [if_pos hra, if_pos hrb] at he
            injection he with hcd
            subst hcd
            rw [hra, hrb]
          · rw [if_pos hra, if_neg hrb] at he; exact absurd he (by simp)
        · rw [if_neg hra] at hn; exact absurd rfl hn

/-- **والتوفيقُ لا يسحب شيئًا** ممّا كان الأبُ المختارُ أبَ صنفه. -/
theorem muwaffaq_la_yashab (s r : I → Option Nat) (m : Nat → Option Nat) (W : List I)
    (hm : ∀ a ∈ W, ∀ c, s a = some c → m c = r a) : ∀ a ∈ W, muwaffaq s r m a = s a := by
  intro a ha
  unfold muwaffaq
  cases hs : s a with
  | none => rfl
  | some c => simp [hm a ha c hs]

end Tadakhul

end AwzanFasl
