import Awzan.AwzanJins

/-!
# توسعةُ المودَع: الأنواعُ أسماءٌ كما في الملفّ، والعضويّةُ قائمةُ أنواعٍ من البيان (v13)

أمرُ المالك (2026-12-20): «اجعله ملفات قابل للتوسع».

* سطرُ `ajnas/wuqu.tsv.gz` هو (جذر، عقدة، نوع)، والنوعُ اسمٌ (`Satr`). فالنوعُ الجديد سطورٌ جديدة لا مُنشئٌ جديد.
* والعضويّةُ في `ajnas/manifest.json` اسمٌ وقائمةُ أنواع، وهي هنا `udwiyya K`.

ما يُبرهن لكلّ ملفٍّ ولكلّ قائمة أنواع:

* `udwiyya_ratiba`: زيادةُ الأنواع لا تُنقص العُقَد.
* `udwiyya_tard`: سطورٌ بأنواعٍ خارج القائمة لا تغيّر العضويّة.
* `jins_udwiyya`، `wuqu_udwiyya`: الجسرُ إلى `AwzanJins`. الجنسُ بالمدخل عضويّةُ ["madkhal", "mawsuf"]، والوقوعُ عضويّةُ الأنواع
  الخمسة. فمبرهناتُ v12 تصدق على الصيغة الطويلة.
-/

set_option autoImplicit false

namespace AwzanJins

/-- سطرٌ من `wuqu.tsv.gz`: جذر، وعقدة، ونوعٌ باسمه. -/
structure Satr where
  jidhr : Nat
  uqda : Nat
  naw : String
  deriving DecidableEq, Repr

/-- العضويّةُ بقائمة أنواع K: العُقَدُ التي ورد فيها الجذر بنوعٍ من K. -/
def udwiyya (K : List String) (D : List Satr) (r : Nat) : List Nat :=
  (D.filter (fun s => s.jidhr == r && K.contains s.naw)).map (·.uqda)

/-- **زيادةُ الأنواع لا تُنقص**: كلُّ عقدةٍ بقائمةٍ عقدةٌ بكلّ قائمةٍ تحويها. -/
theorem udwiyya_ratiba (K K' : List String) (h : ∀ k ∈ K, k ∈ K') (D : List Satr) (r : Nat) :
    ∀ n ∈ udwiyya K D r, n ∈ udwiyya K' D r := by
  intro n hn
  unfold udwiyya at hn ⊢
  rw [List.mem_map] at hn ⊢
  obtain ⟨s, hs, hsn⟩ := hn
  rw [List.mem_filter, Bool.and_eq_true] at hs
  refine ⟨s, List.mem_filter.mpr ⟨hs.1, ?_⟩, hsn⟩
  rw [Bool.and_eq_true]
  refine ⟨hs.2.1, ?_⟩
  have hk : s.naw ∈ K := by simpa using hs.2.2
  simpa using h _ hk

/-- **ما خرج عن القائمة لا يغيّر**: سطورٌ بأنواعٍ خارج K لا تغيّر العضويّة بـK. -/
theorem udwiyya_tard (K : List String) (D W : List Satr) (r : Nat) (hW : ∀ s ∈ W, s.naw ∉ K) :
    udwiyya K (D ++ W) r = udwiyya K D r := by
  unfold udwiyya
  have h : W.filter (fun s => s.jidhr == r && K.contains s.naw) = [] := by
    rw [List.filter_eq_nil_iff]
    intro s hs
    have : K.contains s.naw = false := by simpa using hW s hs
    rw [this, Bool.and_false]
    exact Bool.false_ne_true
  rw [List.filter_append, h, List.append_nil]

/-- اسمُ النوع في الملفّ. -/
def ismNaw : Naw → String
  | .madkhal => "madkhal"
  | .mawsuf => "mawsuf"
  | .sharh => "sharh"
  | .shahid => "shahid"
  | .isnad => "isnad"

def satrOf (m : Waqi) : Satr := ⟨m.jidhr, m.uqda, ismNaw m.naw⟩

theorem yudkhil_contains (k : Naw) : yudkhil k = ["madkhal", "mawsuf"].contains (ismNaw k) := by
  cases k <;> decide

theorem kull_contains (k : Naw) : ["madkhal", "mawsuf", "sharh", "shahid", "isnad"].contains (ismNaw k) = true := by
  cases k <;> decide

/-- **الجسر**: الجنسُ بالمدخل عضويّةُ ["madkhal", "mawsuf"] على سطور الملفّ. -/
theorem jins_udwiyya (D : List Waqi) (r : Nat) : jins D r = udwiyya ["madkhal", "mawsuf"] (D.map satrOf) r := by
  unfold jins udwiyya
  rw [List.filter_map, List.map_map]
  congr 1
  apply List.filter_congr
  intro m _
  simp only [Function.comp, satrOf, yudkhil_contains]

/-- **والوقوعُ** عضويّةُ الأنواع الخمسة. -/
theorem wuqu_udwiyya (D : List Waqi) (r : Nat) :
    wuqu D r = udwiyya ["madkhal", "mawsuf", "sharh", "shahid", "isnad"] (D.map satrOf) r := by
  unfold wuqu udwiyya
  rw [List.filter_map, List.map_map]
  congr 1
  apply List.filter_congr
  intro m _
  simp only [Function.comp, satrOf, kull_contains, Bool.and_true]

end AwzanJins

#print axioms AwzanJins.udwiyya_ratiba
#print axioms AwzanJins.udwiyya_tard
#print axioms AwzanJins.jins_udwiyya
#print axioms AwzanJins.wuqu_udwiyya
