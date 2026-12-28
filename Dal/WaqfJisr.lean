import Dal.WaqfSibawayhi
import Dal.Thulathiyya

/-!
# جسرُ سطح الوقف إلى قانون الوقف على الخلايا (`Dal/WaqfJisr.lean`)

**الطلب.** قولُ المالك في الجلسة (2026-12-26، 20:30 بتوقيت عمّان)، وصدرُه سؤالُ البنّاء ألصقه: «سطحُ الوقف (Dal/WaqfSibawayhi.lean:
الرومُ والإشمامُ والتضعيفُ والهاءُ والتاء) على ضابطٍ مجمَّد غيرُ موصولٍ بقانون الوقف على الخلايا — قرارُ وصله لك.» ثمّ قولُه: «اوصله موافق».

**ما يوصَل.** الطرفُ الأوّل سطحُ سيبويه (`Dal/WaqfSibawayhi.lean`، على ضابطٍ مجمَّد، لا يُعدَّل هنا ولا يُستورد منه إلّا تعريفاتُه): مدخلُه
`Kalima` (الحرفُ الأخير، والتنوين، وتحرّكُ ما قبل الآخر، وحالُ الآخر في الوصل، ووجهُ الوقف) ومخرجُه `kalam : Daraja`. والطرفُ الثاني قانونُ
المالك على الخلايا (`SLGE.Law.δ` و`Fwasl` و`Fwaqf`): الكلمةُ خلايا `4·حامل + حالة`، والجذعُ ما قبل الآخر حالةً من حالات الآلة `q0`.

**الجسر** (تعييناتُ البنّاء كلُّها، لا نصُّ الباب):
- **صورةُ الوصل** `suraWasl`: الآخرُ بحالته (الرفعُ ضمّة 1، النصبُ فتحة 0، الجرُّ كسرة 2)، والتنوينُ نونًا ساكنة (59) بعده؛ وحاملُ هاء التأنيث
  وتاء الجمع والتاء الملحقة التاءُ (18) في الوصل؛ والياءُ بعد الكسرة: الحاملُ مكسورًا ثمّ ياءٌ ساكنة (47) رفعًا وجرًّا، ومفتوحة (44) نصبًا،
  ومنوَّنًا رفعًا وجرًّا تسقط الياءُ وتبقى الكسرةُ والنون («قاضٍ»).
- **صورةُ الوقف** `suraWaqf` بكلّ وجه، أو `none`: الإسكانُ ساكنُ الحامل؛ والتضعيفُ ساكنان؛ والألفُ (نصبًا وحده) فتحةٌ ثمّ ألفٌ ساكنة (11)؛
  والواوُ أو الياءُ ضمّةٌ ثمّ واوٌ ساكنة (115) رفعًا، وكسرةٌ ثمّ ياءٌ ساكنة (47) جرًّا؛ والهاءُ الحاملُ بحاله ثمّ هاءٌ ساكنة (7)؛ والتاءُ تاءٌ
  ساكنة (75)؛ وهاءُ التأنيث هاءٌ ساكنة (7) أو تاءٌ ساكنة؛ وحذفُ الياء ساكنُ ما قبلها، وإثباتُها كسرةٌ ثمّ ياءٌ ساكنة. و**الرومُ والإشمامُ**
  `none`: لا تحملهما الخلايا (حركةٌ مختلَسة، وإشمامُ الشفتين)، وهو حدُّ الجسر لا حكمٌ عليهما. و`none` أيضًا لما لا يمكن في الآخر بتعيين الباب
  (`mumkin`): التاءُ في غير التاء، والواوُ والياءُ بعد النصب، وحذفُ الياء وإثباتُها في غير الياء، والألفُ بعد غير النصب (ألفُ الوقف ألفُ
  التنوين)، والتضعيفُ والواوُ والياءُ والتاءُ في الياء بعد الكسرة.
- **ما قبل الآخر متحرّك** (`qablMut`): حالةُ الجذع بعد حركةٍ قصيرة (1، 2، 3)؛ وما سواها من حالات الوصل (4 بعد مدّ، 6–34 بعد مدٍّ وساكن،
  67–95 بعد ساكنٍ مُغلِق) ساكنُ ما قبل الآخر.
