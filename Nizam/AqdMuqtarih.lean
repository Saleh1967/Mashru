import Nizam.IktimalLuqta

/-!
# عقدُ المقترِح: ما لا يعبره نموذجٌ مهما اقترح، وما يُسقطه الاعتمادُ الذاتيّ

**الطلب.** المالك في الجلسة (2027-01-02، 07:26 بتوقيت عمّان؛ ووقتُه من ملخّص الجلسة بعد ضغطها، ووقتُ ملفّ مرفقه 07:28):
«حلل واستنتج وقارن واختم وادمج انت مفوض من اناوالمالك»
ومعه مرفقٌ نصّيٌّ (43 سطرًا) أوّلُه «الحلّ في جملةٍ واحدة قبل التفصيل:» وفيه «Jais مقترِحٌ بارامتريٌّ ضخم، والنواة هي التي تقرّ»:
جوابُ مساعدٍ آخر ألصقه، فلا يُنسب إليه لفظًا. والمقابلةُ والتصميمُ قرارُ البنّاء، والتفصيلُ في `hawkama/مقابلة_خطة_جيس.md`.

**دعوى المرفق التي تُبرهَن هنا** (س1):
«أين يقف حاجزٌ لا يعبره التدرج مهما بلغت دقّته»
وبعدها: «وهذا الحاجز هو `CanAdopt` نفسُه، الذي يبقى في Lean بلا أيّ تماسٍ مع المعاملات»
وأسماءُ المرفق `CanAdopt` و`false_license` و`model_derived` و`Valid(w,o)` لا ذكرَ لها في المستودع بهذا الرسم، و`no_self_adoption` لا تذكره إلّا
وثائقُ القطعة السابقة نقلًا عن مرفقها (`git grep -F` على main `aa8525a`، 2027-01-02؛ والمستودعُ `sonaiso/nabt` نفسُه لم يُبحث في هذه الجلسة، ومكتبةُ
`Nabt/` هنا بُحثت). فالمقابلةُ بتعريفات Mashru **قراءةُ البنّاء** في كلّ بند.

**أقربُ الموجود قبل هذه القطعة** (فأكثرُها لوازمُ وتسمية لا كشف؛ وما بعد الخمسة الأولى وجده المراجعُ المستقلّ بالمعنى، وقرأ البنّاءُ مواضعَه):
- `Nizam.JabrTadriji.qubul` و`mem_qubul` («المقترِحُ لا يرخّص»): المقترِحُ يُخرج وحدات، والجبرُ يقبل منها المرخَّصَ بالسلّم وحده. وهو
  الدعوى نفسُها على **الوحدات**؛ والذي هنا على **القرار عند لقطة** (معلومٌ ومنفيٌّ وصيغة). و`Nizam.JisrTawrith.iqfal_qubul`: القبولُ مغلقٌ تحت نفسه.
- `Nizam/Aqd.lean` («العقدُ الواحد»، `kull_ma_kull`): عقدٌ بين مواصفةٍ ومنفّذٍ بالبتّات، لا طرفَ مقترِحٍ فيه. الاسمُ مشترك والمعنى غيرُه: العقدُ هنا
  بين مقترِحٍ وفاحص، فوق القرار.
- `Nizam.IktimalLuqta.musaddaq_yabqa` و`mumtani_thabit` و`taghtiya_la_tanqus` (قانونُ التعميق): منها `la_yabur` و`mumtani_la_yumass`
  و`taghtiya_bayna_haddayn` لوازمَ، بعد حصر المعلوم بين حدّين (`dimn_dawrat`).
- `Nizam.IktimalLuqta.bitaqa_tusaddiq` («من اتّبع بطاقةً صُدِّق») و`thulathiyya`: منهما `iitimad_yusqit`.
- `Nizam.Naqis.mem_baqi_iff` و`Nizam.IktimalLuqta.muallaq_bitaqat` و`la_baqiya_khafiyya`: منها `bitaqa_maqbula_iff`.
- `Nizam.IktimalLuqta.shart_manfi_lazim` و`thalith_mawjud` (على الشاهد): **أربعٌ من الخمس «على الشاهد» هنا إعادةٌ لهما بتعريفٍ جديد.**
  `shart_mudaa_lazim` هي `shart_manfi_lazim` بعينها (`dawrat 1 [1] 0 = 0 ||| 1`)؛ و`iitimad_fawqa_mudaa` و`ghasil_bila_sanad`
  و`mushtaqq_la_yudaa` تُختزل إلى شطرَي `thalith_mawjud` الثاني والثالث: ذرّةٌ غيرُ معلومةٍ معلَّقة، وإن جُعلت معلومةً صُدِّقت.
