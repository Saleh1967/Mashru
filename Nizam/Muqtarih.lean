import Nizam.AwzanMabniya

/-!
# المقترِحُ المنضبط: حاجزٌ بالبناء بين ما يقترحه نموذجٌ وما تقرّه النواة

**الطلب.** المالك في الجلسة (2027-01-02، 07:22 بتوقيت عمّان): «طورntp وحسن حلل  المرفق واستنتج وقارن»، ومعه مرفقٌ نصّيٌّ (جوابُ مساعدٍ آخر
ألصقه، فلا يُنسب إليه لفظًا)، وفي سطره الأوّل «Jais مقترِحٌ بارامتريٌّ ضخم، والنواة هي التي تقرّ». والمقابلةُ في `hawkama/مقابلة_المقترح_المنضبط.md`،
والتصميمُ قرارُ البنّاء، وعدُّ القطعة بنيةً خارج الضابط المجمَّد قراءتُه تنتظر إمضاءَ المالك.

**ما يُبرهَن** (بلا `sorry` ولا مسلّمةٍ جديدة؛ والمقابلةُ بأسماء المرفق قراءةُ البنّاء):

١. **البوّابة** (نظيرُ «واجهة العقد المكتوبة» §٢ في المرفق): لكلّ فاحصٍ وكلّ قائمةٍ يقترحها أيُّ مقترِح، كلُّ مقبولٍ يقبله الفاحص
   (`la_tarkhis_kadhib`)، والمقبولُ ما في المقترَح ممّا يقبله الفاحص في الاتّجاهين (`mem_bawwaba`)، وكلُّ مقترَحٍ مقبولٌ أو مردودٌ إلى النقص لا ثالثَ ولا
   ضائع (`la_daya`، `la_yajtamian`)، وحكمُ الفاحص على مقترَحٍ
   لا يتبع المقترِح (`hukm_la_yatbau`). فـ«يستحيل `false_license`» في المرفق **صادقٌ بالتعريف** لأيّ بوّابةٍ هذه صورتُها، لا بتدريب.
٢. **فكُّ التوليد بالقناع** (نظيرُ «Constrained Decoding» §٢): لكلّ دالّةِ درجاتٍ على الخلايا (متعلَّمةٍ أو عشوائيّة) أعلى خليّةٍ داخل قناع
   القانون `hayya` لا تُميت (`ikhtar_la_yumit`)، والقناعُ هو رأسُ النقص في الأوزان المبنيّة بعينه لكلّ حالةٍ دون 97 (`hayya_tanabbu`)،
   والتوليدُ خطوةً خطوةً بأيّ درجاتٍ في كلّ خطوة، من حالةٍ غيرِ الميّتة، لا يبلغ الحالةَ الميّتة (`tawlid_hayy`)، ولا يُختار شيءٌ من قائمةٍ خالية
   (`ikhtar_none_iff`). **وحدُّه:** التوليدُ يقف قبل ‎k‎ خلايا حيث لا خليّةَ حيّة (الحالة 35 مثلًا: `naqis --tawlid 5 4` يقف بعد ثلاث خلايا)،
   فـ‎k‎ حدٌّ أعلى لا طول.
٣. **لا يشهد النموذجُ لنفسه** (نظيرُ «نسبُ التدريب … `model_derived`» §٣): المثالُ مودَعٌ ببصمته أو مشتقٌّ من النموذج؛ وبياناتُ القواعد ما كان
   مودَعًا بصمتُه غيرُ فارغةٍ وهي في السجلّ المعطى (`bayanat_makhtum`)، فليس فيها ما اشتقّه النموذج (`bayanat_la_namudhaj`)، وفاحصٌ يُبنى منها لا
   يتغيّر بزيادة ما اشتقّه النموذج أو حذفِه (`fahis_mustaqill`). **والسجلُّ معاملٌ:** لا يُفحص هنا أنّه سجلُّ `mudaat/sijill.json` المختوم؛
   والأداةُ في `Nizam/MuqtarihShahid.lean` تمرّر بصماتِ `Faahis/SijillMakhtum.lean`. وكان `yaslahQaida` قبل هذا التصحيح يقبل أيَّ بصمةٍ غيرِ فارغة.

**ما لا يُبرهَن هنا:** DPO وRLVR و«مكافأة العملية» و«غسيلُ الفاحق» (§٣–§٥ في المرفق، ولفظُه «الفاحق») خواصُّ تدريبٍ لا تُبرهَن على تعريف؛ ولا رأسَ متعلَّمًا
في المستودع؛ والذرّاتُ في البوّابة معطاة.
-/

namespace Nizam.Muqtarih
open SLGE.Law Nizam.AwzanMabniya

/-! ## ١. البوّابة -/

/-- البوّابة: ما يقبله الفاحص، وما يُردّ إلى النقص. -/
def bawwaba {α : Type} (fahis : α → Bool) (iqtirah : List α) : List α × List α :=
  (iqtirah.filter fahis, iqtirah.filter (fun x => !fahis x))

