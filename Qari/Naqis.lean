import Nizam.NaqisSullam
import Nizam.NaqisTaallum
import Nizam.NaqisWiratha
import Nizam.NaqisIkhtiar
import Nizam.IktimalLuqta
import Nizam.SanadMudaa

/-!
# الأداة `naqis`: صيغةٌ موجبةٌ من مسارات ← حكمُها وإصلاحُها الأدنى واللازمُ والممكن

سندُها طلبُ المالك في الجلسة (2026-12-31، 11:06 بتوقيت عمّان): «… جبر رياضي للمفهوم الناقص … والتنبؤ بالمفهوم الناقص واستكماله …».
الحسابُ `Nizam.Baqi.baqi` (المتبقّي) و`Nizam.Naqis.lazimMask`/`mumkinMask`، لا حسابٌ آخر.

الاستعمال:
  naqis <جدول.tsv> [±ذرّة|!ذرّة ...]   جدولٌ بصيغة `tahaqquq/naqis_sullam.tsv` (atom / live / formula).
  naqis --sullam [±ذرّة|!ذرّة ...]      سلّمُ المرفق المبنيُّ في `Nizam/NaqisSullam.lean` (بلا ملفّ).
  naqis --taallum <جدول.tsv>|--sullam [±ذرّة|!ذرّة|@ذرّات=1|0|? ...]   مسارُ التعلّم (`Nizam/NaqisTaallum.lean`): صيغُ الجدول **فرضيّاتٌ متنافسة**
      (قراءةُ البنّاء للجدول، لا نصُّ المرفق)، والملاحظةُ `@أ,ب=1` عالمٌ ذرّاتُه الصادقة أ وب وتسميتُه «تتحقّق» (`0` لا تتحقّق، `?` بلا تسمية)؛ فيُطبع لكلّ خطوةٍ
      (0 قبل أيّ ملاحظة ثمّ بعد كلّ واحدة): التسمية، وعددُ الفرضيّات الباقية وأسماؤها، والحالُ (فضاءٌ فارغ / تامّ / ناقص / ممتنع) للإكمال اليقينيّ
      (ما يُكمل **كلَّ** فرضيّةٍ باقية: `baqi K D (jami fs)`)، وإصلاحاتُه الدنيا، والذرّاتُ المتنبَّأ بلزومها (`tanabbuMask`).
  naqis --wiratha [<خاصّة>=1|0|? ...]   وصلُ المتبقّي بدفتر الوراثة (`Nizam/NaqisWiratha.lean`): عقدةٌ بخواصّها الخمس (taghadhdhi numuw mawt intiqal aql؛ وما لم يُذكر «?» لا حكم)،
      ولكلّ قسمٍ من الأقسام الأربعة (jamad nabat hayawan insan) سطرٌ بحقوله مفصولةً بجدولة: القسم، والحكم (تامّة: العقدةُ تستوفيه كلَّه، ناقصة: لها إكمالٌ،
      ممتنعة: خاصّةٌ مخالفةٌ لما يطلبه)، والمتبقّي `baqi (maalum) (manfi) (sighaQism)`، والناقصُ `naqs q k` من دفتر الوراثة، والقسمُ الذي تحكم به `Tayin.sannif` على العقدة.
  naqis --ikhtar <جدول.tsv>|--sullam [@ذرّات=1|0|? ...] [~ذرّات ...]   اختيارُ الشاهد التالي (`Nizam/NaqisIkhtiar.lean`): بعد الملاحظات `@…` (كما في `--taallum`) يُطبع لكلّ مرشَّحٍ
      `~أ,ب` (عالمٌ ذرّاتُه الصادقة أ وب؛ و`~` وحدها العالمُ الفارغ) سطرٌ «المرشَّح⇥أسوأُ ما يبقى من الفضاء إن كانت أيُّ فرضيّةٍ باقيةٍ هي الصادقة»، ثمّ سطرُ
      `ikhtar⇥المختار⇥أسوؤه`: أوّلُ ما أصغرُ أسوئه (أدنى الأسوأ في خطوةٍ واحدة لا في تسلسل)، و`ikhtar⇥-⇥-` إن لم يكن مرشَّحٌ أو كان الفضاءُ فارغًا. وغيرُ `@` و`~` وسيطٌ مجهول.
  naqis --iktimal <جدول.tsv>|--sullam [±ذرّة|!ذرّة ...]   الاكتمالُ عند لقطة (`Nizam/IktimalLuqta.lean`): لكلّ صيغةٍ سطرٌ «الاسم⇥القرار⇥البطاقات» — القرارُ
      `Nizam.IktimalLuqta.qarar`: مصدَّقة، أو معلَّقة ببطاقاتها (الإصلاحاتُ الدنيا)، أو ممتنعة (لا بطاقةَ تُغلقها) —، ثمّ سطرُ العدّ
      `taghtiya⇥مصدَّق⇥معلَّق⇥ممتنع⇥الكلّ` (`adadQ`؛ والثلاثةُ مجموعُها الكلّ: `taqsim`)، ثمّ سطرُ `istiqlal⇥عدُّ السجلّ⇥عدُّ الشجرة⇥مرفوع|غير_مرفوع`
      للمعاجم الأربعة المختومة عند العتبة 2 (`NTP.Silsila.yuqbalS`)؛ وقبله سطرُ `taarud⇥عددُ الصيغ التي فيها ذرّةٌ حيّةٌ منفيّة` (`Nizam.Baqi.natija`؛ والقرارُ لا يراها).
  naqis --aqd <جدول.tsv>|--sullam [±ذرّة|!ذرّة|^ذرّات|?ذرّات|=اسم:ذرّات ...]   عقدُ المقترِح (`Nizam/AqdMuqtarih.lean`): `^أ,ب` ذرّاتٌ لها شاهدٌ في المودَع
      (قناعٌ يُعطى، يتراكم)، و`?أ,ب` مقترَحُ دورةٍ بترتيبها (`?` وحدها دورةٌ صامتة)، و`=اسم:أ,ب` بطاقةُ نقصٍ مقترَحة للصيغة `اسم`. لكلّ صيغةٍ سطرٌ
      «الاسم⇥قبل⇥بعد⇥الحدّ⇥اعتماد»: قرارُها (`Nizam.IktimalLuqta.qarar`) على المعلوم، وبعد الدورات (`dawrat`: يُقبل من المقترَح ما في المودَع وحده)، وعلى
      المعلوم والمودَع كلِّه، وبعد الاعتماد الذاتيّ على المعلوم قبل الدورات (`iitimad`)؛ ثمّ `qubul⇥{المقبول}⇥{المردود}`، ثمّ `taghtiya⇥قبل⇥بعد⇥الحدّ⇥الكلّ` (عددُ المصدَّق في كلٍّ)،
      ثمّ لكلّ بطاقةٍ `bitaqa⇥الاسم⇥{ذرّاتها}⇥مقبولة|مردودة` (`bitaqaMaqbula` على المعلوم بعد الدورات).
      و`^@mulhaq` يزيد في المودَع ما اسمُه من الذرّات رقمُ صفٍّ في ملحق الأدوات المختوم (`Nizam.SanadMudaa.qinaSanad` على `Jisr.AdawatMulhaq.arqam`: «م1»، «م2»)،
      ويُطبع آخرًا `sanad⇥adawat_mulhaq.tsv⇥بصمتُه⇥{ما له سندٌ فيه}` (والبصمةُ ثابتُ الجدول المولَّد `Jisr.AdawatMulhaq.basma`، ولا تقرأ الأداةُ المودَعَ ولا السجلَّ وقتَ التشغيل)؛ و`^@` بغير هذا الاسم خطأ (لا مودَعَ سندٍ غيرُه).
  `-ذرّة` تسحب ذرّةً من الحيّ، و`+ذرّة` تضيفها، و`!ذرّة` تمنعها (منفيّة: لا تدخل إصلاحًا).
