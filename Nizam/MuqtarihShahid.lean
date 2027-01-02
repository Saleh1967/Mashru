import Nizam.IktimalLuqta
import Nizam.Shahada
import Nizam.Muqtarih

/-!
# المقترِحُ لا يشهد: حقلُ المقترِح في الشاهد، والترتيبُ المعجميّ للسدّ، ومولِّدُ أزواج التفضيل

**الطلب.** رسالةُ المالك في الجلسة (2027-01-02، 08:27 بتوقيت عمّان؛ و08:26 في رأس `Nizam/TartibShahid.lean` في الطلب #184، وجعلُ تاريخه على هذه الرسالة قراءةُ البنّاء)،
وأوّلُها «هل أبني الثلاثة (حقلَ المقترِح في الشاهد، والترتيبَ المعجميّ للسدّ، ومولِّدَ أزواج التفضيل) في Mashru في main …».
وصدرُها سؤالُ البنّاء في جلسةٍ أخرى بقول ذلك الرأس: «وصدرُ رسالته سؤالُ البنّاء معدَّلًا»؛ ولا يحمله جوابُ البنّاء في هذه الجلسة (قُرئ بأداة المحادثة)؛
وآخرُ لفظ الصدر قبل «سنراجع»: خطّةُ #184 (`hawkama/خطة_التحديث_الشامل.md` فيه) تنقل لفظًا للمالك من «سنراجع» إلى «ينفذون التحديث الشامل»،
وتؤرّخ الرسالةَ 08:26 كذلك الرأس، ويقف نقلُها عند «الشامل» بلا «…»، وجعلُهما على هذه الرسالة قراءةُ البنّاء؛ ولا يُعلم في هذه الجلسة أيُّ لفظٍ قبل «سنراجع» هو آخرُه.
وقولُ المالك منها «انت تعيد بنا Mashru وفق هذا التعديل الدستوري»، وآخرُها «أوافق على الدمج والتصحيح».
وقراءةُ «هذا التعديل» مبدأَ §٣.3 من مرفق المالك في الجلسة نفسِها 07:22 (وهو جوابُ مساعدٍ آخر ألصقه)،
«النموذج لا يشهد لنفسِه، لا في المعنى ولا في التدريب»، قراءةُ البنّاء. والتصميمُ قرارُ البنّاء، وعدُّ القطعة بنيةً خارج الضابط المجمَّد قراءتُه تنتظر إمضاءَ المالك.

**ما يُبرهَن** (بلا `sorry` ولا مسلّمةٍ جديدة):

١. **حقلُ المقترِح في الشاهد** على عقد الشهادة (`Nizam.Shahada`): كلُّ مقدّمةٍ تحمل مقترِحَها (فحصُ النواة باسمه، أو مودَعٌ ببصمته، أو قولٌ، أو
   نموذج)، ولا يشهد إلّا فحصُ النواة باسمٍ غيرِ فارغ ومودَعٌ بصمتُه غيرُ فارغةٍ وهي في السجلّ المعطى (`yashhad`). وما اقترحه مَن لا يشهد يُمحى سندُه في الفاحص
   فحالُه «لم تُفحص» (`fiil_ghayrMafhus`)؛ فلا يرخّص الفاحصُ انتقالًا مقدّمةٌ فيه من غير شاهد (`murakhkhas_yashhad`)، ومقدّمةُ نموذجٍ واحدةٌ تمنع
   الترخيص أيًّا كان السجلّ (`namudhaj_la_yurakhkhis`)، ومقدّمةُ مدخلٍ كذلك تعلّق (`la_yashhad_madkhal_yuallaq`)؛ والحقلُ امتدادٌ محافظ حيث
   يشهد كلُّ مقترِح (`naqlaM_mahfuz`). والمعلومُ من الشواهد (`maalumMin`) دالّةٌ فيما يشهد منها وحدَه (`maalum_bi_shuhud`)، فما اقترحه مَن لا
   يشهد لا يزيده إذا أُلحق بالشواهد (`maalum_la_yatbau`)، ولا حيثما وُضع (`maalum_bi_shuhud`).
٢. **الترتيبُ المعجميّ للسدّ:** البطاقةُ (قناعُ إكمالٍ أدنى، `Nizam.Baqi.baqi`) تُرتَّب بعدد ذرّاتها ثمّ معجميًّا على ذرّاتها تصاعديًّا (`qabl`)،
   وهو ترتيبٌ كلّيٌّ متعدٍّ لا يتساوى فيه اثنان إلّا بالعين (`qabl_kulli`، `qabl_trans`، `qabl_antisymm`). والسدُّ المرتَّب (`tartibSadd`) بلا تكرار
   (`tartibSadd_farid`)، ولا يتبع ترتيبَ الكتابة ولا تكرارَها (`tartibSadd_mustaqill`)، وسدُّ الصيغة (`sadd`) دالّةٌ في معناها لا في كتابتها
   (`sadd_dalali`)، وكلُّ بطاقةٍ فيه إكمالٌ أدنى (`mem_sadd`)، وأوّلُه أقلُّ الإكمالات كلِّها ذرّاتٍ، دنيا كانت أو غيرَ دنيا (`sadd_awwal_aqall`).
   وممّا يجعله المرفقُ للدور B في `sadd_aqall` («ما ينقص، وما مواصفةُ الشاهد الذي يغلقه، وتقديرُ حجم الفجوة») المحسوبُ هنا البطاقةُ نفسُها (ما ينقص)
   وعددُ ذرّاتها (مفتاحُ `qabl`)؛ وجعلُ البطاقة مواصفةَ الشاهد الذي يغلقها، وعددِ ذرّاتها تقديرَ حجم الفجوة، قراءةُ البنّاء؛
   وأنّ ذلك لا يُطلب من نموذج رأيُه.
٣. **مولِّدُ أزواج التفضيل:** جوابُ النواة (`jawabNawat`) هو قرارُ `Nizam.IktimalLuqta.qarar` (`jawabNawat_musaddaq`، `jawabNawat_mumtani`) وبطاقاتُ المعلَّق مرتّبةً (`jawabNawat_qarar`)، دالّةٌ في
   معنى الصيغة (`jawabNawat_dalali`). والزوجُ لكلّ اقتراحٍ يخالف الجوابَ بعد ترتيب بطاقاته (`kanun`): مختارُه الجوابُ ومرفوضُه الاقتراح (`zawj_iff`)؛
   والمختارُ لا يتبع المقترِح (`mukhtar_mustaqill`)، وترتيبُ البطاقات وتكرارُها في الاقتراح لا يولّدان زوجًا (`tartib_la_yurfad`)، والجزمُ بلا سندٍ
   مرفوض ومختارُه التعليقُ ببطاقاته أو الامتناع (`jazm_bila_sanad`)، والمختارُ صادقٌ في كلّ حال (`mukhtar_musaddaq`، `mukhtar_mumtani`،
   `mukhtar_bitaqa_sadiqa`)، ولا يتغيّر بما اقترحه مَن لا يشهد (`zawj_la_yatbau`). والزوجُ مثالٌ مشتقٌّ من النموذج (`mithalZawj`)، فلا يدخل بياناتِ
   القواعد أيًّا كان السجلّ (`azwaj_la_tadkhul`)، وفاحصٌ يُبنى منها لا يتغيّر بزيادته (`fahis_la_yatbau_azwaj`).

**ما لا يُبرهَن هنا:** أنّ التدريبَ على الأزواج يُحسّن نموذجًا (لا رأسَ متعلَّمًا ولا تدريب)؛ وأنّ السجلَّ المعطى هو `mudaat/sijill.json` المختوم (الأداة
`naqis` تمرّر بصماتِ `Faahis/SijillMakhtum.lean`، والمبرهناتُ على أيّ سجلّ)؛ وأنّ اسمَ فحص النواة اسمُ مبرهنةٍ موجودة (غيرُ فارغٍ لا غير)؛ ولا شيءَ عن
صحّة قيم المعلوم والمنفيّ في اللغة. والترتيبُ المعجميّ اختيارُ البنّاء بين ترتيباتٍ كثيرةٍ تستوفي هذه المبرهنات. والمولِّدُ هو ما ينقده §٣ (٣) من
`hawkama/مقابلة_المقترح_المنضبط.md` (رأي)، وأوسعُ من بند المرفق §٣-٢ (المختارُ فيه «بطاقة تعليقٍ صادقة» وحدها)؛ فبناؤه ليس توصيةً بالتدريب عليه.

**ويوازيه `Nizam/TartibShahid.lean`** (الطلب #184، بناه البنّاءُ في جلسةٍ أخرى على رسالةٍ يؤرّخها رأسُه 08:26، وجعلُها هذه الرسالةَ قراءةُ البنّاء، ولم يُدمج عند كتابة هذا): حقولُ الشاهد فيه تُعطى
(أصلٌ برقمه، ومشتقٌّ، وسقفٌ، وكلفةٌ، وعمق)، والسدُّ الأدنى على حلولٍ مرشَّحة بمفتاح (العدد، الكلفة، العمق)، والتفضيلُ بين مرشَّحين؛ وهنا الحقلُ على عقد
الشهادة في المحرّك (`Nizam.Shahada`)، والسدُّ على بطاقات المتبقّي (`Nizam.Baqi.baqi`)، والمختارُ جوابُ `qarar`. قُرئت منه الأسطرُ 1–140 وحدها
(2027-01-02)، فلا تُقابَل مبرهناتُه بمبرهنات هذا الملفّ؛ وتوحيدُهما أو اختيارُ أحدهما قرارُ المالك.
-/

namespace Nizam
namespace MuqtarihShahid

open Nizam.Baqi Nizam.Naqis Nizam.IktimalLuqta

set_option autoImplicit false

/-! ## ١. حقلُ المقترِح في الشاهد -/

/-- **مَن اقترح الشاهد.** -/
inductive Muqtarih
  /-- فحصٌ في النواة: مبرهنةٌ أو دالّةُ فحصٍ باسمها. -/
  | nawat (ism : String)
  /-- صفٌّ من مودَعٍ مختومٍ ببصمته. -/
  | mudaa (basma : String)
  /-- قولُ قائلٍ غيرُ مودَع (المالك أو البنّاء). -/
  | qawl (qail : String)
  /-- نموذجٌ، أو ما اشتُقّ من مخرجه. -/
  | namudhaj
  deriving DecidableEq, Repr

/-- **مَن يشهد:** فحصُ النواة باسمٍ غيرِ فارغ، ومودَعٌ بصمتُه غيرُ فارغةٍ في السجلّ؛ ولا يشهد قولٌ ولا نموذج. -/
def yashhad (sijill : List String) : Muqtarih → Bool
  | .nawat i => !i.isEmpty
  | .mudaa b => !b.isEmpty && sijill.contains b
  | .qawl _ => false
  | .namudhaj => false

theorem yashhad_namudhaj (sijill : List String) : yashhad sijill .namudhaj = false := rfl

theorem yashhad_qawl (sijill : List String) (q : String) : yashhad sijill (.qawl q) = false := rfl

theorem yashhad_mudaa (sijill : List String) (b : String) :
    yashhad sijill (.mudaa b) = true ↔ b ≠ "" ∧ b ∈ sijill := by
  simp [yashhad]

/-- **شاهدٌ بمقترِحه:** مقدّمةُ عقد الشهادة (`Nizam.Shahada.Muqaddima`) ومَن اقترحها. -/
structure ShahidM where
  muqaddima : Shahada.Muqaddima
  muqtarih : Muqtarih
  deriving DecidableEq, Repr

/-- **الشاهدُ في الفاحص:** ما اقترحه مَن لا يشهد يُمحى سندُه، فحالُه «لم تُفحص» (`Shahada.la_shahada_bila_sanad`). -/
def ShahidM.fiil (sijill : List String) (s : ShahidM) : Shahada.Muqaddima :=
  if yashhad sijill s.muqtarih then s.muqaddima else { s.muqaddima with sanad := "" }

theorem fiil_ghayrMafhus (sijill : List String) (s : ShahidM) (h : yashhad sijill s.muqtarih = false) :
    (s.fiil sijill).halFiil = .ghayrMafhus := by
  simp [ShahidM.fiil, h, Shahada.Muqaddima.halFiil]

/-- **لا يغيّر الحقلُ شيئًا لمن يشهد.** -/
theorem fiil_mahfuz (sijill : List String) (s : ShahidM) (h : yashhad sijill s.muqtarih = true) :
    s.fiil sijill = s.muqaddima := by
  simp [ShahidM.fiil, h]

theorem fiil_naw (sijill : List String) (s : ShahidM) : (s.fiil sijill).naw = s.muqaddima.naw := by
  unfold ShahidM.fiil; split <;> rfl

/-- الانتقالُ بشواهدَ ذواتِ مقترِح. -/
def naqlaM {α β : Type} (n : Shahada.Naqla α β) (sijill : List String) (ws : List ShahidM) : Shahada.Naqla α β :=
  { n with muqaddimat := ws.map (ShahidM.fiil sijill) }

/-- **لا ترخيصَ إلّا بمن يشهد:** كلُّ مقدّمةٍ في انتقالٍ رخّصه الفاحص اقترحها فحصٌ في النواة أو مودَعٌ مختومٌ في السجلّ. -/
theorem murakhkhas_yashhad {α β : Type} (n : Shahada.Naqla α β) (sijill : List String) (ws : List ShahidM)
    (h : Shahada.hukm (naqlaM n sijill ws) = .murakhkhas) : ∀ s ∈ ws, yashhad sijill s.muqtarih = true := by
  intro s hs
  cases hy : yashhad sijill s.muqtarih with
  | true => rfl
  | false =>
    exact absurd h (Shahada.ghayrMafhus_la_yurakhkhis (naqlaM n sijill ws) (s.fiil sijill)
      (List.mem_map.2 ⟨s, hs, rfl⟩) (fiil_ghayrMafhus sijill s hy))

/-- **النموذجُ لا يشهد لنفسه:** مقدّمةٌ واحدةٌ اقترحها نموذجٌ تمنع الترخيص، أيًّا كان السجلّ. -/
theorem namudhaj_la_yurakhkhis {α β : Type} (n : Shahada.Naqla α β) (sijill : List String) (ws : List ShahidM)
    (hm : ∃ s ∈ ws, s.muqtarih = .namudhaj) : Shahada.hukm (naqlaM n sijill ws) ≠ .murakhkhas := by
  intro h
  obtain ⟨s, hs, e⟩ := hm
  have := murakhkhas_yashhad n sijill ws h s hs
  rw [e, yashhad_namudhaj] at this
  cases this

/-- **ومقدّمةُ مدخلٍ اقترحها مَن لا يشهد تعلِّق** قبل أيّ حكم، ما لم تُنقض مقدّمةُ مدخلٍ أخرى. -/
theorem la_yashhad_madkhal_yuallaq {α β : Type} (n : Shahada.Naqla α β) (sijill : List String) (ws : List ShahidM)
    (hb : n.marbut = true) (hd : Shahada.awwalNaqid (naqlaM n sijill ws) .madkhal = none)
    (s : ShahidM) (hs : s ∈ ws) (hk : s.muqaddima.naw = .madkhal) (hy : yashhad sijill s.muqtarih = false) :
    Shahada.hukm (naqlaM n sijill ws) = .muallaq (Shahada.naqisaMadkhal (naqlaM n sijill ws)) :=
  Shahada.madkhal_ghayrMafhus_yuallaq (naqlaM n sijill ws) hb hd (s.fiil sijill)
    (List.mem_map.2 ⟨s, hs, rfl⟩) (by rw [fiil_naw, hk]) (fiil_ghayrMafhus sijill s hy)

/-- **الحقلُ امتدادٌ محافظ:** إن شهد كلُّ مقترِح فالانتقالُ هو هو بمقدّماته. -/
theorem naqlaM_mahfuz {α β : Type} (n : Shahada.Naqla α β) (sijill : List String) (ws : List ShahidM)
    (h : ∀ s ∈ ws, yashhad sijill s.muqtarih = true) :
    naqlaM n sijill ws = { n with muqaddimat := ws.map (·.muqaddima) } := by
  unfold naqlaM
  rw [List.map_congr_left (fun s hs => fiil_mahfuz sijill s (h s hs))]

/-! ### المعلومُ من الشواهد -/

/-- **المعلومُ من الشواهد:** ذرّاتُ ما يشهد وحدَه؛ ولا أثرَ لما اقترحه مَن لا يشهد. -/
def maalumMin (sijill : List String) : List (Nat × Muqtarih) → Nat
  | [] => 0
  | (i, m) :: ws => if yashhad sijill m then (1 <<< i) ||| maalumMin sijill ws else maalumMin sijill ws

theorem testBit_maalumMin (sijill : List String) (ws : List (Nat × Muqtarih)) (j : Nat) :
    (maalumMin sijill ws).testBit j = true ↔ ∃ m, (j, m) ∈ ws ∧ yashhad sijill m = true := by
  induction ws with
  | nil => simp [maalumMin]
  | cons w ws ih =>
    obtain ⟨i, m⟩ := w
    by_cases hy : yashhad sijill m = true
    · simp only [maalumMin, hy, ite_true, Nat.testBit_or, Bool.or_eq_true, Aqd.bit_wahid, ih, List.mem_cons,
        Prod.mk.injEq]
      constructor
      · rintro (rfl | ⟨m', hm', hy'⟩)
        · exact ⟨m, Or.inl ⟨rfl, rfl⟩, hy⟩
        · exact ⟨m', Or.inr hm', hy'⟩
      · rintro ⟨m', (⟨rfl, rfl⟩ | hm'), hy'⟩
        · exact Or.inl rfl
        · exact Or.inr ⟨m', hm', hy'⟩
    · simp only [maalumMin, hy, Bool.false_eq_true, ite_false, ih, List.mem_cons, Prod.mk.injEq]
      constructor
      · rintro ⟨m', hm', hy'⟩
        exact ⟨m', Or.inr hm', hy'⟩
      · rintro ⟨m', (⟨rfl, rfl⟩ | hm'), hy'⟩
        · exact absurd hy' hy
        · exact ⟨m', hm', hy'⟩

/-- **المعلومُ دالّةٌ فيما يشهد وحدَه:** قائمتان سواءٌ فيما يشهد منهما معلومُهما واحد. -/
theorem maalum_bi_shuhud (sijill : List String) (l₁ l₂ : List (Nat × Muqtarih))
    (h : ∀ w, (w ∈ l₁ ∧ yashhad sijill w.2 = true) ↔ (w ∈ l₂ ∧ yashhad sijill w.2 = true)) :
    maalumMin sijill l₁ = maalumMin sijill l₂ := by
  apply Nat.eq_of_testBit_eq
  intro j
  apply Bool.eq_iff_iff.2
  rw [testBit_maalumMin, testBit_maalumMin]
  constructor
  · rintro ⟨m, hm, hy⟩
    exact ⟨m, ((h (j, m)).1 ⟨hm, hy⟩).1, hy⟩
  · rintro ⟨m, hm, hy⟩
    exact ⟨m, ((h (j, m)).2 ⟨hm, hy⟩).1, hy⟩

/-- **ما اقترحه مَن لا يشهد لا يزيد المعلوم** إذا أُلحق بالشواهد (والعمومُ حيثما وُضع في `maalum_bi_shuhud`). -/
theorem maalum_la_yatbau (sijill : List String) (ws ms : List (Nat × Muqtarih))
    (h : ∀ w ∈ ms, yashhad sijill w.2 = false) : maalumMin sijill (ws ++ ms) = maalumMin sijill ws := by
  apply maalum_bi_shuhud
  intro w
  constructor
  · rintro ⟨hw, hy⟩
    rcases List.mem_append.1 hw with hw | hw
    · exact ⟨hw, hy⟩
    · exact absurd hy (by rw [h w hw]; decide)
  · rintro ⟨hw, hy⟩
    exact ⟨List.mem_append_left _ hw, hy⟩

/-! ## ٢. الترتيبُ المعجميّ للسدّ -/

/-- **ذرّاتُ القناع تصاعديًّا:** البتّاتُ الصادقةُ فيما دون ‎log2 n + 1‎. -/
def dharratQina (n : Nat) : List Nat := (List.range (n.log2 + 1)).filter (n.testBit ·)

theorem mem_dharratQina (n i : Nat) : i ∈ dharratQina n ↔ n.testBit i = true := by
  unfold dharratQina
  rw [List.mem_filter, List.mem_range]
  constructor
  · exact fun h => h.2
  · intro h
    refine ⟨?_, h⟩
    have hn : n ≠ 0 := by rintro rfl; simp at h
    have hle : 2 ^ i ≤ n := Nat.le_of_not_lt fun hlt => by rw [Nat.testBit_lt_two_pow hlt] at h; cases h
    have := (Nat.le_log2 hn).2 hle
    omega

theorem dharratQina_murattab (n : Nat) : (dharratQina n).Pairwise (· < ·) :=
  List.pairwise_lt_range.filter _

/-- مرتّبتان ترتيبًا صارمًا عناصرُهما واحدة: هما هما. -/
private theorem wahida_lt : ∀ (l₁ l₂ : List Nat), l₁.Pairwise (· < ·) → l₂.Pairwise (· < ·) →
    (∀ x, x ∈ l₁ ↔ x ∈ l₂) → l₁ = l₂
  | [], [], _, _, _ => rfl
  | [], b :: _, _, _, h => absurd ((h b).2 List.mem_cons_self) (by simp)
  | a :: _, [], _, _, h => absurd ((h a).1 List.mem_cons_self) (by simp)
  | a :: as, b :: bs, p1, p2, h => by
    rw [List.pairwise_cons] at p1 p2
    have hab : a = b := by
      rcases List.mem_cons.1 ((h a).1 List.mem_cons_self) with e | ha
      · exact e
      · rcases List.mem_cons.1 ((h b).2 List.mem_cons_self) with e | hb
        · exact e.symm
        · exact absurd (Nat.lt_trans (p1.1 b hb) (p2.1 a ha)) (Nat.lt_irrefl a)
    subst hab
    have : as = bs := wahida_lt as bs p1.2 p2.2 (fun x => by
      constructor
      · intro hx
        rcases List.mem_cons.1 ((h x).1 (List.mem_cons_of_mem _ hx)) with e | hx'
        · subst e; exact absurd (p1.1 x hx) (Nat.lt_irrefl x)
        · exact hx'
      · intro hx
        rcases List.mem_cons.1 ((h x).2 (List.mem_cons_of_mem _ hx)) with e | hx'
        · subst e; exact absurd (p2.1 x hx) (Nat.lt_irrefl x)
        · exact hx')
    rw [this]

/-- **لا يتبع الحدَّ:** ذرّاتُ ما دون أيّ حدٍّ يجاوز القناعَ هي ذرّاتُه. -/
theorem dharratQina_hadd (n M : Nat) (h : n < 2 ^ M) : (List.range M).filter (n.testBit ·) = dharratQina n := by
  apply wahida_lt _ _ (List.pairwise_lt_range.filter _) (dharratQina_murattab n)
  intro x
  rw [mem_dharratQina, List.mem_filter, List.mem_range]
  constructor
  · exact fun hx => hx.2
  · intro hx
    refine ⟨?_, hx⟩
    apply Nat.lt_of_not_le
    intro hM
    have : n < 2 ^ x := Nat.lt_of_lt_of_le h (Nat.pow_le_pow_right (by decide) hM)
    rw [Nat.testBit_lt_two_pow this] at hx
    cases hx

theorem dharratQina_inj {a b : Nat} (h : dharratQina a = dharratQina b) : a = b := by
  apply Nat.eq_of_testBit_eq
  intro i
  apply Bool.eq_iff_iff.2
  rw [← mem_dharratQina, ← mem_dharratQina, h]

/-- **عددُ ذرّات القناع.** -/
def adadQina (n : Nat) : Nat := (dharratQina n).length

/-- **العددُ رتيب:** ما احتواه قناعٌ لا يزيد عددُه على عدده. -/
theorem adadQina_dimn (x s : Nat) (h : dimn x s = true) : adadQina x ≤ adadQina s := by
  have hxs : x ≤ s := by
    have e : x &&& s = x := by simpa [dimn] using h
    rw [← e]; exact Nat.and_le_right
  have hs : s < 2 ^ (s.log2 + 1) := Nat.lt_log2_self
  have hx : x < 2 ^ (s.log2 + 1) := Nat.lt_of_le_of_lt hxs hs
  unfold adadQina
  rw [← dharratQina_hadd x _ hx, ← dharratQina_hadd s _ hs, ← List.countP_eq_length_filter,
    ← List.countP_eq_length_filter]
  apply List.countP_mono_left
  intro i _ hi
  exact (dimn_iff _ _).1 h i hi

/-- **المعجميّ على قائمتين:** الأصغرُ أوّلًا في أوّل موضعٍ تختلفان فيه، والبادئةُ قبل ما يمدّها. -/
def lexLe : List Nat → List Nat → Bool
  | [], _ => true
  | _ :: _, [] => false
  | a :: as, b :: bs => decide (a < b) || (a == b && lexLe as bs)

theorem lexLe_nafs : ∀ l, lexLe l l = true
  | [] => rfl
  | a :: as => by simp [lexLe, lexLe_nafs as]

theorem lexLe_kulli : ∀ l m, lexLe l m = true ∨ lexLe m l = true
  | [], _ => .inl rfl
  | _ :: _, [] => .inr rfl
  | a :: as, b :: bs => by
    rcases Nat.lt_trichotomy a b with h | rfl | h
    · left; simp [lexLe, h]
    · rcases lexLe_kulli as bs with h' | h' <;> simp [lexLe, h']
    · right; simp [lexLe, h]

theorem lexLe_trans : ∀ l m n, lexLe l m = true → lexLe m n = true → lexLe l n = true
  | [], _, _, _, _ => rfl
  | _ :: _, [], _, h, _ => by simp [lexLe] at h
  | _ :: _, _ :: _, [], _, h => by simp [lexLe] at h
  | a :: as, b :: bs, c :: cs, h1, h2 => by
    simp only [lexLe, Bool.or_eq_true, decide_eq_true_eq, Bool.and_eq_true, beq_iff_eq] at h1 h2 ⊢
    rcases h1 with h1 | ⟨rfl, h1⟩ <;> rcases h2 with h2 | ⟨rfl, h2⟩
    · left; omega
    · left; exact h1
    · left; exact h2
    · right; exact ⟨rfl, lexLe_trans as bs cs h1 h2⟩

theorem lexLe_antisymm : ∀ l m, lexLe l m = true → lexLe m l = true → l = m
  | [], [], _, _ => rfl
  | [], _ :: _, _, h => by simp [lexLe] at h
  | _ :: _, [], h, _ => by simp [lexLe] at h
  | a :: as, b :: bs, h1, h2 => by
    simp only [lexLe, Bool.or_eq_true, decide_eq_true_eq, Bool.and_eq_true, beq_iff_eq] at h1 h2
    rcases h1 with h1 | ⟨rfl, h1⟩
    · rcases h2 with h2 | ⟨h2, _⟩ <;> omega
    · rcases h2 with h2 | ⟨_, h2⟩
      · omega
      · rw [lexLe_antisymm as bs h1 h2]

/-- **ترتيبُ بطاقات السدّ:** الأقلُّ ذرّاتٍ أوّلًا، ثمّ المعجميُّ على ذرّاتها تصاعديًّا. -/
def qabl (x y : Nat) : Bool :=
  decide (adadQina x < adadQina y) || (adadQina x == adadQina y && lexLe (dharratQina x) (dharratQina y))

theorem qabl_nafs (x : Nat) : qabl x x = true := by simp [qabl, lexLe_nafs]

theorem qabl_kulli (x y : Nat) : (qabl x y || qabl y x) = true := by
  simp only [qabl, Bool.or_eq_true, decide_eq_true_eq, Bool.and_eq_true, beq_iff_eq]
  rcases Nat.lt_trichotomy (adadQina x) (adadQina y) with h | h | h
  · exact .inl (.inl h)
  · rcases lexLe_kulli (dharratQina x) (dharratQina y) with h' | h'
    · exact .inl (.inr ⟨h, h'⟩)
    · exact .inr (.inr ⟨h.symm, h'⟩)
  · exact .inr (.inl h)

theorem qabl_trans (x y z : Nat) (h1 : qabl x y = true) (h2 : qabl y z = true) : qabl x z = true := by
  simp only [qabl, Bool.or_eq_true, decide_eq_true_eq, Bool.and_eq_true, beq_iff_eq] at h1 h2 ⊢
  rcases h1 with h1 | ⟨e1, h1⟩ <;> rcases h2 with h2 | ⟨e2, h2⟩
  · left; omega
  · left; omega
  · left; omega
  · right; exact ⟨e1.trans e2, lexLe_trans _ _ _ h1 h2⟩

theorem qabl_antisymm (x y : Nat) (h1 : qabl x y = true) (h2 : qabl y x = true) : x = y := by
  simp only [qabl, Bool.or_eq_true, decide_eq_true_eq, Bool.and_eq_true, beq_iff_eq] at h1 h2
  rcases h1 with h1 | ⟨_, h1⟩
  · rcases h2 with h2 | ⟨h2, _⟩ <;> omega
  · rcases h2 with h2 | ⟨_, h2⟩
    · omega
    · exact dharratQina_inj (lexLe_antisymm _ _ h1 h2)

theorem qabl_adad {x y : Nat} (h : qabl x y = true) : adadQina x ≤ adadQina y := by
  simp only [qabl, Bool.or_eq_true, decide_eq_true_eq, Bool.and_eq_true, beq_iff_eq] at h
  omega

/-- مرتّبتان بلا تكرار، بترتيبٍ لا يتساوى فيه عنصران إلّا بالعين، وعناصرُهما واحدة: هما هما. -/
private theorem wahida_murattaba : ∀ (l₁ l₂ : List Nat),
    l₁.Pairwise (fun a b => qabl a b = true) → l₂.Pairwise (fun a b => qabl a b = true) →
    l₁.Nodup → l₂.Nodup → (∀ x, x ∈ l₁ ↔ x ∈ l₂) → l₁ = l₂
  | [], [], _, _, _, _, _ => rfl
  | [], b :: _, _, _, _, _, h => absurd ((h b).2 (List.mem_cons_self ..)) (by simp)
  | a :: _, [], _, _, _, _, h => absurd ((h a).1 (List.mem_cons_self ..)) (by simp)
  | a :: as, b :: bs, p1, p2, n1, n2, h => by
    rw [List.pairwise_cons] at p1 p2
    rw [List.nodup_cons] at n1 n2
    have hab : a = b := by
      rcases List.mem_cons.1 ((h a).1 (List.mem_cons_self ..)) with e | ha
      · exact e
      · rcases List.mem_cons.1 ((h b).2 (List.mem_cons_self ..)) with e | hb
        · exact e.symm
        · exact qabl_antisymm a b (p1.1 b hb) (p2.1 a ha)
    subst hab
    have : as = bs := wahida_murattaba as bs p1.2 p2.2 n1.2 n2.2 (fun x => by
      constructor
      · intro hx
        rcases List.mem_cons.1 ((h x).1 (List.mem_cons_of_mem _ hx)) with e | hx'
        · subst e; exact absurd hx n1.1
        · exact hx'
      · intro hx
        rcases List.mem_cons.1 ((h x).2 (List.mem_cons_of_mem _ hx)) with e | hx'
        · subst e; exact absurd hx n2.1
        · exact hx')
    rw [this]

/-- إدخالُ بطاقةٍ في قائمةٍ مرتّبةٍ بـ`qabl`، وما كان فيها لا يُعاد. -/
def adkhil (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x = y then y :: ys else if qabl x y then x :: y :: ys else y :: adkhil x ys

theorem mem_adkhil (x z : Nat) : ∀ (l : List Nat), z ∈ adkhil x l ↔ z = x ∨ z ∈ l
  | [] => by simp [adkhil]
  | y :: ys => by
    unfold adkhil
    split
    · rename_i e; subst e; simp
    · split
      · simp
      · rw [List.mem_cons, mem_adkhil x z ys, List.mem_cons]
        constructor
        · rintro (h | h | h) <;> simp [h]
        · rintro (h | h | h) <;> simp [h]

theorem adkhil_murattab (x : Nat) : ∀ (l : List Nat), l.Pairwise (fun a b => qabl a b = true) →
    (adkhil x l).Pairwise (fun a b => qabl a b = true)
  | [], _ => by simp [adkhil]
  | y :: ys, h => by
    rw [List.pairwise_cons] at h
    unfold adkhil
    split
    · exact List.pairwise_cons.2 h
    · split
      · rename_i _ hxy
        refine List.pairwise_cons.2 ⟨fun z hz => ?_, List.pairwise_cons.2 h⟩
        rcases List.mem_cons.1 hz with rfl | hz
        · exact hxy
        · exact qabl_trans _ _ _ hxy (h.1 z hz)
      · rename_i _ hxy
        refine List.pairwise_cons.2 ⟨fun z hz => ?_, adkhil_murattab x ys h.2⟩
        rcases (mem_adkhil x z ys).1 hz with rfl | hz
        · have := qabl_kulli z y
          simp only [hxy, Bool.false_or] at this
          exact this
        · exact h.1 z hz

theorem adkhil_farid (x : Nat) : ∀ (l : List Nat), l.Pairwise (fun a b => qabl a b = true) → l.Nodup →
    (adkhil x l).Nodup
  | [], _, _ => by simp [adkhil]
  | y :: ys, hp, hn => by
    rw [List.pairwise_cons] at hp
    rw [List.nodup_cons] at hn
    unfold adkhil
    split
    · exact List.nodup_cons.2 hn
    · rename_i hne
      split
      · rename_i hxy
        refine List.nodup_cons.2 ⟨fun hx => ?_, List.nodup_cons.2 hn⟩
        rcases List.mem_cons.1 hx with e | hx
        · exact hne e
        · exact hne (qabl_antisymm x y hxy (hp.1 x hx))
      · refine List.nodup_cons.2 ⟨fun hy => ?_, adkhil_farid x ys hp.2 hn.2⟩
        rcases (mem_adkhil x y ys).1 hy with e | hy
        · exact hne e.symm
        · exact hn.1 hy

/-- **السدُّ مرتَّبًا:** بطاقاتُه بلا تكرار، بالترتيب `qabl` (إدخالٌ واحدةً واحدة). -/
def tartibSadd : List Nat → List Nat
  | [] => []
  | x :: xs => adkhil x (tartibSadd xs)

theorem mem_tartibSadd : ∀ (l : List Nat) (x : Nat), x ∈ tartibSadd l ↔ x ∈ l
  | [], _ => by simp [tartibSadd]
  | y :: ys, x => by rw [tartibSadd, mem_adkhil, mem_tartibSadd ys, List.mem_cons]

theorem tartibSadd_murattab : ∀ (l : List Nat), (tartibSadd l).Pairwise (fun a b => qabl a b = true)
  | [] => by simp [tartibSadd]
  | y :: ys => adkhil_murattab y _ (tartibSadd_murattab ys)

theorem tartibSadd_farid : ∀ (l : List Nat), (tartibSadd l).Nodup
  | [] => by simp [tartibSadd]
  | y :: ys => adkhil_farid y _ (tartibSadd_murattab ys) (tartibSadd_farid ys)

/-- **الترتيبُ لا يتبع الكتابة:** قائمتان عناصرُهما واحدةٌ سدُّهما المرتَّبُ واحد، أيًّا كان ترتيبُهما وتكرارُهما. -/
theorem tartibSadd_mustaqill (l₁ l₂ : List Nat) (h : ∀ x, x ∈ l₁ ↔ x ∈ l₂) : tartibSadd l₁ = tartibSadd l₂ :=
  wahida_murattaba _ _ (tartibSadd_murattab l₁) (tartibSadd_murattab l₂) (tartibSadd_farid l₁) (tartibSadd_farid l₂)
    (fun x => by rw [mem_tartibSadd, mem_tartibSadd]; exact h x)

/-- **الأوّلُ قبل الكلّ.** -/
theorem awwal_qabl (l r : List Nat) (c : Nat) (h : tartibSadd l = c :: r) : ∀ x ∈ l, qabl c x = true := by
  intro x hx
  have hm : x ∈ c :: r := h ▸ (mem_tartibSadd l x).2 hx
  have hp := tartibSadd_murattab l
  rw [h, List.pairwise_cons] at hp
  rcases List.mem_cons.1 hm with rfl | hr
  · exact qabl_nafs _
  · exact hp.1 x hr

/-! ### السدُّ على الصيغة -/

/-- **سدُّ الصيغة:** بطاقاتُ الإكمال الدنيا مرتّبةً؛ ولا سدَّ لما صُدِّق. -/
def sadd (K D : Nat) (f : Sigha) : List Nat :=
  if qima (fun i => K.testBit i) f then [] else tartibSadd (baqi K D f)

theorem mem_sadd (K D : Nat) (f : Sigha) (x : Nat) :
    x ∈ sadd K D f ↔ qima (fun i => K.testBit i) f = false ∧ Yukmil K D f x ∧
      ∀ y, Yukmil K D f y → dimn y x = true → y = x := by
  unfold sadd
  cases hq : qima (fun i => K.testBit i) f
  · simp only [Bool.false_eq_true, ite_false, mem_tartibSadd, mem_baqi_iff, true_and]
  · simp

theorem sadd_qarar (K D : Nat) (f : Sigha) (l : List Nat) (h : qarar K D f = .muallaq l) :
    sadd K D f = tartibSadd l := by
  have hq : qima (fun i => K.testBit i) f = false := by
    cases e : qima (fun i => K.testBit i) f
    · rfl
    · rw [(musaddaq_iff K D f).2 e] at h; cases h
  rw [sadd, hq, (muallaq_bitaqat K D f l h).2.1]
  rfl

/-- **السدُّ دالّةٌ في معنى الصيغة لا في كتابتها:** صيغتان تصدقان معًا على كلّ تعيينٍ سدُّهما المرتَّبُ واحد. -/
theorem sadd_dalali (K D : Nat) (f g : Sigha) (h : ∀ p, qima p f = qima p g) : sadd K D f = sadd K D g := by
  have hY : ∀ s, Yukmil K D f s ↔ Yukmil K D g s := fun s => by unfold Yukmil; rw [h]
  unfold sadd
  rw [h]
  split
  · rfl
  · apply tartibSadd_mustaqill
    intro x
    rw [mem_baqi_iff, mem_baqi_iff, hY]
    constructor
    · exact fun ⟨hx, hm⟩ => ⟨hx, fun y hy => hm y ((hY y).2 hy)⟩
    · exact fun ⟨hx, hm⟩ => ⟨hx, fun y hy => hm y ((hY y).1 hy)⟩

/-- **الأوّلُ أقلُّ الإكمالات كلِّها ذرّاتٍ:** إكمالٌ غيرُ الصفر، ولا إكمالَ بلا المنفيّ أقلُّ منه عددًا، دنيًا كان أو غيرَ أدنى. -/
theorem sadd_awwal_aqall (K D : Nat) (f : Sigha) (c : Nat) (r : List Nat) (h : sadd K D f = c :: r) :
    Yukmil K D f c ∧ c ≠ 0 ∧ ∀ s, Yukmil K D f s → adadQina c ≤ adadQina s := by
  have hc := (mem_sadd K D f c).1 (h ▸ List.mem_cons_self ..)
  have hq := hc.1
  have hl : tartibSadd (baqi K D f) = c :: r := by rw [sadd, hq] at h; simpa using h
  refine ⟨hc.2.1, ?_, ?_⟩
  · intro h0; subst h0
    have := (P_iff K D f).1 ((mem_baqi_iff K D f 0).2 ⟨hc.2.1, hc.2.2⟩)
    rw [hq] at this; cases this
  · intro s hs
    obtain ⟨x, hx, hxs⟩ := yukmil_kamil hs
    exact Nat.le_trans (qabl_adad (awwal_qabl _ r c hl x hx)) (adadQina_dimn x s hxs)

/-! ## ٣. مولِّدُ أزواج التفضيل -/

theorem tartibSadd_nil_iff (l : List Nat) : tartibSadd l = [] ↔ l = [] := by
  constructor
  · intro h
    apply List.eq_nil_iff_forall_not_mem.2
    intro x hx
    have := (mem_tartibSadd l x).2 hx
    rw [h] at this; cases this
  · rintro rfl
    apply List.eq_nil_iff_forall_not_mem.2
    intro x hx
    simpa using (mem_tartibSadd [] x).1 hx

/-- **جوابُ النواة:** مصدَّقٌ إن صدقت الصيغةُ بالمعلوم، وإلّا معلَّقٌ ببطاقات السدّ مرتّبةً، أو ممتنعٌ إن لم يكن سدّ. -/
def jawabNawat (K D : Nat) (f : Sigha) : Qarar :=
  if qima (fun i => K.testBit i) f then .musaddaq
  else match sadd K D f with
    | [] => .mumtani
    | x :: r => .muallaq (x :: r)

theorem jawabNawat_musaddaq (K D : Nat) (f : Sigha) : jawabNawat K D f = .musaddaq ↔ qarar K D f = .musaddaq := by
  rw [musaddaq_iff]
  unfold jawabNawat
  split
  · simp [*]
  · split <;> simp [*]

theorem jawabNawat_mumtani (K D : Nat) (f : Sigha) : jawabNawat K D f = .mumtani ↔ qarar K D f = .mumtani := by
  unfold jawabNawat qarar sadd
  cases hq : qima (fun i => K.testBit i) f
  · simp only [Bool.false_eq_true, ↓reduceIte]
    cases hb : baqi K D f with
    | nil =>
      have h0 : tartibSadd [] = [] := (tartibSadd_nil_iff []).2 rfl
      rw [h0]
    | cons x r =>
      have hne : tartibSadd (x :: r) ≠ [] := by
        rw [Ne, tartibSadd_nil_iff]; exact List.cons_ne_nil x r
      cases ht : tartibSadd (x :: r) with
      | nil => exact absurd ht hne
      | cons y t => simp
  · simp

/-- **المعلَّقُ ببطاقاته مرتّبةً:** قائمةُ الجواب هي السدّ. -/
theorem jawabNawat_muallaq (K D : Nat) (f : Sigha) (l : List Nat) :
    jawabNawat K D f = .muallaq l ↔ l ≠ [] ∧ l = sadd K D f := by
  unfold jawabNawat
  split
  · rename_i hq
    simp only [reduceCtorEq, false_iff, not_and]
    intro hne e
    rw [e, sadd, hq] at hne
    exact hne rfl
  · split
    · rename_i hs
      simp only [reduceCtorEq, false_iff, not_and]
      intro hne e
      rw [e, hs] at hne
      exact hne rfl
    · rename_i x r hs
      simp only [Qarar.muallaq.injEq]
      constructor
      · rintro rfl; exact ⟨List.cons_ne_nil x r, hs.symm⟩
      · rintro ⟨_, e⟩; rw [e, hs]

/-- **والمعلَّقُ في القرار يُرتَّب:** بطاقاتُ `qarar` نفسُها مرتّبةً بـ`qabl`. -/
theorem jawabNawat_qarar (K D : Nat) (f : Sigha) (l : List Nat) (h : qarar K D f = .muallaq l) :
    jawabNawat K D f = .muallaq (tartibSadd l) := by
  rw [jawabNawat_muallaq, sadd_qarar K D f l h]
  refine ⟨?_, rfl⟩
  rw [Ne, tartibSadd_nil_iff]
  exact (muallaq_bitaqat K D f l h).1

/-- **جوابُ النواة دالّةٌ في معنى الصيغة.** -/
theorem jawabNawat_dalali (K D : Nat) (f g : Sigha) (h : ∀ p, qima p f = qima p g) :
    jawabNawat K D f = jawabNawat K D g := by
  unfold jawabNawat
  rw [h (fun i => K.testBit i), sadd_dalali K D f g h]

/-- **زوجُ تفضيل:** المختارُ جوابُ النواة، والمرفوضُ اقتراحٌ خالفه. -/
structure Zawj where
  mukhtar : Qarar
  marfud : Qarar
  deriving DecidableEq, Repr

/-- **صيغةُ الاقتراح القانونيّة:** بطاقاتُ المعلَّق مرتّبةً بلا تكرار، وما سواه هو هو. -/
def kanun : Qarar → Qarar
  | .muallaq l => .muallaq (tartibSadd l)
  | q => q

/-- **المولِّد:** لكلّ اقتراحٍ يخالف جوابَ النواة بعد ترتيب بطاقاته زوجٌ مختارُه الجوابُ ومرفوضُه الاقتراحُ كما اقتُرح؛ والموافقُ لا زوجَ له. -/
def zawj (K D : Nat) (f : Sigha) (p : Qarar) : Option Zawj :=
  if kanun p = jawabNawat K D f then none else some ⟨jawabNawat K D f, p⟩

theorem zawj_iff (K D : Nat) (f : Sigha) (p : Qarar) (z : Zawj) :
    zawj K D f p = some z ↔ z.mukhtar = jawabNawat K D f ∧ z.marfud = p ∧ kanun p ≠ jawabNawat K D f := by
  unfold zawj
  split
  · rename_i h
    simp only [reduceCtorEq, false_iff, not_and]
    intro _ _ hne
    exact hne h
  · rename_i h
    constructor
    · rintro ⟨⟩; exact ⟨rfl, rfl, h⟩
    · rintro ⟨e1, e2, _⟩
      cases z
      simp only at e1 e2
      rw [e1, e2]

theorem zawj_none_iff (K D : Nat) (f : Sigha) (p : Qarar) : zawj K D f p = none ↔ kanun p = jawabNawat K D f := by
  unfold zawj
  split
  · simp [*]
  · simp [*]

theorem tartibSadd_tartib (l : List Nat) : tartibSadd (tartibSadd l) = tartibSadd l :=
  tartibSadd_mustaqill _ _ (mem_tartibSadd l)

theorem sadd_tartib (K D : Nat) (f : Sigha) : tartibSadd (sadd K D f) = sadd K D f := by
  unfold sadd
  split
  · rfl
  · exact tartibSadd_tartib _

/-- **ترتيبُ البطاقات وتكرارُها في الاقتراح لا يولّدان زوجًا:** اقتراحٌ بطاقاتُه بطاقاتُ السدّ بأيّ ترتيبٍ وتكرارٍ موافق. -/
theorem tartib_la_yurfad (K D : Nat) (f : Sigha) (l : List Nat) (hne : sadd K D f ≠ [])
    (h : ∀ x, x ∈ l ↔ x ∈ sadd K D f) : zawj K D f (.muallaq l) = none := by
  rw [zawj_none_iff, (jawabNawat_muallaq K D f (sadd K D f)).2 ⟨hne, rfl⟩]
  show Qarar.muallaq (tartibSadd l) = .muallaq (sadd K D f)
  rw [tartibSadd_mustaqill l (sadd K D f) h, sadd_tartib]

/-- **المختارُ لا يتبع المقترِح:** زوجان من اقتراحين مختلفين مختارُهما واحد. -/
theorem mukhtar_mustaqill (K D : Nat) (f : Sigha) (p₁ p₂ : Qarar) (z₁ z₂ : Zawj)
    (h₁ : zawj K D f p₁ = some z₁) (h₂ : zawj K D f p₂ = some z₂) : z₁.mukhtar = z₂.mukhtar := by
  rw [((zawj_iff K D f p₁ z₁).1 h₁).1, ((zawj_iff K D f p₂ z₂).1 h₂).1]

/-- **الجزمُ بلا سندٍ مرفوض:** حيث لم تُصدَّق الصيغةُ بالمعلوم، اقتراحُ «مصدَّق» يُخرج زوجًا مرفوضُه الجزمُ ومختارُه التعليقُ
ببطاقاته أو الامتناع. -/
theorem jazm_bila_sanad (K D : Nat) (f : Sigha) (h : qarar K D f ≠ .musaddaq) :
    ∃ z, zawj K D f .musaddaq = some z ∧ z.marfud = .musaddaq ∧
      (z.mukhtar = .mumtani ∨ ∃ c r, z.mukhtar = .muallaq (c :: r)) := by
  have hne : Qarar.musaddaq ≠ jawabNawat K D f := fun e => h ((jawabNawat_musaddaq K D f).1 e.symm)
  refine ⟨⟨jawabNawat K D f, .musaddaq⟩, (zawj_iff K D f _ _).2 ⟨rfl, rfl, hne⟩, rfl, ?_⟩
  show jawabNawat K D f = .mumtani ∨ ∃ c r, jawabNawat K D f = .muallaq (c :: r)
  have hq : qima (fun i => K.testBit i) f = false := by
    cases e : qima (fun i => K.testBit i) f
    · rfl
    · exact absurd ((musaddaq_iff K D f).2 e) h
  unfold jawabNawat
  rw [hq]
  simp only [Bool.false_eq_true, ↓reduceIte]
  cases sadd K D f with
  | nil => exact .inl rfl
  | cons x r => exact .inr ⟨x, r, rfl⟩

/-- **المختارُ المصدَّقُ صادق:** الصيغةُ صادقةٌ بالمعلوم. -/
theorem mukhtar_musaddaq (K D : Nat) (f : Sigha) (p : Qarar) (z : Zawj) (hz : zawj K D f p = some z)
    (hm : z.mukhtar = .musaddaq) : qima (fun i => K.testBit i) f = true := by
  rw [((zawj_iff K D f p z).1 hz).1] at hm
  exact (musaddaq_iff K D f).1 ((jawabNawat_musaddaq K D f).1 hm)

/-- **المختارُ الممتنعُ صادق:** لا إكمالَ للصيغة بلا المنفيّ. -/
theorem mukhtar_mumtani (K D : Nat) (f : Sigha) (p : Qarar) (z : Zawj) (hz : zawj K D f p = some z)
    (hm : z.mukhtar = .mumtani) : ¬ ∃ s, Yukmil K D f s := by
  rw [((zawj_iff K D f p z).1 hz).1] at hm
  exact (mumtani_iff K D f).1 ((jawabNawat_mumtani K D f).1 hm)

/-- **بطاقةُ التعليق المختارة صادقة:** كلُّ بطاقةٍ فيها إكمالٌ أدنى، وأوّلُها أقلُّ الإكمالات كلِّها ذرّاتٍ، ولا صفرَ فيها أوّلًا. -/
theorem mukhtar_bitaqa_sadiqa (K D : Nat) (f : Sigha) (p : Qarar) (z : Zawj) (hz : zawj K D f p = some z)
    (c : Nat) (r : List Nat) (hm : z.mukhtar = .muallaq (c :: r)) :
    (∀ x ∈ c :: r, Yukmil K D f x ∧ ∀ y, Yukmil K D f y → dimn y x = true → y = x) ∧
      c ≠ 0 ∧ ∀ s, Yukmil K D f s → adadQina c ≤ adadQina s := by
  rw [((zawj_iff K D f p z).1 hz).1] at hm
  have hs : c :: r = sadd K D f := ((jawabNawat_muallaq K D f (c :: r)).1 hm).2
  refine ⟨fun x hx => ?_, (sadd_awwal_aqall K D f c r hs.symm).2⟩
  have := (mem_sadd K D f x).1 (hs ▸ hx)
  exact this.2

/-- **ما اقترحه مَن لا يشهد لا يغيّر الزوج:** المعلومُ من الشواهد لا يزيده ما اقترحه مَن لا يشهد، فالمختارُ والزوجُ هما هما. -/
theorem zawj_la_yatbau (sijill : List String) (ws ms : List (Nat × Muqtarih)) (D : Nat) (f : Sigha) (p : Qarar)
    (h : ∀ w ∈ ms, yashhad sijill w.2 = false) :
    zawj (maalumMin sijill (ws ++ ms)) D f p = zawj (maalumMin sijill ws) D f p := by
  rw [maalum_la_yatbau sijill ws ms h]

/-- **الزوجُ مثالٌ مشتقٌّ من النموذج:** مرفوضُه اقتراحُ النموذج، فيُوسَم `mushtaqNamudhaj`. -/
def mithalZawj (K D : Nat) (f : Sigha) (p : Qarar) : Option (Nizam.Muqtarih.Mithal Zawj) :=
  (zawj K D f p).map fun z => ⟨z, .mushtaqNamudhaj⟩

/-- **أزواجُ التفضيل لا تدخل بياناتِ القواعد،** أيًّا كان السجلّ وأيًّا كانت الاقتراحات. -/
theorem azwaj_la_tadkhul (sijill : List String) (K D : Nat) (f : Sigha) (ps : List Qarar) :
    Nizam.Muqtarih.bayanatQawaid sijill (ps.filterMap (mithalZawj K D f)) = [] := by
  apply List.eq_nil_iff_forall_not_mem.2
  intro m hm
  have h1 := Nizam.Muqtarih.bayanat_la_namudhaj sijill _ m hm
  simp only [Nizam.Muqtarih.bayanatQawaid, List.mem_filter, List.mem_filterMap] at hm
  obtain ⟨⟨p, _, hp⟩, _⟩ := hm
  unfold mithalZawj at hp
  cases e : zawj K D f p with
  | none => rw [e] at hp; cases hp
  | some z =>
    rw [e] at hp
    simp only [Option.map_some, Option.some.injEq] at hp
    exact h1 (by rw [← hp])

/-- **والفاحصُ لا يتعلّم منها:** فاحصٌ يُبنى من بيانات القواعد لا يتغيّر بزيادة أزواج التفضيل عليها. -/
theorem fahis_la_yatbau_azwaj {β : Type} (sijill : List String) (bina : List (Nizam.Muqtarih.Mithal Zawj) → β)
    (d : List (Nizam.Muqtarih.Mithal Zawj)) (K D : Nat) (f : Sigha) (ps : List Qarar) :
    bina (Nizam.Muqtarih.bayanatQawaid sijill (d ++ ps.filterMap (mithalZawj K D f))) = bina (Nizam.Muqtarih.bayanatQawaid sijill d) := by
  congr 1
  rw [Nizam.Muqtarih.bayanatQawaid, List.filter_append]
  have := azwaj_la_tadkhul sijill K D f ps
  rw [Nizam.Muqtarih.bayanatQawaid] at this
  rw [this, List.append_nil]
  rfl

end MuqtarihShahid
end Nizam
