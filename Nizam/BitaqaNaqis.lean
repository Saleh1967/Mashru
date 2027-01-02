import Nizam.NaqisWiratha

/-!
# طبقةُ المفهوم بالأوزان المبنيّة: بطاقةٌ بأقنعةٍ بتّيّة، والمفهومُ الناقص متبقّيها

قولُ المالك في الجلسة (2027-01-01، 14:47 بتوقيت عمّان): «اوجد نموذج معرفي له اوزان مبنية على المعرفة المحسوبة والتنبوء بالمفهوم الناقص»،
ثمّ (23:01) «ابني» على بنود «ما بقي» ومنها «طبقةُ المفهوم بالأوزان المبنيّة … وصلُ بطاقة C106 بالمتبقّي في Nizam/Naqis.lean». والتصميمُ قرارُ البنّاء.

**البطاقة** (حقولُ «البطاقة» في مرفق المالك `هرم_بلوم_والبطاقة_الدلالية_C106.xlsx`، غيرِ مودَع؛ أخذتُ منها الأقنعةَ الأربعة وحدها):
قناعُ الخواصّ المثبتة `khawass`، وقناعُ القابليّات `qabiliyyat`، وقناعُ الفعليّة `filiyya`، وقناعُ الموانع `mawani`. والمطلوبُ للمفهوم قائمةُ ذرّاتٍ
`matlub`، صيغتُه `Naqis.masar`. فالأوزانُ هنا الأقنعةُ نفسُها، والحكمُ المتبقّي `Nizam.Baqi.baqi` عليها، لا شيءَ متعلَّمًا.

ما تُثبته (لكلّ بطاقةٍ ومطلوب):
* `naqis_iff`: المتبقّي إكمالٌ وحيدٌ هو «المطلوبُ مطروحًا منه المعلوم»، ولا إكمالَ إن مسّه مانع (قاعدةُ المرفق «غيابُ المانع ليس إثباتَ قبول» في الاتّجاه الآخر: المانعُ يردّ).
* `tamm_iff`: المفهومُ تامٌّ (الإكمالُ الفارغ) إذا وفقط إذا كانت ذرّاتُ المطلوب كلُّها في الخواصّ.
* `qabiliyya_la_tukmil`: القابليّةُ لا تُكمل المفهوم («القابليّةُ ليست وقوعًا»): المتبقّي لا يقرأ قناعَ القابليّات ولا قناعَ الفعليّة.
* `wiratha_la_tazid`: وراثةُ الخواصّ من الأب (OR) لا تزيد ناقصًا، وكلُّ ناقصٍ بعدها كان ناقصًا قبلها.
* `bitaqa_wiratha`: بطاقةُ عقدة الوراثة (الخواصُّ الموافقة، والموانعُ المخالِفة) تعطي متبقّيَ `Nizam.NaqisWiratha` بعينه، فالطبقةُ موصولةٌ بأحكام
  الأقسام الأربعة (`murakhkhas_iff_baqi`، `mardud_iff_baqi`).
-/

namespace Nizam.BitaqaNaqis
open Nizam.Baqi

/-- البطاقة: أقنعةٌ بتّيّة، بتٌّ لكلّ خاصّة. -/
structure Bitaqa where
  khawass : Nat
  qabiliyyat : Nat
  filiyya : Nat
  mawani : Nat

/-- المفهومُ الناقص للبطاقة على مطلوبٍ: متبقّي صيغته. -/
def naqis (b : Bitaqa) (matlub : List Nat) : List Nat := baqi b.khawass b.mawani (Naqis.masar matlub)

theorem naqis_iff (b : Bitaqa) (p : List Nat) (x : Nat) :
    x ∈ naqis b p ↔ x = Naqis.qat b.khawass (Naqis.maskOf p) ∧ x &&& b.mawani = 0 :=
  Nizam.NaqisWiratha.mem_baqi_masar _ _ _ _

theorem testBit_qat (S y j : Nat) : (Naqis.qat S y).testBit j = (y.testBit j && !S.testBit j) := by
  unfold Naqis.qat
  rw [Nat.testBit_xor, Nat.testBit_and]
  cases y.testBit j <;> cases S.testBit j <;> rfl

/-- **التامّ:** الإكمالُ الفارغ في المتبقّي إذا وفقط إذا كانت ذرّاتُ المطلوب كلُّها في الخواصّ. -/
theorem tamm_iff (b : Bitaqa) (p : List Nat) :
    0 ∈ naqis b p ↔ ∀ j ∈ p, b.khawass.testBit j = true := by
  rw [naqis_iff]
  constructor
  · rintro ⟨h, -⟩ j hj
    have := congrArg (fun n => n.testBit j) h
    simp only [Nat.zero_testBit, testBit_qat, (Naqis.testBit_maskOf p j).2 hj, Bool.true_and] at this
    cases hk : b.khawass.testBit j
    · rw [hk] at this; exact absurd this (by decide)
    · rfl
  · intro h
    refine ⟨?_, by simp⟩
    apply Nat.eq_of_testBit_eq
    intro j
    rw [testBit_qat, Nat.zero_testBit]
    cases hm : (Naqis.maskOf p).testBit j
    · rfl
    · rw [h j ((Naqis.testBit_maskOf p j).1 hm)]; rfl