لكلّ صيغةٍ سطرٌ بحقوله مفصولةً بجدولة: الاسم، والحكم (تامّة: يكمل بما هو حيّ، ناقصة: لها إصلاح، ممتنعة: لا إصلاح بلا منفيّ)، والإصلاحاتُ الدنيا
`{أ,ب}|{ج}`، واللازمُ (ما في كلّ إصلاح)، والممكنُ (ما في بعضها)؛ وما لا شيء فيه «-».

حدُّه: لا يقرأ إلّا ما كان في الجدول؛ ذرّةٌ مجهولة أو سطرٌ مجهول يُردّ بخروج 2 باسمه قبل أيّ طباعة؛ والأدنى بالاحتواء لا الأرخص ولا الوحيد.
-/

open Nizam Nizam.Baqi Nizam.Naqis Nizam.NaqisTaallum

structure Mudakhkhal where
  dharrat : List String
  k0 : Nat
  siyagh : List (String × List (List String))

def raqm (d : List String) (a : String) : Except String Nat :=
  match d.findIdx? (· == a) with
  | some i => .ok i
  | none => .error s!"ذرّةٌ مجهولة: {a}"

def qina (d : List String) (asma : List String) : Except String Nat :=
  asma.foldlM (fun m a => do
    let i ← raqm d a
    pure (m ||| (1 <<< i))) 0

