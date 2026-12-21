import Nizam.Kifaya

/-!
# أداةُ الذاكرة الدنيا (`dhakira`)

`dhakira K بند…` — K عددُ المفاتيح (من 1 إلى 8)، وكلُّ بندٍ أرقامُ مفاتيحَ مفصولةٌ بفاصلة يكفي أحدُها، والبنودُ تجتمع (صيغةُ «و» على «أو»،
`Nizam.Kifaya.Sigha`). فـ`dhakira 3 0 1,2` صيغةُ «فَتَحَ» في نبت ٨: الوصلُ (0) وأحدُ المرجعين (1 أو 2).
تطبع أسطرًا بينها جدولة:
- `miftah K` و`sigha` (البنودُ مفصولةٌ بـ«|»).
- `halat`: الحالاتُ 0..2^K−1 بتّاتٍ، البتُّ 0 أوّلًا (كـ`bits` في minimal.js).
- `mulahazat`: الرخصةُ على كلّ حالة (1 أو 0).
- `kamil` و`sahb_faqat` و`jamid`: مستوياتُ التنقية (`Nizam.Kifaya.tasfiya`) مفصولةً بـ« / »، ثمّ عددُ الفئات في كلّ مستوى (`adadFiat`) —
  بالسحب والردّ، وبالسحب وحده، وبلا تحديث.
والمدخلُ المعيب يُردّ بخروج 2، ولا يُطبع على المخرج شيء، وأوّلُ سطر الخطأ اسمُ أوّل سببٍ فيه بهذا الترتيب (المدخلُ ذو العيبين باسم
أسبقهما): «الاستعمال» (بلا وسيط)، ثمّ «عددُ المفاتيح ليس عددًا»، ثمّ «عددُ المفاتيح بين 1 و8» (صفرٌ أو فوق ثمانية)، ثمّ «لا بند»، ثمّ «بندٌ معيب»
(بندٌ فارغ، أو فيه ما ليس عددًا، أو رقمٌ لا يقلّ عن K).
-/

open Nizam.Kifaya

/-- الحالةُ بتّاتٍ، البتُّ 0 أوّلًا. -/
def bitat (k s : Nat) : String := String.ofList ((List.range k).map fun j => if s.testBit j then '1' else '0')

def jumal (sep : String) (l : List Nat) : String := String.intercalate sep (l.map toString)

def mustawayat (ls : List (List Nat)) : String := String.intercalate " / " (ls.map (jumal ","))

/-- بندٌ: أرقامٌ مفصولةٌ بفاصلة، كلُّها دون K. -/
def qiraBand (k : Nat) (t : String) : Option (List Nat) := do
  let ns ← (t.splitOn ",").mapM String.toNat?
  if ns.isEmpty || ns.any (· ≥ k) then none else some ns

def satr (ism : String) (ls : List (List Nat)) : String :=
  ism ++ "\t" ++ mustawayat ls ++ "\t" ++ jumal " " (adadFiat ls)

def main (args : List String) : IO UInt32 := do
  match args with
  | [] =>
    IO.eprintln "dhakira: الاستعمال dhakira K بند…"
    return 2
  | kS :: bunud =>
    match kS.toNat? with
    | none =>
      IO.eprintln s!"dhakira: عددُ المفاتيح ليس عددًا: {kS}"
      return 2
    | some k =>
      if k == 0 || k > 8 then
        IO.eprintln s!"dhakira: عددُ المفاتيح بين 1 و8: {k}"
        return 2
      if bunud.isEmpty then
        IO.eprintln "dhakira: لا بند"
        return 2
      match bunud.mapM (qiraBand k) with
      | none =>
        IO.eprintln s!"dhakira: بندٌ معيب (أرقامٌ دون {k} مفصولةٌ بفاصلة): {bunud}"
        return 2
      | some F =>
        IO.println s!"miftah\t{k}"
        IO.println ("sigha\t" ++ String.intercalate "|" (F.map (jumal ",")))
        IO.println ("halat\t" ++ String.intercalate " " ((List.range (2 ^ k)).map (bitat k)))
        IO.println ("mulahazat\t" ++ jumal " " (mulahazat k F))
        IO.println (satr "kamil" (tasfiya k F (tahriratKamil k)))
        IO.println (satr "sahb_faqat" (tasfiya k F (tahriratSahb k)))
        IO.println (satr "jamid" (tasfiya k F []))
        return 0
