import Awzan.AwzanTarkib

/-!
# شجرةُ الإسناد متعدّدةُ النطاقات: مولِّدٌ أدنى واحد، وترخيصٌ متدرّج، وسلسلةُ الضرورة فوق الدالّ (v21)

**المولِّد:** ضمٌّ ثنائيٌّ واحد بنسبةٍ (`damm`) فوق ورقةٍ لها خاناتٌ ومفهوم. لا قائمةَ قوالب: «وقد تكون الجملة صغرى وكبرى
باعتبارين نحو زيد أبوه غلامه منطلق» (مغني اللبيب المختوم س8813)، فالكبرى والصغرى سِمتان محسوبتان (`kubra`، `sughra`).

**الطبقات بترتيبها** (لا يُرى ما فوق طبقةٍ سقطت): اللفظ (قانون 116 على خانات كلّ ورقة) ← التصوّر (المسندُ إليه اسمٌ،
والمسندُ ما له معنًى في نفسه أو شبهُ جملةٍ متعلّقٌ بـ«كائن أو استقرّ»، ابن عقيل المختوم س1528) ← الابتداء («ولا يجوز الابتدا
بالنكرة ما لم تفد»، س1569) ← الربط («ومفردا يأتي ويأتي جمله حاوية معنى الذي سيقت له»، س1466) ← المعلومات السابقة
(«ولا يكون اسم زمان خبرا عن جثّة»، س1556؛ «وكلّ وقتٍ قابلٌ ذاك وما يقبله المكان إلّا مبهما»، س3972) ← الحكم.

**الحكم ثلاثيّ:** حقيقة، أو مجازٌ بعلاقةٍ مسجَّلةٍ لدعواها (نسقُ `Aql.AlaqaMajaz` في Mashru: لا مجازَ بلا شاهدٍ مسجَّل)،
أو «لا حكم» بطبقته وسببه. **والزمانُ والمكان:** «والفاء للترتيب باتصال وثمّ للترتيب بانفصال» (س6470)، والواو لا ترتيب.

**المنقول عن المصادر:** الأسطرُ المذكورة. **المعلَن منّي:** تمثيلُها دوالَّ هنا. **ولا يُقال «مبرهنٌ على اللغة»** (م17).
-/

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 400000000

namespace AwzanIsnad
open A116

/-! ## ١. النِّسَبُ والمفهومُ والشجرة -/

/-- العطف: الواو لمطلق الجمع، والفاء للترتيب باتّصال، وثمّ للترتيب بانفصال (س6470). -/
inductive Atf where
  | wa | fa | thumma
  deriving DecidableEq, Repr

/-- القيد: مفعول، حال، ظرف، نعت. -/
inductive Qayd where
  | maful | hal | zarf | naat
  deriving DecidableEq, Repr

/-- النِّسَب: الإسناديّة، والتقييديّة، والإضافيّة («التضمينيّة» اسمٌ آخر عند المالك، خارطة Mashru س127)، والعطف. -/
inductive Nisba where
  | isnad
  | taqyid (q : Qayd)
  | idafa
  | atf (w : Atf)
  deriving DecidableEq, Repr

/-- مكانُ الاسم: لا مكان، أو مبهم (الجهاتُ والمقادير: القطر المختوم س297–300، ابن عقيل س3972–3979)، أو مختصّ. -/
inductive Makan where
  | la | mubham | mukhtass
  deriving DecidableEq, Repr

/-- مفهومُ الورقة من المعلومات السابقة: القسم، والتعريف، والحسّ (جثّةٌ محسوسة أو معقول)، والحدث، والزمان، والمكان. -/
structure Mafhum where
  qism : Tarkib.Qism
  marifa : Bool
  mahsus : Bool
  hadath : Bool
  zaman : Bool
  makan : Makan
  deriving DecidableEq, Repr

/-- الشجرة: ورقةٌ بخاناتها (ترتيبُ المالك) ومفهومها، أو ضمٌّ بنسبةٍ بين طرفين، مع علَم الرابط وعلَم التقديم.
في الإسناد: `a` المسندُ إليه و`b` المسند، و`taqdim` أنّ المسندَ مقدَّمٌ لفظًا (الفعلُ قبل فاعله، أو الخبرُ المقدَّم). -/
inductive Shajara where
  | waraqa (khanat : List Nat) (m : Mafhum)
  | damm (n : Nisba) (a b : Shajara) (rabit taqdim : Bool)
  deriving DecidableEq, Repr

namespace Shajara

/-- رأسُ الشجرة: مفهومُ أوّل طرفيها. -/
def ras : Shajara → Mafhum
  | waraqa _ m => m
  | damm _ a _ _ _ => a.ras

/-- جملةٌ: رأسُها إسناد. -/
def jumla : Shajara → Bool
  | damm .isnad _ _ _ _ => true
  | _ => false