def qiraJadwal (nass : String) : Except String Mudakhkhal := do
  let mut dh : Array String := #[]
  let mut hy : List String := []
  let mut sg : Array (String × List (List String)) := #[]
  for ln in nass.splitOn "\n" do
    if ln.isEmpty || ln.startsWith "#" then continue
    match ln.splitOn "\t" with
    | "atom" :: n :: _ =>
      if dh.contains n then throw s!"ذرّةٌ مكرَّرة: {n}"
      dh := dh.push n
    | ["live", s] => hy := if s.isEmpty then [] else s.splitOn ","
    | "formula" :: n :: p :: _ =>
      let path := if p.isEmpty then [] else p.splitOn ","
      match sg.findIdx? (·.1 == n) with
      | some i => sg := sg.modify i fun (a, ps) => (a, ps ++ [path])
      | none => sg := sg.push (n, [path])
    | _ => throw s!"سطرٌ مجهول: {(ln.take 40).toString}"
  let d := dh.toList
  let k ← qina d hy
  pure ⟨d, k, sg.toList⟩

/-- سلّمُ المرفق المبنيّ (`Nizam.Naqis.Sullam`): الأسماءُ والمسارات والحيّ. -/
def mudakhkhalSullam : Mudakhkhal :=
  ⟨Sullam.dharrat, Sullam.hayya,
    (Sullam.asma.zip Sullam.masarat).map fun (n, ps) =>
      (n, ps.map fun p => p.map fun i => Sullam.dharrat.getD i "?")⟩

/-- يطبّق `±ذرّة` و`!ذرّة` على (الحيّ، المنفيّ). -/
def tabbiq (d : List String) (kd : Nat × Nat) (tok : String) : Except String (Nat × Nat) :=
  if tok.startsWith "-" then do
    let i ← raqm d (tok.drop 1).toString
    pure (qat (1 <<< i) kd.1, kd.2)
  else if tok.startsWith "+" then do
    let i ← raqm d (tok.drop 1).toString
    pure (kd.1 ||| (1 <<< i), kd.2)
  else if tok.startsWith "!" then do
    let i ← raqm d (tok.drop 1).toString
    pure (kd.1, kd.2 ||| (1 <<< i))
  else .error s!"وسيطٌ مجهول: {tok}"

def asmaaQina (d : List String) (m : Nat) : List String :=
  ((List.range d.length).filter fun i => m.testBit i).map fun i => d.getD i "?"

def kitabaMajmua (d : List String) (m : Nat) : String :=
  "{" ++ ",".intercalate (asmaaQina d m) ++ "}"

