import Nizam.JabrTadriji
import Madlul.NaqsWiratha
import Nizam.JisrTawrith
import Nizam.Jami
import Jisr.MabniJabr

/-!
# أداةُ الجبر التدريجيّ (`jabr`)

تطبع ترخيصَ سلّم SLGE في `Nizam/JabrTadriji.lean` على كلّ طبقة، ليقابله `tahaqquq/test_jabr.py` بتوقّعاتٍ يدويّة.

- `jabr --khalaya <كلمة>...`: كلُّ كلمةٍ خلاياها أعدادًا عشريّةً مفصولةً بفاصلة (أربعةُ أضعاف الحامل والحالة). لكلّ كلمةٍ سطر:
  `kalima⇥i⇥الخلايا⇥مقاطعُها⇥ترخيصُ الخانات⇥ترخيصُ المقاطع⇥ترخيصُ الكلمة`؛ وإن لم يقطّعها `Dal.qatta`:
  `kalima⇥i⇥الخلايا⇥laTaqti`. ثمّ سطرُ الجملة `jumla⇥ترخيصُها`؛ وإن فيها كلمةٌ بلا تقطيعٍ فلا تُبنى وحدةً، وسطرُها
  `jumla⇥لا حكم⇥kalimaBilaTaqti`.
- `jabr --lasq <L> <a> <b> <حد>...`: لصقُ الشاهد ‎[a، b)‎ بحدود الطبقة (والصفرُ وL حدّان أبدًا): `lasq⇥يسارُه⇥يمينُه`؛
  ولا يُقبل إلّا a ≤ b ≤ L، وهو فرضُ مبرهنات اللصق.
- `jabr --naqs <قسم> <عقدة> [--waqud k] [--qat <عقدة>] [--sahb <عقدة> <خاصّة>] [--taghyir <عقدة> <خاصّة> <naam|la>]`:
  النقصُ Δ على سلسلة الوراثة (`Madlul/NaqsWiratha.lean`) لشجرة القطعتين `Madlul.Wiratha.shajara` بوقودٍ k (الافتراضُ 3):
  سطرُ المسار `masar⇥العقدة⇥عُقَدُه`، ولكلّ خاصّةٍ `khassa⇥الاسم⇥المطلوب⇥صاحبُها على المسار⇥قيمتُها⇥صاحبُها في الشجرة الأصل بمسارها الكامل`،
  ثمّ `hukm⇥حكمُ دفتر nabt`، و`naqs⇥Δ`، و`mardud⇥المردود`، وسطرٌ أخير `json⇥{…}` سجلُّ Δ (`delta_type`، `failed_rule`،
  `failed_intervention`، `failed_gate`، `required_evidence`، وفي `naqs` صاحبُ كلّ خاصّةٍ ناقصةٍ في الشجرة الأصل: المفهومُ الناقص باسم صاحبه).
  والتدخّلات: `--qat` يقطع السلسلةَ عند العقدة (`qat`)، و`--sahb` يسحب بتَّ الخاصّة من فصل العقدة (`badal` بـ«لا حكم»)،
  و`--taghyir` يبدّل بتَّها (`badal` بقطب). الأسماءُ بالحروف اللاتينيّة كما في Lean (mawjud، hayy، jamad، nabat، hayawanJins، hayawan،
  insan؛ jamad، nabat، hayawan، insan؛ taghadhdhi، numuw، mawt، intiqal، aql).
- `jabr --iqfal <كلمة>...`: الإغلاقُ من البتّات إلى الجملة (`Nizam/JisrTawrith.lean`): لكلّ خانةٍ سطر
  `khaliya⇥i⇥j⇥رقمُها⇥بتّاتُها السبع (`Nizam.Bitat.khaliya7`)⇥فكُّها (`minBitat7`)⇥الحاملُ,الحالة (`SLGE.cellDec`)⇥المخرجُ,موضعُه (`SLGE.carrierDec`)⇥ترخيصُ المخرج⇥ترخيصُ الخانة`
  — ورقمٌ ليس دون 116 بتّاتُه `خارج_116` وفكُّه `-` —، ثمّ أسطرُ `--khalaya` نفسُها (الكلمةُ بمقاطعها وترخيص طبقاتها، والجملة).