- حزمةُ «بتّ» (خارج المستودع، `lean/Batt/Jisr.lean`): `iitimad_yusqit` و`iitimad_thunai` هناك على قراءات اللفظ بفرض سلامتها؛ وأُعيد برهانُهما هنا
  على `qarar` بالاسمين نفسيهما، فليسا جديدين.
- `Awzan.AwzanQina` (الأوزان v23): `qina_la_yakhruj`، و`tadrib_la_yakhriq` (لكلّ مسار أوزانٍ مخرجُ كلّ خطوةٍ داخل المرشَّحات)، و`marfud_la_yublagh`:
  سابقةٌ لدعوى الحاجز على قناع العلامات، ولتكميم «كلّ مسار».
- مكتبةُ `Nabt/` هنا: `Nabt/LicensedDerivation.lean` (رأسُه: «It is not a license.»؛ و`mem_admitted_iff`: الإيصالُ المقبول
  ما عُرض وقبله الفاحص؛ و`no_offered_composite_license` و`licensed_premises_retained` و`known_negative_cannot_be_hidden_by_offered`)،
  و`Nabt/UnitDiscovery.lean` (`validSupport`، أقربُ `Valid(w,o)`)، و`Nabt/EpistemicMeasurement.lean` (`Independent`، أقربُ `model_derived`).
- `Faahis/Lib.lean`: `muhtawa_la_yudif_mudaa` و`muhtawa_la_yashhad` (سطرُ المحتوى لا يسجّل مودَعًا ولا يربط معنًى بواقع، أيًّا كان)، و`tahmil_mudaat`
  و`mutamad_salim`؛ و`Aql/Idaa.lean` (`aslMusajjal`): ضمانٌ كلّيٌّ قائمٌ في الفاحص التنفيذيّ، أقربُ إلى `model_derived` من `mushtaqq_la_yudaa`
  (وهي وجودٌ على شاهد). والذي لم يكن مبنيًّا وصلُه بذرّات `W`؛ وبُني أوّلُه بعدُ في `Nizam/SanadMudaa.lean`.
- `Nizam/Shahada.lean`: `la_shahada_bila_sanad` و`murakhkhas_iff`، وحدُّه المعلَن في رأسه:
  «السندُ أيُّ نصٍّ غيرِ فارغ: لا يُفحص أنّه اسمُ مبرهنةٍ أو صفٍّ أو دالّة»
  فهو فاحصٌ قائمٌ يقبل السندَ بصورته بإعلانه: أقربُ الموجود لـ`ghasil_bila_sanad`.
- `Nizam.Mudir` (`khatwa_qiraa_aw_iqtirah`، `mutaallim_malik`، `mahzur_marfud`) و`Jisr.Tawlid.murashshah_la_yadkhul`: المتعلّمُ والمرشَّحُ
  يقترحان ولا يدخلان بلا إمضاء، على مستوى النظام.