/-- شبهُ جملة: جارٌّ (حرف) ومجرور. -/
def shibh : Shajara → Bool
  | damm .idafa a _ _ _ => a.ras.qism == .harf
  | _ => false

/-- العمق. -/
def umq : Shajara → Nat
  | waraqa _ _ => 0
  | damm _ a b _ _ => max a.umq b.umq + 1

/-- الأوراقُ بترتيبها النصّيّ (المقدَّمُ يسبق). -/
def awraq : Shajara → List (List Nat × Mafhum)
  | waraqa k m => [(k, m)]
  | damm _ a b _ q => if q then b.awraq ++ a.awraq else a.awraq ++ b.awraq

/-- مسندُ الإسناد إن كان: فالصغرى ما وقع مسندًا لإسناد («والصغرى هي المبنية على المبتدأ»، المغني س8812). -/
def musnad : Shajara → Option Shajara
  | damm .isnad _ b _ _ => some b
  | _ => none

/-- الكبرى: إسنادٌ مسندُه جملة («الكبرى هي الاسمية التي خبرها جملة»، المغني س8811). -/
def kubra : Shajara → Bool
  | damm .isnad _ b _ _ => b.jumla
  | _ => false

end Shajara

/-! ## ٢. الطبقاتُ والحكم -/

/-- الطبقات بترتيبها. -/
inductive Tabaqa where
  | lafz | tasawwur | ibtida | rabt | malumat
  deriving DecidableEq, Repr

/-- الحكم: حقيقة، أو مجازٌ بعلاقةٍ مسجَّلة، أو «لا حكم» بطبقته وسببه. -/
inductive Hukm where
  | haqiqa
  | majaz (alaqa : String)
  | laHukm (t : Tabaqa) (sabab : String)
  deriving DecidableEq, Repr

open Shajara

/-- اللفظ: كلُّ ورقةٍ يرخّصها قانونُ 116 وقفًا (`AwzanQawanin.finalWaqf` بعد `AwzanTarkib.jary`). -/
def lafzB : Shajara → Bool
  | waraqa k _ => AwzanQawanin.finalWaqf (AwzanTarkib.jary 0 (AwzanMughlaq.slgeW k))
  | damm _ a b _ _ => lafzB a && lafzB b

/-- الشرطُ المحلّيّ للتصوّر: المسندُ إليه اسم، والمسندُ اسمٌ أو فعلٌ أو جملةٌ أو شبهُ جملة؛ والمضافُ إليه اسم أو جملةٌ بعد
اسم زمان؛ والقيدُ والمعطوفُ لا يكونان حرفًا وحده. -/
def tasawwurM : Nisba → Shajara → Shajara → Bool
  | .isnad, a, b => a.ras.qism == .ism && (b.ras.qism != .harf || b.shibh)
  | .idafa, a, b => (a.ras.qism != .fil) && (b.ras.qism == .ism || (b.jumla && a.ras.zaman))
  | .taqyid _, _, b => b.ras.qism != .harf || b.shibh || b.jumla
  | .atf _, a, b => a.jumla == b.jumla

/-- المسوِّغ (س1569): المسندُ إليه معرفة، أو مخصَّصٌ بوصفٍ أو إضافة، أو الخبرُ شبهُ جملةٍ مقدَّم («كعند زيدٍ نمره»).
والإسنادُ الفعليّ لا يُشترط فيه. -/
def ibtidaM : Nisba → Shajara → Shajara → Bool → Bool
  | .isnad, a, b, q =>
      b.ras.qism == .fil || a.ras.marifa ||
      (match a with
       | damm (.taqyid .naat) _ _ _ _ => true
       | damm .idafa _ _ _ _ => true
       | _ => false) ||
      (q && b.shibh)
  | _, _, _, _ => true

/-- الربط (س1466): الجملةُ الواقعةُ خبرًا أو قيدًا (حالًا أو نعتًا) فيها رابط. -/
def rabtM : Nisba → Shajara → Bool → Bool
  | .isnad, b, r => !b.jumla || r
  | .taqyid .hal, b, r => !b.jumla || r
  | .taqyid .naat, b, r => !b.jumla || r
  | _, _, _ => true

/-- المانعُ من المعلومات السابقة: اسمُ زمانٍ خبرًا عن جثّة (س1556)، والمكانُ المختصُّ ظرفًا (س3972). -/
def maniM : Nisba → Shajara → Shajara → Option String
  | .isnad, a, b =>
      if b.ras.zaman && b.ras.qism == .ism && !b.jumla && a.ras.mahsus then some "س1556: اسمُ زمانٍ خبرٌ عن جثّة" else none
  | .taqyid .zarf, _, b =>
      if !b.ras.zaman && b.ras.makan == .mukhtass then some "س3972: المكانُ المختصّ لا يُنصب ظرفًا" else none
  | _, _, _ => none