def wasfMask (d : List String) (m : Nat) : String :=
  if m == 0 then "-" else ",".intercalate (asmaaQina d m)

def satr (d : List String) (K D : Nat) (n : String) (ps : List (List String)) : Except String String := do
  let mut ids : List (List Nat) := []
  for p in ps do
    let mut q : List Nat := []
    for a in p do
      q := q ++ [← raqm d a]
    ids := ids ++ [q]
  let b := (baqi K D (sighaOf ids)).eraseDups
  let hukm := if b.contains 0 then "تامّة" else if b.isEmpty then "ممتنعة" else "ناقصة"
  let islah := if b.isEmpty then "-" else "|".intercalate (b.map (kitabaMajmua d))
  let lz := if b.isEmpty then 0 else lazimMask b
  pure ("\t".intercalate [n, hukm, islah, wasfMask d lz, wasfMask d (mumkinMask b)])

/-- سطورُ الاكتمال عند لقطة: القرارُ ببطاقاته لكلّ صيغة، ثمّ العدّ، ثمّ علمُ الاستقلال. -/
def tashgheelIktimal (m : Mudakhkhal) (toks : List String) : Except String (List String) := do
  let mut kd : Nat × Nat := (m.k0, 0)
  for t in toks do
    kd ← tabbiq m.dharrat kd t
  let mut fs : List (String × Sigha) := []
  for (n, ps) in m.siyagh do
    let mut ids : List (List Nat) := []
    for p in ps do
      let mut q : List Nat := []
      for a in p do
        q := q ++ [← raqm m.dharrat a]
      ids := ids ++ [q]
    fs := fs ++ [(n, sighaOf ids)]
  let satrat := fs.map fun (n, f) =>
    match IktimalLuqta.qarar kd.1 kd.2 f with
    | .musaddaq => n ++ "\tمصدَّقة\t-"
    | .muallaq l => n ++ "\tمعلَّقة\t" ++ "|".intercalate (l.eraseDups.map (kitabaMajmua m.dharrat))
    | .mumtani => n ++ "\tممتنعة\t-"
  let ws := fs.map (·.2)
  let adad := fun p => toString (IktimalLuqta.adadQ p kd.1 kd.2 ws)
  let sh := IktimalLuqta.shuhudArbaa
  let shajara := NTP.Silsila.adadS NTP.SilsilaMaajim.shajara NTP.SilsilaMaajim.waqud (sh.map (·.masdar))
  pure (satrat ++
    ["\t".intercalate ["taghtiya", adad IktimalLuqta.huwaMusaddaq, adad IktimalLuqta.huwaMuallaq, adad IktimalLuqta.huwaMumtani, toString ws.length],
     "taarud\t" ++ toString (ws.filter (IktimalLuqta.mutaarid kd.1 kd.2)).length,
     "\t".intercalate ["istiqlal", toString (NTP.adad sh), toString shajara,
       if NTP.Silsila.yuqbalS 2 NTP.SilsilaMaajim.shajara NTP.SilsilaMaajim.waqud sh then "مرفوع" else "غير_مرفوع"]])

def tashgheel (m : Mudakhkhal) (toks : List String) : Except String (List String) := do
  let mut kd : Nat × Nat := (m.k0, 0)
  for t in toks do
    kd ← tabbiq m.dharrat kd t
  m.siyagh.mapM fun (n, ps) => satr m.dharrat kd.1 kd.2 n ps

/-- ملاحظةٌ من سطر الأوامر: `@ذرّات=1|0|?` (عالمٌ ذرّاتُه الصادقة مسمّاةٌ بفواصل، وتسميتُه). -/
def qiraaMulahaza (d : List String) (tok : String) :
    Except String (Nabt.RuleLearning.Observation Nat) :=
  match ((tok.drop 1).toString).splitOn "=" with
  | [ds, lb] => do
    let W ← qina d (if ds.isEmpty then [] else ds.splitOn ",")
    if lb == "1" then pure (.known W true)
    else if lb == "0" then pure (.known W false)
    else if lb == "?" then pure (.unknown W)
    else .error s!"تسميةٌ مجهولة في {tok}: «{lb}» (1 أو 0 أو ?)"
  | _ => .error s!"ملاحظةٌ مشوَّهة: {tok}"

