import Nizam.MarifaMahsuba

/-!
# أداةُ المعرفة المحسوبة (`marifa`)

تشغّل دوالَّ `Nizam/MarifaMahsuba.lean` نفسَها على مدخلات، ولا تعيد كتابةَ حكم. الثنائيُّ سلسلةٌ من 0 و1 (و«-» للفارغ)، وكلُّ سبع خاناتٍ رمز:
خليّةٌ (‎4 × الحامل + الحالة‎، 0–115) أو حدُّ كلمة (116). الأوامر، وكلُّ سطرٍ حقولٌ مفصولةٌ بـ⇥:
- `fassir <ثنائيّ>...` — `الثنائيّ⇥maqbul⇥رموزُه⇥حروفُه`، أو `الثنائيّ⇥naqis⇥أقصرُ إتمام`، أو `الثنائيّ⇥mardud⇥الخانة⇥الأسباب`.
- `wallid <ثنائيّ>...` — الجملةُ التي يولّدها: `الثنائيّ⇥رقمُه⇥كتابتُها⇥رموزُها⇥حروفُها⇥الثنائيُّ مستردًّا منها`.
- `jumla <رموزٌ بفواصل>...` — يكتب الرموزَ خاناتٍ ثمّ يفسّرها: سطرُ `fassir`.
- `unwan <ثنائيّ>...` — عنوانُ المقبول: `الثنائيّ⇥رقمُه بين المرخَّص⇥عنوانُه`؛ وغيرُ المقبول خطأٌ باسمه.
- `raqm <عدد>...` — الثنائيُّ ذو الرقم ثمّ ما يولّده: سطرُ `wallid`.
- `mizan <طول>...` — `الطول⇥المقبول⇥الناقص⇥المردود⇥المجموع` بين الثنائيّات كلّها بذلك الطول (الطولُ ‎≤ 1000‎).
- `asbab` — الأسبابُ التسعة: `الاسم⇥معناه`.
- `malaf <مسار>` — كلُّ سطرٍ في الملفّ أمرٌ من الأوامر السابقة بمُدخَلٍ واحد.
المُدخَلُ الخاطئ خروجٌ بـ2 باسم سببه، بلا مخرجٍ على stdout.
-/

open Nizam.MarifaMahsuba Nizam.TarqimThunai Nizam.AsbabRadd

def bitStrM (bs : List Bool) : String :=
  if bs.isEmpty then "-" else String.ofList (bs.map fun b => if b then '1' else '0')

def rumuzStrM (l : List Nat) : String := if l.isEmpty then "-" else ",".intercalate (l.map toString)

/-- حرفُ الخليّة وحركتُها، والحدُّ مسافة. -/
def hurufStrM (l : List Nat) : String :=
  String.ofList (l.flatMap fun a =>
    if a = 116 then [' '] else
      [Dal.hawamil.getD (a / 4) '?', (['\u064E', '\u064F', '\u0650', '\u0652'] : List Char).getD (a % 4) '?'])

def sababIsm : Sabab → String
  | .kharijAbjad => "kharijAbjad"
  | .haddBilaKalima => "haddBilaKalima"
  | .waslBadSakinayn => "waslBadSakinayn"
  | .alifMutaharrika => "alifMutaharrika"
  | .alifBadGhayrFatha => "alifBadGhayrFatha"
  | .idghamLazim => "idghamLazim"
  | .tajawur => "tajawur"
  | .ibtidaSakin => "ibtidaSakin"
  | .thalathSawakin => "thalathSawakin"

def sababMana : Sabab → String
  | .kharijAbjad => "رقمٌ من 117 إلى 127: لا خليّةَ ولا حدّ"
  | .haddBilaKalima => "حدُّ كلمةٍ لا كلمةَ قبله"
  | .waslBadSakinayn => "وصلٌ بعد ساكنين: الساكنان لا يكونان إلّا وقفًا"
  | .alifMutaharrika => "ألفٌ بحركة"
  | .alifBadGhayrFatha => "ألفٌ بعد غير الفتحة"
  | .idghamLazim => "ساكنٌ بعد مدٍّ لم يُدغم في مثله"
  | .tajawur => "مُغلِقُ المقطع وفاتحُ ما بعده حرفان مختلفان من مخرجٍ واحد، ليس أحدُهما حرفَ علّة"
  | .ibtidaSakin => "ابتداءُ الكلمة بساكن"
  | .thalathSawakin => "ثلاثةُ سواكنَ متوالية"