- **الجذعُ موصولٌ بالآخر** (`jidhrSalih`): حالتُه تقبل الوصل (`Fwasl q0`) وصورةُ الوصل مقبولةٌ منه (`Fwasl (run q0 (suraWasl …))`).
- **المقبولُ عند سيبويه** (`maqbulS`): `maqbul` و`lugha` معًا — ما يحكيه البابُ عن بعض العرب مقبولٌ عندهم، فيُطلب من القانون قبولُه أيضًا.

**ما بُرهن** (كلُّه على الشاهد: `decide +kernel` على الحالات المبلوغة `mablughHalat` والحوامل التسعة والعشرين والجدول؛ وعمومُ `salama` على
كلّ سلسلةٍ قائمٌ على `run_mablugh`، فهو «لكلّ» على هذا الجدول وعلى تعيينات الصور أعلاه):
- **السلامة** (`salimaB`، خمسون مبرهنةً `salima_<آخر>_<وجه>` ثمّ `salima_kull` و`salama`): كلُّ وجهٍ يقبله البابُ (مقبولًا أو لغةً) وله صورةٌ على
  الخلايا، بعد جذعٍ موصولٍ بآخره، يقبله قانونُ الوقف على الخلايا؛ وقبولُه هو `F83` على موضعه من المواضع الثلاثة والثمانين (`mawdi_hukm`).
  ولا يصدق بلا شرط الجذع: من حالة الابتداء أو الحدّ (0، 37، 38–66) الساكنُ أوّلَ الكلمة ممتنعٌ عند القانون والبابُ يقبل الإسكان (`bila_jidhr`).
- **القانونُ أخشن** (`akhshan`): ثلاثةُ شواهدَ يحكم البابُ فيها بالخطأ وتقبلها الخلايا — التضعيفُ بعد المدّ («كِتَابّ»، البابُ: لا تضعيفَ بعد ساكن
  س17838؛ والخلايا لا تفرّق المدَّ من الساكن في التضعيف)، والإسكانُ في المنوَّن نصبًا («زَيْدًا» ساكنَ الدال؛ البابُ: تلحقه الألف س17783)، وحذفُ
  الياء في المنوَّن نصبًا («قَاضِيًا» بحذفها). فالقانونُ لا يُغني عن الباب في الوقف، وهو ما يسكت عنه الحكمُ الثلاثيّ هناك.
- **الاتّفاق** (`ittifaq`): التضعيفُ بعد ساكنٍ مُغلِق («عَمْرّ») يردّه القانون (96) ويخطّئه الباب («لم يضعفوا نحو عمرو وزيد»، س17838).
- **حيث يسكت الباب** (`sukut`): تضعيفُ هاء التأنيث بعد ساكنٍ لا حكمَ له عند الباب والقانونُ يردّه.
- **الجدول** (`jadwal_600`، `maqbula_105`، `bila_sura_14`): مدخلاتُ الباب 600، يقبل منها 105، أربعةَ عشرَ منها بلا صورةٍ على الخلايا وكلُّها
  رومٌ أو إشمام؛ وواحدٌ وتسعون لها صورة، وفيها كلِّها السلامة.

**حدُّه.** الصورُ تعيينٌ (أعلاه)، والشعرُ (`shir`) لم يُوصل، والرومُ والإشمامُ خارج الخلايا، والجذعُ حالةٌ لا كلمةٌ من معجم؛ والجسرُ لا يصل
سطحَ الوقف بالقارئ ولا بالمحرّك؛ و`Dal/WaqfSibawayhi.lean` على ضابطه المجمَّد لم يُمسّ (بصمتُه في `tahaqquq/test_waqf.py`).
-/

namespace Dal
namespace WaqfJisr

open SLGE.Law Dal.WaqfSibawayhi Dal.ThulathiyyaShuhud Dal.Thulathiyya

/-! ## ١. الصورُ على الخلايا (تعيين) -/

/-- حالُ الآخر في الوصل خليّةً: الرفعُ ضمّة، والنصبُ فتحة، والجرُّ كسرة. -/
def halaWasl : Haraka → Nat
  | .raf => 1
  | .nasb => 0
  | .jarr => 2

/-- حاملُ الآخر: التاءُ (18) في هاء التأنيث وتاء الجمع والتاء الملحقة، وإلّا الحاملُ المعطى. -/
def hamilAkhir (ak : Akhir) (k : Nat) : Nat :=
  match ak with
  | .haTaanith | .taJam | .taMulhaqa => 18
  | _ => k

