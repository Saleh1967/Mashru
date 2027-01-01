import Nizam.Naqis
import Madlul.NaqsWiratha

/-!
# وصلُ المتبقّي بدفتر الوراثة: «الناقصُ» في تصنيف الأقسام الأربعة هو المتبقّي بعينه

سندُه طلبُ المالك في الجلسة (2026-12-31، 11:06 بتوقيت عمّان): «… وجبر رياضي للمفهوم الناقص في كلّ مجال من المعرفة المحسوبة والتنبوء بالمفهوم الناقص
واستكماله …»؛ ثمّ قولُه (17:20) على قائمة قراراتٍ عرضها البنّاء: «انا اوافق على كل ما تقترح ونفذه بند بند واحذف وطور انت مفوض بالمطلوب وانا موافق واوقع
لك على ذلك نفذ الرأي الذي اقترحته بكل البنود موافق». **واختيارُ هذا المجال (وراثة الأقسام: `Madlul/NaqsWiratha.lean`) لا المجالِ الآخر المرشَّح
(`Nabt/Obligations.lean`، ولم أقرأه) اختيارُ البنّاء** حين لم يعيّنه المالك؛ وهو بعد جدول السلّم (`Nizam/NaqisSullam.lean`)
والمسار (`Nizam/NaqisTaallum.lean`)، ولا يُقال به «في كلّ مجال».

القطعةُ تعيدُ كتابةَ ما في `Madlul/NaqsWiratha.lean` بلغة المتبقّي (`Nizam.Baqi.baqi`) ولا تضيف معرفةً لغويّةً جديدة. تعيينُ البنّاء:

* الذرّاتُ خانات الخواصّ الخمس (`idx`: التغذّي، النموّ، الموت، الانتقال، العقل) رقمًا `raqm`.
* صيغةُ القسم `q` وصلُ ذرّات ما يطلبه القسمُ (`matlub q x = some _`): `sighaQism q = Naqis.masar (talab q)`.
* **المعلومُ** `K` (`maalum`): الخواصُّ التي قيمتُها في العقدة توافق قيمتَها المطلوبة؛ **المنفيُّ** `D` (`manfi`): ما خالفها بقيمةٍ محكومٍ بها
  (لا «لا حكم»)؛ **الناقصُ** Δ (`naqsMask`): ما يطلبه القسمُ وهو «لا حكم» في العقدة — وهو `naqs q k` في الوراثة (`naqsMask_naqs`).

ما تُثبته المبرهنات (Lean 4.34.1، بلا Mathlib؛ مسلّماتُها ضمن propext/Classical.choice/Quot.sound، وسطرُ `#print axioms` لكلّ واحدةٍ في Audit.lean):
1. **المتبقّي لصيغةٍ موجبةٍ على أيّ معلومٍ ومنفيّ** (`mem_baqi_masar`): `x ∈ baqi K D (masar p) ↔ x = qat K (maskOf p) ∧ x &&& D = 0` — إكمالٌ وحيدٌ
   إن وُجد: المطلوبُ مطروحًا منه المعلوم، بشرط ألّا يمسّ المنفيّ.
2. **متبقّي صيغة القسم** (`mem_baqi_qism`، وعلى خواصّ العقدة `mem_baqi_wiratha`): عنصرُه Δ وحدُه، ولا عنصرَ إن وُجدت مخالِفة (`mardud q k = true`).
3. **قراءةُ أحكام دفتر nabt من المتبقّي:** مرخَّصٌ ⟺ `0 ∈ baqi` ⟺ `sannif k = some q` (`sifr_fi_baqi_iff`، `murakhkhas_iff_baqi`)؛ مردودٌ ⟺ `baqi = []`
   (`baqi_nil_iff`، `mardud_iff_baqi`)؛ معلَّقٌ ⟺ `baqi ≠ []` و`0 ∉ baqi` (`muallaq_iff_baqi`).
4. **اللازمُ في كلّ إكمالٍ هو الناقصُ بعينه** (`lazim_iff_naqs`): إن لم يُرَدَّ القسمُ فخاصّةٌ تلزم كلَّ إكمالٍ ⟺ هي في `naqs q k`.

