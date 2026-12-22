import Awzan.AwzanDalala

/-!
# علاماتُ الإعراب الأصليّة والفرعيّة، وأثرُ العوامل المئة: معادلاتٌ منتهية

**العلامة** دالّةٌ من (الباب، الإعراب)، بنصّ قطر الندى (المودَع، الأسطر 76–94):

* **الأصل**: يُرفع بضمّة، ويُنصب بفتحة، ويُجرّ بكسرة، ويُجزم بحذف حركة.
* **وتنوب** الفرعيّةُ في سبعة أبواب:
  1. الأسماء الستّة.
  2. المثنّى.
  3. جمع المذكّر السالم.
  4. ما جُمع بألفٍ وتاءٍ مزيدتين.
  5. ما لا ينصرف.
  6. الأمثلة الخمسة.
  7. المضارع المعتلّ الآخر.
* **وتُقدَّر** في المقصور والمنقوص.

**المبرهنات:**

* `asl_asliyya`: الأصلُ علاماتُه الأصليّة في كلّ إعراب.
* `far_haqq`: كلُّ بابٍ مسمًّى يخالف الأصلَ في إعرابٍ واحدٍ على الأقلّ، فليس اسمًا فارغًا.
* `tamm`: لكلّ اسمٍ في الرفع والنصب والجرّ، ولكلّ مضارعٍ في الرفع والنصب والجزم، علامةٌ واحدة.
* `la_jarr_fil`، `la_jazm_ism`: لا جرَّ في فعل، ولا جزمَ في اسم.

**والعامل** يُكتب معادلةً تعطي كلَّ موضعٍ يعمل فيه إعرابَه (`atharOf`)، وجدولُ المئة مولَّدٌ من `awamil.tsv`
(البصمة 13bd6762…). وعليه:

* `athar_typed`: لا عاملَ في المئة يعطي فعلًا جرًّا ولا اسمًا جزمًا.
* `athar_known`: أثرُ كلِّ عاملٍ من المفردات الثلاثَ عشرة.
* `uslub_counts`، `athar_counts`: أعدادُ الجدول بعينها.
-/

set_option autoImplicit false
set_option maxRecDepth 100000

namespace AwzanIrab

inductive Irab | rafc | nasb | jarr | jazm
deriving DecidableEq, Repr

inductive Bab | asl | sitta | muthanna | jamMudhakkar | jamMuannath | mamnu | amthila | muctallAlif | muctallWY
  | maqsur | manqus
deriving DecidableEq, Repr

inductive Alama | damma | fatha | kasra | sukun | waw | alif | ya | thubutNun | hadhfNun | hadhfAkhir
  | dammaMuq | fathaMuq | kasraMuq
deriving DecidableEq, Repr

def irabs : List Irab := [.rafc, .nasb, .jarr, .jazm]
def babs : List Bab := [.asl, .sitta, .muthanna, .jamMudhakkar, .jamMuannath, .mamnu, .amthila, .muctallAlif, .muctallWY,
  .maqsur, .manqus]

/-- البابُ اسميّ؟ والأصلُ مشترك. -/
def ismB : Bab → Bool
  | .amthila | .muctallAlif | .muctallWY => false
  | _ => true

def filB : Bab → Bool
  | .asl | .amthila | .muctallAlif | .muctallWY => true
  | _ => false

def asliyya : Irab → Alama
  | .rafc => .damma | .nasb => .fatha | .jarr => .kasra | .jazm => .sukun

/-- **معادلةُ العلامة** (قطر الندى). -/
def alama : Bab → Irab → Option Alama
  | .asl, r => some (asliyya r)
  | .sitta, .rafc => some .waw | .sitta, .nasb => some .alif | .sitta, .jarr => some .ya
  | .muthanna, .rafc => some .alif | .muthanna, .nasb => some .ya | .muthanna, .jarr => some .ya
  | .jamMudhakkar, .rafc => some .waw | .jamMudhakkar, .nasb => some .ya | .jamMudhakkar, .jarr => some .ya
  | .jamMuannath, .rafc => some .damma | .jamMuannath, .nasb => some .kasra | .jamMuannath, .jarr => some .kasra
  | .mamnu, .rafc => some .damma | .mamnu, .nasb => some .fatha | .mamnu, .jarr => some .fatha
  | .amthila, .rafc => some .thubutNun | .amthila, .nasb => some .hadhfNun | .amthila, .jazm => some .hadhfNun
  | .muctallAlif, .rafc => some .dammaMuq | .muctallAlif, .nasb => some .fathaMuq | .muctallAlif, .jazm => some .hadhfAkhir
  | .muctallWY, .rafc => some .dammaMuq | .muctallWY, .nasb => some .fatha | .muctallWY, .jazm => some .hadhfAkhir
  | .maqsur, .rafc => some .dammaMuq | .maqsur, .nasb => some .fathaMuq | .maqsur, .jarr => some .kasraMuq
  | .manqus, .rafc => some .dammaMuq | .manqus, .nasb => some .fatha | .manqus, .jarr => some .kasraMuq
  | _, _ => none

