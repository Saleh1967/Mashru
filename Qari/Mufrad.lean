import Jisr.TanahiMufrad

/-!
# أداةُ اللفظ المفرد (`mufrad`)

- `mufrad <خلايا>...`: لكلّ كلمةٍ (خلاياها أعدادٌ عشريّةٌ مفصولةٌ بفاصلة) سطرُ الحدود الأربعة على `SLGE.Law`:
  `hudud⇥الخلايا⇥ابتداء⇥وصل⇥فصل⇥وقف`، ثمّ سطرٌ لكلّ اشتقاقٍ مسترجَع على جداول الشاهد (`Jisr/TanahiMufrad.lean` §٩):
  `ishtiqaq⇥السابقة⇥الجذر⇥اللاحقة⇥نسبُ كلّ خليّة`؛ وإن لم يوجد فـ`ishtiqaq⇥لا`.
- `mufrad --adad <n>`: عددُ المرخَّص بكلّ طولٍ من 0 إلى `n` (n ≤ 12): `tul⇥i⇥العدد`، ثمّ `majmu⇥المجموع`.
- الاستعمالُ الخاطئ يخرج 2 بلا مخرج.
-/

open Jisr.TanahiMufrad SLGE.Law

def qiraa (s : String) : Option (List Nat) := (s.splitOn ",").mapM String.toNat?
def nass (l : List Nat) : String := if l.isEmpty then "-" else ",".intercalate (l.map toString)
def nm (b : Bool) : String := if b then "نعم" else "لا"
def nasabNass : Nasab → String
  | .sabiqa _ => "سابقة"
  | .jidhr i _ => s!"أصل{i + 1}"
  | .zaida _ _ => "زيادة"
  | .lahiqa _ => "لاحقة"

def satr (l : List Nat) : IO Unit := do
  let ib := match l with | a :: _ => δ 0 a != 96 | [] => false
  IO.println s!"hudud\t{nass l}\t{nm ib}\t{nm (Fwasl (run 0 l))}\t{nm (Fwaqf (run 0 (l ++ 116 :: l)))}\t{nm (Fwaqf (run 0 l))}"
  let ds := istirja sawabiqShahid awzanShahid 3 lawahiqShahid l
  if ds.isEmpty then IO.println "ishtiqaq\tلا"
  for (s, w, r, t) in ds do
    IO.println s!"ishtiqaq\t{nass s}\t{nass r}\t{nass t}\t{" ".intercalate ((nasab s w t).map nasabNass)}"

def main (args : List String) : IO UInt32 := do
  let khata : IO UInt32 := do
    IO.eprintln "الاستعمال: mufrad <خلايا>... | mufrad --adad <n ≤ 12>"
    return 2
  match args with
  | ["--adad", n] =>
    match n.toNat? with
    | some n =>
      if n > 12 then khata else
        let v := (List.range (n + 1)).map (Jisr.Intrubiya.lawCount false)
        for (c, i) in v.zipIdx do IO.println s!"tul\t{i}\t{c}"
        IO.println s!"majmu\t{v.sum}"
        return 0
    | none => khata
  | [] => khata
  | ws =>
    match ws.mapM qiraa with
    | some ls => for l in ls do satr l
                 return 0
    | none => khata