- الاستعمالُ الخاطئ (وسيطٌ ليس عددًا، أو شاهدٌ خارج الطبقة، أو اسمٌ مجهول) يخرج 2 بلا سطرٍ في المخرج: تُقرأ الوسائطُ كلُّها قبل أيّ طباعة.
- `jabr --jami <ملفّ>`: لكلّ سطرٍ «مفتاح⇥جملة مشكولة» السلسلةُ الجامعة (`Nizam/Jami.lean`): قراءةُ القارئ على التحصيل، وخلايا الكلمات،
  وسلسلةُ الوصل موسومةً بأصولها (`Dal.JumlaMawdi.rakkibT`: خليّةُ الكلمة i في موضعها j، أو حدٌّ، أو همزةُ وصل، أو تحريكُ التقاء)، وموضعُها من
  الثلاثة والثمانين (`Dal.Thulathiyya.mawdiOf`) وحكمُها وقفًا (`F83`)، وإطاراتُ ل1 بأدوارها وحكمُ الجملة بصفّ الستّة (`hukmNass`)، وحكمُ
  التفسير بالعوامل (`Nizam.Rabt.hukmTafsir`). الأسطر: `مفتاح⇥KALIMAT⇥…`، `مفتاح⇥SILSILA⇥…`، `مفتاح⇥MAWDI⇥c⇥F83`، `مفتاح⇥ITARAT⇥…⇥hukmNass`،
  `مفتاح⇥TAFSIR⇥…`؛ أو `مفتاح⇥RAFD⇥السبب` إن ردّ القارئُ كلمة.
- الاستعمالُ الخاطئ (وسيطٌ ليس عددًا، أو شاهدٌ خارج الطبقة، أو ملفٌّ غائب) يخرج 2 بلا سطرٍ في المخرج: تُقرأ الوسائطُ كلُّها قبل أيّ طباعة.
- `jabr --mabni <لفظ> <واقعة>... [--iqtirah <صنف> [<علامة>]]`: الجبرُ المرخَّص المتدرّج لتوليد المبنيّ (`Jisr/MabniJabr.lean`) على
  تحليلٍ يُعطى: الوقائعُ `fia:<harf|ismMutamakkin|ghayrMutamakkin|zarfQablBad>`، `qalib:<madi|amr|mudari>`،
  `lahiqa:<bila|wawJamaa|damirRafMutaharrik|niswa|tawkidMubashir|alifIthnayn|yaMukhataba>`، `bunya:<sahih|mutall>`،
  `mawqi:<nidaMufradMarifa|ismLaNafiya|qatIdafa>`. المخرج: `wad⇥<لفظ>⇥<علاماتُ وضعه المعجميّ أو ->`، ثمّ لكلّ ادّعاءٍ قبله
  الفاحص `maqbul⇥<القضيّة>⇥<سلسلتُه>`، ثمّ `hukm⇥<murab|mabni|laHukm>⇥<نوعُ البناء أو ->⇥<العلاماتُ المرخَّصة أو ->`، وبالاقتراح
  `iqtirah⇥<صنف>⇥<علامة أو ->⇥<مرخَّص|ممتنع|لا حكم>`. والموضعُ ووضعُ السطح وتحقيقُ العلامة ثابتةٌ هنا (بلا عامل، وصل، ظاهرة)،
  ولا يقرؤها الحكم (`hukm_mawdi`، `hukm_wad`، `hukm_tahqiq`).
- الاستعمالُ الخاطئ (وسيطٌ ليس عددًا، أو شاهدٌ خارج الطبقة، أو واقعةٌ أو صنفٌ أو علامةٌ لا تُعرف) يخرج 2 بلا سطرٍ في المخرج:
  تُقرأ الوسائطُ كلُّها قبل أيّ طباعة.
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