/-- سطرُ خطوةٍ من مسار التعلّم: التسمية، وعددُ الباقية وأسماؤها، والحال، والإصلاحاتُ الدنيا لإكمالها اليقينيّ، والمتنبَّأ بلزومه.
أسماءُ الباقية بالتصفية على عضويّة صيغتها في الفضاء المُرشَّح (التصفيةُ في `RuleLearning.update` بالصيغة وحدها). -/
def satrTaallum (d : List String) (K D : Nat) (hy : List (String × Sigha))
    (tag : String) (g : List Sigha) : String :=
  let asma := (hy.filter fun (_, f) => g.contains f).map (·.1)
  let b := (baqi K D (jami g)).eraseDups
  let hukm :=
    if g.isEmpty then "فضاءٌ فارغ"
    else if b.contains 0 then "تامّ"
    else if b.isEmpty then "ممتنع"
    else "ناقص"
  let islah := if g.isEmpty || b.isEmpty then "-" else "|".intercalate (b.map (kitabaMajmua d))
  let tanb :=
    if g.isEmpty || g.any (fun f => (baqi K D f).isEmpty) then "-"
    else wasfMask d (tanabbuMask g K D)
  "\t".intercalate [tag, toString g.length, if asma.isEmpty then "-" else ",".intercalate asma, hukm, islah, tanb]

def tashgheelTaallum (m : Mudakhkhal) (toks : List String) : Except String (List String) := do
  let (obsT, kdT) := toks.partition (·.startsWith "@")
  let mut kd : Nat × Nat := (m.k0, 0)
  for t in kdT do
    kd ← tabbiq m.dharrat kd t
  let mut hy : List (String × Sigha) := []
  for (n, ps) in m.siyagh do
    let mut ids : List (List Nat) := []
    for p in ps do
      let mut q : List Nat := []
      for a in p do
        q := q ++ [← raqm m.dharrat a]
      ids := ids ++ [q]
    hy := hy ++ [(n, sighaOf ids)]
  let mut os : List (Nabt.RuleLearning.Observation Nat) := []
  for t in obsT do
    os := os ++ [← qiraaMulahaza m.dharrat t]
  let fs := hy.map (·.2)
  let mut out : List String := [satrTaallum m.dharrat kd.1 kd.2 hy "0" (masarTaallum fs [])]
  for i in List.range os.length do
    out := out ++ [satrTaallum m.dharrat kd.1 kd.2 hy (obsT.getD i "?") (masarTaallum fs (os.take (i + 1)))]
  pure out

/-- أسماءُ الخواصّ الخمس بترتيب خاناتها (`Madlul.NaqsWiratha.Khassa`). -/
def ismKhassa : Madlul.NaqsWiratha.Khassa → String
  | .taghadhdhi => "taghadhdhi"
  | .numuw => "numuw"
  | .mawt => "mawt"
  | .intiqal => "intiqal"
  | .aql => "aql"

def ismQism : Madlul.Tayin.Qism → String
  | .jamad => "jamad"
  | .nabat => "nabat"
  | .hayawan => "hayawan"
  | .insan => "insan"

