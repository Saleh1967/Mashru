import Nizam.Rabt
import Nizam.TarkibKhalaya
import Awzan.AwzanJumla

/-!
# وصلُ ربط المفرد بالمفرد بقراءة الجملة بالعوامل وبأنماط الأوزان

قولُ المالك (2026-12-23، 13:45 بتوقيت عمّان): «يجب ان تنفذ قياسَ على MASAQ، ويجب ان تنفذ  وصلَ بقراءة الجملة بالعوامل ويجب وصل بأنماط الأوزان.تنفيذ إنتاج».
والتصميمُ وتعييناتُه قرارُ البنّاء. (القياسُ في `hawkama/tasjil_qiyas_rawabit.md`.)

## ١. الوصلُ بقراءة الجملة بالعوامل (`Jisr/Tahlil.lean`، `Nizam/Rabt.lean`)

لكلّ قراءةٍ مرخَّصةٍ هناك (`Nizam.Rabt.murakhkhasa`) جدولُ إعراب (`Nizam.Rabt.irab`): لكلّ وحدةٍ دورُها وحالتُها وعاملُها. و`minQiraa` تنقله إلى
قيمٍ وروابط هنا، **وحدةً بوحدة** (المواضعُ مواضعُ الوحدات في النطق، لا الكلمات):

* القيمة (`qimaOf`): الفعلُ فعل، والفاعلُ والمفعولُ والمبتدأُ والخبرُ والمجرورُ والمضافُ إليه أسماء، والجارُّ والجازمُ والناصبُ أدواتٌ بصنف صفّها
  (`Jisr.Tahlil.sinfSaff`)، وما سواها أداةٌ بلا صنف. والحالةُ من حالة الجدول: الظاهرةُ والمشتركةُ والمحلُّ بحالتها، وما سواها مجهولة.
* الروابط (`rawabitOf`): الفاعلُ بفعله، والمفعولُ بفعله، والخبرُ بمبتدئه، والمجرورُ بالوحدة قبله، والمضافُ إليه بالوحدة قبله، والمضارعُ بصدره
  الجازم أو الناصب.
* **الحذف:** فعلٌ بلا فاعلٍ في الأدوار (فاعلُه مستترٌ في `Nizam.Rabt.isnadOf`) يُزاد له اسمٌ مقدَّرٌ مرفوعٌ آخرَ القيم ورابطُه بالفعل.

مبرهن على الشاهد: `nisab_muwafiqa` — نسبةُ كلّ رابطٍ هنا نسبةُ دور طرفه الثاني في `Nizam.Rabt.nisba` (للأدوار الخمسة). وأنّ التركيبَ المنقول
مرخَّصٌ هنا لكلّ قراءةٍ مرخَّصةٍ هناك **ليس مبرهنًا**: يُفحص جملةً جملة بالأداة (`rawabit tahlil`) ويُعدّ في القياس.

## ٢. الوصلُ بأنماط الأوزان (`Awzan/AwzanJumla.lean`)

`AwzanJumla.Jumla` خمسةُ أنماط. `anwaOf` أنواعُ روابط النمط، و`rawabitAwzan` روابطُه بمواضع حدوده:
اسميّةٌ خبرُها مفرد ← اسمٌ باسم؛ خبرُها شبهُ جملة ← اسمٌ بشبه جملة ثمّ جارٌّ ومجرور؛ فعليّة ← فعلٌ بفاعل؛ خبرُها جملة ← اسمٌ بفعل (إن كانت
الجملةُ فعليّةً) أو اسمٌ باسم، ثمّ روابطُ الجملة؛ والمقيَّدة ← روابطُ جملتها ونوعٌ بنسبة قيدها (تقييديّة ← مفعول، إضافيّة ← مضافٌ إليه)، ولا رابطَ
بموضعين لقيدها (القيدُ هناك على موضعٍ واحد).

مبرهن لكلّ جملة:
* `awzan_nisab`: نِسَبُ أنواع روابطها هي `AwzanJumla.nisabOf` بعينها (بترجمة `nisbaAwzan`).
* `awzan_isnad`: عددُ روابطها الإسناديّة هنا عددُ إسناداتها هناك (`isnadat`)، إذا كانت قيودُها غيرَ إسناديّة (`quyudOk`).
* `awzan_basit_wahid`: فالنمطُ بلا خبرٍ جملةٍ (`basita`) فيه إسنادٌ واحد — شرطُ `hukmJumla`.