/-! ## الإغلاق: من البتّات إلى الجملة -/

section Iqfal
open Nizam.Bitat

def bitatNass (bs : List Bool) : String := String.ofList (bs.map fun b => if b then '1' else '0')

/-- سطرُ الخانة: بتّاتُها السبع وفكُّها، والحاملُ والحالة بفكّ رقمها، ومخرجُ الحامل، وترخيصُ الطبقتين 0 و1. -/
def khaliyaSatr (i j n : Nat) : IO Unit := do
  let bits := if h : n < 116 then
      let bs := khaliya7 ⟨n, h⟩
      s!"{bitatNass bs}\t{match minBitat7 bs with | some k => toString k.val | none => "-"}"
    else "خارج_116\t-"
  let (c, s) := SLGE.cellDec n
  let (m, k) := SLGE.carrierDec c
  IO.println s!"khaliya\t{i}\t{j}\t{n}\t{bits}\t{c},{s}\t{m},{k}\t{ismK3 (rukhsa slge 0 (m, k))}\t{ismK3 (rukhsa slge 1 (c, s))}"

def iqfalMode (ws : List String) : IO UInt32 := do
  if ws.isEmpty then
    IO.eprintln "الاستعمال: jabr --iqfal <خلايا الكلمة مفصولةً بفاصلة>..."
    return 2
  match ws.mapM qiraAdad with
  | none =>
    IO.eprintln s!"خلايا ليست أعدادًا: {" ".intercalate (ws.filter fun s => (qiraAdad s).isNone)}"
    return 2
  | some ls =>
    let mut kalimat : List (Option (List SLGE.Syl)) := []
    let mut i := 1
    for l in ls do
      let mut j := 1
      for n in l do
        khaliyaSatr i j n
        j := j + 1
      let r ← kalimaSatr i l
      kalimat := kalimat ++ [r]
      i := i + 1
    match kalimat.mapM id with
    | some s => IO.println s!"jumla\t{ismK3 (rukhsa slge 4 s)}"
    | none => IO.println ("jumla\t" ++ ismK3 .U ++ "\tkalimaBilaTaqti")
    return 0

end Iqfal

/-! ## النقصُ Δ على سلسلة الوراثة -/

section Naqs
open Madlul.Tayin Madlul.Wiratha Madlul.NaqsWiratha

def uqdaMin : String → Option Uqda
  | "mawjud" => some .mawjud
  | "hayy" => some .hayy
  | "jamad" => some .jamad
  | "nabat" => some .nabat
  | "hayawanJins" => some .hayawanJins
  | "hayawan" => some .hayawan
  | "insan" => some .insan
  | _ => none

def ismUqda : Uqda → String
  | .mawjud => "mawjud"
  | .hayy => "hayy"
  | .jamad => "jamad"
  | .nabat => "nabat"
  | .hayawanJins => "hayawanJins"
  | .hayawan => "hayawan"
  | .insan => "insan"

def qismMin : String → Option Qism
  | "jamad" => some .jamad
  | "nabat" => some .nabat
  | "hayawan" => some .hayawan
  | "insan" => some .insan
  | _ => none

def ismQism : Qism → String
  | .jamad => "jamad"
  | .nabat => "nabat"
  | .hayawan => "hayawan"
  | .insan => "insan"

def khassaMin : String → Option Khassa
  | "taghadhdhi" => some .taghadhdhi
  | "numuw" => some .numuw
  | "mawt" => some .mawt
  | "intiqal" => some .intiqal
  | "aql" => some .aql
  | _ => none

def ismKhassa : Khassa → String
  | .taghadhdhi => "taghadhdhi"
  | .numuw => "numuw"
  | .mawt => "mawt"
  | .intiqal => "intiqal"
  | .aql => "aql"

def qimaMin : String → Option Qima
  | "naam" => some .naam
  | "la" => some .la
  | _ => none