/-- عقدةٌ من سطر الأوامر: `خاصّة=1|0|?` (نعم، لا، لا حكم). خاصّةٌ مكرَّرة أو مجهولة أو قيمةٌ مجهولة خطأٌ باسمها. -/
def qiraaKhawass (toks : List String) : Except String Madlul.Tayin.Khawass := do
  let mut k : Madlul.Tayin.Khawass := {}
  let mut ra : List String := []
  for t in toks do
    match t.splitOn "=" with
    | [n, v] =>
      if ra.contains n then throw s!"خاصّةٌ مكرَّرة: {n}"
      ra := ra ++ [n]
      let q ← if v == "1" then pure Madlul.Tayin.Qima.naam
        else if v == "0" then pure Madlul.Tayin.Qima.la
        else if v == "?" then pure Madlul.Tayin.Qima.laHukm
        else throw s!"قيمةٌ مجهولة في {t}: «{v}» (1 أو 0 أو ?)"
      match n with
      | "taghadhdhi" => k := { k with taghadhdhi := q }
      | "numuw" => k := { k with numuw := q }
      | "mawt" => k := { k with mawt := q }
      | "intiqal" => k := { k with intiqal := q }
      | "aql" => k := { k with aql := q }
      | _ => throw s!"خاصّةٌ مجهولة: {n}"
    | _ => throw s!"وسيطٌ مشوَّه: {t}"
  pure k

def asmaaKhawass (m : Nat) : List String :=
  (Madlul.NaqsWiratha.Khassa.all.filter fun x => m.testBit (NaqisWiratha.raqm x)).map ismKhassa

/-- سطرُ قسمٍ على عقدة: القسم، وحكمُ المتبقّي، والمتبقّي، وناقصُ دفتر الوراثة، وما تصنّفه `sannif`. -/
def satrWiratha (k : Madlul.Tayin.Khawass) (q : Madlul.Tayin.Qism) : String :=
  let g := Madlul.NaqsWiratha.qimaOf k
  let b := (baqi (NaqisWiratha.maalum q g) (NaqisWiratha.manfi q g) (NaqisWiratha.sighaQism q)).eraseDups
  let hukm := if b.isEmpty then "ممتنعة" else if b.contains 0 then "تامّة" else "ناقصة"
  let islah := if b.isEmpty then "-" else "|".intercalate (b.map fun m => "{" ++ ",".intercalate (asmaaKhawass m) ++ "}")
  let nq := (Madlul.NaqsWiratha.naqs q k).map ismKhassa
  let sn := match Madlul.Tayin.sannif k with
    | some q' => ismQism q'
    | none => "-"
  "\t".intercalate [ismQism q, hukm, islah, if nq.isEmpty then "-" else ",".intercalate nq, sn]

/-- مرشَّحُ سؤالٍ من سطر الأوامر: `~ذرّات` عالمٌ ذرّاتُه الصادقة بفواصل (و`~` وحدها العالمُ الفارغ). -/
def qiraaMurashshah (d : List String) (tok : String) : Except String Nat :=
  let ds := (tok.drop 1).toString
  qina d (if ds.isEmpty then [] else ds.splitOn ",")

/-- فرضيّاتُ الجدول: كلُّ صيغةٍ باسمها وصيغتِها (`sighaOf` على مساراتها بأرقام ذرّاتها). -/
def farDiyyat (m : Mudakhkhal) : Except String (List (String × Sigha)) :=
  m.siyagh.mapM fun (n, ps) => do
    let ids ← ps.mapM fun p => p.mapM (raqm m.dharrat)
    pure (n, sighaOf ids)

/-- اختيارُ الشاهد التالي (`Nizam.NaqisIkhtiar.ikhtar`): بعد الملاحظات `@…` يُطبع لكلّ مرشَّحٍ `~…` أسوأُ ما يبقى (`aswa`) على الفضاء المرشَّح،
ثمّ سطرُ `ikhtar` باسم المختار (أوّلُ ما أصغرُ أسوئه) وأسوئه؛ و`ikhtar⇥-⇥-` إن لم يكن مرشَّحٌ أو كان الفضاءُ فارغًا. غيرُ `@` و`~` وسيطٌ مجهول. -/
def tashgheelIkhtar (m : Mudakhkhal) (toks : List String) : Except String (List String) := do
  let (cT, rest) := toks.partition (·.startsWith "~")
  let (obsT, other) := rest.partition (·.startsWith "@")
  if let some t := other.head? then throw s!"وسيطٌ مجهول: {t}"
  let hy ← farDiyyat m
  let os ← obsT.mapM (qiraaMulahaza m.dharrat)
  let ws ← cT.mapM (qiraaMurashshah m.dharrat)
  let g := masarTaallum (hy.map (·.2)) os
  let satrat := (cT.zip ws).map fun (t, W) => t ++ "\t" ++ toString (NaqisIkhtiar.aswa g W)
  let akhir :=
    match (if g.isEmpty then none else NaqisIkhtiar.ikhtar g ws) with
    | some W => "ikhtar\t" ++ ((cT.zip ws).find? (·.2 == W)).elim "-" (·.1) ++ "\t" ++ toString (NaqisIkhtiar.aswa g W)
    | none => "ikhtar\t-\t-"
  pure (satrat ++ [akhir])

