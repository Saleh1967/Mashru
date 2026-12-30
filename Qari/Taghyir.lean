import Std.Data.HashMap
import Nizam.AtharTaghyir
import Nizam.TaghyirBurhan
import Nizam.IdaaShawahid
import Nizam.IdaaDabit

/-!
# أداةُ التغيير المعرفيّ (`taghyir`)

تشغّل دوالَّ `Nizam/TaghyirMarifi.lean` و`Nizam/TaghyirBurhan.lean` و`Nizam/AtharTaghyir.lean` و`Nizam/IdaaTaghyir.lean` نفسَها:
- `taghyir --qaida <ملفّ>…`: قاعدةٌ وأصولٌ وأعمالٌ في ملفٍّ واحد (وإن كثرت الملفّاتُ فكلٌّ وحده بعد سطر `milaf`)، سطرٌ لكلّ شيءٍ مجدولٌ: `asl⇥قول`، `qanun⇥اسم⇥نتيجة⇥مقدّمة⇥…`، `waqia⇥اسم⇥قول⇥…` إيداعٌ باسم،
  و`sahb⇥اسم` سحبُ ذلك الإيداع باسمه، و`tarh⇥عنوان⇥قول⇥…` سحبُ أقوالٍ من كلّ إيداعٍ ومن الأصول؛ وما أوّلُه `#` والسطرُ الفارغ يُتجاوزان. والأعمالُ تُقرأ بترتيبها على سجلٍّ بأسمائه
  (`TaghyirMarifi.daftar`). فلكلّ واقعةٍ سطرُ عددٍ ثمّ أسطرُ تغييرها (`taghyirL`) بشهادةٍ يقبلها الفاحص (`shahada`، والسلسلةُ تُحسب مرّةً لكلّ واقعة)، ولكلّ سحبٍ ما يسقط به (`saqitIsm`، `saqitL`).
  والاسمُ لا يُودَع به ثانيةً حتى يُسحب، ولا يُسحب ما لم يُودَع: يُردّان بأسمائهما.
  والثنائيُّ واقعةً (`TaghyirBurhan.waqia`): `wadaa⇥ثنائيّ⇥قول⇥…` ما تودِعه جملتُه (وهو مقبول)، و`thunai⇥اسم⇥ثنائيّ` يُقرأ: فسطرُه حكمُه (maqbul أو naqis أو mardud) وعددُ ما زاد.
  **والنصُّ واقعةً، بلا سطرٍ يُكتب لما يودِعه:** `nass⇥اسم⇥جملة` يحسبه من محارفها `IdaaNass.idaa`، فسطرُه حكمُها وعددُ ما زاد، وأقوالُه خواصُّ واقعتها (`IdaaTaghyir.khawass`) مكتوبةً
  `اسم: زمن: علاقة` (`kitabatQawl`)، يُكتب بها ما في القوانين والأصول؛ و`nassthunai⇥اسم⇥ثنائيّ` النصُّ ببتّات بايتاته في UTF-8 (`IdaaTaghyir.nassMin`)، وما ليس نصًّا لا يودِع شيئًا.
- `taghyir --nass <ملفّ>`: جملةٌ مشكولةٌ في كلّ سطر، اسمُها مصدرُها (اسمُ الملفّ) ورقمُها فيه: حكمُها، وما تغيّره (`taghyirL` على ما تودِعه `IdaaTaghyir.usulHukm`، بلا أصولٍ ولا قوانين)، وفي سطر `?`
  ما يُظنّ في لفظها وليس فيه، والشاهدُ الذي يحتاجه (تعيينُ البنّاء، `mawquf`).
- `taghyir --jadwal <mubarhanat.tsv>`: أثرُ سحب برهان كلّ مبرهنةٍ في جدول المبرهنات، وأثرُ سحب براهين كلّ وحدة (`saqitun`)؛ وبـ`--adad` عددُ الساقط لكلّ رقم؛ وبـ`--ism <اسم>`
  أسماءُ ما يسقط بسحبها.
والمدخلُ المعيب يُردّ بخروج 2 بلا مخرج، وأوّلُ سطر الخطأ سببُه.
-/

