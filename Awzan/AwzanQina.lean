/-! # القناعُ الصلبُ على اللوجيتس: المخرجُ داخل المرشَّحات لكلّ الأوزان (v23، بتفويض المالك 2026-12-24)

**المسألة:** في v21 (`tadrib_v21.py`) يُفكّ الحكمُ على الكلمة بأعلى احتمالٍ داخل مرشَّحات علامتها (`fakk`)، والخروجُ عن
المرشَّحات مقيسٌ صفرًا على 76,863 كلمة. وهنا يُبرهَن لكلّ وزنٍ — لا على شاهد — أنّ القناعَ الصلبَ على اللوجيتس (القاعُ −∞ لما لم
ترخّصه العلامة) هو الفكُّ داخل المرشَّحات بعينه؛ فلا خروجَ بأيّ وزنٍ ولا بأيّ مسارِ تدريب، وما رفضه القانونُ لا يبلغه وزن، وكلُّ
مرشَّحٍ يبلغه وزنٌ ما (يرتّب ولا يحذف: م13)، والأوزانُ خارج المرشَّحات لا تُقرأ.

**التعريفات:** الحالاتُ الخمس بترتيب الذكر (`HALAT` في v21)؛ العلاماتُ الثماني ومرشَّحاتُها بأسطر ابن عقيل (`MURASHSHAH`)؛ الوزنُ
دالّةٌ إلى نوعٍ مجرَّدٍ `β` بمقارنةٍ `lt : β → β → Bool` كيفما كانت؛ والفكُّ `aala` أعلى القائمة، والتعادلُ للأسبق (كما يأخذ
`np.argmax` أوّلَ الأعلى). لا استيرادَ من المشروع. -/

namespace AwzanQina

/-! ## ١. الحالاتُ والعلاماتُ والمرشَّحات -/

/-- الحالاتُ الخمس: رفع، نصب، جرّ، جزم، بناء. -/
inductive Hala | raf | nasb | jarr | jazm | bina
  deriving DecidableEq, Repr

/-- ترتيبُ الذكر (ابن عقيل س406–407 ثمّ البناء؛ `HALAT` و`TARTIB_AWWAL` في v21). -/
def kull : List Hala := [.raf, .nasb, .jarr, .jazm, .bina]

/-- علامةُ آخر الصورة من حروفها وحدها (`alama` في v21)؛ و`la` ما لا حركةَ على آخره. -/
inductive Alama | damma | fatha | kasra | sukun | tanwinDamm | tanwinFath | tanwinKasr | la
  deriving DecidableEq, Repr

def alamat : List Alama := [.damma, .fatha, .kasra, .sukun, .tanwinDamm, .tanwinFath, .tanwinKasr, .la]

/-- المرشَّحاتُ بأسطر ابن عقيل (`MURASHSHAH` في v21 بترتيبه). -/
def murashshah : Alama → List Hala
  | .damma => [.raf, .bina]
  | .fatha => [.nasb, .jarr, .bina]
  | .kasra => [.jarr, .nasb, .bina]
  | .sukun => [.jazm, .bina]
  | .tanwinDamm => [.raf, .bina]
  | .tanwinFath => [.nasb, .bina]
  | .tanwinKasr => [.jarr, .bina]
  | .la => kull

/-- لا علامةَ بلا مرشَّح (خطوة: حسابٌ على الثماني). -/
theorem murashshah_ne_nil : ∀ a, murashshah a ≠ [] := by
  intro a; cases a <;> decide

/-- المرشَّحاتُ بترتيب الذكر غيرُ فارغة لكلّ علامة. -/
theorem filter_kull_ne_nil : ∀ a, kull.filter (· ∈ murashshah a) ≠ [] := by
  intro a; cases a <;> decide

/-- كلُّ علامةٍ في القائمة. -/
theorem alamat_kull : ∀ a, a ∈ alamat := by
  intro a; cases a <;> decide

/-- **البناءُ في مرشَّحات كلّ علامة** — فلا تحسم العلامةُ وحدها كلمةً (الملتبسُ 76,863 من 76,863 في v21). -/
theorem bina_fi_kull : ∀ a ∈ alamat, Hala.bina ∈ murashshah a := by decide

/-! ## ٢. الفكُّ: أعلى القائمة بوزنٍ كيفما كان -/

variable {β : Type}

/-- الاختيارُ بين اثنين: الأسبقُ إلّا أن يكون أدنى صراحةً. -/
def akhtar (lt : β → β → Bool) (w : Hala → β) (x y : Hala) : Hala := if lt (w x) (w y) then y else x

/-- أعلى القائمة بالوزن؛ الفارغةُ بلا حكم. -/
def aala (lt : β → β → Bool) (w : Hala → β) : List Hala → Option Hala
  | [] => none
  | x :: t => some (match aala lt w t with | none => x | some y => akhtar lt w x y)