def ismQima : Qima → String
  | .naam => "naam"
  | .la => "la"
  | .laHukm => "laHukm"

def ismHukmNabt : Nabt.PropertyEvidence.Verdict → String
  | .conflict => "conflict"
  | .rejected => "rejected"
  | .pending => "pending"
  | .licensed => "licensed"

/-- وضعُ خاصّةٍ في الخواصّ (للتدخّلين: السحبُ بـ«لا حكم»، والتغييرُ بقطب). -/
def dhaa (k : Khawass) : Khassa → Qima → Khawass
  | .taghadhdhi, v => { k with taghadhdhi := v }
  | .numuw, v => { k with numuw := v }
  | .mawt, v => { k with mawt := v }
  | .intiqal, v => { k with intiqal := v }
  | .aql, v => { k with aql := v }

/-- التدخّلُ المطلوب على الشجرة. -/
inductive Tadakhkhul
  | la
  | qat (c : Uqda)
  | sahb (o : Uqda) (x : Khassa)
  | taghyir (o : Uqda) (x : Khassa) (v : Qima)

def ismTadakhkhul : Tadakhkhul → String
  | .la => "\"none\""
  | .qat c => s!"\"withdraw:qat:{ismUqda c}\""
  | .sahb o x => s!"\"withdraw:sahb:{ismUqda o}:{ismKhassa x}\""
  | .taghyir o x v => s!"\"change:taghyir:{ismUqda o}:{ismKhassa x}:{ismQima v}\""

/-- الشجرةُ بعد التدخّل: القطعُ يغيّر الآباء، والسحبُ والتغييرُ يبدّلان الفصل (`badal`). -/
def shajaraBad : Tadakhkhul → Shajara Uqda
  | .la => shajara
  | .qat c => qat shajara c
  | .sahb o x => { shajara with fasl := badal shajara.fasl o (dhaa (shajara.fasl o) x .laHukm) }
  | .taghyir o x v => { shajara with fasl := badal shajara.fasl o (dhaa (shajara.fasl o) x v) }

/-- وقودٌ يبلغ جذرَ شجرة القطعتين من كلّ عقدة (عمقُها 3). -/
def waqudTamm : Nat := 8

structure KhiyaratNaqs where
  waqud : Nat := 3
  tadakhkhul : Tadakhkhul := .la

/-- تُقرأ الخياراتُ كلُّها قبل أيّ طباعة؛ والخطأُ باسمه. -/
def qiraaKhiyarat : List String → KhiyaratNaqs → Except String KhiyaratNaqs
  | [], kh => .ok kh
  | "--waqud" :: k :: rest, kh =>
    match k.toNat? with
    | some k => qiraaKhiyarat rest { kh with waqud := k }
    | none => .error s!"الوقودُ ليس عددًا: {k}"
  | "--qat" :: c :: rest, kh =>
    match uqdaMin c with
    | some c => qiraaKhiyarat rest { kh with tadakhkhul := .qat c }
    | none => .error s!"عقدةٌ مجهولة: {c}"
  | "--sahb" :: o :: x :: rest, kh =>
    match uqdaMin o, khassaMin x with
    | some o, some x => qiraaKhiyarat rest { kh with tadakhkhul := .sahb o x }
    | _, _ => .error s!"سحبٌ بعقدةٍ أو خاصّةٍ مجهولة: {o} {x}"
  | "--taghyir" :: o :: x :: v :: rest, kh =>
    match uqdaMin o, khassaMin x, qimaMin v with
    | some o, some x, some v => qiraaKhiyarat rest { kh with tadakhkhul := .taghyir o x v }
    | _, _, _ => .error s!"تغييرٌ بعقدةٍ أو خاصّةٍ أو قطبٍ مجهول: {o} {x} {v}"
  | a :: _, _ => .error s!"وسيطٌ مجهول: {a}"

def ismOption {α : Type} (f : α → String) : Option α → String
  | some a => f a
  | none => "-"

