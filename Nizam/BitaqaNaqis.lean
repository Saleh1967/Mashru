import Nizam.NaqisWiratha

/-!
# طبقةُ المفهوم بالأوزان المبنيّة: بطاقةٌ بأقنعةٍ بتّيّة، والمفهومُ الناقص متبقّيها

قولُ المالك في الجلسة (2027-01-01، 14:47 بتوقيت عمّان): «اوجد نموذج معرفي له اوزان مبنية على المعرفة المحسوبة والتنبوء بالمفهوم الناقص»،
ثمّ (23:01) «ابني» على بنود «ما بقي» ومنها «طبقةُ المفهوم بالأوزان المبنيّة … وصلُ بطاقة C106 بالمتبقّي في Nizam/Naqis.lean». والتصميمُ قرارُ البنّاء.

**البطاقة** (حقولُ «البطاقة» في مرفق المالك `هرم_بلوم_والبطاقة_الدلالية_C106.xlsx`، غيرِ مودَع؛ أخذتُ منها الأقنعةَ الأربعة وحدها):
قناعُ الخواصّ المثبتة `khawass`، وقناعُ القابليّات `qabiliyyat`، وقناعُ الفعليّة `filiyya`، وقناعُ الموانع `mawani`. والمطلوبُ للمفهوم قائمةُ ذرّاتٍ
`matlub`، صيغتُه `Naqis.masar`. فالأوزانُ هنا الأقنعةُ نفسُها، والحكمُ المتبقّي `Nizam.Baqi.baqi` عليها، لا شيءَ متعلَّمًا.

ما تُثبته (لكلّ بطاقةٍ ومطلوب):
* `naqis_iff`: المتبقّي إكمالٌ وحيدٌ هو المطلوبُ مطروحًا منه المعلوم، ولا إكمالَ إن مسّه مانع. وفي المرفق «غياب المانع ليس إثبات قبول»، وهذا
  اتّجاهُه الآخر: المانعُ يردّ.
* `tamm_iff`: المفهومُ تامٌّ (الإكمالُ الفارغ) إذا وفقط إذا كانت ذرّاتُ المطلوب كلُّها في الخواصّ.
* `qabiliyya_la_tukmil`: المتبقّي لا يقرأ قناعَ القابليّات ولا قناعَ الفعليّة (وفي المرفق «القابلية ليست وقوعًا»).
* **الوراثة بالقانون الممضى** (`warith`): ما بتّه الأبُ خاصّةً أو مانعًا يبقى له، وما لم يبتّه يؤخذ من الابن: `Madlul.Wiratha.battQ` بتًّا بتًّا.
  - `warith_battQ`: لكلّ قسمٍ وأبٍ وفصل، بطاقةُ عقدة الوارث بـ`Madlul.Wiratha.warrith` هي وراثةُ بطاقتَي الأب والفصل بـ`warith`.
  - `wiratha_la_yunaqid` و`wiratha_yabutt` نظيرا `Madlul.Wiratha.warrith_la_yunaqid` و`warrith_yabutt`.
  - `wiratha_la_tazid`: حيث لا مانعَ للأب، كلُّ بتٍّ ناقصٍ بعد الوراثة كان ناقصًا قبلها. وبمانعٍ للأب يُردّ ما أثبته الابن (`shahid_wiratha`).
    وكانت `warith` قبل هذا التصحيح تأخذ خواصَّ الأب بـOR وموانعَ الابن وحدها، فكانت بطاقةُ الشاهد تامّةً، خلافَ `warrith_la_yunaqid`.
* **التعارض** (`taarud`): ذرّةٌ مطلوبةٌ في الخواصّ والموانع معًا. وفي المرفق قناعُ الموانع «يوقف الوراثة أو الترقية عند تعارض مثبت». المتبقّي يعدّ
  الذرّةَ المتعارضةَ معلومةً فلا يراها (`naqis_iff`، `testBit_qat`)، وعلى الشاهد ⟨1,0,0,1⟩ [0] يُخرج الإكمالَ الفارغ (`taarud_khafi`)؛ فالأداةُ تطبع
  التعارضَ بعد المتبقّي؛ حدٌّ معلَنٌ كـ`Nizam.IktimalLuqta.taarud_khafi`.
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
  deriving DecidableEq, Repr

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

/-- **الوراثة بالقانون الممضى** (`Madlul.Wiratha.battQ` بتًّا بتًّا): ما بتّه الأبُ خاصّةً أو مانعًا يبقى له، وما لم يبتّه يؤخذ من الابن. -/
def warith (ab ibn : Bitaqa) : Bitaqa :=
  { ibn with
    khawass := ab.khawass ||| Naqis.qat (ab.khawass ||| ab.mawani) ibn.khawass
    mawani := ab.mawani ||| Naqis.qat (ab.khawass ||| ab.mawani) ibn.mawani }

theorem warith_khawass (ab ibn : Bitaqa) (j : Nat) :
    (warith ab ibn).khawass.testBit j =
      if (ab.khawass ||| ab.mawani).testBit j then ab.khawass.testBit j else ibn.khawass.testBit j := by
  simp only [warith, Nat.testBit_or, testBit_qat]
  cases ab.khawass.testBit j <;> cases ab.mawani.testBit j <;> cases ibn.khawass.testBit j <;> simp

