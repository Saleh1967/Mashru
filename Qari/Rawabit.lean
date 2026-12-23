import Nizam.TarkibKhalaya

/-!
# أداةُ ربط المفرد بالمفرد (`rawabit`)

* `rawabit qiyam <الكلمات> <الروابط>`: الكلماتُ بفاصلة، كلٌّ حرفُ قسمه (`i` اسم، `f` فعل، `a` أداة) ثمّ حالتُه رقمًا أو `-` (بلا حالة)، ثمّ
  اختيارًا `s<صنف>` (صنفُه عاملًا)، ثمّ اختيارًا `*` (مقدَّر). والروابطُ بفاصلة (أو `-` لقائمةٍ فارغة)، كلٌّ `<نوع>:<موضع العامل أو ->:<i>:<j>`،
  والنوعُ: `ii` اسمٌ باسم، `is` اسمٌ بشبه جملة، `if` اسمٌ بفعل، `fi` فعلٌ بفاعل، `fm` مفعول، `hl` حال، `tm` تمييز، `nd` نداء، `ai` جارٌّ ومجرور،
  `md` مضافٌ إليه، `tb` تابع، `af` أداةٌ بمضارع، `ff` شرطٌ وجواب، `am` أداةٌ بلا معادلة. يطبع لكلّ رابط `<حكمه>⇥<نسبته>`، ثمّ
  `kull⇥<حكم>` و`jumla⇥<حكم>` (`Jisr.RabtMufradat.hukmR` و`hukmKull` و`hukmJumla`).
* `rawabit khalaya <كلمات القارئ>`: الكلماتُ بصيغة `qari --khalaya` (`خلايا بفاصلة;وصل;أل` وبينها `|`). يطبع `adad⇥<عدد التوزيعات>⇥<عدد الجمل>`،
  ثمّ لكلّ جملةٍ (`Nizam.TarkibKhalaya.jumal`) سطرَ `J⇥<قيمُ الكلمات>⇥<روابطُها المرخَّصة>` بالصيغتين أعلاه.
* الاستعمالُ الخاطئ يخرج 2 بلا سطرٍ في المخرج.
-/

open Jisr.RabtMufradat Nizam.Phi Nizam.TarkibKhalaya

def qismOf : Char → Option QismL
  | 'i' => some .ism | 'f' => some .fil | 'a' => some .adat | _ => none

def kalima (s : String) : Option Qima := do
  let c ← s.toList.head?
  let q ← qismOf c
  let r := (s.drop 1).toString
  let z := !r.endsWith "*"
  let r := if z then r else r.dropRight 1
  match r.splitOn "s" with
  | [h] => do let h ← (if h == "-" then some none else h.toNat?.map some); pure ⟨q, h, none, z⟩
  | [h, c] => do
    let h ← (if h == "-" then some none else h.toNat?.map some)
    let c ← c.toNat?
    pure ⟨q, h, some c, z⟩
  | _ => none

def nawIsm : List (String × Rabit) :=
  [("ii", .ismIsm), ("is", .ismShibh), ("if", .ismFil), ("fi", .filIsm), ("fm", .filMaful), ("hl", .hal), ("tm", .tamyiz),
   ("nd", .nida), ("ai", .adatIsm), ("md", .mudaf), ("tb", .tabi), ("af", .adatFil), ("ff", .filFil), ("am", .adatMutlaq)]

def nawOf (s : String) : Option Rabit := (nawIsm.find? (·.1 == s)).map (·.2)
def ismNaw (r : Rabit) : String := ((nawIsm.find? (·.2 == r)).map (·.1)).getD "?"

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

def nisbaIsm : Option Jisr.Nisab.Nisba → String
  | some .isnadiyya => "isnadiyya" | some .taqyidiyya => "taqyidiyya" | some .idafiyya => "idafiyya" | none => "-"

def qimaIsm (q : Qima) : String :=
  (match q.qism with | .ism => "i" | .fil => "f" | .adat => "a") ++ (match q.hala with | some h => toString h | none => "-")
    ++ (match q.sinf with | some c => s!"s{c}" | none => "") ++ (if q.zahir then "" else "*")

def rabtIsm (l : Rabt) : String :=
  s!"{ismNaw l.naw}:{match l.amil with | some k => toString k | none => "-"}:{l.i}:{l.j}"

def kalimaQari (s : String) : Option Dal.Kalima :=
  match s.splitOn ";" with
  | [k, w, a] => do
    let ks ← (k.splitOn ",").mapM (·.toNat?)
    if (w == "0" || w == "1") && (a == "0" || a == "1") then pure ⟨ks, w == "1", a == "1"⟩ else none
  | _ => none

def main (args : List String) : IO UInt32 := do
  match args with
  | ["qiyam", ws, ls] =>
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
  | ["khalaya", s] =>
    match (s.splitOn "|").mapM kalimaQari with
    | some ws =>
      let js := jumal ws
      IO.println s!"adad\t{(tahlil ws).length}\t{js.length}"
      for (q, ls) in js do
        IO.println s!"J\t{",".intercalate (q.map qimaIsm)}\t{",".intercalate (ls.map rabtIsm)}"
      return 0
    | none => return 2
  | _ => return 2