def jsonOption {α : Type} (f : α → String) : Option α → String
  | some a => s!"\"{f a}\""
  | none => "null"

/-- الجمعُ بين الأقواس بفاصلة. -/
def jsonList (l : List String) : String := "[" ++ ",".intercalate l ++ "]"

def naqsMode (qismS uqdaS : String) (rest : List String) : IO UInt32 := do
  match qismMin qismS, uqdaMin uqdaS, qiraaKhiyarat rest {} with
  | none, _, _ => IO.eprintln s!"قسمٌ مجهول: {qismS}"; return 2
  | _, none, _ => IO.eprintln s!"عقدةٌ مجهولة: {uqdaS}"; return 2
  | _, _, .error e => IO.eprintln e; return 2
  | some q, some n, .ok kh =>
    let sh := shajaraBad kh.tadakhkhul
    let m := masar sh kh.waqud n
    -- المسارُ الكامل في الشجرة الأصل (عمقُها 3، والوقودُ 8 يبلغ جذرَها من كلّ عقدة): به يُسمّى صاحبُ الخاصّة الناقصة بعد القطع أو وراء النافذة.
    let mAsl := masar shajara waqudTamm n
    let k := irth sh.fasl m
    IO.println s!"masar\t{ismUqda n}\t{" ".intercalate (m.map ismUqda)}"
    for x in Khassa.all do
      IO.println s!"khassa\t{ismKhassa x}\t{ismOption ismQima (matlub q x)}\t{ismOption ismUqda (malik sh.fasl x m)}\t{ismQima (qimaMasar sh.fasl x m)}\t{ismOption ismUqda (malik shajara.fasl x mAsl)}"
    let hukm := hukmNabt q k
    let dq := naqs q k
    let mr := Khassa.all.filter fun x => match matlub q x with
      | some v => qimaOf k x != v && qimaOf k x != .laHukm
      | none => false
    IO.println s!"hukm\t{ismHukmNabt hukm}"
    IO.println s!"naqs\t{" ".intercalate (dq.map ismKhassa)}"
    IO.println s!"mardud\t{" ".intercalate (mr.map ismKhassa)}"
    let naqsJ := jsonList (dq.map fun x =>
      s!"\{\"khassa\":\"{ismKhassa x}\",\"matlub\":{jsonOption ismQima (matlub q x)},\"malik_fi_asl\":{jsonOption ismUqda (malik shajara.fasl x mAsl)}}")
    let mardudJ := jsonList (mr.map fun x =>
      s!"\{\"khassa\":\"{ismKhassa x}\",\"matlub\":{jsonOption ismQima (matlub q x)},\"qima\":\"{ismQima (qimaOf k x)}\",\"malik\":{jsonOption ismUqda (malik sh.fasl x m)}}")
    let gate := match hukm with
      | .licensed => "\"none\""
      | .rejected => "\"HardVerify\""
      | .pending => "\"Verified(K)\""
      | .conflict => "\"Conflict\""
    let required := jsonList (dq.map fun x =>
      s!"\"{ismKhassa x}={ismOption ismQima (matlub q x)}@{ismOption ismUqda (malik shajara.fasl x mAsl)}\"")
    IO.println s!"json\t\{\"delta_type\":\"{ismHukmNabt hukm}\",\"qism\":\"{ismQism q}\",\"uqda\":\"{ismUqda n}\",\"waqud\":{kh.waqud},\"masar\":{jsonList (m.map fun u => s!"\"{ismUqda u}\"")},\"naqs\":{naqsJ},\"mardud\":{mardudJ},\"failed_rule\":\"shurut:{ismQism q}\",\"failed_intervention\":{ismTadakhkhul kh.tadakhkhul},\"failed_gate\":{gate},\"required_evidence\":{required}}"
    return 0

end Naqs
/-! ## السلسلةُ الجامعة -/

def aslIsm : Dal.JumlaMawdi.Asl → String
  | .khaliya i j => s!"k{i}.{j}"
  | .hadd => "hadd"
  | .hamza => "hamza"
  | .tahrik i j => s!"t{i}.{j}"

