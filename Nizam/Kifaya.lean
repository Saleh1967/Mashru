/-
  Nizam/Kifaya.lean — الكفاية: ذاكرةٌ يُجاب منها وحدها عن كلّ سؤالٍ بعد كلّ سلسلة تحديثات، وأخشنُها الذاكرةُ الدنيا، وحدُّها الأدنى في العدد.

  الطلب: رسالةُ المالك 2026-12-21 (17:31) مع ثلاثة مرفقات من نبت ٨ (ملخّصٌ ملصق، وNABT_Bits116_AR.html، وNABT_Bits116.zip
  بصمتُها 2ceac7c3…): «قارن مع هذه واستنتج وطور Mashru». والتصميمُ قرارُ البنّاء، والمقابلةُ كلُّها في `hawkama/مقابلة_نبت8.md`.

  ما في نبت ٨ ومقابلُه هنا (قرأتُ `lean/Minimal.lean` من الحزمة كاملًا، وبنيتُه في الجلسة بلا خطأ):
  * `Same` و`Sufficient` و`coarsest` و`lower_bound` هناك على «الملفّ» (profile، دالّةُ الأجوبة). وفي Mashru `Nizam.Jada` بنى `Mutakafi`
    و`Min` (خارجَ القسمة)، ولم يُبرهَن فيه أنّ Min أخشنُ ذاكرةٍ كافية ولا حدٌّ أدنى. فهنا: `Kafi` و`kafi_min` و`akhshan` و`hadd_adna`،
    وزيادةٌ ليست هناك: الحدُّ في العدد `adad_hadd` (كلُّ ذاكرةٍ كافية في نوعٍ له تعدادٌ كامل لا تقلّ حالاتُها عن الفئات).
  * `refine_queries` هناك للأسئلة وحدها وبشرط تساوي التحديث. وهنا التقييدُ في الوجهين، الأسئلةِ (`fiqaQ`) والتحديثاتِ (`fiqaA`)، وعددُهما.
  * عددُ الفئات 2 و4 و8 لرخصة «فَتَحَ» (الوصلُ وأحدُ المرجعين) حسابٌ بـ JavaScript هناك (`minimal.js`، ولا مبرهنةَ عليه في Lean).
    وهنا مبرهن: `adad_jamid` (2) و`adad_sahbFaqat` (4) و`adad_kamil` (8)، بالتكافؤ نفسِه (`mutakafi_jamid`، `mutakafi_sahbFaqat`،
    `mutakafi_kamil`).
  * وليس هناك: `mutakafi_shuhud` — الشهودُ قائمةٌ تُسحب منها، والتكافؤُ تبديلُها (Perm)؛ و`adad_la_yakfi`: عددُ الشهود وحده ليس ذاكرةً كافية.
  * التنقيةُ المحسوبة (§٦) نظيرُ `refine` في `minimal.js`، وتشغّلها الأداةُ `dhakira` (Qari/Dhakira.lean) لكلّ صيغةِ «و» على «أو» بمفتاحٍ إلى ثمانية.
    ومبرهن على الشاهد: مخرجُها على صيغة «فَتَحَ» هو مخرجُ نبت المسجَّل (`tasfiya_fatah_*`)، والنظامُ البتّيّ هو `kamil` على حالاته الثمان
    (`bitHala_*`)؛ ولم يُبرهَن أنّها تحسب التكافؤَ لكلّ صيغة.

  التعيين (البنّاء): الحالةُ في §٤ ثلاثيُّ بتّاتٍ (الوصل، المرجع الأوّل، الثاني) لا مفاتيحُ نبت بأسمائها؛ والتحديثُ «سحبُ مفتاحٍ أو ردُّه» كما في
  `minimal.js`؛ والسؤالُ واحد: أتجتمع الرخصة. وفي §٥ السحبُ يُسقط كلَّ نسخ الشاهد (`filter`).

  حدٌّ معلَن: المبرهناتُ خواصُّ لهذه النظم المبنيّة، لا شهادةٌ على معنى «فَتَحَ» ولا على مصادر نبت؛ و«الشاهد» في §٥ معرِّفٌ عدديّ لا مودَع.
  وهذه القطعةُ بنيةٌ لا تحكم على تركيبٍ من مصدر، فعدُّها خارج الضابط المجمَّد قراءةُ البنّاء تنتظر إمضاءَ المالك.
-/
import Nizam.Jada

