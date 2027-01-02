import Nizam.AqdMuqtarih
import Jisr.AdawatMulhaq
import Faahis.SijillMakhtum

/-!
# سندُ المودَع: قناعُ `W` في عقد المقترِح محسوبًا من أرقام صفوف، وأوّلُها صفّا ملحق الأدوات المختوم

**الطلب** (قولُ المالك في الجلسة 2027-01-02، 07:26 بتوقيت عمّان، ووقتُه من ملخّص الجلسة بعد ضغطها): «حلل واستنتج وقارن واختم وادمج انت مفوض من اناوالمالك».
خارجَ مسار الهدف (التاليةُ فيه h5)، بطلبه المباشر. والتصميمُ قرارُ البنّاء.

في `Nizam/AqdMuqtarih.lean` القناعُ `W` (ما له شاهدٌ في المودَع) **معطًى**. هنا يُحسب من قائمة نصوص `sufuf` (أرقامُ صفوف): `qinaSanad sufuf asma`
يرفع بتَّ الذرّة إذا كان اسمُها عنصرًا في القائمة، ولا يقرأ المقترَح. وأوّلُ قائمةٍ تُقرأ أرقامُ صفَّي ملحق الأدوات المختوم (`Jisr.AdawatMulhaq.arqam`: «م1» و«م2»)،
**توظيفًا بالاسم**: يُقرأ الرقمان اسمَي ذرّتين، لا محتوى الصفّين. والملحقُ ما خُتم في حزمة «بتّ»
0.6.1 سدًّا لثغرتين في جدول الأدوات.

## ما بُرهن (5 مبرهنات: 3 لكلّ، 2 على الشاهد)

* لكلّ قائمة نصوص `sufuf` وأسماءِ ذرّات، بلا فرضٍ يربط القائمةَ بمودَع: `qinaSanad_testBit` (البتُّ مرفوعٌ إذا وفقط إذا كان للذرّة اسمٌ هو رقمُ صفّ)، و`maqbul_sanad` (المقبولُ من المقترَح ما
  اقتُرح واسمُه رقمُ صفٍّ، بعينه)، و`sanad_hadd` (لا بتَّ فوق عدد الأسماء).
* على الشاهد: `mulhaq_makhtum` (النصُّ `satrSijill` — بصمةُ الجدول المولَّد ونوعُ المودَع واسمُه — عنصرٌ في السجلّ المضمَّن `sijillMakhtum`)، و`shahid_mulhaq` (مثالُ الجسر في «بتّ»
  على قرار Mashru: المعلومُ «ابن»، والمقترَحُ «م1» و«م9»؛ فتُصدَّق «ابني» بـ«م1»، وتبقى «ذلكم» معلَّقةً ببطاقتها «م2» لأنّها لم تُقترح، ويبقى ما يحتاج
  «م9» المختلَقةَ معلَّقًا ولو بلغ المعلومُ المودَعَ كلَّه).

## حدُّه

الذرّةُ تُطابَق **باسمها** رقمَ صفّ، لا بمعناها: أنّ الصيغةَ تحتاج ذلك الصفَّ حقًّا تعيينُ كاتب الجدول. والقائمةُ المستعملة واحدة: رقما صفَّي الملحق. و`mulhaq_makhtum`
على السجلّ المضمَّن في Lean (`Faahis/SijillMakhtum.lean`)، لا على بايتات الملفّ: مطابقتُها يفحصها `scripts/bina_adawat_mulhaq.py --check` حيث يحضر المودَع.
وربطُ القائمة بالمودَع المختوم ثلاثُ حلقات، ليست كلُّها مبرهنة: `Jisr.AdawatMulhaq.arqam` أرقامُ الجدول المولَّد (بالتعريف؛ وقيمتاه على الشاهد: `jadwal_salim`)؛ والجدولُ المولَّد
صفوفُ المولِّد التي بصمتُها `Jisr.AdawatMulhaq.basma` (مفحوص: `tahaqquq/test_aqd.py` ٦، لا مبرهن)؛ وسطرُ تلك البصمة في السجلّ المضمَّن (مبرهن على
الشاهد: `mulhaq_makhtum`)، ومطابقةُ المضمَّن لـ`mudaat/sijill.tsv` يفحصها `scripts/bina_sijill_makhtum.py --check`. والأداةُ لا تقرأ المودَعَ ولا السجلَّ وقتَ
التشغيل: `makhtum` ثابتٌ مبرهَنٌ `true`، فحارسُها به في `Qari/Naqis.lean` لا يقع في ثنائيٍّ مبنيّ، والحارسُ الفعليّ المبرهنةُ عند البناء.
ولا يستدعي القارئُ ولا الفاحصُ التنفيذيّ هذه الوحدة؛ تستدعيها الأداةُ `naqis --aqd` وحدها.
-/

namespace Nizam.SanadMudaa
open Nizam.Baqi Nizam.Naqis Nizam.IktimalLuqta Nizam.AqdMuqtarih

/-- قناعُ السند: بتُّ الذرّة `i` مرفوعٌ إذا كان اسمُها (`asma[i]`) عنصرًا في قائمة أرقام الصفوف `sufuf`. -/
def qinaSanad (sufuf : List String) : List String → Nat
  | [] => 0
  | n :: ns => (if sufuf.contains n then 1 else 0) + 2 * qinaSanad sufuf ns

/-- **البتُّ سندٌ:** مرفوعٌ إذا وفقط إذا كان للذرّة اسمٌ هو عنصرٌ في `sufuf` (لكلّ قائمة نصوص، بلا فرضٍ أنّها أرقامُ مودَع). -/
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

/-- **المقبولُ بسنده:** ما يُقبل من المقترَح `m` هو ما اقتُرح واسمُه عنصرٌ في `sufuf`، بعينه. -/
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

/-- السجلُّ المضمَّن يحوي سطرَ الملحق: ثابتٌ مبرهَنٌ `true` أدناه، فحارسُ الأداة به لا يقع في ثنائيٍّ مبنيّ. -/
def makhtum : Bool := sijillMakhtum.contains satrSijill

/-- **سطرُ الملحق في السجلّ المضمَّن:** النصُّ `satrSijill` (بصمةُ الجدول المولَّد، ونوعُ المودَع، واسمُه) عنصرٌ في `sijillMakhtum`. -/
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