/-- التنوينُ نونًا ساكنة. -/
def tanwinN (m : Bool) : List Nat := if m then [59] else []

/-- صورةُ الآخر في الوصل بعد الجذع. -/
def suraWasl (ak : Akhir) (m : Bool) (h : Haraka) (k : Nat) : List Nat :=
  match ak with
  | .yaBaadKasra =>
    match h, m with
    | .nasb, true => [4 * k + 2, 44, 59]
    | .nasb, false => [4 * k + 2, 44]
    | _, true => [4 * k + 2, 59]
    | _, false => [4 * k + 2, 47]
  | _ => [4 * hamilAkhir ak k + halaWasl h] ++ tanwinN m

/-- صورةُ الوقف بالوجه بعد الجذع، أو `none` حيث لا صورة. -/
def suraWaqf (ak : Akhir) (h : Haraka) (w : Wajh) (k : Nat) : Option (List Nat) :=
  let c := hamilAkhir ak k
  match ak, w with
  | .yaBaadKasra, .hadhfYa => some [4 * k + 3]
  | .yaBaadKasra, .ithbatYa => some [4 * k + 2, 47]
  | .yaBaadKasra, .alif => if h == .nasb then some [4 * k + 2, 44, 11] else none
  | .yaBaadKasra, .iskan => some [4 * k + 2, 47]
  | .yaBaadKasra, .ha => some [4 * k + 2, 44, 7]
  | .yaBaadKasra, _ => none
  | .haTaanith, .ha => some [7]
  | .haTaanith, .ta => some [75]
  | .haTaanith, .iskan => some [75]
  | .haTaanith, .alif => if h == .nasb then some [72, 11] else none
  | .haTaanith, .tadif => some [75, 75]
  | .haTaanith, _ => none
  | _, .iskan => some [4 * c + 3]
  | _, .tadif => some [4 * c + 3, 4 * c + 3]
  | _, .alif => if h == .nasb then some [4 * c, 11] else none
  | _, .wawAwYa =>
    match h with
    | .raf => some [4 * c + 1, 115]
    | .jarr => some [4 * c + 2, 47]
    | .nasb => none
  | _, .ha => some [4 * c + halaWasl h, 7]
  | _, .ta => match ak with | .taJam | .taMulhaqa => some [75] | _ => none
  | _, _ => none

/-- ما قبل الآخر متحرّك ⟺ حالةُ الجذع بعد حركةٍ قصيرة (تعيين). -/
def qablMut (q0 : Nat) : Bool := 1 ≤ q0 && q0 ≤ 3

/-- مدخلُ الباب من الجذع والآخر. -/
def kalimaOf (q0 : Nat) (ak : Akhir) (m : Bool) (h : Haraka) (w : Wajh) : Kalima :=
  ⟨ak, m, qablMut q0, h, w⟩

/-- الجذعُ موصولٌ بالآخر: حالتُه تقبل الوصل، وصورةُ الوصل مقبولةٌ منه. -/
def jidhrSalih (q0 : Nat) (ak : Akhir) (m : Bool) (h : Haraka) (k : Nat) : Bool :=
  Fwasl q0 && Fwasl (run q0 (suraWasl ak m h k))

/-- ما يقبله الباب: مقبولٌ أو لغة. -/
def maqbulS (d : Daraja) : Bool := d == .maqbul || d == .lugha

def akhirs : List Akhir := [.sahih, .haTaanith, .taJam, .taMulhaqa, .yaBaadKasra]
def harakat : List Haraka := [.raf, .nasb, .jarr]
def awjuh : List Wajh := [.alif, .wawAwYa, .iskan, .ishmam, .rawm, .tadif, .ha, .ta, .hadhfYa, .ithbatYa]

/-- حالاتُ الجذع الموصول: المبلوغةُ التي تقبل الوصل. -/
def judhurMawsula : List Nat := mablughHalat.filter Fwasl

theorem judhur_60 : judhurMawsula.length = 60 := by decide

/-! ## ٢. السلامة: ما يقبله الباب وله صورةٌ يقبله القانون -/

