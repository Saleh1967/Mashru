import Nizam.MasaratNass

/-!
# مقارنةُ ضابط «ما تودِعه المساراتُ الثلاثة»، قبل الحالات

على المواصفة المجمَّدة (`tahaqquq/dawabit/masarat/wasf.md`، §القياس). تُودَع مع الشفرة قبل أن يقرأ البنّاءُ الحالات؛ والحالاتُ
في `Nizam/MasaratDawabit.lean` (مولَّد)، والنتيجةُ في `Nizam/MasaratQiyas.lean`.

- **المتوقَّع** (`Hala.taw`) من نوع مخرج المحرّك نفسِه (`Natija`).
- **الحقولُ المسؤولة خمسة**: `j1`، و`j2` حيث ليست `null` في المتوقَّع (ولا في بديلٍ من بديلَي الغموض)، و`haffa`، و`fajwa`، و`marsa`.
- **التصنيف** بنصّ المواصفة: صواب؛ نقصُ تغطية (المحرّكُ «لا حكم» والمتوقَّعُ حكم)؛ تجاوز (المحرّكُ يحكم والمتوقَّعُ «لا حكم»)؛
  خطأ (حكمان مختلفان). وفي `غموض`، لكلّ حقلٍ يختلف فيه البديلان: اختيارٌ بلا مرجّح إن أخرج المحرّكُ أحدَهما، وصوابٌ إن أخرج «لا حكم»،
  وخطأٌ بغيرهما.
- **ما زاده البنّاءُ على المواصفة:** حيث لا جملةَ ثانيةً في مخرج المحرّك (`none`) والمتوقَّعُ جملةٌ فهو «لا حكم» في المقارنة؛
  والحقلُ الذي يتّفق عليه البديلان في `غموض` يُقارَن به كغيره؛ والأزواجُ يُعدّ فيها أيختلف مخرجُ المحرّك وأيصيب الطرفان.
-/

namespace Nizam.MasaratNass
namespace Dabit

set_option autoImplicit false

inductive Fia | mujib | hadd | kharij | ghumud
  deriving DecidableEq, Repr

inductive Haql | j1 | j2 | haffa | fajwa | marsa
  deriving DecidableEq, Repr

inductive Sinf | sawab | naqsTaghtiya | tajawuz | khata | ikhtiyar
  deriving DecidableEq, Repr

/-- حالةُ الضابط بعد التوليد: اسمُها، وفئتُها، ونصُّها، ومتوقَّعُها، وبديلاها في الغموض، وزوجُها. -/
structure Hala where
  ism : String
  fia : Fia
  nass : String
  taw : Natija
  badil : Option (Natija × Natija)
  zawj : Option String
  deriving DecidableEq, Repr

/-- المقارنةُ في حقل: `la` قيمةُ «لا حكم» فيه، ثمّ المتوقَّعُ ثمّ المخرج. -/
def qarin {α : Type} [DecidableEq α] (la e o : α) : Sinf :=
  if e = o then .sawab else if o = la then .naqsTaghtiya else if e = la then .tajawuz else .khata

/-- المقارنةُ في حقلٍ من حالة غموض: البديلان ثمّ المخرج. -/
def qarinGh {α : Type} [DecidableEq α] (la b₁ b₂ o : α) : Sinf :=
  if b₁ = b₂ then qarin la b₁ o else if o = la then .sawab else if o = b₁ ∨ o = b₂ then .ikhtiyar else .khata

def j2Of (n : Natija) : Hal := n.j2.getD .laHukm