namespace Nizam.Kifaya

open Nizam.Jada

variable {N : Nizam}

/-! ## ١. الكفاية: Min أخشنُ ذاكرةٍ كافية -/

/-- ذاكرةٌ كافية: `ramz` يحفظ من الحالة ما يحفظ، و`fakk` يجيب منه وحده عن كلّ سؤالٍ بعد كلّ سلسلة تحديثات. -/
def Kafi (N : Nizam) {C : Type} (ramz : N.S → C) (fakk : C → List N.A → N.Q → N.O) : Prop :=
  ∀ s w q, fakk (ramz s) w q = N.sual q (run N w s)

/-- الجوابُ من فئة التكافؤ. -/
def fakkMin (N : Nizam) (x : Jada.Min N) (w : List N.A) (q : N.Q) : N.O :=
  Quotient.lift (s := sitwid N) (fun s => N.sual q (run N w s)) (fun _ _ h => h w q) x

/-- الذاكرةُ الدنيا كافية. -/
theorem kafi_min (N : Nizam) : Kafi N (Jada.Min.mk N) (fakkMin N) := fun _ _ _ => rfl

/-- حالتان في فئةٍ واحدة ⟺ متكافئتان. -/
theorem mk_eq_iff {s t : N.S} : Jada.Min.mk N s = Jada.Min.mk N t ↔ Mutakafi N s t :=
  ⟨fun h => Quotient.exact h, fun h => Quotient.sound h⟩

/-- **الأخشن:** ما تساوى رمزُه في ذاكرةٍ كافية متكافئ. -/
theorem akhshan {C : Type} {ramz : N.S → C} {fakk : C → List N.A → N.Q → N.O} (h : Kafi N ramz fakk)
    {s t : N.S} (he : ramz s = ramz t) : Mutakafi N s t := fun w q => by
  rw [← h s w q, ← h t w q, he]

/-- فكلُّ ذاكرةٍ كافية تمرّ بها الذاكرةُ الدنيا: ما تساوى رمزُه تساوت فئتُه. -/
theorem akhshan_min {C : Type} {ramz : N.S → C} {fakk : C → List N.A → N.Q → N.O} (h : Kafi N ramz fakk)
    {s t : N.S} (he : ramz s = ramz t) : Jada.Min.mk N s = Jada.Min.mk N t :=
  Quotient.sound (akhshan h he)

/-- **الحدُّ الأدنى:** ما لم يتكافأ لا يتساوى رمزُه في أيّ ذاكرةٍ كافية. -/
theorem hadd_adna {C : Type} {ramz : N.S → C} {fakk : C → List N.A → N.Q → N.O} (h : Kafi N ramz fakk)
    {s t : N.S} (hn : ¬ Mutakafi N s t) : ramz s ≠ ramz t := fun he => hn (akhshan h he)

/-- قائمةٌ بلا تكرارٍ كلُّ عناصرها في m لا تطول على m. -/
theorem tul_le {α : Type} : ∀ {l m : List α}, l.Nodup → (∀ x ∈ l, x ∈ m) → l.length ≤ m.length := by
  classical
  intro l
  induction l with
  | nil => intro m _ _; exact Nat.zero_le _
  | cons a l ih =>
    intro m hn hs
    rw [List.nodup_cons] at hn
    have ham : a ∈ m := hs a (List.mem_cons_self ..)
    have h1 : ∀ x ∈ l, x ∈ m.erase a := fun x hx =>
      (List.mem_erase_of_ne (fun (e : x = a) => hn.1 (e ▸ hx))).2 (hs x (List.mem_cons_of_mem a hx))
    have h2 := ih hn.2 h1
    rw [List.length_erase_of_mem ham] at h2
    have h3 : 0 < m.length := List.length_pos_of_mem ham
    simp only [List.length_cons]
    omega

/-- ما لا تكرارَ في صورته لا تكرارَ فيه. -/
theorem nodup_of_map {α β : Type} {f : α → β} {l : List α} (h : (l.map f).Nodup) : l.Nodup := by
  unfold List.Nodup at h ⊢
  rw [List.pairwise_map] at h
  exact h.imp fun hne heq => hne (congrArg f heq)

/-- **الحدُّ في العدد:** إن كانت ذاكرةٌ كافية في نوعٍ يعدّه `cs` كاملًا، فكلُّ تعدادٍ بلا تكرارٍ لفئات N لا يطول على `cs`:
    لا ذاكرةَ كافية بحالاتٍ أقلَّ من الفئات. -/
