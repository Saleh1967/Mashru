import Nizam.AqdMuqtarih
import Jisr.AdawatMulhaq
import Faahis.SijillMakhtum

/-!
# سندُ المودَع: قناعُ `W` في عقد المقترِح محسوبًا من مودَعٍ مختوم

**الطلب** (قولُ المالك في الجلسة 2027-01-02، 07:26 بتوقيت عمّان، ووقتُه من ملخّص الجلسة بعد ضغطها): «حلل واستنتج وقارن واختم وادمج انت مفوض من اناوالمالك».
خارجَ مسار الهدف (التاليةُ فيه h5)، بطلبه المباشر. والتصميمُ قرارُ البنّاء.

في `Nizam/AqdMuqtarih.lean` القناعُ `W` (ما له شاهدٌ في المودَع) **معطًى**. هنا يُحسب من مودَعٍ: `qinaSanad sufuf asma` يرفع بتَّ الذرّة إذا كان اسمُها
رقمَ صفٍّ في المودَع، ولا يقرأ المقترَح. وأوّلُ مودَعٍ يقرؤه ملحقُ الأدوات المختوم (`Jisr.AdawatMulhaq`، صفّاه «م1» و«م2»)، وهو ما خُتم في حزمة «بتّ»
0.6.1 سدًّا لثغرتين في جدول الأدوات.

## ما بُرهن (5 مبرهنات: 3 لكلّ، 2 على الشاهد)

* لكلّ مودَعٍ وأسماءِ ذرّات: `qinaSanad_testBit` (البتُّ مرفوعٌ إذا وفقط إذا كان للذرّة اسمٌ هو رقمُ صفّ)، و`maqbul_sanad` (المقبولُ من المقترَح ما
  اقتُرح واسمُه رقمُ صفٍّ، بعينه)، و`sanad_hadd` (لا بتَّ فوق عدد الأسماء).
* على الشاهد: `mulhaq_makhtum` (سطرُ الملحق ببصمته ونوعه واسمه سطرٌ في السجلّ المختوم `sijillMakhtum`)، و`shahid_mulhaq` (مثالُ الجسر في «بتّ»
  على قرار Mashru: المعلومُ «ابن»، والمقترَحُ «م1» و«م9»؛ فتُصدَّق «ابني» بـ«م1»، وتبقى «ذلكم» معلَّقةً ببطاقتها «م2» لأنّها لم تُقترح، ويبقى ما يحتاج
  «م9» المختلَقةَ معلَّقًا ولو بلغ المعلومُ المودَعَ كلَّه).

## حدُّه

الذرّةُ تُطابَق **باسمها** رقمَ صفّ، لا بمعناها: أنّ الصيغةَ تحتاج ذلك الصفَّ حقًّا تعيينُ كاتب الجدول. والمودَعُ الذي يُقرأ واحدٌ، وصفّاه اثنان. و`mulhaq_makhtum`
على السجلّ المضمَّن في Lean (`Faahis/SijillMakhtum.lean`)، لا على بايتات الملفّ: مطابقتُها يفحصها `scripts/bina_adawat_mulhaq.py --check` حيث يحضر المودَع.
ولا يستدعي القارئُ ولا الفاحصُ التنفيذيّ هذه الوحدة؛ تستدعيها الأداةُ `naqis --aqd` وحدها.
-/

namespace Nizam.SanadMudaa
open Nizam.Baqi Nizam.Naqis Nizam.IktimalLuqta Nizam.AqdMuqtarih

/-- قناعُ السند: بتُّ الذرّة `i` مرفوعٌ إذا كان اسمُها (`asma[i]`) رقمَ صفٍّ في المودَع (`sufuf`). -/
def qinaSanad (sufuf : List String) : List String → Nat
  | [] => 0
  | n :: ns => (if sufuf.contains n then 1 else 0) + 2 * qinaSanad sufuf ns