theorem akhtar_mem (lt : β → β → Bool) (w : Hala → β) (x y : Hala) :
    akhtar lt w x y = x ∨ akhtar lt w x y = y := by
  unfold akhtar; split <;> simp

/-- المختارُ من القائمة (استقراء). -/
theorem aala_mem (lt : β → β → Bool) (w : Hala → β) :
    ∀ (L : List Hala) (h : Hala), aala lt w L = some h → h ∈ L
  | [], h, hh => by simp [aala] at hh
  | x :: t, h, hh => by
    simp only [aala, Option.some.injEq] at hh
    cases ht : aala lt w t with
    | none => rw [ht] at hh; change x = h at hh; subst hh; exact List.mem_cons_self
    | some y =>
      rw [ht] at hh; change akhtar lt w x y = h at hh
      rcases akhtar_mem lt w x y with h1 | h1
      · rw [h1] at hh; subst hh; exact List.mem_cons_self
      · rw [h1] at hh; subst hh; exact List.mem_cons_of_mem _ (aala_mem lt w t y ht)

/-- غيرُ الفارغة لها أعلى (خطوة). -/
theorem aala_some (lt : β → β → Bool) (w : Hala → β) :
    ∀ L : List Hala, L ≠ [] → ∃ h, aala lt w L = some h
  | [], h => absurd rfl h
  | _ :: _, _ => ⟨_, rfl⟩

/-! ## ٣. القناعُ الصلب على اللوجيتس -/

/-- ترتيبُ القاع: ما لا وزنَ له (`none` = −∞) دون كلّ ذي وزن، ولا يعلو شيئًا. -/
def ltQa (lt : β → β → Bool) : Option β → Option β → Bool
  | none, some _ => true
  | some x, some y => lt x y
  | _, _ => false

/-- القناعُ: وزنُ الحالة إن رخّصتها العلامة، والقاعُ إن لم ترخّصها. -/
def qina (w : Hala → β) (a : Alama) : Hala → Option β :=
  fun h => if h ∈ murashshah a then some (w h) else none

/-- الفكُّ داخل المرشَّحات بترتيب الذكر (`fakk` في v21: `np.argmax(np.where(allow > 0, g, -1))`). -/
def fakk (lt : β → β → Bool) (w : Hala → β) (a : Alama) : Option Hala :=
  aala lt w (kull.filter (· ∈ murashshah a))

/-- الفكُّ بالقناع: أعلى الحالات كلِّها بعد وضع القاع على غير المرخَّص. -/
def fakkQina (lt : β → β → Bool) (w : Hala → β) (a : Alama) : Option Hala :=
  aala (ltQa lt) (qina w a) kull