وما لا تُثبته: أنّ `matlub` (ما يطلبه كلُّ قسم) وقيمَ العقدة `qimaOf` صحيحةٌ في اللغة — مُدخَلان من `Madlul/Tayin.lean` و`Madlul/NaqsWiratha.lean` بتعيين
المالك وتعيين البنّاء؛ ولا وصلَ هذه الصيغة بمسار التعلّم (`Nizam/NaqisTaallum.lean`) ولا ببقيّة مجالات `Madlul` و`Nabt`. والشواهد (`shahid_*`) أمثلةُ `decide`
على أقسامٍ وعقدٍ معيَّنة: توضّح الأقوالَ ولا تبرهن عمومها (والعمومُ في مبرهنات الأقسام 1–4 لكلّ قسمٍ وعقدة).
-/

set_option autoImplicit false

namespace Nizam
namespace NaqisWiratha

open Nizam.Baqi
open Madlul.NaqsWiratha
open Madlul.Tayin (Qism Qima Khawass)

/-! ## ١. الخاصّةُ رقمًا، وأقنعةُ الخواصّ -/

/-- رقمُ خانة الخاصّة في القناع (٠–٤)، هو خانتُها في دفتر nabt (`idx`). -/
def raqm (x : Khassa) : Nat := (idx x).val

