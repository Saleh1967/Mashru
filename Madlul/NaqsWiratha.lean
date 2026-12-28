/-
  Madlul/NaqsWiratha.lean — النقصُ Δ على سلسلة الوراثة: صاحبُ المقدّمة، ومسارُ التعلّق، والقطعُ في منتصف السلسلة، والأفعالُ الأربعة؛
  والجسرُ إلى دفتر nabt (`Nabt/PropertyEvidence.lean`: `Required`، `Ledger`، `Missing`، `judge`).

  **الطلب.** رسالةُ المالك في الجلسة (2026-12-26، 23:32 بتوقيت عمّان)، وفيها مقترحٌ ألصقه (المسارُ الهجين: عزلُ الفضاءات الفاعلة ثمّ
  تقطيرُ القواعد ثمّ تصفيتُها بمحقّقٍ مستقلّ؛ وصيغةُ النقص Δ(g, K) = Required(g) ∖ Verified(K)؛ والأفعالُ الأربعة Change/Preserve/Withdraw/
  Restore)، وسؤالُه: «إذا أردتَ إسقاط مبرهنة النقص … على سلسلة الوراثة والتوريث هذه، أيّ طبقةٍ منها تقابل «صاحب المقدمة» (BindOwner) وأيّها
  تقابل «مسار التعلّق الكامل» — وكيف سيكشف هذا الإسقاط عن «المفهوم الناقص» عندما ينقطع التوريث في منتصف السلسلة بدل أن يكتفي القارئ
  بنافذةٍ محلية؟ طبق منهجية nabt in our Mashru». والتصميمُ قرارُ البنّاء. و«نبت ٧٧» و`BindOwner`/`SelectScope` وأعدادُها في رسالته
  لم يقرأها البنّاء في مصدرها: لا أثرَ للّفظين في نسخة `sonaiso/nabt` التي عند البنّاء (`5824e9c`، 2026-12-22)؛ فالمقابلةُ هنا على وصف
  المالك في الرسالة، لا على نصّ نبت ٧٧.

  **ما يُبنى عليه (مقروءٌ في الجلسة):** `Madlul/Tayin.lean` (الخواصُّ الخمس بقيمةٍ ثلاثيّة، والأقسامُ الأربعة بشروطها `shurut`، و`sannif`،
  و`sannif_iff`)، و`Madlul/Wiratha.lean` (`battQ`، `warrith`، `Shajara`، `Shajara.khawass`: الجنسُ الأعلى يبتّ وما تركه «لا حكم» يبتّه الفصل)،
  و`Nabt/PropertyEvidence.lean` (دفترُ nabt: المطلوبُ قناعٌ على `Fin width`، والدفترُ موجبٌ وسالب، والحكمُ `judge`: تعارض/مردود/معلَّق/مرخَّص،
  و`Missing` هو Δ بعينه: مطلوبٌ لا موجبَ له ولا سالب)، و`Madlul/NTP/Wasl.lean` (وراثةُ NTP بأبٍ واحد هي `warrith`)، و`Jisr/QabiliyyaJins.lean`
  (قاضي الحمل `hukmMujarrad`: «لا جنس» حيث `sannif` بلا حكم).

  **الجواب في أسماء الدوالّ:**
  - **صاحبُ المقدّمة (BindOwner)** = `malik`: أعلى عقدةٍ على مسار التعلّق بتّت الخاصّة (الجنسُ يسبق النوع، لأنّ `battQ` تُبقي ما بتّه الجنس:
    `qimaMasar_malik`). فالحياةُ للإنسان صاحبُها «الحيّ»، والانتقالُ صاحبُه «الحيوان-الجنس»، والعقلُ الإنسانُ نفسُه (`malik_shahid`).
  - **مسارُ التعلّق الكامل** = `masar`: العقدةُ وآباؤها صعودًا إلى الجذر؛ وخواصُّ Wiratha هي الوراثةُ على هذا المسار بعينه
    (`khawass_irth`، `qimaOf_irth`). و**النافذةُ المحلّيّة** = المسارُ مقطوعًا بوقودٍ `w` (`masar_prefix`).
  - **Δ(g, K)** = `naqs q k`: ما تطلبه شروطُ القسم q (`matlub`) وبقي «لا حكم» في خواصّ العقدة بعد الوراثة؛ وهو `Nabt.PropertyEvidence.Missing`
    على المطلوب والدفتر بعينهما (`naqs_missing`)، و`judge` على ذلك: مرخَّصٌ ⟺ `sannif k = some q` (`murakhkhas_iff`)، ومردودٌ ⟺ خاصّةٌ مطلوبةٌ
    بُتّت بخلاف قطبها (`mardud_iff`)، ومعلَّقٌ ⟺ لا مردودَ وΔ غيرُ خالٍ (`muallaq_iff`)، ولا تعارضَ أبدًا (`la_taarud`، `la_conflict`). فـ«لا حكم» في
    `sannif` (و«لا جنس» عند القاضي: `laJins_iff`) ينشقّ إلى معلَّقٍ باسم نقصه أو مردودٍ بلا قسم (`tafsir_laHukm`).
  - **القطعُ في منتصف السلسلة** = `qat`: إسقاطُ أبي عقدةٍ. والمبرهنةُ العامّة على المسار المقطوع (`naqs_qat`): ما يدخل Δ بالقطع هو بالضبط
    المطلوبُ الذي **صاحبُه فيما قُطع** ولا تبتّه عقدةٌ فيما بقي — فالمفهومُ الناقص يُسمّى بصاحبه، لا بـ«لا حكم» مبهم؛ والنافذةُ المحلّيّة
    حالةٌ منه (`naqs_nafidha`). وعلى الشاهد: قطعُ «الحيوان-الجنس» عن «الحيّ» يُدخل في Δ الإنسان التغذّيَ والنموَّ والموت — خواصَّ «الحيّ»
    بعينها (`qat_shahid`)، ونافذةُ وقودٍ 1 مثلُه ووقودُ 2 يبلغ الحيّ (`nafidha_shahid`).
  - **الأفعالُ الأربعة** على صاحب المقدّمة (`badal`): التغييرُ ينفذ إلى الوارث (`taghyir_malik`)، وتغييرُ ما دون الصاحب أو ما خارج المسار
    لا يغيّر (`hifz_duna_malik`، `hifz_kharij`)، والسحبُ يساوي حذفَ الصاحب من المسار فيؤول الحكمُ إلى الصاحب التالي أو إلى Δ (`sahb`،
    `sahb_naqs`)، والردُّ يعيد كلَّ شيء (`radd_yuid`). و**لا تسرّب**: قيمةٌ مبتوتةٌ على المسار قيمةُ عقدةٍ فيه بعينها (`la_tasarrub`)،
    ولا يُخترع حكمٌ من مسارٍ كلُّه «لا حكم» (`la_ikhtira`).
  - **ترتيبُ الطبقات في Mashru**: جنسٌ (عقدةُ `Shajara`) ← خواصُّ (`irth`) ← قابليّةٌ تتبع الخاصّة (`Tayin.qabiliyya_tabi_khassa`) ← صفةٌ/حملٌ
    (`Jisr.QabiliyyaJins.hukmMujarrad`). ورسالةُ المالك تقدّم القابليّات على الخواصّ؛ وفي `Tayin` (بقوله: «الحركةُ قابليّة والانتقالُ خاصّية»)
    القابليّةُ تابعةٌ للخاصّة، فالترتيبُ هنا على `Tayin`، والفرقُ معلَن.

  **الوسم** (بالمعيار الموحَّد في `Nizam/Damj.lean`، من نصّ كلّ برهان): «لكلّ» (38): `shurut_iff`، `mem_naqs` (يستدعي `Khassa.mem_all`)،
  `la_taarud`، `la_conflict`، `murakhkhas_iff`، `mardud_iff`، `naqs_missing`، `muallaq_iff`، `sannif_none_iff`، `tafsir_laHukm`، `laJins_iff`،
  `khawass_irth`، `qimaOf_irth`، `malik_mem`، `malik_batt`، `malik_none_iff`، `qimaMasar_malik`، `malik_none_iff_qima`، `la_tasarrub`، `la_ikhtira`،
  `qimaMasar_append`، `malik_append`، `mem_naqsMasar`، `mem_naqs_irth`، `naqs_qat`، `masar_prefix`، `masar_qat_prefix`، `naqs_nafidha`،
  `naqs_qat_shajara`، `qimaMasar_congr`، `hifz_kharij`، `hifz_duna_malik`، `qimaMasar_fi`، `taghyir_malik`، `sahb`، `sahb_naqs`، `radd_yuid`
  (يستدعي `badal_badal`)، `ntp_khutwa`؛ و«تعريفيّة» (11؛ فكُّ تعريفٍ وتفكيكُ حالاتٍ وrfl/funext/simp بمجموعته الافتراضيّة، بلا مبرهنةٍ من الملفّ):
  `qimaOf_warrith`، `warrith_jidhr`، `battQ_assoc`، `khassaOf_idx`، `positive_iff`، `negative_iff`، `awla_some`، `awla_none`، `qimaMalik_some`،
  `qimaMalik_none`، `badal_badal`؛ وبالاستنفاد على مجالٍ منتهٍ (decide بعد تفكيك نوعٍ منتهٍ أو على `Fin 5`، خارجَ حرف المعيار، معلَن) (4):
  `Khassa.mem_all`، `matlub_la_laHukm`، `idx_khassaOf`، `ofHukm_ne_laJins`؛ و«على الشاهد» (على شجرة القطعتين `Wiratha.shajara` بوقودٍ 3)
  (6): `malik_shahid`، `naqs_shahid`، `nafidha_shahid` بـdecide وحده؛ و`hukm_shahid` و`qat_shahid` و`sahb_shahid` بـdecide على `sannif`/`mardud`/`naqs`
  ثمّ نقلٍ بـ`murakhkhas_iff`/`mardud_iff`/`muallaq_iff` إلى `hukmNabt` — خارجَ حرف المعيار، معلَن. ومسلّماتُها من الثلاث (`Audit.lean`). (وكان
  الوسمُ الأوّل في هذا الرأس يعدّ «لكلّ» 45 منها `cases … <;> rfl` و`cases … <;> decide` و`funext`، ويعدّ `mem_naqs` تعريفيّةً وهي
  تستدعي مبرهنةً من الملفّ؛ صُحّح من نصّ البراهين قبل الإيداع.)

  **حدُّه.** السلسلةُ بأبٍ واحد (`Shajara`)؛ وآباءُ NTP المتعدّدون (`NTP.qima` بـ`damj`) لم يُسقَط عليهم إلّا خطوةُ الأب الواحد (`ntp_khutwa`)؛
  وشبكةُ المخصّص المختوم (`Madlul/NTP/Mukhassas.lean`) عُقَدُها عناوينُ بلا خواصّ، فـΔ عليها المطلوبُ كلُّه ولا صاحبَ؛ والقطعةُ خارج الضابط
  المجمَّد (بنيةٌ على أحكامٍ قائمة لا حكمٌ على لفظٍ من مصدر) — قراءةُ البنّاء تنتظر إمضاءَ المالك؛ ولا تدريبَ لشبكةٍ هنا: الإشارةُ Δ
  محسوبةٌ ومبرهَنة، وما يُحدَّث بها من أوزانٍ خارج هذا الملفّ.
