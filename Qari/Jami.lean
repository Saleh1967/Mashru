import Jisr.IstirjaIlal
import Jisr.IlalQiyas
import Nizam.IdaaQiyas
import Nizam.MasaratQiyas
import Jisr.Adawat
import Jisr.QawaidJadwal
import Aql.Makan
import Dal.QiraaTahsil
import Faahis.SijillMakhtum
import Nizam.TartibMubarhanat
import Std.Data.HashMap

/-!
# القارئُ على الجداول المختومة كلّها (`jami`)

**الطلب** (رسالةُ المالك 2026-12-28، 01:40 بتوقيت عمّان): «ويجب  وصلُ كل جدول بالقارئ». وهو تنفيذيٌّ مستقلّ، لأنّ `Qari/Main.lean` في بصمات الضوابط المجمَّدة.

- `jami <MUDAA_DIR> <نصّ مشكول>`: لكلّ كلمةٍ بعد `kalima⇥الكلمة⇥خلاياها`: صفوفُها في الأدوات (`adat`) والعوامل المئة (`amil`) والأسماء الستّة (`sitta`)؛ وتقطيعاتُها
  (`taqti⇥ما قبل⇥البدن⇥ما بعد⇥فعل/اسم⇥الجذر⇥اللاحقة⇥ما جرى من الأحكام⇥صفوفُ الوزن⇥مشهودٌ جذرُه أو لا`)؛ وصفوفُها في جداول الملفّات
  (`jadwal⇥الجدول⇥المفتاح⇥العدد⇥أوّلُ الصفوف`)؛ وإن لم يكن شيءٌ من ذلك فـ`la_hukm`.
- `jami --judhur <ملفّ>`: سطرٌ لكلّ سطرٍ (كلمةٍ مشكولة): `الكلمة⇥عددُ صفوف الأدوات⇥ف|ا:الجذر …`، بلا جداول ملفّات.
- `jami --khalaya <ملفّ>`: خلايا كلّ كلمة، أو سببُ ردّها.
- `jami --tawlid <ملفّ>`: لسطرٍ `مفتاح⇥جذر⇥جذع` (الجذعُ أزواجُ حاملٍ×10+حالة، و9 مجهولة) أوّلُ ما يولّده من الأحكام، أو `نعم` بلا حكم، أو `لا` (`scripts/qiyas_ilal.py`).
- `jami --mubarhana <اسم>`: صفُّ المبرهنة في ترتيبها (`jadawil/mubarhanat.tsv` ببصمته في `Nizam/MubarhanatJadwal.lean`): رقمُها ورتبتُها ووحدتُها، ومقدّماتُها بأسمائها،
  وشاهدُها (`jadawil/shawahid_mubarhanat.tsv`). يُشغَّل من جذر المستودع.
- `jami --ilal`: أمثلةُ الإعلال بأصولها وأحكامها (`mithal⇥الجذر⇥الصورة⇥الأحكام`)، ثمّ حالاتُ الضابط المجمَّد بنتيجتها (`hala⇥الرقم⇥النتيجة`) ومجموعُها (`ihsa`).

**جدولُ الملفّ لا يُقرأ إلّا وبصمتُه بصمةُ مودَعٍ مختوم** في `Faahis/SijillMakhtum.lean` باسمه (`jadawil`)، وما غاب أو خالف سُمّي في سطر `jadwal_hal` ولم يُقرأ. وإضافةُ
جدولٍ سطرٌ واحد في `jadawil`. والمرجعان المحجوبان (QAC، MASAQ) لا يُقرآن،
ولا صفٌّ في «شواهد مبرهنات المفرد والأوزان» مصدرُه أحدُهما (`mahjub`). والمضمَّنُ ببصمةٍ (`mudammana`) إن خالفت المختومةَ خرجت الأداةُ بـ3. والعواملُ المئة
وألفاظُ الزمن والجهة من تعريفاتها في Lean بلا بصمةٍ تُقابَل، ويُعلَن ذلك في حالها.

