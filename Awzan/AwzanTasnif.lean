/-
  AwzanTasnif.lean — سلالاتُ تصنيف الأجناس وسلاسلُه بالتعيين والتمييز، على أوّليات العقل (`PREREG_v16.md` ب).

  **السلسلة** خمسُ مراتب من الأعمّ إلى الأخصّ (ت6): فئة › قسم › فصيلة › جنس › نوع. **والسلالة** قيمُ هذه المراتب لقراءةٍ
  واحدةٍ من قراءات اللفظ، وقيمةُ المرتبة معيَّنةٌ برقمها أو «لا حكم». **وليفُ اللفظ** سلالاتُه كلُّها، لا يُختار بينها.

  **ما يُبرهن لكلّ سلالة** (أوّلياتُ المالك في `Aql/Awwaliyyat.lean` من Mashru، مقروءةً هنا على شجرة البادئات):

  * **أوّلُ التعيين، «الشيءُ هو هو»**: ما عُيِّن للّفظ بادئةُ كلّ سلالةٍ من سلالاته (`mushtarak_bad'a`)، وهو أطولُ ما تتّفق عليه
    (`mushtarak_atwal`). فالتعيينُ لا يدّعي ما تنقضه قراءة، ولا يُنقص ما اتّفقت عليه.
  * **الجزءُ أصغرُ من الكلّ**: كلُّ ما في صنفٍ في صنفِ أبيه (`sinf_ab`، `juz_asghar`).
  * **أوّلُ التمييز، «ما اختلفا في فصلٍ فهما اثنان»**: ما اختلف صنفاهما في مرتبةٍ اختلفا فيما تحتها (`tamyiz_bil_fasl`).
  * **التوريثُ للانتظام**: زيادةُ سلالةٍ لا تزيد عمقَ التعيين (`ziyada_la_tazid`)، والعمقُ لا يجاوز طولَ السلالة (`umq_hadd`).
  * **قانونُ الوراثة** (مرآةُ `Madlul/Wiratha.lean`): خواصُّ الابن تحسّن خواصَّ أبيه ولا تنقضها (`warrith_yuhassin`،
    `warrith_la_yunaqid`). وخواصُّ اللفظ ما تتّفق عليه قراءاتُه، فلا تنقض قراءةً منها (`ittifaqKull_la_yanqud`).

  **وعلى الشاهد** (`decide`): شجرةُ المالك بفصولها تعيد صفوفَه الأربعة بالتوريث (`fusul_bil_wiratha`)، والتصنيفُ بالخواصّ يعيد القسمَ
  نفسَه (`sannif_yuid_alqism`)، وعُقَدُ الآباء لا قسمَ لها (`aba_bila_qism`).

  الوسم: مبرهن (لكلّ) لما قبل «الشاهد»، ومبرهنٌ على الشاهد لما بعده. ولا يُبرهن هنا أنّ أيَّ تصنيفٍ صوابٌ في اللغة (م17): يُبرهن
  أنّ البناء يحفظ الأوّليات على كلّ مودَع.
-/
set_option autoImplicit false

namespace AwzanTasnif

/-! ## السلالة والتعيين -/

/-- قيمةُ مرتبةٍ في سلالة: معيَّنةٌ برقمها في جدول المودَع، أو «لا حكم». -/
inductive Qima | laHukm | qima (n : Nat)
deriving DecidableEq, Repr

abbrev Silala := List Qima

/-- المعيَّنُ من السلالة: بادئتُها إلى أوّل «لا حكم»، فلا يُبتّ ما بعده بلا شاهد. -/
def muayyan (s : Silala) : Silala := s.takeWhile (fun q => q != .laHukm)

/-- أطولُ بادئةٍ مشتركة. -/
def lcp : Silala → Silala → Silala
  | a :: as, b :: bs => if a = b then a :: lcp as bs else []
  | _, _ => []

theorem lcp_bad'a_awwal : ∀ s t : Silala, lcp s t <+: s
  | [], _ => List.nil_prefix
  | _ :: _, [] => List.nil_prefix
  | a :: as, b :: bs => by
      simp only [lcp]
      split
      · exact List.cons_prefix_cons.mpr ⟨rfl, lcp_bad'a_awwal as bs⟩
      · exact List.nil_prefix