def asbabKull : List Sabab :=
  [.kharijAbjad, .haddBilaKalima, .waslBadSakinayn, .alifMutaharrika, .alifBadGhayrFatha, .idghamLazim, .tajawur, .ibtidaSakin,
   .thalathSawakin]

def qiraaBit (s : String) : Except String (List Bool) :=
  if s = "-" then .ok []
  else if s.isEmpty then .error "ثنائيٌّ فارغ: يُكتب «-»"
  else if s.toList.all (fun c => c = '0' || c = '1') then .ok (s.toList.map (· == '1'))
  else .error s!"ليس ثنائيًّا: {s}"

def fassirSatr (bs : List Bool) : String :=
  match fassir bs with
  | .maqbul S =>
    let l := SLGE.Law.sentChain S
    s!"{bitStrM bs}\tmaqbul\t{rumuzStrM l}\t{hurufStrM l}"
  | .naqis v => s!"{bitStrM bs}\tnaqis\t{bitStrM v}"
  | .mardud i L => s!"{bitStrM bs}\tmardud\t{i}\t{",".intercalate (L.map sababIsm)}"

def wallidSatr (a : List Bool) : String :=
  let S := tawlid a
  let l := SLGE.Law.sentChain S
  s!"{bitStrM a}\t{raqm a}\t{bitStrM (katabaJ S)}\t{rumuzStrM l}\t{hurufStrM l}\t{bitStrM (unwanJ S)}"

def unwanSatr (bs : List Bool) : Except String String :=
  match fassir bs with
  | .maqbul S => .ok s!"{bitStrM bs}\t{raqmJumla bs}\t{bitStrM (unwanJ S)}"
  | _ => .error s!"ليس مقبولًا: {bitStrM bs}"

def haddTul : Nat := 1000

def amr (cmd arg : String) : Except String String := do
  match cmd with
  | "fassir" => return fassirSatr (← qiraaBit arg)
  | "wallid" => return wallidSatr (← qiraaBit arg)
  | "unwan" => unwanSatr (← qiraaBit arg)
  | "jumla" =>
    let l ← (arg.splitOn ",").mapM fun x =>
      match x.toNat? with
      | some n => if n < 128 then Except.ok n else .error s!"رمزٌ لا تسعه سبعُ خانات: {x}"
      | none => .error s!"ليس رقمَ رمز: {x}"
    return fassirSatr (Nizam.AlaBitat.kataba l)
  | "raqm" =>
    match arg.toNat? with
    | some n => return wallidSatr (minRaqm n)
    | none => throw s!"ليس عددًا: {arg}"
  | "mizan" =>
    match arg.toNat? with
    | some n =>
      if n ≤ haddTul then
        let m := mizanJ n
        return s!"{n}\t{m.1}\t{m.2.1}\t{m.2.2}\t{m.1 + m.2.1 + m.2.2}"
      else throw s!"الطولُ فوق {haddTul}: {arg}"
    | none => throw s!"ليس طولًا: {arg}"
  | _ => throw s!"أمرٌ لا يُعرف: {cmd}"

/-- الأوامرُ كلُّها تُقرأ وتُحسب قبل أن يُطبع شيء. -/
def satrMalaf (s : String) : Except String String :=
  match s.splitOn " " with
  | [c, a] => amr c a
  | _ => .error s!"سطرٌ ليس «أمر مُدخَل»: {s}"

def ikhraj (r : Except String (List String)) : IO UInt32 := do
  match r with
  | .ok ls => for l in ls do IO.println l
              return 0
  | .error e => IO.eprintln s!"خطأ: {e}"; return 2

def main (args : List String) : IO UInt32 := do
  match args with
  | ["asbab"] => ikhraj (.ok (asbabKull.map fun s => s!"{sababIsm s}\t{sababMana s}"))
  | ["malaf", p] =>
    let t ← IO.FS.readFile p
    ikhraj ((t.splitOn "\n").filter (!·.isEmpty) |>.mapM satrMalaf)
  | c :: a :: as => ikhraj ((a :: as).mapM (amr c))
  | _ => ikhraj (.error "marifa fassir|wallid|unwan|jumla|raqm|mizan <مُدخَل>... | asbab | malaf <مسار>")
