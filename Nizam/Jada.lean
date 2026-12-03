/-
  Nizam/Jada.lean — مبرهنةُ الجداء للذاكرة الدنيا: Min(L ⊗ R) ≅ Min(L) × Min(R).

  الطلب: أمرُ المالك 2026-12-03 («اريد منك ان تثبت مبرهنات lean في Mashru»)، على نصّ المبرهنة في رسالته: إذا كان كلُّ سؤالٍ يقرأ
  مكوّنه، وكلُّ تحديثٍ محلّيٍّ يُنفَّذ مع إبقاء المكوّن الآخر ثابتًا، فالذاكرةُ الدنيا المشتركة جداءُ الذاكرتين، وعددُ الفئات mn.
  ملفُّ البرهان المرفق في رسالته (رابطٌ في مكتبة ChatGPT) لم أستطع قراءته؛ فهذا بناءٌ مستقلٌّ من نصّ المبرهنة، لا نقلٌ منه.

  التعريفات:
  * `Nizam`: حالاتٌ `S`، وأسئلةٌ `Q` بمخرجٍ `O` (`sual`)، وتحديثاتٌ `A` (`tahdith`). وتشغيلُ سلسلة تحديثاتٍ منتهية `run`.
  * التكافؤ `Mutakafi s t`: لكلّ سلسلةٍ منتهية ولكلّ سؤال، الجوابُ بعد السلسلة من s هو الجوابُ من t. والذاكرةُ الدنيا `Min` خارجُ
    القسمة عليه (فئاتُ ما لا يُميَّز بأيّ تجربةٍ منتهية — بناءُ Myhill–Nerode). ويُعرَّف عليها السؤالُ والتحديث (`Min.sual`، `Min.khatwa`).
  * الجداء `jada L R`: الحالةُ زوج، والسؤالُ `inl q` يقرأ المكوّنَ الأيسر وحده و`inr q` الأيمن، والتحديثُ `inl a` يغيّر الأيسرَ ويُبقي
    الأيمن، و`inr a` بالعكس. فالشرطان (قراءةُ المكوّن، والتحديثُ المحلّيّ) مبنيّان في التعريف لا مفروضان.

  المبرهنات (بلا sorry ولا axiom ولا native_decide):
  * `run_jada`: التشغيلُ على الجداء تشغيلٌ لكلّ مكوّنٍ بتحديثاته وحدها.
  * `mutakafi_jada`: التكافؤُ على الجداء ⟺ التكافؤُ على المكوّنين معًا (جوهرُ المبرهنة).
  * `ila`/`min`، و`min_ila`، `ila_min`: تحويلان متعاكسان بين Min(L⊗R) وMin(L)×Min(R).
  * `ila_khatwa_yamin`/`ila_khatwa_yasar`، `ila_sual_yamin`/`ila_sual_yasar`: التحديثُ والسؤالُ يعطيان النتيجةَ نفسها قبل التحويل وبعده.
  * `adad_jada`: كلُّ تعدادٍ بلا تكرارٍ وكاملٍ لفئات الجداء طولُه m·n، حيث m وn طولا أيِّ تعدادين كذلك للمكوّنين (عددُ الفئات mn
    بالضبط، بلا Fintype). و`taadad_jada` يبني ذلك التعداد من تعدادَي المكوّنين.
  * المثالُ المضادّ (§٤): بتّان، سؤالٌ يقرأ الأوّلَ وآخرُ يقرأ الثاني، وتحديثٌ يبدّلهما (ليس محلّيًّا). لكلّ سؤالٍ وحده أربعُ فئات،
    وللسؤالين معًا أربعٌ أيضًا لا 16 (`badil_adad_yamin`، `badil_adad_yasar`، `badil_adad_maan`) — فشرطُ محلّيّة التحديث لازم.

  حدٌّ معلَن: «كلُّ زوجٍ من الفئات قابلٌ للتحقّق» (قابليّةُ الحسم) لا يلزم للمبرهنات هنا؛ يلزم لحساب التعدادين، لا لصحّة العدّ.
  ومثالُ المصراع (4×2=8) لم يُبنَ هنا: تعريفُه في الملفّ الذي لم أقرأه.
