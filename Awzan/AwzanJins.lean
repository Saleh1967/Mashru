import Awzan.AwzanJumla

/-!
# الجنسُ بالمدخل: «المخصّص» مودَعًا للأجناس، والدلالاتُ الثلاث على السلالة (v12)

أمرُ المالك (2026-12-20): «بناء مودَع الأجناس بفصل مداخل المخصّص عن شواهده … انت استعمل المنهجية وابني البرهان».

## السند

* «المخصّص» المختوم في Alghanem (936c68e0…). كلُّ لفظٍ فيه وقوعُ جذرٍ في عقدة بنوع:
  * مدخل: اللفظُ المشروح.
  * موصوف: الاسمُ العامّ قبل صفته («امرأة فتخاء»).
  * شرح.
  * شاهد: شعرٌ أو آيةٌ أو مثل.
  * إسناد: اسمُ الراوي.
  والنوعُ من المحلّل (`madakhil.py`)، وهو مفحوصٌ لا مبرهن.
* ج3، السطر 371: «دلالة التضمن، وهي دلالة اللفظ على جزء المسمى، كدلالة الإنسان على الحيوان فقط».
  فالجنسُ جزءُ المسمّى، ودلالتُه عليه تضمّن.

## ما يُبرهن (لكلّ مودَع، لا على جدولٍ بعينه)

* `jins_sub_wuqu`: الجنسُ بالمدخل بعضُ العضويّة بالوقوع. فالفصلُ ينقص ولا يزيد.
* `shahid_la_yudkhil`: ما زيد من شرحٍ أو شاهدٍ أو إسناد لا يغيّر الجنس.
* `bila_madkhal_la_jins`: جذرٌ لم يرد مدخلًا ولا موصوفًا لا جنسَ له، ولو كثر وقوعُه.
* **السلالة** (`silsila`): العقدةُ ← أبوها ← … ما دام الأبُ أصغرَ رقمًا.
  * تتناقص (`silsila_tanaqus`)، فلا تدور (`silsila_nodup`).
* **الدلالاتُ الثلاث على السلالة**:
  * المسمّى الجنسيّ = السلالة ثمّ الفصل (`musamma`)، ومطابقتُه تمامُه (`mutabaqa_musamma`).
  * كلُّ جنسٍ في السلالة في تضمّنه (`jins_fi_tadammun`)، وبلا سلالةٍ لا تضمّن (`bila_jins_basit`).
  * والقابليّةُ المشهودة لجنسٍ في السلالة لازمٌ له (`qabiliyya_mawrutha`، من `iltizam_tamm`).
* **الحكمُ على القابليّة بالسلالة** (`hukmSilsila`):
  * ثلاثيّ: حقيقةٌ بشاهد، أو مجازٌ برخصةٍ مسمّاة (سببيّة، مسبّبيّة…)، أو لا حكم (`hukmSilsila_thulathi`).
  * لا يُسقطه طولُ السلالة (`wiratha_la_tusqit`).
  * ولا يغيّره شاهدٌ مزيد (`shahid_la_yughayyir`).
  * والغيابُ «لا حكم» لا امتناع (`ghiyab_laHukm`).

وهي خواصُّ النموذج المعلن على المودَع، لا برهانٌ على اللغة (المادّة ١٧).
-/

set_option autoImplicit false

namespace AwzanJins

open AwzanDalala AwzanJumla

/-- نوعُ اللفظ في العقدة. -/
inductive Naw | madkhal | mawsuf | sharh | shahid | isnad
  deriving DecidableEq, Repr

/-- وقوعُ جذرٍ في عقدةٍ بنوعه. -/
structure Waqi where
  uqda : Nat
  jidhr : Nat
  naw : Naw
  deriving DecidableEq, Repr

/-- ما يُدخل الجنس: المدخلُ والموصوف. -/
def yudkhil : Naw → Bool
  | .madkhal | .mawsuf => true
  | _ => false

/-- العضويّةُ بالوقوع (`RULE_M`): كلُّ عقدةٍ ورد فيها الجذر بأيّ نوع. -/
def wuqu (D : List Waqi) (r : Nat) : List Nat := (D.filter (fun m => m.jidhr == r)).map (·.uqda)

/-- الجنسُ بالمدخل: العُقَدُ التي الجذرُ فيها مدخلٌ أو موصوف. -/
def jins (D : List Waqi) (r : Nat) : List Nat :=
  (D.filter (fun m => m.jidhr == r && yudkhil m.naw)).map (·.uqda)

theorem jins_sub_wuqu (D : List Waqi) (r : Nat) : ∀ n ∈ jins D r, n ∈ wuqu D r := by
  intro n hn
  unfold jins at hn
  unfold wuqu
  rw [List.mem_map] at hn ⊢
  obtain ⟨m, hm, hmn⟩ := hn
  rw [List.mem_filter, Bool.and_eq_true] at hm
  exact ⟨m, List.mem_filter.mpr ⟨hm.1, hm.2.1⟩, hmn⟩