def ramzIsm (r : Dal.JumlaMawdi.Ramz) : String := s!"{r.1}:{aslIsm r.2}"

def hukmIsm : Jisr.Utur.Hukm → String
  | .murakhkhas => "مقبول" | .mumtani => "خطأ" | .laHukm => "لا_حكم"

def dawrIsm : Jisr.NassItar.Dawr → String
  | .fil => "فعل" | .fail => "فاعل" | .maful => "مفعول_به" | .harfJarr => "حرف_جر" | .majrur => "مجرور" | .mudafIlayh => "مضاف_إليه"

def tafsirIsm : Nizam.Rabt.HukmTafsir → String
  | .laQiraa => "لا_قراءة"
  | .wahid n => s!"واحد:{n}"
  | .mukhtalif k n => s!"مختلف:{k}/{n}"

def kalimaIsm (w : Dal.Kalima) : String :=
  ",".intercalate (w.khalaya.map toString) ++ ";" ++ (if w.wasl then "1" else "0") ++ ";" ++ (if w.al then "1" else "0")

/-- كلماتُ الجملة بقراءة القارئ على التحصيل، أو أوّلُ كلمةٍ مردودةٍ بسببها. -/
def kalimatJumla (s : String) : Except String (List Dal.Kalima) := do
  let ws := (s.splitOn " ").filter (· != "")
  if ws.isEmpty then throw "جملةٌ فارغة"
  let mut out : List Dal.Kalima := []
  for w in ws do
    match Dal.QiraaTahsil.qiraa w.toList false with
    | .error e => throw s!"«{w}»: {e}"
    | .ok q => out := out ++ [⟨q.khalaya.map (·.raqm), q.wasl, q.al⟩]
  return out

def jamiSatr (k : String) (ws : List Dal.Kalima) : IO Unit := do
  let n := Dal.JumlaMawdi.rakkibT ws
  let s := n.silsila.map (·.1)
  IO.println s!"{k}\tKALIMAT\t{"|".intercalate (ws.map kalimaIsm)}"
  IO.println s!"{k}\tSILSILA\t{" ".intercalate (n.silsila.map ramzIsm)}\t{match n.khalal with | none => "بلا_خلل" | some _ => "خلل"}"
  IO.println s!"{k}\tMAWDI\t{Dal.Thulathiyya.mawdiOf s}\t{if Dal.Thulathiyya.F83 (Dal.Thulathiyya.mawdiOf s) then "وقف_مقبول" else "وقف_مردود"}"
  let its := Jisr.NassItar.itarat ws
  let itarat := its.map fun x => " ".intercalate (x.1.map dawrIsm) ++ ":" ++ hukmIsm (Jisr.QawaidSitta.hukmSitta x.2)
  IO.println s!"{k}\tITARAT\t{" | ".intercalate itarat}\t{hukmIsm (Jisr.NassItar.hukmNass ws)}"
  IO.println s!"{k}\tTAFSIR\t{tafsirIsm (Nizam.Rabt.hukmTafsir ws)}"

def jamiMilaf (path : String) : IO UInt32 := do
  for line in ← IO.FS.lines path do
    match line.splitOn "\t" with
    | [k, s] =>
      match kalimatJumla s with
      | .error e => IO.println s!"{k}\tRAFD\t{e}"
      | .ok ws => jamiSatr k ws
    | _ => IO.println s!"{line}\tKHALAL\tسطرٌ ليس «مفتاح⇥جملة»"
  return 0

/-! ## المبنيّ -/

