import Nizam.IdaaShawahid
import Nizam.Silsila

/-!
# الثنائيُّ الواحد: حكمُ الترخيص وما يودِعه محسوبان من الثنائيّ نفسِه

**الطلب.** بوّابةُ الهدف h4 في `hawkama/sijill_hadaf.json`. قولُ المالك (2026-12-28 19:12، `hawkama/المعرفة_المحسوبة_المرخصة.md` س5): «… وبحيث يكون كل binary قابل للتفسير والتوليد
والحساب في نطاق البرهان»، وأمرُه (2026-12-31 01:31): «جعل كل باينري يحول الى معرفة محسوبة»، وتفويضُه (02:02) أن يُنفَّذ بلا سؤال. والتصميمُ قرارُ البنّاء.

**ما كان.** نصفان بترميزين: كتابةُ الخلايا بسبع خاناتٍ (`Nizam/MarifaMahsuba.lean`، `Nizam/TaghyirBurhan.lean`) لها حكمُ الترخيص، وإيداعُها في المعرفة يُحسب من تعيينٍ `wadaa` يُعطى
لا من حروف الجملة؛ وبايتاتُ UTF-8 بثمانٍ (`Nizam/IdaaTaghyir.lean`) إيداعُها محسوبٌ من محارف الجملة (`idaa`) ولا حكمَ ترخيصٍ عليها. والعائقُ المبرهن (`khalaya_la_takfi`): الخلايا
وحدها لا تكفي للإيداع، فلا يُصاغ الإيداعُ دالّةً في الجملة المرخَّصة.

**المسلك (أ)** (قراءةُ البنّاء): الثنائيُّ بايتاتُ UTF-8، ومنها النصُّ (`nassMin`)، ومن النصّ شيئان بدالّتين مستقلّتين:
- **الحكم:** سلسلةُ خلايا النصّ (كلماتُه كما يسلّمها القارئ `Silsila.kalimatDal`، مركّبةً في الوصل `Dal.rakkib`)، ثمّ حكمُ `fassir` عليها مكتوبةً بسبع خانات: مقبولٌ بجملته، أو ناقص،
  أو مردود. وما لا يصير سلسلةً يُحكم فيه بسببٍ مسمّى `SababKhalaya` (كلمةٌ لم يقرأها القارئ؛ أو إخلالُ التركيب بلا موتٍ للسلسلة: كلمةٌ آخرُها ساكنان قبل أخرى، وهمزةُ وصلٍ لا إصلاحَ لها، وفراغ).
  والتركيبُ الذي يميت السلسلةَ (`Dal.Khalal.mayyita`) سلسلتُه تدخل `fassir` فتُردّ فيه.
- **الإيداع:** `idaa` من المحارف (`Nizam/IdaaNass.lean`)، وإيداعُ المقبول وحده في المعرفة (`waqiaWahid`): كما في `Nizam/TaghyirBurhan.lean` «لا شيءَ من ناقصٍ ولا مردود». وهذا التقييدُ
  بالترخيص تعيينُ البنّاء، وغيرُ المقيَّد باقٍ كما كان (`waqiaThunai`)، و`waqiaWahid_sub` تجعل المقيَّدَ جزءًا منه.

**المبرهن** (لكلّ ثنائيّ، وكلّ قاعدةٍ وأصول):
- `tafsir_thunai`، `tafsir_laNass`، `tafsir_wahid`: التفسيرُ دالّةٌ تامّةٌ في الثنائيّ؛ بتّاتُ نصٍّ واحدٍ يخرج منها حكمُه وإيداعُه، أو لا نصَّ.
- `hukmNass_maqbul`: المقبولُ جملتُه مرخَّصةٌ بالقانون وهذه كتابتُها (`fassir_maqbul` على سلسلة النصّ).
- `waqiaWahid_murakhkhas`، `waqiaWahid_ghayr`، `waqiaWahid_laNass`، `waqiaWahid_sub`، `waqiaWahid_la_taghyir`: إيداعُ المقبول `usul`، ولا شيءَ من غيره، ولا تغييرَ بما ليس مقبولًا.
- `hukm_la_yakfi` و`idaa_la_yakfi`: **لا أحدُهما دالّةٌ في الآخر** (على شاهدَين مختلفَين، ونقلٍ بمبرهنة): فالحكمُ والإيداعُ مركّبان لازمان من الثنائيّ نفسِه، لا يُغني أحدُهما عن الآخر.
- `burhan_wahid : BurhanWahid` يجمعها.

