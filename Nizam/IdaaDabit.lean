import Nizam.IdaaNass

/-!
# مقارنةُ ضابط «ما تودِعه الجملة»، قبل الحالات

على المواصفة المجمَّدة (`tahaqquq/dawabit/wadaa/wasf.md`، §القياس). تُودَع مع الشفرة قبل أن يقرأ البنّاءُ الحالات؛ والحالاتُ تُولَّد بعدها في `Nizam/IdaaDawabit.lean`،
والنتيجةُ في `Nizam/IdaaQiyas.lean`.

- **المتوقَّع** (`Hala.taw`) من نوع مخرج المحرّك نفسِه: يودِع بقوّته وزمنه وقائمته، أو لا يودِع بسببه، أو لا حكم.
- **الحقولُ المسؤولة يحدّدها المتوقَّعُ وحده** (`huqul`): `hukm` دائمًا؛ ومع «يودِع» القوّةُ والزمنُ والقائمة؛ ومع «لا يودِع» السبب.
- **التصنيف** بنصّ المواصفة: في `hukm` صواب، أو نقصُ تغطية، أو إيداعٌ خاطئ، أو امتناعٌ خاطئ، أو تجاوز (`qarinHukm`)؛ وفي القائمة صواب، أو ناقصة، أو زائدة (`qarinWadia`)؛ وفي القوّة
  والزمن والسبب صوابٌ أو خطأ؛ وحيث لم يوافق المحرّكُ في `hukm` فالحقولُ بعده نقصُ تغطية.
- **ما زاده البنّاءُ على المواصفة:** ما لا يقرؤه القارئ «لا حكم» كغيره (لا صنفَ وحده)؛ والأزواجُ يُعدّ فيها أيختلف مخرجُ المحرّك في الطرفين، وأيصيب فيهما كلَّ حقلٍ مسؤول.
-/

namespace Nizam.IdaaNass
namespace Dabit

set_option autoImplicit false

inductive Fia | mujib | hadd | kharij | umum | ghumud
  deriving DecidableEq, Repr

inductive Haql | hukm | quwwa | zaman | wadia | sabab
  deriving DecidableEq, Repr

inductive Natija | sawab | naqsTaghtiya | idaaKhati | imtinaKhati | tajawuz | khata | naqisa | zaida
  deriving DecidableEq, Repr

/-- حالةُ الضابط بعد التوليد: اسمُها، وفئتُها، ونصُّها، ومتوقَّعُها، وزوجُها. -/
structure Hala where
  ism : String
  fia : Fia
  nass : String
  taw : Hukm
  zawj : Option String
  deriving DecidableEq, Repr

/-- المقارنةُ في `hukm`: المتوقَّعُ ثمّ المخرج. -/
def qarinHukm : Hukm → Hukm → Natija
  | .yudi _ _ _, .yudi _ _ _ => .sawab
  | .laYudi _, .laYudi _ => .sawab
  | .laHukm, .laHukm => .sawab
  | _, .laHukm => .naqsTaghtiya
  | _, .yudi _ _ _ => .idaaKhati
  | .yudi _ _ _, .laYudi _ => .imtinaKhati
  | .laHukm, .laYudi _ => .tajawuz

/-- المقارنةُ في القائمة بلا ترتيب: الزائدةُ أوّلًا، ثمّ الناقصة. -/
def qarinWadia (taw makh : List Alaqa) : Natija :=
  if !makh.all taw.contains then .zaida else if !taw.all makh.contains then .naqisa else .sawab

def sawa {α : Type} [DecidableEq α] (a b : α) : Natija := if a = b then .sawab else .khata

/-- الحقولُ المسؤولةُ بنتائجها. -/
def huqul (taw makh : Hukm) : List (Haql × Natija) :=
  (.hukm, qarinHukm taw makh) ::
    match taw, makh with
    | .yudi q z l, .yudi q' z' l' => [(.quwwa, sawa q q'), (.zaman, sawa z z'), (.wadia, qarinWadia l l')]
    | .yudi _ _ _, _ => [(.quwwa, .naqsTaghtiya), (.zaman, .naqsTaghtiya), (.wadia, .naqsTaghtiya)]
    | .laYudi s, .laYudi s' => [(.sabab, sawa s s')]
    | .laYudi _, _ => [(.sabab, .naqsTaghtiya)]
    | .laHukm, _ => []

/-- مخرجُ المحرّك على كلّ حالةٍ باسمها. -/
def makharij (halat : List Hala) : List (String × Hukm) := halat.map fun h => (h.ism, idaa h.nass.toList)

