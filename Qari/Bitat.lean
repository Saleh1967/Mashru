import Nizam.Nand
import Nizam.AqdTamthil
import Nizam.Iisal
import Nizam.HadafTaallum

/-!
# أداةُ البتّات (`bitat`)

تعرض ما في `Nizam/Bitat.lean` و`Nizam/Nand.lean` على مدخلات، وتعرض نموذجَي `Nizam/AqdTamthil.lean` و`Nizam/Iisal.lean` على
مثالين مبنيّين (عرضٌ لا تطبيقٌ على مجال). الأوامر، وكلُّ سطرٍ حقولٌ مفصولةٌ بـ⇥:
- `khaliya <n>...` — لكلّ رقمٍ دون 128: بتّاتُه السبعة (`bitat 7`)، فإن قبلها `minBitat7` فالخليّةُ بفكّها `Dal.fakk`:
  `n⇥البتّات⇥حامل⇥حالة⇥Dal.n` ، وإلّا `n⇥مرفوض`؛ وما فوق 127 لا يسعه سبعةُ بتّات: `n⇥خارج`.
- `adad <خلايا مفصولة بفواصل، أو - للفارغة>` — `adad⇥N⇥fakk⇥الخلايا⇥مطابق|مخالف`.
- `nand <k> <جدول من 2^k حرفًا 0/1>` (‎k ≤ 12‎) — الفهرسُ قيمةُ التعيين، المدخلُ 0 أعلى بتّ. `shannon⇥عددُ العُقَد⇥جدولُه` ثمّ
  `dnf⇥عددُ العُقَد⇥جدولُه`، والجدولُ تقييمُ التعبير على التعيينات كلّها؛ وDNF لا يُحسب فوق ‎k = 4‎: شجرتُه تتضاعف مع كلّ حدٍّ وكلّ
  حرف (عدٌّ بالأداة على ‎k = 4‎: الجدولُ كلُّه 1 ‏6,356,831 عقدة).
- `ibara shannon|dnf <k> <جدول>` (Shannon ‎k ≤ 8‎، DNF ‎k ≤ 3‎) و`ibara hirasa` — التعبيرُ نفسُه بصيغةٍ بادئة: `T`، `F`، `x<i>`،
  `N(<أ>,<ب>)`؛ ليقيّمه الاختبارُ بغير Lean.
- `hirasa` — حارسُ الخليّة: `hirasa⇥عددُ العُقَد⇥جدولُه على الأنماط الـ128`.
- `barnamaj` — برنامجٌ فيه فجوةٌ في فرع: نتيجتُه بأسبابها على ثلاث حالات، واتّفاقُ إسقاط السبب، وفجواتُه الساكنة.
- `iisal` — حارسٌ مجرّدٌ على خمسة طلبات: الحالُ والسببُ والنتيجةُ والسلطة.
- `lazim` — شواهدُ ضرورة كلّ بتٍّ (`Nizam/HadafTaallum.lean`): لكلّ فهرسٍ ‎i < 7‎ سطرُ خليّة `lazim⇥khaliya⇥i⇥q⇥m⇥m'⇥δ q m⇥δ q m'⇥Fwaqf⇥Fwaqf'`
  (الخليّتان تختلفان في البتّ ‎i‎ وحده) وسطرُ حالة `lazim⇥hala⇥i⇥q⇥q'⇥m⇥δ q m⇥δ q' m`؛ القيمُ من `SLGE.Law.δ` نفسِها.
- `kamil3 <a> <b> <c>` — الحوامل الثلاثة دون 29: `kamil3⇥a⇥b⇥c⇥البتّات الخمسةَ عشرَ⇥وصلُ يَفْعَلُ⇥وصلُ فَعْلُ⇥الجذر` (الجذرُ `Mroot.F`، والوصلان
  `Fwasl ∘ run`؛ ومساواتُهما مبرهنةٌ `kamil3_bitat`).
-/

open Nizam.Nand Nizam.Nand.Ibara

def bitStr (bs : List Bool) : String := String.ofList (bs.map fun b => if b then '1' else '0')

def khaliyaSatr (n : Nat) : String :=
  if n < 128 then
    let bs := Nizam.Bitat.bitat 7 n
    match Nizam.Bitat.minBitat7 bs with
    | some k =>
      let c := Dal.fakk k
      s!"{n}\t{bitStr bs}\t{c.hamil.val}\t{c.hala.val}\t{(Dal.n c).val}"
    | none => s!"{n}\tمرفوض"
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

/-- جدولُ التعبير: تقييمُه على التعيينات كلّها بترتيب فهارسها. -/
def jadwalIbara (k : Nat) (e : Ibara k) : String :=
  String.ofList ((List.range (2 ^ k)).map fun i => if e.qayyim (tayin k i) then '1' else '0')

/-- التعبيرُ بصيغةٍ بادئة. -/
def nass {k : Nat} : Ibara k → String
  | .thabit b => if b then "T" else "F"
  | .madkhal i => s!"x{i.val}"
  | .nand a b => s!"N({nass a},{nass b})"

