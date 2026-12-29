import Std.Data.HashMap
import Nizam.AtharTaghyir
import Nizam.TaghyirBurhan

/-!
# أداةُ التغيير المعرفيّ (`taghyir`)

تشغّل دوالَّ `Nizam/TaghyirMarifi.lean` و`Nizam/TaghyirBurhan.lean` و`Nizam/AtharTaghyir.lean` نفسَها:
- `taghyir --qaida <ملفّ>`: قاعدةٌ وأصولٌ وأعمالٌ في ملفٍّ واحد، سطرٌ لكلّ شيءٍ مجدولٌ: `asl⇥قول`، `qanun⇥اسم⇥نتيجة⇥مقدّمة⇥…`، `waqia⇥اسم⇥قول⇥…` إيداعٌ باسم،
  و`sahb⇥اسم` سحبُ ذلك الإيداع باسمه، و`tarh⇥عنوان⇥قول⇥…` سحبُ أقوالٍ من كلّ إيداعٍ ومن الأصول؛ وما أوّلُه `#` والسطرُ الفارغ يُتجاوزان. والأعمالُ تُقرأ بترتيبها على سجلٍّ بأسمائه
  (`TaghyirMarifi.daftar`). فلكلّ واقعةٍ سطرُ عددٍ ثمّ أسطرُ تغييرها (`taghyirL`) بشهادةٍ يقبلها الفاحص (`shahada`، والسلسلةُ تُحسب مرّةً لكلّ واقعة)، ولكلّ سحبٍ ما يسقط به (`saqitIsm`، `saqitL`).
  والاسمُ لا يُودَع به ثانيةً حتى يُسحب، ولا يُسحب ما لم يُودَع: يُردّان بأسمائهما.
  والثنائيُّ واقعةً (`TaghyirBurhan.waqia`): `wadaa⇥ثنائيّ⇥قول⇥…` ما تودِعه جملتُه (وهو مقبول)، و`thunai⇥اسم⇥ثنائيّ` يُقرأ: فسطرُه حكمُه (maqbul أو naqis أو mardud) وعددُ ما زاد.
- `taghyir --jadwal <mubarhanat.tsv>`: أثرُ سحب برهان كلّ مبرهنةٍ في جدول المبرهنات، وأثرُ سحب براهين كلّ وحدة (`saqitun`)؛ وبـ`--adad` عددُ الساقط لكلّ رقم؛ وبـ`--ism <اسم>`
  أسماءُ ما يسقط بسحبها.
والمدخلُ المعيب يُردّ بخروج 2 بلا مخرج، وأوّلُ سطر الخطأ سببُه.
-/

open Qaida Nizam.TaghyirMarifi Nizam.TaghyirBurhan Nizam.AtharTaghyir Nizam.MarifaMahsuba

/-- خطأٌ باسمه. -/
def khata (s : String) : IO UInt32 := do
  IO.eprintln s!"taghyir: {s}"
  return 2

/-! ## القاعدةُ في ملفّ -/

inductive Hadath where
  | waqia (ism : String) (w : List String)
  | sahb (ism : String)
  | tarh (ism : String) (w : List String)
  | thunai (ism : String) (bs : List Bool)

structure Milaf where
  usul : List String := []
  qawanin : List (Qanun String) := []
  wadaa : List (List Bool × List String) := []
  ahdath : List Hadath := []
  mudaa : List String := []

/-- إيداعٌ باسم: يُردّ إن كان الاسمُ مودَعًا لم يُسحب. -/
def Milaf.audi (m : Milaf) (ism : String) (h : Hadath) : Except String Milaf :=
  if m.mudaa.contains ism then .error "اسمٌ مودَعٌ لم يُسحب" else .ok { m with ahdath := m.ahdath ++ [h], mudaa := ism :: m.mudaa }

def qiraThunai (s : String) : Except String (List Bool) :=
  if s.toList.all fun c => c == '0' || c == '1' then .ok (s.toList.map (· == '1')) else .error "ليس ثنائيًّا"

