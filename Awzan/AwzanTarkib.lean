import A116.AwamilCount
import A116.Tarkib
import A116.Silsila
import Awzan.AwzanMughlaq

/-!
# أنماطُ الجملة جبرًا: نواتجُ العوامل المئة فوق المفرد المحسوب من 116 (v20)

تكملةُ الجبر المغلق (`AwzanMughlaq`) بالتركيب. المودَعُ هنا للمالك: جدولُ العوامل المئة (`A116.Awamil.rows`،
مولَّدٌ من `corpora/awamil/awamil.tsv`) وأصنافُ أثرها (`Athar`، `first`، `second`، `target`) وعواملُ `A116.Amil`
الخمسة. والمعلَنُ منّي: عاملان معنويّان مرسَيان بسطرَي ابن عقيل المختوم (1445 الابتداء، 7399 التجرّد)، وتصنيفُ
الأصناف الثلاثة عشر على الأُطُر (`itar`، من تعليقات المالك على `Athar` نفسها)، وكادُ «ككان» (س2203).

## ما يُبرهَن
1. **صورُ الأُطُر الثلاثة** على العوامل الخمسة عشر: الاسميّةُ ‎{رفع، نصب}²‎ بعينها (`surat_ismiyya`)، ومزاجُ المضارع
   ‎{رفع، نصب، جزم}‎ (`surat_mizaj`)، وشبهُ الجملة ‎{جرّ}‎ (`surat_shibh`)؛ وتوزيعُ المئة عليها (`taqsim_mia`).
2. **جبرُ الأنماط**: شجرُ الجمل بالتضمين، وكلُّ رمزٍ في كلّ نمطٍ بأيّ عمقٍ علامتُه جائزةٌ لقسمه (`nasaq_jaiz`)،
   والعدُّ التامُّ لكلّ عمق (`mem_anmat`، `anmat_nodup`، `adad_anmat`، `wazn_anmat`).
3. **الإسنادُ بتعريف المالك** (`Tarkib.Isnad`): يقوم في كلّ نمطٍ إلّا الاسميّةَ ذاتَ خبر شبه الجملة بعد الابتداء وإنّ
   (`isnad_shibh_iff`) — فجوةٌ مسمّاة.
-/

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 400000000

namespace AwzanTarkib
open A116 A116.Qism A116.Awamil

/-! ## ١. العاملُ والإطار -/

/-- عاملُ الموضع: معنويٌّ أو لفظيٌّ بصنف أثره من المئة. -/
inductive Amil where
  /-- «ورفعوا مبتدأً بالابتدا ... كذاك رفعُ خبرٍ بالمبتدا» (شرح ابن عقيل المختوم، س1445). -/
  | ibtida
  /-- «ارفعْ مضارعًا إذا يُجرَّد ... من ناصبٍ وجازم» (س7399). -/
  | tajarrud
  | lafzi (a : Athar)
  deriving DecidableEq, Repr

/-- الأُطُر: الجملةُ الاسميّة، والفعليّة، وشبهُ الجملة، والنداء، والتابع، ولا عمل. -/
inductive Itar where
  | ismiyya | filiyya | shibh | nida | tabi | la
  deriving DecidableEq, Repr

/-- الإطارُ الذي يدخله الصنف، من تعليق المالك على كلّ مُنشئٍ من `Athar`
(«إنّ وأخواتها: تنصب الاسم وترفع الخبر»، «لامُ التعليل: تجرّ الاسمَ وتنصب المضارع»…). -/
def itar : Athar → List Itar
  | .nasbRaf | .rafNasb | .nasbNasb | .rafTawil => [.ismiyya]
  | .jarr | .jarrOrNasb => [.shibh]
  | .jarrOrNasbFil => [.shibh, .filiyya]
  | .jazmFil | .nasbFil | .jazmFilayn => [.filiyya]
  | .nida => [.nida]
  | .tabi => [.tabi]
  | .none => [.la]

/-- التصنيفُ يوافق `target` للمالك: ما معمولُه اسمٌ دخل الاسميّةَ أو شبهَ الجملة أو النداء، وما معمولُه فعلٌ فعليٌّ
وحده، وما لا معمولَ له تابعٌ أو لا عمل. -/
theorem itar_target : all.all (fun a =>
    ((target a == some .ism) == ((itar a).contains .ismiyya || (itar a).contains .shibh || (itar a).contains .nida)) &&
    ((target a == some .fil) == (itar a == [.filiyya])) &&
    ((target a == Option.none) == (itar a).all (fun i => i == .tabi || i == .la))) = true := by
  decide

/-- العواملُ الخمسة عشر: المعنويّان والأصنافُ الثلاثة عشر. -/
def amilat : List Amil := .ibtida :: .tajarrud :: all.map .lafzi

theorem mem_amilat (g : Amil) : g ∈ amilat := by
  cases g with
  | ibtida => simp [amilat]
  | tajarrud => simp [amilat]
  | lafzi a => cases a <;> simp [amilat, all]

/-- ما صحّ على العوامل الخمسة عشر صحّ على كلّ عامل. -/
theorem kull_amil {P : Amil → Prop} [DecidablePred P] (h : amilat.all (fun g => decide (P g)) = true) :
    ∀ g, P g := by
  intro g
  have := List.all_eq_true.mp h g (mem_amilat g)
  simpa using this

def kullIrab : List Irab := [.raf, .nasb, .jarr, .jazm]

theorem mem_kullIrab (i : Irab) : i ∈ kullIrab := by cases i <;> simp [kullIrab]

/-! ## ٢. الجملةُ الاسميّة: ‎{رفع، نصب}²‎ -/

/-- علامتا ركنَي الاسميّة تحت عاملها: المسندُ إليه ثمّ المسند. النواسخُ من `first`/`second` للمالك،
والابتداءُ من س1445، وكادُ «ككان» (س2203: «ككان كاد وعسى»). -/
def ismiyyaAlamat : Amil → Option (Irab × Irab)
  | .ibtida => some (.raf, .raf)
  | .lafzi .rafTawil => some (.raf, .nasb)
  | .lafzi a =>
      if (itar a).contains .ismiyya then
        match first a, second a with
        | some i, some j => some (i, j)
        | _, _ => Option.none
      else Option.none
  | .tajarrud => Option.none

def suratIsmiyya : List (Irab × Irab) := amilat.filterMap ismiyyaAlamat

/-- **صورةُ الاسميّة**: علامتا ركنيها تحت العوامل الخمسة عشر هي ‎{رفع، نصب} × {رفع، نصب}‎ بعينها — كلُّ نقطةٍ منها
متحقّقة، ولا جرَّ ولا جزمَ ولا نمطَ خامس. -/
theorem surat_ismiyya : ∀ i ∈ kullIrab, ∀ j ∈ kullIrab,
    ((i, j) ∈ suratIsmiyya ↔ (i = .raf ∨ i = .nasb) ∧ (j = .raf ∨ j = .nasb)) := by
  decide

/-- قلبُ الرفع نصبًا والنصب رفعًا. -/
def qalb : Irab → Irab
  | .raf => .nasb
  | .nasb => .raf
  | i => i

/-- الصورةُ مغلقةٌ بالقلب على كلّ ركنٍ وبتبادل الركنين (`inna_kana_dual` للمالك حالةٌ منه). -/
theorem ismiyya_qalb : ∀ p ∈ suratIsmiyya,
    (qalb p.1, p.2) ∈ suratIsmiyya ∧ (p.1, qalb p.2) ∈ suratIsmiyya ∧ (p.2, p.1) ∈ suratIsmiyya := by
  decide

/-- عددُ صفوف المئة التي تعطي نمطًا على الاسميّة. -/
def adadIsmi (p : Irab × Irab) : Nat := (rows.filter fun r => ismiyyaAlamat (.lafzi r.2.1) == some p).length

/-- **التوزيعُ على المودَع**: إنّ وأخواتها ستٌّ (نصب، رفع)، وكان وكاد تسعَ عشرة (رفع، نصب)، وظنّ عشر (نصب، نصب)،
و(رفع، رفع) للابتداء وحده لا لصفٍّ من المئة. -/
theorem tawzi_ismiyya :
    adadIsmi (.nasb, .raf) = 6 ∧ adadIsmi (.raf, .nasb) = 19 ∧ adadIsmi (.nasb, .nasb) = 10 ∧
    adadIsmi (.raf, .raf) = 0 ∧ ismiyyaAlamat .ibtida = some (.raf, .raf) := by
  decide

/-! ## ٣. الجملةُ الفعليّة: مزاجُ المضارع -/

