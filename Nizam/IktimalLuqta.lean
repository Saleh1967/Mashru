import Nizam.Naqis
import Madlul.NTP.SilsilaMaajim
import Dal.WaqfSibawayhi

/-!
# الاكتمالُ عند لقطة: نقدُ هيكل «الالتزامات الأربعة» وما يُبرهَن منه في Mashru

**الطلب.** المالك في الجلسة (2027-01-01، 22:33 بتوقيت عمّان): «Ntp حلل واستنتج وقارن وابني وفق البرهان»، ومعه مرفقٌ نصّيٌّ يبدأ «نعم،
أُنفّذها. ها هو الهيكل الكامل» (جوابُ مساعدٍ آخر ألصقه، فلا يُنسب إليه لفظًا): هيكلُ Lean باسم `Binaa.Completeness` فيه أربعةُ أعلام
(`independent_reference_complete`، `arabic_open_world_complete`، `complete_certification`، `waqf_qiraat_complete`) ومبرهنةٌ `completeness_at`
بلا برهان، وجدولُ توزيعٍ من سبعة بنود. والمقابلةُ والتصميمُ قرارُ البنّاء، والتفصيلُ في `hawkama/مقابلة_الاكتمال.md`.

**ما لم يُقرأ.** أسماءُ المرفق `no_self_adoption` و`judge_sadd_requires` و`sand_requires_sadr` لا توجد في Mashru ولا في `sonaiso/nabt`
(بحثٌ بالأداة في الفرعين الرئيسين، 2027-01-01). و«C99» اسمُ مجلّدٍ في جرد أرشيفٍ هناك (`NABT_Bloom_Progressive_C99` في
`evidence/research/kimi_c86_c107/archive_inventory.json`) ومحتواه ليس في Git: وثيقةُ nabt `docs/KIMI_C1_C107_FDE_INTAKE_AR.md` تقول إنّ
الحزمة «لا تُنقل إلى Git»، وتصف فيها فحصَ «اعتماد ذاتي» (رقعة C103) وهو أقربُ ما هناك إلى `no_self_adoption`. فلا يُبنى هنا على شيءٍ منها.

**ما في Mashru قبل هذه القطعة** (فأكثرُها جمعٌ وتسمية لا كشف): القرارُ الثلاثيّ `Nizam.Baqi.hukmBaqi` (P/N/U، و`P_iff` و`N_iff`)
والأداةُ `naqis` تطبع «تامّة/ناقصة/ممتنعة» بإصلاحاتها؛ والتعارضُ `Nizam.Baqi.natija` و`taarud_yukhfa`؛ والعدُّ `Nizam/Qiyas.lean`؛ والترخيصُ
بمقدّماتٍ مشهودةٍ أو «لم تُفحص» `Nizam/Shahada.lean` (`murakhkhas_iff`) و`Nizam.Silsila.silsila_murakhkhas` — وهما أقربُ الموجود إلى حقل
المرفق `complete_certification` —؛ والبصماتُ والسجلّ `Aql/Idaa.lean` و`Faahis/SijillMakhtum.lean`، وسلسلةُ `qablaha` في سجلّات الضوابط؛
والاستقلالُ `NTP.SilsilaMaajim.adad_arbaa` و`Silsila.jidd_wahid_la_yuqbal` و`NTP.Mukhassas.la_yuqbal_bi_shajara`.

**ما يُبرهَن هنا** (بلا `sorry` ولا مسلّمةٍ جديدة؛ والمقابلةُ بين أسماء المرفق وتعريفات Mashru **قراءةُ البنّاء** في كلّ بند):