theorem asl_asliyya : ∀ r : Irab, alama .asl r = some (asliyya r) := by intro r; rfl

theorem far_haqq : babs.all (fun b => b == .asl || irabs.any (fun r => alama b r != some (asliyya r))) = true := by decide

theorem tamm : babs.all (fun b => irabs.all (fun r =>
    !((ismB b && r != .jazm) || (filB b && r != .jarr)) || (alama b r).isSome)) = true := by decide

theorem la_jarr_fil : babs.all (fun b => ismB b || alama b .jarr == none) = true := by decide
theorem la_jazm_ism : babs.all (fun b => filB b || alama b .jazm == none) = true := by decide

/-! ## العواملُ المئة: (العامل، الأسلوب، الأثر) مولَّدٌ من المودَع -/

def awamil : List (String × String × String) := [
  ("إنّ", "الخبر", "NASB_RAF"),
  ("أنّ", "الخبر", "NASB_RAF"),
  ("كأنّ", "الخبر", "NASB_RAF"),
  ("لكنّ", "الخبر", "NASB_RAF"),
  ("ليت", "التمني", "NASB_RAF"),
  ("لعلّ", "الترجي", "NASB_RAF"),
  ("كان", "الخبر", "RAF_NASB"),
  ("أصبح", "الخبر", "RAF_NASB"),
  ("أضحى", "الخبر", "RAF_NASB"),
  ("أمسى", "الخبر", "RAF_NASB"),
  ("بات", "الخبر", "RAF_NASB"),
  ("صار", "الخبر", "RAF_NASB"),
  ("ظلّ", "الخبر", "RAF_NASB"),
  ("ليس", "الخبر", "RAF_NASB"),
  ("ما زال", "الخبر", "RAF_NASB"),
  ("ما برح", "الخبر", "RAF_NASB"),
  ("ما فتئ", "الخبر", "RAF_NASB"),
  ("ما انفكّ", "الخبر", "RAF_NASB"),
  ("ما دام", "الخبر", "RAF_NASB"),
  ("ظنَّ", "الخبر", "NASB_NASB"),
  ("حسب", "الخبر", "NASB_NASB"),
  ("خال", "الخبر", "NASB_NASB"),
  ("زعم", "الخبر", "NASB_NASB"),
  ("عدَّ", "الخبر", "NASB_NASB"),
  ("جعل", "الخبر", "NASB_NASB"),
  ("رأى", "الخبر", "NASB_NASB"),
  ("وجد", "الخبر", "NASB_NASB"),
  ("علم", "الخبر", "NASB_NASB"),
  ("درى", "الخبر", "NASB_NASB"),
  ("كاد", "الخبر", "RAF_TAWIL"),
  ("أوشك", "الخبر", "RAF_TAWIL"),
  ("عسى", "الخبر", "RAF_TAWIL"),
  ("طفق", "الخبر", "RAF_TAWIL"),
  ("شرع", "الخبر", "RAF_TAWIL"),
  ("بدأ", "الخبر", "RAF_TAWIL"),
  ("من", "الخبر", "JARR"),
  ("إلى", "الخبر", "JARR"),
  ("عن", "الخبر", "JARR"),
  ("على", "الخبر", "JARR"),
  ("في", "الخبر", "JARR"),
  ("الباء", "الخبر", "JARR"),
  ("اللام", "الخبر", "JARR"),
  ("الكاف", "الخبر", "JARR"),
  ("حتى (جر)", "الخبر", "JARR"),
  ("رُبَّ", "الخبر", "JARR"),
  ("مذ", "الخبر", "JARR"),
  ("منذ", "الخبر", "JARR"),
  ("خلا", "الخبر", "JARR_OR_NASB"),
  ("عدا", "الخبر", "JARR_OR_NASB"),
  ("حاشا", "الخبر", "JARR_OR_NASB"),
  ("الواو", "الخبر", "TABI"),
  ("الفاء", "الخبر", "TABI"),
  ("ثم", "الخبر", "TABI"),
  ("أو", "الخبر", "TABI"),
  ("أم", "الخبر", "TABI"),
  ("بل", "الخبر", "TABI"),
  ("لكن (عطف)", "الخبر", "TABI"),
  ("حتى (عطف)", "الخبر", "TABI"),
  ("لم", "الخبر", "JAZM_FIL"),
  ("لما", "الخبر", "JAZM_FIL"),
  ("لا الناهية", "الطلب", "JAZM_FIL"),
  ("لام الأمر", "الطلب", "JAZM_FIL"),
  ("أنْ", "الخبر", "NASB_FIL"),
  ("لن", "الخبر", "NASB_FIL"),
  ("كي", "الخبر", "NASB_FIL"),
  ("إذن", "الخبر", "NASB_FIL"),
  ("لام التعليل", "الخبر", "JARR_OR_NASB_FIL"),
  ("حتى (المصدرية)", "الخبر", "NASB_FIL"),
  ("فاء السببية", "الخبر", "NASB_FIL"),
  ("واو المعية", "الخبر", "NASB_FIL"),
  ("إنْ", "الخبر", "JAZM_FILAYN"),
  ("مَن", "الخبر", "JAZM_FILAYN"),
  ("ما", "الخبر", "JAZM_FILAYN"),
  ("مهما", "الخبر", "JAZM_FILAYN"),
  ("متى", "الخبر", "JAZM_FILAYN"),
  ("أين", "الخبر", "JAZM_FILAYN"),
  ("أينما", "الخبر", "JAZM_FILAYN"),
  ("أنى", "الخبر", "JAZM_FILAYN"),
  ("حيثما", "الخبر", "JAZM_FILAYN"),
  ("كيفما", "الخبر", "JAZM_FILAYN"),
  ("إذا", "الخبر", "NONE"),
  ("لو", "الخبر", "NONE"),
  ("لولا", "الخبر", "NONE"),
  ("لوما", "الخبر", "NONE"),
  ("الهمزة (أَ)", "الاستفهام", "NONE"),
  ("هل", "الاستفهام", "NONE"),
  ("مَن", "الاستفهام", "NONE"),
  ("ما", "الاستفهام", "NONE"),
  ("ماذا", "الاستفهام", "NONE"),
  ("أيّ", "الاستفهام", "NONE"),
  ("كم (استفهامية)", "الاستفهام", "NONE"),
  ("كيف", "الاستفهام", "NONE"),
  ("أين", "الاستفهام", "NONE"),
  ("متى", "الاستفهام", "NONE"),
  ("يا", "النداء", "NIDA"),
  ("أيا", "النداء", "NIDA"),
  ("هيا", "النداء", "NIDA"),
  ("آ", "النداء", "NIDA"),
  ("واو القسم", "الخبر", "JARR"),
  ("تاء القسم", "الخبر", "JARR")]

