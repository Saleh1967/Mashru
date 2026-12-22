import Awzan.AwzanQawanin

/-!
# الربطُ بالكلمة بالترخيص الجبريّ المتدرّج من الخانات الـ116 (v15)

أمرُ المالك (2026-12-20): «إيجاد منهجية الترخيص الجبري المتدرج للربط بالكلمة … من حساب ليفي من 116 cv only».

## الكلمةُ بدائل

لكلّ حرفٍ قائمةُ **خيارات**، والخيارُ خاناتٌ متتالية:

* حرفٌ بحركة: [4c+v].
* شدّة: [4c+3، 4c+v].
* تنوين: [4c+v، 4·24+3].

وما لا علامةَ عليه فخياراتُه كلُّ ما يجوز له (`letter_alts`).

## السلّم

| الدرجة | الدالّة | الشرط |
|---|---|---|
| 0 الحامل | `daraja0` | في كلّ موضعٍ حاملٌ مشترك |
| 1 الخانة | `daraja1` | في كلّ موضعٍ خيارٌ مشترك؛ والتقاطعُ `taqatu` |
| 2 القانون | `daraja2 L` | لِلتقاطع إكمالٌ يرخّصه القانون L |
| 3 الطيّ | `daraja3 L T` | وفي الطيّات T (`fold r p` لجذرٍ وقالب) إكمالٌ من إكمالات التقاطع مرخَّص |

## ما يُبرهن (لكلّ بدائل ولكلّ قانون)

* `d3_d2`، `d2_d1`، `d1_d0`: **السلّمُ متداخل**، فكلُّ درجةٍ تقتضي ما تحتها.
* `la_takhmin`: **لا تخمين**، فكلُّ إكمالٍ للتقاطع إكمالٌ لكلٍّ من الكلمتين.
* `layf_mushtarak`: وما رخّصه القانونُ منه في ليف كلٍّ منهما.

والشواهدُ (`fahd_*`) بالقانون نفسِه (`rawStepC conflict`، وختمِ الوقف)، على «فهد» رسمًا من المخصّص، و«فَهْد» و«فْهَد» من
AWN.
-/

set_option autoImplicit false

namespace AwzanRabt116

open AwzanQanun AwzanQawanin

abbrev Khiyar := List Nat
abbrev Badail := List (List Khiyar)

/-- حواملُ الخيار. -/
def hamil (o : Khiyar) : List Nat := o.map (· / 4)

/-- التقاطع: الخياراتُ المشتركة موضعًا موضعًا. -/
def taqatu : Badail → Badail → Badail
  | a :: as, b :: bs => (a.filter (fun o => b.contains o)) :: taqatu as bs
  | _, _ => []

/-- كلُّ إكمالٍ: خيارٌ من كلّ موضعٍ متّصلةً خاناتُه. -/
def ikmalat : Badail → List (List Nat)
  | [] => [[]]
  | a :: as => a.flatMap (fun o => (ikmalat as).map (fun s => o ++ s))

def mawdi0 (a b : List Khiyar) : Bool := a.any (fun o => b.any (fun o' => hamil o == hamil o'))

def daraja0 : Badail → Badail → Bool
  | a :: as, b :: bs => mawdi0 a b && daraja0 as bs
  | [], [] => true
  | _, _ => false

def daraja1 (A B : Badail) : Bool := A.length == B.length && (taqatu A B).all (fun a => !a.isEmpty)

def daraja2 (L : List Nat → Bool) (A B : Badail) : Bool := daraja1 A B && (ikmalat (taqatu A B)).any L

def daraja3 (L : List Nat → Bool) (T : List (List Nat)) (A B : Badail) : Bool :=
  daraja2 L A B && T.any (fun s => L s && (ikmalat (taqatu A B)).contains s)

theorem d3_d2 (L : List Nat → Bool) (T : List (List Nat)) (A B : Badail) (h : daraja3 L T A B = true) :
    daraja2 L A B = true := by
  unfold daraja3 at h
  rw [Bool.and_eq_true] at h
  exact h.1

theorem d2_d1 (L : List Nat → Bool) (A B : Badail) (h : daraja2 L A B = true) : daraja1 A B = true := by
  unfold daraja2 at h
  rw [Bool.and_eq_true] at h
  exact h.1

theorem d1_d0 : ∀ (A B : Badail), daraja1 A B = true → daraja0 A B = true
  | [], [], _ => rfl
  | [], _ :: _, h => by simp [daraja1] at h
  | _ :: _, [], h => by simp [daraja1] at h
  | a :: as, b :: bs, h => by
    unfold daraja1 at h
    simp only [Bool.and_eq_true, beq_iff_eq, List.length_cons, Nat.add_right_cancel_iff] at h
    obtain ⟨hl, hall⟩ := h
    simp only [taqatu, List.all_cons, Bool.and_eq_true] at hall
    obtain ⟨hne, hrest⟩ := hall
    have h0 : mawdi0 a b = true := by
      unfold mawdi0
      rw [List.any_eq_true]
      have : (a.filter (fun o => b.contains o)) ≠ [] := by simpa using hne
      obtain ⟨o, ho⟩ := List.exists_mem_of_ne_nil _ this
      rw [List.mem_filter] at ho
      refine ⟨o, ho.1, ?_⟩
      rw [List.any_eq_true]
      exact ⟨o, by simpa using ho.2, by simp⟩
    have h1 : daraja1 as bs = true := by
      unfold daraja1
      simp only [Bool.and_eq_true, beq_iff_eq]
      exact ⟨hl, hrest⟩
    simp only [daraja0, h0, d1_d0 as bs h1, Bool.and_self]