١. **القرارُ ببطاقاته** (`qarar`: `Nizam.Baqi.hukmBaqi` ومعه قائمةُ الإصلاحات الدنيا): مصدَّق، أو معلَّقٌ ببطاقاته، أو ممتنع. المرفقُ يقول
   «مرخَّص، أو معلَّق ببطاقة، ولا ثالث» ولا منفيَّ في نموذجه؛ وفي نموذج Mashru (معلومٌ ومنفيّ) ثالثٌ (`thalith_mawjud`): ما لا إكمالَ له بلا
   منفيٍّ لا بطاقةَ تُغلقه. `musaddaq_iff` و`mumtani_iff` (صيغتا `P_iff` و`N_iff` على `qarar`)، `muallaq_bitaqat` (كلُّ بطاقةٍ إكمالٌ أدنى غيرُ
   خالٍ، وكلُّ إكمالٍ يحوي بطاقة — ونظيرُه في المرفق حقلُ `tailClosed`)، `thulathiyya`، `la_baqiya_khafiyya`.
   **وحدُّه:** `qarar` لا يرى التعارض (ذرّةٌ معلومةٌ منفيّة): `taarud_khafi` على الشاهد؛ والأداةُ تعدّه في سطرٍ وحده من `Nizam.Baqi.natija`.
٢. **التغطيةُ عدٌّ لا طرح** (`taqsim`، `taghtiya_tamma_iff`). وصيغةُ المرفق `coverage = 1 - tail.length` تطرح عددًا من نسبة.
٣. **الاستقلال** على شجرة النقل (`NTP.Silsila`): `shart_harfi_farigh` — إن قُرئ شرطُ المرفق `∀ w₁ w₂ ∈ witnesses, CommonSource … → False` على كلّ
   زوجٍ ومنه الشاهدُ ونفسُه (و`CommonSource` غيرُ معرَّفةٍ فيه؛ وهنا «يلتقيان في الشجرة»، وهي انعكاسيّة) لم يستوفه إلّا الفراغ؛ فالشرطُ يلزمه
   `w₁ ≠ w₂`. و`tawqi_laysa_istiqlal` **إعادةٌ** لـ`NTP.SilsilaMaajim.adad_arbaa` على قائمة الشهود هنا (أربعةٌ متمايزون في السجلّ، واحدٌ على
   الشجرة)، و`alam_istiqlal_la_yurfa` **لازمتُها**: القبولُ بالشجرة لا يقع على المعاجم الأربعة عند عتبةٍ من اثنين فأكثر. والعدُّ واحدٌ لأنّ
   لسان–مخصّص ولسان–مقاييس «لا حكم» (مصادرُ لم تُقرأ)، لا لثبوت النقل بينهما.
٤. **سلسلةُ اللقطات**: الرأسُ يعيّن المحتوى **بفرض** أنّ البصمةَ متباينةٌ ولا تُخرج بصمةَ الفراغ (`silsila_tuayyin`)، وبلا الفرضين لا
   (`bila_fard_la_tuayyin`، تُسقطهما معًا). والفرضُ **كاذبٌ لكلّ بصمةٍ ثابتة العرض** (المدخلاتُ أكثرُ من المخرجات)، لا غيرُ مبرهنٍ فقط؛ وشاهدُ
   المبرهنة زوجُ المالك `SLGE.pair` غيرُ المحدود. فـ`verifyChain` «برهان عدم العبث» في المرفق فرضٌ تشفيريٌّ لا مبرهنة.
٥. **الوقف**: لكلٍّ من ستّ ظواهر في المرفق (التنوين، التاء المربوطة، المنقوص، الإشمام، الروم، التضعيف) مدخلٌ واحدٌ اختاره البنّاء ليس
   «لا حكم» في `Dal.WaqfSibawayhi.hukm` (`waqf_sitt`، على الشاهد). و«القراءات السبع» لا حكمَ لها في المستودع؛ أقربُ الموجود مدُّ الفرق
   (`A116/Hadd.lean`، «اصطلاح القرّاء»)، و«القراءات السبع» في `Dal/GhayrMashkul.lean` سبعُ قراءاتٍ مرشَّحة لكلمة لا قراءاتُ القرّاء.
٦. **لا علمَ قبل مورِّده** (`la_alam_bila_muwarrid`، تعريفيّة): بترتيب المرفق، سقوطُ علم الاستقلال يُسقط علمَي العالَم والتصديق.