/-- **الشاهدُ لا يُدخل**: ما زيد من شرحٍ أو شاهدٍ أو إسناد لا يغيّر الجنس. -/
theorem shahid_la_yudkhil (D W : List Waqi) (r : Nat) (hW : ∀ m ∈ W, yudkhil m.naw = false) :
    jins (D ++ W) r = jins D r := by
  unfold jins
  have h : W.filter (fun m => m.jidhr == r && yudkhil m.naw) = [] := by
    rw [List.filter_eq_nil_iff]
    intro m hm
    simp [hW m hm]
  rw [List.filter_append, h, List.append_nil]

/-- **بلا مدخلٍ لا جنس**: جذرٌ لم يرد مدخلًا ولا موصوفًا لا جنسَ له، ولو كثر وقوعُه. -/
theorem bila_madkhal_la_jins (D : List Waqi) (r : Nat)
    (h : ∀ m ∈ D, m.jidhr = r → yudkhil m.naw = false) : jins D r = [] := by
  unfold jins
  rw [List.map_eq_nil_iff, List.filter_eq_nil_iff]
  intro m hm
  by_cases hr : m.jidhr = r
  · simp [hr, h m hm hr]
  · simp [hr]

/-! ## السلالة -/

/-- السلالة بوقود f: العقدةُ ثمّ سلالةُ أبيها، إلى الصفر. -/
def silsila (ab : Nat → Nat) : Nat → Nat → List Nat
  | 0, _ => []
  | _ + 1, 0 => []
  | f + 1, n + 1 => (n + 1) :: silsila ab f (ab (n + 1))

theorem silsila_le (ab : Nat → Nat) (hab : ∀ n, 0 < n → ab n < n) :
    ∀ f n x, x ∈ silsila ab f n → x ≤ n := by
  intro f
  induction f with
  | zero => intro n x hx; simp [silsila] at hx
  | succ f ih =>
    intro n x hx
    cases n with
    | zero => simp [silsila] at hx
    | succ k =>
      simp only [silsila, List.mem_cons] at hx
      rcases hx with hx | hx
      · omega
      · have h1 := ih _ _ hx
        have h2 := hab (k + 1) (by omega)
        omega

/-- **السلالةُ تتناقص**: كلُّ عقدةٍ أكبرُ رقمًا من كلّ ما بعدها، ما دام الأبُ أصغرَ رقمًا. -/
theorem silsila_tanaqus (ab : Nat → Nat) (hab : ∀ n, 0 < n → ab n < n) :
    ∀ f n, (silsila ab f n).Pairwise (· > ·) := by
  intro f
  induction f with
  | zero => intro n; simp [silsila]
  | succ f ih =>
    intro n
    cases n with
    | zero => simp [silsila]
    | succ k =>
      simp only [silsila, List.pairwise_cons]
      refine ⟨fun x hx => ?_, ih _⟩
      have h1 := silsila_le ab hab f _ x hx
      have h2 := hab (k + 1) (by omega)
      omega

/-- **السلالةُ لا تدور**. -/
theorem silsila_nodup (ab : Nat → Nat) (hab : ∀ n, 0 < n → ab n < n) (f n : Nat) : (silsila ab f n).Nodup :=
  (silsila_tanaqus ab hab f n).imp (fun h => Nat.ne_of_gt h)

/-! ## الدلالاتُ الثلاث على السلالة -/

/-- المسمّى الجنسيّ: السلالةُ ثمّ الفصل (ذرّةُ الجذر نفسِه). -/
def musamma (chain : List Nat) (r : Nat) : List Nat := chain ++ [r]

/-- المطابقةُ تمامُ المسمّى: الجنسُ ثمّ الفصل (`mutabaqa` من v10). -/
theorem mutabaqa_musamma (chain : List Nat) (r : Nat) : mutabaqa chain [r] = musamma chain r := rfl

/-- **الجنسُ في التضمّن** (ج3 السطر 371): كلُّ جنسٍ في السلالة جزءُ المسمّى. -/
theorem jins_fi_tadammun (chain : List Nat) (r : Nat) (h : chain ≠ []) :
    ∀ g ∈ chain, g ∈ tadammun (musamma chain r) := by
  intro g hg
  unfold tadammun musamma
  have hl : 2 ≤ (chain ++ [r]).length := by
    cases chain with
    | nil => exact absurd rfl h
    | cons a t => simp
  rw [if_pos hl]
  exact List.mem_append_left _ hg

/-- **بلا سلالةٍ لا تضمّن**: المسمّى بلا جنسٍ بسيط. -/
theorem bila_jins_basit (r : Nat) : tadammun (musamma [] r) = [] := rfl

/-- **القابليّةُ موروثةٌ بالالتزام**: قابليّةٌ مشهودةٌ لجنسٍ في السلالة لازمٌ للمسمّى، ما لم تكن منه. -/
theorem qabiliyya_mawrutha (L : List (Nat × Nat)) (chain : List Nat) (r g c : Nat)
    (hg : g ∈ chain) (hL : (g, c) ∈ L) (hc : c ∉ musamma chain r) : c ∈ iltizam L (musamma chain r) :=
  iltizam_tamm L (musamma chain r) g (List.mem_append_left _ hg) c hL hc