/-- **البتُّ سندٌ:** مرفوعٌ إذا وفقط إذا كان للذرّة اسمٌ هو رقمُ صفٍّ في المودَع. -/
theorem qinaSanad_testBit (sufuf : List String) :
    ∀ (asma : List String) (i : Nat),
      (qinaSanad sufuf asma).testBit i = true ↔ ∃ n, asma[i]? = some n ∧ n ∈ sufuf
  | [], i => by simp [qinaSanad]
  | n :: ns, 0 => by
      by_cases h : sufuf.contains n = true
      · have hm : n ∈ sufuf := by simpa using h
        simp [qinaSanad, hm, Nat.testBit_zero]
      · have hm : n ∉ sufuf := by simpa using h
        simp [qinaSanad, hm, Nat.testBit_zero]
  | n :: ns, i + 1 => by
      have ih := qinaSanad_testBit sufuf ns i
      have hd : ((if sufuf.contains n then 1 else 0) + 2 * qinaSanad sufuf ns) / 2 = qinaSanad sufuf ns := by
        split <;> omega
      simp only [qinaSanad, Nat.testBit_succ, hd, List.getElem?_cons_succ]
      exact ih

/-- **المقبولُ بسنده:** ما يُقبل من المقترَح `m` هو ما اقتُرح واسمُه رقمُ صفٍّ في المودَع، بعينه. -/
theorem maqbul_sanad (sufuf asma : List String) (m i : Nat) :
    (maqbul (qinaSanad sufuf asma) m).testBit i = true ↔
      m.testBit i = true ∧ ∃ n, asma[i]? = some n ∧ n ∈ sufuf := by
  simp only [maqbul, Nat.testBit_and, Bool.and_eq_true, qinaSanad_testBit]

/-- لا بتَّ فوق عدد الأسماء: ما لا اسمَ له لا سندَ له. -/
theorem sanad_hadd (sufuf asma : List String) (i : Nat) (h : asma.length ≤ i) :
    (qinaSanad sufuf asma).testBit i = false := by
  cases hb : (qinaSanad sufuf asma).testBit i with
  | false => rfl
  | true =>
    obtain ⟨n, hn, -⟩ := (qinaSanad_testBit sufuf asma i).mp hb
    have : asma[i]? = none := List.getElem?_eq_none h
    rw [this] at hn; cases hn

/-- سطرُ الملحق في سجلّ المودَعات: بصمتُه، ونوعُه، واسمُه. -/
def satrSijill : String :=
  "mudaa\t" ++ Jisr.AdawatMulhaq.basma ++ "\tمعلومات-سابقة\tجدول الأدوات والمبنيّات — القطعة الثانية (ملحق الجسر: ياء المتكلم، و«ذلكم»)"

/-- الملحقُ في السجلّ المختوم (يحسبه المنفَّذ قبل أن يقرأ منه سندًا). -/
def makhtum : Bool := sijillMakhtum.contains satrSijill

/-- **السندُ من مختوم:** سطرُ الملحق ببصمته ونوعه واسمه سطرٌ في السجلّ المختوم. -/
theorem mulhaq_makhtum : makhtum = true := by decide +kernel

/-- أسماءُ ذرّات الشاهد: اسمٌ معلوم، وصفّا الملحق، ورقمٌ مختلَق ليس صفًّا. -/
def asmaSh : List String := ["ابن", "م1", "م2", "م9"]

/-- **مثالُ الجسر على قرار Mashru:** قناعُ السند للملحق على هذه الأسماء 6 (صفّاه وحدهما)؛ والمعلومُ «ابن» (1) والمقترَحُ «م1» و«م9» (10): تُصدَّق
«ابني» (ابن ∧ م1)، وتبقى «ذلكم» (م2) معلَّقةً ببطاقتها 4، ويبقى ما يحتاج «م9» معلَّقًا ببطاقته 8 ولو بلغ المعلومُ المودَعَ كلَّه. -/
theorem shahid_mulhaq :
    qinaSanad Jisr.AdawatMulhaq.arqam asmaSh = 6 ∧
    qarar (dawrat (qinaSanad Jisr.AdawatMulhaq.arqam asmaSh) [10] 1) 0 (.wa (.dharra 0) (.dharra 1)) = .musaddaq ∧
    qarar (dawrat (qinaSanad Jisr.AdawatMulhaq.arqam asmaSh) [10] 1) 0 (.dharra 2) = .muallaq [4] ∧
    qarar (1 ||| qinaSanad Jisr.AdawatMulhaq.arqam asmaSh) 0 (.dharra 3) = .muallaq [8] := by decide

end Nizam.SanadMudaa