/-- سطرٌ واحد: يُزاد على ما قُرئ، أو سببُ ردّه. -/
def qiraSatr (m : Milaf) (s : String) : Except String Milaf :=
  if s.isEmpty || s.startsWith "#" then .ok m
  else
    let f := s.splitOn "\t"
    if f.any String.isEmpty then .error "حقلٌ فارغ"
    else match f with
      | ["asl", p] => .ok { m with usul := m.usul ++ [p] }
      | "qanun" :: ism :: natija :: muq => .ok { m with qawanin := m.qawanin ++ [⟨ism, muq, natija⟩] }
      | "waqia" :: ism :: w => if w.isEmpty then .error "واقعةٌ بلا قول" else m.audi ism (.waqia ism w)
      | ["sahb", ism] =>
        if m.mudaa.contains ism then .ok { m with ahdath := m.ahdath ++ [.sahb ism], mudaa := m.mudaa.filter (· != ism) }
        else .error "سحبُ اسمٍ غيرِ مودَع"
      | "tarh" :: ism :: w => if w.isEmpty then .error "طرحٌ بلا قول" else .ok { m with ahdath := m.ahdath ++ [.tarh ism w] }
      | ["thunai", ism, t] => (qiraThunai t).bind fun bs => m.audi ism (.thunai ism bs)
      | "wadaa" :: t :: p :: w => (qiraThunai t).bind fun bs =>
        match fassir bs with
        | .maqbul _ => if m.wadaa.any (·.1 == bs) then .error "وضعٌ مكرَّر" else .ok { m with wadaa := m.wadaa ++ [(bs, p :: w)] }
        | _ => .error "وضعٌ لثنائيٍّ غيرِ مقبول"
      | _ => .error "سطرٌ لا يُعرف"

def qiraMilaf (asatir : List String) : Except String Milaf :=
  (asatir.zipIdx).foldlM (fun m (s, i) => (qiraSatr m s).mapError fun e => s!"{e} (سطر {i + 1})") {}

/-- الشهادةُ مكتوبة: كلُّ قانونٍ باسمه ومقدّماتِه، والشاهدُ والأصلُ بلفظهما. -/
def kitabatShahada (q : Qaida String) (ks : List (Khatwa String)) : String :=
  String.intercalate "؛ " (ks.map fun
    | .asl x => x
    | .qanun i => match q.qawanin[i]? with
      | none => "؟"
      | some r => s!"{r.natija} ⟸ {r.ism}({String.intercalate "، " r.muqaddimat})")

/-- ما تودِعه الجملةُ بكتابتها في الملفّ؛ وما لا سطرَ له لا يودِع شيئًا. -/
def wadaaMin (m : Milaf) (S : Jumla) : List String := ((m.wadaa.find? (·.1 == katabaJ S)).map (·.2)).getD []

def hukmIsm (bs : List Bool) : String :=
  match fassir bs with
  | .maqbul _ => "maqbul"
  | .naqis _ => "naqis"
  | .mardud _ _ => "mardud"

/-- الواقعةُ: سطرُها وعددُ ما زادت، ثمّ كلُّ زيادةٍ بشهادتها بعد أن يقبلها الفاحص. -/
def tashghilWaqia (q : Qaida String) (l : List String) (ras : String) (w : List String) : IO (Option String) := do
  let D := (taghyirL q l w).eraseDups
  let ks := (hisab q (l ++ w)).2
  IO.println s!"{ras}\t{D.length}"
  for p in D do
    let c := shahadaMin q (l ++ w) ks p
    if maqbul q (fun x => decide (x ∈ l ++ w)) ⟨p, c⟩ then IO.println s!"+\t{p}\t{kitabatShahada q c}"
    else return some p
  return none

/-- ما سقط: سطرُ عدده ثمّ أسماؤه. -/
def kitabatSaqit (ras : String) (D : List String) : IO Unit := do
  IO.println s!"{ras}\t{D.length}"
  for p in D do IO.println s!"-\t{p}"

/-- الأعمالُ بترتيبها على السجلّ: الأصولُ فيه إيداعٌ بلا اسم. -/
def tashghilQaida (m : Milaf) : IO UInt32 := do
  let q : Qaida String := ⟨"milaf", m.qawanin⟩
  let mut s : List (Option String × List String) := [(none, m.usul)]
  IO.println s!"usul\t{m.usul.length}\tqawanin\t{m.qawanin.length}\thal\t{(hisab q m.usul).1.eraseDups.length}"
  for h in m.ahdath do
    match h with
    | .waqia ism w =>
      if let some p ← tashghilWaqia q (usulS s) s!"waqia\t{ism}" w then return ← khata s!"شهادةٌ ردّها الفاحص: {p}"
      s := s ++ [(some ism, w)]
    | .thunai ism bs =>
      let w := Nizam.TaghyirBurhan.waqia (wadaaMin m) bs
      if let some p ← tashghilWaqia q (usulS s) s!"thunai\t{ism}\t{hukmIsm bs}" w then return ← khata s!"شهادةٌ ردّها الفاحص: {p}"
      s := s ++ [(some ism, w)]
    | .sahb ism =>
      kitabatSaqit s!"sahb\t{ism}" (saqitIsm q s (some ism)).eraseDups
      s := raddS s (some ism)
    | .tarh ism w =>
      kitabatSaqit s!"tarh\t{ism}" (saqitL q (usulS s) w).eraseDups
      s := tarhS s w
  return 0

/-! ## جدولُ المبرهنات -/

def ras : String := "raqm\trutba\tism\twahda\tfurud\tmuqaddimat"