theorem adad_hadd {C : Type} {ramz : N.S → C} {fakk : C → List N.A → N.Q → N.O} (h : Kafi N ramz fakk)
    {es : List (Jada.Min N)} (he : es.Nodup) {cs : List C} (hc : ∀ c, c ∈ cs) : es.length ≤ cs.length := by
  let g : Jada.Min N → C := fun x => ramz (Classical.choose (Quotient.exists_rep x))
  have hg : ∀ x y, g x = g y → x = y := by
    intro x y hxy
    have hx := Classical.choose_spec (Quotient.exists_rep x)
    have hy := Classical.choose_spec (Quotient.exists_rep y)
    rw [← hx, ← hy]
    exact akhshan_min h hxy
  have hn : (es.map g).Nodup := nodup_map_inj hg he
  have := tul_le hn (fun c _ => hc c)
  rwa [List.length_map] at this

/-! ## ٢. التقييد: أسئلةٌ أقلّ أو تحديثاتٌ أقلّ، فذاكرةٌ أخشن -/

/-- أسئلةٌ أقلّ: كلُّ سؤالٍ جديدٍ سؤالٌ قديمٌ بـ `f`، والتحديثُ هو هو. -/
def fiqaQ (N : Nizam) {Q' : Type} (f : Q' → N.Q) : Nizam where
  S := N.S
  Q := Q'
  O := N.O
  A := N.A
  sual q s := N.sual (f q) s
  tahdith := N.tahdith

/-- تحديثاتٌ أقلّ: كلُّ تحديثٍ جديدٍ تحديثٌ قديمٌ بـ `g`، والسؤالُ هو هو. -/
def fiqaA (N : Nizam) {A' : Type} (g : A' → N.A) : Nizam where
  S := N.S
  Q := N.Q
  O := N.O
  A := A'
  sual := N.sual
  tahdith a s := N.tahdith (g a) s

theorem run_fiqaQ {Q' : Type} (f : Q' → N.Q) (w : List N.A) (s : N.S) : run (fiqaQ N f) w s = run N w s := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih => exact ih (N.tahdith a s)