**حدُّه.** (١) الثنائيُّ هنا بايتاتُ UTF-8؛ وكتابةُ الخلايا بسبع خاناتٍ (h1، h2) ترميزٌ آخر لا يُدمج معه: ثنائيٌّ يصحّ في الترميزين له قراءتان، ولا ترجيحَ بينهما. (٢) ما ليس بتّاتِ نصٍّ
وما لا يُقرأ خلايا لا حكمَ له (سببٌ مسمّى) ولا يودِع، وليس ذلك «ممتنعًا لغويًّا». (٣) لا يخرج `naqis` من النصّ على شاهدٍ مفحوص: التركيبُ يردّ ما تموت به السلسلةُ ويُخلّ بما لا يوصل، فبقي
`fassir` ثلاثيَّ الحكم والمنفذُ إلى `naqis` مفتوحًا لا مشهود. (٤) وحدُّ `idaa` وقراءةِ القارئ كما في رأسَي ملفَّيهما: اللفظُ من حيث هو، لا معنًى ولا صدقُ خبر. (٥) ولا بناءَ لـ«التوليد» على هذا
الترميز: توليدُ ثنائيٍّ من عدد في `wallid` يخصّ كتابةَ الخلايا.

**التعيينات (البنّاء):** المسلكُ (أ)؛ تقييدُ الإيداع بالمقبول؛ إدخالُ `mayyita` إلى `fassir` وإخراجُ ما سواه من الخلل بسببٍ مسمّى.

المبرهنات 16 بالمعيار الموحَّد: 11 لكلّ، و5 على الشاهد: `shawahid_hukm` و`shawahid_tafsir` و`shawahid_idaa` بـ`decide +kernel`، و`hukm_la_yakfi` و`idaa_la_yakfi` بـ`decide +kernel` على
شاهدَين ثمّ نقلٍ بمبرهنة (كـ`khalaya_la_takfi`: خارجَ حرف المعيار).
-/

namespace Nizam.ThunaiWahid

set_option autoImplicit false

open _root_.Qaida Nizam.TaghyirMarifi Nizam.TaghyirBurhan Nizam.IdaaTaghyir Nizam.MarifaMahsuba Nizam.AlaBitat

/-! ## ١. من النصّ إلى خلاياه -/

/-- لماذا لا يصير النصُّ سلسلةَ خلايا يحكم عليها القانون. -/
inductive SababKhalaya
  /-- كلمةٌ منه لم يقرأها القارئ. -/
  | ghayrMaqrua
  /-- أخلّ التركيبُ في الوصل بغير موتِ السلسلة: كلمةٌ لا توصل، أو همزةُ وصلٍ لا إصلاحَ لها، أو فراغ. -/
  | khalalTarkib (k : Dal.Khalal)
  deriving DecidableEq, Repr

/-- **سلسلةُ خلايا النصّ:** كلماتُه كما يسلّمها القارئُ إلى الإطار، مركّبةً في الوصل؛ وما ماتت به السلسلةُ تُعطى سلسلتُه ليردّها `fassir`. -/
def khalayaNass (t : List Char) : SababKhalaya ⊕ List Nat :=
  if Nizam.Silsila.kullMaqrua t then
    match Dal.rakkib (Nizam.Silsila.kalimatDal t) with
    | ⟨cs, _, none⟩ => .inr cs
    | ⟨cs, _, some (.mayyita _)⟩ => .inr cs
    | ⟨_, _, some k⟩ => .inl (.khalalTarkib k)
  else .inl .ghayrMaqrua

/-- حكمُ النصّ بالقانون: سببٌ مسمّى لما لا يصير سلسلة، أو حكمُ `fassir` الثلاثيّ على كتابتها. -/
inductive HukmNass
  | laKhalaya (s : SababKhalaya)
  | hukm (n : MarifaMahsuba.Natija)
  deriving DecidableEq, Repr

def hukmNass (t : List Char) : HukmNass :=
  match khalayaNass t with
  | .inl s => .laKhalaya s
  | .inr cs => .hukm (fassir (kataba cs))

/-- **المقبولُ جملتُه مرخَّصةٌ وهذه كتابتُها:** `fassir_maqbul` على سلسلة النصّ. -/
theorem hukmNass_maqbul {t : List Char} {S : Jumla} :
    hukmNass t = .hukm (.maqbul S) ↔ ∃ cs, khalayaNass t = .inr cs ∧ Rukhsa S ∧ katabaJ S = kataba cs := by
  unfold hukmNass
  cases e : khalayaNass t with
  | inl s => simp
  | inr cs =>
    simp only [HukmNass.hukm.injEq, fassir_maqbul, Sum.inr.injEq]
    exact ⟨fun h => ⟨cs, rfl, h⟩, fun ⟨c, hc, h⟩ => hc ▸ h⟩

