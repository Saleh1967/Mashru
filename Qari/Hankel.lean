import Nizam.Tamayuz

/-!
# أداةُ مصفوفة هانكل للقانون (`hankel`)

تُخرج جدولَ `Nizam/Hankel.lean` وحكمَ القانون على الكلمات، لتقابل بها `scripts/hankel.py` صندوقًا أسود (نموذجًا) بالقانون.

- `hankel jadwal <W|L|J>`: سطرُ `mablugh⇥<العدد>`، ثمّ لكلّ كلمةٍ من كلمات الجدول `K⇥<رموزها>`، ثمّ لكلّ لاحقةِ فصلٍ `S⇥<رموزها>`
  (الرموزُ أعدادٌ عشريّة بينها فاصلة، والفارغةُ سطرُها بلا رموز).
- `hankel hukm <W|L|J>`: يقرأ من المدخل كلمةً في كلّ سطر (رموزُها بفاصلة، والسطرُ الفارغ الكلمةُ الفارغة)، ويطبع لكلٍّ
  `<صنفُ حالتها>⇥<1 إن قُبلت وإلّا 0>` — الصنفُ `sinfOf (run 0 u)` والقبولُ `lughaJ u`، وبـ`Jadwal.saff_iff` الصنفُ هو صفُّ هانكل.
- `hankel tamayuz <W|L|J>`: يقرأ الكلماتِ أزواجًا (سطران لكلّ زوج)، ويطبع لكلّ زوج ثلاثَ خانات (1 أو 0): لا يتمايزان بصفّ القانون
  (`Nizam.Tamayuz.laTamayuzB`، وهو عدمُ التمايز بالصفّ بـ`laTamayuzB_iff`)، ولا بالحوامل (`hawamil`)، وحكمُ الصيغة البديل
  (`sighaAwwal`) فيهما واحد. والعددُ الفرديّ من الأسطر استعمالٌ خاطئ.
- الاستعمالُ الخاطئ يخرج 2 بلا سطرٍ في المخرج.
-/

open Nizam.Hankel Nizam.Tamayuz

def azwaj : List (List Nat) → Option (List (List Nat × List Nat))
  | [] => some []
  | u :: v :: r => (azwaj r).map ((u, v) :: ·)
  | [_] => none

def jadwalOf : String → Option Jadwal
  | "W" => some jadwalW
  | "L" => some jadwalL
  | "J" => some jadwalJ
  | _ => none

def nassKalima (u : List Nat) : String := ",".intercalate (u.map toString)

def qiraKalima (s : String) : Option (List Nat) :=
  if s.trim.isEmpty then some [] else (s.trim.splitOn ",").mapM String.toNat?

partial def asturMadkhal (h : IO.FS.Stream) (acc : Array String) : IO (Array String) := do
  let l ← h.getLine
  if l.isEmpty then return acc
  asturMadkhal h (acc.push l)

def main (args : List String) : IO UInt32 := do
  match args with
  | ["jadwal", x] =>
    match jadwalOf x with
    | none => return 2
    | some J =>
      IO.println s!"mablugh\t{J.mablugh}"
      for u in J.kalimat do IO.println s!"K\t{nassKalima u}"
      for v in J.lawahiq do IO.println s!"S\t{nassKalima v}"
      return 0
  | ["hukm", x] =>
    match jadwalOf x with
    | none => return 2
    | some J =>
      let astur ← asturMadkhal (← IO.getStdin) #[]
      match astur.toList.mapM qiraKalima with
      | none => return 2
      | some us =>
        for u in us do
          IO.println s!"{J.sinfOf (J.run 0 u)}\t{if J.lughaJ u then 1 else 0}"
        return 0
  | ["tamayuz", x] =>
    match jadwalOf x with
    | none => return 2
    | some J =>
      let astur ← asturMadkhal (← IO.getStdin) #[]
      match (astur.toList.mapM qiraKalima).bind azwaj with
      | none => return 2
      | some zs =>
        let b (c : Bool) : Nat := if c then 1 else 0
        for (u, v) in zs do
          IO.println s!"{b (laTamayuzB J u v)}\t{b (hawamil u == hawamil v)}\t{b (sighaAwwal u == sighaAwwal v)}"
        return 0
  | _ => return 2