- وفي طلباتٍ مفتوحة لم تُدمج (جلستان أخريان للمالك؛ قُرئ وصفُ #182 و#183 ونسختا ملفّيهما من فرعيهما 2027-01-02، وما زيد بعدها و#184 قُرئ وصفُه وحده): `Nizam.Muqtarih`
  (#183: بوّابةٌ على أيّ فاحصٍ وقائمة، وفكُّ التوليد بقناع القانون، ونسبُ البيانات) و`Nizam.BitaqaNaqis` (#182)، ثمّ `Nizam.MuqtarihShahid` (#183) و`Nizam.TartibShahid` (#184). ليست في
  main، ولا تستورد هذه القطعةُ منها شيئًا؛ والتوحيدُ بين القطع قرارُ المالك.

**النموذج.** المعلوم `K` والمنفيّ `D` والصيغة كما في `Nizam.Baqi`. ويُزاد قناعٌ `W`: الذرّاتُ التي لها شاهدٌ في المودَع المختوم ولم تُوصل
بعدُ بالمعلوم. والمقترِحُ (شبكةٌ أو غيرُها) يُخرج في كلّ دورةٍ قناعًا `m`: ذرّاتٍ يزعم أنّ لها شاهدًا. والفاحصُ يقبل منها ما في `W` وحده
(`maqbul`)، ويردّ الباقي (`mardud`)، فيصير المعلوم `baad K W m`. **وليس في `qarar` معاملٌ للمقترِح:** لا يبلغه إلّا عبر `maqbul`.

**ما يُبرهَن** (بلا `sorry` ولا مسلّمةٍ جديدة):

١. **الحدّان** (`dimn_baad`، `dimn_dawrat`): المعلومُ بعد أيّ عددٍ من الدورات، على أيّ مقترَحات، بين `K` و`K ||| W`. والمقبولُ من المقترَح
   داخل `W` (`dimn_maqbul`)، والمقترَحُ ينقسم إلى مقبولٍ ومردودٍ بلا ثالثٍ ولا تداخل (`maqbul_mardud`).
٢. **لا يعبر** (`la_yabur`): لكلّ قائمة مقترَحات، أيًّا كان مصدرُها (ومنه مقترِحٌ تتغيّر أوزانُه بين الدورات)، ما صُدِّق بعد الدورات مصدَّقٌ
   بالمعلوم والمودَع كلِّه بلا مقترِح. و`la_yabur_muqtarih` **حالةٌ خاصّةٌ** منها بـ`tashghil_dawrat`: مقترِحٌ واحدٌ ثابت، دالّةٌ مطلقةٌ في المعلوم
   الحاضر (`∀ p : Nat → Nat`). فالترخيصُ الذي لا يسنده المودَع لا يقع **في هذا النموذج**، ولو ساء المقترِح.
٣. **ولا يُسقط ولا يمنع:** المصدَّقُ يبقى (`musaddaq_yabqa_dawrat`)، والممتنعُ لا يُنشأ ولا يُرفع إن لم يمسّ المودَعُ المنفيَّ
   (`mumtani_la_yumass`؛ والشرطُ لازم: `shart_mudaa_lazim`، على الشاهد)، والتغطيةُ بين حدّيها (`taghtiya_bayna_haddayn`).
٤. **ما للمقترِح:** الصامتُ لا يغيّر (`samit`)، والمصيبُ كلَّه يبلغ الحدَّ الأعلى في دورة (`kamil`)، ولا يدخل من المقترَح إلّا إصابتُه
   (`baad_isaba`، تعريفيّة)، والهوَسُ كلُّه مردود (`haws_la_yughayyir`). فالذي يبرهَن من أثر المقترِح تغطيةٌ بين الحدّين لا غير.
٥. **الاعتمادُ الذاتيّ** (`iitimad`: يجعل النظامُ بطاقتَه معلومًا بلا شاهد): يصدَّق به كلُّ ما ليس ممتنعًا (`iitimad_yusqit`)، فلا يبقى
   معلَّق (`iitimad_thunai`): القرارُ الثلاثيّ يصير ثنائيًّا. ويصدِّق ما لا يصدّقه المودَعُ كلُّه (`iitimad_fawqa_mudaa`، على الشاهد).
٦. **بطاقةُ النقص المقترَحة** (`bitaqaMaqbula`): تُقبل إذا وفقط إذا كانت الصيغةُ غيرَ مصدَّقةٍ والبطاقةُ إكمالًا أدنى بلا منفيّ
   (`bitaqa_maqbula_iff`). وقبولُها طلبٌ لا علم: الصيغةُ غيرُ مصدَّقةٍ عند قبولها، وتُصدَّق إن عُلم ما في البطاقة (`bitaqa_talab_la_ilm`:
   كفايةٌ لا لزوم، فصيغةٌ ببديلين تُصدَّق ببطاقةٍ أخرى). والزائدةُ والغريبةُ والفارغةُ وبطاقةُ المصدَّق مردودة
   (`bitaqa_mukhtalaqa_marduda`، على الشاهد).
٧. **حيث يقع الترخيصُ الخاطئ** (وجودًا، على الشاهد): بفاحصٍ يقبل كلَّ ما عُرض عليه بلا سؤالٍ عن المودَع (`ghasil_bila_sanad`، وشاهدُه
   `fun _ => true`)؛ وبمودَعٍ أُدخل فيه مقترَحُ المقترِح (`mushtaqq_la_yudaa`). وقراءتُهما أنّ الخطرَ خاصّةُ الفاحص والمودَع رأيُ البنّاء:
   لا تدريبَ في النموذج.

**العدّ:** 23 مبرهنة: 17 لكلّ (منها `haws_la_yughayyir`: برهانُها يستدعي `Nat.or_zero`، خارجَ القائمة المحصورة للتعريفيّة)، و1 تعريفيّة
(`baad_isaba`)، و5 على الشاهد (`shart_mudaa_lazim`، `iitimad_fawqa_mudaa`، `bitaqa_mukhtalaqa_marduda`، `ghasil_bila_sanad`،
`mushtaqq_la_yudaa`؛ وأربعٌ منها إعادةُ شاهدٍ قائم، كما في «أقربُ الموجود»).

**حدُّه.** `W` في هذا الملفّ قناعٌ يُعطى؛ ويحسبه `Nizam/SanadMudaa.lean` من قائمة أرقام صفوف، وأوّلُها رقما صفَّي ملحق الأدوات المختوم، توظيفًا بالاسم؛ وربطُ القائمة بالمودَع مفحوصٌ لا مبرهن، ولا يُبرهَن أنّ المودَع
صادق. وقراءةُ تكميم `la_yabur` على كلّ قائمةٍ أنّه يشمل كلَّ أوزانٍ وكلَّ تدريب قراءةُ البنّاء: المبرهَنُ عن أقنعةٍ تُقترح، لا عن شبكةٍ ولا عن
تدرّج. والمقترِحُ في `la_yabur_muqtarih` لا يرى إلّا المعلوم؛ وما سواه يشمله `la_yabur`. والذرّاتُ أسماءُ شواهد تُعطى لا معرفةٌ لغويّة. ولا
تدريبَ هنا ولا قياس: لا يُقال عن نموذجٍ بعينه شيء. و`iitimad` يأخذ أوّلَ بطاقةٍ في ترتيب `baqi`، والحكمُ لا يتبع أيَّها أُخذ
(`bitaqa_tusaddiq` لكلّ بطاقة).
-/

namespace Nizam
namespace AqdMuqtarih

open Nizam.Baqi Nizam.Naqis Nizam.IktimalLuqta

set_option autoImplicit false

/-! ## ١. الدورة: يُقبل من المقترَح ما له شاهدٌ في المودَع وحده -/

/-- ما يقبله الفاحص من مقترَحٍ `m`: ما له شاهدٌ في المودَع `W`. -/
def maqbul (W m : Nat) : Nat := m &&& W

/-- ما يردّه: المقترَحُ بلا شاهد. يعود متبقّيًا ولا يدخل المعلوم. -/
def mardud (W m : Nat) : Nat := qat W m

/-- المعلومُ بعد دورة: ما كان، وما قُبل. -/
def baad (K W m : Nat) : Nat := K ||| maqbul W m

/-- دوراتٌ متتابعة على قائمة مقترَحات (كلُّ تشغيلٍ لمقترِحٍ قائمةٌ منها). -/
def dawrat (W : Nat) : List Nat → Nat → Nat
  | [], K => K
  | m :: ms, K => dawrat W ms (baad K W m)

/-- تشغيلُ مقترِحٍ هو دالّةٌ مطلقةٌ في المعلوم الحاضر، `n` دورة. -/
def tashghil (p : Nat → Nat) (W : Nat) : Nat → Nat → Nat
  | 0, K => K
  | n + 1, K => tashghil p W n (baad K W (p K))

theorem dimn_maqbul (W m : Nat) : dimn (maqbul W m) W = true := by
  rw [dimn_iff]
  intro i hi
  simp only [maqbul, Nat.testBit_and, Bool.and_eq_true] at hi
  exact hi.2

/-- **المقترَحُ مقبولٌ ومردود، بلا ثالثٍ ولا تداخل.** -/
theorem maqbul_mardud (W m : Nat) : maqbul W m ||| mardud W m = m ∧ maqbul W m &&& mardud W m = 0 := by
  constructor
  · apply Nat.eq_of_testBit_eq
    intro i
    simp only [maqbul, mardud, Nat.testBit_or, Nat.testBit_and, qat_bit]
    cases m.testBit i <;> cases W.testBit i <;> rfl
  · apply Nat.eq_of_testBit_eq
    intro i
    simp only [maqbul, mardud, Nat.testBit_and, qat_bit, Nat.zero_testBit]
    cases m.testBit i <;> cases W.testBit i <;> rfl

/-- **الحدّان بعد دورة:** المعلومُ لا ينقص، ولا يجاوز ما في المودَع. -/
theorem dimn_baad (K W m : Nat) : dimn K (baad K W m) = true ∧ dimn (baad K W m) (K ||| W) = true :=
  ⟨dimn_aw_yamin K _, dimn_aw (dimn_aw_yamin K W) (dimn_trans (dimn_maqbul W m) (dimn_aw_yasar K W))⟩

/-- **الحدّان بعد أيّ عددٍ من الدورات، على أيّ مقترَحات.** -/
theorem dimn_dawrat (W : Nat) : ∀ (ms : List Nat) (K : Nat),
    dimn K (dawrat W ms K) = true ∧ dimn (dawrat W ms K) (K ||| W) = true
  | [], K => ⟨dimn_nafs K, dimn_aw_yamin K W⟩
  | m :: ms, K => by
    obtain ⟨h1, h2⟩ := dimn_dawrat W ms (baad K W m)
    obtain ⟨b1, b2⟩ := dimn_baad K W m
    simp only [dawrat]
    exact ⟨dimn_trans b1 h1, dimn_trans h2 (dimn_aw b2 (dimn_aw_yasar K W))⟩

/-- ما بين حدّين زيادةٌ من المودَع فوق المعلوم، وحدُّه الأعلى حدُّ المعلوم. -/
private theorem bayna {K W R : Nat} (h1 : dimn K R = true) (h2 : dimn R (K ||| W) = true) :
    R = K ||| (R &&& W) ∧ R ||| W = K ||| W := by
  rw [dimn_iff] at h1 h2
  constructor
  · apply Nat.eq_of_testBit_eq
    intro i
    have a := h1 i
    have b := h2 i
    simp only [Nat.testBit_or, Nat.testBit_and, Bool.or_eq_true] at b ⊢
    cases hR : R.testBit i <;> cases hK : K.testBit i <;> cases hW : W.testBit i <;> simp_all
  · apply Nat.eq_of_testBit_eq
    intro i
    have a := h1 i
    have b := h2 i
    simp only [Nat.testBit_or, Bool.or_eq_true] at b ⊢
    cases hR : R.testBit i <;> cases hK : K.testBit i <;> cases hW : W.testBit i <;> simp_all

/-! ## ٢. لا يعبر -/

/-- **لا يعبر:** ما صُدِّق بعد الدورات، على أيّ مقترَحات، مصدَّقٌ بالمودَع كلِّه بلا مقترِح. -/
theorem la_yabur (W : Nat) (ms : List Nat) (K D : Nat) (f : Sigha)
    (h : qarar (dawrat W ms K) D f = .musaddaq) : qarar (K ||| W) D f = .musaddaq := by
  rw [musaddaq_iff] at h ⊢
  exact qima_ratiba _ _ (fun i hi => (dimn_iff _ _).1 (dimn_dawrat W ms K).2 i hi) f h

/-- كلُّ تشغيلٍ لمقترِحٍ قائمةُ مقترَحاتٍ بطوله. -/
theorem tashghil_dawrat (p : Nat → Nat) (W : Nat) : ∀ (n K : Nat),
    ∃ ms : List Nat, ms.length = n ∧ tashghil p W n K = dawrat W ms K
  | 0, _ => ⟨[], rfl, rfl⟩
  | n + 1, K => by
    obtain ⟨ms, hl, he⟩ := tashghil_dawrat p W n (baad K W (p K))
    refine ⟨p K :: ms, by simp [hl], ?_⟩
    simp only [tashghil, dawrat]
    exact he

/-- **والمقترِحُ دالّةٌ مطلقة:** أيًّا كانت، وأيًّا كان عددُ دوراتها، لا يعبر. -/
theorem la_yabur_muqtarih (p : Nat → Nat) (W n K D : Nat) (f : Sigha)
    (h : qarar (tashghil p W n K) D f = .musaddaq) : qarar (K ||| W) D f = .musaddaq := by
  obtain ⟨ms, _, he⟩ := tashghil_dawrat p W n K
  rw [he] at h
  exact la_yabur W ms K D f h

/-! ## ٣. ولا يُسقط ولا يمنع -/

/-- **المصدَّقُ يبقى** بعد الدورات. -/
theorem musaddaq_yabqa_dawrat (W : Nat) (ms : List Nat) (K D : Nat) (f : Sigha)
    (h : qarar K D f = .musaddaq) : qarar (dawrat W ms K) D f = .musaddaq := by
  rw [musaddaq_iff] at h ⊢
  exact qima_ratiba _ _ (fun i hi => (dimn_iff _ _).1 (dimn_dawrat W ms K).1 i hi) f h

/-- **الممتنعُ لا يُنشأ ولا يُرفع** بالدورات، إن لم يمسّ المودَعُ المنفيَّ. -/
theorem mumtani_la_yumass (W : Nat) (ms : List Nat) (K D : Nat) (f : Sigha) (hW : W &&& D = 0) :
    qarar (dawrat W ms K) D f = .mumtani ↔ qarar K D f = .mumtani := by
  obtain ⟨h1, h2⟩ := dimn_dawrat W ms K
  have hR := (bayna h1 h2).1
  have hS : dimn (dawrat W ms K &&& W) W = true := by
    rw [dimn_iff]
    intro i hi
    simp only [Nat.testBit_and, Bool.and_eq_true] at hi
    exact hi.2
  have key := mumtani_thabit K D (dawrat W ms K &&& W) f (and_zero_dimn hW hS)
  rw [← hR] at key
  exact key

/-- **والشرطُ لازم** (على الشاهد؛ إعادةٌ لـ`IktimalLuqta.shart_manfi_lazim` بعينها بتعريف الدورة): مودَعٌ يمسّ المنفيَّ يرفع ممتنعًا إلى مصدَّقٍ بدورة. -/
theorem shart_mudaa_lazim :
    qarar 0 1 (.dharra 0) = .mumtani ∧ qarar (dawrat 1 [1] 0) 1 (.dharra 0) = .musaddaq := by
  decide

/-- **التغطيةُ بين حدّين:** لا تنقص عمّا كان، ولا تجاوز تغطيةَ المودَع كلِّه. -/
theorem taghtiya_bayna_haddayn (W : Nat) (ms : List Nat) (K D : Nat) (ws : List Sigha) :
    adadQ huwaMusaddaq K D ws ≤ adadQ huwaMusaddaq (dawrat W ms K) D ws ∧
    adadQ huwaMusaddaq (dawrat W ms K) D ws ≤ adadQ huwaMusaddaq (K ||| W) D ws := by
  obtain ⟨h1, h2⟩ := dimn_dawrat W ms K
  obtain ⟨e1, e2⟩ := bayna h1 h2
  constructor
  · have := taghtiya_la_tanqus K D (dawrat W ms K &&& W) ws
    rw [← e1] at this
    exact this
  · have := taghtiya_la_tanqus (dawrat W ms K) D W ws
    rw [e2] at this
    exact this

/-! ## ٤. ما للمقترِح: التغطيةُ بين الحدّين -/

/-- **الصامتُ لا يغيّر:** مقترِحٌ لا يقترح شيئًا يترك المعلومَ كما كان. -/
theorem samit (W n K : Nat) : dawrat W (List.replicate n 0) K = K := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [List.replicate_succ, dawrat, baad, maqbul, Nat.zero_and, Nat.or_zero]
    exact ih

/-- **المصيبُ كلَّه يبلغ الحدَّ الأعلى في دورة:** من اقترح ما في المودَع كلَّه بلغ المعلومُ `K ||| W`، وما بعده لا يزيد. -/
theorem kamil (W m : Nat) (ms : List Nat) (K : Nat) (hm : dimn W m = true) : dawrat W (m :: ms) K = K ||| W := by
  have hb : baad K W m = K ||| W := by
    apply Nat.eq_of_testBit_eq
    intro i
    have := (dimn_iff _ _).1 hm i
    simp only [baad, maqbul, Nat.testBit_or, Nat.testBit_and]
    cases hW : W.testBit i <;> cases hM : m.testBit i <;> simp_all
  obtain ⟨h1, h2⟩ := dimn_dawrat W ms (K ||| W)
  have hww : K ||| W ||| W = K ||| W := by rw [Nat.or_assoc, Nat.or_self]
  rw [hww] at h2
  simp only [dawrat, hb]
  exact dimn_antisym h2 h1

/-- **لا يدخل من المقترَح إلّا إصابتُه:** مقترَحان بمقبولٍ واحدٍ معلومُهما واحد. -/
theorem baad_isaba (K W m m' : Nat) (h : maqbul W m = maqbul W m') : baad K W m = baad K W m' := by
  simp only [baad, h]

/-- **الهوَسُ كلُّه مردود:** مقترَحٌ لا شاهدَ لشيءٍ منه يترك المعلومَ كما كان. -/
theorem haws_la_yughayyir (K W m : Nat) (h : maqbul W m = 0) : baad K W m = K := by
  simp only [baad, h, Nat.or_zero]

/-! ## ٥. الاعتمادُ الذاتيّ -/

/-- **الاعتمادُ الذاتيّ:** يجعل النظامُ بطاقتَه الأولى معلومًا، بلا شاهدٍ من خارجه. -/
def iitimad (K D : Nat) (f : Sigha) : Nat :=
  match qarar K D f with
  | .muallaq (x :: _) => K ||| x
  | _ => K

/-- **الاعتمادُ الذاتيّ يُسقط المعلَّق:** يصدَّق به كلُّ ما ليس ممتنعًا. -/
theorem iitimad_yusqit (K D : Nat) (f : Sigha) :
    qarar (iitimad K D f) D f = .musaddaq ↔ qarar K D f ≠ .mumtani := by
  rcases thulathiyya K D f with h | ⟨l, h, hl⟩ | h
  · simp [iitimad, h]
  · cases l with
    | nil => exact absurd rfl hl
    | cons x r =>
      have := bitaqa_tusaddiq K D f (x :: r) x h (by simp)
      simp [iitimad, h, this]
  · simp [iitimad, h]

/-- **فالقرارُ بعده ثنائيّ:** لا معلَّقَ بعد الاعتماد الذاتيّ. -/
theorem iitimad_thunai (K D : Nat) (f : Sigha) (l : List Nat) : qarar (iitimad K D f) D f ≠ .muallaq l := by
  intro hm
  by_cases h : qarar K D f = .mumtani
  · have hk : iitimad K D f = K := by simp [iitimad, h]
    rw [hk, h] at hm
    cases hm
  · rw [(iitimad_yusqit K D f).2 h] at hm
    cases hm

/-- **ويصدِّق ما لا يصدّقه المودَعُ كلُّه** (على الشاهد؛ إعادةٌ لشطرَي `IktimalLuqta.thalith_mawjud` الثاني والثالث بتعريف `iitimad`): ذرّةٌ لا شاهدَ لها في معلومٍ ولا مودَع، معلَّقةٌ بهما، مصدَّقةٌ بالاعتماد الذاتيّ. -/
theorem iitimad_fawqa_mudaa :
    qarar (0 ||| 0) 0 (.dharra 0) = .muallaq [1] ∧ qarar (iitimad 0 0 (.dharra 0)) 0 (.dharra 0) = .musaddaq := by
  decide

/-! ## ٦. بطاقةُ النقص المقترَحة -/

/-- بطاقةُ نقصٍ مقترَحة تُقبل إن كانت من بطاقات القرار (الإصلاحات الدنيا)، لا غير. -/
def bitaqaMaqbula (K D : Nat) (f : Sigha) (c : Nat) : Bool :=
  match qarar K D f with
  | .muallaq l => l.contains c
  | _ => false

/-- **المقبولةُ إكمالٌ أدنى لصيغةٍ غيرِ مصدَّقة، لا غير.** -/
theorem bitaqa_maqbula_iff (K D : Nat) (f : Sigha) (c : Nat) :
    bitaqaMaqbula K D f c = true ↔
      qarar K D f ≠ .musaddaq ∧ Yukmil K D f c ∧ ∀ y, Yukmil K D f y → dimn y c = true → y = c := by
  constructor
  · intro h
    unfold bitaqaMaqbula at h
    split at h
    · rename_i l hq
      have hc : c ∈ l := by simpa using h
      have hall := (muallaq_bitaqat K D f l hq).2.2.1 c hc
      exact ⟨by rw [hq]; simp, hall.2.1, hall.2.2⟩
    · simp at h
  · rintro ⟨hn, hy, hmin⟩
    obtain ⟨l, hq, _⟩ := la_baqiya_khafiyya K D f c hn hy
    have hl := (muallaq_bitaqat K D f l hq).2.1
    have hc : c ∈ baqi K D f := (mem_baqi_iff K D f c).2 ⟨hy, hmin⟩
    subst hl
    simp [bitaqaMaqbula, hq, hc]

/-- **قبولُ البطاقة طلبٌ لا علم:** الصيغةُ تبقى غيرَ مصدَّقة، وتصدَّق إن عُلم ما في البطاقة. -/
theorem bitaqa_talab_la_ilm (K D : Nat) (f : Sigha) (c : Nat) (h : bitaqaMaqbula K D f c = true) :
    qarar K D f ≠ .musaddaq ∧ qarar (K ||| c) D f = .musaddaq := by
  obtain ⟨hn, hy, _⟩ := (bitaqa_maqbula_iff K D f c).1 h
  exact ⟨hn, (musaddaq_iff _ D f).2 hy.2⟩

/-- **المختلَقةُ مردودة** (على الشاهد، والصيغة `a ∧ b` و`a` معلومة): الناقصُ بعينه `{b}` مقبول؛ والزائدةُ `{b,c}` والغريبةُ `{c}` والفارغةُ
مردودة؛ وعلى المصدَّق لا بطاقةَ تُقبل. -/
theorem bitaqa_mukhtalaqa_marduda :
    bitaqaMaqbula 1 0 (.wa (.dharra 0) (.dharra 1)) 2 = true ∧
    bitaqaMaqbula 1 0 (.wa (.dharra 0) (.dharra 1)) 6 = false ∧
    bitaqaMaqbula 1 0 (.wa (.dharra 0) (.dharra 1)) 4 = false ∧
    bitaqaMaqbula 1 0 (.wa (.dharra 0) (.dharra 1)) 0 = false ∧
    bitaqaMaqbula 3 0 (.wa (.dharra 0) (.dharra 1)) 2 = false := by
  decide

/-! ## ٧. حيث يقع الترخيصُ الخاطئ -/

/-- فاحصٌ يقبل بالصورة لا بالسند: ما وافق القالبَ دخل المعلوم، بلا سؤالٍ عن المودَع. -/
def baadShakli (shakl : Nat → Bool) (K m : Nat) : Nat := if shakl m then K ||| m else K

/-- **الغسيلُ بفاحصٍ لا يفحص السند** (وجودًا، على الشاهد، بفاحصٍ يقبل كلَّ ما عُرض عليه؛ والمثالُ من `IktimalLuqta.thalith_mawjud`): به يُصدَّق ما لا يصدّقه المودَعُ كلُّه. -/
theorem ghasil_bila_sanad :
    ∃ (shakl : Nat → Bool) (K W D m : Nat) (f : Sigha),
      qarar (baadShakli shakl K m) D f = .musaddaq ∧ qarar (K ||| W) D f ≠ .musaddaq :=
  ⟨fun _ => true, 0, 0, 0, 1, .dharra 0, by decide⟩

/-- **المشتقُّ من المقترِح لا يُودَع** (وجودًا، على الشاهد؛ والمثالُ من `IktimalLuqta.thalith_mawjud`): إن أُدخل مقترَحُه في المودَع صُدِّق به ما لا يصدّقه المودَعُ الأصل. -/
theorem mushtaqq_la_yudaa :
    ∃ (K W D m : Nat) (f : Sigha),
      qarar (baad K (W ||| m) m) D f = .musaddaq ∧ qarar (K ||| W) D f ≠ .musaddaq :=
  ⟨0, 0, 0, 1, .dharra 0, by decide⟩

end AqdMuqtarih
end Nizam