-/
import Madlul.Wiratha
import Madlul.NTP.Wasl
import Nabt.PropertyEvidence

set_option autoImplicit false

namespace Madlul
namespace NaqsWiratha
open Tayin Wiratha

/-! ## ١. الخواصُّ أسماءً، والمطلوبُ لكلّ قسم -/

/-- الخواصُّ الخمس أسماءً (خانات `Tayin.Khawass`). -/
inductive Khassa | taghadhdhi | numuw | mawt | intiqal | aql
deriving DecidableEq, Repr

def Khassa.all : List Khassa := [.taghadhdhi, .numuw, .mawt, .intiqal, .aql]

theorem Khassa.mem_all (x : Khassa) : x ∈ Khassa.all := by cases x <;> decide

/-- قيمةُ الخاصّة في الخواصّ. -/
def qimaOf (k : Khawass) : Khassa → Qima
  | .taghadhdhi => k.taghadhdhi
  | .numuw => k.numuw
  | .mawt => k.mawt
  | .intiqal => k.intiqal
  | .aql => k.aql

/-- التوريثُ خانةً خانة: قيمةُ الوارث بتُّ الجنس ثمّ الفصل. -/
theorem qimaOf_warrith (ab fasl : Khawass) (x : Khassa) :
    qimaOf (warrith ab fasl) x = battQ (qimaOf ab x) (qimaOf fasl x) := by
  cases x <;> rfl

/-- جنسٌ فارغ يورّث فصلَه بعينه (نظيرُ `warrith_farigh` من الجهة الأخرى). -/
theorem warrith_jidhr (f : Khawass) : warrith {} f = f := by
  cases f; rfl

theorem battQ_assoc (a b c : Qima) : battQ (battQ a b) c = battQ a (battQ b c) := by
  cases a <;> cases b <;> cases c <;> rfl

/-- **المطلوبُ (Required(g)) لقسمٍ q:** الخواصُّ التي تقرؤها شروطُه `Tayin.shurut` وقطبُ كلٍّ (القيمةُ المطلوبة)؛ وما لا تقرؤه `none`.
الجمادُ: التغذّي والنموُّ والانتقالُ «لا» (والموتُ لا يُسأل عنه: `jamadiyya`)؛ والنباتُ: الحياةُ الثلاثيّة «نعم» والانتقالُ «لا»؛ والحيوانُ:
الحياةُ والانتقالُ «نعم» والعقلُ «لا»؛ والإنسانُ: الخمسُ «نعم». -/
def matlub : Qism → Khassa → Option Qima
  | .jamad, .taghadhdhi => some .la
  | .jamad, .numuw => some .la
  | .jamad, .mawt => none
  | .jamad, .intiqal => some .la
  | .jamad, .aql => none
  | .nabat, .taghadhdhi => some .naam
  | .nabat, .numuw => some .naam
  | .nabat, .mawt => some .naam
  | .nabat, .intiqal => some .la
  | .nabat, .aql => none
  | .hayawan, .taghadhdhi => some .naam
  | .hayawan, .numuw => some .naam
  | .hayawan, .mawt => some .naam
  | .hayawan, .intiqal => some .naam
  | .hayawan, .aql => some .la
  | .insan, _ => some .naam

/-- المطلوبُ قطبٌ مبتوت: لا يطلب القسمُ «لا حكم» أبدًا (بالاستنفاد على الأقسام والخواصّ). -/
theorem matlub_la_laHukm (q : Qism) (x : Khassa) : matlub q x ≠ some .laHukm := by
  cases q <;> cases x <;> decide