theorem warith_mawani (ab ibn : Bitaqa) (j : Nat) :
    (warith ab ibn).mawani.testBit j =
      if (ab.khawass ||| ab.mawani).testBit j then ab.mawani.testBit j else ibn.mawani.testBit j := by
  simp only [warith, Nat.testBit_or, testBit_qat]
  cases ab.khawass.testBit j <;> cases ab.mawani.testBit j <;> cases ibn.mawani.testBit j <;> simp

/-- **لا تناقضُ الوراثةُ الأب:** ما بتّه الأبُ يبقى له. -/
theorem wiratha_la_yunaqid (ab ibn : Bitaqa) (j : Nat) (h : (ab.khawass ||| ab.mawani).testBit j = true) :
    (warith ab ibn).khawass.testBit j = ab.khawass.testBit j ∧ (warith ab ibn).mawani.testBit j = ab.mawani.testBit j := by
  rw [warith_khawass, warith_mawani, h]; exact ⟨rfl, rfl⟩

/-- **وما لم يبتّه الأبُ يبتّه الابن.** -/
theorem wiratha_yabutt (ab ibn : Bitaqa) (j : Nat) (h : (ab.khawass ||| ab.mawani).testBit j = false) :
    (warith ab ibn).khawass.testBit j = ibn.khawass.testBit j ∧ (warith ab ibn).mawani.testBit j = ibn.mawani.testBit j := by
  rw [warith_khawass, warith_mawani, h]; exact ⟨rfl, rfl⟩

/-- **الوراثةُ لا تزيد ناقصًا حيث لا مانعَ للأب:** كلُّ بتٍّ في ناقص الوارث كان في ناقص الابن قبل الوراثة. -/
theorem wiratha_la_tazid (ab ibn : Bitaqa) (p : List Nat) (j : Nat) (hm : ab.mawani.testBit j = false) :
    (Naqis.qat (warith ab ibn).khawass (Naqis.maskOf p)).testBit j = true →
      (Naqis.qat ibn.khawass (Naqis.maskOf p)).testBit j = true := by
  simp only [testBit_qat, warith_khawass, Nat.testBit_or, hm, Bool.or_false]
  cases (Naqis.maskOf p).testBit j <;> cases ab.khawass.testBit j <;> cases ibn.khawass.testBit j <;> simp

/-- شاهد: أبٌ مانعُه البتُّ 0 وابنٌ خاصّتُه البتُّ 0: الوارثُ مانعُه البتُّ 0، فالمطلوبُ [0] لا إكمالَ له. -/
theorem shahid_wiratha : warith ⟨0, 0, 0, 1⟩ ⟨1, 0, 0, 0⟩ = ⟨0, 0, 0, 1⟩ ∧ naqis (warith ⟨0, 0, 0, 1⟩ ⟨1, 0, 0, 0⟩) [0] = [] := by
  decide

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

/-! ## الوراثةُ بالقانون الممضى على بطاقة العقدة -/

/-- موافقةُ قيمةٍ لما يطلبه القسم. -/
def wafqQ (m : Option Madlul.Tayin.Qima) (v : Madlul.Tayin.Qima) : Bool :=
  match m with
  | some w => v == w
  | none => false

/-- مخالفتُها: مبتوتةٌ بغير المطلوب. -/
def khilafQ (m : Option Madlul.Tayin.Qima) (v : Madlul.Tayin.Qima) : Bool :=
  match m with
  | some w => v != w && v != .laHukm
  | none => false

theorem muwafiq_wafq (q : Madlul.Tayin.Qism) (g : Madlul.NaqsWiratha.Khassa → Madlul.Tayin.Qima) (x : Madlul.NaqsWiratha.Khassa) :
    Nizam.NaqisWiratha.muwafiq q g x = wafqQ (Madlul.NaqsWiratha.matlub q x) (g x) := by
  unfold Nizam.NaqisWiratha.muwafiq wafqQ; cases Madlul.NaqsWiratha.matlub q x <;> rfl

theorem mukhalif_khilaf (q : Madlul.Tayin.Qism) (g : Madlul.NaqsWiratha.Khassa → Madlul.Tayin.Qima) (x : Madlul.NaqsWiratha.Khassa) :
    Nizam.NaqisWiratha.mukhalif q g x = khilafQ (Madlul.NaqsWiratha.matlub q x) (g x) := by
  unfold Nizam.NaqisWiratha.mukhalif khilafQ; cases Madlul.NaqsWiratha.matlub q x <;> rfl

/-- ما يطلبه قسمٌ ليس «لا حكم». -/
theorem matlub_batt (q : Madlul.Tayin.Qism) (x : Madlul.NaqsWiratha.Khassa) :
    Madlul.NaqsWiratha.matlub q x ≠ some .laHukm := by
  cases q <;> cases x <;> decide

