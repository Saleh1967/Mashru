import Nizam.Nand
import Nizam.AqdTamthil
import Nizam.Iisal

/-!
# أداةُ البتّات (`bitat`)

تعرض ما في `Nizam/Bitat.lean` و`Nizam/Nand.lean` على مدخلات، وتعرض نموذجَي `Nizam/AqdTamthil.lean` و`Nizam/Iisal.lean` على
مثالين مبنيّين (عرضٌ لا تطبيقٌ على مجال). الأوامر، وكلُّ سطرٍ حقولٌ مفصولةٌ بـ⇥:
- `khaliya <n>...` — لكلّ رقم: `n⇥البتّات⇥حامل⇥حالة⇥استرداد` إن كان دون 116، و`n⇥مرفوض` من 116 إلى 127، و`n⇥خارج` فوقها.
- `adad <خلايا مفصولة بفواصل، أو - للفارغة>` — `adad⇥N⇥fakk⇥الخلايا⇥مطابق|مخالف`.
- `nand <k> <جدول من 2^k حرفًا 0/1>` (‎k ≤ 12‎) — الفهرسُ قيمةُ التعيين، المدخلُ 0 أعلى بتّ. سطرٌ لـ Shannon (عددُ العُقَد
  ومطابقتُه للجدول على التعيينات كلّها)، وسطرٌ لـ DNF، وسطرُ اتّفاقهما؛ وDNF لا يُحسب فوق ‎k = 4‎: شجرتُه تتضاعف مع كلّ حدٍّ
  وكلّ حرف (عدٌّ بالأداة على ‎k = 4‎: الجدولُ كلُّه 1 ‏6,356,831 عقدة).
- `hirasa` — حارسُ الخليّة: عددُ عُقَده، ومطابقتُه لـ `minBitat7` على الأنماط الـ128، وعددُ المقبول.
- `barnamaj` — برنامجٌ فيه فجوةٌ في فرع: نتيجتُه بأسبابها على حالتين، وفجواتُه الساكنة، واتّفاقُ إسقاط السبب.
- `iisal` — حارسٌ مجرّدٌ على خمسة طلبات: الحالُ والسببُ والسلطة.
-/

open Nizam.Nand Nizam.Nand.Ibara

def bitStr (bs : List Bool) : String := String.ofList (bs.map fun b => if b then '1' else '0')

def khaliyaSatr (n : Nat) : String :=
  if h : n < 116 then
    let k : Fin 116 := ⟨n, h⟩
    let bs := Nizam.Bitat.khaliya7 k
    let r := match Nizam.Bitat.minBitat7 bs with | some m => toString m.val | none => "-"
    s!"{n}\t{bitStr bs}\t{n / 4}\t{n % 4}\t{r}"
  else if n < 128 then s!"{n}\tمرفوض"
  else s!"{n}\tخارج"

def adadSatr (s : String) : Option String := do
  let parts := if s == "-" then [] else s.splitOn ","
  let ns ← parts.mapM String.toNat?
  let ks ← ns.mapM fun n => if h : n < 116 then some (⟨n, h⟩ : Fin 116) else none
  let N := Nizam.Bitat.adadF ks
  let back := Nizam.Bitat.fakkF N
  let bstr := if back.isEmpty then "-" else ",".intercalate (back.map fun x => toString x.val)
  let ok := if back.map (·.val) == ks.map (·.val) then "مطابق" else "مخالف"
  return s!"adad\t{N}\tfakk\t{bstr}\t{ok}"

/-- التعيينُ ذو الفهرس ‎i‎: المدخلُ 0 أعلى بتّ. -/
def tayin (k i : Nat) : Fin k → Bool := fun j => (Nizam.Bitat.bitat k i).getD j.val false

def jadwalF (k : Nat) (tab : List Bool) : (Fin k → Bool) → Bool :=
  fun x => tab.getD (Nizam.Bitat.qima ((List.finRange k).map x)) false

def mutabaqa (k : Nat) (e : Ibara k) (tab : List Bool) : Nat :=
  ((List.range (2 ^ k)).filter fun i => e.qayyim (tayin k i) == tab.getD i false).length