open Jisr.MabniJabr in
def qiraaQawl (s : String) : Option Qawl :=
  match s with
  | "fia:harf" => some (.fia .harf)
  | "fia:ismMutamakkin" => some (.fia .ismMutamakkin)
  | "fia:ghayrMutamakkin" => some (.fia .ghayrMutamakkin)
  | "fia:zarfQablBad" => some (.fia .zarfQablBad)
  | "qalib:madi" => some (.qalib .madi)
  | "qalib:amr" => some (.qalib .amr)
  | "qalib:mudari" => some (.qalib .mudari)
  | "lahiqa:bila" => some (.lahiqa .bila)
  | "lahiqa:wawJamaa" => some (.lahiqa .wawJamaa)
  | "lahiqa:damirRafMutaharrik" => some (.lahiqa .damirRafMutaharrik)
  | "lahiqa:niswa" => some (.lahiqa .niswa)
  | "lahiqa:tawkidMubashir" => some (.lahiqa .tawkidMubashir)
  | "lahiqa:alifIthnayn" => some (.lahiqa .alifIthnayn)
  | "lahiqa:yaMukhataba" => some (.lahiqa .yaMukhataba)
  | "bunya:sahih" => some (.bunya .sahih)
  | "bunya:mutall" => some (.bunya .mutall)
  | "mawqi:nidaMufradMarifa" => some (.mawqi .nidaMufradMarifa)
  | "mawqi:ismLaNafiya" => some (.mawqi .ismLaNafiya)
  | "mawqi:qatIdafa" => some (.mawqi .qatIdafa)
  | _ => none

def alamaNass : Jisr.MajariKalim.Alama → String
  | .damma => "damma" | .fatha => "fatha" | .kasra => "kasra" | .sukun => "sukun" | .alif => "alif"
  | .waw => "waw" | .ya => "ya" | .thubutNun => "thubutNun" | .hadhfNun => "hadhfNun" | .hadhfAkhir => "hadhfAkhir"

def qiraaAlama (s : String) : Option Jisr.MajariKalim.Alama :=
  [Jisr.MajariKalim.Alama.damma, .fatha, .kasra, .sukun, .alif, .waw, .ya, .thubutNun, .hadhfNun, .hadhfAkhir].find?
    fun a => alamaNass a == s

open Jisr.MabniJabr in
def sinfNass : Sinf → String
  | .murab => "murab" | .mabni => "mabni" | .laHukm => "laHukm"

open Jisr.MabniJabr in
def qiraaSinf (s : String) : Option Sinf :=
  [Sinf.murab, .mabni, .laHukm].find? fun x => sinfNass x == s

open Jisr.MabniJabr in
def nawNass : NawBina → String
  | .mujami => "mujami" | .sigha => "sigha" | .ittisal => "ittisal" | .tarkibi => "tarkibi"

open Jisr.MabniJabr in
def qawlNass : Qawl → String
  | .fia .harf => "fia:harf" | .fia .ismMutamakkin => "fia:ismMutamakkin"
  | .fia .ghayrMutamakkin => "fia:ghayrMutamakkin" | .fia .zarfQablBad => "fia:zarfQablBad"
  | .qalib .madi => "qalib:madi" | .qalib .amr => "qalib:amr" | .qalib .mudari => "qalib:mudari"
  | .lahiqa .bila => "lahiqa:bila" | .lahiqa .wawJamaa => "lahiqa:wawJamaa"
  | .lahiqa .damirRafMutaharrik => "lahiqa:damirRafMutaharrik" | .lahiqa .niswa => "lahiqa:niswa"
  | .lahiqa .tawkidMubashir => "lahiqa:tawkidMubashir" | .lahiqa .alifIthnayn => "lahiqa:alifIthnayn"
  | .lahiqa .yaMukhataba => "lahiqa:yaMukhataba"
  | .bunya .sahih => "bunya:sahih" | .bunya .mutall => "bunya:mutall"
  | .mawqi .nidaMufradMarifa => "mawqi:nidaMufradMarifa" | .mawqi .ismLaNafiya => "mawqi:ismLaNafiya"
  | .mawqi .qatIdafa => "mawqi:qatIdafa"
  | .wadMujami a => s!"wad:{alamaNass a}"
  | .murabAsl => "murabAsl"
  | .bina n none => s!"bina:{nawNass n}:-"
  | .bina n (some a) => s!"bina:{nawNass n}:{alamaNass a}"