inductive Mawdi | ism | khabar | fil | fil2 | majrur | mafcul1 | mafcul2 | munada
deriving DecidableEq, Repr

def filM : Mawdi → Bool
  | .fil | .fil2 => true
  | _ => false

/-- **معادلةُ العامل**: الموضعُ المعمولُ فيه وإعرابُه. التابعُ يرث إعرابَ متبوعه، فلا موضعَ له هنا. -/
def atharOf : String → List (Mawdi × Irab)
  | "NASB_RAF" => [(.ism, .nasb), (.khabar, .rafc)]
  | "RAF_NASB" => [(.ism, .rafc), (.khabar, .nasb)]
  | "NASB_NASB" => [(.mafcul1, .nasb), (.mafcul2, .nasb)]
  | "RAF_TAWIL" => [(.ism, .rafc)]
  | "JARR" => [(.majrur, .jarr)]
  | "JARR_OR_NASB" => [(.majrur, .jarr), (.ism, .nasb)]
  | "JARR_OR_NASB_FIL" => [(.majrur, .jarr), (.fil, .nasb)]
  | "NASB_FIL" => [(.fil, .nasb)]
  | "JAZM_FIL" => [(.fil, .jazm)]
  | "JAZM_FILAYN" => [(.fil, .jazm), (.fil2, .jazm)]
  | "NIDA" => [(.munada, .nasb)]
  | _ => []

def codes : List String := ["JARR", "NONE", "RAF_NASB", "NASB_NASB", "JAZM_FILAYN", "TABI", "NASB_FIL", "NASB_RAF",
  "RAF_TAWIL", "JAZM_FIL", "NIDA", "JARR_OR_NASB", "JARR_OR_NASB_FIL"]

theorem athar_typed : awamil.all (fun a => (atharOf a.2.2).all (fun p =>
    if filM p.1 then p.2 != .jarr else p.2 != .jazm)) = true := by decide

theorem athar_known : awamil.all (fun a => codes.contains a.2.2) = true ∧ awamil.length = 100 := by decide

theorem athar_counts : codes.map (fun c => (awamil.filter (fun a => a.2.2 == c)).length) =
    [14, 14, 13, 10, 10, 8, 7, 6, 6, 4, 4, 3, 1] := by decide

theorem uslub_counts : ["الخبر", "الاستفهام", "النداء", "الطلب", "التمني", "الترجي"].map
    (fun u => (awamil.filter (fun a => a.2.1 == u)).length) = [82, 10, 4, 2, 1, 1] := by decide

end AwzanIrab

#print axioms AwzanIrab.asl_asliyya
#print axioms AwzanIrab.far_haqq
#print axioms AwzanIrab.tamm
#print axioms AwzanIrab.la_jarr_fil
#print axioms AwzanIrab.la_jazm_ism
#print axioms AwzanIrab.athar_typed
#print axioms AwzanIrab.athar_known
#print axioms AwzanIrab.athar_counts
#print axioms AwzanIrab.uslub_counts