/-- كلُّ عقدةٍ في الشجرة تستوفي الشرطَ المحلّيّ `p`. -/
def kullAqd (p : Nisba → Shajara → Shajara → Bool → Bool → Bool) : Shajara → Bool
  | waraqa _ _ => true
  | damm n a b r q => p n a b r q && kullAqd p a && kullAqd p b

/-- أوّلُ مانعٍ في الشجرة (قبل الجذر ما تحته). -/
def awwalMani : Shajara → Option String
  | waraqa _ _ => none
  | damm n a b _ _ => (awwalMani a).or ((awwalMani b).or (maniM n a b))

/-- سجلُّ علاقات المجاز: دعوى المانع مقرونةً باسم العلاقة (نسقُ `Aql.AlaqaMajaz`: شاهدٌ مسجَّلٌ لدعواها). -/
abbrev Sijill := List (String × String)

/-- **الحكم المتدرّج** على الشجرة كلّها: أوّلُ طبقةٍ تسقط في أيّ عقدةٍ هي السبب. -/
def hukm (s : Sijill) (t : Shajara) : Hukm :=
  if !lafzB t then .laHukm .lafz "قانون116"
  else if !kullAqd (fun n a b _ _ => tasawwurM n a b) t then .laHukm .tasawwur "قسمُ الطرف"
  else if !kullAqd (fun n a b _ q => ibtidaM n a b q) t then .laHukm .ibtida "س1569: نكرةٌ بلا مسوِّغ"
  else if !kullAqd (fun n _ b r _ => rabtM n b r) t then .laHukm .rabt "س1466: جملةٌ بلا رابط"
  else match awwalMani t with
    | none => .haqiqa
    | some m => match s.lookup m with
      | some alaqa => .majaz alaqa
      | none => .laHukm .malumat m

def murakhkhas (s : Sijill) (t : Shajara) : Bool := hukm s t == .haqiqa

/-! ## ٣. التدرّجُ والوراثةُ والحدّ الأدنى المكتمل -/

/-- **التدرّج**: ما سقط في اللفظ سقط به، أيًّا كانت الطبقاتُ فوقه. -/
theorem hukm_lafz_awwalan (s : Sijill) (t : Shajara) (h : lafzB t = false) :
    hukm s t = .laHukm .lafz "قانون116" := by
  simp [hukm, h]

/-- الترخيصُ حقيقةً قيمةً منطقيّة: كلُّ الطبقات قائمةٌ ولا مانع. -/
def rukhsaB (t : Shajara) : Bool :=
  lafzB t && kullAqd (fun n a b _ _ => tasawwurM n a b) t && kullAqd (fun n a b _ q => ibtidaM n a b q) t &&
  kullAqd (fun n _ b r _ => rabtM n b r) t && (awwalMani t).isNone

theorem hukm_haqiqa_iff (s : Sijill) (t : Shajara) : hukm s t = .haqiqa ↔ rukhsaB t = true := by
  unfold hukm rukhsaB
  cases lafzB t <;> cases kullAqd (fun n a b _ _ => tasawwurM n a b) t <;>
    cases kullAqd (fun n a b _ q => ibtidaM n a b q) t <;> cases kullAqd (fun n _ b r _ => rabtM n b r) t <;>
    simp
  cases awwalMani t with
  | none => simp
  | some m => cases h : s.lookup m <;> simp [h]

/-- **الوراثة إلى الأجزاء**: إن كانت الشجرةُ حقيقةً فكلُّ جزءٍ منها حقيقة — فكلُّ مرخَّصٍ يتحلّل إلى وحداتٍ دنيا مرخَّصة. -/
theorem haqiqa_ajza (s : Sijill) (n : Nisba) (a b : Shajara) (r q : Bool)
    (h : hukm s (.damm n a b r q) = .haqiqa) : hukm s a = .haqiqa ∧ hukm s b = .haqiqa := by
  rw [hukm_haqiqa_iff] at h
  rw [hukm_haqiqa_iff, hukm_haqiqa_iff]
  simp only [rukhsaB, lafzB, kullAqd, awwalMani, Bool.and_eq_true] at h ⊢
  obtain ⟨⟨⟨⟨⟨h1a, h1b⟩, ⟨_, h2a⟩, h2b⟩, ⟨_, h3a⟩, h3b⟩, ⟨_, h4a⟩, h4b⟩, h5⟩ := h
  cases ea : awwalMani a with
  | some x => rw [ea] at h5; simp at h5
  | none =>
    cases eb : awwalMani b with
    | some x => rw [ea, eb] at h5; simp at h5
    | none => exact ⟨⟨⟨⟨⟨h1a, h2a⟩, h3a⟩, h4a⟩, rfl⟩, ⟨⟨⟨⟨h1b, h2b⟩, h3b⟩, h4b⟩, rfl⟩⟩