٧. **قانونُ التعميق** (للمرفق الثاني، «خطة التدريب الفراكتالي»): بإضافة معلومٍ لا يمسّ المنفيَّ المصدَّقُ يبقى (`musaddaq_yabqa`، بلا
   شرط)، والممتنعُ لا يُنشأ ولا يُرفع (`mumtani_thabit`)، فالتغطيةُ لا تنقص (`taghtiya_la_tanqus`) وعددُ الممتنع ثابت
   (`mumtani_adad_thabit`) والذيلُ لا يزيد (`dhayl_la_yazid`)؛ ومن أضاف بطاقةً كلَّها صُدِّق (`bitaqa_tusaddiq`)؛ والشرطُ لازم
   (`shart_manfi_lazim`). هذا ما يصحّ من «الذيل يتقلّص» و«read + gap = total»: خاصّةُ القرار، **لا خاصّةُ شبكةٍ تُدرَّب**.

**العدّ:** 23 مبرهنة: 14 لكلّ، 3 تعريفيّة (`musaddaq_iff`، `thulathiyya`، `la_alam_bila_muwarrid`)، 6 على الشاهد (`thalith_mawjud`،
`taarud_khafi`، `tawqi_laysa_istiqlal`، `waqf_sitt`، `bila_fard_la_tuayyin`، `shart_manfi_lazim`).

**حدُّه.** الذرّاتُ في الصيغ أسماءُ شواهد معطاة لا معرفةٌ لغويّة؛ وشجرةُ النقل شجرةُ كتبٍ لا رواة، وهي للمعاجم الأربعة وحدها؛ ولا توقيعَ
ولا مفتاحَ ولا عتبةَ تشفيريّةً في Lean؛ وعدُّ «البتّات» في بطاقة المرفق لم يُبنَ؛ وغيرُ موصولٍ بالقارئ ولا بالمحرّك.
-/

namespace Nizam
namespace IktimalLuqta

open Nizam.Baqi Nizam.Naqis

set_option autoImplicit false

/-! ## ١. القرارُ الثلاثيّ ببطاقاته -/

/-- قرارُ الواقعة: مصدَّقة، أو معلَّقةٌ ببطاقاتها (الإصلاحاتُ الدنيا)، أو ممتنعة. -/
inductive Qarar
  | musaddaq
  | muallaq (bitaqat : List Nat)
  | mumtani
  deriving DecidableEq, Repr

/-- القرارُ من المعلوم `K` والمنفيّ `D` والصيغة. -/
def qarar (K D : Nat) (f : Sigha) : Qarar :=
  if qima (fun i => K.testBit i) f then .musaddaq
  else match baqi K D f with
    | [] => .mumtani
    | x :: r => .muallaq (x :: r)

theorem musaddaq_iff (K D : Nat) (f : Sigha) : qarar K D f = .musaddaq ↔ qima (fun i => K.testBit i) f = true := by
  unfold qarar
  split
  · simp [*]
  · split <;> simp [*]

/-- **الممتنع:** لا مصدَّقَ ولا إكمالَ بلا منفيّ. -/
theorem mumtani_iff (K D : Nat) (f : Sigha) : qarar K D f = .mumtani ↔ ¬ ∃ s, Yukmil K D f s := by
  rw [yumkin_ikmal_iff]
  unfold qarar
  split
  · rename_i h
    have := (P_iff K D f).2 h
    simp only [reduceCtorEq, false_iff, Classical.not_not]
    intro he; rw [he] at this; simp at this
  · split <;> simp [*]

