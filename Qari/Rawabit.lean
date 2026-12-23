import Jisr.RabtMufradat

/-!
# أداةُ ربط المفرد بالمفرد (`rawabit`)

`rawabit <الكلمات> <الروابط>`: الكلماتُ بفاصلة، كلٌّ `i<حالة>` (اسم) أو `f` (فعل) أو `a` (أداة)؛ والروابطُ بفاصلة (أو `-` لقائمةٍ فارغة)،
كلٌّ `<نوع>:<عامل>:<i>:<j>`: النوعُ `ii` (اسمٌ باسم) أو `fi` (فعلٌ بفاعل) أو `fm` (فعلٌ بمفعول) أو `ai` (أداةٌ باسم)، والعاملُ رقمُ صنفه في
جدول العوامل أو `-`. يطبع سطرًا لكلّ رابط `<حكمه>⇥<نسبته>`، ثمّ `kull⇥<حكم التركيب>` و`jumla⇥<حكم الجملة>` (P أو N أو U؛
`Jisr.RabtMufradat.hukmR` و`hukmKull` و`hukmJumla`). والاستعمالُ الخاطئ يخرج 2 بلا سطرٍ في المخرج.
-/

open Jisr.RabtMufradat Nizam.Phi

def kalima (s : String) : Option Qima :=
  if s == "f" then some ⟨.fil, 0⟩
  else if s == "a" then some ⟨.adat, 3⟩
  else if s.startsWith "i" then (s.drop 1).toNat?.map fun h => ⟨.ism, h⟩
  else none

def nawOf : String → Option Rabit
  | "ii" => some .ismIsm
  | "fi" => some .filIsm
  | "fm" => some .filMaful
  | "ai" => some .adatIsm
  | _ => none

def amilOf (s : String) : Option (Option Nat) :=
  if s == "-" then some none else s.toNat?.map some

def rabt (s : String) : Option Rabt :=
  match s.splitOn ":" with
  | [n, a, i, j] => do
    let n ← nawOf n; let a ← amilOf a; let i ← i.toNat?; let j ← j.toNat?
    pure ⟨n, a, i, j⟩
  | _ => none

def k3 : K3 → String
  | .P => "P" | .N => "N" | .U => "U"

def nisbaIsm : Jisr.Nisab.Nisba → String
  | .isnadiyya => "isnadiyya" | .taqyidiyya => "taqyidiyya" | .idafiyya => "idafiyya"

def main (args : List String) : IO UInt32 := do
  match args with
  | [ws, ls] =>
    let wq := (ws.splitOn ",").mapM kalima
    let lq := if ls == "-" then some [] else (ls.splitOn ",").mapM rabt
    match wq, lq with
    | some w, some l =>
      for x in l do
        IO.println s!"{k3 (hukmR w x)}\t{nisbaIsm (nisba x.naw)}"
      IO.println s!"kull\t{k3 (hukmKull w l)}"
      IO.println s!"jumla\t{k3 (hukmJumla w l)}"
      return 0
    | _, _ => return 2
  | _ => return 2
