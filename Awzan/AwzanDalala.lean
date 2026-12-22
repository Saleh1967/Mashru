import Awzan.AwzanDayn

/-!
# الدلالاتُ الثلاث جبرًا (الشخصية ج3، السطر 371 من المودَع: «باعتبار الدالّ وحده»)

المعنى قائمةُ ذرّاتٍ معلَنة، يُنسب كلٌّ منها إلى سطرٍ من مودَع.

* **المطابقة**: دلالةُ اللفظ على تمام مسمّاه. ومسمّى المطويّ (جذر، قالب) أصلُ الجذر ثمّ دورُ القالب:
  `mutabaqa asl dawr = asl ++ dawr`. فالمادّةُ قبل الصيغة (`mutabaqa_prefix`).
* **التضمّن**: دلالتُه على جزء المسمّى، ولا جزءَ لبسيط. فهو ذرّاتُ المسمّى إن تركّب من اثنتين فأكثر
  (`tadammun_sub`، `tadammun_basit`).
* **الالتزام**: دلالتُه على لازمه الذهنيّ، وهو ما ينتقل إليه الذهن عند سماع اللفظ. فهو خطوةٌ واحدة على علاقة لوازم
  منتهية L، خارجَ المسمّى:
  * لكلّ لازمٍ شاهدٌ في L (`iltizam_shahid`).
  * وهو خارجُ المسمّى (`iltizam_kharij`).
  * وكلُّ لازمٍ في L من ذرّةٍ في المسمّى حاضر (`iltizam_tamm`).
* **لا تضمّنَ ولا التزامَ بلا مطابقة** (`la_dalala_bila_mutabaqa`).
* **على الليف**: اللفظُ ذو التحاليل تُحسب ثلاثيّتُه لكلّ تحليل، ولا يضيع منها شيء (`mem_dalalatLif`).
* **شاهدا النصّ**:
  * الإنسان: تضمّنُه الحيوانُ والناطق (`insan`).
  * الأسد: التزامُه الشجاعة (`asad`).
-/

set_option autoImplicit false

namespace AwzanDalala

/-- المطابقة: تمامُ المسمّى، أصلُ الجذر ثمّ دورُ القالب. -/
def mutabaqa (asl dawr : List Nat) : List Nat := asl ++ dawr

/-- التضمّن: أجزاءُ المسمّى المركّب. -/
def tadammun (M : List Nat) : List Nat := if 2 ≤ M.length then M else []

/-- الالتزام: اللازمُ الذهنيُّ خطوةً واحدة على L، خارجَ المسمّى. -/
def iltizam (L : List (Nat × Nat)) (M : List Nat) : List Nat :=
  (L.filter (fun e => decide (e.1 ∈ M) && !decide (e.2 ∈ M))).map Prod.snd

theorem mutabaqa_prefix (asl dawr : List Nat) : asl <+: mutabaqa asl dawr := List.prefix_append asl dawr

theorem tadammun_sub (M : List Nat) : ∀ x ∈ tadammun M, x ∈ M := by
  intro x hx
  unfold tadammun at hx
  split at hx
  · exact hx
  · simp at hx

theorem tadammun_basit (M : List Nat) (h : M.length ≤ 1) : tadammun M = [] := by
  unfold tadammun
  split
  · omega
  · rfl

theorem iltizam_shahid (L : List (Nat × Nat)) (M : List Nat) : ∀ y ∈ iltizam L M, ∃ x ∈ M, (x, y) ∈ L := by
  intro y hy
  unfold iltizam at hy
  rw [List.mem_map] at hy
  obtain ⟨e, he, hey⟩ := hy
  rw [List.mem_filter] at he
  obtain ⟨hL, hc⟩ := he
  simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true', decide_eq_false_iff_not] at hc
  subst hey
  exact ⟨e.1, hc.1, hL⟩

theorem iltizam_kharij (L : List (Nat × Nat)) (M : List Nat) : ∀ y ∈ iltizam L M, y ∉ M := by
  intro y hy
  unfold iltizam at hy
  rw [List.mem_map] at hy
  obtain ⟨e, he, hey⟩ := hy
  rw [List.mem_filter] at he
  simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true', decide_eq_false_iff_not] at he
  subst hey
  exact he.2.2

theorem iltizam_tamm (L : List (Nat × Nat)) (M : List Nat) :
    ∀ x ∈ M, ∀ y, (x, y) ∈ L → y ∉ M → y ∈ iltizam L M := by
  intro x hx y hL hy
  unfold iltizam
  rw [List.mem_map]
  refine ⟨(x, y), ?_, rfl⟩
  rw [List.mem_filter]
  simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true', decide_eq_false_iff_not]
  exact ⟨hL, hx, hy⟩

theorem la_dalala_bila_mutabaqa (L : List (Nat × Nat)) : tadammun [] = [] ∧ iltizam L [] = [] := by
  constructor
  · rfl
  · unfold iltizam
    have : L.filter (fun e => decide (e.1 ∈ ([] : List Nat)) && !decide (e.2 ∈ ([] : List Nat))) = [] := by
      rw [List.filter_eq_nil_iff]; intro e _; simp
    rw [this]; rfl

/-- ثلاثيّةُ الدلالات لتحليلٍ (أصل، دور). -/
def thulathiyya (L : List (Nat × Nat)) (a : List Nat × List Nat) : List Nat × List Nat × List Nat :=
  (mutabaqa a.1 a.2, tadammun (mutabaqa a.1 a.2), iltizam L (mutabaqa a.1 a.2))

/-- الدلالاتُ على ليف اللفظ. -/
def dalalatLif (L : List (Nat × Nat)) (F : List (List Nat × List Nat)) : List (List Nat × List Nat × List Nat) :=
  F.map (thulathiyya L)

theorem mem_dalalatLif (L : List (Nat × Nat)) (F : List (List Nat × List Nat)) (t : List Nat × List Nat × List Nat) :
    t ∈ dalalatLif L F ↔ ∃ a ∈ F, thulathiyya L a = t := List.mem_map

/-- شاهدُ النصّ: الإنسان = الحيوان (1) والناطق (2)؛ فمطابقتُه الاثنان، وتضمّنُه كلٌّ منهما. -/
theorem insan : mutabaqa [1] [2] = [1, 2] ∧ tadammun (mutabaqa [1] [2]) = [1, 2] := by decide

/-- شاهدُ النصّ: الأسد (3) يلزمه الشجاعة (4) ذهنًا، وليست من مسمّاه. -/
theorem asad : iltizam [(3, 4)] [3] = [4] ∧ tadammun [3] = [] := by decide

end AwzanDalala

#print axioms AwzanDalala.mutabaqa_prefix
#print axioms AwzanDalala.tadammun_sub
#print axioms AwzanDalala.tadammun_basit
#print axioms AwzanDalala.iltizam_shahid
#print axioms AwzanDalala.iltizam_kharij
#print axioms AwzanDalala.iltizam_tamm
#print axioms AwzanDalala.la_dalala_bila_mutabaqa
#print axioms AwzanDalala.mem_dalalatLif
#print axioms AwzanDalala.insan
#print axioms AwzanDalala.asad