-/

namespace Nizam.Jada

/-- نظامٌ: حالات، وأسئلةٌ بمخرج، وتحديثات. -/
structure Nizam where
  S : Type
  Q : Type
  O : Type
  A : Type
  sual : Q → S → O
  tahdith : A → S → S

variable {N : Nizam}

/-- تشغيلُ سلسلة تحديثاتٍ منتهية من اليسار إلى اليمين. -/
def run (N : Nizam) : List N.A → N.S → N.S
  | [], s => s
  | a :: w, s => run N w (N.tahdith a s)

theorem run_cons (a : N.A) (w : List N.A) (s : N.S) : run N (a :: w) s = run N w (N.tahdith a s) := rfl

/-- لا يُميَّزان بأيّ تجربةٍ منتهية. -/
def Mutakafi (N : Nizam) (s t : N.S) : Prop := ∀ (w : List N.A) (q : N.Q), N.sual q (run N w s) = N.sual q (run N w t)

theorem mutakafi_equiv (N : Nizam) : Equivalence (Mutakafi N) where
  refl _ _ _ := rfl
  symm h w q := (h w q).symm
  trans h₁ h₂ w q := (h₁ w q).trans (h₂ w q)

instance sitwid (N : Nizam) : Setoid N.S := ⟨Mutakafi N, mutakafi_equiv N⟩

/-- الذاكرةُ الدنيا: فئاتُ التكافؤ. -/
def Min (N : Nizam) : Type := Quotient (sitwid N)

def Min.mk (N : Nizam) (s : N.S) : Min N := Quotient.mk (sitwid N) s

/-- التكافؤُ مغلقٌ تحت التحديث. -/
theorem mutakafi_tahdith {s t : N.S} (h : Mutakafi N s t) (a : N.A) :
    Mutakafi N (N.tahdith a s) (N.tahdith a t) := fun w q => h (a :: w) q

/-- السؤالُ على الفئة. -/
def Min.sual (q : N.Q) : Min N → N.O :=
  Quotient.lift (N.sual q) (fun _ _ h => h [] q)

/-- التحديثُ على الفئة. -/
def Min.khatwa (a : N.A) : Min N → Min N :=
  Quotient.lift (fun s => Min.mk N (N.tahdith a s)) (fun _ _ h => Quotient.sound (mutakafi_tahdith h a))

/-! ## ١. الجداء -/

/-- الجداء: سؤالٌ يقرأ مكوّنه، وتحديثٌ محلّيٌّ يُبقي الآخر. -/
@[reducible] def jada (L R : Nizam) : Nizam where
  S := L.S × R.S
  Q := L.Q ⊕ R.Q
  O := L.O ⊕ R.O
  A := L.A ⊕ R.A
  sual
    | .inl q, p => .inl (L.sual q p.1)
    | .inr q, p => .inr (R.sual q p.2)
  tahdith
    | .inl a, p => (L.tahdith a p.1, p.2)
    | .inr a, p => (p.1, R.tahdith a p.2)

variable {L R : Nizam}

/-- تحديثاتُ اليمين من سلسلةٍ مختلطة. -/
def yamin : List (L.A ⊕ R.A) → List L.A
  | [] => []
  | .inl a :: w => a :: yamin w
  | .inr _ :: w => yamin w

/-- تحديثاتُ اليسار من سلسلةٍ مختلطة. -/
def yasar : List (L.A ⊕ R.A) → List R.A
  | [] => []
  | .inl _ :: w => yasar w
  | .inr a :: w => a :: yasar w

/-- التشغيلُ على الجداء تشغيلٌ لكلّ مكوّنٍ بتحديثاته وحدها. -/
theorem run_jada (w : List (L.A ⊕ R.A)) (s : L.S) (t : R.S) :
    run (jada L R) w (s, t) = (run L (yamin w) s, run R (yasar w) t) := by
  induction w generalizing s t with
  | nil => rfl
  | cons a w ih =>
    cases a with
    | inl a => exact ih (L.tahdith a s) t
    | inr a => exact ih s (R.tahdith a t)

theorem yamin_map_inl (w : List L.A) : yamin (L := L) (R := R) (w.map .inl) = w := by
  induction w with
  | nil => rfl
  | cons a w ih => simp only [List.map_cons, yamin, ih]