/-! ## ٤. لا حصرَ في قائمة: النطاقاتُ بلا حدّ -/

/-- ورقةٌ اسميّةٌ معرفةٌ محسوسة (خاناتُها لفظٌ مرخَّص: «زَيْدٌ» ترتيبَ المالك). -/
def zayd : Shajara :=
  .waraqa [4 * 10 + 0, 4 * 27 + 3, 4 * 7 + 1, 4 * 24 + 3] ⟨.ism, true, true, false, false, .la⟩

/-- ورقةٌ اسميّةٌ وصفٌ نكرة («قَائِمٌ»). -/
def qaim : Shajara :=
  .waraqa [4 * 20 + 0, 4 * 0 + 3, 4 * 28 + 2, 4 * 23 + 1, 4 * 24 + 3] ⟨.ism, false, true, false, false, .la⟩

/-- **الكبرى بالعمق `k`**: «زيدٌ زيدٌ … قائمٌ» بنطاقاتٍ متداخلة، كلٌّ منها برابط (نسقُ مثال المغني). -/
def kubraBi : Nat → Shajara
  | 0 => .damm .isnad zayd qaim false false
  | k + 1 => .damm .isnad zayd (kubraBi k) true false

theorem umq_kubraBi (k : Nat) : (kubraBi k).umq = k + 1 := by
  induction k with
  | zero => decide
  | succ k ih =>
    show max zayd.umq (kubraBi k).umq + 1 = k + 1 + 1
    rw [ih]; simp [zayd, Shajara.umq]

theorem lafz_zayd_qaim : lafzB zayd = true ∧ lafzB qaim = true := by decide +kernel

theorem kubraBi_haqiqa (s : Sijill) (k : Nat) : hukm s (kubraBi k) = .haqiqa := by
  rw [hukm_haqiqa_iff]
  have hz := lafz_zayd_qaim
  induction k with
  | zero => decide +kernel
  | succ k ih =>
    simp only [rukhsaB, Bool.and_eq_true] at ih ⊢
    obtain ⟨⟨⟨⟨i1, i2⟩, i3⟩, i4⟩, i5⟩ := ih
    have hz2 : kullAqd (fun n a b _ _ => tasawwurM n a b) zayd = true ∧ kullAqd (fun n a b _ q => ibtidaM n a b q) zayd = true ∧
        kullAqd (fun n _ b r _ => rabtM n b r) zayd = true ∧ awwalMani zayd = none := by decide
    refine ⟨⟨⟨⟨?_, ?_⟩, ?_⟩, ?_⟩, ?_⟩
    · simp [kubraBi, lafzB, hz.1, i1]
    · simp only [kubraBi, kullAqd, i2, hz2.1, Bool.and_true]
      cases k <;> rfl
    · simp only [kubraBi, kullAqd, i3, hz2.2.1, Bool.and_true]
      cases k <;> rfl
    · simp only [kubraBi, kullAqd, i4, hz2.2.2.1, Bool.and_true]
      cases k <;> rfl
    · simp only [kubraBi, awwalMani, hz2.2.2.2, Option.none_or]
      cases e : awwalMani (kubraBi k) with
      | some x => rw [e] at i5; simp at i5
      | none => cases k <;> rfl

/-- **لا حصر**: لكلّ قائمةٍ منتهيةٍ من الأشجار — مهما كانت قوالبُها — شجرةٌ مرخَّصةٌ حقيقةً ليست فيها. -/
theorem le_sum_of_mem' : ∀ (l : List Nat) (a : Nat), a ∈ l → a ≤ l.sum
  | [], a, h => by simp at h
  | x :: l, a, h => by
    simp only [List.mem_cons] at h
    simp only [List.sum_cons]
    rcases h with rfl | h
    · omega
    · have := le_sum_of_mem' l a h; omega

theorem la_hasr (s : Sijill) (L : List Shajara) : ∃ t, hukm s t = .haqiqa ∧ t ∉ L := by
  refine ⟨kubraBi (L.map Shajara.umq).sum, kubraBi_haqiqa s _, ?_⟩
  intro hm
  have hle : (kubraBi (L.map Shajara.umq).sum).umq ≤ (L.map Shajara.umq).sum :=
    le_sum_of_mem' _ _ (List.mem_map_of_mem hm)
  rw [umq_kubraBi] at hle
  omega