وعلى الشاهد `awzan_shawahid`: الأنماطُ الأربعة بمواضعَ وقيمٍ معيّنة مرخَّصةٌ جملًا هنا، والخامس (خبرُه جملة) تركيبٌ مرخَّص و«لا حكم» في
`hukmJumla` — **خلافٌ معلَن**: هناك إسنادُه المقرَّرُ واحدٌ وما سواه في محلّ (`ras_wahid`)، وهنا إسنادان.

## الحدّ

النقلُ من القراءة بالعوامل لا يحمل ما ليس في أدوارها (الرابطُ والنافيةُ والخارجُ أدواتٌ بلا رابط، فلا تغطّيها الروابط)؛ والنائبُ عن الفاعل لا دورَ
له هناك؛ وحدودُ `Awzan` مواضعُ ومسمَّيات بلا حالات، فالقيمُ في شاهدها مُدخَلة.
-/

set_option autoImplicit false

namespace Nizam
namespace WaslRawabit

open Jisr.RabtMufradat Jisr.Tahlil

/-! ## ١. من قراءة الجملة بالعوامل -/

def halaQ : Nizam.Rabt.Hala → Option Nat
  | .zahira h | .mushtaraka h _ | .mahall h => some h
  | _ => none

def qimaOf (e : Nizam.Rabt.Irab) : Qima :=
  match e.dawr with
  | .fil => ⟨.fil, halaQ e.hala, none, true⟩
  | .fail | .maful | .mubtada | .khabar | .majrur | .mudafIlayh => ⟨.ism, halaQ e.hala, none, true⟩
  | .harfJarr | .jazim | .nasib => ⟨.adat, none, e.wahda.saff.map sinfSaff, true⟩
  | _ => ⟨.adat, none, none, true⟩

/-- نوعُ رابط الدور بما يعمل فيه. -/
def rabitDawr : Jisr.Tahlil.Dawr → Option Rabit
  | .fail => some .filIsm
  | .maful => some .filMaful
  | .khabar => some .ismIsm
  | .majrur => some .adatIsm
  | .mudafIlayh => some .mudaf
  | _ => none

/-- موضعُ أوّل وحدةٍ بدور. -/
def mawdiDawr (ds : List Jisr.Tahlil.Dawr) (d : Jisr.Tahlil.Dawr) : Option Nat :=
  let i := ds.idxOf d
  if i < ds.length then some i else none

/-- روابطُ الأدوار بمواضعها. -/
def rawabitOf (ds : List Jisr.Tahlil.Dawr) : List Rabt :=
  (List.range ds.length).flatMap fun p =>
    match (ds[p]? : Option Jisr.Tahlil.Dawr) with
    | some .fail => (mawdiDawr ds .fil).toList.map fun v => ⟨.filIsm, none, v, p⟩
    | some .maful => (mawdiDawr ds .fil).toList.map fun v => ⟨.filMaful, none, v, p⟩
    | some .khabar => (mawdiDawr ds .mubtada).toList.map fun m => ⟨.ismIsm, none, m, p⟩
    | some .majrur => if 0 < p then [⟨.adatIsm, none, p - 1, p⟩] else []
    | some .mudafIlayh => if 0 < p then [⟨.mudaf, none, p - 1, p⟩] else []
    | some .fil =>
      ((mawdiDawr ds .jazim).toList ++ (mawdiDawr ds .nasib).toList).map fun s => ⟨.adatFil, none, s, p⟩
    | _ => []

/-- **من قراءةٍ بالعوامل إلى قيمٍ وروابط**، ومعها الفاعلُ المقدَّر إن لم يكن في الأدوار فاعل. -/
def minQiraa (m : Murashshah) : List Qima × List Rabt :=
  let es := Nizam.Rabt.irab m
  let ds := es.map (·.dawr)
  let qs := es.map qimaOf
  let ls := rawabitOf ds
  match mawdiDawr ds .fil, mawdiDawr ds .fail with
  | some v, none => (qs ++ [⟨.ism, some 1, none, false⟩], ls ++ [⟨.filIsm, none, v, qs.length⟩])
  | _, _ => (qs, ls)

