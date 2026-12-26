import Nizam.JabrTadriji
import Nizam.Jami

/-!
# أداةُ الجبر التدريجيّ (`jabr`)

تطبع ترخيصَ سلّم SLGE في `Nizam/JabrTadriji.lean` على كلّ طبقة، ليقابله `tahaqquq/test_jabr.py` بتوقّعاتٍ يدويّة.

- `jabr --khalaya <كلمة>...`: كلُّ كلمةٍ خلاياها أعدادًا عشريّةً مفصولةً بفاصلة (أربعةُ أضعاف الحامل والحالة). لكلّ كلمةٍ سطر:
  `kalima⇥i⇥الخلايا⇥مقاطعُها⇥ترخيصُ الخانات⇥ترخيصُ المقاطع⇥ترخيصُ الكلمة`؛ وإن لم يقطّعها `Dal.qatta`:
  `kalima⇥i⇥الخلايا⇥laTaqti`. ثمّ سطرُ الجملة `jumla⇥ترخيصُها`؛ وإن فيها كلمةٌ بلا تقطيعٍ فلا تُبنى وحدةً، وسطرُها
  `jumla⇥لا حكم⇥kalimaBilaTaqti`.
- `jabr --lasq <L> <a> <b> <حد>...`: لصقُ الشاهد ‎[a، b)‎ بحدود الطبقة (والصفرُ وL حدّان أبدًا): `lasq⇥يسارُه⇥يمينُه`؛
  ولا يُقبل إلّا a ≤ b ≤ L، وهو فرضُ مبرهنات اللصق.
- `jabr --jami <ملفّ>`: لكلّ سطرٍ «مفتاح⇥جملة مشكولة» السلسلةُ الجامعة (`Nizam/Jami.lean`): قراءةُ القارئ على التحصيل، وخلايا الكلمات،
  وسلسلةُ الوصل موسومةً بأصولها (`Dal.JumlaMawdi.rakkibT`: خليّةُ الكلمة i في موضعها j، أو حدٌّ، أو همزةُ وصل، أو تحريكُ التقاء)، وموضعُها من
  الثلاثة والثمانين (`Dal.Thulathiyya.mawdiOf`) وحكمُها وقفًا (`F83`)، وإطاراتُ ل1 بأدوارها وحكمُ الجملة بصفّ الستّة (`hukmNass`)، وحكمُ
  التفسير بالعوامل (`Nizam.Rabt.hukmTafsir`). الأسطر: `مفتاح⇥KALIMAT⇥…`، `مفتاح⇥SILSILA⇥…`، `مفتاح⇥MAWDI⇥c⇥F83`، `مفتاح⇥ITARAT⇥…⇥hukmNass`،
  `مفتاح⇥TAFSIR⇥…`؛ أو `مفتاح⇥RAFD⇥السبب` إن ردّ القارئُ كلمة.
- الاستعمالُ الخاطئ (وسيطٌ ليس عددًا، أو شاهدٌ خارج الطبقة، أو ملفٌّ غائب) يخرج 2 بلا سطرٍ في المخرج: تُقرأ الوسائطُ كلُّها قبل أيّ طباعة.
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

def main (args : List String) : IO UInt32 := do
  match args with
  | ["--jami", path] =>
    if ← System.FilePath.pathExists path then jamiMilaf path
    else
      IO.eprintln s!"الملفُّ غائب: {path}"
      return 2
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
  | _ =>
    IO.eprintln "الاستعمال: jabr --khalaya <كلمة>... | jabr --lasq <L> <a> <b> <حد>... | jabr --jami <ملفّ>"
    return 2