/-- **المعلَّق:** بطاقاتُه غيرُ خالية، وكلٌّ منها إكمالٌ أدنى غيرُ الصفر، وكلُّ إكمالٍ يحوي بطاقة. -/
theorem muallaq_bitaqat (K D : Nat) (f : Sigha) (l : List Nat) (h : qarar K D f = .muallaq l) :
    l ≠ [] ∧ l = baqi K D f ∧
    (∀ x ∈ l, x ≠ 0 ∧ Yukmil K D f x ∧ ∀ y, Yukmil K D f y → dimn y x = true → y = x) ∧
    (∀ s, Yukmil K D f s → ∃ x ∈ l, dimn x s = true) := by
  unfold qarar at h
  split at h
  · simp at h
  · rename_i hq
    split at h
    · simp at h
    · rename_i x r hb
      simp only [Qarar.muallaq.injEq] at h
      subst h
      refine ⟨by simp, hb.symm, ?_, ?_⟩
      · intro y hy
        rw [← hb] at hy
        refine ⟨?_, ((mem_baqi_iff K D f y).1 hy).1, ((mem_baqi_iff K D f y).1 hy).2⟩
        intro h0; subst h0
        exact hq ((P_iff K D f).1 hy)
      · intro s hs
        rw [← hb]
        exact yukmil_kamil hs

/-- **الثلاثيّة.** -/
theorem thulathiyya (K D : Nat) (f : Sigha) :
    qarar K D f = .musaddaq ∨ (∃ l, qarar K D f = .muallaq l ∧ l ≠ []) ∨ qarar K D f = .mumtani := by
  unfold qarar
  split
  · exact .inl rfl
  · split
    · exact .inr (.inr rfl)
    · exact .inr (.inl ⟨_, rfl, by simp⟩)

/-- **لا بقيّةَ خفيّة:** ما ليس مصدَّقًا وله إكمالٌ فهو معلَّقٌ ببطاقةٍ يحويها ذلك الإكمال. -/
theorem la_baqiya_khafiyya (K D : Nat) (f : Sigha) (s : Nat) (hn : qarar K D f ≠ .musaddaq) (hs : Yukmil K D f s) :
    ∃ l, qarar K D f = .muallaq l ∧ ∃ x ∈ l, dimn x s = true := by
  rcases thulathiyya K D f with h | ⟨l, h, _⟩ | h
  · exact absurd h hn
  · exact ⟨l, h, (muallaq_bitaqat K D f l h).2.2.2 s hs⟩
  · exact absurd ⟨s, hs⟩ ((mumtani_iff K D f).1 h)

/-- **الثالثُ موجود:** ذرّةٌ منفيّةٌ غيرُ معلومة: لا تصديقَ ولا بطاقة. -/
theorem thalith_mawjud : qarar 0 1 (.dharra 0) = .mumtani ∧ qarar 0 0 (.dharra 0) = .muallaq [1] ∧ qarar 1 0 (.dharra 0) = .musaddaq := by
  decide

/-- **حدُّ القرار:** ذرّةٌ معلومةٌ منفيّةٌ معًا «مصدَّقة» هنا، و`Nizam.Baqi.natija` يسمّيها تعارضًا. -/
theorem taarud_khafi : qarar 1 1 (.dharra 0) = .musaddaq ∧ natija 1 1 (.dharra 0) = .taarud 1 := by decide

/-- في الصيغة ذرّةٌ معلومةٌ منفيّة (من `Nizam.Baqi.natija`). -/
def mutaarid (K D : Nat) (f : Sigha) : Bool :=
  match natija K D f with
  | .taarud _ => true
  | .hukm _ => false

/-! ## ٢. التغطيةُ عدّ -/

def huwaMusaddaq : Qarar → Bool | .musaddaq => true | _ => false
def huwaMuallaq : Qarar → Bool | .muallaq _ => true | _ => false
def huwaMumtani : Qarar → Bool | .mumtani => true | _ => false

/-- عددُ الوقائع التي قرارُها على الصفة. -/
def adadQ (p : Qarar → Bool) (K D : Nat) (ws : List Sigha) : Nat := (ws.filter fun f => p (qarar K D f)).length

private theorem adadQ_cons (p : Qarar → Bool) (K D : Nat) (f : Sigha) (r : List Sigha) :
    adadQ p K D (f :: r) = (if p (qarar K D f) then 1 else 0) + adadQ p K D r := by
  unfold adadQ
  rw [List.filter_cons]
  split <;> simp <;> omega