/-- وصفُ القرار بلا بطاقاته. -/
def wasfQarar : IktimalLuqta.Qarar → String
  | .musaddaq => "مصدَّقة"
  | .muallaq _ => "معلَّقة"
  | .mumtani => "ممتنعة"

/-- سطورُ عقد المقترِح (`Nizam/AqdMuqtarih.lean`): `^ذرّات` ما له شاهدٌ في المودَع (يتراكم)، و`?ذرّات` مقترَحُ دورةٍ بترتيبها، و`=اسم:ذرّات` بطاقةُ نقصٍ
مقترَحة للصيغة `اسم`. لكلّ صيغةٍ قرارُها قبل الدورات وبعدها وعند الحدّ (المعلومُ والمودَعُ كلُّه) وبعد الاعتماد الذاتيّ؛ ثمّ سطرُ المقبول والمردود، ثمّ
التغطيةُ في الثلاثة، ثمّ حكمُ كلّ بطاقةٍ على المعلوم بعد الدورات. -/
def tashgheelAqd (m : Mudakhkhal) (toks : List String) : Except String (List String) := do
  let mut kd : Nat × Nat := (m.k0, 0)
  let mut w : Nat := 0
  let mut ms : List Nat := []
  let mut bs : List (String × Nat) := []
  let mut sanad := false
  for t in toks do
    if t == "^@mulhaq" then
      if !SanadMudaa.makhtum then throw "سطرُ مودَع السند ليس في السجلّ المضمَّن عند البناء: adawat_mulhaq.tsv"
      w := w ||| SanadMudaa.qinaSanad Jisr.AdawatMulhaq.arqam m.dharrat
      sanad := true
    else if t.startsWith "^@" then
      throw s!"مودَعُ سندٍ مجهول: {t}"
    else if t.startsWith "^" then
      w := w ||| (← qiraaMurashshah m.dharrat t)
    else if t.startsWith "?" then
      ms := ms ++ [← qiraaMurashshah m.dharrat t]
    else if t.startsWith "=" then
      match ((t.drop 1).toString).splitOn ":" with
      | [n, s] => bs := bs ++ [(n, ← qina m.dharrat (if s.isEmpty then [] else s.splitOn ","))]
      | _ => throw s!"بطاقةٌ ليست على صورة «اسم:ذرّات»: {t}"
    else
      kd ← tabbiq m.dharrat kd t
  let fs ← farDiyyat m
  let r := AqdMuqtarih.dawrat w ms kd.1
  let hadd := kd.1 ||| w
  let satrat := fs.map fun (n, f) => "\t".intercalate
    [n, wasfQarar (IktimalLuqta.qarar kd.1 kd.2 f), wasfQarar (IktimalLuqta.qarar r kd.2 f),
     wasfQarar (IktimalLuqta.qarar hadd kd.2 f), wasfQarar (IktimalLuqta.qarar (AqdMuqtarih.iitimad kd.1 kd.2 f) kd.2 f)]
  let ws := fs.map (·.2)
  let adad := fun k => toString (IktimalLuqta.adadQ IktimalLuqta.huwaMusaddaq k kd.2 ws)
  let maqbul := ms.foldl (fun a x => a ||| AqdMuqtarih.maqbul w x) 0
  let mardud := ms.foldl (fun a x => a ||| AqdMuqtarih.mardud w x) 0
  let mut bitaqat : List String := []
  for (n, c) in bs do
    match fs.find? (·.1 == n) with
    | some (_, f) =>
      bitaqat := bitaqat ++ ["\t".intercalate ["bitaqa", n, kitabaMajmua m.dharrat c,
        if AqdMuqtarih.bitaqaMaqbula r kd.2 f c then "مقبولة" else "مردودة"]]
    | none => throw s!"صيغةٌ مجهولة: {n}"
  pure (satrat ++
    ["\t".intercalate ["qubul", kitabaMajmua m.dharrat maqbul, kitabaMajmua m.dharrat mardud],
     "\t".intercalate ["taghtiya", adad kd.1, adad r, adad hadd, toString ws.length]] ++ bitaqat ++
    (if sanad then ["\t".intercalate ["sanad", "adawat_mulhaq.tsv", Jisr.AdawatMulhaq.basma,
      kitabaMajmua m.dharrat (SanadMudaa.qinaSanad Jisr.AdawatMulhaq.arqam m.dharrat)]] else []))