open Jisr.MabniJabr in
def khatwaNass : Qaida.KhatwaM Qawl → String
  | .asl p => s!"asl({qawlNass p})"
  | .qanun r => s!"qanun({r.ism})"

def alamatNass (l : List Jisr.MajariKalim.Alama) : String :=
  if l.isEmpty then "-" else " ".intercalate (l.map alamaNass)

open Jisr.MabniJabr in
def mabniMain (lafz : String) (haqaiq : List String) (iq : List String) : IO UInt32 := do
  -- تُقرأ الوسائطُ كلُّها قبل أيّ طباعة.
  match haqaiq.mapM qiraaQawl with
  | none =>
    IO.eprintln s!"واقعةٌ لا تُعرف: {" ".intercalate (haqaiq.filter fun s => (qiraaQawl s).isNone)}"
    return 2
  | some hs =>
    let iqt : Option (Option Iqtirah) :=
      match iq with
      | [] => some none
      | [s] => (qiraaSinf s).map fun x => some ⟨x, none⟩
      | [s, a] => match qiraaSinf s, qiraaAlama a with
        | some x, some y => some (some ⟨x, some y⟩)
        | _, _ => none
      | _ => none
    match iqt with
    | none =>
      IO.eprintln s!"اقتراحٌ لا يُعرف: {" ".intercalate iq}"
      return 2
    | some iqt =>
      let t := tahlil lafz hs
      IO.println s!"wad\t{lafz}\t{alamatNass (wadOf lafz)}"
      for c in maqbula t do
        IO.println s!"maqbul\t{qawlNass c.qawl}\t{" ".intercalate (c.silsila.map khatwaNass)}"
      let h := hukm t
      let naw := match h.naw with | some n => nawNass n | none => "-"
      IO.println s!"hukm\t{sinfNass h.sinf}\t{naw}\t{alamatNass h.alamat}"
      if let some q := iqt then
        let a := match q.alama with | some a => alamaNass a | none => "-"
        IO.println s!"iqtirah\t{sinfNass q.sinf}\t{a}\t{ismK3 (hukmIqtirah t q)}"
      return 0

def main (args : List String) : IO UInt32 := do
  match args with
  | ["--jami", path] =>
    if ← System.FilePath.pathExists path then jamiMilaf path
    else
      IO.eprintln s!"الملفُّ غائب: {path}"
      return 2
  | "--mabni" :: lafz :: rest =>
    let haqaiq := rest.takeWhile (· != "--iqtirah")
    let iq := (rest.dropWhile (· != "--iqtirah")).drop 1
    if rest.contains "--iqtirah" ∧ iq.isEmpty then
      IO.eprintln "الاستعمال: jabr --mabni <لفظ> <واقعة>... [--iqtirah <صنف> [<علامة>]]"
      return 2
    mabniMain lafz haqaiq iq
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
  | "--naqs" :: qismS :: uqdaS :: rest => naqsMode qismS uqdaS rest
  | "--iqfal" :: ws => iqfalMode ws
  | _ =>
    IO.eprintln "الاستعمال: jabr --khalaya <كلمة>... | jabr --lasq <L> <a> <b> <حد>... | jabr --naqs <قسم> <عقدة> [--waqud k] [--qat <عقدة>] [--sahb <عقدة> <خاصّة>] [--taghyir <عقدة> <خاصّة> <naam|la>] | jabr --iqfal <كلمة>..."
    IO.eprintln "الاستعمال: jabr --khalaya <كلمة>... | jabr --lasq <L> <a> <b> <حد>... | jabr --mabni <لفظ> <واقعة>... [--iqtirah <صنف> [<علامة>]] | jabr --jami <ملفّ> | jabr --naqs <قسم> <عقدة> [--waqud k] [--qat <عقدة>] [--sahb <عقدة> <خاصّة>] [--taghyir <عقدة> <خاصّة> <naam|la>]"
    return 2