/-- **المتطابقةُ العامّة:** أعلى القائمة بعد القاع على ما لا يستوفي `p` هو أعلى ما يستوفي `p` منها، ما دام فيها مستوفٍ (استقراء). -/
theorem aala_qina (lt : β → β → Bool) (w : Hala → β) (p : Hala → Prop) [DecidablePred p] :
    ∀ L : List Hala, L.filter (fun h => decide (p h)) ≠ [] →
      aala (ltQa lt) (fun h => if p h then some (w h) else none) L = aala lt w (L.filter (fun h => decide (p h)))
  | [], hne => absurd rfl hne
  | x :: t, hne => by
    by_cases hx : p x
    · have hx' : decide (p x) = true := decide_eq_true hx
      rw [List.filter_cons_of_pos (p := fun h => decide (p h)) (a := x) hx'] at hne ⊢
      by_cases ht : t.filter (fun h => decide (p h)) = []
      · rw [ht]
        simp only [aala]
        cases hat : aala (ltQa lt) (fun h => if p h then some (w h) else none) t with
        | none => rfl
        | some y =>
          have hy : y ∈ t := aala_mem _ _ t y hat
          have hpy : ¬ p y := by
            intro hc
            have : y ∈ t.filter (fun h => decide (p h)) := List.mem_filter.mpr ⟨hy, decide_eq_true hc⟩
            rw [ht] at this; simp at this
          simp [akhtar, ltQa, hx, hpy]
      · have ih := aala_qina lt w p t ht
        simp only [aala]
        rw [ih]
        obtain ⟨y, hy⟩ := aala_some lt w _ ht
        rw [hy]
        have hpy : p y := of_decide_eq_true (List.mem_filter.mp (aala_mem lt w _ y hy)).2
        simp [akhtar, ltQa, hx, hpy]
    · have hx' : ¬ decide (p x) = true := by simpa using hx
      rw [List.filter_cons_of_neg (p := fun h => decide (p h)) (a := x) hx'] at hne ⊢
      have ih := aala_qina lt w p t hne
      simp only [aala]
      rw [ih]
      obtain ⟨y, hy⟩ := aala_some lt w _ hne
      rw [hy]
      have hpy : p y := of_decide_eq_true (List.mem_filter.mp (aala_mem lt w _ y hy)).2
      simp [akhtar, ltQa, hx, hpy]

/-! ## ٤. المشتقّات، لكلّ وزن -/

/-- **الفكُّ داخل المرشَّحات، لكلّ وزن** (خطوة من `aala_mem`). -/
theorem fakk_fi_murashshah (lt : β → β → Bool) (w : Hala → β) (a : Alama) (h : Hala)
    (hf : fakk lt w a = some h) : h ∈ murashshah a :=
  of_decide_eq_true (List.mem_filter.mp (aala_mem lt w _ h hf)).2

/-- **الفكُّ يحكم:** لا يترك كلمةً بلا حالة، لكلّ وزن (خطوة من `aala_some`). -/
theorem fakk_yahkum (lt : β → β → Bool) (w : Hala → β) (a : Alama) : ∃ h, fakk lt w a = some h :=
  aala_some lt w _ (filter_kull_ne_nil a)

/-- **القناعُ على اللوجيتس هو الفكُّ داخل المرشَّحات بعينه، لكلّ وزن** (خطوة من `aala_qina`). -/
theorem qina_eq_fakk (lt : β → β → Bool) (w : Hala → β) (a : Alama) : fakkQina lt w a = fakk lt w a :=
  aala_qina lt w (· ∈ murashshah a) kull (filter_kull_ne_nil a)

/-- **لا خروج:** الفكُّ بالقناع داخل المرشَّحات، لكلّ وزن. -/
theorem qina_la_yakhruj (lt : β → β → Bool) (w : Hala → β) (a : Alama) (h : Hala)
    (hf : fakkQina lt w a = some h) : h ∈ murashshah a :=
  fakk_fi_murashshah lt w a h (qina_eq_fakk lt w a ▸ hf)

/-- **التدريبُ لا يخرق:** مسارُ أوزانٍ كيفما تغيّر بالتدرّج، مخرجُ كلّ خطوةٍ منه داخل المرشَّحات. -/
theorem tadrib_la_yakhriq (lt : β → β → Bool) (ws : Nat → Hala → β) (a : Alama) :
    ∀ (n : Nat) (h : Hala), fakkQina lt (ws n) a = some h → h ∈ murashshah a :=
  fun n h hf => qina_la_yakhruj lt (ws n) a h hf

/-- **ما رفضه القانونُ لا يبلغه وزن:** الذهبُ خارج المرشَّحات (1,582 في v21) لا يصيبه تدريبٌ — فمراجعتُه بالشاهد لا بالتليين. -/
theorem marfud_la_yublagh (lt : β → β → Bool) (w : Hala → β) (a : Alama) (g : Hala) (hg : g ∉ murashshah a) :
    fakkQina lt w a ≠ some g :=
  fun hf => hg (qina_la_yakhruj lt w a g hf)

/-- الوزنُ الدالُّ على حالة: واحدٌ عندها وصفرٌ عند غيرها. -/
def dalil (h : Hala) : Hala → Nat := fun x => if x = h then 1 else 0

/-- كلُّ مرشَّحٍ يبلغه وزنُه الدالّ (حسابٌ على الثماني والخمس). -/
theorem la_yahdhif_shahid : ∀ a ∈ alamat, ∀ h ∈ murashshah a, fakk Nat.blt (dalil h) a = some h := by decide

/-- **لا حذف:** كلُّ مرشَّحٍ يبلغه وزنٌ ما — القناعُ يرتّب ولا يحذف (م13). -/
theorem la_yahdhif (a : Alama) (h : Hala) (hh : h ∈ murashshah a) : ∃ w : Hala → Nat, fakk Nat.blt w a = some h :=
  ⟨dalil h, la_yahdhif_shahid a (alamat_kull a) h hh⟩

/-- غيرُ المرخَّص في القاع بأيّ وزن (خطوة). -/
theorem qina_qa (w : Hala → β) (a : Alama) (h : Hala) (hh : h ∉ murashshah a) : qina w a h = none := by
  simp [qina, hh]

/-- **الأوزانُ خارج المرشَّحات لا تُقرأ:** وزنان يتّفقان على المرشَّحات قناعُهما واحد — نظيرُ تصفير التدرّج إلى غير المرخَّص. -/
theorem qina_mustaqill (w w' : Hala → β) (a : Alama) (hw : ∀ h ∈ murashshah a, w h = w' h) : qina w a = qina w' a := by
  funext h
  by_cases hh : h ∈ murashshah a
  · simp [qina, hh, hw h hh]
  · simp [qina, hh]

/-- ومنه: الفكُّ بالقناع لا يتغيّر بتغيير الأوزان خارج المرشَّحات. -/
theorem fakk_mustaqill (lt : β → β → Bool) (w w' : Hala → β) (a : Alama) (hw : ∀ h ∈ murashshah a, w h = w' h) :
    fakkQina lt w a = fakkQina lt w' a := by
  unfold fakkQina; rw [qina_mustaqill w w' a hw]

end AwzanQina