/-- **«صغرى وكبرى باعتبارين»** (المغني س8813): في «زيدٌ أبوه غلامُه منطلق» الكلُّ كبرى لا غير، و«غلامُه منطلق» صغرى لا غير،
و«أبوه غلامُه منطلق» كبرى باعتبار ما بعده وصغرى باعتبار الجملة — على الشاهد `kubraBi 2`. -/
theorem baitibarayn :
    (kubraBi 2).kubra = true ∧ (kubraBi 1).kubra = true ∧ (kubraBi 0).kubra = false ∧
    (kubraBi 2).musnad = some (kubraBi 1) ∧ (kubraBi 1).musnad = some (kubraBi 0) := by
  decide

/-! ## ٥. التتابعُ الزمانيّ -/

/-- مواضعُ الأحداث (أوراقٌ مفهومُها حدث) بترقيمٍ نصّيٍّ يبدأ من `i`. -/
def ahdath : Nat → Shajara → List Nat
  | i, .waraqa _ m => if m.hadath then [i] else []
  | i, .damm _ a b _ q =>
      if q then ahdath (i + b.awraq.length) a ++ ahdath i b else ahdath i a ++ ahdath (i + a.awraq.length) b

/-- أزواجُ «قبل»: في العطف بالفاء أو ثمّ، كلُّ حدثٍ في المعطوف عليه قبل كلّ حدثٍ في المعطوف. -/
def qabl : Nat → Shajara → List (Nat × Nat)
  | _, .waraqa _ _ => []
  | i, .damm n a b _ q =>
      if q then qabl (i + b.awraq.length) a ++ qabl i b
      else
        (match n with
          | .atf .fa | .atf .thumma =>
              (ahdath i a).flatMap fun x => (ahdath (i + a.awraq.length) b).map fun y => (x, y)
          | _ => []) ++ qabl i a ++ qabl (i + a.awraq.length) b

theorem length_awraq_damm (n : Nisba) (a b : Shajara) (r q : Bool) :
    (Shajara.damm n a b r q).awraq.length = a.awraq.length + b.awraq.length := by
  cases q <;> simp [Shajara.awraq] <;> omega

theorem ahdath_range : ∀ (t : Shajara) (i : Nat), ∀ x ∈ ahdath i t, i ≤ x ∧ x < i + t.awraq.length
  | .waraqa _ m, i, x, hx => by
    simp only [ahdath] at hx
    split at hx
    · simp at hx; simp [Shajara.awraq, hx]
    · simp at hx
  | .damm n a b r q, i, x, hx => by
    rw [length_awraq_damm]
    have ha := ahdath_range a; have hb := ahdath_range b
    cases q with
    | true =>
      simp only [ahdath, ↓reduceIte, List.mem_append] at hx
      rcases hx with h | h
      · have := ha _ x h; omega
      · have := hb _ x h; omega
    | false =>
      simp only [ahdath, Bool.false_eq_true, ↓reduceIte, List.mem_append] at hx
      rcases hx with h | h
      · have := ha _ x h; omega
      · have := hb _ x h; omega

/-- **قانونُ التتابع الزمانيّ**: كلُّ «قبل» من نصّ الشجرة يسير من موضعٍ أسبق إلى موضعٍ ألحق داخلها؛ فالعلاقةُ لا ترتدّ
على نفسها ولا تدور (ترتيبٌ صارم)، والواو لا تُحدث «قبل». -/
theorem qabl_tartib : ∀ (t : Shajara) (i : Nat), ∀ p ∈ qabl i t,
    p.1 < p.2 ∧ i ≤ p.1 ∧ p.2 < i + t.awraq.length
  | .waraqa _ _, i, p, hp => by simp [qabl] at hp
  | .damm n a b r q, i, p, hp => by
    rw [length_awraq_damm]
    have iha := qabl_tartib a; have ihb := qabl_tartib b
    cases q with
    | true =>
      simp only [qabl, ↓reduceIte, List.mem_append] at hp
      rcases hp with h | h
      · have := iha _ p h; omega
      · have := ihb _ p h; omega
    | false =>
      simp only [qabl, Bool.false_eq_true, ↓reduceIte, List.mem_append] at hp
      rcases hp with (h | h) | h
      · have key : ∀ x ∈ ahdath i a, ∀ y ∈ ahdath (i + a.awraq.length) b, x < y ∧ i ≤ x ∧
            y < i + (a.awraq.length + b.awraq.length) := by
          intro x hx y hy
          have h1 := ahdath_range a i x hx
          have h2 := ahdath_range b _ y hy
          omega
        cases n with
        | atf w =>
          cases w with
          | wa => simp at h
          | fa =>
            simp only [List.mem_flatMap, List.mem_map] at h
            obtain ⟨x, hx, y, hy, rfl⟩ := h
            exact key x hx y hy
          | thumma =>
            simp only [List.mem_flatMap, List.mem_map] at h
            obtain ⟨x, hx, y, hy, rfl⟩ := h
            exact key x hx y hy
        | isnad => simp at h
        | taqyid _ => simp at h
        | idafa => simp at h
      · have := iha _ p h; omega
      · have := ihb _ p h; omega