def qiraaJadwal (k : Nat) (t : String) (hadd : Nat) : Except String (List Bool) := do
  if k > hadd then throw s!"k أكبر من {hadd}"
  let cs := t.toList
  if cs.length != 2 ^ k then throw s!"طولُ الجدول {cs.length} ليس 2^{k}"
  if cs.any (fun c => c != '0' && c != '1') then throw "الجدولُ من 0 و1 وحدهما"
  return cs.map (· == '1')

def nandSatr (k : Nat) (t : String) : Except String (List String) := do
  let tab ← qiraaJadwal k t 12
  let f := jadwalF k tab
  let sh := shannon k f
  let shs := s!"shannon\t{sh.adadNand}\t{jadwalIbara k sh}"
  -- شجرةُ DNF تتضاعف مع كلّ حدٍّ وكلّ حرف (النفيُ `la a = nand a a` نسخةٌ للعقدة في الشجرة)، فلا تُحسب فوق أربعة مداخل.
  if k > 4 then return [shs, "dnf\t-\tلم يُحسب: k أكبر من 4"]
  let dn := dnf k f
  return [shs, s!"dnf\t{dn.adadNand}\t{jadwalIbara k dn}"]

def ibaraSatr (m : String) (k : Nat) (t : String) : Except String String := do
  match m with
  | "shannon" => let tab ← qiraaJadwal k t 8; return nass (shannon k (jadwalF k tab))
  | "dnf" => let tab ← qiraaJadwal k t 3; return nass (dnf k (jadwalF k tab))
  | _ => throw "shannon أو dnf"

def hirasaSatr : String := s!"hirasa\t{hirasaKhaliya.adadNand}\t{jadwalIbara 7 hirasaKhaliya}"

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

/-- شواهدُ ضرورة البتّات، من تعريفات `Nizam.HadafTaallum` و`SLGE.Law.δ`. -/
def lazimSutur : List String :=
  let b := fun (x : Bool) => if x then "1" else "0"
  ((List.range 7).map fun i =>
    let q := Nizam.HadafTaallum.shQ.getD i 0
    let m := Nizam.HadafTaallum.shM.getD i 0
    let m' := m ^^^ Nizam.HadafTaallum.wazn i
    s!"lazim\tkhaliya\t{i}\t{q}\t{m}\t{m'}\t{SLGE.Law.δ q m}\t{SLGE.Law.δ q m'}\t{b (SLGE.Law.Fwaqf (SLGE.Law.δ q m))}\t{b (SLGE.Law.Fwaqf (SLGE.Law.δ q m'))}") ++
  ((List.range 7).map fun i =>
    let q := Nizam.HadafTaallum.shH.getD i 0
    let q' := q ^^^ Nizam.HadafTaallum.wazn i
    let m := Nizam.HadafTaallum.shHM.getD i 0
    s!"lazim\thala\t{i}\t{q}\t{q'}\t{m}\t{SLGE.Law.δ q m}\t{SLGE.Law.δ q' m}")

/-- الحدُّ الأدنى المكتمل على ثلاثة حوامل: البتّاتُ الخمسةَ عشرَ والوصلان والجذر. -/
def kamil3Satr (a b c : Nat) : Option String :=
  if a < 29 ∧ b < 29 ∧ c < 29 then
    let bits := bitStr (Nizam.Bitat.bitat 5 a ++ Nizam.Bitat.bitat 5 b ++ Nizam.Bitat.bitat 5 c)
    let bb := fun (x : Bool) => if x then "1" else "0"
    let wy := SLGE.Law.Fwasl (SLGE.Law.run 0 (Dal.WiladaJadhr.yafal a b c))
    let wf := SLGE.Law.Fwasl (SLGE.Law.run 0 (Dal.WiladaJadhr.fal a b c))
    let j := SLGE.Law.Mroot.F ([a, b, c].foldl SLGE.Law.δr 0)
    some s!"kamil3\t{a}\t{b}\t{c}\t{bits}\t{bb wy}\t{bb wf}\t{bb j}"
  else none

def istimal : String :=
  "الاستعمال: bitat khaliya <n>... | adad <خلايا> | nand <k> <جدول> | ibara shannon|dnf <k> <جدول> | ibara hirasa | hirasa | barnamaj | iisal | lazim | kamil3 <a> <b> <c>"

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
  | ["ibara", "hirasa"] => IO.println (nass hirasaKhaliya); return 0
  | ["ibara", m, ks, t] =>
    match ks.toNat? with
    | none => IO.eprintln "k ليس عددًا"; return 2
    | some k =>
      match ibaraSatr m k t with
      | .ok l => IO.println l; return 0
      | .error e => IO.eprintln e; return 2
  | ["hirasa"] => IO.println hirasaSatr; return 0
  | ["barnamaj"] => for l in barnamajSatr do IO.println l
                    return 0
  | ["iisal"] => for l in iisalSatr do IO.println l
                 return 0
  | ["lazim"] => for l in lazimSutur do IO.println l
                 return 0
  | ["kamil3", sa, sb, sc] =>
    match sa.toNat?, sb.toNat?, sc.toNat? with
    | some a, some b, some c =>
      match kamil3Satr a b c with
      | some l => IO.println l; return 0
      | none => IO.eprintln "حاملٌ ليس دون 29"; return 2
    | _, _, _ => IO.eprintln "حاملٌ ليس عددًا"; return 2
  | _ => IO.eprintln istimal; return 2