/-! ## الحكمُ على القابليّة بالسلالة (فوق الترخيص، المادّة ١٠) -/

/-- رخصةُ المجاز الأولى على السلالة لقابليّة c: اسمُها من R. -/
def rukhsa (R : List (Nat × Nat × String)) (chain : List Nat) (c : Nat) : Option String :=
  chain.findSome? (fun g => (R.find? (fun m => m.1 == g && m.2.1 == c)).map (·.2.2))

/-- Q: قابليّاتٌ مشهودة (جنس، قابليّة) لكلّ ربطٍ (فاعليّة، مفعوليّة، نعت…)؛ R: رخصُ مجازٍ مسمّاة. -/
def hukmSilsila (Q : List (Nat × Nat)) (R : List (Nat × Nat × String)) (chain : List Nat) (c : Nat) : Hukm :=
  if chain.any (fun g => Q.contains (g, c)) then .haqiqa
  else match rukhsa R chain c with
    | some n => .majaz n
    | none => .laHukm

theorem hukmSilsila_thulathi (Q : List (Nat × Nat)) (R : List (Nat × Nat × String)) (chain : List Nat) (c : Nat) :
    hukmSilsila Q R chain c = .haqiqa ∨ (∃ n, hukmSilsila Q R chain c = .majaz n) ∨
      hukmSilsila Q R chain c = .laHukm := by
  unfold hukmSilsila
  split
  · left; rfl
  · split
    · right; left; exact ⟨_, rfl⟩
    · right; right; rfl

/-- **الوراثةُ لا تُسقط**: ما شهد له جنسٌ في السلالة يبقى حقيقةً إذا طالت السلالة من أيّ جهة. -/
theorem wiratha_la_tusqit (Q : List (Nat × Nat)) (R : List (Nat × Nat × String)) (pre chain post : List Nat) (c : Nat)
    (h : hukmSilsila Q R chain c = .haqiqa) : hukmSilsila Q R (pre ++ chain ++ post) c = .haqiqa := by
  unfold hukmSilsila at h ⊢
  have hany : chain.any (fun g => Q.contains (g, c)) = true := by
    cases hb : chain.any (fun g => Q.contains (g, c)) with
    | true => rfl
    | false =>
      rw [hb] at h
      simp only [Bool.false_eq_true, if_false] at h
      split at h <;> simp at h
  have hall : (pre ++ chain ++ post).any (fun g => Q.contains (g, c)) = true := by
    simp only [List.any_append, hany, Bool.or_true, Bool.true_or]
  rw [if_pos hall]

/-- **الغيابُ لا حكم**: بلا شاهدٍ ولا رخصة فالحكمُ «لا حكم»، لا «ممتنع». -/
theorem ghiyab_laHukm (Q : List (Nat × Nat)) (R : List (Nat × Nat × String)) (chain : List Nat) (c : Nat)
    (hq : chain.any (fun g => Q.contains (g, c)) = false) (hr : rukhsa R chain c = none) :
    hukmSilsila Q R chain c = .laHukm := by
  unfold hukmSilsila
  rw [if_neg (by rw [hq]; exact Bool.false_ne_true), hr]

/-- **الشاهدُ المزيد لا يغيّر الحكم**: الحكمُ على سلالة الجنس بالمدخل لا يتغيّر بزيادة شرحٍ أو شاهدٍ أو إسناد. -/
theorem shahid_la_yughayyir (Q : List (Nat × Nat)) (R : List (Nat × Nat × String)) (D W : List Waqi) (r c : Nat)
    (hW : ∀ m ∈ W, yudkhil m.naw = false) :
    hukmSilsila Q R (jins (D ++ W) r) c = hukmSilsila Q R (jins D r) c := by
  rw [shahid_la_yudkhil D W r hW]

/-- **شاهدُ الرخصة المسمّاة** (`decide`): بلا قابليّةٍ مشهودة ومع رخصة «السببية» فالحكمُ مجازٌ باسمها. -/
theorem rukhsa_sababiyya : hukmSilsila [] [(5, 9, "السببية")] [5] 9 = .majaz "السببية" := by decide

end AwzanJins

#print axioms AwzanJins.jins_sub_wuqu
#print axioms AwzanJins.shahid_la_yudkhil
#print axioms AwzanJins.bila_madkhal_la_jins
#print axioms AwzanJins.silsila_tanaqus
#print axioms AwzanJins.silsila_nodup
#print axioms AwzanJins.jins_fi_tadammun
#print axioms AwzanJins.qabiliyya_mawrutha
#print axioms AwzanJins.hukmSilsila_thulathi
#print axioms AwzanJins.wiratha_la_tusqit
#print axioms AwzanJins.ghiyab_laHukm
#print axioms AwzanJins.shahid_la_yughayyir
#print axioms AwzanJins.rukhsa_sababiyya