/-- الحقولُ المسؤولةُ بأصنافها. -/
def huqul (h : Hala) (o : Natija) : List (Haql × Sinf) :=
  match h.badil with
  | none =>
    [(.j1, qarin .laHukm h.taw.j1 o.j1)] ++ (if h.taw.j2.isSome then [(Haql.j2, qarin .laHukm (j2Of h.taw) (j2Of o))] else []) ++
      [(.haffa, qarin .laHukm h.taw.haffa o.haffa), (.fajwa, qarin .laHukm h.taw.fajwa o.fajwa), (.marsa, qarin .laHukm h.taw.marsa o.marsa)]
  | some (a, b) =>
    [(.j1, qarinGh .laHukm a.j1 b.j1 o.j1)] ++ (if a.j2.isSome || b.j2.isSome then [(Haql.j2, qarinGh .laHukm (j2Of a) (j2Of b) (j2Of o))] else []) ++
      [(.haffa, qarinGh .laHukm a.haffa b.haffa o.haffa), (.fajwa, qarinGh .laHukm a.fajwa b.fajwa o.fajwa), (.marsa, qarinGh .laHukm a.marsa b.marsa o.marsa)]

/-- مخرجُ المحرّك على كلّ حالةٍ باسمها. -/
def makharij (halat : List Hala) : List (String × Natija) := halat.map fun h => (h.ism, masarat h.nass.toList)

/-- نتائجُ الحالات من مخارجها: (الحالة، الفئة، الحقل، الصنف). -/
def natayij (halat : List Hala) (m : List (String × Natija)) : List (String × Fia × Haql × Sinf) :=
  halat.flatMap fun h => match m.lookup h.ism with
    | some x => (huqul h x).map fun (k, n) => (h.ism, h.fia, k, n)
    | none => []

structure Ihsa where
  sawab : Nat
  naqsTaghtiya : Nat
  tajawuz : Nat
  khata : Nat
  ikhtiyar : Nat
  deriving DecidableEq, Repr

def ihsa (l : List (String × Fia × Haql × Sinf)) : Ihsa :=
  let c (n : Sinf) := (l.filter fun x => x.2.2.2 == n).length
  ⟨c .sawab, c .naqsTaghtiya, c .tajawuz, c .khata, c .ikhtiyar⟩

def fiHaql (k : Haql) (l : List (String × Fia × Haql × Sinf)) : List (String × Fia × Haql × Sinf) := l.filter fun x => x.2.2.1 == k
def fiFia (f : Fia) (l : List (String × Fia × Haql × Sinf)) : List (String × Fia × Haql × Sinf) := l.filter fun x => x.2.1 == f

/-- الإخفاقاتُ بأسمائها: (الحالة، الحقل، الصنف). -/
def akhta (l : List (String × Fia × Haql × Sinf)) : List (String × Haql × Sinf) :=
  (l.filter fun x => x.2.2.2 != .sawab).map fun x => (x.1, x.2.2.1, x.2.2.2)

/-- الأزواج، كلُّ زوجٍ مرّة: (الحالة، زوجُها، أيختلف مخرجُ المحرّك فيهما، أيصيب فيهما كلَّ حقل). -/
def azwaj (halat : List Hala) (m : List (String × Natija)) : List (String × String × Bool × Bool) :=
  halat.filterMap fun h => match h.zawj with
    | some z => if h.ism < z then
        match halat.find? (·.ism == z), m.lookup h.ism, m.lookup z with
        | some g, some a, some b => some (h.ism, z, a != b, (huqul h a ++ huqul g b).all (·.2 == .sawab))
        | _, _, _ => none
      else none
    | none => none