/-- **لا تخمين**: كلُّ إكمالٍ للتقاطع إكمالٌ لكلٍّ منهما، ما دام عددُ الحروف واحدًا. -/
theorem la_takhmin : ∀ (A B : Badail), A.length = B.length →
    ∀ s ∈ ikmalat (taqatu A B), s ∈ ikmalat A ∧ s ∈ ikmalat B
  | [], [], _, s, hs => by simp [taqatu, ikmalat] at hs; subst hs; simp [ikmalat]
  | [], _ :: _, hl, _, _ => by simp at hl
  | _ :: _, [], hl, _, _ => by simp at hl
  | a :: as, b :: bs, hl, s, hs => by
    simp only [List.length_cons, Nat.add_right_cancel_iff] at hl
    simp only [taqatu, ikmalat, List.mem_flatMap, List.mem_map, List.mem_filter] at hs
    obtain ⟨o, ⟨hoa, hob⟩, t, ht, rfl⟩ := hs
    obtain ⟨hta, htb⟩ := la_takhmin as bs hl t ht
    refine ⟨?_, ?_⟩
    · simp only [ikmalat, List.mem_flatMap, List.mem_map]
      exact ⟨o, hoa, t, hta, rfl⟩
    · simp only [ikmalat, List.mem_flatMap, List.mem_map]
      exact ⟨o, by simpa using hob, t, htb, rfl⟩

/-- **الليفُ المشترك**: ما رخّصه القانونُ من إكمالات التقاطع مرخَّصٌ في ليف كلٍّ منهما. -/
theorem layf_mushtarak (L : List Nat → Bool) (A B : Badail) (hl : A.length = B.length) (s : List Nat)
    (hs : s ∈ ikmalat (taqatu A B)) (hL : L s = true) :
    (s ∈ ikmalat A ∧ L s = true) ∧ (s ∈ ikmalat B ∧ L s = true) := by
  obtain ⟨ha, hb⟩ := la_takhmin A B hl s hs
  exact ⟨⟨ha, hL⟩, ⟨hb, hL⟩⟩

/-! ## الشواهد بالقانون نفسِه -/

/-- القانون على خانات NABT: يُترجم الحاملُ إلى ترتيب SLGE، ويُشترط ختمُ الوقف. -/
def qanun (s : List Nat) : Bool := finalWaqf (runC conflict 0 (s.map toSlge))

/-- رسمُ «فهد» من المخصّص بلا علامة: خياراتُ `letter_alts` بالطبقة 2 كما يخرجها v7 (ف=19، ه=25، د=7). -/
def fahdRasm : Badail :=
  [[[76], [77], [78], [79], [79, 76], [79, 77], [79, 78]],
   [[100], [101], [102], [103], [103, 100], [103, 101], [103, 102]],
   [[28], [29], [30], [31], [31, 28], [31, 29], [31, 30], [28, 99], [29, 99], [30, 99], [31, 28, 99], [31, 29, 99],
    [31, 30, 99]]]

/-- «فَهْد» من AWN: فتحةٌ على الفاء، وسكونٌ على الهاء، والدالُ بلا علامة. -/
def fahdAWN : Badail :=
  [[[76]], [[103]],
   [[28], [29], [30], [31], [31, 28], [31, 29], [31, 30], [28, 99], [29, 99], [30, 99], [31, 28, 99], [31, 29, 99],
    [31, 30, 99]]]

/-- «فْهَد»: سكونٌ في الابتداء. -/
def fahdSakin : Badail := [[[79]], [[100]], [[28], [29], [30], [31]]]

/-- «فَهْد» تبلغ الطيّ: طيُّ الجذر (ف ه د) في قالب فَعْل الموقوف [76، 103، 31] من إكمالاتها، ومرخَّص. -/
theorem fahd_tayy : daraja3 qanun [[76, 103, 31]] fahdRasm fahdAWN = true := by decide

/-- و«فْهَد» تبلغ الخانة ولا تبلغ القانون: الابتداءُ بالسكون ميت (`ibtida_no_sukun`). -/
theorem fahd_sakin : daraja1 fahdRasm fahdSakin = true ∧ daraja2 qanun fahdRasm fahdSakin = false := by decide

end AwzanRabt116

#print axioms AwzanRabt116.d3_d2
#print axioms AwzanRabt116.d2_d1
#print axioms AwzanRabt116.d1_d0
#print axioms AwzanRabt116.la_takhmin
#print axioms AwzanRabt116.layf_mushtarak
#print axioms AwzanRabt116.fahd_tayy
#print axioms AwzanRabt116.fahd_sakin