theorem la_tarkhis_kadhib {α : Type} (fahis : α → Bool) (l : List α) (x : α) (h : x ∈ (bawwaba fahis l).1) :
    fahis x = true := by
  simp only [bawwaba, List.mem_filter] at h; exact h.2

/-- المقبولُ ما في المقترَح ممّا يقبله الفاحص، في الاتّجاهين (نظيرُ `Nizam.JabrTadriji.mem_qubul`). -/
theorem mem_bawwaba {α : Type} (fahis : α → Bool) (l : List α) (x : α) :
    x ∈ (bawwaba fahis l).1 ↔ x ∈ l ∧ fahis x = true := by
  simp only [bawwaba, List.mem_filter]

theorem la_daya {α : Type} (fahis : α → Bool) (l : List α) (x : α) :
    x ∈ l ↔ x ∈ (bawwaba fahis l).1 ∨ x ∈ (bawwaba fahis l).2 := by
  simp only [bawwaba, List.mem_filter]
  cases fahis x <;> simp

theorem la_yajtamian {α : Type} (fahis : α → Bool) (l : List α) (x : α) :
    ¬ (x ∈ (bawwaba fahis l).1 ∧ x ∈ (bawwaba fahis l).2) := by
  simp only [bawwaba, List.mem_filter]
  cases fahis x <;> simp

/-- حكمُ الفاحص على مقترَحٍ واحدٍ لا يتبع أيَّ مقترِحٍ اقترحه. -/
theorem hukm_la_yatbau {α : Type} (fahis : α → Bool) (l₁ l₂ : List α) (x : α) (h₁ : x ∈ l₁) (h₂ : x ∈ l₂) :
    x ∈ (bawwaba fahis l₁).1 ↔ x ∈ (bawwaba fahis l₂).1 := by
  simp only [bawwaba, List.mem_filter, h₁, h₂, true_and]

/-! ## ٢. فكُّ التوليد بالقناع -/

/-- قناعُ القانون: الخلايا التي لا تُميت الحالةَ ‎q‎. -/
def hayya (q : Nat) : List Nat := (List.range 116).filter (fun a => δ q a != 96)

theorem mem_hayya (q a : Nat) : a ∈ hayya q ↔ a < 116 ∧ δ q a ≠ 96 := by
  simp [hayya]

/-- القناعُ هو رأسُ النقص في الأوزان المبنيّة. -/
theorem hayya_tanabbu (q a : Nat) (hq : q < 97) : a ∈ hayya q ↔ a ∈ tanabbu (wahid q) := by
  rw [mem_hayya, tanabbu_iff q a hq]

/-- أعلى عنصرٍ درجةً (الأسبقُ عند التعادل). -/
def ikhtar (s : Nat → Int) : List Nat → Option Nat
  | [] => none
  | a :: l => match ikhtar s l with
    | none => some a
    | some b => if s b > s a then some b else some a

theorem ikhtar_mem (s : Nat → Int) : ∀ (l : List Nat) (a : Nat), ikhtar s l = some a → a ∈ l
  | [], a, h => by simp [ikhtar] at h
  | b :: l, a, h => by
    simp only [ikhtar] at h
    cases hl : ikhtar s l with
    | none => rw [hl] at h; simp at h; simp [h]
    | some c =>
      rw [hl] at h
      by_cases hc : s c > s b
      · simp only [hc, ite_true, Option.some.injEq] at h; subst h; exact List.mem_cons_of_mem _ (ikhtar_mem s l c hl)
      · simp only [hc, ite_false, Option.some.injEq] at h; subst h; simp

theorem ikhtar_none_iff (s : Nat → Int) : ∀ (l : List Nat), ikhtar s l = none ↔ l = []
  | [] => by simp [ikhtar]
  | b :: l => by
    simp only [ikhtar]
    cases ikhtar s l with
    | none => simp
    | some c => by_cases hc : s c > s b <;> simp [hc]

/-- **لكلّ درجات:** الخليّةُ المختارةُ داخل القناع لا تُميت. -/
theorem ikhtar_la_yumit (s : Nat → Int) (q a : Nat) (h : ikhtar s (hayya q) = some a) : a < 116 ∧ δ q a ≠ 96 :=
  (mem_hayya q a).1 (ikhtar_mem s _ a h)

/-- التوليد: في كلّ خطوةٍ درجاتٌ من الحالة (دالّةٌ أيًّا كانت)، ويُختار داخل القناع؛ ويقف حيث لا خليّةَ حيّة. -/
def tawlid (S : Nat → Nat → Int) : Nat → Nat → List Nat
  | 0, _ => []
  | k + 1, q => match ikhtar (S q) (hayya q) with
    | none => []
    | some a => a :: tawlid S k (δ q a)

