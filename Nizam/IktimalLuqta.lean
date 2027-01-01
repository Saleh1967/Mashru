import Nizam.Naqis
import Madlul.NTP.SilsilaMaajim
import Dal.WaqfSibawayhi

/-!
# الاكتمالُ عند لقطة: نقدُ هيكل «الالتزامات الأربعة» وما يُبرهَن منه في Mashru

**الطلب.** المالك في الجلسة (2027-01-01، 22:33 بتوقيت عمّان): «Ntp حلل واستنتج وقارن وابني وفق البرهان»، ومعه مرفقٌ نصّيٌّ يبدأ «نعم،
أُنفّذها. ها هو الهيكل الكامل» (جوابُ مساعدٍ آخر ألصقه، فلا يُنسب إليه لفظًا): هيكلُ Lean باسم `Binaa.Completeness` فيه أربعةُ أعلام
(`independent_reference_complete`، `arabic_open_world_complete`، `complete_certification`، `waqf_qiraat_complete`) ومبرهنةٌ `completeness_at`
بلا برهان، وجدولُ توزيعٍ من سبعة بنود. والمقابلةُ والتصميمُ قرارُ البنّاء، والتفصيلُ في `hawkama/مقابلة_الاكتمال.md`.

**ما لم يُقرأ.** أسماءُ المرفق `no_self_adoption` و`judge_sadd_requires` و`sand_requires_sadr` و«C99» لا توجد في Mashru ولا في
`sonaiso/nabt` (بحثٌ بالأداة في الفرعين الرئيسين، 2027-01-01)؛ ووثيقةُ nabt `docs/KIMI_C1_C107_FDE_INTAKE_AR.md` تقول إنّ حزمة C1–C107
«لا تُنقل إلى Git». فلا يُبنى هنا على شيءٍ منها، ولا يُقال فيها شيء.

**ما يُبرهَن هنا** (بلا `sorry` ولا مسلّمةٍ جديدة):

١. **القرارُ ثلاثيٌّ لا ثنائيّ** (`qarar` على `Nizam.Baqi.baqi`): مصدَّق، أو معلَّقٌ ببطاقاتٍ هي الإصلاحاتُ الدنيا، أو ممتنع. المرفقُ يقول
   «مرخَّص، أو معلَّق ببطاقة، ولا ثالث»؛ والثالثُ موجود (`thalith_mawjud`): ما لا إكمالَ له بلا منفيٍّ لا بطاقةَ تُغلقه.
   `musaddaq_iff`، `mumtani_iff`، `muallaq_bitaqat` (كلُّ بطاقةٍ إكمالٌ أدنى غيرُ خالٍ، وكلُّ إكمالٍ يحوي بطاقة)، `thulathiyya`،
   و`la_baqiya_khafiyya` (غيرُ المصدَّق الذي له إكمالٌ له بطاقة: هذا ما يصحّ من `hiddenResidual → False`).
٢. **التغطيةُ عدٌّ لا طرح** (`taqsim`): المصدَّقُ والمعلَّقُ والممتنعُ مجموعُها الكلّ؛ و`taghtiya_tamma_iff`. وصيغةُ المرفق
   `coverage = 1 - tail.length` تطرح عددًا من نسبة.
٣. **الاستقلال** على شجرة النقل (`NTP.Silsila`): شرطُ المرفق `∀ w₁ w₂ ∈ witnesses, CommonSource … → False` بحرفه لا يستوفيه إلّا
   الفراغ (`shart_harfi_farigh`: الشاهدُ يلتقي بنفسه)؛ والمفاتيحُ المتمايزةُ (عدُّ السجلّ) ليست استقلالًا (`tawqi_laysa_istiqlal`)؛
   وعلمُ الاستقلال **لا يُرفع اليوم** على المعاجم الأربعة المختومة عند أيّ عتبةٍ من اثنين فأكثر (`alam_istiqlal_la_yurfa`).
٤. **سلسلةُ اللقطات**: رأسُ السلسلة يعيّن محتواها **بفرض** أنّ دالّةَ البصمة متباينةٌ ولا تُخرج بصمةَ الفراغ (`silsila_tuayyin`)، وبلا الفرض
   لا (`bila_fard_la_tuayyin`). فـ`verifyChain` في المرفق «برهان عدم العبث» بقدر ذلك الفرض، وهو خارجَ Lean.
٥. **الوقف**: ستٌّ من ظواهر المرفق السبع لها حكمٌ في `Dal.WaqfSibawayhi.hukm` (`waqf_sitt`، على الشاهد)؛ و«القراءات» لا حكمَ لها في
   المستودع (بحثٌ بالأداة في ملفّات Lean عن «القراءات السبع» و«القرّاء»: ثلاثةُ تعليقاتٍ بلا تعريف)، فعلمُها لا يُرفع.
٦. **لا علمَ قبل مورِّده** (`la_alam_bila_muwarrid`): بترتيب المرفق، سقوطُ علم الاستقلال يُسقط علمَي العالَم والتصديق.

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

end IktimalLuqta
end Nizam
