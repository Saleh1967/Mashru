import Nizam.Athar
import Jisr.RabtMufradat

/-!
# قيمةُ اللفظ محسوبةً من خاناته، وتركيبُ الجملة عليها

قولُ المالك (2026-12-23، 12:22 بتوقيت عمّان)، معدِّلًا بندًا من جواب البنّاء:
«… يجب  يُبنَ منه شيء. القيمةُ هنا محسوبة  وتكون مقروءة بالحساب . ابني خوارميات التركيب». والتصميمُ وتعييناتُه قرارُ البنّاء.

## الحساب

المدخلُ كلماتُ القارئ (`Dal.Kalima`: خلاياها وعلامةُ «أل»)، ولكلّ كلمةٍ **مرشَّحاتُ قيمتها** (`qiyam`) — قائمةٌ لا قيمةٌ واحدة، لأنّ القسمَ لا
يُقرأ من الخانات بلا معجم:

* **عامل:** لكلّ صفٍّ من جدول العوامل تطابق صورتُه الخلايا (`Nizam.Athar.sufufKalima`) مرشَّحٌ بصنفه (`sinf`)؛ فعلٌ في الأصناف 1 و3 و6
  (كان وظنّ وكاد) وأداةٌ في غيرها (تعيين: من الأصناف 10–12 أسماءٌ تُعدّ هنا أدوات).
* **اسم:** حالتُه حركةُ آخره (`halaIsm`): الفتحةُ نصب والضمّةُ رفع والكسرةُ جرّ — برموز الخانة نفسِها (`خانة % 4`)، وهي رموزُ
  `Awamil.Irab.ramz` —، والتنوينُ (نونٌ ساكنةٌ آخرًا، `Jisr.NassItar.munawwan`) تُقرأ الحركةُ قبله؛ والسكونُ آخرًا (حرفُ مدٍّ أو وقف) بلا حالة.
* **فعلٌ مضارع** (`mudariSura`: أوّلُه حرفٌ من «نأيت» متحرّك): حالتُه حركةُ آخره، والسكونُ جزمٌ إن لم يكن الآخرُ ألفًا ولا واوًا ولا ياء.
* **فعلٌ ماضٍ** (`Nizam.Athar.madiSura`): بلا حالة (مبنيّ).
* ذو «أل»: اسمٌ وحده. والمنوَّنُ: اسمٌ وحده إن لم يطابق صفًّا («لَنْ» و«مَنْ» آخرُهما نونٌ ساكنة: عاملان).

ثمّ **التحليل** (`tahlil`): لكلّ توزيعٍ للمرشَّحات على الكلمات روابطُه المرخَّصة كلُّها (`RabtMufradat.rawabitMurakhkhasa`)؛ و**الجُمَل**
(`jumal`): ما غطّت روابطُه الكلماتِ كلَّها (طرفًا أو عاملًا) وفيه إسناد، وكلُّ جارٍّ فيه له مجرور (`jarrTamm`؛ زيد بعد أن ردّ الاختبارُ
«فِي الدَّارُ» جملةً: «الدارُ» مبتدأً و«في» خبرًا بلا مجرور).

## ما يُبرهَن (لكلّ، 5)

* `halaIsm_lt`: حالةُ الاسم المقروءة نصبٌ أو رفعٌ أو جرّ، لا جزم.
* `qiyam_al`: ذو «أل» له مرشَّحٌ واحد، اسم.
* `tahlil_murakhkhas`: كلُّ رابطٍ في كلّ تحليلٍ مرخَّصٌ على قيمه؛ و`tahlil_tamm`: وكلُّ رابطٍ مرخَّصٍ على توزيعٍ منها في تحليله.
* `jumal_isnad`: كلُّ جملةٍ في المخرج فيها رابطٌ إسناديٌّ مرخَّص.

والأحكامُ على جملٍ بأعيانها **مفحوصة** لا مبرهنة (`tahaqquq/test_rabt_mufradat.py` على خلايا `qari --khalaya`).

## الحدّ

* الحالةُ الظاهرةُ بالحركة وحدها: الإعرابُ بالحروف (المثنّى والجمعُ والأسماءُ الستّة والأفعالُ الخمسة) والمقدَّرُ والممنوعُ من الصرف والمبنيُّ
  تُقرأ حركتُها كما هي أو بلا حالة — قد تكون قراءةً خاطئة (`Jisr/JisrDal.lean` يقرؤها ببابٍ معلَن، ولم يُوصل هنا).
* لا صرف: الأمرُ والماضي المتّصلُ به ضميرٌ والمزيدُ خارجَ `madiSura` لا مرشَّحَ فعلٍ لها؛ والاسمُ مرشَّحٌ دائمٌ لغير ذي الصفّ المنوَّن.
* التحليلُ يعدّد ولا يرجّح: الجملةُ الواحدة قد تخرج بتحليلاتٍ كثيرة، منها ما لا يصحّ لغةً (لا مطابقةَ ولا معجم).
* غيرُ المشكول لا يُقرأ (القارئُ يردّه)؛ وهمزةُ الوصل والتقاءُ الساكنين عند القارئ (`Dal/Jumla.lean`) لا هنا.
* التقديرُ: لا تُضاف كلمةٌ مقدَّرة آليًّا («قُمْ» بلا فاعلٍ ظاهر لا جملةَ لها هنا).
-/

set_option autoImplicit false

namespace Nizam
namespace TarkibKhalaya

open Jisr.RabtMufradat Dal

/-- الخلايا بلا نون التنوين. -/
def jidh (w : Kalima) : List Nat := if Jisr.NassItar.munawwan w then w.khalaya.dropLast else w.khalaya