**حدُّه:** الكلمةُ تُقرأ في الوصل (`Dal.QiraaTahsil.qiraa`)؛ والتقطيعُ مرشَّحاتٌ لا تعيين: السوابقُ مكتوبةٌ هنا (`و ف ب ك ل س أ`، `sawabiqKhalaya`) لا مقروءةٌ من الجدول، و«ال»، وما بعد البدن
تنوينٌ أو ضميرٌ متّصلٌ من جدول الأدوات. والإعلالُ في الثلاثيّ وحده، ولم يُبرهَن أنّ الاسترجاعَ يُخرج كلَّ اشتقاق.
-/

open Jisr.IstirjaIlal Jisr.IlalIdgham
open Jisr.TanahiMufrad (Khana)

abbrev Kh := Nat

def basmaMalaf (p : String) : IO (Option String) := do
  if !(← System.FilePath.pathExists p) then return none
  let o ← IO.Process.output { cmd := "sha256sum", args := #[p] }
  if o.exitCode != 0 then return none
  return (o.stdout.splitOn " ").head?

/-- مفتاحُ الجدول: جذرُ الكلمة، أو هيكلُها بلا تشكيل، أو لفظُها المشكول. -/
inductive Miftah | jidhr | haykal | lafz
deriving BEq

structure Wasf where
  milaf : String
  ism : String
  miftah : Miftah
  amud : Nat
  ardh : List Nat
  /-- أوّلُ حقلٍ لازمٌ (لجدولٍ فيه نوعان من الأسطر). -/
  naw : Option String := none

/-- **جداولُ الملفّات.** -/
def jadawil : List Wasf :=
  [⟨"luzum_mujam.tsv", "جدول اللزوم من شبكة المعاجم", .jidhr, 1, [0, 3, 4, 5], none⟩,
   ⟨"jins.tsv", "جدول الجنس — القطعة الأولى", .jidhr, 0, [1, 3], none⟩,
   ⟨"mithal.tsv", "جدول المثال — القطعة الأولى", .jidhr, 0, [1, 3], none⟩,
   ⟨"ntp_mukhassas.tsv", "شبكة NTP من المخصص", .haykal, 3, [2, 4, 5], some "zawj"⟩,
   ⟨"qisma.tsv", "جدول القسمة — القطعة الأولى (الكون والإنسان والحياة)", .haykal, 1, [2, 4, 6], none⟩,
   ⟨"tashkil_mujam.tsv", "معجم التشكيل A116 (مفكوك)", .haykal, 0, [1], none⟩,
   ⟨"shawahid_mufrad.tsv", "شواهد مبرهنات المفرد والأوزان", .lafz, 3, [1, 4, 5], none⟩]

/-- المرجعان المحجوبان: لا يُقرآن، ولا يُقرأ صفٌّ مشتقٌّ مصدرُه أحدُهما. -/
def mahjub : List String := ["quranic-corpus-morphology-0.4.txt", "MASAQ.csv"]

/-- ألفاظُ الزمن والجهة من تعريفاتها في Lean (`Aql.Azmina.asma`، `Aql.Makan.muradif` وأسماءُ الجهات): بلا بصمةٍ فيها تُقابَل بالمودَع. -/
def tarifat : List (String × String × String) :=
  let wahda : Aql.Azmina.Wahda → String | .saa => "ساعة" | .yawm => "يوم" | .usbu => "أسبوع" | .shahr => "شهر" | .sana => "سنة"
  let zaman : Aql.Azmina.Izaha → String := fun i => match Aql.Azmina.zamanOf i with | .madi => "ماضٍ" | .hal => "حال" | .mustaqbal => "مستقبل"
  let jiha : Aql.Makan.Jiha → String
    | .fawq => "فوق" | .taht => "تحت" | .yamin => "يمين" | .shimal => "شمال" | .amam => "أمام" | .khalf => "خلف"
  (Aql.Azmina.asma.map fun (n, i) => (n, "جدول الأزمنة", s!"{i.adad} {wahda i.wahda} | {zaman i}")) ++
  (Aql.Makan.jihat.map fun j => (jiha j, "جدول التجاور المكانيّ", s!"{jiha j} | نقيضُه {jiha (j.naqid)}")) ++
  (Aql.Makan.muradif.map fun (n, j) => (n, "جدول التجاور المكانيّ", s!"{jiha j} | نقيضُه {jiha (j.naqid)}"))

/-- الجداولُ المضمَّنةُ في Lean ببصمات ما وُلّدت منه. -/
def mudammana : List (String × String) :=
  [("جدول الأدوات والمبنيّات — القطعة الأولى", Jisr.Adawat.basma), ("الجدول الجامع للأوزان — القطعة الأولى", Jisr.AwzanJami.basma),
   ("جدول القواعد", Jisr.QawaidJadwal.basma)]

def basmaMakhtuma (ism : String) : Option String :=
  sijillMakhtum.findSome? fun l => match l.splitOn "\t" with
    | ["mudaa", h, _, i] => if i == ism then some h else none
    | _ => none

def haraka (c : Char) : Bool := 0x64B ≤ c.toNat && c.toNat ≤ 0x652
def haykal (s : String) : String := String.ofList (s.toList.filter fun c => !haraka c)

def nass (l : List Nat) : String := if l.isEmpty then "-" else ",".intercalate (l.map toString)
def jidhrNass (r : List Nat) : String := String.ofList (r.map fun c => Dal.hawamil.getD c '؟')

/-- تقطيعٌ مرشَّح: ما قبل البدن، والبدن، وما بعده؛ وهل يلزمه أن يكون اسمًا أو فعلًا. -/
structure Taqti where
  qabl : String
  badan : List Nat
  baad : String
  shart : Option Bool

def shamsi (c : Nat) : Bool := [18, 24, 17, 23, 15, 19, 20, 10, 21, 12, 16, 22, 14].contains c

/-- ما بعد السابقة: «ال» قمريّةً أو شمسيّة، أو لا شيء. -/
def bilAl (qabl : String) (x : List Nat) : List (String × List Nat × Bool) :=
  match x with
  | 55 :: y :: r => [(qabl ++ "ال+", y :: r, true), (qabl, x, false)]
  | a :: b :: r => if a % 4 == 3 && b % 4 != 3 && a / 4 == b / 4 && shamsi (a / 4) then [(qabl ++ "ال+", b :: r, true)] else [(qabl, x, false)]
  | _ => [(qabl, x, false)]

def sawabiqKhalaya : List (Nat × String × Option Bool) :=
  [(106, "بِ+", some false), (32, "كَ+", some false), (54, "لِ+", none), (52, "لَ+", none), (80, "سَ+", some true)]

/-- الضمائرُ المتّصلةُ من جدول الأدوات، ومعها ياءُ المتكلّم ونونُ النسوة مسمّاتين هنا (ليستا في الجدول وحدهما). -/
def damair : List (List Nat × String) :=
  ((Jisr.Adawat.jadwal.filter fun a => a.bab.startsWith "ضمير متّصل" || a.bab.startsWith "ضمير منفصل مرفوع، ومتّصل").map fun a => (a.khalaya, a.lafz)).eraseDups
    ++ [([47], "ي"), ([44], "يَ"), ([56], "نَ")]

def lahiqaTanhi (t x : List Nat) : Bool := t.length < x.length && x.drop (x.length - t.length) == t

def taqtiat (x : List Nat) : List Taqti := Id.run do
  let mut out : List Taqti := []
  let mut ruus : List (String × List Nat) := [("", x)]
  match x with
  | 112 :: y :: r => ruus := ruus ++ [("وَ+", y :: r)]
  | 100 :: y :: r => ruus := ruus ++ [("فَ+", y :: r)]
  | 0 :: y :: r => ruus := ruus ++ [("أَ+", y :: r)]
  | _ => pure ()
  for (p, y) in ruus do
    let mut bad : List (String × List Nat × Option Bool) := (bilAl p y).map fun (q, z, al) => (q, z, if al then some false else none)
    for (c, n, sh) in sawabiqKhalaya do
      match y with
      | a :: b :: r => if a == c then bad := bad ++ (bilAl (p ++ n) (b :: r)).map fun (q, z, al) => (q, z, if al then some false else sh)
      | _ => pure ()
    for (q, z, sh) in bad do
      if z.head?.any (· % 4 == 3) && q == "" && z != x then continue
      out := out ++ [⟨q, z, "", sh⟩]
      if z.length ≥ 3 && z.getLast? == some 59 && (z.dropLast.getLast?.any (· % 4 != 3)) then
        out := out ++ [⟨q, z.dropLast, "+تنوين", some false⟩]
      for (t, n) in damair do
        if z.length ≥ t.length + 2 && lahiqaTanhi t z then out := out ++ [⟨q, z.take (z.length - t.length), "+" ++ n, sh⟩]
  return out

/-- لواحقُ التوليد: لواحقُ الجدول الجامع، والضمائرُ المتّصلةُ فاعلًا. -/
def lawahiqKull : List (List Nat) :=
  (Jisr.AwzanJami.lawahiqKhalaya ++ (damair.map (·.1)).filter fun t => t.head?.any fun c => c / 4 == 18 || c / 4 == 14).eraseDups

/-- مفتاحُ الفهرس: الحالاتُ بترتيبها. -/
def miftahHalat (l : List Nat) : UInt64 := l.foldl (fun a c => a * 5 + (c % 4).toUInt64 + 1) 7

abbrev Fihris := Std.HashMap UInt64 (Array Qalib)

def fahris (aw : List (Bool × List Khana)) (t : List Nat) : Fihris :=
  aw.foldl (fun m p => (qawalib [p] t).foldl (fun m q =>
    let k := miftahHalat (raqm q.y)
    m.insert k ((m.getD k #[]).push q)) m) {}

structure Natij where
  taqti : Taqti
  fil : Bool
  usul : Nat
  d : Ishtiqaq

/-- الاشتقاقاتُ لكلّ كلمة: لاحقةً لاحقةً، فلا يُحمل في الذاكرة إلّا فهرسُ لاحقةٍ واحدة. -/
def ishtiqaqat (kalimat : Array (List Nat)) : Array (Array Natij) := Id.run do
  let aw := awzanThulathi.eraseDups
  let tq := kalimat.map fun x => (taqtiat x).toArray
  let mut out : Array (Array Natij) := kalimat.map fun _ => #[]
  for t in lawahiqKull do
    let mut qs : Array (Nat × Taqti) := #[]
    for i in [0:tq.size] do
      for q in tq[i]! do
        if q.badan.length ≥ t.length + 1 && (t.isEmpty || lahiqaTanhi t q.badan) then qs := qs.push (i, q)
    if qs.isEmpty then continue
    let f := fahris aw t
    for (i, q) in qs do
      let ms := murashshahun ((f.getD (miftahHalat q.badan) #[]).toList) t q.badan
      for (b, d) in istirjaMin ms q.badan do
        if q.shart.all (· == b) then out := out.modify i (·.push ⟨q, b, 3, d⟩)
  for i in [0:tq.size] do
    for q in tq[i]! do
      for k in [4, 5] do
        if q.badan.length ≥ k then
          for (_, w, r, t) in Jisr.TanahiMufrad.istirja [[]] (Jisr.AwzanJami.awzan k) k Jisr.AwzanJami.lawahiqKhalaya q.badan do
            let bi := (Jisr.AwzanJami.jadwal.filter fun s => s.usul == k && Jisr.AwzanJami.biakhir 3 s.wazn == Jisr.AwzanJami.biakhir 3 w).map
              fun s => (Jisr.AwzanJami.abwab.getD s.bab "").startsWith "فعل"
            for b in bi.eraseDups do
              if q.shart.all (· == b) then out := out.modify i (·.push ⟨q, b, k, ⟨w, r, t, []⟩⟩)
  return out

def sufufWazn (n : Natij) : List String :=
  (Jisr.AwzanJami.jadwal.filter fun s => s.usul == n.usul && (Jisr.AwzanJami.abwab.getD s.bab "").startsWith "فعل" == n.fil &&
    Jisr.AwzanJami.biakhir 3 s.wazn == Jisr.AwzanJami.biakhir 3 n.d.wazn).map fun s => s!"{s.raqm} {Jisr.AwzanJami.abwab.getD s.bab ""}"

def qiraaK (w : String) : Except String (List Nat) := (Dal.QiraaTahsil.qiraa w.toList false).map fun q => q.khalaya.map (·.raqm)

/-- يحمّل جدولَ ملفّ: فهرسُه بمفتاحه، أو سببُ تركه. -/
def hammil (dir : String) (w : Wasf) : IO (Except String (Std.HashMap String (Array String))) := do
  let p := dir ++ "/" ++ w.milaf
  match basmaMakhtuma w.ism with
  | none => return .error "ليس في السجلّ المختوم"
  | some b =>
    match ← basmaMalaf p with
    | none => return .error "غائب"
    | some h =>
      if h != b then return .error s!"بصمتُه {h.take 12} غيرُ المختومة"
      let mut m : Std.HashMap String (Array String) := {}
      for l in ← IO.FS.lines p do
        let f := (l.splitOn "\t").toArray
        if w.naw.all (· == f.getD 0 "") && !f.any (mahjub.contains ·) then
          let k := f.getD w.amud ""
          m := m.insert k ((m.getD k #[]).push (" | ".intercalate (w.ardh.map fun i => f.getD i "")))
      return .ok m

def iqra (dir nassK : String) : IO UInt32 := do
  for (ism, b) in mudammana do
    IO.println s!"jadwal_hal\t{ism}\t{if basmaMakhtuma ism == some b then "مختوم مضمَّن" else "بصمتُه غيرُ المختومة"}"
  for i in ["جدول العوامل المئة", "جدول الأزمنة", "جدول التجاور المكانيّ"] do IO.println s!"jadwal_hal\t{i}\tمضمَّن بلا بصمةٍ تُقابَل"
  let mut J : Array (Wasf × Std.HashMap String (Array String)) := #[]
  for w in jadawil do
    match ← hammil dir w with
    | .ok m => J := J.push (w, m); IO.println s!"jadwal_hal\t{w.ism}\tمختوم مقروء"
    | .error e => IO.println s!"jadwal_hal\t{w.ism}\tمتروك: {e}"
  let ws := (nassK.splitOn " ").filter (· != "")
  let mut ks : Array (List Nat) := #[]
  let mut es : Array (Option String) := #[]
  for w in ws do
    match qiraaK w with
    | .ok k => ks := ks.push k; es := es.push none
    | .error e => ks := ks.push []; es := es.push (some e)
  let N := ishtiqaqat ks
  let mujam := (J.find? fun j => j.1.miftah == .jidhr && j.1.amud == 1).map (·.2)
  for (w, i) in ws.zipIdx do
    let k := ks[i]!
    if let some e := es[i]! then IO.println s!"kalima\t{w}\tمردودة: {e}"; continue
    IO.println s!"kalima\t{w}\t{nass k}"
    let mut shay := false
    for a in Jisr.Adawat.sufuf k do
      shay := true
      IO.println s!"adat\t{a.raqm}\t{a.lafz}\t{Jisr.Adawat.asnaf.getD a.sinf ""}\t{a.bab}\t{a.sanad}"
    for r in Nizam.Athar.sufufKalima k do
      shay := true
      IO.println s!"amil\t{r}\t{Nizam.Athar.lafz r}"
    for s in Jisr.QawaidJadwal.sitta do
      for (h, v) in [("رفع", s.raf), ("نصب", s.nasb), ("جرّ", s.jarr)] do
        if v == k then shay := true; IO.println s!"sitta\t{s.ism}\t{h}"
    let mashhud (r : List Nat) : Bool := (mujam.map fun m => m.contains (jidhrNass r)).getD false
    let mut judhur : List String := []
    let mut zahir : List String := []
    let mut satr : Array (Bool × String) := #[]
    for n in N[i]! do
      let r := jidhrNass n.d.jidhr
      let m := mashhud n.d.jidhr
      let ah := if n.d.sijill.isEmpty then "-" else "، ".intercalate n.d.sijill
      let s := s!"taqti\t{n.taqti.qabl}\t{nass n.taqti.badan}\t{n.taqti.baad}\t{if n.fil then "فعل" else "اسم"}\t{r}\t{nass n.d.lahiqa}\t{ah}\t{"؛ ".intercalate (sufufWazn n)}\t{if m then "مشهود" else "غير مشهود"}"
      if !zahir.contains s then
        zahir := s :: zahir
        satr := satr.push (m, s)
      if !judhur.contains r then judhur := judhur ++ [r]
    for (m, s) in satr do if m then IO.println s
    for (m, s) in satr do if !m then IO.println s
    if !satr.isEmpty then shay := true
    let h := haykal w
    for (j, m) in J do
      let mf := match j.miftah with
        | .jidhr => judhur
        | .haykal => h :: (if h.startsWith "ال" then [String.ofList (h.toList.drop 2)] else [])
        | .lafz => [w]
      for f in mf do
        if let some rs := m[f]? then
          shay := true
          IO.println s!"jadwal\t{j.ism}\t{f}\t{rs.size}\t{" ¦ ".intercalate (rs.toList.take 3)}"
    let asl (x : String) := let y := haykal x; if y.startsWith "ال" then String.ofList (y.toList.drop 2) else y
    for (n, j, v) in tarifat do
      if asl n == asl w then shay := true; IO.println s!"jadwal\t{j}\t{n}\t1\t{v}"
    if !shay then IO.println "la_hukm\tلا صفَّ للكلمة في جدولٍ مقروء، ولا اشتقاقَ لها في الجدول الجامع"
  return 0

/-- أيولّد الجدولُ الجامع والأحكامُ جذعًا من جذره؟ الحالةُ 9 مجهولةٌ في المرجع (همزةُ الوصل)، وحالةُ الآخر مرسَلة. -/
def yuwallid (aw : List (Bool × List Khana)) (r x : List Nat) : Option (List String) := Id.run do
  let n := x.length
  let sawa (y : Kalima) : Bool := y.length == n && (y.zip x).zipIdx.all fun ((k, c), i) => k.c == c / 10 && (i + 1 == n || c % 10 == 9 || k.h == c % 10)
  for t in lawahiqKull do
    if t.length < n && ((t.zip (x.drop (n - t.length))).zipIdx.all fun ((a, c), i) => a / 4 == c / 10 && (i + 1 == t.length || a % 4 == c % 10)) then
      for (b, w) in aw do
        if w.length + t.length ≤ n + 3 && n ≤ w.length + t.length + 2 then
          for (y, s) in tahwil b r (asl w r t) do
            if sawa y then return some s
  return none

def mubarhana (ism : String) : IO UInt32 := do
  let p := "jadawil/mubarhanat.tsv"
  if (← basmaMalaf p) != some Nizam.TartibMubarhanat.basma then
    IO.eprintln "jadawil/mubarhanat.tsv غائبٌ أو بصمتُه غيرُ بصمة الجدول المبرهَن"; return 3
  let L := ((← IO.FS.lines p).toList.drop 1).toArray.map fun l => (l.splitOn "\t").toArray
  let some r := L.find? fun f => f.getD 2 "" == ism | IO.println "la_hukm\tلا مبرهنةَ عامّةً بهذا الاسم في الجدول"; return 0
  IO.println s!"mubarhana\t{r.getD 0 ""}\tالرتبة {r.getD 1 ""}\t{r.getD 3 ""}\tفروض {r.getD 4 ""}"
  for m in (r.getD 5 "").splitOn "," do
    if let some i := m.toNat? then
      let q := L.getD i #[]
      IO.println s!"muqaddima\t{i}\tالرتبة {q.getD 1 ""}\t{q.getD 2 ""}"
  for l in ← IO.FS.lines "jadawil/shawahid_mubarhanat.tsv" do
    if let [n, naw, bi, ib] := l.splitOn "\t" then if n == ism then
      -- «فارغة» برهانُها أنّ فروضَها لا تجتمع، فليست شاهدًا
      IO.println s!"{if naw == "فارغة" || naw == "بلا شاهد" then "la_shahid" else "shahid"}\t{naw}\t{bi}\t{ib}"
  return 0

def main (args : List String) : IO UInt32 := do
  if let some x := mudammana.find? fun x => basmaMakhtuma x.1 != some x.2 then
    IO.eprintln s!"{x.1}: بصمةُ المضمَّن غيرُ المختومة"; return 3
  match args with
  | ["--judhur", p] =>
    let ws ← IO.FS.lines p
    let ks := ws.map fun w => match qiraaK w with | .ok k => k | .error _ => []
    let N := ishtiqaqat ks
    for i in [0:ws.size] do
      let v := (N[i]!.toList.map fun n => (if n.fil then "ف:" else "ا:") ++ jidhrNass n.d.jidhr).eraseDups
      IO.println s!"{ws[i]!}\t{(Jisr.Adawat.sufuf ks[i]!).length}\t{" ".intercalate v}"
    return 0
  | ["--khalaya", p] =>
    for w in ← IO.FS.lines p do
      match qiraaK w with
      | .ok k => IO.println s!"{w}\t{nass k}"
      | .error e => IO.println s!"{w}\tمردودة: {e}"
    return 0
  | ["--tawlid", p] =>
    let aw := awzanThulathi.eraseDups
    let arqam (s : String) : List Nat := (s.splitOn ",").filterMap (·.toNat?)
    for l in ← IO.FS.lines p do
      if let [m, r, x] := l.splitOn "\t" then
        IO.println s!"{m}\t{match yuwallid aw (arqam r) (arqam x) with | some s => if s.isEmpty then "نعم" else "، ".intercalate s | none => "لا"}"
    return 0
  | ["--mubarhana", n] => mubarhana n
  | ["--ilal"] =>
    for (f, w, j, l, _) in Jisr.IlalIdgham.amthila do
      for (x, a) in Jisr.IlalIdgham.suwar f w j l do
        IO.println s!"mithal\t{jidhrNass j}\t{nass x}\t{"، ".intercalate a}"
    let n : Jisr.IlalIdgham.Dabit.Natija → String
      | .sawab => "صواب" | .naqs => "نقص" | .ziyada => "زيادة" | .tajawuz => "تجاوز" | .khata => "خطأ"
    for x in Jisr.IlalIdgham.Dabit.natayij do IO.println s!"hala\t{x.1}\t{n x.2.2.2}"
    IO.println s!"ihsa\t{" ".intercalate ((Jisr.IlalIdgham.Dabit.ihsa Jisr.IlalIdgham.Dabit.natayij).map toString)}"
    return 0
  | [dir, n] => if dir.startsWith "--" then do IO.eprintln "وسيطٌ مجهول"; return 2 else iqra dir n
  | _ => IO.eprintln "الاستعمال: jami <MUDAA_DIR> <نصّ مشكول> | jami --judhur <ملفّ> | jami --khalaya <ملفّ> | jami --tawlid <ملفّ> | jami --mubarhana <اسم> | jami --ilal"; return 2