/-- أعدادُ المجال بترتيبٍ ثابت (يحسبها اختبارُ القطعة من `cases.json` بالترتيب نفسِه): الحالات؛ والفئاتُ الأربع؛ وذواتُ الجملة
الثانية في المتوقَّع؛ والحوافّ التسع؛ والفجواتُ الخمس؛ والمرسى (لا مرسى، محتمل، معيَّن، لا حكم)؛ وذواتُ الزوج. -/
def majalAadad (halat : List Hala) : List Nat :=
  let c (p : Hala → Bool) := (halat.filter p).length
  [halat.length] ++ [Fia.mujib, .hadd, .kharij, .ghumud].map (fun f => c (·.fia == f)) ++ [c (·.taw.j2.isSome)] ++
    [Haffa.taliq, .sababiyyaMadiya, .imtinaLiwujud, .jam, .tartibTaqib, .tartibTarakhi, .sila, .laHaffa, .laHukm].map (fun f => c (·.taw.haffa == f)) ++
    [Fajwa.laFajwa, .jawabGhaib, .marjiGhaib, .aidGhayrZahir, .laHukm].map (fun f => c (·.taw.fajwa == f)) ++
    [c (·.taw.marsa == .laMarsa), c (·.taw.marsa == .muhtamal), c (fun h => match h.taw.marsa with | .muayyan _ => true | _ => false), c (·.taw.marsa == .laHukm)] ++
    [c (·.zawj.isSome)]

/-- **الحقلُ صوابٌ في غير الغموض إذا وفقط إذا ساوى المخرجُ المتوقَّع.** -/
theorem qarin_sawab {α : Type} [DecidableEq α] (la e o : α) : qarin la e o = .sawab ↔ e = o := by
  unfold qarin
  by_cases h : e = o
  · simp [h]
  · simp only [h, ite_false, iff_false]
    split
    · simp
    · split <;> simp

/-- **والامتناعُ حيث المتوقَّعُ حكمٌ نقصُ تغطيةٍ لا صواب.** -/
theorem qarin_imtina {α : Type} [DecidableEq α] (la e : α) (h : e ≠ la) : qarin la e la = .naqsTaghtiya := by
  simp [qarin, h]

/-- **وفي الغموض: «لا حكم» صوابٌ حيث اختلف البديلان، وأحدُهما اختيارٌ بلا مرجّح.** -/
theorem qarinGh_ikhtilaf {α : Type} [DecidableEq α] (la b₁ b₂ : α) (h : b₁ ≠ b₂) (h₁ : b₁ ≠ la) :
    qarinGh la b₁ b₂ la = .sawab ∧ qarinGh la b₁ b₂ b₁ = .ikhtiyar := by
  simp [qarinGh, h, h₁]

/-- **المقارنةُ على الشاهد:** كلُّ صنفٍ بمثاله. -/
theorem qarin_shawahid :
    qarin Hal.laHukm .manfi .manfi = .sawab ∧ qarin Hal.laHukm .manfi .laHukm = .naqsTaghtiya ∧
    qarin Hal.laHukm .laHukm .manfi = .tajawuz ∧ qarin Hal.laHukm .manfi .muthbat = .khata ∧
    qarin Marsa.laHukm (.muayyan 2) (.muayyan 3) = .khata ∧ qarin Marsa.laHukm (.muayyan 2) .muhtamal = .khata ∧
    qarinGh Haffa.laHukm .jam .tartibTaqib .jam = .ikhtiyar ∧ qarinGh Haffa.laHukm .jam .tartibTaqib .laHukm = .sawab ∧
    qarinGh Haffa.laHukm .jam .tartibTaqib .sila = .khata ∧ qarinGh Haffa.laHukm .jam .jam .laHukm = .naqsTaghtiya ∧
    huqul ⟨"x", .mujib, "", ⟨.manfi, none, .laHaffa, .laFajwa, .laMarsa⟩, none, none⟩ ⟨.manfi, some .muthbat, .laHaffa, .laFajwa, .laMarsa⟩ =
      [(.j1, .sawab), (.haffa, .sawab), (.fajwa, .sawab), (.marsa, .sawab)] ∧
    huqul ⟨"x", .mujib, "", ⟨.manfi, some .laHukm, .sababiyyaMadiya, .laFajwa, .laMarsa⟩, none, none⟩ laHukmKull =
      [(.j1, .naqsTaghtiya), (.j2, .sawab), (.haffa, .naqsTaghtiya), (.fajwa, .naqsTaghtiya), (.marsa, .naqsTaghtiya)] := by
  decide

end Dabit
end Nizam.MasaratNass