/-- مزاجُ المضارع تحت عامله: التجرّدُ يرفع (س7399)، ولامُ التعليل تنصب (`second`)، وعواملُ الفعل بأثرها الأوّل. -/
def mizaj : Amil → Option Irab
  | .tajarrud => some .raf
  | .lafzi .jarrOrNasbFil => second .jarrOrNasbFil
  | .lafzi a => if itar a == [.filiyya] then first a else Option.none
  | .ibtida => Option.none

def suratMizaj : List Irab := amilat.filterMap mizaj

/-- **صورةُ المزاج**: ‎{رفع، نصب، جزم}‎ بعينها؛ لا جرَّ على الفعل. -/
theorem surat_mizaj : ∀ i ∈ kullIrab, (i ∈ suratMizaj ↔ i ≠ .jarr) := by decide

def adadMizaj (i : Irab) : Nat := (rows.filter fun r => mizaj (.lafzi r.2.1) == some i).length

/-- النصبُ ثمانية (النواصبُ السبع ولامُ التعليل)، والجزمُ أربعة عشر، والرفعُ للتجرّد وحده؛ وأدواتُ الشرط العشرُ تجزم
الجوابَ أيضًا. -/
theorem tawzi_mizaj :
    adadMizaj .nasb = 8 ∧ adadMizaj .jazm = 14 ∧ adadMizaj .raf = 0 ∧
    (rows.filter fun r => r.2.1 == .jazmFilayn && second r.2.1 == some .jazm).length = 10 := by
  decide

/-! ## ٤. شبهُ الجملة -/

def shibhAlama : Amil → Option Irab
  | .lafzi a => if (itar a).contains .shibh then first a else Option.none
  | _ => Option.none

def suratShibh : List Irab := amilat.filterMap shibhAlama

/-- **صورةُ شبه الجملة**: ‎{جرّ}‎ وحده؛ وثمانيةَ عشرَ صفًّا من المئة تعطيه، والظرفُ المضافُ جرٌّ بالإضافة (`Amil.idafa_jarr`). -/
theorem surat_shibh : ∀ i ∈ kullIrab, (i ∈ suratShibh ↔ i = .jarr) := by decide

theorem tawzi_shibh :
    (rows.filter fun r => shibhAlama (.lafzi r.2.1) == some .jarr).length = 18 ∧
    A116.Amil.athar (A116.Amil.amilOf .mudafIlayh) = .jarr := by
  decide

/-! ## ٥. توزيعُ المئة على الأُطُر -/

def adadItar (f : List Itar → Bool) : Nat := (rows.filter fun r => f (itar r.2.1)).length

/-- **نواتجُ المئة**: خمسٌ وثلاثون تنسخ الاسميّة، وإحدى وعشرون للفعل وحده، وسبعَ عشرةَ لشبه الجملة وحده، ولامُ التعليل لهما،
وأربعٌ للنداء، وثمانٍ تابعة، وأربعَ عشرةَ لا عمل — ومجموعُها مئة. -/
theorem taqsim_mia :
    adadItar (· == [.ismiyya]) = 35 ∧ adadItar (· == [.filiyya]) = 21 ∧ adadItar (· == [.shibh]) = 17 ∧
    adadItar (· == [.shibh, .filiyya]) = 1 ∧ adadItar (· == [.nida]) = 4 ∧ adadItar (· == [.tabi]) = 8 ∧
    adadItar (· == [.la]) = 14 ∧ rows.length = 100 := by
  decide

/-- ناتجُ كلّ صفٍّ من المئة: اسمُه، وإطارُه، وأثرُه على الأوّل والثاني، وقسمُ معموله (يُولَّد جدولًا ويطابَق). -/
def natija (r : String × Athar × Nat) :
    String × List Itar × Option Irab × Option Irab × Option Tarkib.Qism :=
  (r.1, itar r.2.1, first r.2.1, second r.2.1, target r.2.1)

/-! ## ٦. جبرُ الأنماط: الشجرُ ونسقُه -/

/-- رمزُ الموضع في النمط: قسمُه وعلامتُه (`none`: مبنيٌّ أو بلا علامة). -/
abbrev Ramz := Tarkib.Qism × Option Irab

/-- الفعل: ماضٍ وأمرٌ مبنيّان، أو مضارعٌ بعامله. -/
inductive Fil where
  | madi | amr
  | mudari (g : Amil)
  deriving DecidableEq, Repr

/-- الجملة: اسميّةٌ خبرُها مفردٌ أو شبهُ جملةٍ أو جملة، أو فعليّةٌ بعدد مفاعيلها (0–2). -/
inductive Jumla where
  | ismMufrad (g : Amil)
  | ismShibh (g : Amil) (s : Amil)
  | ismJumla (g : Amil) (j : Jumla)
  | filiyya (f : Fil) (k : Fin 3)
  deriving DecidableEq, Repr

/-- ما يتقدّم الركنين من لفظ العامل: الحرفُ الناسخ حرف، وكان وكاد فعل، وظنّ فعلٌ وفاعلُه (رفعُه أثرُ `Amil.fil`). -/
def sadr : Amil → List Ramz
  | .lafzi .nasbRaf => [(.harf, Option.none)]
  | .lafzi .rafNasb | .lafzi .rafTawil => [(.fil, Option.none)]
  | .lafzi .nasbNasb => [(.fil, Option.none), (.ism, some (A116.Amil.athar .fil))]
  | _ => []

def mizajFil : Fil → Option Irab
  | .madi | .amr => Option.none
  | .mudari g => mizaj g

def ramzShibh (s : Amil) : List Ramz := [(.harf, Option.none), (.ism, shibhAlama s)]

def musnadIlayh (g : Amil) : Ramz := (.ism, (ismiyyaAlamat g).map Prod.fst)

/-- نسقُ الجملة: رموزُ مواضعها بترتيبها. الفاعلُ رفعُه `Amil.athar .fil`، والمفعولُ نصبُه `Amil.athar .nasib`. -/
def nasaq : Jumla → List Ramz
  | .ismMufrad g => sadr g ++ [musnadIlayh g, (.ism, (ismiyyaAlamat g).map Prod.snd)]
  | .ismShibh g s => sadr g ++ musnadIlayh g :: ramzShibh s
  | .ismJumla g j => sadr g ++ musnadIlayh g :: nasaq j
  | .filiyya f k =>
      (.fil, mizajFil f) :: (.ism, some (A116.Amil.athar .fil)) ::
        List.replicate k.val (.ism, some (A116.Amil.athar .nasib))

def Jumla.isMudari : Jumla → Bool
  | .filiyya (.mudari _) _ => true
  | _ => false

/-- العاملُ الاسميّ الذي خبرُه مفردٌ أو شبهُ جملة (كادُ خبرُها جملةٌ مضارعة). -/
def ismiB (g : Amil) : Bool := (ismiyyaAlamat g).isSome && g != .lafzi .rafTawil

/-- سلامةُ الشجرة: كلُّ عاملٍ في إطارٍ يدخله، وكادُ لا خبرَ لها إلّا مضارعٌ («غيرُ مضارعٍ لهذين خبرٌ» ندر، س2203). -/
def salima : Jumla → Bool
  | .ismMufrad g => ismiB g
  | .ismShibh g s => ismiB g && (shibhAlama s).isSome
  | .ismJumla g j => (ismiyyaAlamat g).isSome && salima j && (g != .lafzi .rafTawil || j.isMudari)
  | .filiyya (.mudari g) _ => (mizaj g).isSome
  | .filiyya _ _ => true

/-- عمقُ التضمين. -/
def umq : Jumla → Nat
  | .ismJumla _ j => umq j + 1
  | _ => 0

/-! ## ٧. العلامةُ جائزةٌ لقسمها في كلّ نمطٍ بأيّ عمق -/

/-- الاسمُ لا يُجزم، والفعلُ لا يُجرّ، والحرفُ لا علامةَ إعرابٍ له (`Amil.ism_no_jazm`، `fil_no_jarr` للمالك). -/
def jaiz : Ramz → Bool
  | (.ism, some .jazm) => false
  | (.fil, some .jarr) => false
  | (.harf, some _) => false
  | _ => true

theorem sadr_jaiz : ∀ g, ∀ r ∈ sadr g, jaiz r = true :=
  kull_amil (P := fun g => ∀ r ∈ sadr g, jaiz r = true) (by decide)

theorem musnadIlayh_jaiz : ∀ g, jaiz (musnadIlayh g) = true :=
  kull_amil (P := fun g => jaiz (musnadIlayh g) = true) (by decide)

theorem musnad_jaiz : ∀ g, jaiz (.ism, (ismiyyaAlamat g).map Prod.snd) = true :=
  kull_amil (P := fun g => jaiz (.ism, (ismiyyaAlamat g).map Prod.snd) = true) (by decide)