private theorem bit_battQ (m : Option Madlul.Tayin.Qima) (hm : m ≠ some .laHukm) (a f : Madlul.Tayin.Qima) :
    wafqQ m (Madlul.Wiratha.battQ a f) = (if (wafqQ m a || khilafQ m a) = true then wafqQ m a else wafqQ m f) ∧
    khilafQ m (Madlul.Wiratha.battQ a f) = (if (wafqQ m a || khilafQ m a) = true then khilafQ m a else khilafQ m f) := by
  rcases m with _ | w
  · simp [wafqQ, khilafQ]
  · cases w <;> cases a <;> cases f <;> simp_all [wafqQ, khilafQ, Madlul.Wiratha.battQ]

private theorem testBit_qinaa_raqm (p : Madlul.NaqsWiratha.Khassa → Bool) (x : Madlul.NaqsWiratha.Khassa) :
    (Nizam.NaqisWiratha.qinaa p).testBit (Nizam.NaqisWiratha.raqm x) = p x := by
  apply Bool.eq_iff_iff.2
  rw [Nizam.NaqisWiratha.testBit_qinaa]
  constructor
  · rintro ⟨y, hy, e⟩
    rw [Nizam.NaqisWiratha.raqm_inj e] at hy
    exact hy
  · intro h
    exact ⟨x, h, rfl⟩

private theorem testBit_qinaa_kharij (p : Madlul.NaqsWiratha.Khassa → Bool) (j : Nat)
    (h : ∀ x, Nizam.NaqisWiratha.raqm x ≠ j) : (Nizam.NaqisWiratha.qinaa p).testBit j = false := by
  cases e : (Nizam.NaqisWiratha.qinaa p).testBit j
  · rfl
  · obtain ⟨x, _, hx⟩ := (Nizam.NaqisWiratha.testBit_qinaa p j).1 e
    exact absurd hx (h x)

/-- **وراثةُ البطاقة هي القانونُ الممضى:** بطاقةُ عقدة الوارث بـ`Madlul.Wiratha.warrith` هي `warith` على بطاقتَي الأب والفصل، لكلّ قسم. -/
theorem warith_battQ (q : Madlul.Tayin.Qism) (ab fasl : Madlul.Tayin.Khawass) :
    minQism q (Madlul.Wiratha.warrith ab fasl) = warith (minQism q ab) (minQism q fasl) := by
  have bit : ∀ j, ((minQism q (Madlul.Wiratha.warrith ab fasl)).khawass.testBit j =
        (warith (minQism q ab) (minQism q fasl)).khawass.testBit j) ∧
      ((minQism q (Madlul.Wiratha.warrith ab fasl)).mawani.testBit j =
        (warith (minQism q ab) (minQism q fasl)).mawani.testBit j) := by
    intro j
    rw [warith_khawass, warith_mawani]
    by_cases hj : ∃ x, Nizam.NaqisWiratha.raqm x = j
    · obtain ⟨x, rfl⟩ := hj
      simp only [minQism, Nizam.NaqisWiratha.maalum, Nizam.NaqisWiratha.manfi, Nat.testBit_or, testBit_qinaa_raqm,
        muwafiq_wafq, mukhalif_khilaf, Madlul.NaqsWiratha.qimaOf_warrith]
      exact bit_battQ _ (matlub_batt q x) _ _
    · have hj' : ∀ x, Nizam.NaqisWiratha.raqm x ≠ j := fun x e => hj ⟨x, e⟩
      simp only [minQism, Nizam.NaqisWiratha.maalum, Nizam.NaqisWiratha.manfi, Nat.testBit_or, testBit_qinaa_kharij _ _ hj']
      exact ⟨rfl, rfl⟩
  have hk := Nat.eq_of_testBit_eq (fun j => (bit j).1)
  have hm := Nat.eq_of_testBit_eq (fun j => (bit j).2)
  revert hk hm
  simp only [minQism, warith]
  intro hk hm
  rw [hk, hm]

/-! ## التعارضُ في البطاقة -/

/-- **التعارض:** ذرّةٌ مطلوبةٌ في الخواصّ والموانع معًا. -/
def taarud (b : Bitaqa) (p : List Nat) : Bool := p.any fun j => b.khawass.testBit j && b.mawani.testBit j

theorem taarud_iff (b : Bitaqa) (p : List Nat) :
    taarud b p = true ↔ ∃ j ∈ p, b.khawass.testBit j = true ∧ b.mawani.testBit j = true := by
  simp [taarud, List.any_eq_true]

/-- **حدٌّ معلَن، على الشاهد:** بطاقةٌ ذرّتُها المطلوبةُ الوحيدةُ معلومةٌ ممنوعةٌ يُخرج متبقّيها الإكمالَ الفارغ؛ وعمومًا يعدّ المتبقّي الذرّةَ المتعارضةَ
معلومةً (`naqis_iff`)، فلا يراها. -/
theorem taarud_khafi : naqis ⟨1, 0, 0, 1⟩ [0] = [0] ∧ taarud ⟨1, 0, 0, 1⟩ [0] = true := by decide

end Nizam.BitaqaNaqis