theorem tawlid_hayy (S : Nat → Nat → Int) : ∀ (k q : Nat), q ≠ 96 → run q (tawlid S k q) ≠ 96
  | 0, q, hq => by simpa [tawlid, run] using hq
  | k + 1, q, hq => by
    simp only [tawlid]
    cases h : ikhtar (S q) (hayya q) with
    | none => simpa [run] using hq
    | some a =>
      have ha := ikhtar_la_yumit (S q) q a h
      simpa [run] using tawlid_hayy S k (δ q a) ha.2

theorem tawlid_khalaya (S : Nat → Nat → Int) : ∀ (k q : Nat) (a : Nat), a ∈ tawlid S k q → a < 116
  | 0, _, a, h => by simp [tawlid] at h
  | k + 1, q, a, h => by
    simp only [tawlid] at h
    cases hi : ikhtar (S q) (hayya q) with
    | none => rw [hi] at h; simp at h
    | some b =>
      rw [hi] at h
      rcases List.mem_cons.1 h with e | e
      · subst e; exact (ikhtar_la_yumit (S q) q a hi).1
      · exact tawlid_khalaya S k (δ q b) a e

/-- بلا قناع: أعلى خليّةٍ من الـ116 كلِّها قد تُميت (الدرجاتُ تفضّل الخليّة 3 من الابتداء). -/
theorem bila_qina_yumit : ikhtar (fun a => if a = 3 then 1 else 0) (List.range 116) = some 3 ∧ δ 0 3 = 96 := by decide

/-! ## ٣. لا يشهد النموذجُ لنفسه -/

/-- مصدرُ المثال. -/
inductive Masdar
  | mudaa (basma : String)
  | mushtaqNamudhaj
deriving DecidableEq, Repr

structure Mithal (α : Type) where
  qawl : α
  masdar : Masdar

/-- يصلح مثالًا للقواعد: مودَعٌ ببصمةٍ غيرِ فارغةٍ في السجلّ `sijill`. -/
def yaslahQaida {α : Type} (sijill : List String) (m : Mithal α) : Bool :=
  match m.masdar with
  | .mudaa b => b != "" && sijill.contains b
  | .mushtaqNamudhaj => false

def bayanatQawaid {α : Type} (sijill : List String) (d : List (Mithal α)) : List (Mithal α) := d.filter (yaslahQaida sijill)

theorem bayanat_la_namudhaj {α : Type} (sijill : List String) (d : List (Mithal α)) (m : Mithal α)
    (h : m ∈ bayanatQawaid sijill d) : m.masdar ≠ .mushtaqNamudhaj := by
  simp only [bayanatQawaid, List.mem_filter] at h
  intro e; simp [yaslahQaida, e] at h

/-- **بياناتُ القواعد مختومة:** كلُّ مثالٍ فيها مودَعٌ ببصمةٍ غيرِ فارغةٍ في السجلّ. -/
theorem bayanat_makhtum {α : Type} (sijill : List String) (d : List (Mithal α)) (m : Mithal α)
    (h : m ∈ bayanatQawaid sijill d) : ∃ b, m.masdar = .mudaa b ∧ b ≠ "" ∧ b ∈ sijill := by
  simp only [bayanatQawaid, List.mem_filter] at h
  obtain ⟨_, h⟩ := h
  unfold yaslahQaida at h
  split at h
  · rename_i b e
    simp only [Bool.and_eq_true, bne_iff_ne, ne_eq, List.contains_iff_mem] at h
    exact ⟨b, e, h.1, h.2⟩
  · simp at h

/-- حذفُ ما اشتقّه النموذجُ لا يغيّر بياناتِ القواعد. -/
theorem bayanat_bila_namudhaj {α : Type} (sijill : List String) (d : List (Mithal α)) :
    bayanatQawaid sijill (d.filter (fun m => m.masdar != .mushtaqNamudhaj)) = bayanatQawaid sijill d := by
  simp only [bayanatQawaid, List.filter_filter]
  apply List.filter_congr
  intro m _
  cases hm : m.masdar <;> simp [yaslahQaida, hm]

/-- **فاحصٌ يُبنى من بيانات القواعد مستقلٌّ عمّا اشتقّه النموذج:** بياناتٌ تختلف فيما اشتقّه وحده تعطي الفاحصَ نفسَه. -/
theorem fahis_mustaqill {α β : Type} (sijill : List String) (bina : List (Mithal α) → β) (d₁ d₂ : List (Mithal α))
    (h : d₁.filter (fun m => m.masdar != .mushtaqNamudhaj) = d₂.filter (fun m => m.masdar != .mushtaqNamudhaj)) :
    bina (bayanatQawaid sijill d₁) = bina (bayanatQawaid sijill d₂) := by
  rw [← bayanat_bila_namudhaj sijill d₁, ← bayanat_bila_namudhaj sijill d₂, h]

end Nizam.Muqtarih