open Qaida Nizam Nizam.TaghyirMarifi Nizam.TaghyirBurhan Nizam.AtharTaghyir Nizam.MarifaMahsuba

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
  | nass (ism : String) (t : Option (List Char))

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
      | ["nass", ism, t] => m.audi ism (.nass ism (some t.toList))
      | ["nassthunai", ism, t] => (qiraThunai t).bind fun bs => m.audi ism (.nass ism (Nizam.IdaaTaghyir.nassMin bs))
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

/-! ### ما أودعته جملةٌ مكتوبًا، بألفاظ المواصفة (`tahaqquq/dawabit/wadaa/wasf.md`) -/

def kitabatShakhs : IdaaNass.Shakhs → String
  | .mutakallim => "متكلم" | .mukhatab => "مخاطب" | .ghaib => "غائب"

def kitabatDhikr : IdaaNass.Dhikr → String
  | .kalima k => s!"k{k}" | .mudaf k x => s!"k{k}+k{x}" | .mudafDamir k s => s!"k{k}+{kitabatShakhs s}" | .damir s => kitabatShakhs s

/-- حرفُ الجرّ برقم صفّه في جدول العوامل. -/
def kitabatHarf (r : Nat) : String :=
  match r with
  | 35 => "من" | 36 => "إلى" | 37 => "عن" | 38 => "على" | 39 => "في" | 40 => "ب" | 41 => "ل" | 42 => "ك" | _ => s!"الصفّ {r}"

def kitabatAlaqa : IdaaNass.Alaqa → String
  | .hadath k => s!"حدث k{k}" | .minhu d => s!"منه {kitabatDhikr d}" | .naibuhu d => s!"نائبه {kitabatDhikr d}"
  | .mansubuhu d => s!"منصوبه {kitabatDhikr d}" | .alayhi s => s!"عليه {kitabatShakhs s}" | .biharf r d => s!"بحرف {kitabatHarf r} {kitabatDhikr d}"
  | .huwaHuwa m k => s!"هو_هو {kitabatDhikr m} {kitabatDhikr k}" | .kain r m j => s!"كائن {kitabatHarf r} {kitabatDhikr m} {kitabatDhikr j}"

def kitabatZaman : IdaaNass.Zaman → String
  | .mada => "مضى" | .halAwMustaqbal => "حال_أو_مستقبل" | .mustaqbal => "مستقبل" | .laDhikr => "لا_ذكر"

def kitabatKhassa : IdaaTaghyir.Khassa → String
  | .thabit z a => s!"{kitabatZaman z}: {kitabatAlaqa a}"
  | .nafy z l => s!"{kitabatZaman z}: ليس معًا ({String.intercalate "، " (l.map kitabatAlaqa)})"

/-- القولُ باسم جملته. وبعد آخر فاصلين «: » زمنٌ من أربعةٍ ثمّ علاقاتٌ لا «: » فيها، فلا تلتبس خاصّتان ولا اسمان. -/
def kitabatQawl (ism : String) (k : IdaaTaghyir.Khassa) : String := s!"{ism}: {kitabatKhassa k}"

def kitabatHukmNass : IdaaNass.Hukm → String
  | .yudi q z _ => s!"يودِع\t{match q with | .muthbat => "مثبت" | .manfi => "منفي"}\t{kitabatZaman z}"
  | .laYudi s => "لا_يودِع\t" ++ match s with
    | .amr => "أمر" | .nahy => "نهي" | .istifham => "استفهام" | .tanbih => "تنبيه" | .taliq => "تعليق" | .mardud => "مردود"
  | .laHukm => "لا_حكم"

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
    | .nass ism t =>
      let h := (t.map IdaaNass.idaa).getD .laHukm
      let w := (IdaaTaghyir.khawass h).map (kitabatQawl ism)
      if let some p ← tashghilWaqia q (usulS s) s!"nass\t{ism}\t{if t.isSome then kitabatHukmNass h else "ليس_نصًّا"}" w then
        return ← khata s!"شهادةٌ ردّها الفاحص: {p}"
      s := s ++ [(some ism, w)]
    | .sahb ism =>
      kitabatSaqit s!"sahb\t{ism}" (saqitIsm q s (some ism)).eraseDups
      s := raddS s (some ism)
    | .tarh ism w =>
      kitabatSaqit s!"tarh\t{ism}" (saqitL q (usulS s) w).eraseDups
      s := tarhS s w
  return 0

/-! ## النصُّ جملًا بأسمائها -/