/-- تحليلُ الجملة بالعوامل منقولًا: لكلّ قراءةٍ مرخَّصة قيمُها وروابطُها وحكمُ التركيب والجملة هنا. -/
def tahlilAwamil (ws : List Dal.Kalima) : List (List Qima × List Rabt × Nizam.Phi.K3 × Nizam.Phi.K3) :=
  (Nizam.Rabt.murakhkhasa ws).map fun m =>
    let (q, l) := minQiraa m
    (q, l, hukmKull q l, hukmJumla q l)

/-- **النِّسَبُ واحدة:** نسبةُ رابط الدور هنا نسبةُ الدور في `Nizam.Rabt.nisba`. -/
theorem nisab_muwafiqa :
    [Jisr.Tahlil.Dawr.fail, .maful, .khabar, .majrur, .mudafIlayh].all
      (fun d => (rabitDawr d).bind nisba == Nizam.Rabt.nisba d) = true := by decide

/-! ## ٢. من أنماط الأوزان -/

open AwzanJumla (Jumla Hadd)

def nisbaAwzan : AwzanJumla.Nisba → Jisr.Nisab.Nisba
  | .isnadiyya => .isnadiyya | .taqyidiyya => .taqyidiyya | .idafiyya => .idafiyya

/-- نوعُ رابط القيد بنسبته. -/
def rabitQayd : AwzanJumla.Nisba → Rabit
  | .isnadiyya => .ismIsm | .taqyidiyya => .filMaful | .idafiyya => .mudaf

/-- رابطُ المبتدأ بخبره الجملة: بفعلٍ إن كانت فعليّة، وإلّا باسم. -/
def rabitKhabarJumla : Jumla → Rabit
  | .filiyya .. => .ismFil
  | .muqayyada j _ => rabitKhabarJumla j
  | _ => .ismIsm

/-- أنواعُ روابط النمط. -/
def anwaOf : Jumla → List Rabit
  | .ismiyya .. => [.ismIsm]
  | .ismiyyaJ _ j => rabitKhabarJumla j :: anwaOf j
  | .ismiyyaS .. => [.ismShibh, .adatIsm]
  | .filiyya .. => [.filIsm]
  | .muqayyada j q => anwaOf j ++ [rabitQayd q.nisba]

/-- روابطُ النمط بمواضع حدوده (ولا رابطَ بموضعين للقيد). -/
def rawabitAwzan : Jumla → List Rabt
  | .ismiyya m k => [⟨.ismIsm, none, m.mawdi, k.mawdi⟩]
  | .ismiyyaJ m j => ⟨rabitKhabarJumla j, none, m.mawdi, (AwzanJumla.ras j).2⟩ :: rawabitAwzan j
  | .ismiyyaS m h x => [⟨.ismShibh, none, m.mawdi, h⟩, ⟨.adatIsm, none, h, x.mawdi⟩]
  | .filiyya f a => [⟨.filIsm, none, f.mawdi, a.mawdi⟩]
  | .muqayyada j _ => rawabitAwzan j

/-- بلا خبرٍ جملة. -/
def basita : Jumla → Bool
  | .ismiyyaJ .. => false
  | .muqayyada j _ => basita j
  | _ => true

theorem rabitKhabar_isnadi (j : Jumla) : nisba (rabitKhabarJumla j) = some .isnadiyya := by
  induction j with
  | muqayyada j q ih => exact ih
  | _ => rfl

theorem rabitQayd_nisba (n : AwzanJumla.Nisba) : nisba (rabitQayd n) = some (nisbaAwzan n) := by
  cases n <;> rfl