theorem lcp_bad'a_thani : ∀ s t : Silala, lcp s t <+: t
  | [], _ => List.nil_prefix
  | _ :: _, [] => List.nil_prefix
  | a :: as, b :: bs => by
      simp only [lcp]
      split
      · rename_i h; subst h; exact List.cons_prefix_cons.mpr ⟨rfl, lcp_bad'a_thani as bs⟩
      · exact List.nil_prefix

/-- ما كان بادئةً للاثنين فهو بادئةٌ لأطول بادئتهما المشتركة. -/
theorem lcp_atwal : ∀ p s t : Silala, p <+: s → p <+: t → p <+: lcp s t
  | [], _, _, _, _ => List.nil_prefix
  | _ :: _, [], _, h, _ => absurd h.length_le (by simp)
  | _ :: _, _ :: _, [], _, h => absurd h.length_le (by simp)
  | x :: ps, a :: as, b :: bs, h1, h2 => by
      obtain ⟨e1, p1⟩ := List.cons_prefix_cons.mp h1
      obtain ⟨e2, p2⟩ := List.cons_prefix_cons.mp h2
      subst e1; subst e2
      simp only [lcp]
      exact List.cons_prefix_cons.mpr ⟨rfl, lcp_atwal ps as bs p1 p2⟩

/-- **التعيين**: ما تتّفق عليه سلالاتُ اللفظ كلُّها من معيَّنها. -/
def mushtarak (s : Silala) (L : List Silala) : Silala :=
  L.foldl (fun acc t => lcp acc (muayyan t)) (muayyan s)

/-- عمقُ التعيين. -/
def umq (s : Silala) (L : List Silala) : Nat := (mushtarak s L).length