theorem shibh_jaiz : ∀ s, ∀ r ∈ ramzShibh s, jaiz r = true :=
  kull_amil (P := fun s => ∀ r ∈ ramzShibh s, jaiz r = true) (by decide)

theorem mizaj_jaiz : ∀ g, jaiz (.fil, mizaj g) = true :=
  kull_amil (P := fun g => jaiz (.fil, mizaj g) = true) (by decide)

/-- **العلامةُ جائزةٌ في كلّ نمط**: لكلّ شجرةٍ سليمةٍ بأيّ عمق، كلُّ رمزٍ في نسقها علامتُه جائزةٌ لقسمه — بالاستقراء على
الشجرة. فقيدُ المالك على الصنف الواحد (`ism_no_jazm`، `fil_no_jarr`) يسري في الجبر كلّه. -/
theorem nasaq_jaiz : ∀ j : Jumla, ∀ r ∈ nasaq j, jaiz r = true := by
  intro j
  induction j with
  | ismMufrad g =>
    intro r hr
    simp only [nasaq, List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with h | h | h
    · exact sadr_jaiz g r h
    · rw [h]; exact musnadIlayh_jaiz g
    · rw [h]; exact musnad_jaiz g
  | ismShibh g s =>
    intro r hr
    simp only [nasaq, List.mem_append, List.mem_cons] at hr
    rcases hr with h | h | h
    · exact sadr_jaiz g r h
    · rw [h]; exact musnadIlayh_jaiz g
    · exact shibh_jaiz s r h
  | ismJumla g j ih =>
    intro r hr
    simp only [nasaq, List.mem_append, List.mem_cons] at hr
    rcases hr with h | h | h
    · exact sadr_jaiz g r h
    · rw [h]; exact musnadIlayh_jaiz g
    · exact ih r h
  | filiyya f k =>
    intro r hr
    simp only [nasaq, List.mem_cons] at hr
    rcases hr with h | h | h
    · rw [h]
      cases f with
      | madi => rfl
      | amr => rfl
      | mudari g => exact mizaj_jaiz g
    · rw [h]; rfl
    · rw [(List.eq_of_mem_replicate h)]; rfl

/-! ## ٨. الإسنادُ بتعريف المالك (`Tarkib.Isnad`) -/

def kalimat (rs : List Ramz) : Tarkib.Tarkib := rs.map fun r => ⟨[], r.1⟩

/-- الإسنادُ محسوبًا: زوجٌ متجاورٌ اسمان، أو فعلٌ ثمّ اسم (`Tarkib.ismiyya`، `Tarkib.filiyya`). -/
def isnadB : List Tarkib.Qism → Bool
  | a :: b :: rest => (b == .ism && (a == .ism || a == .fil)) || isnadB (b :: rest)
  | _ => false

theorem isnad_iff (t : Tarkib.Tarkib) : Tarkib.Isnad t ↔ isnadB (t.map Tarkib.Kalima.qism) = true := by
  constructor
  · intro h
    induction h with
    | here a b rest hab =>
      rcases hab with ⟨ha, hb⟩ | ⟨ha, hb⟩ <;> simp [isnadB, ha, hb]
    | there w t ht ih =>
      match t, ht with
      | b :: rest, _ => simp only [List.map_cons, isnadB] at ih ⊢; simp [ih]
  · intro h
    induction t with
    | nil => simp [isnadB] at h
    | cons a t ih =>
      match t, ih with
      | [], _ => simp [isnadB] at h
      | b :: rest, ih =>
        simp only [List.map_cons, isnadB, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq] at h
        rcases h with ⟨hb, ha | ha⟩ | h
        · exact .here a b rest (.inl ⟨ha, hb⟩)
        · exact .here a b rest (.inr ⟨ha, hb⟩)
        · exact .there a _ (ih (by simpa [isnadB] using h))

theorem isnad_nasaq (j : Jumla) :
    Tarkib.Isnad (kalimat (nasaq j)) ↔ isnadB ((nasaq j).map Prod.fst) = true := by
  rw [isnad_iff]; simp [kalimat, List.map_map, Function.comp_def]

/-! ## ٩. العدُّ التامّ لكلّ عمق -/


def zawj {α β γ : Type} (f : α → β → γ) (L : List α) (M : List β) : List γ :=
  L.flatMap fun a => M.map (f a)

theorem length_zawj {α β γ : Type} (f : α → β → γ) (L : List α) (M : List β) :
    (zawj f L M).length = L.length * M.length := by
  induction L with
  | nil => simp [zawj]
  | cons a L ih =>
    show (List.flatMap (fun a => M.map (f a)) (a :: L)).length = (L.length + 1) * M.length
    rw [List.flatMap_cons, List.length_append, List.length_map]
    rw [show List.flatMap (fun a => M.map (f a)) L = zawj f L M from rfl, ih, Nat.succ_mul]
    omega

theorem mem_zawj {α β γ : Type} (f : α → β → γ) (L : List α) (M : List β) (x : γ) :
    x ∈ zawj f L M ↔ ∃ a ∈ L, ∃ b ∈ M, f a b = x := by
  simp [zawj, List.mem_flatMap, List.mem_map]

theorem nodup_map_inj {α β : Type} (f : α → β) (hf : ∀ a b, f a = f b → a = b) :
    ∀ L : List α, L.Nodup → (L.map f).Nodup := by
  intro L hL
  induction L with
  | nil => simp
  | cons a L ih =>
    rw [List.nodup_cons] at hL
    rw [List.map_cons, List.nodup_cons]
    refine ⟨fun hm => ?_, ih hL.2⟩
    obtain ⟨b, hb, he⟩ := List.mem_map.mp hm
    exact hL.1 (hf _ _ he ▸ hb)

theorem nodup_zawj {α β γ : Type} (f : α → β → γ) (L : List α) (M : List β)
    (hL : L.Nodup) (hM : M.Nodup) (hf : ∀ a a' b b', f a b = f a' b' → a = a' ∧ b = b') :
    (zawj f L M).Nodup := by
  induction L with
  | nil => simp [zawj]
  | cons a L ih =>
    rw [List.nodup_cons] at hL
    show (List.flatMap (fun a => M.map (f a)) (a :: L)).Nodup
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨nodup_map_inj (f a) (fun b b' h => (hf a a b b' h).2) M hM, ih hL.2, ?_⟩
    intro x hx y hy hxy
    obtain ⟨b, _, rfl⟩ := List.mem_map.mp hx
    obtain ⟨a', ha', b', _, rfl⟩ := (mem_zawj f L M y).mp hy
    exact hL.1 ((hf a a' b b' hxy).1 ▸ ha')

def ismiAmil : List Amil := amilat.filter ismiB
def shibhAmil : List Amil := amilat.filter fun g => (shibhAlama g).isSome
def mudariAmil : List Amil := amilat.filter fun g => (mizaj g).isSome
def afal : List Fil := .madi :: .amr :: mudariAmil.map .mudari
def fins : List (Fin 3) := [0, 1, 2]

theorem mem_fins (k : Fin 3) : k ∈ fins := by
  rcases k with ⟨_ | _ | _ | n, h⟩ <;> simp [fins] <;> omega

/-- الأنماطُ التي لا تضمينَ فيها: 4 اسميّةً خبرُها مفرد، و12 خبرُها شبهُ جملة، و21 فعليّة. -/
def asas : List Jumla :=
  ismiAmil.map .ismMufrad ++ zawj .ismShibh ismiAmil shibhAmil ++ zawj .filiyya afal fins

def mudariat : List Jumla := zawj .filiyya (mudariAmil.map .mudari) fins

/-- الأنماطُ إلى العمق `d`: الأساسُ، وكلُّ اسميّةٍ خبرُها نمطٌ من العمق السابق، وكادُ وخبرُها مضارعيّة. -/
def anmat : Nat → List Jumla
  | 0 => asas
  | d + 1 => asas ++ zawj Jumla.ismJumla ismiAmil (anmat d) ++ mudariat.map (Jumla.ismJumla (.lafzi .rafTawil))

theorem asas_length : asas.length = 37 ∧ ismiAmil.length = 4 ∧ mudariat.length = 15 := by decide

/-- **العدُّ لكلّ عمق**: ‎3·|الأنماط إلى العمق d| + 52 = 163 · 4^d‎ (37، 200، 852، 3,460، …). -/
theorem adad_anmat (d : Nat) : 3 * (anmat d).length + 52 = 163 * 4 ^ d := by
  induction d with
  | zero => decide
  | succ d ih =>
    have h1 := asas_length
    show 3 * (asas ++ zawj Jumla.ismJumla ismiAmil (anmat d) ++ mudariat.map (Jumla.ismJumla (.lafzi .rafTawil))).length + 52
      = 163 * 4 ^ (d + 1)
    rw [List.length_append, List.length_append, List.length_map, length_zawj, h1.1, h1.2.1, h1.2.2,
      Nat.pow_succ]
    omega

theorem mem_ismiAmil (g : Amil) : g ∈ ismiAmil ↔ ismiB g = true := by
  simp [ismiAmil, List.mem_filter, mem_amilat]

theorem mem_shibhAmil (g : Amil) : g ∈ shibhAmil ↔ (shibhAlama g).isSome = true := by
  simp [shibhAmil, List.mem_filter, mem_amilat]

theorem mem_mudariAmil (g : Amil) : g ∈ mudariAmil ↔ (mizaj g).isSome = true := by
  simp [mudariAmil, List.mem_filter, mem_amilat]

theorem mem_afal (f : Fil) : f ∈ afal ↔ (∀ g, f = .mudari g → (mizaj g).isSome = true) := by
  cases f with
  | madi => simp [afal]
  | amr => simp [afal]
  | mudari g => simp [afal, mem_mudariAmil]

theorem mem_asas (j : Jumla) : j ∈ asas ↔ salima j = true ∧ umq j = 0 := by
  cases j with
  | ismMufrad g => simp [asas, mem_zawj, mem_ismiAmil, salima, umq]
  | ismShibh g s => simp [asas, mem_zawj, mem_ismiAmil, mem_shibhAmil, salima, umq]
  | ismJumla g j => simp [asas, mem_zawj, umq]
  | filiyya f k =>
    cases f with
    | madi => simp [asas, mem_zawj, afal, salima, umq, mem_fins]
    | amr => simp [asas, mem_zawj, afal, salima, umq, mem_fins]
    | mudari g => simp [asas, mem_zawj, afal, mem_mudariAmil, salima, umq, mem_fins]

theorem mem_mudariat (j : Jumla) : j ∈ mudariat ↔ salima j = true ∧ j.isMudari = true := by
  cases j with
  | filiyya f k =>
    cases f with
    | mudari g => simp [mudariat, mem_zawj, mem_mudariAmil, salima, Jumla.isMudari, mem_fins]
    | madi => simp [mudariat, mem_zawj, Jumla.isMudari]
    | amr => simp [mudariat, mem_zawj, Jumla.isMudari]
  | ismMufrad g => simp [mudariat, mem_zawj, Jumla.isMudari]
  | ismShibh g s => simp [mudariat, mem_zawj, Jumla.isMudari]
  | ismJumla g j => simp [mudariat, mem_zawj, Jumla.isMudari]

theorem kada_ismi : ismiB (.lafzi .rafTawil) = false ∧ (ismiyyaAlamat (.lafzi .rafTawil)).isSome = true := by
  decide

theorem ismi_iff (g : Amil) : (ismiyyaAlamat g).isSome = true ↔ ismiB g = true ∨ g = .lafzi .rafTawil := by
  revert g
  exact kull_amil (P := fun g => (ismiyyaAlamat g).isSome = true ↔ ismiB g = true ∨ g = .lafzi .rafTawil)
    (by decide)

/-- **الاكتمال**: الأنماطُ إلى العمق `d` هي الأشجارُ السليمةُ التي عمقُها لا يزيد على `d` — لا زيادة ولا نقص. -/
theorem mem_anmat : ∀ d (j : Jumla), j ∈ anmat d ↔ salima j = true ∧ umq j ≤ d := by
  intro d
  induction d with
  | zero =>
    intro j
    rw [anmat, mem_asas]
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨h1, by omega⟩
    · rintro ⟨h1, h2⟩; exact ⟨h1, by omega⟩
  | succ d ih =>
    intro j
    simp only [anmat, List.mem_append, List.mem_map, mem_zawj]
    constructor
    · rintro ((h | ⟨g, hg, j', hj', rfl⟩) | ⟨j', hj', rfl⟩)
      · have := (mem_asas j).mp h
        exact ⟨this.1, by omega⟩
      · have h1 := (mem_ismiAmil g).mp hg
        have h2 := (ih j').mp hj'
        have h3 : (ismiyyaAlamat g).isSome = true := (ismi_iff g).mpr (.inl h1)
        have h4 : g ≠ .lafzi .rafTawil := by
          intro h; rw [h] at h1; exact absurd h1 (by decide)
        refine ⟨?_, ?_⟩
        · simp only [salima, h3, h2.1, Bool.true_and, Bool.or_eq_true, bne_iff_ne, ne_eq]
          exact .inl h4
        · simp only [umq]; omega
      · have h2 := (mem_mudariat j').mp hj'
        have h0 : umq j' = 0 := by
          rcases j' with _ | ⟨_, _⟩ | ⟨_, _⟩ | ⟨_, _⟩ <;> simp_all [Jumla.isMudari, umq]
        refine ⟨?_, ?_⟩
        · simp only [salima, h2.1, h2.2, Bool.and_true, Bool.or_true]
          decide
        · simp only [umq]; omega
    · rintro ⟨hs, hd⟩
      cases j with
      | ismJumla g j' =>
        simp only [salima, Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, ne_eq] at hs
        simp only [umq] at hd
        obtain ⟨⟨hg, hj'⟩, hk⟩ := hs
        by_cases hgk : g = .lafzi .rafTawil
        · subst hgk
          have hm : j'.isMudari = true := by
            rcases hk with hk | hk
            · exact absurd rfl hk
            · exact hk
          exact .inr ⟨j', (mem_mudariat j').mpr ⟨hj', hm⟩, rfl⟩
        · have hi : ismiB g = true := by
            rcases (ismi_iff g).mp hg with h | h
            · exact h
            · exact absurd h hgk
          exact .inl (.inr ⟨g, (mem_ismiAmil g).mpr hi, j', (ih j').mpr ⟨hj', by omega⟩, rfl⟩)
      | ismMufrad g => exact .inl (.inl ((mem_asas _).mpr ⟨hs, rfl⟩))
      | ismShibh g s => exact .inl (.inl ((mem_asas _).mpr ⟨hs, rfl⟩))
      | filiyya f k => exact .inl (.inl ((mem_asas _).mpr ⟨hs, rfl⟩))

theorem asas_nodup : asas.Nodup ∧ mudariat.Nodup ∧ ismiAmil.Nodup := by decide +kernel

/-- **بلا تكرار**: كلُّ نمطٍ مرّةً واحدة، فالعددُ في `adad_anmat` عددُ أنماطٍ متمايزة. -/
theorem anmat_nodup : ∀ d, (anmat d).Nodup := by
  intro d
  induction d with
  | zero => exact asas_nodup.1
  | succ d ih =>
    rw [anmat, List.nodup_append, List.nodup_append]
    refine ⟨⟨asas_nodup.1, nodup_zawj _ _ _ asas_nodup.2.2 ih (fun a a' b b' h => by
      injection h with h1 h2; exact ⟨h1, h2⟩), ?_⟩,
      nodup_map_inj _ (fun a b h => by injection h) _ asas_nodup.2.1, ?_⟩
    · intro x hx y hy hxy
      obtain ⟨g, _, j', _, rfl⟩ := (mem_zawj _ _ _ y).mp hy
      have := ((mem_asas x).mp hx).2
      rw [hxy] at this; simp [umq] at this
    · intro x hx y hy hxy
      obtain ⟨j', hj', rfl⟩ := List.mem_map.mp hy
      rcases List.mem_append.mp hx with hx | hx
      · have := ((mem_asas x).mp hx).2; rw [hxy] at this; simp [umq] at this
      · obtain ⟨g, hg, j'', _, rfl⟩ := (mem_zawj _ _ _ x).mp hx
        injection hxy with h1 h2
        rw [h1] at hg
        exact absurd ((mem_ismiAmil _).mp hg) (by decide)

/-! ### الوزنُ بعدد صفوف المئة: نواتجُ العوامل المئة لا أصنافُها -/

def wazn : Amil → Nat
  | .lafzi a => count a
  | _ => 1

def waznFil : Fil → Nat
  | .mudari g => wazn g
  | _ => 1

def waznJ : Jumla → Nat
  | .ismMufrad g => wazn g
  | .ismShibh g s => wazn g * wazn s
  | .ismJumla g j => wazn g * waznJ j
  | .filiyya f _ => waznFil f

theorem sum_map_mul {α : Type} (L : List α) (c : Nat) (v : α → Nat) :
    (L.map fun b => c * v b).sum = c * (L.map v).sum := by
  induction L with
  | nil => simp
  | cons a L ih => simp [List.sum_cons, ih, Nat.mul_add]

theorem sum_zawj {α β γ : Type} (f : α → β → γ) (L : List α) (M : List β) (w : γ → Nat)
    (u : α → Nat) (v : β → Nat) (h : ∀ a b, w (f a b) = u a * v b) :
    ((zawj f L M).map w).sum = (L.map u).sum * (M.map v).sum := by
  induction L with
  | nil => simp [zawj]
  | cons a L ih =>
    show ((List.flatMap (fun a => M.map (f a)) (a :: L)).map w).sum = _
    rw [List.flatMap_cons, List.map_append, List.sum_append,
      show List.flatMap (fun a => M.map (f a)) L = zawj f L M from rfl, ih, List.map_map]
    simp only [Function.comp_def, h, sum_map_mul, List.map_cons, List.sum_cons, Nat.add_mul]

theorem wazn_qiyam : (asas.map waznJ).sum = 645 ∧ (ismiAmil.map wazn).sum = 30 ∧
    (mudariat.map waznJ).sum = 69 ∧ wazn (.lafzi .rafTawil) = 6 := by
  decide +kernel

/-- **نواتجُ العوامل المئة لكلّ عمق**: مجموعُ الأنماط موزونةً بعدد صفوف المئة في كلّ صنف (والمعنويّان والماضي والأمرُ بواحد)
يحقّق ‎29·W(d) + 1059 = 19764 · 30^d‎: ‏645، 20,409، 613,329، … — من عدّ المالك نفسه (`count`). -/
theorem wazn_anmat (d : Nat) : 29 * ((anmat d).map waznJ).sum + 1059 = 19764 * 30 ^ d := by
  induction d with
  | zero => decide
  | succ d ih =>
    have hq := wazn_qiyam
    show 29 * ((asas ++ zawj Jumla.ismJumla ismiAmil (anmat d) ++
      mudariat.map (Jumla.ismJumla (.lafzi .rafTawil))).map waznJ).sum + 1059 = 19764 * 30 ^ (d + 1)
    rw [List.map_append, List.map_append, List.sum_append, List.sum_append, hq.1,
      sum_zawj _ _ _ waznJ wazn waznJ (fun _ _ => rfl), hq.2.1, List.map_map]
    simp only [Function.comp_def, waznJ, hq.2.2.2]
    rw [sum_map_mul, hq.2.2.1, Nat.pow_succ]
    omega

/-! ## ١٠. الجسرُ إلى الخانات: علامةُ العامل على آخر الكلمة داخل قانون 116 -/

/-- خطوةُ القانون بقناع التنافر، وجريانُه (`AwzanQawanin`، والقناعُ `AwzanQanun.conflict`). -/
abbrev khatwa (q a : Nat) : Nat := AwzanQawanin.rawStepC AwzanQanun.conflict q a
abbrev jary (q : Nat) (w : List Nat) : Nat := AwzanQawanin.runC AwzanQanun.conflict q w

/-- خانةُ المالك رقمًا بترتيبه: ‎4 × الحامل + الحالة‎. -/
def enc (c : A116.Cell) : Nat := 4 * c.carrier.val + c.haraka.index

theorem haraka_index_lt (h : A116.Haraka) : h.index < 4 := by cases h <;> decide

/-- إبدالُ حالة الخانة الأخيرة بحالةٍ أخرى، والحاملُ هو هو. -/
def badalAkhir (w : List Nat) (v : Nat) : List Nat :=
  match w.getLast? with
  | none => []
  | some a => w.dropLast ++ [4 * (a / 4) + v]

/-- **وضعُ المالك للعلامة (`Amil.applyMark`) هو إبدالُ حالة الخانة الأخيرة** في الترقيم. -/
theorem enc_applyMark (w : List A116.Cell) (h : A116.Haraka) :
    (A116.Amil.applyMark w h).map enc = badalAkhir (w.map enc) h.index := by
  rcases List.eq_nil_or_concat w with rfl | ⟨v, c, rfl⟩
  · simp [A116.Amil.applyMark, badalAkhir]
  · rw [List.concat_eq_append, A116.Amil.applyMark_snoc]
    have hc : (4 * c.carrier.val + c.haraka.index) / 4 = c.carrier.val := by
      have := haraka_index_lt c.haraka; omega
    simp [badalAkhir, enc, hc]

/-- **الخطوةُ بالحركات الثلاث**: الحالةُ بعد الحركة `v` هي ‎1+v‎ أو الموت، والموتُ واحدٌ للثلاث — لكلّ حالةٍ من الـ97 وكلّ حامل. -/
theorem khatwa_haraka : ∀ q : Fin 97, ∀ c : Fin 29, ∀ v : Fin 3,
    khatwa q.val (AwzanQanun.toSlge (4 * c.val + v.val)) =
      (if khatwa q.val (AwzanQanun.toSlge (4 * c.val)) = 96 then 96 else 1 + v.val) := by
  decide +kernel

/-- حالاتُ ما بعد الساكن: المدُّ 4، وcvvc ‏6–34، والوقفيّتان 35 و36، وcvc ‏67–95 (سوى 69). -/
def sakinS (q : Nat) : Bool := q == 4 || (6 ≤ q && q ≤ 36) || (67 ≤ q && q ≤ 95 && q != 69)

/-- **صورةُ السكون**: الخطوةُ بساكنٍ إلى حالةٍ من `sakinS` أو الموت، من كلّ حالة. -/
theorem khatwa_sukun : ∀ q : Fin 97, ∀ c : Fin 29,
    khatwa q.val (AwzanQanun.toSlge (4 * c.val + 3)) = 96 ∨
      sakinS (khatwa q.val (AwzanQanun.toSlge (4 * c.val + 3))) = true := by
  decide +kernel

/-- **الجزمُ بعد متحرّك**: إن تحرّك ما قبل الآخر (الحالة 1–3) فالسكونُ مرخّصٌ وصلًا حيث ترخّصت الحركة، ولا يقع في cvvc. -/
theorem jazm_baad_haraka : ∀ q : Fin 97, 1 ≤ q.val → q.val ≤ 3 → ∀ c : Fin 29,
    AwzanQanun.finalWasl (khatwa q.val (AwzanQanun.toSlge (4 * c.val))) = true →
      AwzanQanun.finalWasl (khatwa q.val (AwzanQanun.toSlge (4 * c.val + 3))) = true ∧
      ¬ (6 ≤ khatwa q.val (AwzanQanun.toSlge (4 * c.val + 3)) ∧
          khatwa q.val (AwzanQanun.toSlge (4 * c.val + 3)) < 35) := by
  decide +kernel

/-- **التقاءُ الساكنين**: إن سكن ما قبل الآخر غيرَ مدّ، فالسكونُ في الآخر لا يُختم وصلًا أبدًا، ويُختم وقفًا حيث لا يموت (35، 36). -/
theorem iltiqa_sakinayn : ∀ q : Fin 97, sakinS q.val = true → q.val ≠ 4 → ∀ c : Fin 29,
    AwzanQanun.finalWasl (khatwa q.val (AwzanQanun.toSlge (4 * c.val + 3))) = false ∧
    (AwzanQawanin.finalWaqf (khatwa q.val (AwzanQanun.toSlge (4 * c.val + 3))) = true ↔
      khatwa q.val (AwzanQanun.toSlge (4 * c.val + 3)) ≠ 96) := by
  decide +kernel

/-- **بعد المدّ**: السكونُ في الآخر يقع في cvvc (6–34) أو يموت: مرخّصٌ وصلًا بقيد `wasl` — لا يليه إلّا مثلُه. -/
theorem madd_thumma_sukun : ∀ c : Fin 29,
    khatwa 4 (AwzanQanun.toSlge (4 * c.val + 3)) = 96 ∨
      (6 ≤ khatwa 4 (AwzanQanun.toSlge (4 * c.val + 3)) ∧ khatwa 4 (AwzanQanun.toSlge (4 * c.val + 3)) < 35) := by
  decide +kernel

theorem slgeW_snoc (u : List Nat) (a : Nat) :
    AwzanMughlaq.slgeW (u ++ [a]) = AwzanMughlaq.slgeW u ++ [AwzanQanun.toSlge a] := by
  simp [AwzanMughlaq.slgeW]

theorem jary_snoc (q : Nat) (u : List Nat) (a : Nat) : jary q (u ++ [a]) = khatwa (jary q u) a := by
  simp only [jary, khatwa, AwzanQawanin.runC_append]; rfl

theorem jary_lt (u : List Nat) : jary 0 u < 97 := AwzanMughlaq.jary_mughlaq _ 0 (by decide) u

/-- حالُ الكلمة بعد آخرها المتحرّك: ‎1+v‎ أو الموت، والموتُ لا يتعلّق بـ`v`. -/
theorem jary_haraka (u : List Nat) (c v : Nat) (hc : c < 29) (hv : v < 3) :
    jary 0 (AwzanMughlaq.slgeW (u ++ [4 * c + v])) =
      (if jary 0 (AwzanMughlaq.slgeW (u ++ [4 * c])) = 96 then 96 else 1 + v) := by
  rw [slgeW_snoc, slgeW_snoc, jary_snoc, jary_snoc]
  have h := khatwa_haraka ⟨_, jary_lt (AwzanMughlaq.slgeW u)⟩ ⟨c, hc⟩ ⟨v, hv⟩
  simpa using h

/-- **العلامةُ المتحرّكة لا يراها القانون في الكلمة**: لكلّ كلمةٍ وكلِّ حركتين من الثلاث على آخرها، حكمُ القانون وصلًا ووقفًا واحد. -/
theorem alama_haraka (u : List Nat) (c v w : Nat) (hc : c < 29) (hv : v < 3) (hw : w < 3) :
    AwzanQanun.finalWasl (jary 0 (AwzanMughlaq.slgeW (u ++ [4 * c + v]))) =
        AwzanQanun.finalWasl (jary 0 (AwzanMughlaq.slgeW (u ++ [4 * c + w]))) ∧
    AwzanQawanin.finalWaqf (jary 0 (AwzanMughlaq.slgeW (u ++ [4 * c + v]))) =
        AwzanQawanin.finalWaqf (jary 0 (AwzanMughlaq.slgeW (u ++ [4 * c + w]))) := by
  rw [jary_haraka u c v hc hv, jary_haraka u c w hc hw]
  split
  · exact ⟨rfl, rfl⟩
  · have hv' : v = 0 ∨ v = 1 ∨ v = 2 := by omega
    have hw' : w = 0 ∨ w = 1 ∨ w = 2 := by omega
    rcases hv' with rfl | rfl | rfl <;> rcases hw' with rfl | rfl | rfl <;> decide

/-! ### على الجملة: الحكمُ لا يرى العلامات المتحرّكة -/

/-- كلمتان متشابهتان عند القانون: حالُهما واحدة أو كلتاهما في 1–3، وحاملُ أوّلهما واحد. -/
def shabih (x y : List Nat) : Prop :=
  (jary 0 x = jary 0 y ∨ (1 ≤ jary 0 x ∧ jary 0 x ≤ 3 ∧ 1 ≤ jary 0 y ∧ jary 0 y ≤ 3)) ∧
  x.head?.map (· / 4) = y.head?.map (· / 4)

theorem shabih_refl (x : List Nat) : shabih x x := ⟨.inl rfl, rfl⟩

/-- علاقةٌ بين قائمتين كلمةً كلمة (نظيرُ `Forall₂`). -/
inductive Zawji {α : Type} (R : α → α → Prop) : List α → List α → Prop
  | nil : Zawji R [] []
  | cons {x y : α} {l l' : List α} : R x y → Zawji R l l' → Zawji R (x :: l) (y :: l')

theorem forall2_refl (l : List (List Nat)) : Zawji shabih l l := by
  induction l with
  | nil => exact .nil
  | cons x l ih => exact .cons (shabih_refl x) ih

theorem waslOK_123 (q : Nat) (h1 : 1 ≤ q) (h3 : q ≤ 3) (w : List Nat) : AwzanMughlaq.waslOK q w = true := by
  unfold AwzanMughlaq.waslOK
  have : ¬ (6 ≤ q ∧ q < 35) := by omega
  simp [this]

/-- **حكمُ الجملة يتعلّق بكلّ كلمةٍ بحالها (أو بأنّها في 1–3) وبحامل أوّلها لا غير** — لكلّ ختمٍ لا يفرّق بين 1 و2 و3. -/
theorem hukm_shabih (fin : Nat → Bool) (hf : fin 1 = fin 2 ∧ fin 2 = fin 3) :
    ∀ ws ws' : List (List Nat), Zawji shabih ws ws' →
      AwzanMughlaq.hukmJumla AwzanQanun.conflict fin ws = AwzanMughlaq.hukmJumla AwzanQanun.conflict fin ws' := by
  have fin_eq : ∀ x y : List Nat, shabih x y → fin (jary 0 x) = fin (jary 0 y) := by
    intro x y ⟨h, _⟩
    rcases h with h | ⟨h1, h2, h3, h4⟩
    · rw [h]
    · have hx : jary 0 x = 1 ∨ jary 0 x = 2 ∨ jary 0 x = 3 := by omega
      have hy : jary 0 y = 1 ∨ jary 0 y = 2 ∨ jary 0 y = 3 := by omega
      rcases hx with hx | hx | hx <;> rcases hy with hy | hy | hy <;> simp [hx, hy, hf.1, hf.2]
  have fw_eq : ∀ x y : List Nat, shabih x y →
      AwzanQanun.finalWasl (jary 0 x) = AwzanQanun.finalWasl (jary 0 y) := by
    intro x y ⟨h, _⟩
    rcases h with h | ⟨h1, h2, h3, h4⟩
    · rw [h]
    · have hx : jary 0 x = 1 ∨ jary 0 x = 2 ∨ jary 0 x = 3 := by omega
      have hy : jary 0 y = 1 ∨ jary 0 y = 2 ∨ jary 0 y = 3 := by omega
      rcases hx with hx | hx | hx <;> rcases hy with hy | hy | hy <;> simp [hx, hy] <;> decide
  intro ws ws' h
  induction h with
  | nil => rfl
  | @cons x y l l' hxy hl ih =>
    cases hl with
    | nil => exact fin_eq x y hxy
    | @cons x' y' l₂ l₂' hxy' hl₂ =>
      show (AwzanQanun.finalWasl (jary 0 x) && AwzanMughlaq.waslOK (jary 0 x) x' &&
          AwzanMughlaq.hukmJumla AwzanQanun.conflict fin (x' :: l₂)) =
        (AwzanQanun.finalWasl (jary 0 y) && AwzanMughlaq.waslOK (jary 0 y) y' &&
          AwzanMughlaq.hukmJumla AwzanQanun.conflict fin (y' :: l₂'))
      rw [fw_eq x y hxy, ih]
      congr 2
      rcases hxy.1 with h | ⟨h1, h2, h3, h4⟩
      · rw [h]; unfold AwzanMughlaq.waslOK; rw [hxy'.2]
      · rw [waslOK_123 _ h1 h2, waslOK_123 _ h3 h4]

theorem shabih_badal (u : List Nat) (c v w : Nat) (hc : c < 29) (hv : v < 3) (hw : w < 3) :
    shabih (AwzanMughlaq.slgeW (u ++ [4 * c + v])) (AwzanMughlaq.slgeW (u ++ [4 * c + w])) := by
  refine ⟨?_, ?_⟩
  · rw [jary_haraka u c v hc hv, jary_haraka u c w hc hw]
    split
    · exact .inl rfl
    · exact .inr ⟨by omega, by omega, by omega, by omega⟩
  · cases u with
    | cons a u => simp [AwzanMughlaq.slgeW]
    | nil =>
      simp only [List.nil_append, AwzanMughlaq.slgeW, List.map_cons, List.map_nil, List.head?_cons,
        Option.map_some, Option.some.injEq]
      simp only [AwzanQanun.toSlge]
      have h1 : (4 * c + v) / 4 = c := by omega
      have h2 : (4 * c + w) / 4 = c := by omega
      rw [h1, h2]; omega

/-- **حكمُ الجملة لا يرى العلامات المتحرّكة**: إبدالُ حركة آخر أيّ كلمةٍ في الجملة بحركةٍ أخرى من الثلاث لا يغيّر حكمَ
القانون عليها وصلًا (`finalWasl`) ولا وقفًا (`finalWaqf`)، أيًّا كان عددُ الكلمات وموضعُ المبدَلة. -/
theorem jumla_la_tara_haraka (pre post : List (List Nat)) (u : List Nat) (c v w : Nat)
    (hc : c < 29) (hv : v < 3) (hw : w < 3) (fin : Nat → Bool)
    (hfin : fin = AwzanQanun.finalWasl ∨ fin = AwzanQawanin.finalWaqf) :
    AwzanMughlaq.hukmJumla AwzanQanun.conflict fin ((pre ++ (u ++ [4 * c + v]) :: post).map AwzanMughlaq.slgeW) =
      AwzanMughlaq.hukmJumla AwzanQanun.conflict fin ((pre ++ (u ++ [4 * c + w]) :: post).map AwzanMughlaq.slgeW) := by
  have hf : fin 1 = fin 2 ∧ fin 2 = fin 3 := by rcases hfin with rfl | rfl <;> decide
  apply hukm_shabih fin hf
  induction pre with
  | nil => exact .cons (shabih_badal u c v w hc hv hw) (forall2_refl _)
  | cons p pre ih => exact .cons (shabih_refl _) ih

/-- **على خانات المالك**: وضعُ علامتين متحرّكتين مختلفتين بـ`Amil.applyMark` على كلمةٍ في الجملة لا يغيّر حكمَ القانون. -/
theorem applyMark_la_yughayyir (pre post : List (List A116.Cell)) (x : List A116.Cell) (h h' : A116.Haraka)
    (hh : h ≠ .sukun) (hh' : h' ≠ .sukun) (hx : x ≠ []) (fin : Nat → Bool)
    (hfin : fin = AwzanQanun.finalWasl ∨ fin = AwzanQawanin.finalWaqf) :
    AwzanMughlaq.hukmJumla AwzanQanun.conflict fin
        ((pre ++ A116.Amil.applyMark x h :: post).map (fun w => AwzanMughlaq.slgeW (w.map enc))) =
      AwzanMughlaq.hukmJumla AwzanQanun.conflict fin
        ((pre ++ A116.Amil.applyMark x h' :: post).map (fun w => AwzanMughlaq.slgeW (w.map enc))) := by
  rcases List.eq_nil_or_concat x with rfl | ⟨u, c, rfl⟩
  · exact absurd rfl hx
  rw [List.concat_eq_append]
  have e : ∀ g : A116.Haraka, (A116.Amil.applyMark (u ++ [c]) g).map enc = u.map enc ++ [4 * c.carrier.val + g.index] := by
    intro g; rw [enc_applyMark]
    simp only [List.map_append, List.map_cons, List.map_nil, badalAkhir,
      List.getLast?_append, List.getLast?_singleton, Option.some_or, List.dropLast_concat]
    have := haraka_index_lt c.haraka
    have hc : (4 * c.carrier.val + c.haraka.index) / 4 = c.carrier.val := by omega
    simp [enc, hc]
  have hi : ∀ g : A116.Haraka, g ≠ .sukun → g.index < 3 := by intro g hg; cases g <;> simp_all [A116.Haraka.index]
  have key := jumla_la_tara_haraka (pre.map (·.map enc)) (post.map (·.map enc)) (u.map enc) c.carrier.val h.index h'.index
    c.carrier.isLt (hi h hh) (hi h' hh') fin hfin
  simpa [List.map_append, List.map_map, Function.comp_def, e] using key

/-! ## ١١. المنهجُ برجًا: القانونُ ثمّ القسمُ ثمّ العلامة، ولا يُرى ما فوق طبقةٍ سقطت -/

/-- لفظٌ في الجملة: خاناتُه بترتيب المالك، وقسمُه، وصنفُه المعرب من `Qism.Cls` للمالك (`none`: مبنيٌّ أو حرف)، وهل هو منوَّن
(من بقيّة الرسم في شهادة البوّابة: نونُ التنوين خانةٌ ساكنةٌ لا تُميَّز من النون بالخانات وحدها). -/
structure Lafz where
  khanat : List Nat
  qism : Tarkib.Qism
  sinf : Option Cls
  munawwan : Bool

/-- حالُ خانة العلامة: الأخيرة، أو التي قبلها إن كان منوَّنًا. -/
def halAlama (l : Lafz) : Option Nat :=
  ((if l.munawwan then l.khanat.dropLast else l.khanat).getLast?).map (· % 4)

/-- **قراءةُ العلامة من الخانات**: كلُّ حالة إعرابٍ لصنف اللفظ آخرُها حركةٌ أصليّةٌ هي حالُ خانة العلامة
(`Qism.ending` و`Amil.harakaOf` للمالك)؛ والمبنيُّ لا علامةَ له. والآخرُ الفرعيّ (واو، ألف، ياء، نون) لا يُقرأ من حركةٍ فلا يُعيِّن. -/
def alamatOf (l : Lafz) : List (Option Irab) :=
  match l.sinf with
  | Option.none => [Option.none]
  | some c => (kullIrab.filter fun i =>
      match ending c i with
      | some e => (A116.Amil.harakaOf e).map A116.Haraka.index == halAlama l
      | Option.none => false).map some

theorem halAlama_applyMark (w : List A116.Cell) (hw : w ≠ []) (h : A116.Haraka) (q : Tarkib.Qism)
    (s : Option Cls) : halAlama ⟨(A116.Amil.applyMark w h).map enc, q, s, false⟩ = some h.index := by
  rcases List.eq_nil_or_concat w with rfl | ⟨u, c, rfl⟩
  · exact absurd rfl hw
  rw [List.concat_eq_append, A116.Amil.applyMark_snoc]
  have := haraka_index_lt h
  simp only [halAlama, Bool.false_eq_true, ↓reduceIte, List.map_append, List.map_cons, List.map_nil,
    List.getLast?_append, List.getLast?_singleton, Option.some_or, Option.map_some, enc]
  congr 1
  omega

/-- **العلامةُ ذهابًا وإيابًا**: ما يضعه العاملُ بـ`Amil.applyMark` على آخر كلمةٍ غير منوَّنة يقرؤه `alamatOf` حالةً إعرابيّة،
لكلّ صنفٍ آخرُه في تلك الحالة حركةٌ أصليّة. فالجسرُ بين التركيب والخانات قراءةٌ لا افتراض. -/
theorem alama_dhahaban_iyaban (w : List A116.Cell) (hw : w ≠ []) (c : Cls) (i : Irab) (e : Ending)
    (h : A116.Haraka) (he : ending c i = some e) (hh : A116.Amil.harakaOf e = some h) (q : Tarkib.Qism) :
    some i ∈ alamatOf ⟨(A116.Amil.applyMark w h).map enc, q, some c, false⟩ := by
  simp only [alamatOf, List.mem_map, List.mem_filter]
  refine ⟨i, ⟨mem_kullIrab i, ?_⟩, rfl⟩
  rw [he, halAlama_applyMark w hw h q (some c)]
  show (Option.map A116.Haraka.index (A116.Amil.harakaOf e) == some h.index) = true
  rw [hh]
  simp

/-- طبقةُ القانون: الألفاظُ موصولةً بالفصل، موقوفًا على آخرها. -/
def qanunB (ls : List Lafz) : Bool :=
  AwzanMughlaq.hukmJumla AwzanQanun.conflict AwzanQawanin.finalWaqf (ls.map fun l => AwzanMughlaq.slgeW l.khanat)

/-- طبقةُ القسم: أقسامُ الألفاظ أقسامُ النمط بترتيبها. -/
def qismB (j : Jumla) (ls : List Lafz) : Bool := ls.map Lafz.qism == (nasaq j).map Prod.fst

/-- طبقةُ العلامة معيَّنةً: لكلّ لفظٍ علامةٌ واحدةٌ هي علامةُ موضعه. -/
def muayyanB (j : Jumla) (ls : List Lafz) : Bool := (ls.zip (nasaq j)).all fun p => alamatOf p.1 == [p.2.2]

/-- طبقةُ العلامة محتمَلةً: علامةُ الموضع بين محتملات كلّ لفظ. -/
def muhtamalB (j : Jumla) (ls : List Lafz) : Bool := (ls.zip (nasaq j)).all fun p => (alamatOf p.1).contains p.2.2

open A116.Silsila in
/-- **الحكمُ المركّب** على نمطٍ وألفاظه، ثلاثيٌّ بنوع المالك (`Silsila.Hal`). -/
def hukm (j : Jumla) (ls : List Lafz) : Hal :=
  if !salima j then .laHukm .kharij
  else if !qanunB ls then .laHukm (.rafd "قانون116")
  else if !qismB j ls then .laHukm (.rafd "قسم")
  else if muayyanB j ls then .muayyan "مرخّص"
  else if muhtamalB j ls then .muhtamal ["مرخّص"]
  else .laHukm (.rafd "علامة")

open A116.Silsila in
/-- **الترتيب**: ما سقط في القانون سقط بها أيًّا كانت أقسامُ الألفاظ وعلاماتُها — لا طبقةَ فوقه تستدركه. -/
theorem hukm_qanun_awwalan (j : Jumla) (ls : List Lafz) (hj : salima j = true) (hq : qanunB ls = false) :
    hukm j ls = .laHukm (.rafd "قانون116") := by
  simp [hukm, hj, hq]

open A116.Silsila in
theorem hukm_qism_thaniyan (j : Jumla) (ls : List Lafz) (hj : salima j = true) (hq : qanunB ls = true)
    (hk : qismB j ls = false) : hukm j ls = .laHukm (.rafd "قسم") := by
  simp [hukm, hj, hq, hk]

open A116.Silsila in
/-- **الترخيص**: «مرخَّص» معيَّنًا إذا وفقط إذا سلم النمطُ وقبل القانونُ الألفاظَ ووافقت الأقسامُ والعلامات. -/
theorem murakhkhas_iff (j : Jumla) (ls : List Lafz) :
    hukm j ls = .muayyan "مرخّص" ↔
      salima j = true ∧ qanunB ls = true ∧ qismB j ls = true ∧ muayyanB j ls = true := by
  unfold hukm
  by_cases h1 : salima j <;> by_cases h2 : qanunB ls <;> by_cases h3 : qismB j ls <;>
    by_cases h4 : muayyanB j ls <;> by_cases h5 : muhtamalB j ls <;> simp [h1, h2, h3, h4, h5]

open A116.Silsila in
/-- **ثلاثيّ** (`Silsila.thulathi` للمالك): لكلّ نمطٍ وألفاظٍ حكمٌ معيَّنٌ أو محتمَلٌ أو «لا حكم» باسمه. -/
theorem hukm_thulathi (j : Jumla) (ls : List Lafz) :
    (∃ v, hukm j ls = .muayyan v) ∨ (∃ vs, hukm j ls = .muhtamal vs) ∨ (∃ s, hukm j ls = .laHukm s) :=
  thulathi _

/-- لفظان متشابهان: كلمتاهما متشابهتان عند القانون، وقسمُهما واحد، والعلاماتُ المقروءةُ منهما واحدة. -/
def lafzShabih (l l' : Lafz) : Prop :=
  shabih (AwzanMughlaq.slgeW l.khanat) (AwzanMughlaq.slgeW l'.khanat) ∧ l.qism = l'.qism ∧ alamatOf l = alamatOf l'

theorem zawji_map {ls ls' : List Lafz} (h : Zawji lafzShabih ls ls') :
    Zawji shabih (ls.map fun l => AwzanMughlaq.slgeW l.khanat) (ls'.map fun l => AwzanMughlaq.slgeW l.khanat) ∧
    ls.map Lafz.qism = ls'.map Lafz.qism ∧
    ∀ N : List Ramz, (ls.zip N).map (fun p => (alamatOf p.1, p.2)) = (ls'.zip N).map (fun p => (alamatOf p.1, p.2)) := by
  induction h with
  | nil => exact ⟨.nil, rfl, fun _ => rfl⟩
  | @cons x y l l' hxy _ ih =>
    refine ⟨.cons hxy.1 ih.1, by simp [hxy.2.1, ih.2.1], ?_⟩
    intro N
    cases N with
    | nil => rfl
    | cons r N => simp [hxy.2.2, ih.2.2 N]

/-- **التحليل**: الحكمُ المركّب يتعلّق بكلّ لفظٍ بحال كلمته عند القانون (حالةٌ من الـ97، والثلاثُ 1–3 واحدة)، وحاملِ أوّلها،
وقسمِه، والعلاماتِ المقروءةِ منه — لا غير؛ فالجبرُ على الجملة جبرٌ على توقيعاتٍ منتهية. -/
theorem hukm_tahlil (j : Jumla) (ls ls' : List Lafz) (h : Zawji lafzShabih ls ls') : hukm j ls = hukm j ls' := by
  obtain ⟨h1, h2, h3⟩ := zawji_map h
  have hq : qanunB ls = qanunB ls' := hukm_shabih _ (by decide) _ _ h1
  have hk : qismB j ls = qismB j ls' := by simp [qismB, h2]
  have hm : muayyanB j ls = muayyanB j ls' := by
    have := congrArg (List.all · (fun q => q.1 == [q.2.2])) (h3 (nasaq j))
    simpa [muayyanB, List.all_map, Function.comp_def] using this
  have hp : muhtamalB j ls = muhtamalB j ls' := by
    have := congrArg (List.all · (fun q => q.1.contains q.2.2)) (h3 (nasaq j))
    simpa [muhtamalB, List.all_map, Function.comp_def] using this
  simp [hukm, hq, hk, hm, hp]

/-- **استقلالُ الطبقتين**: إبدالُ حركة آخر لفظٍ بحركةٍ أخرى من الثلاث لا يغيّر طبقةَ القانون؛ فلا يتغيّر الحكمُ إلّا من طبقة العلامة. -/
theorem qanun_la_yara_alama (pre post : List Lafz) (u : List Nat) (c v w : Nat) (q : Tarkib.Qism)
    (s s' : Option Cls) (m m' : Bool) (hc : c < 29) (hv : v < 3) (hw : w < 3) :
    qanunB (pre ++ ⟨u ++ [4 * c + v], q, s, m⟩ :: post) = qanunB (pre ++ ⟨u ++ [4 * c + w], q, s', m'⟩ :: post) := by
  unfold qanunB
  have key := jumla_la_tara_haraka (pre.map (·.khanat)) (post.map (·.khanat)) u c v w hc hv hw _ (.inr rfl)
  simpa [List.map_append, List.map_map, Function.comp_def] using key

/-! ### شاهدٌ على الخانات: «إِنَّ اللَّهَ غَفُورٌ» بصور الابتداء من البوّابة -/

def kalimaInna : List A116.Cell := [Ladder.atom 'ء' .kasra, Ladder.atom 'ن' .sukun, Ladder.atom 'ن' .fatha]
def kalimaAllah (h : A116.Haraka) : List A116.Cell :=
  [Ladder.atom 'ء' .fatha, Ladder.atom 'ل' .sukun, Ladder.atom 'ل' .fatha, Ladder.atom 'ا' .sukun, Ladder.atom 'ه' h]
def kalimaGhafur (h : A116.Haraka) : List A116.Cell :=
  [Ladder.atom 'غ' .fatha, Ladder.atom 'ف' .damma, Ladder.atom 'و' .sukun, Ladder.atom 'ر' h, Ladder.atom 'ن' .sukun]

def mithal (h1 h2 : A116.Haraka) : List Lafz :=
  [⟨kalimaInna.map enc, .harf, Option.none, false⟩, ⟨(kalimaAllah h1).map enc, .ism, some .iSahih, false⟩,
   ⟨(kalimaGhafur h2).map enc, .ism, some .iSahih, true⟩]

open A116.Silsila in
/-- مبرهنٌ على الشاهد: النمطُ (إنّ: نصب، رفع) يرخّص «إِنَّ اللَّهَ غَفُورٌ» بالعلامة المقروءة من الخانات، ويردّ «غَفُورًا»
بطبقة العلامة لا بالقانون، ويردّ «اللَّهُ» مرفوعًا اسمًا لإنّ. -/
theorem shahid_inna :
    hukm (.ismMufrad (.lafzi .nasbRaf)) (mithal .fatha .damma) = .muayyan "مرخّص" ∧
    hukm (.ismMufrad (.lafzi .nasbRaf)) (mithal .fatha .fatha) = .laHukm (.rafd "علامة") ∧
    hukm (.ismMufrad (.lafzi .nasbRaf)) (mithal .damma .damma) = .laHukm (.rafd "علامة") ∧
    qanunB (mithal .fatha .fatha) = true ∧ qanunB (mithal .damma .damma) = true := by
  decide +kernel

/-! ## ١٢. الإسنادُ في الأنماط الأساسيّة: فجوةٌ مسمّاة -/

/-- هل النمطُ اسميّةٌ خبرُها شبهُ جملةٍ بعد الابتداء أو إنّ؟ -/
def shibhBilaFil : Jumla → Bool
  | .ismShibh g _ => g == .ibtida || g == .lafzi .nasbRaf
  | _ => false

/-- **الإسنادُ بالتجاور** (`Tarkib.Isnad`) يقوم في الأنماط الأساسيّة السبعة والثلاثين كلّها إلّا ستّة: الاسميّةُ ذاتُ خبر شبه الجملة
بعد الابتداء وإنّ («الحمدُ لله») — لا زوجَ فيها اسمين متجاورين ولا فعلٍ ثمّ اسم. وهي فجوةٌ في تعريف الإسناد بالتجاور لا في النمط:
`ISNAD_ADJACENCY_MISSES_SHIBH_KHABAR`. -/
theorem isnad_asas :
    asas.all (fun j => isnadB ((nasaq j).map Prod.fst) == !shibhBilaFil j) = true ∧
    (asas.filter shibhBilaFil).length = 6 := by
  decide +kernel

theorem la_isnad_hamd : ¬ Tarkib.Isnad (kalimat (nasaq (.ismShibh .ibtida (.lafzi .jarr)))) := by
  rw [isnad_nasaq]; decide

end AwzanTarkib