theorem qabl_la_yartadd (t : Shajara) (i x : Nat) : (x, x) ∉ qabl i t := by
  intro h
  have := qabl_tartib t i _ h
  omega

/-! ## ٦. الشواهد: السحبُ والردّ وأصغرُ ما يحفظ الحكم -/

/-- الشاهد: مؤيِّدٌ لواقع الدعوى أو رادٌّ لها، باسمه. -/
structure Shahid where
  ism : String
  muayyid : Bool
  deriving DecidableEq, Repr

/-- مراتبُ المخرج الثلاث (م15): من حيث هي ⊂ معلومة ⊂ مفهوم. -/
inductive Martaba where
  | minHaythuHiya | maluma | mafhum
  deriving DecidableEq, Repr

def Martaba.rutba : Martaba → Nat
  | .minHaythuHiya => 0 | .maluma => 1 | .mafhum => 2

/-- رتبةُ الحكم المرخَّص: مفهومٌ إن أيّده شاهدٌ ولم يردّه شاهد؛ ومعلومةٌ إن رُخّص بلا شاهدٍ أو رُدّ؛ وما لم يُرخَّص فمن حيث هو. -/
def martaba (h : Hukm) (W : List Shahid) : Martaba :=
  match h with
  | .haqiqa => if W.any (·.muayyid) && !W.any (!·.muayyid) then .mafhum else .maluma
  | .majaz _ => .maluma
  | .laHukm _ _ => .minHaythuHiya