/-- السلامةُ لآخرٍ ووجه، على كلّ جذعٍ موصولٍ وحاملٍ وتنوينٍ وحال. -/
def salimaB (ak : Akhir) (w : Wajh) : Bool :=
  judhurMawsula.all fun q0 => (List.range 29).all fun k => [true, false].all fun m => harakat.all fun h =>
    match suraWaqf ak h w k with
    | none => true
    | some v => !(maqbulS (kalam (kalimaOf q0 ak m h w)) && jidhrSalih q0 ak m h k) || Fwaqf (run q0 v)

theorem salima_sahih_alif : salimaB .sahih .alif = true := by decide +kernel
theorem salima_sahih_wawAwYa : salimaB .sahih .wawAwYa = true := by decide +kernel
theorem salima_sahih_iskan : salimaB .sahih .iskan = true := by decide +kernel
theorem salima_sahih_ishmam : salimaB .sahih .ishmam = true := by decide +kernel
theorem salima_sahih_rawm : salimaB .sahih .rawm = true := by decide +kernel
theorem salima_sahih_tadif : salimaB .sahih .tadif = true := by decide +kernel
theorem salima_sahih_ha : salimaB .sahih .ha = true := by decide +kernel
theorem salima_sahih_ta : salimaB .sahih .ta = true := by decide +kernel
theorem salima_sahih_hadhfYa : salimaB .sahih .hadhfYa = true := by decide +kernel
theorem salima_sahih_ithbatYa : salimaB .sahih .ithbatYa = true := by decide +kernel
theorem salima_haTaanith_alif : salimaB .haTaanith .alif = true := by decide +kernel
theorem salima_haTaanith_wawAwYa : salimaB .haTaanith .wawAwYa = true := by decide +kernel
theorem salima_haTaanith_iskan : salimaB .haTaanith .iskan = true := by decide +kernel
theorem salima_haTaanith_ishmam : salimaB .haTaanith .ishmam = true := by decide +kernel
theorem salima_haTaanith_rawm : salimaB .haTaanith .rawm = true := by decide +kernel
theorem salima_haTaanith_tadif : salimaB .haTaanith .tadif = true := by decide +kernel
theorem salima_haTaanith_ha : salimaB .haTaanith .ha = true := by decide +kernel
theorem salima_haTaanith_ta : salimaB .haTaanith .ta = true := by decide +kernel
theorem salima_haTaanith_hadhfYa : salimaB .haTaanith .hadhfYa = true := by decide +kernel
theorem salima_haTaanith_ithbatYa : salimaB .haTaanith .ithbatYa = true := by decide +kernel
theorem salima_taJam_alif : salimaB .taJam .alif = true := by decide +kernel
theorem salima_taJam_wawAwYa : salimaB .taJam .wawAwYa = true := by decide +kernel
theorem salima_taJam_iskan : salimaB .taJam .iskan = true := by decide +kernel
theorem salima_taJam_ishmam : salimaB .taJam .ishmam = true := by decide +kernel
theorem salima_taJam_rawm : salimaB .taJam .rawm = true := by decide +kernel
theorem salima_taJam_tadif : salimaB .taJam .tadif = true := by decide +kernel
theorem salima_taJam_ha : salimaB .taJam .ha = true := by decide +kernel
theorem salima_taJam_ta : salimaB .taJam .ta = true := by decide +kernel
theorem salima_taJam_hadhfYa : salimaB .taJam .hadhfYa = true := by decide +kernel
theorem salima_taJam_ithbatYa : salimaB .taJam .ithbatYa = true := by decide +kernel
theorem salima_taMulhaqa_alif : salimaB .taMulhaqa .alif = true := by decide +kernel
theorem salima_taMulhaqa_wawAwYa : salimaB .taMulhaqa .wawAwYa = true := by decide +kernel
theorem salima_taMulhaqa_iskan : salimaB .taMulhaqa .iskan = true := by decide +kernel
theorem salima_taMulhaqa_ishmam : salimaB .taMulhaqa .ishmam = true := by decide +kernel
theorem salima_taMulhaqa_rawm : salimaB .taMulhaqa .rawm = true := by decide +kernel
theorem salima_taMulhaqa_tadif : salimaB .taMulhaqa .tadif = true := by decide +kernel
theorem salima_taMulhaqa_ha : salimaB .taMulhaqa .ha = true := by decide +kernel
theorem salima_taMulhaqa_ta : salimaB .taMulhaqa .ta = true := by decide +kernel
theorem salima_taMulhaqa_hadhfYa : salimaB .taMulhaqa .hadhfYa = true := by decide +kernel
theorem salima_taMulhaqa_ithbatYa : salimaB .taMulhaqa .ithbatYa = true := by decide +kernel
theorem salima_yaBaadKasra_alif : salimaB .yaBaadKasra .alif = true := by decide +kernel
theorem salima_yaBaadKasra_wawAwYa : salimaB .yaBaadKasra .wawAwYa = true := by decide +kernel
theorem salima_yaBaadKasra_iskan : salimaB .yaBaadKasra .iskan = true := by decide +kernel
theorem salima_yaBaadKasra_ishmam : salimaB .yaBaadKasra .ishmam = true := by decide +kernel
theorem salima_yaBaadKasra_rawm : salimaB .yaBaadKasra .rawm = true := by decide +kernel
theorem salima_yaBaadKasra_tadif : salimaB .yaBaadKasra .tadif = true := by decide +kernel
theorem salima_yaBaadKasra_ha : salimaB .yaBaadKasra .ha = true := by decide +kernel
theorem salima_yaBaadKasra_ta : salimaB .yaBaadKasra .ta = true := by decide +kernel
theorem salima_yaBaadKasra_hadhfYa : salimaB .yaBaadKasra .hadhfYa = true := by decide +kernel
theorem salima_yaBaadKasra_ithbatYa : salimaB .yaBaadKasra .ithbatYa = true := by decide +kernel