theorem foldl_bad'a (L : List Silala) : ∀ acc : Silala,
    L.foldl (fun a t => lcp a (muayyan t)) acc <+: acc := by
  induction L with
  | nil => intro acc; exact List.prefix_refl acc
  | cons t L ih => intro acc; exact (ih _).trans (lcp_bad'a_awwal _ _)

/-- كلُّ سلالةٍ في القائمة يبدأ معيَّنُها بما بقي بعد طيّ القائمة. -/
theorem foldl_bad'a_kull : ∀ (M : List Silala) (acc : Silala), ∀ t ∈ M,
    M.foldl (fun a t => lcp a (muayyan t)) acc <+: muayyan t := by
  intro M
  induction M with
  | nil => intro acc t ht; simp at ht
  | cons v M ihM =>
      intro acc t ht
      simp only [List.foldl_cons]
      rcases List.mem_cons.mp ht with e | e
      · subst e; exact (foldl_bad'a M _).trans (lcp_bad'a_thani _ _)
      · exact ihM _ t e

/-- **الشيءُ هو هو**: ما عُيِّن للّفظ بادئةُ معيَّن كلِّ سلالةٍ من سلالاته، فلا تنقضه قراءة. -/
theorem mushtarak_bad'a (s : Silala) (L : List Silala) : ∀ t ∈ s :: L, mushtarak s L <+: muayyan t := by
  intro t ht
  unfold mushtarak
  rcases List.mem_cons.mp ht with e | e
  · subst e; exact foldl_bad'a L _
  · exact foldl_bad'a_kull L _ t e

/-- **ولا يُنقص ما اتّفقت عليه**: كلُّ بادئةٍ يتّفق عليها معيَّنُ السلالات كلِّها بادئةٌ لما عُيِّن. -/
theorem mushtarak_atwal (s : Silala) (L : List Silala) (p : Silala)
    (h : ∀ t ∈ s :: L, p <+: muayyan t) : p <+: mushtarak s L := by
  unfold mushtarak
  have gen : ∀ (M : List Silala) (acc : Silala), p <+: acc → (∀ t ∈ M, p <+: muayyan t) →
      p <+: M.foldl (fun a t => lcp a (muayyan t)) acc := by
    intro M
    induction M with
    | nil => intro acc ha _; exact ha
    | cons v M ihM =>
        intro acc ha hM
        simp only [List.foldl_cons]
        exact ihM _ (lcp_atwal _ _ _ ha (hM v (by simp))) (fun t ht => hM t (by simp [ht]))
  exact gen L _ (h s (by simp)) (fun t ht => h t (by simp [ht]))

/-- **زيادةُ سلالةٍ لا تزيد عمقَ التعيين**. -/
theorem ziyada_la_tazid (s t : Silala) (L : List Silala) : umq s (L ++ [t]) ≤ umq s L := by
  unfold umq mushtarak
  rw [List.foldl_append]
  simp only [List.foldl_cons, List.foldl_nil]
  exact (lcp_bad'a_awwal _ _).length_le

/-- العمقُ لا يجاوز طولَ السلالة (خمسَ مراتب في المودَع). -/
theorem umq_hadd (s : Silala) (L : List Silala) : umq s L ≤ s.length := by
  unfold umq
  exact ((mushtarak_bad'a s L s (by simp)).trans (List.takeWhile_prefix _)).length_le

/-! ## الأصناف: شجرةُ البادئات -/

/-- الصنفُ في المرتبة k (من 0): بادئةٌ معيَّنةٌ طولُها k+1، إن بلغها المعيَّن. -/
def sinf (k : Nat) (s : Silala) : Option Silala :=
  if k + 1 ≤ (muayyan s).length then some ((muayyan s).take (k + 1)) else none

/-- **الجزءُ أصغرُ من الكلّ**: ما في صنفٍ من المرتبة k+1 في صنفِ أبيه، وأبوه بادئتُه. -/
theorem sinf_ab (k : Nat) (s c : Silala) (h : sinf (k + 1) s = some c) : sinf k s = some (c.take (k + 1)) := by
  unfold sinf at *
  split at h
  · rename_i hk
    injection h with h; subst h
    rw [if_pos (by omega), List.take_take, Nat.min_eq_left (by omega)]
  · exact absurd h (by simp)

/-- ما اجتمعا في صنفٍ اجتمعا في أبيه. -/
theorem juz_asghar (k : Nat) (s t : Silala) (h : sinf (k + 1) s = sinf (k + 1) t) (hs : sinf (k + 1) s ≠ none) :
    sinf k s = sinf k t := by
  cases e : sinf (k + 1) s with
  | none => exact absurd e hs
  | some c => rw [e] at h; rw [sinf_ab k s c e, sinf_ab k t c h.symm]

/-- **التمييزُ بالفصل**: ما اختلف صنفاهما في مرتبةٍ اختلفا في كلّ مرتبةٍ تحتها بلغتها السلالة. -/
theorem tamyiz_bil_fasl (s t : Silala) : ∀ (d k : Nat), sinf (k + d) s ≠ none → sinf k s ≠ sinf k t →
    sinf (k + d) s ≠ sinf (k + d) t := by
  intro d
  induction d with
  | zero => intro k _ h; simpa using h
  | succ d ih =>
      intro k hs hd heq
      have hs' : sinf (k + d) s ≠ none := by
        intro e
        cases e2 : sinf (k + d + 1) s with
        | none => exact hs (by simpa [Nat.add_assoc] using e2)
        | some c => rw [sinf_ab (k + d) s c e2] at e; exact absurd e (by simp)
      exact ih k hs' hd (juz_asghar (k + d) s t (by simpa [Nat.add_assoc] using heq)
        (by simpa [Nat.add_assoc] using hs))

/-! ## الخواصّ الخمس وقانونُ الوراثة (مرآةُ `Madlul/Tayin.lean` و`Madlul/Wiratha.lean` في Mashru) -/

inductive Hukm | naam | la | laHukm
deriving DecidableEq, Repr

inductive QabHaraka | sayr | rakd | jary | zahf | qafz
deriving DecidableEq, Repr

structure Khawass where
  taghadhdhi : Hukm := .laHukm
  numuw : Hukm := .laHukm
  mawt : Hukm := .laHukm
  intiqal : Hukm := .laHukm
  aql : Hukm := .laHukm
  qab : List QabHaraka := []
deriving DecidableEq, Repr

def yuhassinH : Hukm → Hukm → Prop
  | .laHukm, _ => True
  | a, b => a = b

def yuhassin (k k' : Khawass) : Prop :=
  yuhassinH k.taghadhdhi k'.taghadhdhi ∧ yuhassinH k.numuw k'.numuw ∧ yuhassinH k.mawt k'.mawt ∧
  yuhassinH k.intiqal k'.intiqal ∧ yuhassinH k.aql k'.aql

/-- بتُّ الفصل في خانة: ما بتّه الجنسُ يبقى، وما تركه «لا حكم» يبتّه الفصل. -/
def battH : Hukm → Hukm → Hukm
  | .laHukm, f => f
  | a, _ => a

def warrith (ab fasl : Khawass) : Khawass :=
  { taghadhdhi := battH ab.taghadhdhi fasl.taghadhdhi, numuw := battH ab.numuw fasl.numuw,
    mawt := battH ab.mawt fasl.mawt, intiqal := battH ab.intiqal fasl.intiqal, aql := battH ab.aql fasl.aql,
    qab := ab.qab ++ fasl.qab.filter (fun q => !ab.qab.contains q) }

theorem battH_yuhassin (a f : Hukm) : yuhassinH a (battH a f) := by cases a <;> simp [battH, yuhassinH]

/-- **الوراثةُ تحسين**: خواصُّ الابن تحسّن خواصَّ أبيه، لكلّ أبٍ وفصل. -/
theorem warrith_yuhassin (ab fasl : Khawass) : yuhassin ab (warrith ab fasl) :=
  ⟨battH_yuhassin _ _, battH_yuhassin _ _, battH_yuhassin _ _, battH_yuhassin _ _, battH_yuhassin _ _⟩

/-- **والفصلُ لا يناقض الجنس**: ما بتّه الأبُ في خانةٍ يبقى بعينه في الابن. -/
theorem warrith_la_yunaqid (ab fasl : Khawass) :
    (ab.taghadhdhi ≠ .laHukm → (warrith ab fasl).taghadhdhi = ab.taghadhdhi) ∧
    (ab.numuw ≠ .laHukm → (warrith ab fasl).numuw = ab.numuw) ∧
    (ab.mawt ≠ .laHukm → (warrith ab fasl).mawt = ab.mawt) ∧
    (ab.intiqal ≠ .laHukm → (warrith ab fasl).intiqal = ab.intiqal) ∧
    (ab.aql ≠ .laHukm → (warrith ab fasl).aql = ab.aql) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> intro h <;> simp only [warrith] <;>
    revert h <;> cases ab.taghadhdhi <;> cases ab.numuw <;> cases ab.mawt <;> cases ab.intiqal <;> cases ab.aql <;>
    simp [battH]

theorem yuhassinH_trans {a b c : Hukm} (h1 : yuhassinH a b) (h2 : yuhassinH b c) : yuhassinH a c := by
  cases a <;> cases b <;> cases c <;> simp_all [yuhassinH]

/-- التحسينُ متعدٍّ: فالوراثةُ على السلسلة كلّها، جدًّا فأبًا فابنًا، تحسين. -/
theorem yuhassin_trans {a b c : Khawass} (h1 : yuhassin a b) (h2 : yuhassin b c) : yuhassin a c :=
  ⟨yuhassinH_trans h1.1 h2.1, yuhassinH_trans h1.2.1 h2.2.1, yuhassinH_trans h1.2.2.1 h2.2.2.1,
   yuhassinH_trans h1.2.2.2.1 h2.2.2.2.1, yuhassinH_trans h1.2.2.2.2 h2.2.2.2.2⟩

theorem yuhassinH_refl (a : Hukm) : yuhassinH a a := by cases a <;> simp [yuhassinH]

theorem yuhassin_refl (k : Khawass) : yuhassin k k :=
  ⟨yuhassinH_refl _, yuhassinH_refl _, yuhassinH_refl _, yuhassinH_refl _, yuhassinH_refl _⟩

/-- **خواصُّ اللفظ ما تتّفق عليه قراءاتُه**: خانةٌ اتّفقت قيمتُها تبقى، وما اختلف لا حكم. -/
def ittifaqH (a b : Hukm) : Hukm := if a = b then a else .laHukm

def ittifaq (k k' : Khawass) : Khawass :=
  { taghadhdhi := ittifaqH k.taghadhdhi k'.taghadhdhi, numuw := ittifaqH k.numuw k'.numuw,
    mawt := ittifaqH k.mawt k'.mawt, intiqal := ittifaqH k.intiqal k'.intiqal, aql := ittifaqH k.aql k'.aql,
    qab := k.qab.filter (fun q => k'.qab.contains q) }

def ittifaqKull (k : Khawass) (L : List Khawass) : Khawass := L.foldl ittifaq k

theorem ittifaqH_awwal (a b : Hukm) : yuhassinH (ittifaqH a b) a := by
  cases a <;> cases b <;> simp [ittifaqH, yuhassinH]

theorem ittifaqH_thani (a b : Hukm) : yuhassinH (ittifaqH a b) b := by
  cases a <;> cases b <;> simp [ittifaqH, yuhassinH]

theorem ittifaq_awwal (k k' : Khawass) : yuhassin (ittifaq k k') k :=
  ⟨ittifaqH_awwal _ _, ittifaqH_awwal _ _, ittifaqH_awwal _ _, ittifaqH_awwal _ _, ittifaqH_awwal _ _⟩

theorem ittifaq_thani (k k' : Khawass) : yuhassin (ittifaq k k') k' :=
  ⟨ittifaqH_thani _ _, ittifaqH_thani _ _, ittifaqH_thani _ _, ittifaqH_thani _ _, ittifaqH_thani _ _⟩

theorem ittifaqKull_bad'a (L : List Khawass) : ∀ k : Khawass, yuhassin (ittifaqKull k L) k := by
  induction L with
  | nil => intro k; simp only [ittifaqKull, List.foldl_nil]; exact yuhassin_refl k
  | cons v L ih => intro k; exact yuhassin_trans (ih _) (ittifaq_awwal _ _)

/-- **خواصُّ اللفظ لا تنقض قراءةً من قراءاته**: كلُّ قراءةٍ تحسّن ما عُيِّن للّفظ. -/
theorem ittifaqKull_la_yanqud (k : Khawass) (L : List Khawass) : ∀ v ∈ k :: L, yuhassin (ittifaqKull k L) v := by
  induction L generalizing k with
  | nil => intro v hv; simp at hv; subst hv; exact ittifaqKull_bad'a [] v
  | cons u L ih =>
      intro v hv
      simp only [ittifaqKull, List.foldl_cons]
      rcases List.mem_cons.mp hv with e | e
      · subst e; exact yuhassin_trans (ittifaqKull_bad'a L _) (ittifaq_awwal _ _)
      · rcases List.mem_cons.mp e with e2 | e2
        · subst e2; exact yuhassin_trans (ittifaqKull_bad'a L _) (ittifaq_thani _ _)
        · exact ih (ittifaq k u) v (List.mem_cons_of_mem _ e2)

/-! ## الشاهد: شجرةُ المالك وصفوفُه المختومة (Mashru: `Madlul/Wiratha.lean` و`Madlul/Tayin.lean`، قرارُ 2026-10-16) -/

inductive Qism | jamad | nabat | hayawan | insan
deriving DecidableEq, Repr

inductive Uqda | mawjud | hayy | jamad | nabat | hayawanJins | hayawan | insan
deriving DecidableEq, Repr

def qabHaraka : List QabHaraka := [.sayr, .rakd, .jary, .zahf, .qafz]

def ab : Uqda → Option Uqda
  | .mawjud => none
  | .hayy | .jamad => some .mawjud
  | .nabat | .hayawanJins => some .hayy
  | .hayawan | .insan => some .hayawanJins

def fasl : Uqda → Khawass
  | .mawjud => {}
  | .hayy => { taghadhdhi := .naam, numuw := .naam, mawt := .naam }
  | .jamad => { taghadhdhi := .la, numuw := .la, intiqal := .la }
  | .nabat => { intiqal := .la }
  | .hayawanJins => { intiqal := .naam }
  | .hayawan => { aql := .la, qab := qabHaraka }
  | .insan => { aql := .naam, qab := qabHaraka }

/-- خواصُّ العقدة بالتوريث نزولًا من الجذر (والعمقُ ثلاثٌ في الشجرة). -/
def khawass : Nat → Uqda → Khawass
  | 0, n => fasl n
  | k + 1, n => match ab n with
    | none => fasl n
    | some p => warrith (khawass k p) (fasl n)

/-- صفوفُ المالك المختومة (`Tayin.fusul`). -/
def fusul : Qism → Khawass
  | .jamad => { taghadhdhi := .la, numuw := .la, intiqal := .la }
  | .nabat => { taghadhdhi := .naam, numuw := .naam, mawt := .naam, intiqal := .la }
  | .hayawan => { taghadhdhi := .naam, numuw := .naam, mawt := .naam, intiqal := .naam, aql := .la, qab := qabHaraka }
  | .insan => { taghadhdhi := .naam, numuw := .naam, mawt := .naam, intiqal := .naam, aql := .naam, qab := qabHaraka }

def uqdaOf : Qism → Uqda
  | .jamad => .jamad | .nabat => .nabat | .hayawan => .hayawan | .insan => .insan

/-- تصنيفُ المالك بالخواصّ (`Tayin.sannif`): الجمادُ ما انتفت عنه الثلاث، والحيُّ الذي لا ينتقل نبات، والمنتقلُ بعقلٍ «لا» حيوان،
وبعقلٍ «نعم» إنسان، وما سوى ذلك لا حكم. -/
def wa : Hukm → Hukm → Hukm
  | .la, _ => .la
  | _, .la => .la
  | .laHukm, _ => .laHukm
  | _, .laHukm => .laHukm
  | .naam, .naam => .naam

def sannif (k : Khawass) : Option Qism :=
  if k.taghadhdhi = .la ∧ k.numuw = .la ∧ k.intiqal = .la then some .jamad
  else match wa k.taghadhdhi (wa k.numuw k.mawt), k.intiqal, k.aql with
  | .naam, .la, _ => some .nabat
  | .naam, .naam, .la => some .hayawan
  | .naam, .naam, .naam => some .insan
  | _, _, _ => none

/-- **صفوفُ المالك الأربعة تُستعاد بالتوريث** من شجرته بفصولها. -/
theorem fusul_bil_wiratha : ∀ q : Qism, khawass 3 (uqdaOf q) = fusul q := by
  intro q; cases q <;> decide

/-- **والتصنيفُ بالخواصّ يعيد القسمَ نفسَه**: ما عيّنه المرسى قسمًا تصنّفه خواصُّه الموروثة القسمَ عينه. -/
theorem sannif_yuid_alqism : ∀ q : Qism, sannif (khawass 3 (uqdaOf q)) = some q := by
  intro q; cases q <;> decide

/-- **عُقَدُ الآباء لا قسمَ لها** (لا قسمَ خامس، م5): الموجودُ والحيُّ والحيوان-الجنس. -/
theorem aba_bila_qism :
    sannif (khawass 3 .mawjud) = none ∧ sannif (khawass 3 .hayy) = none ∧ sannif (khawass 3 .hayawanJins) = none := by
  decide

/-- والحيُّ يرث الحياةَ الثلاثيّة «نعم» ولو لم يكن له قسم. -/
theorem hayy_yarith_alhayat :
    (khawass 3 .hayy).taghadhdhi = .naam ∧ (khawass 3 .hayy).numuw = .naam ∧ (khawass 3 .hayy).mawt = .naam ∧
    (khawass 3 .hayy).intiqal = .laHukm ∧ (khawass 3 .hayy).aql = .laHukm := by
  decide

end AwzanTasnif