def nandSatr (k : Nat) (t : String) : Except String (List String) := do
  if k > 12 then throw "k أكبر من 12"
  let cs := t.toList
  if cs.length != 2 ^ k then throw s!"طولُ الجدول {cs.length} ليس 2^{k}"
  if cs.any (fun c => c != '0' && c != '1') then throw "الجدولُ من 0 و1 وحدهما"
  let tab := cs.map (· == '1')
  let f := jadwalF k tab
  let sh := shannon k f
  let total := 2 ^ k
  let shs := s!"shannon\t{sh.adadNand}\t{mutabaqa k sh tab}/{total}"
  -- شجرةُ DNF تتضاعف مع كلّ حدٍّ وكلّ حرف (النفيُ `la a = nand a a` نسخةٌ للعقدة في الشجرة)، فلا تُحسب فوق أربعة مداخل.
  if k > 4 then return [shs, "dnf\t-\tلم يُحسب: k أكبر من 4"]
  let dn := dnf k f
  let itt := ((List.range total).filter fun i => sh.qayyim (tayin k i) == dn.qayyim (tayin k i)).length
  return [shs, s!"dnf\t{dn.adadNand}\t{mutabaqa k dn tab}/{total}", s!"ittifaq\t{itt}/{total}"]

def hirasaSatr : String :=
  let pats := List.range 128
  let ok := (pats.filter fun i =>
    hirasaKhaliya.qayyim (tayin 7 i) == (Nizam.Bitat.minBitat7 (qaimaBitat (tayin 7 i))).isSome).length
  let maqbul := (pats.filter fun i => hirasaKhaliya.qayyim (tayin 7 i)).length
  s!"hirasa\t{hirasaKhaliya.adadNand}\t{ok}/128\t{maqbul}"

section Barnamaj
open Nizam.AqdTamthil Nizam.AqdTamthil.Barnamaj

def mithalB : Barnamaj Nat :=
  tatabu (awwali "ziyada" fun s => some (s + 1))
    (far (fun s => s % 2 == 0) (fajwa "zawji") (tatabu (awwali "taqsim" fun s => if s < 4 then some (2 * s) else none) takhatti))

def natijaStr : Natija Nat → String
  | .tamm s => s!"tamm\t{s}"
  | .mahjub i => s!"mahjub\t{i}"
  | .naqis i => s!"naqis\t{i}"

def barnamajSatr : List String :=
  [0, 1, 4].map (fun s =>
    let r := shaghghilS mithalB s
    let ittifaq := if r.toOption == shaghghil mithalB s then "isqat_mutabiq" else "isqat_mukhalif"
    s!"{s}\t{natijaStr r}\t{ittifaq}") ++
  [s!"fajawat\t{",".intercalate (fajawat mithalB)}"]

end Barnamaj

section Iisal
open Nizam.Iisal

def harisMithal : Haris (String × Nat) Nat where
  shakl t := t.1 != ""
  amaliyya t := t.1
  maaruf o := o == "kataba" || o == "qaraa"
  qawaninNashita o := o != "qaraa"
  tanfidh t := if t.2 < 116 then some t.2 else none

def halaStr : Hala → String
  | .najah => "najah" | .hajb => "hajb" | .taliq => "taliq"

def iisalSatr : List String :=
  [("", 1), ("x", 1), ("qaraa", 1), ("kataba", 200), ("kataba", 5)].map fun t =>
    let r := iisal harisMithal t
    let n := match r.natija with | some v => toString v | none => "-"
    let sulta := match r.sulta with | .tamthilFaqat => "tamthilFaqat"
    s!"{if t.1 == "" then "-" else t.1}\t{t.2}\t{halaStr r.hala}\t{if r.sabab == "" then "-" else r.sabab}\t{n}\t{sulta}"

end Iisal

def istimal : String :=
  "الاستعمال: bitat khaliya <n>... | adad <خلايا> | nand <k> <جدول> | hirasa | barnamaj | iisal"

def main (args : List String) : IO UInt32 := do
  match args with
  | "khaliya" :: ns =>
    for s in ns do
      match s.toNat? with
      | some n => IO.println (khaliyaSatr n)
      | none => IO.eprintln s!"ليس عددًا: {s}"; return 2
    return 0
  | ["adad", s] =>
    match adadSatr s with
    | some l => IO.println l; return 0
    | none => IO.eprintln "خليّةٌ ليست عددًا دون 116"; return 2
  | ["nand", ks, t] =>
    match ks.toNat? with
    | none => IO.eprintln "k ليس عددًا"; return 2
    | some k =>
      match nandSatr k t with
      | .ok ls => for l in ls do IO.println l
                  return 0
      | .error e => IO.eprintln e; return 2
  | ["hirasa"] => IO.println hirasaSatr; return 0
  | ["barnamaj"] => for l in barnamajSatr do IO.println l
                    return 0
  | ["iisal"] => for l in iisalSatr do IO.println l
                 return 0
  | _ => IO.eprintln istimal; return 2