/-- السلامةُ لكلّ آخرٍ ووجه. -/
theorem salima_kull : ∀ (ak : Akhir) (w : Wajh), salimaB ak w = true
  | .sahih, .alif => salima_sahih_alif
  | .sahih, .wawAwYa => salima_sahih_wawAwYa
  | .sahih, .iskan => salima_sahih_iskan
  | .sahih, .ishmam => salima_sahih_ishmam
  | .sahih, .rawm => salima_sahih_rawm
  | .sahih, .tadif => salima_sahih_tadif
  | .sahih, .ha => salima_sahih_ha
  | .sahih, .ta => salima_sahih_ta
  | .sahih, .hadhfYa => salima_sahih_hadhfYa
  | .sahih, .ithbatYa => salima_sahih_ithbatYa
  | .haTaanith, .alif => salima_haTaanith_alif
  | .haTaanith, .wawAwYa => salima_haTaanith_wawAwYa
  | .haTaanith, .iskan => salima_haTaanith_iskan
  | .haTaanith, .ishmam => salima_haTaanith_ishmam
  | .haTaanith, .rawm => salima_haTaanith_rawm
  | .haTaanith, .tadif => salima_haTaanith_tadif
  | .haTaanith, .ha => salima_haTaanith_ha
  | .haTaanith, .ta => salima_haTaanith_ta
  | .haTaanith, .hadhfYa => salima_haTaanith_hadhfYa
  | .haTaanith, .ithbatYa => salima_haTaanith_ithbatYa
  | .taJam, .alif => salima_taJam_alif
  | .taJam, .wawAwYa => salima_taJam_wawAwYa
  | .taJam, .iskan => salima_taJam_iskan
  | .taJam, .ishmam => salima_taJam_ishmam
  | .taJam, .rawm => salima_taJam_rawm
  | .taJam, .tadif => salima_taJam_tadif
  | .taJam, .ha => salima_taJam_ha
  | .taJam, .ta => salima_taJam_ta
  | .taJam, .hadhfYa => salima_taJam_hadhfYa
  | .taJam, .ithbatYa => salima_taJam_ithbatYa
  | .taMulhaqa, .alif => salima_taMulhaqa_alif
  | .taMulhaqa, .wawAwYa => salima_taMulhaqa_wawAwYa
  | .taMulhaqa, .iskan => salima_taMulhaqa_iskan
  | .taMulhaqa, .ishmam => salima_taMulhaqa_ishmam
  | .taMulhaqa, .rawm => salima_taMulhaqa_rawm
  | .taMulhaqa, .tadif => salima_taMulhaqa_tadif
  | .taMulhaqa, .ha => salima_taMulhaqa_ha
  | .taMulhaqa, .ta => salima_taMulhaqa_ta
  | .taMulhaqa, .hadhfYa => salima_taMulhaqa_hadhfYa
  | .taMulhaqa, .ithbatYa => salima_taMulhaqa_ithbatYa
  | .yaBaadKasra, .alif => salima_yaBaadKasra_alif
  | .yaBaadKasra, .wawAwYa => salima_yaBaadKasra_wawAwYa
  | .yaBaadKasra, .iskan => salima_yaBaadKasra_iskan
  | .yaBaadKasra, .ishmam => salima_yaBaadKasra_ishmam
  | .yaBaadKasra, .rawm => salima_yaBaadKasra_rawm
  | .yaBaadKasra, .tadif => salima_yaBaadKasra_tadif
  | .yaBaadKasra, .ha => salima_yaBaadKasra_ha
  | .yaBaadKasra, .ta => salima_yaBaadKasra_ta
  | .yaBaadKasra, .hadhfYa => salima_yaBaadKasra_hadhfYa
  | .yaBaadKasra, .ithbatYa => salima_yaBaadKasra_ithbatYa