theorem yasar_map_inr (w : List R.A) : yasar (L := L) (R := R) (w.map .inr) = w := by
  induction w with
  | nil => rfl
  | cons a w ih => simp only [List.map_cons, yasar, ih]

/-- **جوهرُ المبرهنة:** التكافؤُ على الجداء ⟺ التكافؤُ على المكوّنين معًا. -/
theorem mutakafi_jada (s s' : L.S) (t t' : R.S) :
    Mutakafi (jada L R) (s, t) (s', t') ↔ Mutakafi L s s' ∧ Mutakafi R t t' := by
  constructor
  · intro h
    refine ⟨fun w q => ?_, fun w q => ?_⟩
    · have := h (w.map .inl) (.inl q)
      simp only [run_jada, yamin_map_inl] at this
      exact Sum.inl.inj this
    · have := h (w.map .inr) (.inr q)
      simp only [run_jada, yasar_map_inr] at this
      exact Sum.inr.inj this
  · rintro ⟨hL, hR⟩ w q
    rw [run_jada, run_jada]
    cases q with
    | inl q => exact congrArg Sum.inl (hL (yamin w) q)
    | inr q => exact congrArg Sum.inr (hR (yasar w) q)

/-! ## ٢. التحويلان المتعاكسان -/

/-- من الفئة المشتركة إلى زوج الفئتين. -/
def ila : Min (jada L R) → Min L × Min R :=
  Quotient.lift (fun p : L.S × R.S => (Min.mk L p.1, Min.mk R p.2)) (by
    rintro ⟨s, t⟩ ⟨s', t'⟩ h
    obtain ⟨hL, hR⟩ := (mutakafi_jada s s' t t').1 h
    exact Prod.ext (Quotient.sound hL) (Quotient.sound hR))

/-- من زوج الفئتين إلى الفئة المشتركة. -/
def min : Min L × Min R → Min (jada L R) := fun x =>
  Quotient.lift₂ (s₁ := sitwid L) (s₂ := sitwid R) (fun s t => Min.mk (jada L R) (s, t))
    (fun _ _ _ _ hL hR => Quotient.sound ((mutakafi_jada _ _ _ _).2 ⟨hL, hR⟩)) x.1 x.2

theorem min_ila (x : Min (jada L R)) : min (ila x) = x := by
  induction x using Quotient.inductionOn with
  | h p => rfl

theorem ila_min (x : Min L × Min R) : ila (min x) = x := by
  obtain ⟨a, b⟩ := x
  induction a using Quotient.inductionOn with
  | h s =>
    induction b using Quotient.inductionOn with
    | h t => rfl

theorem ila_inj {x y : Min (jada L R)} (h : ila x = ila y) : x = y := by
  rw [← min_ila x, ← min_ila y, h]

/-! ## ٣. التحديثُ والسؤالُ قبل التحويل وبعده -/

theorem ila_khatwa_yamin (a : L.A) (x : Min (jada L R)) :
    ila (Min.khatwa (N := jada L R) (.inl a) x) = (Min.khatwa a (ila x).1, (ila x).2) := by
  induction x using Quotient.inductionOn with
  | h p => rfl

theorem ila_khatwa_yasar (a : R.A) (x : Min (jada L R)) :
    ila (Min.khatwa (N := jada L R) (.inr a) x) = ((ila x).1, Min.khatwa a (ila x).2) := by
  induction x using Quotient.inductionOn with
  | h p => rfl

theorem ila_sual_yamin (q : L.Q) (x : Min (jada L R)) :
    Min.sual (N := jada L R) (.inl q) x = .inl (Min.sual q (ila x).1) := by
  induction x using Quotient.inductionOn with
  | h p => rfl

theorem ila_sual_yasar (q : R.Q) (x : Min (jada L R)) :
    Min.sual (N := jada L R) (.inr q) x = .inr (Min.sual q (ila x).2) := by
  induction x using Quotient.inductionOn with
  | h p => rfl

/-! ## ٤. العدد: mn بالضبط -/