/-! ## ٢. تفسيرُ الثنائيّ: نصُّه وحكمُه وإيداعُه -/

/-- ما يخرج من ثنائيٍّ واحد: لا نصَّ، أو نصُّه وحكمُه بالقانون وما تودِعه جملتُه. -/
inductive Tafsir
  | laNass
  | nass (t : List Char) (hukm : HukmNass) (idaa : IdaaNass.Hukm)
  deriving DecidableEq, Repr

/-- **تفسيرُ الثنائيّ:** دالّةٌ تامّةٌ فيه وحده. -/
def tafsir (bs : List Bool) : Tafsir :=
  match nassMin bs with
  | none => .laNass
  | some t => .nass t (hukmNass t) (IdaaNass.idaa t)

/-- بتّاتُ نصٍّ تُفسَّر بحكم نصّها وإيداعه. -/
theorem tafsir_thunai (t : List Char) : tafsir (thunai t) = .nass t (hukmNass t) (IdaaNass.idaa t) := by
  have e : nassMin (thunai t) = some t := nassMin_iff.2 rfl
  simp only [tafsir, e]

/-- **ولا نصَّ إذا وفقط إذا لم يكن الثنائيُّ بتّاتِ نصٍّ.** -/
theorem tafsir_laNass {bs : List Bool} : tafsir bs = .laNass ↔ ¬ ∃ t, thunai t = bs := by
  constructor
  · rintro h ⟨t, ht⟩
    have e : nassMin bs = some t := nassMin_iff.2 ht
    simp only [tafsir, e] at h
    cases h
  · intro h
    have e : nassMin bs = none := by
      cases e : nassMin bs with
      | none => rfl
      | some t => exact absurd ⟨t, nassMin_iff.1 e⟩ h
    simp only [tafsir, e]