/-- **القسمةُ تامّة:** المصدَّقُ والمعلَّقُ والممتنعُ مجموعُها الكلّ. -/
theorem taqsim (K D : Nat) (ws : List Sigha) :
    adadQ huwaMusaddaq K D ws + adadQ huwaMuallaq K D ws + adadQ huwaMumtani K D ws = ws.length := by
  induction ws with
  | nil => rfl
  | cons f r ih =>
    rw [adadQ_cons, adadQ_cons, adadQ_cons, List.length_cons, ← ih]
    cases qarar K D f <;> simp [huwaMusaddaq, huwaMuallaq, huwaMumtani] <;> omega

/-- **التغطيةُ التامّة** ⟺ كلُّ واقعةٍ مصدَّقة (فلا ذيل). -/
theorem taghtiya_tamma_iff (K D : Nat) (ws : List Sigha) :
    adadQ huwaMusaddaq K D ws = ws.length ↔ ∀ f ∈ ws, qarar K D f = .musaddaq := by
  unfold adadQ
  rw [List.length_filter_eq_length_iff]
  constructor
  · intro h f hf
    have := h f hf
    cases hq : qarar K D f <;> simp [hq, huwaMusaddaq] at this ⊢
  · intro h f hf
    simp [h f hf, huwaMusaddaq]

/-! ## ٣. الاستقلال -/

open NTP NTP.Silsila NTP.SilsilaMaajim

/-- **شرطُ المرفق بحرفه لا يستوفيه إلّا الفراغ:** الشاهدُ يلتقي بنفسه. -/
theorem shart_harfi_farigh (m : Shajara) (k : Nat) (ws : List Nat)
    (h : ∀ a ∈ ws, ∀ b ∈ ws, istiqlal m k a b = .mustaqill) : ws = [] := by
  cases ws with
  | nil => rfl
  | cons a r =>
    have := h a (by simp) a (by simp)
    rw [nafsuhu_ghayr] at this
    cases this

/-- شهودُ المعاجم الأربعة المختومة. -/
def shuhudArbaa : List Shahid := [⟨mukhassas, "mukhassas"⟩, ⟨lisan, "lisan"⟩, ⟨maqayis, "maqayis"⟩, ⟨taj, "taj"⟩]

/-- **التوقيعُ ليس استقلالًا:** أربعةُ موقِّعين متمايزين في السجلّ، وشاهدٌ واحدٌ على الشجرة. -/
theorem tawqi_laysa_istiqlal :
    adad shuhudArbaa = 4 ∧ adadS shajara waqud (shuhudArbaa.map (·.masdar)) = 1 := by decide

/-- **علمُ الاستقلال لا يُرفع اليوم** على المعاجم الأربعة، عند كلّ عتبةٍ من اثنين فأكثر. -/
theorem alam_istiqlal_la_yurfa (K : Nat) (hK : 2 ≤ K) : yuqbalS K shajara waqud shuhudArbaa = false := by
  have h := tawqi_laysa_istiqlal.2
  simp only [yuqbalS, h]
  have : ¬ K ≤ 1 := by omega
  simp [this]

/-! ## ٤. سلسلةُ اللقطات -/

/-- رأسُ السلسلة: بصمةُ كلّ لقطةٍ من بصمة ما قبلها ومحتواها (الأحدثُ أوّلًا)، وبصمةُ الفراغ صفر. -/
def ras (H : Nat → Nat → Nat) : List Nat → Nat
  | [] => 0
  | c :: r => H (ras H r) c