/-- **السلامة على كلّ سلسلة**: جذعٌ `u` موصولٌ بآخره، ووجهٌ يقبله الباب وله صورةٌ `v`: القانونُ يقبل `u ++ v` وقفًا، وقبولُه قبولُ موضعه
    من المواضع الثلاثة والثمانين. -/
theorem salama (u : List Nat) (k : Nat) (hk : k < 29) (ak : Akhir) (m : Bool) (h : Haraka) (w : Wajh)
    (hs : jidhrSalih (run 0 u) ak m h k = true)
    (hd : maqbulS (kalam (kalimaOf (run 0 u) ak m h w)) = true)
    {v : List Nat} (hv : suraWaqf ak h w k = some v) :
    f (u ++ v) = true ∧ F83 (mawdiOf (u ++ v)) = true := by
  have hq : run 0 u ∈ judhurMawsula := by
    have hF : Fwasl (run 0 u) = true := by
      have := hs
      simp only [jidhrSalih, Bool.and_eq_true] at this
      exact this.1
    exact List.mem_filter.2 ⟨run_mablugh u, hF⟩
  have h1 := List.all_eq_true.1 (salima_kull ak w) _ hq
  have h2 := List.all_eq_true.1 h1 k (List.mem_range.2 hk)
  have h3 := List.all_eq_true.1 h2 m (by cases m <;> simp)
  have h4 := List.all_eq_true.1 h3 h (by cases h <;> simp [harakat])
  rw [hv] at h4
  simp only [hd, hs, Bool.and_self, Bool.not_true, Bool.false_or] at h4
  have hf : f (u ++ v) = true := by
    unfold f
    rw [SLGE.Law.run_append]
    exact h4
  exact ⟨hf, by rw [← mawdi_hukm]; exact hf⟩

/-- **بلا شرط الجذع لا سلامة**: من الابتداء، الإسكانُ في الحرف الصحيح يقبله الباب والقانونُ يردّه (الساكنُ أوّلَ الكلمة ممتنع). -/
theorem bila_jidhr :
    maqbulS (kalam (kalimaOf 0 .sahih false .raf .iskan)) = true ∧ suraWaqf .sahih .raf .iskan 26 = some [107] ∧
    Fwaqf (run 0 [107]) = false ∧ jidhrSalih 0 .sahih false .raf 26 = false := by decide +kernel

/-! ## ٣. القانونُ أخشن، والاتّفاق، والسكوت -/

/-- الجذوعُ الثلاثة: «كِتَا» (بعد مدّ: 4)، «زَيْ» (بعد ساكنٍ مُغلِق: 78)، «قَا» (بعد مدّ: 4). -/
def kita : List Nat := [34, 72, 11]
def zay : List Nat := [76, 47]
def qa : List Nat := [28, 11]

/-- **القانونُ أخشن من الباب**: ثلاثةُ أوجهٍ يخطّئها الباب وتقبلها الخلايا — «كِتَابّ» بالتضعيف بعد المدّ، و«زَيْدًا» بالإسكان، و«قَاضِيًا» بحذف
    الياء. -/