/-- **القابليّةُ لا تُكمل:** تغييرُ قناعَي القابليّات والفعليّة لا يغيّر المفهومَ الناقص. -/
theorem qabiliyya_la_tukmil (b : Bitaqa) (q f : Nat) (p : List Nat) :
    naqis { b with qabiliyyat := q, filiyya := f } p = naqis b p := rfl

/-- الوراثة: الابنُ يأخذ خواصَّ أبيه (OR) وموانعَه هو. -/
def warith (ab ibn : Bitaqa) : Bitaqa := { ibn with khawass := ab.khawass ||| ibn.khawass }

/-- **الوراثةُ لا تزيد ناقصًا:** كلُّ بتٍّ في ناقص الوارث كان في ناقص الابن قبل الوراثة. -/
theorem wiratha_la_tazid (ab ibn : Bitaqa) (p : List Nat) (j : Nat) :
    (Naqis.qat (warith ab ibn).khawass (Naqis.maskOf p)).testBit j = true →
      (Naqis.qat ibn.khawass (Naqis.maskOf p)).testBit j = true := by
  simp only [warith, testBit_qat, Nat.testBit_or]
  cases (Naqis.maskOf p).testBit j <;> cases ab.khawass.testBit j <;> cases ibn.khawass.testBit j <;> simp

/-- بطاقةُ عقدة الوراثة: خواصُّها ما وافق القسم، وموانعُها ما خالفه. -/
def minQism (q : Madlul.Tayin.Qism) (k : Madlul.Tayin.Khawass) : Bitaqa :=
  { khawass := Nizam.NaqisWiratha.maalum q (Madlul.NaqsWiratha.qimaOf k),
    qabiliyyat := 0, filiyya := 0,
    mawani := Nizam.NaqisWiratha.manfi q (Madlul.NaqsWiratha.qimaOf k) }

/-- **الوصل:** ناقصُ بطاقة العقدة على مطلوب القسم هو متبقّي `Nizam.NaqisWiratha` بعينه. -/
theorem bitaqa_wiratha (q : Madlul.Tayin.Qism) (k : Madlul.Tayin.Khawass) :
    naqis (minQism q k) (Nizam.NaqisWiratha.talab q) =
      baqi (Nizam.NaqisWiratha.maalum q (Madlul.NaqsWiratha.qimaOf k))
        (Nizam.NaqisWiratha.manfi q (Madlul.NaqsWiratha.qimaOf k)) (Nizam.NaqisWiratha.sighaQism q) := rfl

/-- فحكمُ الترخيص في دفتر nabt يُقرأ من البطاقة: مرخَّصٌ ⟺ الإكمالُ الفارغ في ناقصها. -/
theorem murakhkhas_bitaqa (q : Madlul.Tayin.Qism) (k : Madlul.Tayin.Khawass) :
    Madlul.NaqsWiratha.hukmNabt q k = .licensed ↔ 0 ∈ naqis (minQism q k) (Nizam.NaqisWiratha.talab q) := by
  rw [bitaqa_wiratha]; exact Nizam.NaqisWiratha.murakhkhas_iff_baqi q k

/-- ومردودٌ ⟺ ناقصُها فارغ. -/
theorem mardud_bitaqa (q : Madlul.Tayin.Qism) (k : Madlul.Tayin.Khawass) :
    Madlul.NaqsWiratha.hukmNabt q k = .rejected ↔ naqis (minQism q k) (Nizam.NaqisWiratha.talab q) = [] := by
  rw [bitaqa_wiratha]; exact Nizam.NaqisWiratha.mardud_iff_baqi q k

/-- شاهد: بطاقةٌ خواصُّها البتّان 0 و2 ومطلوبُها 0 و1 و2: الناقصُ البتُّ 1 (القيمة 2)؛ وبمانعٍ عليه لا إكمال. -/
theorem shahid_bitaqa :
    naqis ⟨5, 0, 0, 0⟩ [0, 1, 2] = [2] ∧ naqis ⟨5, 0, 0, 2⟩ [0, 1, 2] = [] ∧ naqis ⟨7, 0, 0, 0⟩ [0, 1, 2] = [0] := by
  decide

end Nizam.BitaqaNaqis