/-- **السحب لا يرفع**: سحبُ شواهد مؤيِّدةٍ (مع إبقاء الرادّة) لا يرفع الرتبة. -/
theorem sahb_la_yarfa (h : Hukm) (W V : List Shahid) (hV : ∀ w ∈ V, w ∈ W)
    (hradd : ∀ w ∈ W, w.muayyid = false → w ∈ V) : (martaba h V).rutba ≤ (martaba h W).rutba := by
  cases h with
  | majaz _ => simp [martaba]
  | laHukm _ _ => simp [martaba]
  | haqiqa =>
    by_cases hv : (V.any (·.muayyid) && !V.any (fun w => !w.muayyid)) = true
    · have hw : (W.any (·.muayyid) && !W.any (fun w => !w.muayyid)) = true := by
        simp only [Bool.and_eq_true, Bool.not_eq_true', List.any_eq_true, List.any_eq_false] at hv ⊢
        obtain ⟨⟨w, hw1, hw2⟩, hn⟩ := hv
        refine ⟨⟨w, hV w hw1, hw2⟩, fun x hx => ?_⟩
        cases hxm : x.muayyid with
        | true => simp
        | false => have := hn x (hradd x hx hxm); simp [hxm] at this
      simp only [martaba, hv, hw, ↓reduceIte, Martaba.rutba, Nat.le_refl]
    · have e1 : martaba .haqiqa V = .maluma := by simp only [martaba, hv, Bool.false_eq_true, ↓reduceIte]
      rw [e1]
      simp only [martaba]
      by_cases hw : (W.any (·.muayyid) && !W.any (fun w => !w.muayyid)) = true
      · simp only [hw, ↓reduceIte]; decide
      · simp only [hw, Bool.false_eq_true, ↓reduceIte]; decide

/-- **الردّ يُنزل**: شاهدٌ رادٌّ واحد يُنزل المفهومَ إلى معلومة، أيًّا كانت المؤيِّدات. -/
theorem radd_yunzil (W : List Shahid) (w : Shahid) (hw : w.muayyid = false) :
    martaba .haqiqa (w :: W) = .maluma := by
  simp [martaba, hw]

/-- **أصغرُ ما يحفظ المفهوم شاهدٌ واحد**: إن كان مفهومًا فشاهدٌ مؤيِّدٌ منه وحده يكفي، ولا مفهومَ بلا شاهد. -/
theorem adna_shahid (W : List Shahid) (h : martaba .haqiqa W = .mafhum) :
    (∃ w ∈ W, martaba .haqiqa [w] = .mafhum) ∧ martaba .haqiqa [] ≠ .mafhum := by
  refine ⟨?_, by simp [martaba]⟩
  simp only [martaba] at h
  split at h
  · rename_i hc
    simp only [Bool.and_eq_true, List.any_eq_true] at hc
    obtain ⟨⟨w, hw, hm⟩, _⟩ := hc
    exact ⟨w, hw, by simp [martaba, hm]⟩
  · cases h

/-! ## ٧. سلسلةُ الضرورة فوق الدالّ: «الدرجةُ وحدها لا تكفي، فيلزم ما فوقها» (نسقُ `SLGE.Law` في Mashru) -/

/-- الدرجةُ `D` لا تكفي لحساب `f` إذا اتّفق مُدخلان فيها واختلفا في `f`. -/
def laTakfi {α β γ : Type} (D : α → β) (f : α → γ) : Prop := ∃ x y, D x = D y ∧ f x ≠ f y

/-- **الإلجاء**: ما لا تكفي له الدرجة لا تحسبه أيُّ دالّةٍ فيها — فيلزم قراءةُ ما فوقها. -/
theorem iljaa {α β γ : Type} (D : α → β) (f : α → γ) (h : laTakfi D f) : ¬ ∃ g : β → γ, ∀ x, f x = g (D x) := by
  rintro ⟨g, hg⟩
  obtain ⟨x, y, hxy, hne⟩ := h
  exact hne (by rw [hg x, hg y, hxy])

/-- «زيدٌ أبوه قائم» برابطٍ أو بدونه («أَبُوهُ»: ء ب و ه). -/
def zaydJumla (r : Bool) : Shajara :=
  .damm .isnad zayd (.damm .isnad (.waraqa [4 * 28 + 0, 4 * 1 + 1, 4 * 26 + 3, 4 * 25 + 1] ⟨.ism, true, true, false, false, .la⟩) qaim false false) r false

/-- «اليومَ» و«القتالُ» بصورة الابتداء (همزةُ الوصل مفتوحة، كما تقرؤها البوّابة). -/
def yawm : Shajara := .waraqa [4 * 28 + 0, 4 * 22 + 3, 4 * 27 + 0, 4 * 26 + 3, 4 * 23 + 0] ⟨.ism, true, false, false, true, .la⟩
def qital : Shajara := .waraqa [4 * 28 + 0, 4 * 22 + 3, 4 * 20 + 2, 4 * 2 + 0, 4 * 0 + 3, 4 * 22 + 1] ⟨.ism, true, false, true, false, .la⟩

/-- «جَلَسَ» مقيَّدًا بظرف: «أَمَامَ» (مبهم) أو «مَسْجِدًا» (مختصّ). -/
def jalasa : Shajara := .waraqa [4 * 4 + 0, 4 * 22 + 0, 4 * 11 + 0] ⟨.fil, false, false, true, false, .la⟩
def amam : Shajara := .waraqa [4 * 28 + 0, 4 * 23 + 0, 4 * 0 + 3, 4 * 23 + 0] ⟨.ism, false, true, false, false, .mubham⟩
def masjid : Shajara := .waraqa [4 * 23 + 0, 4 * 11 + 3, 4 * 4 + 2, 4 * 7 + 0, 4 * 24 + 3] ⟨.ism, false, true, false, false, .mukhtass⟩

def zarfFi (m : Makan) : Shajara :=
  .damm (.taqyid .zarf) jalasa (if m == .mukhtass then masjid else amam) false false

/-- هيكلُ الشجرة بعد محو الخانات وتعديل المفهوم بـ`f`: ما تراه درجةٌ دون المعلومات السابقة. -/
def haykal (f : Mafhum → Mafhum) : Shajara → Shajara
  | .waraqa _ m => .waraqa [] (f m)
  | .damm n a b r q => .damm n (haykal f a) (haykal f b) r q

/-- **الربطُ درجةٌ لازمة**: شجرتان لا تختلفان إلّا بالرابط، وحكمُهما مختلف (س1466). -/
theorem darura_rabt : hukm [] (zaydJumla true) = .haqiqa ∧
    hukm [] (zaydJumla false) = .laHukm .rabt "س1466: جملةٌ بلا رابط" := by decide +kernel

/-- **المعلوماتُ السابقة درجةٌ لازمة**: «القتالُ اليومَ» و«زيدٌ اليومَ» بنيةً واحدة، والحكمُ يختلف بجنس المسند إليه (س1556). -/
theorem darura_malumat : hukm [] (.damm .isnad qital yawm false false) = .haqiqa ∧
    hukm [] (.damm .isnad zayd yawm false false) = .laHukm .malumat "س1556: اسمُ زمانٍ خبرٌ عن جثّة" := by decide +kernel

/-- **صفةُ المكان درجةٌ لازمة**: الفعلُ والاسمُ والقيدُ واحد، والمبهمُ يُنصب ظرفًا والمختصُّ لا (س3972). -/
theorem darura_makan : hukm [] (zarfFi .mubham) = .haqiqa ∧
    hukm [] (zarfFi .mukhtass) = .laHukm .malumat "س3972: المكانُ المختصّ لا يُنصب ظرفًا" := by decide +kernel

/-- **العطفُ درجةٌ لازمة للزمان**: الأوراقُ وترتيبُها واحد، والفاءُ تُحدث «قبل» والواو لا (س6470). -/
theorem darura_zaman :
    qabl 0 (.damm (.atf .fa) (zarfFi .mubham) (zarfFi .mubham) false false) = [(0, 2)] ∧
    qabl 0 (.damm (.atf .wa) (zarfFi .mubham) (zarfFi .mubham) false false) = [] := by decide

/-- **الواقعُ درجةٌ لازمة للرتبة**: الحكمُ واحد، والشاهدُ يفصل المفهومَ عن المعلومة (م16). -/
theorem darura_shahid : martaba .haqiqa [⟨"شاهد", true⟩] = .mafhum ∧ martaba .haqiqa [] = .maluma := by decide

/-- **المجازُ لا يصدر بلا علاقةٍ مسجَّلة**: بسجلٍّ فارغ لا مجاز، وبعلاقةٍ مسجَّلةٍ لدعوى المانع نفسِه يصدر. -/
theorem majaz_bi_sijill :
    (∀ a, hukm [] (zarfFi .mukhtass) ≠ .majaz a) ∧
    hukm [("س3972: المكانُ المختصّ لا يُنصب ظرفًا", "علاقةُ اختبار")] (zarfFi .mukhtass) = .majaz "علاقةُ اختبار" := by
  refine ⟨fun a => ?_, ?_⟩
  · have : hukm [] (zarfFi .mukhtass) = .laHukm .malumat "س3972: المكانُ المختصّ لا يُنصب ظرفًا" := by decide +kernel
    rw [this]; simp
  · decide +kernel

/-- كلُّ ضرورةٍ أعلاه إلجاءٌ بالمعنى العامّ: الطبقةُ التي تحتها لا تحسبها. -/
theorem darura_iljaa :
    laTakfi (fun r : Bool => (zaydJumla r).awraq) (fun r => hukm [] (zaydJumla r)) ∧
    laTakfi (fun m : Makan => haykal (fun x => { x with makan := .la }) (zarfFi m)) (fun m => hukm [] (zarfFi m)) ∧
    laTakfi (fun t : Shajara => haykal (fun x => { x with mahsus := false, hadath := false }) t) (hukm []) := by
  refine ⟨⟨true, false, rfl, ?_⟩, ⟨.mubham, .mukhtass, by decide, ?_⟩,
    ⟨.damm .isnad qital yawm false false, .damm .isnad zayd yawm false false, by decide, ?_⟩⟩ <;> decide +kernel

/-- **الابتداءُ درجةٌ لازمة**: الطرفان أنفسُهما، والحكمُ يختلف بتعريف المسند إليه (س1569). -/
theorem darura_ibtida : hukm [] (.damm .isnad zayd qaim false false) = .haqiqa ∧
    hukm [] (.damm .isnad qaim zayd false false) = .laHukm .ibtida "س1569: نكرةٌ بلا مسوِّغ" := by decide +kernel

/-- **القسمُ درجةٌ لازمة**: الفعلُ لا يكون مسندًا إليه، والطرفُ الآخرُ نفسُه. -/
theorem darura_qism : hukm [] (.damm .isnad jalasa zayd false false) = .laHukm .tasawwur "قسمُ الطرف" := by decide +kernel

/-- **اللفظُ أوّلُ الدرجات**: خانةُ سكونٍ وحدها ميّتة (`nec_vowel` للمالك)، فلا تُرخَّص شجرةٌ هي ورقتُها مهما صحّ ما فوقها. -/
theorem lafz_mayyit :
    hukm [] (.damm .isnad (.waraqa [4 * 1 + 3] ⟨.ism, true, true, false, false, .la⟩) qaim false false) =
      .laHukm .lafz "قانون116" := by decide +kernel

/-- حارسُ تعريفٍ لا دليل (م14): المجازُ لا يرتقي إلى «مفهوم» بأيّ شاهد (م15–16). -/
theorem majaz_la_yartaqi (a : String) (W : List Shahid) : martaba (.majaz a) W = .maluma := rfl

/-! ## ٨. النموذجُ يرتّب ولا يحذف (م13: نسقُ `mem_rank`) -/

/-- ترتيبُ المرشَّحات المرخَّصة بدرجةٍ متعلَّمة. -/
def rattib {α : Type} (daraja : α → Nat) (L : List α) : List α := L.mergeSort fun x y => decide (daraja y ≤ daraja x)

/-- **يرتّب ولا يحذف ولا يزيد**: ما تخرجه الدرجةُ المتعلَّمة هو المرخَّصُ نفسُه، عددًا وعناصر. -/
theorem mem_rank {α : Type} (daraja : α → Nat) (L : List α) (x : α) :
    (x ∈ rattib daraja L ↔ x ∈ L) ∧ (rattib daraja L).length = L.length :=
  ⟨(List.mergeSort_perm L _).mem_iff, (List.mergeSort_perm L _).length_eq⟩

end AwzanIsnad