/-- **نِسَبُ الروابط هي نِسَبُ النمط في الأوزان.** -/
theorem awzan_nisab : ∀ j : Jumla, (anwaOf j).map nisba = (AwzanJumla.nisabOf j).map (fun n => some (nisbaAwzan n)) := by
  intro j
  induction j with
  | ismiyya => rfl
  | ismiyyaJ m j ih =>
    show nisba (rabitKhabarJumla j) :: (anwaOf j).map nisba = _
    rw [rabitKhabar_isnadi, ih]; rfl
  | ismiyyaS => rfl
  | filiyya => rfl
  | muqayyada j q ih =>
    show (anwaOf j ++ [rabitQayd q.nisba]).map nisba = (AwzanJumla.nisabOf j ++ [q.nisba]).map _
    rw [List.map_append, List.map_append, ih]
    simp [rabitQayd_nisba]

def isnadiR (r : Rabit) : Bool := nisba r == some .isnadiyya

/-- **عددُ الإسناديّات هنا عددُ الإسنادات هناك** (والقيودُ غيرُ إسناديّة). -/
theorem awzan_isnad : ∀ j : Jumla, AwzanJumla.quyudOk j = true →
    ((anwaOf j).filter isnadiR).length = (AwzanJumla.isnadat j).length := by
  intro j
  induction j with
  | ismiyya => intro _; rfl
  | ismiyyaJ m j ih =>
    intro h
    show ((rabitKhabarJumla j :: anwaOf j).filter isnadiR).length = _
    have e : isnadiR (rabitKhabarJumla j) = true := by simp [isnadiR, rabitKhabar_isnadi]
    simp only [List.filter_cons, e, ite_true, List.length_cons, AwzanJumla.isnadat, List.length_map]
    rw [ih h]
  | ismiyyaS => intro _; rfl
  | filiyya => intro _; rfl
  | muqayyada j q ih =>
    intro h
    have h' : AwzanJumla.quyudOk j = true ∧ (q.nisba != .isnadiyya) = true := by
      simpa [AwzanJumla.quyudOk] using h
    have e : isnadiR (rabitQayd q.nisba) = false := by
      cases hq : q.nisba <;> simp_all [isnadiR, rabitQayd, nisba]
    show ((anwaOf j ++ [rabitQayd q.nisba]).filter isnadiR).length = (AwzanJumla.isnadat j).length
    rw [List.filter_append, List.length_append, ih h'.1]
    simp [e]

/-- **النمطُ بلا خبرٍ جملةٍ فيه إسنادٌ واحد.** -/
theorem awzan_basit_wahid : ∀ j : Jumla, basita j = true → (AwzanJumla.isnadat j).length = 1 := by
  intro j
  induction j with
  | ismiyya => intro _; rfl
  | ismiyyaJ => intro h; cases h
  | ismiyyaS => intro _; rfl
  | filiyya => intro _; rfl
  | muqayyada j q ih => intro h; exact ih h

/-- الأنماطُ على الشاهد: زيدٌ قائمٌ؛ زيدٌ في الدارِ؛ ذهب زيدٌ؛ ذهب زيدٌ (مقيَّدةً)؛ زيدٌ ذهب أبوه (خبرُها جملة: تركيبٌ مرخَّص، وإسنادان). -/
theorem awzan_shawahid :
    hukmJumla [ism 1, ism 1] (rawabitAwzan (.ismiyya ⟨0, []⟩ ⟨1, []⟩)) = .P ∧
    hukmJumla [ism 1, adat 7, ism 2] (rawabitAwzan (.ismiyyaS ⟨0, []⟩ 1 ⟨2, []⟩)) = .P ∧
    hukmJumla [fil, ism 1] (rawabitAwzan (.filiyya ⟨0, []⟩ ⟨1, []⟩)) = .P ∧
    hukmJumla [fil, ism 1, ism 0] (rawabitAwzan (.muqayyada (.filiyya ⟨0, []⟩ ⟨1, []⟩) ⟨0, .taqyidiyya, []⟩)) = .P ∧
    hukmKull [ism 1, fil, ism 1] (rawabitAwzan (.ismiyyaJ ⟨0, []⟩ (.filiyya ⟨1, []⟩ ⟨2, []⟩))) = .P ∧
    hukmJumla [ism 1, fil, ism 1] (rawabitAwzan (.ismiyyaJ ⟨0, []⟩ (.filiyya ⟨1, []⟩ ⟨2, []⟩))) = .U := by decide

end WaslRawabit
end Nizam