theorem akhshan :
    (run 0 kita = 4 ∧ jidhrSalih (run 0 kita) .sahih false .nasb 26 = true ∧
      kalam (kalimaOf (run 0 kita) .sahih false .nasb .tadif) = .khata ∧
      suraWaqf .sahih .nasb .tadif 26 = some [107, 107] ∧ f (kita ++ [107, 107]) = true) ∧
    (run 0 zay = 78 ∧ jidhrSalih (run 0 zay) .sahih true .nasb 17 = true ∧
      kalam (kalimaOf (run 0 zay) .sahih true .nasb .iskan) = .khata ∧
      suraWaqf .sahih .nasb .iskan 17 = some [71] ∧ f (zay ++ [71]) = true) ∧
    (run 0 qa = 4 ∧ jidhrSalih (run 0 qa) .yaBaadKasra true .nasb 12 = true ∧
      kalam (kalimaOf (run 0 qa) .yaBaadKasra true .nasb .hadhfYa) = .khata ∧
      suraWaqf .yaBaadKasra .nasb .hadhfYa 12 = some [51] ∧ f (qa ++ [51]) = true) := by decide +kernel

/-- الجذعُ «عَمْ»: بعد ساكنٍ مُغلِق (94). -/
def am : List Nat := [12, 111]

/-- **الاتّفاق**: التضعيفُ بعد ساكنٍ مُغلِق («عَمْرّ») يخطّئه الباب (س17838) ويردّه القانون. -/
theorem ittifaq :
    run 0 am = 94 ∧ jidhrSalih (run 0 am) .sahih false .raf 15 = true ∧
    kalam (kalimaOf (run 0 am) .sahih false .raf .tadif) = .khata ∧
    suraWaqf .sahih .raf .tadif 15 = some [63, 63] ∧ f (am ++ [63, 63]) = false ∧ run 0 (am ++ [63, 63]) = 96 := by
  decide +kernel

/-- **حيث يسكت الباب يحكم القانون**: تضعيفُ هاء التأنيث بعد ساكنٍ «لا حكم» عند الباب، والقانونُ يردّه. -/
theorem sukut :
    jidhrSalih (run 0 am) .haTaanith false .raf 0 = true ∧
    kalam (kalimaOf (run 0 am) .haTaanith false .raf .tadif) = .laHukm ∧
    suraWaqf .haTaanith .raf .tadif 0 = some [75, 75] ∧ f (am ++ [75, 75]) = false := by decide +kernel

/-! ## ٤. الجدول: مدخلاتُ الباب الستّمئة -/

/-- مدخلاتُ الباب كلُّها (5 أواخر × التنوين × تحرّكُ ما قبل الآخر × 3 أحوال × 10 أوجه). -/
def jadwal : List Kalima :=
  akhirs.flatMap fun ak => [true, false].flatMap fun m => [true, false].flatMap fun qm =>
    harakat.flatMap fun h => awjuh.map fun w => ⟨ak, m, qm, h, w⟩

theorem jadwal_600 : jadwal.length = 600 := by decide +kernel

/-- يقبل الباب 105 مدخلًا. -/
theorem maqbula_105 : (jadwal.filter fun x => maqbulS (kalam x)).length = 105 := by decide +kernel

/-- أربعةَ عشرَ من المقبول بلا صورةٍ على الخلايا، وكلُّها رومٌ أو إشمام. -/
theorem bila_sura_14 :
    (jadwal.filter fun x => maqbulS (kalam x) && (suraWaqf x.akhir x.haraka x.wajh 0).isNone).length = 14 ∧
    (jadwal.all fun x => !(maqbulS (kalam x) && (suraWaqf x.akhir x.haraka x.wajh 0).isNone) ||
      (x.wajh == .rawm || x.wajh == .ishmam)) = true := by decide +kernel

/-- الرومُ والإشمامُ بلا صورةٍ في كلّ آخرٍ وحالٍ وحامل. -/
theorem rawm_ishmam_bila_sura (ak : Akhir) (h : Haraka) (k : Nat) :
    suraWaqf ak h .rawm k = none ∧ suraWaqf ak h .ishmam k = none := by
  cases ak <;> exact ⟨rfl, rfl⟩

/-- وجودُ الصورة لا يتوقّف على الحامل: إن كانت لحاملٍ كانت لكلّ حامل. -/
theorem sura_la_tatawaqqaf (ak : Akhir) (h : Haraka) (w : Wajh) (k k' : Nat) :
    (suraWaqf ak h w k).isSome = (suraWaqf ak h w k').isSome := by
  cases ak <;> cases w <;> cases h <;> rfl

end WaqfJisr
end Dal