structure SaffM where
  ism : String
  wahda : String
  muq : List Nat

/-- صفٌّ من الجدول برقمه، ومقدّماتُه كلُّها قبله. -/
def qiraSaff (i : Nat) (s : String) : Except String SaffM :=
  match s.splitOn "\t" with
  | [raqm, _, ism, wahda, _, muq] =>
    if raqm.toNat? != some i then .error s!"رقمُ الصفّ ليس موضعَه (سطر {i + 2})"
    else match (if muq == "-" then some [] else (muq.splitOn ",").mapM String.toNat?) with
      | none => .error s!"مقدّمةٌ ليست رقمًا (سطر {i + 2})"
      | some l => if l.all (· < i) then .ok ⟨ism, wahda, l⟩ else .error s!"مقدّمةٌ ليست قبل صفّها (سطر {i + 2})"
  | _ => .error s!"حقولُ الصفّ ليست ستّة (سطر {i + 2})"

def qiraJadwal (asatir : List String) : Except String (Array SaffM) :=
  match asatir with
  | [] => .error "جدولٌ فارغ"
  | r :: rest =>
    if r != ras then .error "رأسُ الجدول غيرُ المعروف"
    else (rest.filter (!·.isEmpty)).zipIdx.foldlM (fun a (s, i) => (qiraSaff i s).map a.push) #[]

/-- عددُ الساقط بسحب براهينَ بأرقامها. -/
def adadSaqit (J : Jadwal) (s : Nat → Bool) : Nat := (masha s J).foldl (fun n b => if b then n else n + 1) 0

def talkhis (T : Array SaffM) (J : Jadwal) (awwal : Nat) : IO Unit := do
  let n := T.size
  let adad := (Array.range n).map fun t => adadSaqit J (· == t)
  let fi (a b : Nat) := adad.foldl (fun k x => if a ≤ x && x ≤ b then k + 1 else k) 0
  IO.println s!"mubarhanat\t{n}\tsilat\t{J.foldl (fun k r => k + r.length) 0}\tbila_sahb\t{adadSaqit J fun _ => false}"
  IO.println s!"wahdaha\t{fi 1 1}\t2-10\t{fi 2 10}\t11-100\t{fi 11 100}\t101+\t{fi 101 n}"
  let martab := (adad.zipIdx).qsort fun a b => a.1 > b.1 || (a.1 == b.1 && a.2 < b.2)
  for (k, t) in martab.toList.take awwal do
    IO.println s!"mubarhana\t{k}\t{(T.getD t ⟨"", "", []⟩).ism}"
  let wahadat := (T.foldl (fun (m : Std.HashMap String Nat) r => m.insert r.wahda (m.getD r.wahda 0 + 1)) {}).toArray
  let athar := wahadat.map fun (w, k) => (adadSaqit J (fun t => (T.getD t ⟨"", "", []⟩).wahda == w) - k, w, k)
  let martabW := athar.qsort fun a b => a.1 > b.1 || (a.1 == b.1 && a.2.1 < b.2.1)
  IO.println s!"wahadat\t{wahadat.size}\tla_tahmil\t{athar.foldl (fun k a => if a.1 == 0 then k + 1 else k) 0}"
  for (k, w, own) in martabW.toList.take awwal do
    IO.println s!"wahda\t{k}\t{w}\t{own}"

def istimal : String := "الاستعمال taghyir --qaida <ملفّ> | --jadwal <mubarhanat.tsv> [--adad | --ism <اسم>]"

def asatirOf (path : String) : IO (Except String (List String)) := do
  try return .ok ((← IO.FS.readFile path).splitOn "\n")
  catch _ => return .error s!"ملفٌّ لا يُقرأ: {path}"

def main (args : List String) : IO UInt32 := do
  match args with
  | ["--qaida", path] =>
    match ← asatirOf path with
    | .error e => khata e
    | .ok A => match qiraMilaf A with
      | .error e => khata e
      | .ok m => tashghilQaida m
  | "--jadwal" :: path :: rest =>
    match ← asatirOf path with
    | .error e => khata e
    | .ok A => match qiraJadwal A with
      | .error e => khata e
      | .ok T =>
        let J : Jadwal := (T.map (·.muq)).toList
        match rest with
        | [] => talkhis T J 12; return 0
        | ["--adad"] =>
          for t in List.range T.size do IO.println s!"{t}\t{adadSaqit J (· == t)}"
          return 0
        | ["--ism", ism] =>
          match T.findIdx? (·.ism == ism) with
          | none => khata s!"لا مبرهنةَ بهذا الاسم: {ism}"
          | some t =>
            for i in saqitun (· == t) J do IO.println (T.getD i ⟨"", "", []⟩).ism
            return 0
        | _ => khata istimal
  | _ => khata istimal