def tahmil (args : List String) : IO (Except String (Mudakhkhal × List String)) := do
  match args with
  | "--sullam" :: toks => pure (.ok (mudakhkhalSullam, toks))
  | path :: toks =>
    match ← (IO.FS.readFile path).toBaseIO with
    | .ok nass => pure ((qiraJadwal nass).map fun m => (m, toks))
    | .error e => pure (.error s!"لا أقرأ الملفّ {path}: {e}")
  | [] => pure (.error "الاستعمال: naqis [--taallum] <جدول.tsv>|--sullam [±ذرّة|!ذرّة|@ذرّات=1|0|? ...]")

def main (args : List String) : IO UInt32 := do
  if let "--wiratha" :: rest := args then
    match qiraaKhawass rest with
    | .error e => do
      IO.eprintln s!"naqis: {e}"
      return 2
    | .ok k => do
      for q in [Madlul.Tayin.Qism.jamad, .nabat, .hayawan, .insan] do
        IO.println (satrWiratha k q)
      return 0
  if let "--iktimal" :: rest := args then
    match ← tahmil rest with
    | .error e => do
      IO.eprintln s!"naqis: {e}"
      return 2
    | .ok (m, toks) =>
      match tashgheelIktimal m toks with
      | .ok ls => do
        for l in ls do IO.println l
        return 0
      | .error e => do
        IO.eprintln s!"naqis: {e}"
        return 2
  if let "--aqd" :: rest := args then
    match ← tahmil rest with
    | .error e => do
      IO.eprintln s!"naqis: {e}"
      return 2
    | .ok (m, toks) =>
      match tashgheelAqd m toks with
      | .ok ls => do
        for l in ls do IO.println l
        return 0
      | .error e => do
        IO.eprintln s!"naqis: {e}"
        return 2
  if let "--ikhtar" :: rest := args then
    match ← tahmil rest with
    | .error e => do
      IO.eprintln s!"naqis: {e}"
      return 2
    | .ok (m, toks) =>
      match tashgheelIkhtar m toks with
      | .ok ls => do
        for l in ls do IO.println l
        return 0
      | .error e => do
        IO.eprintln s!"naqis: {e}"
        return 2
  if let "--taallum" :: rest := args then
    match ← tahmil rest with
    | .error e => do
      IO.eprintln s!"naqis: {e}"
      return 2
    | .ok (m, toks) =>
      match tashgheelTaallum m toks with
      | .ok ls => do
        for l in ls do IO.println l
        return 0
      | .error e => do
        IO.eprintln s!"naqis: {e}"
        return 2
  match ← tahmil args with
  | .error e => do
    IO.eprintln s!"naqis: {e}"
    return 2
  | .ok (m, toks) =>
    match tashgheel m toks with
    | .ok ls => do
      for l in ls do IO.println l
      return 0
    | .error e => do
      IO.eprintln s!"naqis: {e}"
      return 2