/-- نتائجُ الحالات من مخارجها: (الحالة، الفئة، الحقل، النتيجة). -/
def natayij (halat : List Hala) (m : List (String × Hukm)) : List (String × Fia × Haql × Natija) :=
  halat.flatMap fun h => match m.lookup h.ism with
    | some x => (huqul h.taw x).map fun (k, n) => (h.ism, h.fia, k, n)
    | none => []

structure Ihsa where
  sawab : Nat
  naqsTaghtiya : Nat
  idaaKhati : Nat
  imtinaKhati : Nat
  tajawuz : Nat
  khata : Nat
  naqisa : Nat
  zaida : Nat
  deriving DecidableEq, Repr

def ihsa (l : List (String × Fia × Haql × Natija)) : Ihsa :=
  let c (n : Natija) := (l.filter fun x => x.2.2.2 == n).length
  ⟨c .sawab, c .naqsTaghtiya, c .idaaKhati, c .imtinaKhati, c .tajawuz, c .khata, c .naqisa, c .zaida⟩

def fiHaql (k : Haql) (l : List (String × Fia × Haql × Natija)) : List (String × Fia × Haql × Natija) := l.filter fun x => x.2.2.1 == k
def fiFia (f : Fia) (l : List (String × Fia × Haql × Natija)) : List (String × Fia × Haql × Natija) := l.filter fun x => x.2.1 == f

/-- الإخفاقاتُ بأسمائها: (الحالة، الحقل، النتيجة). -/
def akhta (l : List (String × Fia × Haql × Natija)) : List (String × Haql × Natija) :=
  (l.filter fun x => x.2.2.2 != .sawab).map fun x => (x.1, x.2.2.1, x.2.2.2)

/-- الأزواج، كلُّ زوجٍ مرّة: (الحالة، زوجُها، أيختلف مخرجُ المحرّك فيهما، أيصيب فيهما كلَّ حقل). -/
def azwaj (halat : List Hala) (m : List (String × Hukm)) : List (String × String × Bool × Bool) :=
  halat.filterMap fun h => match h.zawj with
    | some z => if h.ism < z then
        match halat.find? (·.ism == z), m.lookup h.ism, m.lookup z with
        | some g, some a, some b => some (h.ism, z, a != b, (huqul h.taw a ++ huqul g.taw b).all (·.2 == .sawab))
        | _, _, _ => none
      else none
    | none => none

/-- اسمُ العلاقة برقمها: 0 حدث، 1 منه، 2 نائبه، 3 منصوبه، 4 عليه، 5 بحرف، 6 هو_هو، 7 كائن. -/
def raqmAlaqa : Alaqa → Nat
  | .hadath _ => 0 | .minhu _ => 1 | .naibuhu _ => 2 | .mansubuhu _ => 3 | .alayhi _ => 4 | .biharf _ _ => 5 | .huwaHuwa _ _ => 6 | .kain _ _ _ => 7

/-- أعدادُ المجال بترتيبٍ ثابت (يحسبها اختبارُ القطعة من `cases.json` بالترتيب نفسِه): الحالات؛ والفئات؛ والمتوقَّعُ يودِع، لا يودِع، لا حكم؛ والقوّتان؛ والأزمنةُ
الأربعة؛ والأسبابُ الستّة؛ والحالاتُ التي في متوقَّعها كلُّ علاقةٍ من الثمان؛ وذواتُ الزوج. -/
def majalAadad (halat : List Hala) : List Nat :=
  let c (p : Hala → Bool) := (halat.filter p).length
  let q (x : Quwwa) := c fun h => match h.taw with | .yudi y _ _ => y == x | _ => false
  let z (x : Zaman) := c fun h => match h.taw with | .yudi _ y _ => y == x | _ => false
  let s (x : Sabab) := c fun h => h.taw == .laYudi x
  [halat.length] ++ [Fia.mujib, .hadd, .kharij, .umum, .ghumud].map (fun f => c (·.fia == f)) ++
    [c fun h => match h.taw with | .yudi _ _ _ => true | _ => false, c fun h => match h.taw with | .laYudi _ => true | _ => false, c (·.taw == .laHukm)] ++
    [q .muthbat, q .manfi, z .mada, z .halAwMustaqbal, z .mustaqbal, z .laDhikr] ++
    [s .amr, s .nahy, s .istifham, s .tanbih, s .taliq, s .mardud] ++
    (List.range 8).map (fun i => c fun h => match h.taw with | .yudi _ _ l => l.any (raqmAlaqa · == i) | _ => false) ++ [c (·.zawj.isSome)]