/-- تعدادٌ بلا تكرارٍ وكامل. -/
def Taadad {α : Type} (l : List α) : Prop := l.Nodup ∧ ∀ a, a ∈ l

/-- زوجُ التعدادين: كلُّ فئةٍ يسرى مع كلّ فئةٍ يمنى. -/
def zawj {α β : Type} (l : List α) (r : List β) : List (α × β) := l.flatMap fun a => r.map fun b => (a, b)

theorem length_zawj {α β : Type} (l : List α) (r : List β) : (zawj l r).length = l.length * r.length := by
  induction l with
  | nil => simp [zawj]
  | cons a l ih =>
    simp only [zawj, List.flatMap_cons, List.length_append, List.length_map] at ih ⊢
    rw [ih, List.length_cons, Nat.succ_mul, Nat.add_comm]

theorem mem_zawj {α β : Type} {l : List α} {r : List β} {a : α} {b : β} :
    (a, b) ∈ zawj l r ↔ a ∈ l ∧ b ∈ r := by
  simp [zawj]

theorem nodup_map_inj {α β : Type} {f : α → β} {l : List α} (inj : ∀ x y, f x = f y → x = y)
    (hl : l.Nodup) : (l.map f).Nodup := by
  unfold List.Nodup at hl ⊢
  rw [List.pairwise_map]
  exact hl.imp fun hne heq => hne (inj _ _ heq)

theorem nodup_zawj {α β : Type} {l : List α} {r : List β} (hl : l.Nodup) (hr : r.Nodup) :
    (zawj l r).Nodup := by
  induction l with
  | nil => simp [zawj]
  | cons a l ih =>
    rw [List.nodup_cons] at hl
    simp only [zawj, List.flatMap_cons] at ih ⊢
    rw [List.nodup_append]
    refine ⟨nodup_map_inj (fun _ _ h => (Prod.mk.inj h).2) hr, ih hl.2, ?_⟩
    intro x hx y hy hxy
    subst hxy
    obtain ⟨b, -, rfl⟩ := List.mem_map.1 hx
    exact hl.1 (mem_zawj.1 hy).1

theorem taadad_zawj {α β : Type} {l : List α} {r : List β} (hl : Taadad l) (hr : Taadad r) :
    Taadad (zawj l r) :=
  ⟨nodup_zawj hl.1 hr.1, fun ⟨a, b⟩ => mem_zawj.2 ⟨hl.2 a, hr.2 b⟩⟩

theorem taadad_map_inj {α β : Type} {f : α → β} {l : List α} (hl : Taadad l)
    (inj : ∀ x y, f x = f y → x = y) (surj : ∀ b, ∃ a, f a = b) : Taadad (l.map f) :=
  ⟨nodup_map_inj inj hl.1, fun b => by obtain ⟨a, rfl⟩ := surj b; exact List.mem_map_of_mem (hl.2 a)⟩

/-- تعدادان كاملان بلا تكرارٍ لنوعٍ واحد طولُهما واحد. -/
theorem taadad_tul {α : Type} {l₁ l₂ : List α} (h₁ : Taadad l₁) (h₂ : Taadad l₂) : l₁.length = l₂.length :=
  ((List.perm_ext_iff_of_nodup h₁.1 h₂.1).2 fun a => ⟨fun _ => h₂.2 a, fun _ => h₁.2 a⟩).length_eq

/-- تعدادُ الفئات المشتركة مبنيٌّ من تعدادَي المكوّنين. -/
theorem taadad_jada {ls : List (Min L)} {rs : List (Min R)} (hl : Taadad ls) (hr : Taadad rs) :
    Taadad ((zawj ls rs).map min) ∧ ((zawj ls rs).map min).length = ls.length * rs.length := by
  refine ⟨taadad_map_inj (taadad_zawj hl hr) (fun x y h => ?_) (fun b => ⟨ila b, min_ila b⟩), ?_⟩
  · rw [← ila_min x, ← ila_min y, h]
  · rw [List.length_map, length_zawj]