theorem raqm_inj {x y : Khassa} (h : raqm x = raqm y) : x = y := by
  have h' : idx x = idx y := Fin.ext h
  rw [← khassaOf_idx x, ← khassaOf_idx y, h']

/-- قناعُ الخواصّ التي يصدق عليها شرطٌ. -/
def qinaa (p : Khassa → Bool) : Nat := Naqis.maskOf ((Khassa.all.filter p).map raqm)

theorem testBit_qinaa (p : Khassa → Bool) (j : Nat) :
    (qinaa p).testBit j = true ↔ ∃ x, p x = true ∧ raqm x = j := by
  unfold qinaa
  rw [Naqis.testBit_maskOf, List.mem_map]
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact ⟨x, (List.mem_filter.1 hx).2, rfl⟩
  · rintro ⟨x, hx, rfl⟩
    exact ⟨x, List.mem_filter.2 ⟨Khassa.mem_all x, hx⟩, rfl⟩

/-! ## ٢. صيغةُ القسم، والمعلومُ والمنفيُّ والناقص من خواصّ العقدة -/

/-- الخاصّةُ مطلوبةٌ للقسم q. -/
def talabP (q : Qism) (x : Khassa) : Bool := (matlub q x).isSome

/-- موافقةٌ: الخاصّةُ مطلوبةٌ وهي على قطبها (الموجبُ في دفتر nabt). -/
def muwafiq (q : Qism) (g : Khassa → Qima) (x : Khassa) : Bool :=
  match matlub q x with
  | some v => g x == v
  | none => false

/-- مخالفةٌ: الخاصّةُ مطلوبةٌ وبُتّت بخلاف قطبها (السالبُ في دفتر nabt). -/
def mukhalif (q : Qism) (g : Khassa → Qima) (x : Khassa) : Bool :=
  match matlub q x with
  | some v => g x != v && g x != .laHukm
  | none => false

/-- الناقص: الخاصّةُ مطلوبةٌ وهي «لا حكم» (Δ). -/
def naqsP (q : Qism) (g : Khassa → Qima) (x : Khassa) : Bool :=
  (matlub q x).isSome && g x == .laHukm

/-- مسارُ المطلوب: أرقامُ الخواصّ التي يقرؤها القسم. -/
def talab (q : Qism) : List Nat := (Khassa.all.filter (talabP q)).map raqm

/-- **صيغةُ القسم:** ربطُ ذرّات خواصّه المطلوبة (ذرّةٌ لكلّ خاصّةٍ مطلوبة: «هي على قطبها»). -/
def sighaQism (q : Qism) : Sigha := Naqis.masar (talab q)

/-- المعلومُ K: قناعُ الخواصّ الموافِقة. -/
def maalum (q : Qism) (g : Khassa → Qima) : Nat := qinaa (muwafiq q g)

/-- المنفيُّ D: قناعُ الخواصّ المخالِفة. -/
def manfi (q : Qism) (g : Khassa → Qima) : Nat := qinaa (mukhalif q g)

/-- قناعُ Δ. -/
def naqsMask (q : Qism) (g : Khassa → Qima) : Nat := qinaa (naqsP q g)

theorem maskOf_talab (q : Qism) : Naqis.maskOf (talab q) = qinaa (talabP q) := rfl

/-- قناعُ Δ على خواصّ العقدة هو قناعُ قائمة `naqs q k` بعينها. -/
theorem naqsMask_naqs (q : Qism) (k : Khawass) :
    naqsMask q (qimaOf k) = Naqis.maskOf ((naqs q k).map raqm) := rfl

/-- المردودُ هنا هو وجودُ مخالِفة. -/
theorem mardud_eq (q : Qism) (k : Khawass) :
    mardud q k = Khassa.all.any (mukhalif q (qimaOf k)) := rfl

/-- أحوالُ الخاصّة المطلوبة ثلاثةٌ متباعدة: موافقةٌ أو ناقصةٌ أو مخالِفة. -/
theorem hal (q : Qism) (g : Khassa → Qima) (x : Khassa) (h : talabP q x = true) :
    (muwafiq q g x = true ∧ naqsP q g x = false ∧ mukhalif q g x = false) ∨
    (muwafiq q g x = false ∧ naqsP q g x = true ∧ mukhalif q g x = false) ∨
    (muwafiq q g x = false ∧ naqsP q g x = false ∧ mukhalif q g x = true) := by
  unfold talabP at h
  cases hm : matlub q x with
  | none => simp [hm] at h
  | some v =>
    have hv : v ≠ .laHukm := fun e => matlub_la_laHukm q x (by rw [hm, e])
    simp only [muwafiq, naqsP, mukhalif, hm, Option.isSome_some, Bool.true_and]
    cases v <;> cases hg : g x <;> simp_all

theorem muwafiq_talab {q : Qism} {g : Khassa → Qima} {x : Khassa}
    (h : muwafiq q g x = true) : talabP q x = true := by
  unfold muwafiq at h
  unfold talabP
  cases hm : matlub q x <;> simp_all

theorem mukhalif_talab {q : Qism} {g : Khassa → Qima} {x : Khassa}
    (h : mukhalif q g x = true) : talabP q x = true := by
  unfold mukhalif at h
  unfold talabP
  cases hm : matlub q x <;> simp_all

theorem naqsP_talab {q : Qism} {g : Khassa → Qima} {x : Khassa}
    (h : naqsP q g x = true) : talabP q x = true := by
  unfold naqsP at h
  unfold talabP
  cases hh : (matlub q x).isSome <;> simp_all

/-! ## ٣. المتبقّي لمسارٍ عامّ: إكمالٌ وحيد -/

/-- **متبقّي ربطِ ذرّاتٍ** (أيّ مسارٍ، لا مسارَ قسمٍ وحدَه): إكمالٌ وحيدٌ هو «المطلوب مطروحًا منه المعلوم»، بشرط ألّا يمسّ المنفيّ.
هذا ما يجعل الناقصَ في أيّ مجالٍ يُصاغ مساراتٍ مفردًا لا قائمةَ بدائل. -/
theorem mem_baqi_masar (K D : Nat) (p : List Nat) (x : Nat) :
    x ∈ baqi K D (Naqis.masar p) ↔ x = Naqis.qat K (Naqis.maskOf p) ∧ x &&& D = 0 := by
  have hy : ∀ y, Naqis.Yukmil K D (Naqis.masar p) y ↔
      y &&& D = 0 ∧ dimn (Naqis.maskOf p) (K ||| y) = true := by
    intro y
    unfold Naqis.Yukmil
    rw [Naqis.qima_masar]
  rw [Naqis.mem_baqi_iff]
  simp only [hy]
  constructor
  · rintro ⟨⟨hD, hq⟩, hmin⟩
    have hle : dimn (Naqis.qat K (Naqis.maskOf p)) x = true := Naqis.dimn_qat_min K _ x hq
    have hDr : Naqis.qat K (Naqis.maskOf p) &&& D = 0 := Naqis.and_zero_dimn hD hle
    have heq : Naqis.qat K (Naqis.maskOf p) = x :=
      hmin _ ⟨hDr, Naqis.dimn_mask_qat K _⟩ hle
    exact ⟨heq.symm, hD⟩
  · rintro ⟨rfl, hD⟩
    refine ⟨⟨hD, Naqis.dimn_mask_qat K _⟩, fun y hy' hyx => ?_⟩
    have hle : dimn (Naqis.qat K (Naqis.maskOf p)) y = true := Naqis.dimn_qat_min K _ y hy'.2
    exact Naqis.dimn_antisym hyx hle

/-! ## ٤. الأقنعةُ على خواصّ العقدة: الطرحُ يعطي Δ وما خالف -/

/-- بتُّ المطروح (المطلوبُ إلّا المعلوم): خاصّةٌ ناقصةٌ أو مخالِفة، لا غيرُهما. -/
theorem testBit_qat_qism (q : Qism) (g : Khassa → Qima) (j : Nat) :
    (Naqis.qat (maalum q g) (qinaa (talabP q))).testBit j = true ↔
      ∃ x, (naqsP q g x = true ∨ mukhalif q g x = true) ∧ raqm x = j := by
  rw [Naqis.qat_bit, Bool.and_eq_true, Bool.not_eq_true', testBit_qinaa]
  constructor
  · rintro ⟨⟨x, hx, rfl⟩, hk⟩
    refine ⟨x, ?_, rfl⟩
    rcases hal q g x hx with ⟨h1, _, _⟩ | ⟨_, h2, _⟩ | ⟨_, _, h3⟩
    · exfalso
      have hb : (qinaa (muwafiq q g)).testBit (raqm x) = true := (testBit_qinaa _ _).2 ⟨x, h1, rfl⟩
      unfold maalum at hk
      rw [hb] at hk
      exact Bool.noConfusion hk
    · exact Or.inl h2
    · exact Or.inr h3
  · rintro ⟨x, hx, rfl⟩
    have hxt : talabP q x = true := by
      rcases hx with h | h
      · exact naqsP_talab h
      · exact mukhalif_talab h
    refine ⟨⟨x, hxt, rfl⟩, ?_⟩
    unfold maalum
    cases hb : (qinaa (muwafiq q g)).testBit (raqm x)
    · rfl
    · exfalso
      obtain ⟨y, hy, hyx⟩ := (testBit_qinaa _ _).1 hb
      have hyx' : y = x := raqm_inj hyx
      subst hyx'
      rcases hal q g y hxt with ⟨_, h2, h3⟩ | ⟨h1, _, _⟩ | ⟨h1, _, _⟩
      · rcases hx with h | h <;> simp_all
      · simp_all
      · simp_all

theorem not_any_mukhalif {q : Qism} {g : Khassa → Qima}
    (h : Khassa.all.any (mukhalif q g) = false) (x : Khassa) : mukhalif q g x = false := by
  cases hh : mukhalif q g x
  · rfl
  · exfalso
    have h' : Khassa.all.any (mukhalif q g) = true :=
      List.any_eq_true.2 ⟨x, Khassa.mem_all x, hh⟩
    rw [h] at h'
    exact absurd h' (by decide)

theorem manfi_sifr {q : Qism} {g : Khassa → Qima}
    (h : Khassa.all.any (mukhalif q g) = false) : manfi q g = 0 := by
  apply Nat.eq_of_testBit_eq
  intro j
  cases hb : (manfi q g).testBit j
  · simp
  · exfalso
    obtain ⟨x, hx, -⟩ := (testBit_qinaa _ _).1 hb
    rw [not_any_mukhalif h x] at hx
    exact absurd hx (by decide)

/-- بلا مخالِفةٍ: المطلوبُ مطروحًا منه المعلومُ هو Δ بعينه. -/
theorem qat_eq_naqsMask {q : Qism} {g : Khassa → Qima}
    (h : Khassa.all.any (mukhalif q g) = false) :
    Naqis.qat (maalum q g) (Naqis.maskOf (talab q)) = naqsMask q g := by
  apply Nat.eq_of_testBit_eq
  intro j
  apply Bool.eq_iff_iff.2
  rw [maskOf_talab, testBit_qat_qism]
  unfold naqsMask
  rw [testBit_qinaa]
  constructor
  · rintro ⟨x, hx | hx, e⟩
    · exact ⟨x, hx, e⟩
    · rw [not_any_mukhalif h x] at hx
      exact absurd hx (by decide)
  · rintro ⟨x, hx, e⟩
    exact ⟨x, Or.inl hx, e⟩

/-- مع مخالِفةٍ: المطروحُ يمسّ المنفيَّ. -/
theorem qat_and_manfi_ne {q : Qism} {g : Khassa → Qima}
    (h : Khassa.all.any (mukhalif q g) = true) :
    Naqis.qat (maalum q g) (Naqis.maskOf (talab q)) &&& manfi q g ≠ 0 := by
  obtain ⟨x, -, hx⟩ := List.any_eq_true.1 h
  intro h0
  have hb1 : (Naqis.qat (maalum q g) (Naqis.maskOf (talab q))).testBit (raqm x) = true := by
    rw [maskOf_talab, testBit_qat_qism]
    exact ⟨x, Or.inr hx, rfl⟩
  have hb2 : (manfi q g).testBit (raqm x) = true := (testBit_qinaa _ _).2 ⟨x, hx, rfl⟩
  have h1 := congrArg (fun n => n.testBit (raqm x)) h0
  simp only [Nat.testBit_and, hb1, hb2, Bool.and_self] at h1
  exact absurd h1 (by simp)

/-! ## ٥. المتبقّي لصيغة القسم هو Δ وحدَه -/

/-- **المبرهنةُ المركزيّة:** عنصرُ متبقّي صيغة القسم فوق المعلوم K والمنفيّ D هو Δ بعينه، ولا عنصرَ إن وُجدت مخالِفة. -/
theorem mem_baqi_qism (q : Qism) (g : Khassa → Qima) (x : Nat) :
    x ∈ baqi (maalum q g) (manfi q g) (sighaQism q) ↔
      Khassa.all.any (mukhalif q g) = false ∧ x = naqsMask q g := by
  unfold sighaQism
  rw [mem_baqi_masar]
  cases hany : Khassa.all.any (mukhalif q g)
  · rw [qat_eq_naqsMask hany, manfi_sifr hany]
    simp
  · have hne := qat_and_manfi_ne hany
    constructor
    · rintro ⟨rfl, hD⟩
      exact absurd hD hne
    · rintro ⟨h, -⟩
      exact absurd h (by simp)

/-- **على خواصّ العقدة:** المتبقّي هو `maskOf` رقمَي Δ = `naqs q k` من الوراثة، أو لا شيءَ إن كان القسمُ `mardud`. -/
theorem mem_baqi_wiratha (q : Qism) (k : Khawass) (x : Nat) :
    x ∈ baqi (maalum q (qimaOf k)) (manfi q (qimaOf k)) (sighaQism q) ↔
      mardud q k = false ∧ x = Naqis.maskOf ((naqs q k).map raqm) :=
  mem_baqi_qism q (qimaOf k) x

theorem baqi_nil_iff (q : Qism) (k : Khawass) :
    baqi (maalum q (qimaOf k)) (manfi q (qimaOf k)) (sighaQism q) = [] ↔ mardud q k = true := by
  constructor
  · intro h
    cases hm : mardud q k
    · exfalso
      have hx : Naqis.maskOf ((naqs q k).map raqm) ∈
          baqi (maalum q (qimaOf k)) (manfi q (qimaOf k)) (sighaQism q) :=
        (mem_baqi_wiratha q k _).2 ⟨hm, rfl⟩
      rw [h] at hx
      exact List.not_mem_nil hx
    · rfl
  · intro h
    apply List.eq_nil_iff_forall_not_mem.2
    intro x hx
    have := ((mem_baqi_wiratha q k x).1 hx).1
    rw [h] at this
    exact absurd this (by decide)

theorem maskOf_eq_zero_iff (l : List Nat) : Naqis.maskOf l = 0 ↔ l = [] := by
  constructor
  · intro h
    cases l with
    | nil => rfl
    | cons i l =>
      exfalso
      have hb : (Naqis.maskOf (i :: l)).testBit i = true :=
        (Naqis.testBit_maskOf _ _).2 List.mem_cons_self
      rw [h] at hb
      simp at hb
  · rintro rfl
    rfl

/-- **«مرخَّص» عند الوراثة هو الصفرُ في المتبقّي:** القسمُ ينطبق على العقدة (`sannif k = some q`) إذا وفقط إذا كان الإكمالُ الفارغ إكمالًا. -/
theorem sifr_fi_baqi_iff (q : Qism) (k : Khawass) :
    0 ∈ baqi (maalum q (qimaOf k)) (manfi q (qimaOf k)) (sighaQism q) ↔
      Madlul.Tayin.sannif k = some q := by
  rw [Madlul.Tayin.sannif_iff, shurut_iff, P_iff]
  unfold sighaQism
  rw [Naqis.qima_masar, maskOf_talab, dimn_iff]
  constructor
  · intro h x v hm
    have ht : talabP q x = true := by simp [talabP, hm]
    obtain ⟨y, hy, hyx⟩ := (testBit_qinaa _ _).1
      (h (raqm x) ((testBit_qinaa _ _).2 ⟨x, ht, rfl⟩))
    have hyx' : y = x := raqm_inj hyx
    subst hyx'
    simpa [muwafiq, hm] using hy
  · intro h i hi
    obtain ⟨x, hx, rfl⟩ := (testBit_qinaa _ _).1 hi
    refine (testBit_qinaa _ _).2 ⟨x, ?_, rfl⟩
    unfold talabP at hx
    cases hm : matlub q x with
    | none => simp [hm] at hx
    | some v => simp [muwafiq, hm, h x v hm]

/-! ## ٦. أحكامُ دفتر nabt الثلاثة تُقرأ من المتبقّي -/

theorem murakhkhas_iff_baqi (q : Qism) (k : Khawass) :
    hukmNabt q k = .licensed ↔
      0 ∈ baqi (maalum q (qimaOf k)) (manfi q (qimaOf k)) (sighaQism q) := by
  rw [murakhkhas_iff, sifr_fi_baqi_iff]

theorem mardud_iff_baqi (q : Qism) (k : Khawass) :
    hukmNabt q k = .rejected ↔
      baqi (maalum q (qimaOf k)) (manfi q (qimaOf k)) (sighaQism q) = [] := by
  rw [mardud_iff, baqi_nil_iff]

theorem muallaq_iff_baqi (q : Qism) (k : Khawass) :
    hukmNabt q k = .pending ↔
      baqi (maalum q (qimaOf k)) (manfi q (qimaOf k)) (sighaQism q) ≠ [] ∧
      0 ∉ baqi (maalum q (qimaOf k)) (manfi q (qimaOf k)) (sighaQism q) := by
  rw [muallaq_iff]
  constructor
  · rintro ⟨hm, hn⟩
    refine ⟨fun h => ?_, fun h0 => ?_⟩
    · have := (baqi_nil_iff q k).1 h
      rw [hm] at this
      exact absurd this (by decide)
    · have := (mem_baqi_wiratha q k 0).1 h0
      exact hn (List.map_eq_nil_iff.1 ((maskOf_eq_zero_iff _).1 this.2.symm))
  · rintro ⟨hne, h0⟩
    have hm : mardud q k = false := by
      cases hh : mardud q k
      · rfl
      · exact absurd ((baqi_nil_iff q k).2 hh) hne
    refine ⟨hm, fun hn => h0 ((mem_baqi_wiratha q k 0).2 ⟨hm, ?_⟩)⟩
    rw [hn]
    rfl

/-! ## ٧. اللازمُ المحسوب في كلّ إكمالٍ هو Δ -/

theorem mem_naqs_iff_bit (q : Qism) (k : Khawass) (x : Khassa) :
    x ∈ naqs q k ↔ (Naqis.maskOf ((naqs q k).map raqm)).testBit (raqm x) = true := by
  rw [Naqis.testBit_maskOf, List.mem_map]
  constructor
  · intro h
    exact ⟨x, h, rfl⟩
  · rintro ⟨y, hy, hyx⟩
    exact (raqm_inj hyx) ▸ hy

/-- **ما يلزم كلَّ إكمالٍ هو الناقصُ بعينه:** إن لم يُردَّ القسمُ فقناعُ اللازم من المتبقّي ببتّ كلّ خاصّةٍ يقول إنّها في `naqs q k`. -/
theorem lazim_iff_naqs (q : Qism) (k : Khawass) (h : mardud q k = false) (x : Khassa) :
    (Naqis.lazimMask (baqi (maalum q (qimaOf k)) (manfi q (qimaOf k)) (sighaQism q))).testBit (raqm x) = true ↔
      x ∈ naqs q k := by
  have hne : baqi (maalum q (qimaOf k)) (manfi q (qimaOf k)) (sighaQism q) ≠ [] := fun e => by
    have := (baqi_nil_iff q k).1 e
    rw [h] at this
    exact absurd this (by decide)
  rw [Naqis.testBit_lazimMask hne, mem_naqs_iff_bit q k x]
  constructor
  · intro hall
    exact hall _ ((mem_baqi_wiratha q k _).2 ⟨h, rfl⟩)
  · intro hb y hy
    rw [((mem_baqi_wiratha q k y).1 hy).2]
    exact hb

/-! ## ٨. على الشاهد -/

/-- عقدةٌ معلومٌ فيها التغذّي وحده (والباقي «لا حكم»). -/
def kTaghadhdhi : Khawass := { taghadhdhi := .naam }

/-- نباتٌ تامّ: الحياةُ الثلاث «نعم» والانتقالُ «لا» والعقلُ لا يُسأل عنه. -/
def kNabat : Khawass := { taghadhdhi := .naam, numuw := .naam, mawt := .naam, intiqal := .la }

/-- عقدةٌ تغذّت وعقلُها «لا». -/
def kTaghadhdhiAqlLa : Khawass := { taghadhdhi := .naam, aql := .la }

/-- الإنسانُ على عقدةٍ معلومٌ فيها التغذّي وحدَه: المتبقّي إكمالٌ وحيدٌ هو الخواصُّ الأربعُ الباقية (أرقامُها ١–٤ = القناع ٣٠). -/
theorem shahid_insan_naqs :
    baqi (maalum .insan (qimaOf kTaghadhdhi)) (manfi .insan (qimaOf kTaghadhdhi)) (sighaQism .insan) = [30] := by
  decide

/-- والقناعُ ٣٠ هو `naqs` بعينه: النموُّ والموتُ والانتقالُ والعقل. -/
theorem shahid_insan_delta :
    naqs .insan kTaghadhdhi = [.numuw, .mawt, .intiqal, .aql] := by
  decide

/-- الحيوانُ على العقدة نفسِها: القناعُ نفسُه (لأنّ المطلوب الخمسُ كلُّها). -/
theorem shahid_hayawan_naqs :
    baqi (maalum .hayawan (qimaOf kTaghadhdhi)) (manfi .hayawan (qimaOf kTaghadhdhi)) (sighaQism .hayawan) = [30] := by
  decide

/-- الجمادُ على عقدةٍ فارغة: يلزمه التغذّي والنموُّ والانتقالُ «لا» (الخانات ٠ و١ و٣ = ١١). -/
theorem shahid_jamad_farigh :
    baqi (maalum .jamad (qimaOf {})) (manfi .jamad (qimaOf {})) (sighaQism .jamad) = [11] := by
  decide

/-- النباتُ التامّ مرخَّصٌ: الصفرُ في متبقّيه وحدَه. -/
theorem shahid_nabat_murakhkhas :
    baqi (maalum .nabat (qimaOf kNabat)) (manfi .nabat (qimaOf kNabat)) (sighaQism .nabat) = [0] := by
  decide

/-- عقلٌ «لا» يردّ الإنسانَ: متبقّيه فارغ، وهو `mardud`. -/
theorem shahid_insan_mardud :
    baqi (maalum .insan (qimaOf kTaghadhdhiAqlLa)) (manfi .insan (qimaOf kTaghadhdhiAqlLa)) (sighaQism .insan) = []
      ∧ mardud .insan kTaghadhdhiAqlLa = true := by
  decide

/-- وذلك العقلُ «لا» يوافق الحيوانَ فلا يردّه، ولا يرخّصه تامًّا: يبقى النموُّ والموتُ والانتقالُ ناقصةً (القناعُ ١٤، أي الخانات ١ و٢ و٣). -/
theorem shahid_hayawan_aql_la :
    baqi (maalum .hayawan (qimaOf kTaghadhdhiAqlLa)) (manfi .hayawan (qimaOf kTaghadhdhiAqlLa)) (sighaQism .hayawan) = [14] := by
  decide

end NaqisWiratha
end Nizam