/-- **القائمةُ صوابٌ إذا وفقط إذا كانت أعيانُها أعيانَ المتوقَّع.** -/
theorem qarinWadia_sawab {taw makh : List Alaqa} : qarinWadia taw makh = .sawab ↔ ∀ a, a ∈ makh ↔ a ∈ taw := by
  unfold qarinWadia
  by_cases h1 : makh.all taw.contains = true
  · by_cases h2 : taw.all makh.contains = true
    · simp only [h1, h2, Bool.not_true, Bool.false_eq_true, ite_false, true_iff]
      simp only [List.all_eq_true, List.contains_iff_mem] at h1 h2
      exact fun a => ⟨h1 a, h2 a⟩
    · simp only [h1, h2, Bool.not_true, Bool.false_eq_true, ite_false, Bool.not_false, ite_true, reduceCtorEq, false_iff]
      intro h
      exact h2 (List.all_eq_true.2 fun a ha => List.contains_iff_mem.2 ((h a).2 ha))
  · simp only [h1, Bool.not_false, ite_true, reduceCtorEq, false_iff]
    intro h
    exact h1 (List.all_eq_true.2 fun a ha => List.contains_iff_mem.2 ((h a).1 ha))

/-- **وزائدةٌ إذا وفقط إذا كان فيها ما ليس متوقَّعًا.** -/
theorem qarinWadia_zaida {taw makh : List Alaqa} : qarinWadia taw makh = .zaida ↔ ∃ a ∈ makh, a ∉ taw := by
  unfold qarinWadia
  by_cases h1 : makh.all taw.contains = true
  · have h : ¬ ∃ a ∈ makh, a ∉ taw := by
      rintro ⟨a, ha, hn⟩
      exact hn (List.contains_iff_mem.1 (List.all_eq_true.1 h1 a ha))
    simp only [h1, Bool.not_true, Bool.false_eq_true, ite_false, h, iff_false]
    split <;> simp
  · simp only [h1, Bool.not_false, ite_true, true_iff]
    simpa [List.all_eq_true] using h1

/-- **المقارنةُ على الشاهد:** كلُّ صنفٍ بمثاله، والترتيبُ لا يُقاس. -/
theorem qarin_shawahid :
    huqul (.yudi .muthbat .mada [.hadath 1, .minhu (.kalima 2)]) (.yudi .muthbat .mada [.minhu (.kalima 2), .hadath 1]) =
      [(.hukm, .sawab), (.quwwa, .sawab), (.zaman, .sawab), (.wadia, .sawab)] ∧
    huqul (.yudi .muthbat .mada [.hadath 1, .minhu (.kalima 2)]) (.yudi .manfi .mustaqbal [.hadath 1]) =
      [(.hukm, .sawab), (.quwwa, .khata), (.zaman, .khata), (.wadia, .naqisa)] ∧
    huqul (.yudi .muthbat .mada [.hadath 1]) (.yudi .muthbat .mada [.hadath 1, .alayhi .ghaib]) =
      [(.hukm, .sawab), (.quwwa, .sawab), (.zaman, .sawab), (.wadia, .zaida)] ∧
    huqul (.yudi .muthbat .mada [.hadath 1]) .laHukm = [(.hukm, .naqsTaghtiya), (.quwwa, .naqsTaghtiya), (.zaman, .naqsTaghtiya), (.wadia, .naqsTaghtiya)] ∧
    huqul (.yudi .muthbat .mada [.hadath 1]) (.laYudi .mardud) =
      [(.hukm, .imtinaKhati), (.quwwa, .naqsTaghtiya), (.zaman, .naqsTaghtiya), (.wadia, .naqsTaghtiya)] ∧
    huqul (.laYudi .amr) (.laYudi .nahy) = [(.hukm, .sawab), (.sabab, .khata)] ∧
    huqul (.laYudi .amr) (.yudi .muthbat .mada [.hadath 1]) = [(.hukm, .idaaKhati), (.sabab, .naqsTaghtiya)] ∧
    huqul (.laYudi .amr) .laHukm = [(.hukm, .naqsTaghtiya), (.sabab, .naqsTaghtiya)] ∧
    huqul .laHukm (.yudi .muthbat .mada [.hadath 1]) = [(.hukm, .idaaKhati)] ∧ huqul .laHukm (.laYudi .mardud) = [(.hukm, .tajawuz)] ∧
    huqul .laHukm .laHukm = [(.hukm, .sawab)] := by
  decide

end Dabit
end Nizam.IdaaNass