/-- أشخاصُ الضمائر في الذكر والعلاقة. -/
def dhikrShakhs : IdaaNass.Dhikr → List IdaaNass.Shakhs
  | .mudafDamir _ s | .damir s => [s]
  | _ => []

def alaqaShakhs : IdaaNass.Alaqa → List IdaaNass.Shakhs
  | .hadath _ => [] | .alayhi s => [s]
  | .minhu d | .naibuhu d | .mansubuhu d | .biharf _ d => dhikrShakhs d
  | .huwaHuwa a b | .kain _ a b => dhikrShakhs a ++ dhikrShakhs b

/-- **ما يُظنّ في اللفظ وليس فيه**، ومعه الشاهدُ الذي يحتاجه (تعيينُ البنّاء): أنّ المنصوبَ وقع عليه الفعل، ومن الضمير، وأيُّ علاقات المنفيّ انتفى. -/
def mawquf : IdaaNass.Hukm → List (String × String)
  | .yudi q _ l =>
    (l.filterMap fun a => match q, a with
      | .muthbat, .mansubuhu d => some (s!"وقع الفعلُ على {kitabatDhikr d}", "شاهدُ سياق")
      | _, _ => none) ++
    ((l.flatMap alaqaShakhs).eraseDups.map fun s => (s!"من ال{kitabatShakhs s}", "شاهدُ تعيين")) ++
    if q = .manfi && 1 < l.length then [("أيُّ علاقاتها انتفى", "شاهدُ تفصيل")] else []
  | _ => []

/-- كلُّ جملةٍ بحكمها، وما تغيّره وحدها (وتغييرُ النصّ مجموعُها: `IdaaTaghyir.taghyir_nass`)، وما بقي موقوفًا. والحكمُ يُحسب مرّةً لكلّ جملة. -/
def tashghilNass (masdar : String) (js : List (List Char)) : IO UInt32 := do
  let q : Qaida (IdaaTaghyir.Q String String) := ⟨"nass", []⟩
  let ahkam := js.map IdaaNass.idaa
  let c (p : IdaaNass.Hukm → Bool) := (ahkam.filter p).length
  IO.println s!"masdar\t{masdar}\tjumal\t{js.length}\tyudi\t{c fun | .yudi _ _ _ => true | _ => false}\tla_yudi\t{c fun | .laYudi _ => true | _ => false}\tla_hukm\t{c (· == .laHukm)}"
  for (m, i) in ahkam.zipIdx do
    let D := (taghyirL q [] (IdaaTaghyir.usulHukm ⟨masdar, i + 1⟩ m)).eraseDups
    IO.println s!"jumla\t{i + 1}\t{kitabatHukmNass m}\t{D.length}"
    for p in D do
      match p with
      | .lahu .aradi (.inl _) (.inl k) => IO.println s!"+\t{kitabatKhassa k}"
      | _ => return ← khata "تغييرٌ ليس خاصّةً عرضيّةً لواقعة جملة"
    for (x, sh) in mawquf m do IO.println s!"?\t{x}\t{sh}"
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

def istimal : String := "الاستعمال taghyir --qaida <ملفّ>… | --nass <ملفّ> | --jadwal <mubarhanat.tsv> [--adad | --ism <اسم>]"

def asatirOf (path : String) : IO (Except String (List String)) := do
  try return .ok ((← IO.FS.readFile path).splitOn "\n")
  catch _ => return .error s!"ملفٌّ لا يُقرأ: {path}"

def main (args : List String) : IO UInt32 := do
  match args with
  | "--qaida" :: path :: rest =>
    let mut ms : List (String × Milaf) := []
    for p in path :: rest do
      match ← asatirOf p with
      | .error e => return ← khata e
      | .ok A => match qiraMilaf A with
        | .error e => return ← khata (if rest.isEmpty then e else s!"{e} في {p}")
        | .ok m => ms := ms ++ [(p, m)]
    for (p, m) in ms do
      if !rest.isEmpty then IO.println s!"milaf\t{p}"
      let r ← tashghilQaida m
      if r != 0 then return r
    return 0
  | ["--nass", path] =>
    match ← asatirOf path with
    | .error e => khata e
    | .ok A => tashghilNass ((System.FilePath.mk path).fileName.getD path) ((A.filter fun s => !(s.isEmpty || s.startsWith "#")).map String.toList)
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