/-- **الرأسُ يعيّن السلسلة** بفرض تباين البصمة وأنّها لا تُخرج صفرًا. -/
theorem silsila_tuayyin (H : Nat → Nat → Nat)
    (hInj : ∀ a b a' b', H a b = H a' b' → a = a' ∧ b = b') (hNZ : ∀ a b, H a b ≠ 0) :
    ∀ l l' : List Nat, ras H l = ras H l' → l = l'
  | [], [], _ => rfl
  | [], c :: r, h => absurd h.symm (hNZ _ _)
  | c :: r, [], h => absurd h (hNZ _ _)
  | c :: r, c' :: r', h => by
    obtain ⟨h1, h2⟩ := hInj _ _ _ _ h
    rw [h2, silsila_tuayyin H hInj hNZ r r' h1]

/-- **وبلا الفرض لا:** بصمةٌ ثابتةٌ تجمع سلسلتين مختلفتين على رأسٍ واحد. -/
theorem bila_fard_la_tuayyin : ∃ H : Nat → Nat → Nat, ras H [1] = ras H [2] ∧ ([1] : List Nat) ≠ [2] :=
  ⟨fun _ _ => 7, rfl, by decide⟩

/-! ## ٥. الوقف -/

open Dal.WaqfSibawayhi in
/-- **ستُّ ظواهر** من سبع المرفق (التنوين، التاء المربوطة، المنقوص، الإشمام، الروم، التضعيف) لكلٍّ مدخلٌ يحكم فيه `hukm` في الكلام. -/
theorem waqf_sitt :
    ([⟨.sahih, true, true, .nasb, .alif⟩, ⟨.haTaanith, false, true, .raf, .ha⟩, ⟨.yaBaadKasra, true, true, .raf, .hadhfYa⟩,
      ⟨.sahih, false, true, .raf, .ishmam⟩, ⟨.sahih, false, true, .raf, .rawm⟩, ⟨.sahih, false, true, .raf, .tadif⟩] : List Kalima).all
      (fun k => (hukm k).kalam != .laHukm) = true := by decide

/-! ## ٦. لا علمَ قبل مورِّده -/

/-- الأعلامُ الثلاثة المتراكبة بترتيب المرفق (والوقفُ قطاعٌ داخل الثاني). -/
structure Alam where
  istiqlal : Bool
  alam : Bool
  tasdiq : Bool
  deriving DecidableEq, Repr

/-- الترتيب: لا عالَمَ بلا استقلال، ولا تصديقَ بلا عالَم. -/
def murattab (a : Alam) : Prop := (a.alam = true → a.istiqlal = true) ∧ (a.tasdiq = true → a.alam = true)

theorem la_alam_bila_muwarrid (a : Alam) (h : murattab a) (hi : a.istiqlal = false) : a.alam = false ∧ a.tasdiq = false := by
  obtain ⟨h1, h2⟩ := h
  cases ha : a.alam <;> cases ht : a.tasdiq <;> simp_all

/-! ## ٧. قانونُ التعميق: ما يتغيّر في القرار حين يُضاف شاهد

المرفقُ الثاني (المالك 2027-01-01، 23:22: «طبق البرهان بعد فهمه وتحليل البرهان وتطويره»، على نصٍّ ملصقٍ عنوانُه «خطة تدريبٍ مبنية على
خوارزمية التحويل إلى فراكتال») يجعل نجاحَ التدريب «عددُ بتاتٍ انتقلت من مجهول إلى معلن» وبوّابتَه «الذيل يتقلّص دفعةً بعد دفعة» و«read + gap = total».
وهذا ما يُبرهَن منه على `qarar`: إضافةُ معلومٍ `S` لا يمسّ المنفيَّ لا تُسقط مصدَّقًا، ولا تُنشئ ممتنعًا ولا ترفعه، فلا ينقص المصدَّق ولا يزيد
المعلَّق. ولا يُبرهَن هنا شيءٌ عن شبكةٍ ولا عن أوزانها. -/

/-- **المصدَّقُ لا يسقط بالزيادة.** -/
theorem musaddaq_yabqa (K D S : Nat) (f : Sigha) (h : qarar K D f = .musaddaq) : qarar (K ||| S) D f = .musaddaq := by
  rw [musaddaq_iff] at h ⊢
  exact qima_ratiba _ _ (fun i hi => by simp [Nat.testBit_or, hi]) f h

/-- **الممتنعُ لا يُنشأ ولا يُرفع** بمعلومٍ لا يمسّ المنفيّ. -/
theorem mumtani_thabit (K D S : Nat) (f : Sigha) (hS : S &&& D = 0) :
    qarar (K ||| S) D f = .mumtani ↔ qarar K D f = .mumtani := by
  rw [mumtani_iff, mumtani_iff]
  constructor
  · rintro h ⟨s, hs⟩
    exact h ⟨_, yukmil_qat hS hs⟩
  · rintro h ⟨s, hs⟩
    exact h ⟨_, (yukmil_zid hS s).1 hs⟩

private theorem adad_le (p : Qarar → Bool) (K K' D : Nat) (ws : List Sigha)
    (h : ∀ f, p (qarar K D f) = true → p (qarar K' D f) = true) : adadQ p K D ws ≤ adadQ p K' D ws := by
  induction ws with
  | nil => exact Nat.le_refl _
  | cons f r ih =>
    rw [adadQ_cons, adadQ_cons]
    have := h f
    cases h1 : p (qarar K D f) <;> cases h2 : p (qarar K' D f) <;> simp_all <;> omega

/-- **التغطيةُ لا تنقص بالزيادة.** -/
theorem taghtiya_la_tanqus (K D S : Nat) (ws : List Sigha) :
    adadQ huwaMusaddaq K D ws ≤ adadQ huwaMusaddaq (K ||| S) D ws :=
  adad_le _ _ _ _ _ fun f h => by
    have : qarar K D f = .musaddaq := by cases hq : qarar K D f <;> simp [hq, huwaMusaddaq] at h ⊢
    simp [musaddaq_yabqa K D S f this, huwaMusaddaq]

/-- **عددُ الممتنع ثابت** بمعلومٍ لا يمسّ المنفيّ. -/
theorem mumtani_adad_thabit (K D S : Nat) (ws : List Sigha) (hS : S &&& D = 0) :
    adadQ huwaMumtani (K ||| S) D ws = adadQ huwaMumtani K D ws := by
  have hm : ∀ K' f, huwaMumtani (qarar K' D f) = true ↔ qarar K' D f = .mumtani := fun K' f => by
    cases hq : qarar K' D f <;> simp [huwaMumtani]
  apply Nat.le_antisymm
  · exact adad_le _ _ _ _ _ fun f h => (hm _ _).2 ((mumtani_thabit K D S f hS).1 ((hm _ _).1 h))
  · exact adad_le _ _ _ _ _ fun f h => (hm _ _).2 ((mumtani_thabit K D S f hS).2 ((hm _ _).1 h))

/-- **الذيلُ لا يزيد:** المعلَّقُ بعد الزيادة لا يزيد على ما كان. -/
theorem dhayl_la_yazid (K D S : Nat) (ws : List Sigha) (hS : S &&& D = 0) :
    adadQ huwaMuallaq (K ||| S) D ws ≤ adadQ huwaMuallaq K D ws := by
  have a := taqsim K D ws
  have b := taqsim (K ||| S) D ws
  have c := taghtiya_la_tanqus K D S ws
  have d := mumtani_adad_thabit K D S ws hS
  omega

/-- **من اتّبع بطاقةً صُدِّق:** إضافةُ بطاقةٍ كلِّها تجعل المعلَّقَ مصدَّقًا. -/
theorem bitaqa_tusaddiq (K D : Nat) (f : Sigha) (l : List Nat) (x : Nat) (h : qarar K D f = .muallaq l) (hx : x ∈ l) :
    qarar (K ||| x) D f = .musaddaq := by
  rw [musaddaq_iff]
  exact ((muallaq_bitaqat K D f l h).2.2.1 x hx).2.1.2

/-- **وبالمنفيّ يزيد الذيلُ أو الممتنع** (على الشاهد): الشرطُ `S &&& D = 0` لازم — معلومٌ يمسّ المنفيَّ يرفع ممتنعًا إلى مصدَّق. -/
theorem shart_manfi_lazim : qarar 0 1 (.dharra 0) = .mumtani ∧ qarar (0 ||| 1) 1 (.dharra 0) = .musaddaq := by decide

end IktimalLuqta
end Nizam
