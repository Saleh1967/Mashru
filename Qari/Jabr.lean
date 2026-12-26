import Nizam.JabrTadriji

/-!
# أداةُ الجبر التدريجيّ (`jabr`)

تطبع ترخيصَ سلّم SLGE في `Nizam/JabrTadriji.lean` على كلّ طبقة، ليقابله `tahaqquq/test_jabr.py` بتوقّعاتٍ يدويّة.

- `jabr --khalaya <كلمة>...`: كلُّ كلمةٍ خلاياها أعدادًا عشريّةً مفصولةً بفاصلة (أربعةُ أضعاف الحامل والحالة). لكلّ كلمةٍ سطر:
  `kalima⇥i⇥الخلايا⇥مقاطعُها⇥ترخيصُ الخانات⇥ترخيصُ المقاطع⇥ترخيصُ الكلمة`؛ وإن لم يقطّعها `Dal.qatta`:
  `kalima⇥i⇥الخلايا⇥laTaqti`. ثمّ سطرُ الجملة `jumla⇥ترخيصُها`؛ وإن فيها كلمةٌ بلا تقطيعٍ فلا تُبنى وحدةً، وسطرُها
  `jumla⇥لا حكم⇥kalimaBilaTaqti`.
- `jabr --lasq <L> <a> <b> <حد>...`: لصقُ الشاهد ‎[a، b)‎ بحدود الطبقة (والصفرُ وL حدّان أبدًا): `lasq⇥يسارُه⇥يمينُه`؛
  ولا يُقبل إلّا a ≤ b ≤ L، وهو فرضُ مبرهنات اللصق.
- الاستعمالُ الخاطئ (وسيطٌ ليس عددًا، أو شاهدٌ خارج الطبقة) يخرج 2 بلا سطرٍ في المخرج: تُقرأ الوسائطُ كلُّها قبل أيّ طباعة.
-/

open Nizam.Phi
open Nizam.JabrTadriji

def ismK3 : K3 → String
  | .P => "مرخَّص"
  | .N => "ممتنع"
  | .U => "لا حكم"

def qiraAdad (s : String) : Option (List Nat) :=
  (s.splitOn ",").mapM String.toNat?

def maqtaNass (x : SLGE.Syl) : String := s!"({x.1},{x.2.1},{x.2.2.1},{x.2.2.2})"

def kalimaSatr (i : Nat) (l : List Nat) : IO (Option (List SLGE.Syl)) := do
  let kh := ",".intercalate (l.map toString)
  match Dal.qatta l with
  | none =>
    IO.println s!"kalima\t{i}\t{kh}\tlaTaqti"
    return none
  | some w =>
    let r1 := " ".intercalate (l.map fun a => ismK3 (rukhsa slge 1 ((a / 4, a % 4) : Nat × Nat)))
    let r2 := " ".intercalate (w.map fun x => ismK3 (rukhsa slge 2 x))
    let ms := " ".intercalate (w.map maqtaNass)
    IO.println s!"kalima\t{i}\t{kh}\t{ms}\t{r1}\t{r2}\t{ismK3 (rukhsa slge 3 w)}"
    return some w

def main (args : List String) : IO UInt32 := do
  match args with
  | "--khalaya" :: ws =>
    if ws.isEmpty then
      IO.eprintln "الاستعمال: jabr --khalaya <خلايا الكلمة مفصولةً بفاصلة>..."
      return 2
    -- تُقرأ الوسائطُ كلُّها قبل أيّ طباعة: لا يخرج سطرٌ لكلمةٍ ثمّ يُردّ ما بعدها.
    match ws.mapM qiraAdad with
    | none =>
      IO.eprintln s!"خلايا ليست أعدادًا: {" ".intercalate (ws.filter fun s => (qiraAdad s).isNone)}"
      return 2
    | some ls =>
      let mut kalimat : List (Option (List SLGE.Syl)) := []
      let mut i := 1
      for l in ls do
        let r ← kalimaSatr i l
        kalimat := kalimat ++ [r]
        i := i + 1
      match kalimat.mapM id with
      | some s => IO.println s!"jumla\t{ismK3 (rukhsa slge 4 s)}"
      | none => IO.println s!"jumla\t{ismK3 .U}\tkalimaBilaTaqti"
      return 0
  | "--lasq" :: L :: a :: b :: hs =>
    match L.toNat?, a.toNat?, b.toNat?, hs.mapM String.toNat? with
    | some L, some a, some b, some hs =>
      -- مبرهناتُ اللصق (`yamin_le`، `yamin_hadd`، `lasq_galois`) على شاهدٍ في الطبقة: a ≤ b ≤ L.
      if a ≤ b ∧ b ≤ L then
        let H : Nat → Bool := fun h => hs.contains h
        IO.println s!"lasq\t{yasar H a}\t{yamin H L b}"
        return 0
      else
        IO.eprintln s!"الشاهدُ ليس في الطبقة: يلزم a ≤ b ≤ L (a = {a}، b = {b}، L = {L})"
        return 2
    | _, _, _, _ =>
      IO.eprintln "الاستعمال: jabr --lasq <L> <a> <b> <حد>..."
      return 2
  | _ =>
    IO.eprintln "الاستعمال: jabr --khalaya <كلمة>... | jabr --lasq <L> <a> <b> <حد>..."
    return 2