/-- **عددُ الفئات المشتركة m·n بالضبط:** كلُّ تعدادٍ كاملٍ بلا تكرارٍ لـ Min(L⊗R) طولُه حاصلُ ضرب طولَي تعدادَي المكوّنين. -/
theorem adad_jada {ls : List (Min L)} {rs : List (Min R)} {es : List (Min (jada L R))}
    (hl : Taadad ls) (hr : Taadad rs) (he : Taadad es) : es.length = ls.length * rs.length := by
  rw [taadad_tul he (taadad_jada hl hr).1, (taadad_jada hl hr).2]

/-! ## ٥. المثالُ المضادّ: التحديثُ المبدِّل ليس محلّيًّا، فلا جداء -/

/-- بتّان، وتحديثٌ واحدٌ يبدّلهما، وأسئلةٌ من النوع Q تقرأ بـ`f`. -/
def badil (Q : Type) (f : Q → Bool × Bool → Bool) : Nizam where
  S := Bool × Bool
  Q := Q
  O := Bool
  A := Unit
  sual := f
  tahdith _ p := (p.2, p.1)

/-- سؤالٌ يقرأ البتَّ الأوّل وحده. -/
abbrev badilYamin : Nizam := badil Unit fun _ p => p.1
/-- سؤالٌ يقرأ البتَّ الثاني وحده. -/
abbrev badilYasar : Nizam := badil Unit fun _ p => p.2
/-- السؤالان معًا. -/
abbrev badilMaan : Nizam := badil Bool fun b p => if b then p.1 else p.2

/-- مع التبديل يكشف السؤالُ الواحدُ البتّين كليهما: التكافؤُ تساوٍ. -/
theorem mutakafi_badilYamin (s t : Bool × Bool) : Mutakafi badilYamin s t ↔ s = t := by
  refine ⟨fun h => ?_, fun h => h ▸ fun _ _ => rfl⟩
  have h0 := h [] ()
  have h1 := h [()] ()
  exact Prod.ext h0 h1

theorem mutakafi_badilYasar (s t : Bool × Bool) : Mutakafi badilYasar s t ↔ s = t := by
  refine ⟨fun h => ?_, fun h => h ▸ fun _ _ => rfl⟩
  have h0 := h [] ()
  have h1 := h [()] ()
  exact Prod.ext h1 h0

theorem mutakafi_badilMaan (s t : Bool × Bool) : Mutakafi badilMaan s t ↔ s = t := by
  refine ⟨fun h => ?_, fun h => h ▸ fun _ _ => rfl⟩
  have h0 := h [] true
  have h1 := h [] false
  exact Prod.ext h0 h1

def arbaa : List (Bool × Bool) := [(false, false), (false, true), (true, false), (true, true)]

theorem taadad_arbaa : Taadad arbaa :=
  ⟨by decide, fun ⟨a, b⟩ => by cases a <;> cases b <;> decide⟩

/-- فئاتُ نظامٍ تكافؤُه تساوٍ على حالات البتّين أربعٌ بالضبط. -/
theorem adad_arbaa {Q : Type} {f : Q → Bool × Bool → Bool} (heq : ∀ s t, Mutakafi (badil Q f) s t ↔ s = t)
    {es : List (Min (badil Q f))} (he : Taadad es) : es.length = 4 := by
  have : Taadad (arbaa.map (Min.mk (badil Q f))) :=
    taadad_map_inj taadad_arbaa (fun x y h => (heq x y).1 (Quotient.exact h))
      (fun b => by induction b using Quotient.inductionOn with | h s => exact ⟨s, rfl⟩)
  rw [taadad_tul he this]
  rfl

theorem badil_adad_yamin {es : List (Min badilYamin)} (he : Taadad es) : es.length = 4 :=
  adad_arbaa mutakafi_badilYamin he

theorem badil_adad_yasar {es : List (Min badilYasar)} (he : Taadad es) : es.length = 4 :=
  adad_arbaa mutakafi_badilYasar he

/-- **السؤالان معًا: أربعُ فئاتٍ لا 4×4:** فالتحديثُ غيرُ المحلّيّ يُسقط الجداء. -/
theorem badil_adad_maan {es : List (Min badilMaan)} (he : Taadad es) : es.length = 4 ∧ es.length ≠ 4 * 4 := by
  have := adad_arbaa mutakafi_badilMaan he
  exact ⟨this, by rw [this]; decide⟩

end Nizam.Jada