/-- **شروطُ القسم هي المطلوبُ بأقطابه:** `Tayin.shurut q k` إذا وفقط إذا كانت كلُّ خاصّةٍ مطلوبةٍ على قطبها. -/
theorem shurut_iff (q : Qism) (k : Khawass) :
    shurut q k ↔ ∀ x v, matlub q x = some v → qimaOf k x = v := by
  cases q
  · simp only [shurut, jamadiyya]
    constructor
    · intro h x v hx
      cases x <;> simp only [matlub, Option.some.injEq, reduceCtorEq] at hx <;> subst hx
      · exact h.1
      · exact h.2.1
      · exact h.2.2
    · intro h
      exact ⟨h .taghadhdhi _ rfl, h .numuw _ rfl, h .intiqal _ rfl⟩
  · simp only [shurut]
    constructor
    · intro h x v hx
      obtain ⟨a, b, c⟩ := (hayat_naam k).1 h.1
      cases x <;> simp only [matlub, Option.some.injEq, reduceCtorEq] at hx <;> subst hx
      · exact a
      · exact b
      · exact c
      · exact h.2
    · intro h
      exact ⟨(hayat_naam k).2 ⟨h .taghadhdhi _ rfl, h .numuw _ rfl, h .mawt _ rfl⟩, h .intiqal _ rfl⟩
  · simp only [shurut]
    constructor
    · intro h x v hx
      obtain ⟨a, b, c⟩ := (hayat_naam k).1 h.1
      cases x <;> simp only [matlub, Option.some.injEq] at hx <;> subst hx
      · exact a
      · exact b
      · exact c
      · exact h.2.1
      · exact h.2.2
    · intro h
      exact ⟨(hayat_naam k).2 ⟨h .taghadhdhi _ rfl, h .numuw _ rfl, h .mawt _ rfl⟩, h .intiqal _ rfl, h .aql _ rfl⟩
  · simp only [shurut]
    constructor
    · intro h x v hx
      obtain ⟨a, b, c⟩ := (hayat_naam k).1 h.1
      cases x <;> simp only [matlub, Option.some.injEq] at hx <;> subst hx
      · exact a
      · exact b
      · exact c
      · exact h.2.1
      · exact h.2.2
    · intro h
      exact ⟨(hayat_naam k).2 ⟨h .taghadhdhi _ rfl, h .numuw _ rfl, h .mawt _ rfl⟩, h .intiqal _ rfl, h .aql _ rfl⟩

/-! ## ٢. Δ ودفترُ nabt -/

/-- **Δ(g, K):** ما تطلبه شروطُ القسم q وبقي «لا حكم» في الخواصّ k. -/
def naqs (q : Qism) (k : Khawass) : List Khassa :=
  Khassa.all.filter fun x => (matlub q x).isSome && qimaOf k x == .laHukm

theorem mem_naqs (q : Qism) (k : Khawass) (x : Khassa) :
    x ∈ naqs q k ↔ (matlub q x).isSome = true ∧ qimaOf k x = .laHukm := by
  simp [naqs, Khassa.mem_all]

/-- **المردود:** خاصّةٌ مطلوبةٌ بُتّت بخلاف قطبها (شاهدٌ سالب، لا غياب). -/
def mardud (q : Qism) (k : Khawass) : Bool :=
  Khassa.all.any fun x => match matlub q x with
    | some v => qimaOf k x != v && qimaOf k x != .laHukm
    | none => false

/-- خانةُ nabt للخاصّة، وعكسُها. -/
def idx : Khassa → Fin 5
  | .taghadhdhi => 0
  | .numuw => 1
  | .mawt => 2
  | .intiqal => 3
  | .aql => 4

def khassaOf (i : Fin 5) : Khassa :=
  match i with
  | ⟨0, _⟩ => .taghadhdhi
  | ⟨1, _⟩ => .numuw
  | ⟨2, _⟩ => .mawt
  | ⟨3, _⟩ => .intiqal
  | ⟨_ + 4, _⟩ => .aql

theorem khassaOf_idx (x : Khassa) : khassaOf (idx x) = x := by cases x <;> rfl

theorem idx_khassaOf : ∀ i : Fin 5, idx (khassaOf i) = i := by decide

/-- **المطلوبُ في صيغة nabt** (`Required 5`): الخانةُ مطلوبةٌ إن قرأتها شروطُ القسم. -/
def reqQ (q : Qism) : Nabt.PropertyEvidence.Required 5 := fun i => (matlub q (khassaOf i)).isSome

/-- **دفترُ nabt من خواصّ العقدة:** الموجبُ أنّ الخاصّةَ على قطبها المطلوب، والسالبُ أنّها بُتّت بخلافه؛ وما لم يُطلب لا موجبَ له ولا سالب. -/
def daftarQ (q : Qism) (k : Khawass) : Nabt.PropertyEvidence.Ledger 5 :=
  { positive := fun i => match matlub q (khassaOf i) with
      | some v => qimaOf k (khassaOf i) == v
      | none => false
    negative := fun i => match matlub q (khassaOf i) with
      | some v => qimaOf k (khassaOf i) != v && qimaOf k (khassaOf i) != .laHukm
      | none => false }

/-- الحكمُ بدفتر nabt على «k من القسم q». -/
def hukmNabt (q : Qism) (k : Khawass) : Nabt.PropertyEvidence.Verdict :=
  Nabt.PropertyEvidence.judge (reqQ q) (daftarQ q k)

theorem positive_iff (q : Qism) (k : Khawass) (i : Fin 5) :
    (daftarQ q k).positive i = true ↔ ∃ v, matlub q (khassaOf i) = some v ∧ qimaOf k (khassaOf i) = v := by
  simp only [daftarQ]
  cases h : matlub q (khassaOf i) with
  | none => simp
  | some v => simp

theorem negative_iff (q : Qism) (k : Khawass) (i : Fin 5) :
    (daftarQ q k).negative i = true ↔
      ∃ v, matlub q (khassaOf i) = some v ∧ qimaOf k (khassaOf i) ≠ v ∧ qimaOf k (khassaOf i) ≠ .laHukm := by
  simp only [daftarQ]
  cases h : matlub q (khassaOf i) with
  | none => simp
  | some v => simp