theorem run_fiqaA {A' : Type} (g : A' → N.A) (w : List A') (s : N.S) : run (fiqaA N g) w s = run N (w.map g) s := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih => exact ih (N.tahdith (g a) s)

/-- ما تكافأ في الأصل تكافأ بأسئلةٍ أقلّ. -/
theorem mutakafi_fiqaQ {Q' : Type} (f : Q' → N.Q) {s t : N.S} (h : Mutakafi N s t) : Mutakafi (fiqaQ N f) s t := by
  intro w q
  show N.sual (f q) (run (fiqaQ N f) w s) = N.sual (f q) (run (fiqaQ N f) w t)
  rw [run_fiqaQ f w s, run_fiqaQ f w t]
  exact h w (f q)

/-- ما تكافأ في الأصل تكافأ بتحديثاتٍ أقلّ. -/
theorem mutakafi_fiqaA {A' : Type} (g : A' → N.A) {s t : N.S} (h : Mutakafi N s t) : Mutakafi (fiqaA N g) s t := by
  intro w q
  show N.sual q (run (fiqaA N g) w s) = N.sual q (run (fiqaA N g) w t)
  rw [run_fiqaA g w s, run_fiqaA g w t]
  exact h (w.map g) q

/-- فئاتُ الأصل ذاكرةٌ كافية للنظام بأسئلةٍ أقلّ. -/
theorem kafi_fiqaQ {Q' : Type} (f : Q' → N.Q) :
    Kafi (fiqaQ N f) (Jada.Min.mk N) (fun x w q => fakkMin N x w (f q)) := by
  intro s w q
  show N.sual (f q) (run N w s) = N.sual (f q) (run (fiqaQ N f) w s)
  rw [run_fiqaQ f w s]

/-- وفئاتُ الأصل ذاكرةٌ كافية للنظام بتحديثاتٍ أقلّ. -/
theorem kafi_fiqaA {A' : Type} (g : A' → N.A) :
    Kafi (fiqaA N g) (Jada.Min.mk N) (fun x w q => fakkMin N x (w.map g) q) := by
  intro s w q
  show N.sual q (run N (w.map g) s) = N.sual q (run (fiqaA N g) w s)
  rw [run_fiqaA g w s]

/-- **أسئلةٌ أقلّ، فئاتٌ لا تزيد:** كلُّ تعدادٍ بلا تكرارٍ لفئات المقيَّد لا يطول على تعدادٍ كاملٍ لفئات الأصل. -/
theorem adad_fiqaQ {Q' : Type} (f : Q' → N.Q) {es : List (Jada.Min (fiqaQ N f))} (he : es.Nodup)
    {cs : List (Jada.Min N)} (hc : ∀ c, c ∈ cs) : es.length ≤ cs.length :=
  adad_hadd (kafi_fiqaQ f) he hc

/-- **تحديثاتٌ أقلّ، فئاتٌ لا تزيد.** -/
theorem adad_fiqaA {A' : Type} (g : A' → N.A) {es : List (Jada.Min (fiqaA N g))} (he : es.Nodup)
    {cs : List (Jada.Min N)} (hc : ∀ c, c ∈ cs) : es.length ≤ cs.length :=
  adad_hadd (kafi_fiqaA g) he hc

/-! ## ٣. المفتاح: إن حدّد الجوابَ وحُفظ تحت التحديث فهو التكافؤ، وعددُ الفئات عددُ قيمه -/

/-- مفتاحٌ يحدّد الجوابَ الآن ويُحفظ تساويه تحت كلّ تحديث: ما تساوى مفتاحُه متكافئ. -/
theorem mutakafi_bil_miftah {K : Type} (k : N.S → K)
    (hs : ∀ s t, k s = k t → ∀ q, N.sual q s = N.sual q t)
    (ht : ∀ s t a, k s = k t → k (N.tahdith a s) = k (N.tahdith a t))
    {s t : N.S} (h : k s = k t) : Mutakafi N s t := by
  intro w q
  induction w generalizing s t with
  | nil => exact hs s t h q
  | cons a w ih => exact ih (ht s t a h)

/-- إن كان التكافؤُ تساويَ مفتاح، وكانت مفاتيحُ `reps` تعدادًا كاملًا بلا تكرارٍ لنوع المفاتيح، ففئاتُ `reps` تعدادٌ كذلك لفئات N. -/
theorem taadad_bil_miftah {K : Type} (k : N.S → K) (hk : ∀ s t, Mutakafi N s t ↔ k s = k t)
    {reps : List N.S} (hr : Taadad (reps.map k)) : Taadad (reps.map (Jada.Min.mk N)) := by
  let k' : Jada.Min N → K := Quotient.lift (s := sitwid N) k (fun s t h => (hk s t).1 h)
  have hkk : (reps.map (Jada.Min.mk N)).map k' = reps.map k := by
    rw [List.map_map]
    rfl
  refine ⟨nodup_of_map (f := k') (by rw [hkk]; exact hr.1), fun x => ?_⟩
  induction x using Quotient.inductionOn with
  | h s =>
    obtain ⟨r, hr', hrs⟩ := List.mem_map.1 (hr.2 (k s))
    exact List.mem_map.2 ⟨r, hr', Quotient.sound ((hk r s).2 hrs)⟩

/-- فكلُّ تعدادٍ كاملٍ بلا تكرارٍ لفئات N طولُه طولُ `reps`. -/
theorem adad_bil_miftah {K : Type} (k : N.S → K) (hk : ∀ s t, Mutakafi N s t ↔ k s = k t)
    {reps : List N.S} (hr : Taadad (reps.map k)) {es : List (Jada.Min N)} (he : Taadad es) : es.length = reps.length := by
  rw [taadad_tul he (taadad_bil_miftah k hk hr), List.length_map]

/-! ## ٤. رخصةُ «فَتَحَ» في نبت ٨: الوصلُ وأحدُ المرجعين، بثلاثة أنظمةٍ للتحديث -/

/-- مفاتيحُ الشهود الثلاثة: الوصل (`link:8.109` في نبت) والمرجعان (`ref:lex.فتح`، `ref:lex.فتح.2`). -/
inductive Miftah where
  | wasl
  | marjaA
  | marjaB
  deriving DecidableEq, Repr

/-- الحالة: أيُّ المفاتيح حاضر (الوصل، المرجع الأوّل، الثاني). -/
abbrev Hala : Type := Bool × Bool × Bool

/-- ردُّ مفتاحٍ (`true`) أو سحبُه (`false`). -/
def wad : Miftah → Bool → Hala → Hala
  | .wasl, v, (_, a, b) => (v, a, b)
  | .marjaA, v, (l, _, b) => (l, v, b)
  | .marjaB, v, (l, a, _) => (l, a, v)

/-- الرخصة: الوصلُ وأحدُ المرجعين (J = L(A+B−AB) في نبت). -/
def rukhsa : Hala → Bool
  | (l, a, b) => l && (a || b)

/-- النظامُ الكامل: كلُّ مفتاحٍ يُسحب ويُردّ، والسؤالُ واحد: أتجتمع الرخصة؟ -/
@[reducible] def kamil : Nizam where
  S := Hala
  Q := Unit
  O := Bool
  A := Miftah × Bool
  sual _ s := rukhsa s
  tahdith e s := wad e.1 e.2 s

/-- السحبُ وحده: تقييدُ `kamil` على تحديثات السحب. -/
def sahbFaqat : Nizam := fiqaA kamil (fun k : Miftah => (k, false))

/-- الجامد: لا تحديث. -/
def jamid : Nizam := fiqaA kamil (fun e : Empty => e.elim)

/-- **مع الردّ تُميَّز الحالاتُ الثمان كلُّها:** التكافؤُ تساوٍ. -/
theorem mutakafi_kamil (s t : Hala) : Mutakafi kamil s t ↔ s = t := by
  refine ⟨fun h => ?_, fun h => h ▸ fun _ _ => rfl⟩
  have h1 : rukhsa (wad .marjaA true s) = rukhsa (wad .marjaA true t) := h [(Miftah.marjaA, true)] ()
  have h2 : rukhsa (wad .marjaB false (wad .wasl true s)) = rukhsa (wad .marjaB false (wad .wasl true t)) :=
    h [(Miftah.wasl, true), (Miftah.marjaB, false)] ()
  have h3 : rukhsa (wad .marjaA false (wad .wasl true s)) = rukhsa (wad .marjaA false (wad .wasl true t)) :=
    h [(Miftah.wasl, true), (Miftah.marjaA, false)] ()
  revert h1 h2 h3
  obtain ⟨l, a, b⟩ := s
  obtain ⟨l', a', b'⟩ := t
  cases l <;> cases a <;> cases b <;> cases l' <;> cases a' <;> cases b' <;> decide

/-- مفتاحُ السحب: (الوصلُ والمرجعُ الأوّل، الوصلُ والمرجعُ الثاني). -/
def miftahSahb : Hala → Bool × Bool
  | (l, a, b) => (l && a, l && b)

/-- **بالسحب وحده يكفي من الثلاثة بتّان:** التكافؤُ تساوي مفتاح السحب. -/
theorem mutakafi_sahbFaqat (s t : Hala) : Mutakafi sahbFaqat s t ↔ miftahSahb s = miftahSahb t := by
  constructor
  · intro h
    have h1 : rukhsa (wad .marjaB false s) = rukhsa (wad .marjaB false t) := h [Miftah.marjaB] ()
    have h2 : rukhsa (wad .marjaA false s) = rukhsa (wad .marjaA false t) := h [Miftah.marjaA] ()
    revert h1 h2
    obtain ⟨l, a, b⟩ := s
    obtain ⟨l', a', b'⟩ := t
    cases l <;> cases a <;> cases b <;> cases l' <;> cases a' <;> cases b' <;> decide
  · refine mutakafi_bil_miftah (N := sahbFaqat) miftahSahb (fun s t h _ => ?_) (fun s t k h => ?_)
    · show rukhsa s = rukhsa t
      revert h
      obtain ⟨l, a, b⟩ := s
      obtain ⟨l', a', b'⟩ := t
      cases l <;> cases a <;> cases b <;> cases l' <;> cases a' <;> cases b' <;> decide
    · show miftahSahb (wad k false s) = miftahSahb (wad k false t)
      revert h
      obtain ⟨l, a, b⟩ := s
      obtain ⟨l', a', b'⟩ := t
      cases k <;> cases l <;> cases a <;> cases b <;> cases l' <;> cases a' <;> cases b' <;> decide

/-- **الجامدُ لا يرى إلّا الرخصةَ الآن.** -/
theorem mutakafi_jamid (s t : Hala) : Mutakafi jamid s t ↔ rukhsa s = rukhsa t := by
  constructor
  · intro h
    exact h [] ()
  · intro h w q
    cases w with
    | nil => exact h
    | cons e _ => exact Empty.elim e

/-- الحالاتُ الثمان بترتيب `states` في minimal.js (البتُّ 0 الوصل). -/
def thamaniya : List Hala :=
  [(false, false, false), (true, false, false), (false, true, false), (true, true, false),
   (false, false, true), (true, false, true), (false, true, true), (true, true, true)]

theorem taadad_thamaniya : Taadad thamaniya :=
  ⟨by decide, fun ⟨l, a, b⟩ => by cases l <;> cases a <;> cases b <;> decide⟩

/-- **ثماني فئات** مع الردّ: كلُّ تعدادٍ كاملٍ بلا تكرارٍ لفئات `kamil` طولُه 8. -/
theorem adad_kamil {es : List (Jada.Min kamil)} (he : Taadad es) : es.length = 8 := by
  have hr : Taadad (thamaniya.map id) := by rw [List.map_id]; exact taadad_thamaniya
  rw [adad_bil_miftah (N := kamil) id (fun s t => mutakafi_kamil s t) hr he]
  rfl

/-- ممثّلو فئات السحب: مفاتيحُها `arbaa` بترتيبها. -/
def mumaththilSahb : List Hala := [(false, false, false), (true, false, true), (true, true, false), (true, true, true)]

theorem mumaththilSahb_miftah : mumaththilSahb.map miftahSahb = arbaa := by decide

/-- **أربعُ فئات** بالسحب وحده. -/
theorem adad_sahbFaqat {es : List (Jada.Min sahbFaqat)} (he : Taadad es) : es.length = 4 := by
  have hr : Taadad (mumaththilSahb.map miftahSahb) := by rw [mumaththilSahb_miftah]; exact taadad_arbaa
  rw [adad_bil_miftah (N := sahbFaqat) miftahSahb (fun s t => mutakafi_sahbFaqat s t) hr he]
  rfl

theorem taadad_bool : Taadad [false, true] := ⟨by decide, fun b => by cases b <;> decide⟩

/-- **فئتان** للجامد. -/
theorem adad_jamid {es : List (Jada.Min jamid)} (he : Taadad es) : es.length = 2 := by
  have hr : Taadad ([((false, false, false) : Hala), (true, true, true)].map rukhsa) := taadad_bool
  rw [adad_bil_miftah (N := jamid) rukhsa (fun s t => mutakafi_jamid s t) hr he]
  rfl

/-! ## ٥. الوزنُ قائمةُ شهوده: العددُ وحده لا يكفي ذاكرةً -/

/-- الشهود: قائمةُ معرِّفاتٍ قد تتكرّر؛ والسؤالُ عددُها؛ والتحديثُ سحبُ شاهدٍ بمعرِّفه (كلِّ نسخه). -/
@[reducible] def shuhud : Nizam where
  S := List Nat
  Q := Unit
  O := Nat
  A := Nat
  sual _ l := l.length
  tahdith p l := l.filter (· != p)

/-- السحبُ يحفظ التبديل. -/
theorem run_shuhud_perm {l m : List Nat} (h : l.Perm m) (w : List Nat) :
    (run shuhud w l).Perm (run shuhud w m) := by
  induction w generalizing l m with
  | nil => exact h
  | cons p w ih => exact ih (h.filter _)

/-- نسخُ الشاهد p وما بقي بعد سحبه هما القائمة. -/
theorem count_add_filter (p : Nat) : ∀ l : List Nat, l.count p + (l.filter (· != p)).length = l.length
  | [] => rfl
  | x :: l => by
    have ih := count_add_filter p l
    rw [List.count_cons]
    cases hx : x == p
    · have hb : (fun y => y != p) x = true := by simp [bne, hx]
      rw [List.filter_cons_of_pos (p := fun y => y != p) (a := x) (l := l) hb]
      simp only [List.length_cons, Bool.false_eq_true, ite_false]
      omega
    · have hb : ¬ (fun y => y != p) x = true := by simp [bne, hx]
      rw [List.filter_cons_of_neg (p := fun y => y != p) (a := x) (l := l) hb]
      simp only [List.length_cons, ite_true]
      omega

/-- **التكافؤُ تبديل:** حالتان لا تُميَّزان بأيّ سلسلة سحبٍ إذا وفقط إذا كانتا القائمةَ نفسَها بترتيبٍ آخر. -/
theorem mutakafi_shuhud (l m : List Nat) : Mutakafi shuhud l m ↔ l.Perm m := by
  constructor
  · intro h
    rw [List.perm_iff_count]
    intro p
    have h0 : l.length = m.length := h [] ()
    have h1 : (l.filter (· != p)).length = (m.filter (· != p)).length := h [p] ()
    have e1 := count_add_filter p l
    have e2 := count_add_filter p m
    omega
  · intro h w _
    exact (run_shuhud_perm h w).length_eq

/-- **عددُ الشهود ليس ذاكرةً كافية:** لأيّ مفكِّك، [0] و[1] بعددٍ واحد، وبعد سحب 0 يفترقان. -/
theorem adad_la_yakfi (fakk : Nat → List Nat → Unit → Nat) : ¬ Kafi shuhud (fun l : List Nat => l.length) fakk := by
  intro h
  have hm := akhshan h (s := [0]) (t := [1]) rfl
  have h1 : ([0].filter (· != 0)).length = ([1].filter (· != 0)).length := hm [0] ()
  exact absurd h1 (by decide)

/-! ## ٦. التنقيةُ المحسوبة: نظيرُ `refine` في minimal.js لكلّ صيغةِ «و» على «أو» -/

/-- صيغةُ رخصة: بنودٌ تجتمع، وكلُّ بندٍ مفاتيحُ يكفي أحدُها (أرقامُها من 0). -/
abbrev Sigha : Type := List (List Nat)

/-- الرخصةُ على حالةٍ رقميّة: البتُّ j حاضرٌ إذا كان 1. -/
def rukhsaB (F : Sigha) (s : Nat) : Bool := F.all fun c => c.any fun j => s.testBit j

/-- التحرير (j، v): ردُّ المفتاح j إن كان v، وإلّا سحبُه (نظيرُ `move` في minimal.js). -/
def tahrir (s : Nat) (e : Nat × Bool) : Nat :=
  if s.testBit e.1 then (if e.2 then s else s - 2 ^ e.1) else (if e.2 then s + 2 ^ e.1 else s)

/-- التحريراتُ كلُّها بترتيب `edits` في minimal.js: لكلّ مفتاحٍ السحبُ ثمّ الردّ. -/
def tahriratKamil (k : Nat) : List (Nat × Bool) := (List.range k).flatMap fun j => [(j, false), (j, true)]

/-- السحبُ وحده (نظيرُ `edits.filter(x => !x.on)`). -/
def tahriratSahb (k : Nat) : List (Nat × Bool) := (List.range k).map fun j => (j, false)

/-- الصفوفُ المتمايزة بترتيب أوّل ورود (نظيرُ `[...new Set(rows)]`). -/
def awwalWurud : List (List Nat) → List (List Nat) → List (List Nat)
  | acc, [] => acc
  | acc, r :: rs => awwalWurud (if acc.contains r then acc else acc ++ [r]) rs

/-- موضعُ الصفّ في القائمة (نظيرُ `codes.indexOf`). -/
def raqm (r : List Nat) : List (List Nat) → Nat
  | [] => 0
  | c :: cs => if c == r then 0 else raqm r cs + 1

/-- أرقامُ الفئات بأوّل ورود (نظيرُ `classes` في minimal.js). -/
def fiat (rows : List (List Nat)) : List Nat :=
  let codes := awwalWurud [] rows
  rows.map fun r => raqm r codes

/-- المستوى التالي: فئةُ الحالة ثمّ فئاتُ ما يصل إليه كلُّ تحرير. -/
def mustawaTali (n : Nat) (ts : List (Nat × Bool)) (prev : List Nat) : List Nat :=
  fiat ((List.range n).map fun s => prev.getD s 0 :: ts.map fun e => prev.getD (tahrir s e) 0)

/-- الملاحظات: الرخصةُ على كلّ حالة (1 أو 0). -/
def mulahazat (k : Nat) (F : Sigha) : List Nat :=
  (List.range (2 ^ k)).map fun s => if rukhsaB F s then 1 else 0

/-- التكرارُ بوقود: يقف إذا عاد المستوى نفسَه. -/
def tasfiyaAux (n : Nat) (ts : List (Nat × Bool)) : Nat → List (List Nat) → List Nat → List (List Nat)
  | 0, levels, _ => levels
  | fuel + 1, levels, prev =>
    let next := mustawaTali n ts prev
    if next = prev then levels else tasfiyaAux n ts fuel (levels ++ [next]) next

/-- مستوياتُ التنقية حتى تستقرّ: الأوّلُ فئاتُ الملاحظة، وكلُّ مستوًى بعده بتحريرٍ أطول (وقودُها عددُ الحالات وواحد،
    كحلقة minimal.js). -/
def tasfiya (k : Nat) (F : Sigha) (ts : List (Nat × Bool)) : List (List Nat) :=
  let obs := fiat ((mulahazat k F).map fun o => [o])
  tasfiyaAux (2 ^ k) ts (2 ^ k + 1) [obs] obs

/-- عددُ الفئات في كلّ مستوى (نظيرُ `counts`). -/
def adadFiat (levels : List (List Nat)) : List Nat :=
  levels.map fun l => (awwalWurud [] (l.map fun x => [x])).length

/-- صيغةُ «فَتَحَ»: الوصلُ (0) وأحدُ المرجعين (1 أو 2). -/
def fatah : Sigha := [[0], [1, 2]]

/-- **على الشاهد:** مستوياتُ التنقية الكاملة هي `result.levels` المسجَّلة في نبت (results/minimal.json). -/
theorem tasfiya_fatah_kamil : tasfiya 3 fatah (tahriratKamil 3) =
    [[0, 0, 0, 1, 0, 1, 0, 1], [0, 1, 2, 3, 2, 4, 2, 5], [0, 1, 2, 3, 4, 5, 6, 7]] := by decide

/-- **على الشاهد:** وبالسحب وحده هي `withOnlyDrops.levels`. -/
theorem tasfiya_fatah_sahb : tasfiya 3 fatah (tahriratSahb 3) =
    [[0, 0, 0, 1, 0, 1, 0, 1], [0, 0, 0, 1, 0, 2, 0, 3]] := by decide

/-- **على الشاهد:** والجامدُ مستوى الملاحظة وحده. -/
theorem tasfiya_fatah_jamid : tasfiya 3 fatah [] = [[0, 0, 0, 1, 0, 1, 0, 1]] := by decide

/-- الحالةُ البتّيّة ثلاثيُّ بتّاتها الأولى. -/
def bitHala (s : Nat) : Hala := (s.testBit 0, s.testBit 1, s.testBit 2)

/-- رقمُ المفتاح في صيغة «فَتَحَ». -/
def miftahRaqm : Nat → Miftah
  | 0 => .wasl
  | 1 => .marjaA
  | _ => .marjaB

/-- **على الشاهد:** الحالاتُ الثمان بترتيبها هي `thamaniya`. -/
theorem bitHala_thamaniya : (List.range 8).map bitHala = thamaniya := by decide

/-- **على الشاهد:** رخصةُ الصيغة على الحالات الثمان هي `rukhsa`. -/
theorem bitHala_rukhsa : ∀ s, s < 8 → rukhsaB fatah s = rukhsa (bitHala s) := by decide

/-- **على الشاهد:** وكلُّ تحريرٍ هو `wad` بمفتاحه: فالنظامُ البتّيُّ على الحالات الثمان هو `kamil`. -/
theorem bitHala_tahrir : ∀ s, s < 8 → ∀ e ∈ tahriratKamil 3, bitHala (tahrir s e) = wad (miftahRaqm e.1) e.2 (bitHala s) := by
  decide

/-- **العددُ الأخير هو عددُ الفئات المبرهن:** على صيغة «فَتَحَ» آخرُ عددٍ في التنقية الكاملة 8 وهو طولُ كلّ تعدادٍ لفئات
    `kamil`، وبالسحب 4 وهو لـ`sahbFaqat`، وللجامد 2 وهو لـ`jamid`. -/
theorem nihaya_fatah {ek : List (Jada.Min kamil)} (hk : Taadad ek) {es : List (Jada.Min sahbFaqat)} (hs : Taadad es)
    {ej : List (Jada.Min jamid)} (hj : Taadad ej) :
    (adadFiat (tasfiya 3 fatah (tahriratKamil 3))).getLast? = some ek.length ∧
    (adadFiat (tasfiya 3 fatah (tahriratSahb 3))).getLast? = some es.length ∧
    (adadFiat (tasfiya 3 fatah [])).getLast? = some ej.length := by
  rw [adad_kamil hk, adad_sahbFaqat hs, adad_jamid hj]
  decide

end Nizam.Kifaya