/-- **والنصُّ واحدٌ، وما معه حكمُه وإيداعُه.** -/
theorem tafsir_wahid {bs : List Bool} {t : List Char} {k : HukmNass} {d : IdaaNass.Hukm} (h : tafsir bs = .nass t k d) :
    thunai t = bs ∧ (∀ t', thunai t' = bs → t' = t) ∧ k = hukmNass t ∧ d = IdaaNass.idaa t := by
  have e : nassMin bs = some t := by
    cases e : nassMin bs with
    | none => simp only [tafsir, e] at h; cases h
    | some t0 =>
      simp only [tafsir, e, Tafsir.nass.injEq] at h
      rw [h.1]
  refine ⟨nassMin_iff.1 e, fun t' ht' => ?_, ?_, ?_⟩
  · rw [nassMin_iff.2 ht'] at e
    exact Option.some.inj e
  · simp only [tafsir, e, Tafsir.nass.injEq] at h
    exact h.2.1.symm
  · simp only [tafsir, e, Tafsir.nass.injEq] at h
    exact h.2.2.symm

/-! ## ٣. الإيداعُ المرخَّص: إيداعُ المقبول وحده -/

variable {T K : Type}

/-- **ما يودِعه الثنائيُّ باسمه:** ما تودِعه جملةُ نصِّه إن كان المقبولَ بالقانون، ولا شيءَ سواه. -/
def waqiaWahid (h : Ism) (bs : List Bool) : List (Q T K) :=
  match tafsir bs with
  | .nass t (.hukm (.maqbul _)) _ => usul h t
  | _ => []

/-- ما في الإيداع المرخَّص من نصٍّ مقبولٍ بعينه. -/
theorem mem_waqiaWahid {h : Ism} {bs : List Bool} {p : Q T K} (hp : p ∈ waqiaWahid h bs) :
    ∃ t S, thunai t = bs ∧ hukmNass t = .hukm (.maqbul S) ∧ p ∈ usul h t := by
  unfold waqiaWahid at hp
  split at hp
  · rename_i t S d e
    obtain ⟨h1, _, h3, _⟩ := tafsir_wahid e
    exact ⟨t, S, h1, h3.symm, hp⟩
  · cases hp

/-- **المقبولُ يودِع ما تودِعه جملتُه.** -/
theorem waqiaWahid_murakhkhas (h : Ism) {t : List Char} {S : Jumla} (hm : hukmNass t = .hukm (.maqbul S)) :
    waqiaWahid (T := T) (K := K) h (thunai t) = usul h t := by
  simp only [waqiaWahid, tafsir_thunai, hm]

/-- **وما ليس المقبولَ لا يودِع شيئًا.** -/
theorem waqiaWahid_ghayr (h : Ism) {t : List Char} (hm : ∀ S, hukmNass t ≠ .hukm (.maqbul S)) :
    waqiaWahid (T := T) (K := K) h (thunai t) = [] := by
  simp only [waqiaWahid, tafsir_thunai]
  generalize e : hukmNass t = k at hm
  match k, hm with
  | .laKhalaya _, _ => rfl
  | .hukm (.maqbul S), hm => exact absurd rfl (hm S)
  | .hukm (.naqis _), _ => rfl
  | .hukm (.mardud _ _), _ => rfl

/-- **وما ليس بتّاتِ نصٍّ لا يودِع.** -/
theorem waqiaWahid_laNass (h : Ism) {bs : List Bool} (hb : ¬ ∃ t, thunai t = bs) :
    waqiaWahid (T := T) (K := K) h bs = [] := by
  simp only [waqiaWahid, tafsir_laNass.2 hb]

/-- **والمرخَّصُ جزءٌ مما يودِعه الثنائيُّ بلا ترخيص** (`waqiaThunai`، `Nizam/IdaaTaghyir.lean`). -/
theorem waqiaWahid_sub {h : Ism} {bs : List Bool} {p : Q T K} (hp : p ∈ waqiaWahid h bs) : p ∈ waqiaThunai h bs := by
  obtain ⟨t, _, ht, _, hq⟩ := mem_waqiaWahid hp
  subst ht
  rw [waqiaThunai_nass]
  exact hq

/-- **ولا يغيّر الحالَ ثنائيٌّ ليس مقبولًا، في كلّ قاعدةٍ وكلّ أصول.** -/
theorem waqiaWahid_la_taghyir (q : Qaida (Q T K)) (A : Q T K → Prop) (h : Ism) {bs : List Bool}
    (hb : ¬ ∃ t S, thunai t = bs ∧ hukmNass t = .hukm (.maqbul S)) (p : Q T K) :
    ¬ taghyir q A (· ∈ waqiaWahid h bs) p :=
  (la_taghyir_iff q A _).2 (fun w hw => by
    obtain ⟨t, S, h1, h2, _⟩ := mem_waqiaWahid hw
    exact absurd ⟨t, S, h1, h2⟩ hb) p

/-! ## ٤. لا أحدُهما يغني عن الآخر -/

/-- **الحكمُ وحده لا يكفي للإيداع:** جملتان بحكمٍ واحدٍ وإيداعَين (شاهدُ `shahid_kitaba`: التنوينُ يسقط من الخلايا). -/
theorem hukm_la_yakfi : ¬ ∃ f : HukmNass → IdaaNass.Hukm, ∀ t, IdaaNass.idaa t = f (hukmNass t) := by
  rintro ⟨f, hf⟩
  have e : hukmNass "كَتَبَ زَيْدٌ".toList = hukmNass "كَتَبَ زَيْدُنْ".toList := by decide +kernel
  exact shahid_kitaba.2 (by rw [hf, hf, e])

/-- **والإيداعُ وحده لا يكفي للحكم:** «زَيْدٌ» مقبولةٌ بالقانون و«كَتَبَ بْ» تُميت السلسلة، وكلتاهما «لا حكم» في الإيداع. -/
theorem idaa_la_yakfi : ¬ ∃ f : IdaaNass.Hukm → HukmNass, ∀ t, hukmNass t = f (IdaaNass.idaa t) := by
  rintro ⟨f, hf⟩
  have e : IdaaNass.idaa "زَيْدٌ".toList = IdaaNass.idaa "كَتَبَ بْ".toList := by decide +kernel
  have n : hukmNass "زَيْدٌ".toList ≠ hukmNass "كَتَبَ بْ".toList := by decide +kernel
  exact n (by rw [hf, hf, e])

/-! ## ٥. البرهان -/

/-- **الثنائيُّ الواحد:** من الثنائيّ نفسِه تُحسب كلُّها، لكلّ ثنائيٍّ وكلّ قاعدةٍ وأصول. -/
structure BurhanWahid : Prop where
  /-- ١. لكلّ ثنائيٍّ تفسيرٌ واحد: لا نصَّ، أو نصٌّ واحدٌ يُحكم عليه ويُحسب إيداعُه. -/
  tafsir : ∀ bs : List Bool, (tafsir bs = .laNass ∧ ¬ ∃ t, thunai t = bs) ∨
    ∃ t, thunai t = bs ∧ (∀ t', thunai t' = bs → t' = t) ∧ tafsir bs = .nass t (hukmNass t) (IdaaNass.idaa t)
  /-- ٢. وحكمُ النصّ هو `fassir` على كتابة سلسلته: المقبولُ جملتُه مرخَّصةٌ وهذه كتابتُها. -/
  hukm : ∀ (t : List Char) (S : Jumla), hukmNass t = .hukm (.maqbul S) ↔
    ∃ cs, khalayaNass t = .inr cs ∧ Rukhsa S ∧ katabaJ S = kataba cs
  /-- ٣. والمقبولُ يودِع ما تودِعه جملتُه، وغيرُه لا يودِع، وما يودِعه جزءٌ مما يودِعه الثنائيُّ بلا ترخيص. -/
  idaa : ∀ {T K : Type} (h : Ism) (t : List Char), (∀ S, hukmNass t = .hukm (.maqbul S) → waqiaWahid (T := T) (K := K) h (thunai t) = usul h t) ∧
    ((∀ S, hukmNass t ≠ .hukm (.maqbul S)) → waqiaWahid (T := T) (K := K) h (thunai t) = []) ∧
    ∀ bs p, p ∈ (waqiaWahid h bs : List (Q T K)) → p ∈ waqiaThunai h bs
  /-- ٤. وما ليس مقبولًا لا يغيّر شيئًا، في كلّ قاعدةٍ وكلّ أصول. -/
  la_taghyir : ∀ {T K : Type} (q : Qaida (Q T K)) (A : Q T K → Prop) (h : Ism) (bs : List Bool),
    (¬ ∃ t S, thunai t = bs ∧ hukmNass t = .hukm (.maqbul S)) → ∀ p, ¬ taghyir q A (· ∈ waqiaWahid h bs) p
  /-- ٥. ولا أحدُ المركّبَين دالّةٌ في الآخر. -/
  la_yughni : (¬ ∃ f : HukmNass → IdaaNass.Hukm, ∀ t, IdaaNass.idaa t = f (hukmNass t)) ∧
    ¬ ∃ f : IdaaNass.Hukm → HukmNass, ∀ t, hukmNass t = f (IdaaNass.idaa t)

/-- **البرهان.** -/
theorem burhan_wahid : BurhanWahid where
  tafsir bs := by
    cases e : tafsir bs with
    | laNass => exact .inl ⟨rfl, tafsir_laNass.1 e⟩
    | nass t k d =>
      obtain ⟨h1, h2, h3, h4⟩ := tafsir_wahid e
      exact .inr ⟨t, h1, h2, by rw [h3, h4]⟩
  hukm _ _ := hukmNass_maqbul
  idaa h t := ⟨fun _ hm => waqiaWahid_murakhkhas h hm, fun hm => waqiaWahid_ghayr h hm, fun _ _ hp => waqiaWahid_sub hp⟩
  la_taghyir q A h bs hb p := waqiaWahid_la_taghyir q A h hb p
  la_yughni := ⟨hukm_la_yakfi, idaa_la_yakfi⟩

/-! ## ٦. شواهد -/

/-- رمزُ الحكم: مقبولٌ (م) أو مردود (ر) أو ناقص (ن)، أو بلا خلايا (ل). -/
def ramz : HukmNass → Char
  | .hukm (.maqbul _) => 'م'
  | .hukm (.mardud _ _) => 'ر'
  | .hukm (.naqis _) => 'ن'
  | .laKhalaya _ => 'ل'

/-- رمزُ حكم التفسير وإيداعُه، أو لا نصّ. -/
def Tafsir.ramzan : Tafsir → Option (Char × IdaaNass.Hukm)
  | .laNass => none
  | .nass _ k d => some (ramz k, d)

/-- **أحكامُ نصوصٍ حقيقيّة:** «كَتَبَ زَيْدٌ» و«لَمْ يَكْتُبْ زَيْدٌ» و«هَلْ كَتَبَ زَيْدٌ» مقبولة؛ و«كَتَبَ بْ» تُميت السلسلةَ فتُردّ؛ و«كَتَبَ ٱ» لا يقرؤها القارئ؛
و«زَيْدْ كَتَبَ» كلمةٌ آخرُها ساكنان قبل أخرى لا توصل. -/
theorem shawahid_hukm :
    ramz (hukmNass "كَتَبَ زَيْدٌ".toList) = 'م' ∧ ramz (hukmNass "لَمْ يَكْتُبْ زَيْدٌ".toList) = 'م' ∧
    ramz (hukmNass "هَلْ كَتَبَ زَيْدٌ".toList) = 'م' ∧ ramz (hukmNass "كَتَبَ بْ".toList) = 'ر' ∧
    hukmNass "كَتَبَ ٱ".toList = .laKhalaya .ghayrMaqrua ∧ hukmNass "زَيْدْ كَتَبَ".toList = .laKhalaya (.khalalTarkib (.laTusal 1)) := by
  decide +kernel

/-- **ثنائيٌّ واحدٌ يخرج منه الحكمُ والإيداع:** بايتاتُ «كَتَبَ زَيْدٌ» حكمُها المقبولُ وإيداعُها الحدثُ ومن هو منه؛ وبايتاتُ «هَلْ كَتَبَ زَيْدٌ» مقبولةٌ بالقانون ولا تودِع (استفهام)؛
وبايتاتُ «زَيْدٌ» مقبولةٌ ولا حكمَ في إيداعها؛ وبتٌّ واحدٌ لا نصَّ له. -/
theorem shawahid_tafsir :
    (tafsir (thunai "كَتَبَ زَيْدٌ".toList)).ramzan = some ('م', IdaaNass.Hukm.yudi .muthbat .mada [.hadath 1, .minhu (.kalima 2)]) ∧
    (tafsir (thunai "هَلْ كَتَبَ زَيْدٌ".toList)).ramzan = some ('م', IdaaNass.Hukm.laYudi .istifham) ∧
    (tafsir (thunai "زَيْدٌ".toList)).ramzan = some ('م', IdaaNass.Hukm.laHukm) ∧
    tafsir [true] = .laNass := by
  decide +kernel

/-- **وفي المعرفة:** إيداعُ «كَتَبَ زَيْدٌ» بايتاتٍ هو إيداعُ جملته وهو غيرُ فارغ؛ وإيداعُ «هَلْ كَتَبَ زَيْدٌ» المقبولةِ بالقانون فارغٌ لأنّ جملتَه استفهام. -/
theorem shawahid_idaa (h : Ism) :
    (waqiaWahid (T := Empty) (K := String) h (thunai "كَتَبَ زَيْدٌ".toList) = usul h "كَتَبَ زَيْدٌ".toList ∧
      usul (T := Empty) (K := String) h "كَتَبَ زَيْدٌ".toList ≠ []) ∧
    waqiaWahid (T := Empty) (K := String) h (thunai "هَلْ كَتَبَ زَيْدٌ".toList) = [] := by
  have maqbul : ∀ t : List Char, ramz (hukmNass t) = 'م' → ∃ S, hukmNass t = .hukm (.maqbul S) := by
    intro t ht
    cases hh : hukmNass t with
    | laKhalaya _ => rw [hh] at ht; simp [ramz] at ht
    | hukm n => cases n with
      | maqbul S => exact ⟨S, rfl⟩
      | naqis _ => rw [hh] at ht; simp [ramz] at ht
      | mardud _ _ => rw [hh] at ht; simp [ramz] at ht
  obtain ⟨S, hS⟩ := maqbul _ shawahid_hukm.1
  obtain ⟨S', hS'⟩ := maqbul _ shawahid_hukm.2.2.1
  have e1 : IdaaNass.idaa "كَتَبَ زَيْدٌ".toList = .yudi .muthbat .mada [.hadath 1, .minhu (.kalima 2)] := by decide +kernel
  have e2 : IdaaNass.idaa "هَلْ كَتَبَ زَيْدٌ".toList = .laYudi .istifham := by decide +kernel
  have usul_eq : ∀ (t : List Char) (m : IdaaNass.Hukm), IdaaNass.idaa t = m →
      usul (T := Empty) (K := String) h t = usulHukm h m := fun t m e => by simp only [usul, e]
  refine ⟨⟨waqiaWahid_murakhkhas h hS, ?_⟩, ?_⟩
  · rw [usul_eq _ _ e1]
    simp [usulHukm, khawass]
  · rw [waqiaWahid_murakhkhas h hS', usul_eq _ _ e2]
    simp [usulHukm, khawass]

end Nizam.ThunaiWahid