/-- **لا تعارضَ أبدًا:** قيمةُ الخاصّة واحدةٌ فلا تكون على قطبها وبخلافه معًا. -/
theorem la_taarud (q : Qism) (k : Khawass) : ¬ Nabt.PropertyEvidence.Conflict (reqQ q) (daftarQ q k) := by
  rintro ⟨i, -, hp, hn⟩
  obtain ⟨v, hv, he⟩ := (positive_iff q k i).1 hp
  obtain ⟨v', hv', hne, -⟩ := (negative_iff q k i).1 hn
  rw [hv] at hv'
  exact hne (he.trans (Option.some.inj hv'))

/-- فلا يُخرج الحكمُ «تعارضًا» على خواصٍّ قطّ. -/
theorem la_conflict (q : Qism) (k : Khawass) : hukmNabt q k ≠ .conflict := by
  unfold hukmNabt Nabt.PropertyEvidence.judge
  rw [ite_eq_right (la_taarud q k)]
  split
  · decide
  · split <;> decide

/-- **مرخَّصٌ عند nabt ⟺ مصنَّفٌ عند Tayin:** حكمُ الدفتر «مرخَّص» إذا وفقط إذا كان `sannif k = some q`. -/
theorem murakhkhas_iff (q : Qism) (k : Khawass) : hukmNabt q k = .licensed ↔ sannif k = some q := by
  rw [hukmNabt, Nabt.PropertyEvidence.licensed_iff, sannif_iff, shurut_iff]
  constructor
  · intro h x v hx
    have hi := h (idx x) (by
      show (matlub q (khassaOf (idx x))).isSome = true
      rw [khassaOf_idx, hx]; rfl)
    obtain ⟨v', hv', he⟩ := (positive_iff q k (idx x)).1 hi.1
    rw [khassaOf_idx] at hv' he
    rw [hx] at hv'
    exact he.trans (Option.some.inj hv').symm
  · intro h i hi
    have hi' : (matlub q (khassaOf i)).isSome = true := hi
    obtain ⟨v, hv⟩ := Option.isSome_iff_exists.1 hi'
    have he := h _ v hv
    refine ⟨(positive_iff q k i).2 ⟨v, hv, he⟩, ?_⟩
    cases hn : (daftarQ q k).negative i
    · rfl
    · obtain ⟨v', hv', hne, -⟩ := (negative_iff q k i).1 hn
      rw [hv] at hv'
      exact absurd (he.trans (Option.some.inj hv')) hne

/-- **المردودُ عند nabt هو المردودُ هنا:** شاهدٌ سالبٌ على خاصّةٍ مطلوبة. -/
theorem mardud_iff (q : Qism) (k : Khawass) : hukmNabt q k = .rejected ↔ mardud q k = true := by
  rw [hukmNabt, Nabt.PropertyEvidence.rejected_iff]
  constructor
  · rintro ⟨-, i, -, -, hn⟩
    obtain ⟨v, hv, hne, hl⟩ := (negative_iff q k i).1 hn
    simp only [mardud, List.any_eq_true]
    exact ⟨khassaOf i, Khassa.mem_all _, by simp [hv, hne, hl]⟩
  · intro h
    refine ⟨la_taarud q k, ?_⟩
    simp only [mardud, List.any_eq_true] at h
    obtain ⟨x, -, hx⟩ := h
    cases hm : matlub q x with
    | none => simp [hm] at hx
    | some v =>
      simp only [hm, Bool.and_eq_true, bne_iff_ne, ne_eq] at hx
      refine ⟨idx x, ?_, ?_, ?_⟩
      · show (matlub q (khassaOf (idx x))).isSome = true
        rw [khassaOf_idx, hm]; rfl
      · cases hp : (daftarQ q k).positive (idx x)
        · rfl
        · obtain ⟨v', hv', he⟩ := (positive_iff q k (idx x)).1 hp
          rw [khassaOf_idx] at hv' he
          rw [hm] at hv'
          exact absurd (he.trans (Option.some.inj hv').symm) hx.1
      · exact (negative_iff q k (idx x)).2
          ⟨v, by rw [khassaOf_idx, hm], by rw [khassaOf_idx]; exact hx.1, by rw [khassaOf_idx]; exact hx.2⟩

/-- **Δ هو `Missing` عند nabt:** مطلوبٌ بلا موجبٍ ولا سالب ⟺ `naqs q k` غيرُ خالٍ. -/
theorem naqs_missing (q : Qism) (k : Khawass) : Nabt.PropertyEvidence.Missing (reqQ q) (daftarQ q k) ↔ naqs q k ≠ [] := by
  constructor
  · rintro ⟨i, hr, hp, hn⟩
    intro he
    have hr' : (matlub q (khassaOf i)).isSome = true := hr
    obtain ⟨v, hv⟩ := Option.isSome_iff_exists.1 hr'
    have hx : khassaOf i ∈ naqs q k := by
      rw [mem_naqs]
      refine ⟨hr', ?_⟩
      by_cases h1 : qimaOf k (khassaOf i) = v
      · exact absurd ((positive_iff q k i).2 ⟨v, hv, h1⟩) (by rw [hp]; decide)
      · by_cases h2 : qimaOf k (khassaOf i) = .laHukm
        · exact h2
        · exact absurd ((negative_iff q k i).2 ⟨v, hv, h1, h2⟩) (by rw [hn]; decide)
    rw [he] at hx
    exact List.not_mem_nil hx
  · intro h
    cases hl : naqs q k with
    | nil => exact absurd hl h
    | cons x xs =>
      have hx : x ∈ naqs q k := by rw [hl]; exact List.mem_cons_self
      obtain ⟨hr, hq⟩ := (mem_naqs q k x).1 hx
      refine ⟨idx x, ?_, ?_, ?_⟩
      · show (matlub q (khassaOf (idx x))).isSome = true
        rw [khassaOf_idx]; exact hr
      · cases hp : (daftarQ q k).positive (idx x)
        · rfl
        · obtain ⟨v, hv, he⟩ := (positive_iff q k (idx x)).1 hp
          rw [khassaOf_idx] at hv he
          rw [hq] at he
          subst he
          exact absurd hv (matlub_la_laHukm q x)
      · cases hn : (daftarQ q k).negative (idx x)
        · rfl
        · obtain ⟨v, hv, -, hl'⟩ := (negative_iff q k (idx x)).1 hn
          rw [khassaOf_idx] at hl'
          exact absurd hq hl'

/-- **المعلَّقُ عند nabt:** لا مردودَ وΔ غيرُ خالٍ. -/
theorem muallaq_iff (q : Qism) (k : Khawass) : hukmNabt q k = .pending ↔ mardud q k = false ∧ naqs q k ≠ [] := by
  rw [hukmNabt, Nabt.PropertyEvidence.pending_iff, ← naqs_missing]
  constructor
  · rintro ⟨-, hn, hm⟩
    refine ⟨?_, hm⟩
    cases hr : mardud q k
    · rfl
    · exact absurd ((Nabt.PropertyEvidence.rejected_iff _ _).1 ((mardud_iff q k).2 hr)).2 hn
  · rintro ⟨hr, hm⟩
    refine ⟨la_taarud q k, ?_, hm⟩
    intro hn
    have := (mardud_iff q k).1 ((Nabt.PropertyEvidence.rejected_iff _ _).2 ⟨la_taarud q k, hn⟩)
    rw [hr] at this
    cases this

/-- **«لا حكم» عند Tayin:** لا قسمَ مرخَّصًا عند nabt. -/
theorem sannif_none_iff (k : Khawass) : sannif k = none ↔ ∀ q, hukmNabt q k ≠ .licensed := by
  constructor
  · intro h q hl
    rw [murakhkhas_iff, h] at hl
    cases hl
  · intro h
    cases hs : sannif k with
    | none => rfl
    | some q => exact absurd ((murakhkhas_iff q k).2 hs) (h q)

/-- **تفسيرُ «لا حكم»:** إمّا قسمٌ معلَّقٌ باسم نقصه (Δ غيرُ خالٍ بلا مردود)، وإمّا الأقسامُ كلُّها مردودة. -/
theorem tafsir_laHukm (k : Khawass) (h : sannif k = none) :
    (∃ q, mardud q k = false ∧ naqs q k ≠ []) ∨ (∀ q, mardud q k = true) := by
  by_cases hm : ∀ q, mardud q k = true
  · exact Or.inr hm
  · left
    obtain ⟨q, hq⟩ := Classical.not_forall.1 hm
    have hq' : mardud q k = false := by
      cases hh : mardud q k with
      | false => rfl
      | true => exact absurd hh hq
    refine ⟨q, hq', ?_⟩
    intro hn
    have hv : hukmNabt q k ≠ .licensed := (sannif_none_iff k).1 h q
    have hr : hukmNabt q k ≠ .rejected := by
      intro hr
      rw [mardud_iff, hq'] at hr
      cases hr
    have hp : hukmNabt q k ≠ .pending := fun hp => ((muallaq_iff q k).1 hp).2 hn
    cases hj : hukmNabt q k
    · exact la_conflict q k hj
    · exact hr hj
    · exact hp hj
    · exact hv hj

theorem ofHukm_ne_laJins (h : Jisr.Utur.Hukm) : Jisr.QabiliyyaJins.ofHukm h ≠ .laJins := by
  cases h <;> decide

/-- **«لا جنس» عند قاضي الحمل** هو «لا حكم» عند Tayin بعينه، فيفسّره `tafsir_laHukm`. -/
theorem laJins_iff (k : Khawass) (c : Option QabHaraka) (ns : Jisr.Nisab.Nisba) :
    Jisr.QabiliyyaJins.hukmMujarrad (sannif k) c ns = .laJins ↔ sannif k = none := by
  cases hs : sannif k with
  | none => simp [Jisr.QabiliyyaJins.hukmMujarrad]
  | some q =>
    cases c with
    | none => simp [Jisr.QabiliyyaJins.hukmMujarrad]
    | some c =>
      simp only [Jisr.QabiliyyaJins.hukmMujarrad, reduceCtorEq, iff_false]
      exact ofHukm_ne_laJins _

/-! ## ٣. مسارُ التعلّق وصاحبُ المقدّمة -/

variable {N : Type}

/-- **مسارُ التعلّق:** العقدةُ ثمّ آباؤها صعودًا، بوقودٍ كوقود `Shajara.khawass`. -/
def masar (sh : Shajara N) : Nat → N → List N
  | 0, n => [n]
  | k + 1, n =>
    match sh.ab n with
    | none => [n]
    | some p => n :: masar sh k p

/-- الوراثةُ على قائمةٍ (العقدةُ أوّلًا ثمّ آباؤها): من الجذر نزولًا. -/
def irth (fasl : N → Khawass) : List N → Khawass
  | [] => {}
  | n :: rest => warrith (irth fasl rest) (fasl n)

/-- **خواصُّ Wiratha هي الوراثةُ على مسار التعلّق بعينه.** -/
theorem khawass_irth (sh : Shajara N) : ∀ (k : Nat) (n : N), sh.khawass k n = irth sh.fasl (masar sh k n)
  | 0, n => by simp only [Shajara.khawass, masar, irth, warrith_jidhr]
  | k + 1, n => by
    cases h : sh.ab n with
    | none => simp only [Shajara.khawass, masar, h, irth, warrith_jidhr]
    | some p => simp only [Shajara.khawass, masar, h, irth, khawass_irth sh k p]

/-- قيمةُ الخاصّة على المسار: بتُّ الآباء ثمّ الفصل. -/
def qimaMasar (fasl : N → Khawass) (x : Khassa) : List N → Qima
  | [] => .laHukm
  | n :: rest => battQ (qimaMasar fasl x rest) (qimaOf (fasl n) x)

theorem qimaOf_irth (fasl : N → Khawass) (x : Khassa) : ∀ l : List N, qimaOf (irth fasl l) x = qimaMasar fasl x l
  | [] => by cases x <;> rfl
  | n :: rest => by rw [irth, qimaOf_warrith, qimaOf_irth fasl x rest, qimaMasar]

/-- الأوْلى: الأوّلُ إن بُتّ وإلّا الثاني. -/
def awla (a b : Option N) : Option N :=
  match a with
  | some m => some m
  | none => b

theorem awla_some (m : N) (b : Option N) : awla (some m) b = some m := rfl
theorem awla_none (b : Option N) : awla none b = b := rfl

/-- **صاحبُ المقدّمة (BindOwner):** أعلى عقدةٍ على المسار بتّت الخاصّة — الجنسُ يسبق النوع. -/
def malik (fasl : N → Khawass) (x : Khassa) : List N → Option N
  | [] => none
  | n :: rest => awla (malik fasl x rest) (if qimaOf (fasl n) x = .laHukm then none else some n)

/-- قيمةُ الخاصّة عند صاحبها (أو «لا حكم» بلا صاحب). -/
def qimaMalik (fasl : N → Khawass) (x : Khassa) : Option N → Qima
  | some m => qimaOf (fasl m) x
  | none => .laHukm

theorem qimaMalik_some (fasl : N → Khawass) (x : Khassa) (m : N) : qimaMalik fasl x (some m) = qimaOf (fasl m) x := rfl
theorem qimaMalik_none (fasl : N → Khawass) (x : Khassa) : qimaMalik fasl x none = .laHukm := rfl

theorem malik_mem (fasl : N → Khawass) (x : Khassa) : ∀ (l : List N) (m : N), malik fasl x l = some m → m ∈ l
  | [], m, h => by cases h
  | n :: rest, m, h => by
    cases hr : malik fasl x rest with
    | some m' =>
      simp only [malik, hr, awla_some] at h
      exact List.mem_cons_of_mem n (malik_mem fasl x rest m (hr.trans h))
    | none =>
      simp only [malik, hr, awla_none] at h
      split at h
      · cases h
      · rw [Option.some.inj h]; exact List.mem_cons_self

theorem malik_batt (fasl : N → Khawass) (x : Khassa) :
    ∀ (l : List N) (m : N), malik fasl x l = some m → qimaOf (fasl m) x ≠ .laHukm
  | [], m, h => by cases h
  | n :: rest, m, h => by
    cases hr : malik fasl x rest with
    | some m' =>
      simp only [malik, hr, awla_some] at h
      exact malik_batt fasl x rest m (hr.trans h)
    | none =>
      simp only [malik, hr, awla_none] at h
      split at h
      · cases h
      · rw [← Option.some.inj h]; assumption

/-- لا صاحبَ ⟺ المسارُ كلُّه «لا حكم» في الخاصّة. -/
theorem malik_none_iff (fasl : N → Khawass) (x : Khassa) :
    ∀ l : List N, malik fasl x l = none ↔ ∀ m ∈ l, qimaOf (fasl m) x = .laHukm
  | [] => by simp [malik]
  | n :: rest => by
    constructor
    · intro h m hm
      cases hr : malik fasl x rest with
      | some m' =>
        simp only [malik, hr, awla_some] at h
        exact absurd h (by simp)
      | none =>
        simp only [malik, hr, awla_none] at h
        rcases List.mem_cons.1 hm with hm | hm
        · subst hm
          by_cases hq : qimaOf (fasl m) x = .laHukm
          · exact hq
          · rw [ite_eq_right hq] at h; cases h
        · exact (malik_none_iff fasl x rest).1 hr m hm
    · intro h
      have hr : malik fasl x rest = none :=
        (malik_none_iff fasl x rest).2 fun m hm => h m (List.mem_cons_of_mem n hm)
      simp only [malik, hr, awla_none]
      rw [ite_eq_left (h n List.mem_cons_self)]

/-- **قيمةُ المسار قيمةُ صاحبها:** ما بتّه صاحبُ المقدّمة، وإلّا «لا حكم». -/
theorem qimaMasar_malik (fasl : N → Khawass) (x : Khassa) :
    ∀ l : List N, qimaMasar fasl x l = qimaMalik fasl x (malik fasl x l)
  | [] => rfl
  | n :: rest => by
    have ih := qimaMasar_malik fasl x rest
    cases hr : malik fasl x rest with
    | some m =>
      rw [hr, qimaMalik_some] at ih
      simp only [qimaMasar, malik, hr, awla_some, qimaMalik_some, ih]
      exact battQ_la_yunaqid _ _ (malik_batt fasl x rest m hr)
    | none =>
      rw [hr, qimaMalik_none] at ih
      simp only [qimaMasar, malik, hr, awla_none, ih, battQ_yabutt]
      by_cases hq : qimaOf (fasl n) x = .laHukm
      · rw [ite_eq_left hq, qimaMalik_none, hq]
      · rw [ite_eq_right hq, qimaMalik_some]

theorem malik_none_iff_qima (fasl : N → Khawass) (x : Khassa) (l : List N) :
    malik fasl x l = none ↔ qimaMasar fasl x l = .laHukm := by
  rw [qimaMasar_malik]
  cases h : malik fasl x l with
  | none => simp [qimaMalik_none]
  | some m =>
    rw [qimaMalik_some]
    exact ⟨(fun h' => nomatch h'), fun h' => absurd h' (malik_batt fasl x l m h)⟩

/-- **لا تسرّب:** قيمةٌ مبتوتةٌ على المسار هي قيمةُ عقدةٍ فيه بعينها (صاحبِها). -/
theorem la_tasarrub (fasl : N → Khawass) (x : Khassa) (l : List N) (h : qimaMasar fasl x l ≠ .laHukm) :
    ∃ m ∈ l, qimaOf (fasl m) x = qimaMasar fasl x l := by
  rw [qimaMasar_malik] at h ⊢
  cases hm : malik fasl x l with
  | none => rw [hm, qimaMalik_none] at h; exact absurd rfl h
  | some m => exact ⟨m, malik_mem fasl x l m hm, (qimaMalik_some fasl x m).symm⟩

/-- **لا يُخترع حكم:** مسارٌ كلُّه «لا حكم» في الخاصّة قيمتُه «لا حكم». -/
theorem la_ikhtira (fasl : N → Khawass) (x : Khassa) (l : List N) (h : ∀ m ∈ l, qimaOf (fasl m) x = .laHukm) :
    qimaMasar fasl x l = .laHukm :=
  (malik_none_iff_qima fasl x l).1 ((malik_none_iff fasl x l).2 h)

/-- الوصلُ على المسار: الآباءُ (`l₂`) يبتّون أوّلًا ثمّ ما دونهم (`l₁`). -/
theorem qimaMasar_append (fasl : N → Khawass) (x : Khassa) :
    ∀ l₁ l₂ : List N, qimaMasar fasl x (l₁ ++ l₂) = battQ (qimaMasar fasl x l₂) (qimaMasar fasl x l₁)
  | [], l₂ => by simp [qimaMasar, battQ_laHukm]
  | n :: l₁, l₂ => by
    simp only [List.cons_append, qimaMasar, qimaMasar_append fasl x l₁ l₂, battQ_assoc]

theorem malik_append (fasl : N → Khawass) (x : Khassa) :
    ∀ l₁ l₂ : List N, malik fasl x (l₁ ++ l₂) = awla (malik fasl x l₂) (malik fasl x l₁)
  | [], l₂ => by cases h : malik fasl x l₂ <;> simp [malik, awla, h]
  | n :: l₁, l₂ => by
    simp only [List.cons_append, malik, malik_append fasl x l₁ l₂]
    cases malik fasl x l₂ <;> cases malik fasl x l₁ <;> simp [awla]

/-! ## ٤. Δ على المسار: النافذةُ والقطع -/

/-- Δ على مسارٍ لقسمٍ q: المطلوبُ الذي لا صاحبَ له على المسار. -/
def naqsMasar (fasl : N → Khawass) (q : Qism) (l : List N) : List Khassa :=
  Khassa.all.filter fun x => (matlub q x).isSome && (malik fasl x l).isNone

theorem mem_naqsMasar (fasl : N → Khawass) (q : Qism) (l : List N) (x : Khassa) :
    x ∈ naqsMasar fasl q l ↔ (matlub q x).isSome = true ∧ malik fasl x l = none := by
  simp [naqsMasar, Khassa.mem_all, Option.isNone_iff_eq_none]

/-- Δ على المسار هو Δ على خواصّه الموروثة. -/
theorem mem_naqs_irth (fasl : N → Khawass) (q : Qism) (l : List N) (x : Khassa) :
    x ∈ naqsMasar fasl q l ↔ x ∈ naqs q (irth fasl l) := by
  rw [mem_naqsMasar, mem_naqs, qimaOf_irth, malik_none_iff_qima]

/-- **المبرهنةُ العامّة للقطع:** إذا قُطع من المسار آباؤه `l₂` وبقي `l₁`، فما يدخل Δ بالقطع هو بالضبط المطلوبُ الذي صاحبُه في
`l₂` ولا تبتّه عقدةٌ في `l₁` — فالمفهومُ الناقص يُسمّى بصاحبه المقطوع. -/
theorem naqs_qat (fasl : N → Khawass) (q : Qism) (l₁ l₂ : List N) (x : Khassa) :
    x ∈ naqsMasar fasl q l₁ ↔
      x ∈ naqsMasar fasl q (l₁ ++ l₂) ∨
      ((matlub q x).isSome = true ∧ malik fasl x l₁ = none ∧ ∃ m, malik fasl x l₂ = some m) := by
  rw [mem_naqsMasar, mem_naqsMasar, malik_append]
  cases h2 : malik fasl x l₂ with
  | none => simp [awla]
  | some m => simp [awla]

/-- النافذةُ المحلّيّة بوقودٍ `w ≤ k` بادئةٌ من المسار الكامل. -/
theorem masar_prefix (sh : Shajara N) :
    ∀ (w k : Nat) (n : N), w ≤ k → ∃ l₂, masar sh k n = masar sh w n ++ l₂
  | 0, k, n, _ => by
    cases k with
    | zero => exact ⟨[], rfl⟩
    | succ k =>
      cases h : sh.ab n with
      | none => exact ⟨[], by simp [masar, h]⟩
      | some p => exact ⟨masar sh k p, by simp [masar, h]⟩
  | w + 1, k, n, hw => by
    cases k with
    | zero => exact absurd hw (by omega)
    | succ k =>
      cases h : sh.ab n with
      | none => exact ⟨[], by simp [masar, h]⟩
      | some p =>
        obtain ⟨l₂, hl⟩ := masar_prefix sh w k p (by omega)
        exact ⟨l₂, by simp [masar, h, hl]⟩

/-- **النافذةُ المحلّيّة لا تكفي:** Δ على نافذة `w` هو Δ على المسار الكامل مع المطلوب الذي صاحبُه وراء النافذة. -/
theorem naqs_nafidha (sh : Shajara N) (q : Qism) (w k : Nat) (n : N) (hw : w ≤ k) (x : Khassa) :
    ∃ l₂, masar sh k n = masar sh w n ++ l₂ ∧
      (x ∈ naqsMasar sh.fasl q (masar sh w n) ↔
        x ∈ naqsMasar sh.fasl q (masar sh k n) ∨
        ((matlub q x).isSome = true ∧ malik sh.fasl x (masar sh w n) = none ∧ ∃ m, malik sh.fasl x l₂ = some m)) := by
  obtain ⟨l₂, hl⟩ := masar_prefix sh w k n hw
  exact ⟨l₂, hl, by rw [hl]; exact naqs_qat sh.fasl q _ l₂ x⟩

/-- **القطعُ في منتصف السلسلة:** إسقاطُ أبي العقدة `c` (تصير جذرًا)، والفصولُ كما هي. -/
def qat [DecidableEq N] (sh : Shajara N) (c : N) : Shajara N :=
  { ab := fun m => if m = c then none else sh.ab m, fasl := sh.fasl }

/-- مسارُ الشجرة المقطوعة بادئةٌ من مسار الشجرة. -/
theorem masar_qat_prefix [DecidableEq N] (sh : Shajara N) (c : N) :
    ∀ (k : Nat) (n : N), ∃ l₂, masar sh k n = masar (qat sh c) k n ++ l₂
  | 0, n => ⟨[], rfl⟩
  | k + 1, n => by
    by_cases hn : n = c
    · rw [hn]
      cases h : sh.ab c with
      | none => exact ⟨[], by simp [masar, qat, h]⟩
      | some p => exact ⟨masar sh k p, by simp [masar, qat, h]⟩
    · cases h : sh.ab n with
      | none => exact ⟨[], by simp [masar, qat, h, hn]⟩
      | some p =>
        obtain ⟨l₂, hl⟩ := masar_qat_prefix sh c k p
        exact ⟨l₂, by simp [masar, qat, h, hn, hl]⟩

/-- **ما يكشفه القطع:** Δ بعد القطع هو Δ قبله مع المطلوب الذي صاحبُه فيما قُطع — بأسماء الخواصّ وصاحبها. -/
theorem naqs_qat_shajara [DecidableEq N] (sh : Shajara N) (c : N) (q : Qism) (k : Nat) (n : N) (x : Khassa) :
    ∃ l₂, masar sh k n = masar (qat sh c) k n ++ l₂ ∧
      (x ∈ naqsMasar sh.fasl q (masar (qat sh c) k n) ↔
        x ∈ naqsMasar sh.fasl q (masar sh k n) ∨
        ((matlub q x).isSome = true ∧ malik sh.fasl x (masar (qat sh c) k n) = none ∧ ∃ m, malik sh.fasl x l₂ = some m)) := by
  obtain ⟨l₂, hl⟩ := masar_qat_prefix sh c k n
  exact ⟨l₂, hl, by rw [hl]; exact naqs_qat sh.fasl q _ l₂ x⟩

/-! ## ٥. الأفعالُ الأربعة على صاحب المقدّمة -/

/-- إبدالُ فصل العقدة `o`. -/
def badal [DecidableEq N] (fasl : N → Khawass) (o : N) (f : Khawass) : N → Khawass :=
  fun y => if y = o then f else fasl y

theorem qimaMasar_congr (fasl fasl' : N → Khawass) (x : Khassa) :
    ∀ l : List N, (∀ m ∈ l, fasl' m = fasl m) → qimaMasar fasl' x l = qimaMasar fasl x l
  | [], _ => rfl
  | n :: rest, h => by
    simp only [qimaMasar, h n List.mem_cons_self]
    rw [qimaMasar_congr fasl fasl' x rest (fun m hm => h m (List.mem_cons_of_mem n hm))]

/-- **الحفظُ خارج المسار:** تغييرُ فصلٍ لعقدةٍ ليست على المسار لا يغيّر شيئًا. -/
theorem hifz_kharij [DecidableEq N] (fasl : N → Khawass) (x : Khassa) (l : List N) (o : N) (f : Khawass) (ho : o ∉ l) :
    qimaMasar (badal fasl o f) x l = qimaMasar fasl x l := by
  apply qimaMasar_congr
  intro m hm
  unfold badal
  rw [ite_eq_right]
  intro he
  rw [he] at hm
  exact ho hm

/-- **الحفظُ دون الصاحب:** إذا كان للخاصّة صاحبٌ في الآباء `l₂` فتغييرُ ما دونهم (`l₁`) لا يغيّر قيمتها؛ بل القيمةُ قيمةُ الآباء وحدهم. -/
theorem hifz_duna_malik (fasl fasl' : N → Khawass) (x : Khassa) (l₁ l₂ : List N) (o : N)
    (ho : malik fasl x l₂ = some o) (h2 : ∀ m ∈ l₂, fasl' m = fasl m) :
    qimaMasar fasl' x (l₁ ++ l₂) = qimaMasar fasl x l₂ := by
  rw [qimaMasar_append, qimaMasar_congr fasl fasl' x l₂ h2]
  apply battQ_la_yunaqid
  intro hq
  have := (malik_none_iff_qima fasl x l₂).2 hq
  rw [ho] at this
  cases this

theorem qimaMasar_fi (fasl : N → Khawass) (x : Khassa) (v : Qima) :
    ∀ l : List N, (∀ m ∈ l, qimaOf (fasl m) x = .laHukm ∨ qimaOf (fasl m) x = v) →
      qimaMasar fasl x l = .laHukm ∨ qimaMasar fasl x l = v
  | [], _ => Or.inl rfl
  | n :: rest, h => by
    have ih := qimaMasar_fi fasl x v rest (fun m hm => h m (List.mem_cons_of_mem n hm))
    have hn := h n List.mem_cons_self
    simp only [qimaMasar]
    rcases ih with ih | ih <;> rcases hn with hn | hn <;> rw [ih, hn]
    · exact Or.inl rfl
    · exact Or.inr (battQ_yabutt v)
    · exact Or.inr (battQ_laHukm v)
    · cases v
      · exact Or.inr rfl
      · exact Or.inr rfl
      · exact Or.inl rfl

/-- **التغيير ينفذ من الصاحب إلى الوارث:** إبدالُ فصل صاحب المقدّمة بقيمةٍ مبتوتةٍ `v` يجعل قيمةَ المسار `v`. -/
theorem taghyir_malik [DecidableEq N] (fasl : N → Khawass) (x : Khassa) (o : N) (f : Khawass) (v : Qima)
    (hv : qimaOf f x = v) (hne : v ≠ .laHukm) :
    ∀ l : List N, malik fasl x l = some o → qimaMasar (badal fasl o f) x l = v
  | [], h => by cases h
  | n :: rest, h => by
    cases hr : malik fasl x rest with
    | some m =>
      simp only [malik, hr, awla_some] at h
      have ih := taghyir_malik fasl x o f v hv hne rest (hr.trans h)
      rw [qimaMasar, ih]
      exact battQ_la_yunaqid _ _ hne
    | none =>
      simp only [malik, hr, awla_none] at h
      split at h
      · cases h
      · have ho : n = o := Option.some.inj h
        rw [← ho]
        have hall := (malik_none_iff fasl x rest).1 hr
        have hfi : qimaMasar (badal fasl n f) x rest = .laHukm ∨ qimaMasar (badal fasl n f) x rest = v := by
          apply qimaMasar_fi
          intro m hm
          unfold badal
          by_cases hmn : m = n
          · rw [ite_eq_left hmn]; exact Or.inr hv
          · rw [ite_eq_right hmn]; exact Or.inl (hall m hm)
        have hb : qimaOf (badal fasl n f n) x = v := by
          unfold badal; rw [ite_eq_left rfl]; exact hv
        rw [qimaMasar, hb]
        rcases hfi with hfi | hfi <;> rw [hfi]
        · exact battQ_yabutt v
        · exact battQ_la_yunaqid _ _ hne

/-- **السحب:** إبدالُ فصل العقدة `o` بما لا يبتّ الخاصّة يساوي حذفَ `o` من المسار — فتؤول القيمةُ إلى الصاحب التالي أو إلى «لا حكم». -/
theorem sahb [DecidableEq N] (fasl : N → Khawass) (x : Khassa) (o : N) (f : Khawass) (hf : qimaOf f x = .laHukm) :
    ∀ l : List N, qimaMasar (badal fasl o f) x l = qimaMasar fasl x (l.filter (· != o))
  | [] => rfl
  | n :: rest => by
    by_cases hn : n = o
    · rw [hn, List.filter_cons_of_neg (p := fun y => y != o) (by simp), qimaMasar]
      have hb : qimaOf (badal fasl o f o) x = .laHukm := by
        unfold badal; rw [ite_eq_left rfl]; exact hf
      rw [hb, battQ_laHukm]
      exact sahb fasl x o f hf rest
    · rw [List.filter_cons_of_pos (p := fun y => y != o) (bne_iff_ne.2 hn), qimaMasar, qimaMasar]
      have hb : badal fasl o f n = fasl n := by unfold badal; rw [ite_eq_right hn]
      rw [hb, sahb fasl x o f hf rest]

/-- **السحبُ وΔ:** بعد السحب تدخل الخاصّةُ المطلوبةُ Δ إذا وفقط إذا لم يبقَ لها صاحبٌ في المسار دون العقدة المسحوبة. -/
theorem sahb_naqs [DecidableEq N] (fasl : N → Khawass) (q : Qism) (x : Khassa) (o : N) (f : Khawass) (hf : qimaOf f x = .laHukm)
    (l : List N) :
    x ∈ naqsMasar (badal fasl o f) q l ↔ (matlub q x).isSome = true ∧ malik fasl x (l.filter (· != o)) = none := by
  rw [mem_naqsMasar, malik_none_iff_qima, sahb fasl x o f hf, ← malik_none_iff_qima]

/-- **الردّ:** إعادةُ فصل العقدة تعيد الفصولَ كلَّها. -/
theorem badal_badal [DecidableEq N] (fasl : N → Khawass) (o : N) (f : Khawass) : badal (badal fasl o f) o (fasl o) = fasl := by
  funext y
  by_cases h : y = o
  · rw [h]; simp [badal]
  · simp [badal, h]

theorem radd_yuid [DecidableEq N] (fasl : N → Khawass) (x : Khassa) (o : N) (f : Khawass) (l : List N) :
    qimaMasar (badal (badal fasl o f) o (fasl o)) x l = qimaMasar fasl x l := by
  rw [badal_badal]

/-! ## ٦. خطوةُ NTP بأبٍ واحد -/

/-- وراثةُ NTP بأبٍ واحد خانةً خانة هي `battQ` نفسُها (على `NTP.Wasl.khawassOf_warrith`). -/
theorem ntp_khutwa (sh : NTP.Shabaka) (k n a : Nat) (h : sh.aba n = [a]) (x : Khassa) :
    qimaOf (NTP.Wasl.khawassOf sh (k + 1) n) x = battQ (qimaOf (NTP.Wasl.khawassOf sh k a) x) (qimaOf (NTP.Wasl.faslK sh n) x) := by
  rw [NTP.Wasl.khawassOf_warrith sh k n a h, qimaOf_warrith]

/-! ## ٧. الشاهد: شجرةُ القطعتين -/

open Wiratha (Uqda shajara)

/-- **أصحابُ المقدّمات للإنسان:** الحياةُ الثلاثيّة صاحبُها «الحيّ»، والانتقالُ «الحيوان-الجنس»، والعقلُ الإنسانُ نفسُه؛ وللنبات الانتقالُ
النباتُ نفسُه؛ وللجماد الموتُ بلا صاحب. -/
theorem malik_shahid :
    malik shajara.fasl .taghadhdhi (masar shajara 3 .insan) = some .hayy ∧
    malik shajara.fasl .numuw (masar shajara 3 .insan) = some .hayy ∧
    malik shajara.fasl .mawt (masar shajara 3 .insan) = some .hayy ∧
    malik shajara.fasl .intiqal (masar shajara 3 .insan) = some .hayawanJins ∧
    malik shajara.fasl .aql (masar shajara 3 .insan) = some .insan ∧
    malik shajara.fasl .intiqal (masar shajara 3 .nabat) = some .nabat ∧
    malik shajara.fasl .mawt (masar shajara 3 .jamad) = none ∧
    masar shajara 3 .insan = [.insan, .hayawanJins, .hayy, .mawjud] := by decide

/-- **أحكامُ nabt على عُقَد الشجرة:** الأوراقُ مرخَّصةٌ لقسمها ومردودةٌ لغيره؛ و«الحيوان-الجنس» معلَّقٌ للحيوان والإنسان؛ و«الحيّ» معلَّقٌ
للنبات ومردودٌ للجماد؛ والجذرُ معلَّقٌ للإنسان وللجماد؛ ولا تعارضَ في شيءٍ منها (`la_conflict`). -/
theorem hukm_shahid :
    hukmNabt .insan (shajara.khawass 3 .insan) = .licensed ∧
    hukmNabt .hayawan (shajara.khawass 3 .insan) = .rejected ∧
    hukmNabt .hayawan (shajara.khawass 3 .hayawan) = .licensed ∧
    hukmNabt .nabat (shajara.khawass 3 .nabat) = .licensed ∧
    hukmNabt .jamad (shajara.khawass 3 .jamad) = .licensed ∧
    hukmNabt .hayawan (shajara.khawass 3 .hayawanJins) = .pending ∧
    hukmNabt .insan (shajara.khawass 3 .hayawanJins) = .pending ∧
    hukmNabt .nabat (shajara.khawass 3 .hayawanJins) = .rejected ∧
    hukmNabt .nabat (shajara.khawass 3 .hayy) = .pending ∧
    hukmNabt .jamad (shajara.khawass 3 .hayy) = .rejected ∧
    hukmNabt .insan (shajara.khawass 3 .mawjud) = .pending ∧
    hukmNabt .jamad (shajara.khawass 3 .mawjud) = .pending :=
  ⟨(murakhkhas_iff _ _).2 (by decide), (mardud_iff _ _).2 (by decide), (murakhkhas_iff _ _).2 (by decide),
   (murakhkhas_iff _ _).2 (by decide), (murakhkhas_iff _ _).2 (by decide),
   (muallaq_iff _ _).2 ⟨by decide, by decide⟩, (muallaq_iff _ _).2 ⟨by decide, by decide⟩, (mardud_iff _ _).2 (by decide),
   (muallaq_iff _ _).2 ⟨by decide, by decide⟩, (mardud_iff _ _).2 (by decide),
   (muallaq_iff _ _).2 ⟨by decide, by decide⟩, (muallaq_iff _ _).2 ⟨by decide, by decide⟩⟩

/-- **Δ بأسمائه:** للحيوان-الجنس العقلُ وحده؛ وللحيّ الانتقالُ (وللإنسان معه العقل)؛ وللجذر المطلوبُ كلُّه؛ وللأوراق لا نقص. -/
theorem naqs_shahid :
    naqs .hayawan (shajara.khawass 3 .hayawanJins) = [.aql] ∧
    naqs .insan (shajara.khawass 3 .hayawanJins) = [.aql] ∧
    naqs .nabat (shajara.khawass 3 .hayy) = [.intiqal] ∧
    naqs .insan (shajara.khawass 3 .hayy) = [.intiqal, .aql] ∧
    naqs .insan (shajara.khawass 3 .mawjud) = [.taghadhdhi, .numuw, .mawt, .intiqal, .aql] ∧
    naqs .jamad (shajara.khawass 3 .mawjud) = [.taghadhdhi, .numuw, .intiqal] ∧
    naqs .insan (shajara.khawass 3 .insan) = [] ∧
    naqsMasar shajara.fasl .insan (masar shajara 3 .insan) = [] := by decide

/-- **القطعُ في منتصف السلسلة على الشاهد:** قطعُ «الحيوان-الجنس» عن أبيه «الحيّ» يُدخل في Δ الإنسان (لقسم الإنسان) التغذّيَ والنموَّ
والموت — خواصَّ «الحيّ» بعينها (`malik_shahid`) — ويبقى الانتقالُ والعقلُ لأنّ صاحبيهما دون القطع؛ ويصير حكمُ الإنسان معلَّقًا لا مردودًا. -/
theorem qat_shahid :
    masar (qat shajara .hayawanJins) 3 .insan = [.insan, .hayawanJins] ∧
    naqsMasar shajara.fasl .insan (masar (qat shajara .hayawanJins) 3 .insan) = [.taghadhdhi, .numuw, .mawt] ∧
    hukmNabt .insan ((qat shajara .hayawanJins).khawass 3 .insan) = .pending ∧
    mardud .insan ((qat shajara .hayawanJins).khawass 3 .insan) = false :=
  ⟨by decide, by decide, (muallaq_iff _ _).2 ⟨by decide, by decide⟩, by decide⟩

/-- **النافذةُ المحلّيّة على الشاهد:** وقودُ 0 (العقدةُ وحدها) يترك للإنسان أربعًا، ووقودُ 1 ثلاثًا، ووقودُ 2 يبلغ «الحيّ» فلا نقص. -/
theorem nafidha_shahid :
    naqsMasar shajara.fasl .insan (masar shajara 0 .insan) = [.taghadhdhi, .numuw, .mawt, .intiqal] ∧
    naqsMasar shajara.fasl .insan (masar shajara 1 .insan) = [.taghadhdhi, .numuw, .mawt] ∧
    naqsMasar shajara.fasl .insan (masar shajara 2 .insan) = [] := by decide

/-- **السحبُ والردُّ على الشاهد:** سحبُ بتّ «الحيّ» في الموت يُدخل الموتَ وحده في Δ الإنسان ويعلّق حكمَه، وردُّه يعيد الترخيص. -/
theorem sahb_shahid :
    naqsMasar (badal shajara.fasl .hayy { taghadhdhi := .naam, numuw := .naam }) .insan (masar shajara 3 .insan) = [.mawt] ∧
    hukmNabt .insan (irth (badal shajara.fasl .hayy { taghadhdhi := .naam, numuw := .naam }) (masar shajara 3 .insan)) = .pending ∧
    hukmNabt .insan
      (irth (badal (badal shajara.fasl .hayy { taghadhdhi := .naam, numuw := .naam }) .hayy (shajara.fasl .hayy)) (masar shajara 3 .insan))
      = .licensed :=
  ⟨by decide, (muallaq_iff _ _).2 ⟨by decide, by decide⟩, (murakhkhas_iff _ _).2 (by decide)⟩

end NaqsWiratha
end Madlul