/-- حالةُ الاسم من حركة آخره. -/
def halaIsm (w : Kalima) : Option Nat :=
  match (jidh w).getLast? with
  | some z => if z % 4 < 3 then some (z % 4) else none
  | none => none

/-- صورةُ المضارع: أوّلُه حرفٌ من «نأيت» متحرّك. -/
def mudariSura (k : List Nat) : Bool :=
  match k.head? with
  | some a => a % 4 != 3 && [0, 14, 11, 18].contains (a / 4)
  | none => false

/-- حالةُ المضارع من آخره: الحركةُ بعينها، والسكونُ جزمٌ على غير حرف العلّة. -/
def halaFil (k : List Nat) : Option Nat :=
  match k.getLast? with
  | some z => if z % 4 < 3 then some (z % 4) else if [2, 11, 28].contains (z / 4) then none else some 3
  | none => none

/-- مرشَّحاتُ العامل: صنفٌ لكلّ صفٍّ يطابق الخلايا. -/
def adawat (k : List Nat) : List Qima :=
  ((Athar.sufufKalima k).map Athar.sinf).eraseDups.map fun c =>
    ⟨if c == 1 || c == 3 || c == 6 then .fil else .adat, none, some c, true⟩

/-- **مرشَّحاتُ قيمة الكلمة من خاناتها.** -/
def qiyam (w : Kalima) : List Qima :=
  if w.al then [⟨.ism, halaIsm w, none, true⟩]
  else
    let a := adawat w.khalaya
    if Jisr.NassItar.munawwan w then (if a.isEmpty then [⟨.ism, halaIsm w, none, true⟩] else a)
    else
      a ++ (if Athar.madiSura w.khalaya then [⟨.fil, none, none, true⟩] else [])
        ++ (if mudariSura w.khalaya then [⟨.fil, halaFil w.khalaya, none, true⟩] else [])
        ++ [⟨.ism, halaIsm w, none, true⟩]

/-- كلُّ توزيعٍ للمرشَّحات على الكلمات. -/
def tawziat : List (List Qima) → List (List Qima)
  | [] => [[]]
  | c :: cs => c.flatMap fun q => (tawziat cs).map (q :: ·)

/-- **التحليل:** لكلّ توزيعٍ روابطُه المرخَّصة. -/
def tahlil (ws : List Kalima) : List (List Qima × List Rabt) :=
  (tawziat (ws.map qiyam)).map fun q => (q, rawabitMurakhkhasa q)

/-- الروابطُ تغطّي المواضعَ كلَّها، طرفًا أو عاملًا. -/
def mughatta (n : Nat) (ls : List Rabt) : Bool :=
  (List.range n).all fun p => ls.any fun l => l.i == p || l.j == p || l.amil == some p

/-- الجارُّ تامٌّ: كلُّ كلمةٍ قيمتُها أداةٌ جارّة (الصنف 7) لها مجرورٌ برابطٍ مرخَّص. -/
def jarrTamm (q : List Qima) (ls : List Rabt) : Bool :=
  (List.range q.length).all fun p =>
    match q[p]? with
    | some w => !(w.qism == .adat && w.sinf == some 7) || ls.any fun l => l.naw == .adatIsm && l.i == p
    | none => true

/-- **الجُمَل:** التحليلاتُ التي غطّت روابطُها الكلماتِ، وفيها إسناد، وكلُّ جارٍّ فيها له مجرور. -/
def jumal (ws : List Kalima) : List (List Qima × List Rabt) :=
  (tahlil ws).filter fun t => mughatta ws.length t.2 && t.2.any isnadi && jarrTamm t.1 t.2

theorem halaIsm_lt (w : Kalima) (h : Nat) (e : halaIsm w = some h) : h < 3 := by
  unfold halaIsm at e
  split at e
  · rename_i z _
    by_cases c : z % 4 < 3
    · rw [if_pos c] at e; cases e; exact c
    · rw [if_neg c] at e; cases e
  · cases e

theorem qiyam_al (w : Kalima) (h : w.al = true) : qiyam w = [⟨.ism, halaIsm w, none, true⟩] := by
  simp [qiyam, h]

theorem tahlil_murakhkhas (ws : List Kalima) (q : List Qima) (ls : List Rabt) (h : (q, ls) ∈ tahlil ws) :
    ∀ l ∈ ls, hukmR q l = .P := by
  obtain ⟨q', _, e⟩ := List.mem_map.mp h
  cases e
  exact fun l hl => (murakhkhasa_iff _ l).mp hl

theorem tahlil_tamm (ws : List Kalima) (q : List Qima) (ls : List Rabt) (h : (q, ls) ∈ tahlil ws)
    (l : Rabt) (hl : hukmR q l = .P) : l ∈ ls := by
  obtain ⟨q', _, e⟩ := List.mem_map.mp h
  cases e
  exact (murakhkhasa_iff _ l).mpr hl

theorem jumal_isnad (ws : List Kalima) (q : List Qima) (ls : List Rabt) (h : (q, ls) ∈ jumal ws) :
    ∃ l ∈ ls, nisba l.naw = some .isnadiyya ∧ hukmR q l = .P := by
  obtain ⟨ht, hc⟩ := List.mem_filter.mp h
  have h2 : ls.any isnadi = true := by
    have := hc; simp only [Bool.and_eq_true] at this; exact this.1.2
  obtain ⟨l, hl, hi⟩ := List.any_eq_true.mp h2
  exact ⟨l, hl, by simpa [isnadi] using hi, tahlil_murakhkhas ws q ls ht l hl⟩

end TarkibKhalaya
end Nizam
