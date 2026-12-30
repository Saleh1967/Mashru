import Nizam.IdaaNass

/-!
# ما تودِعه المساراتُ الثلاثة: الربطُ والتعليق، والقطبُ والمنعُ والحصر، والإحالةُ والتعيين

قولُ المالك في الجلسة (2026-12-30، 07:56 بتوقيت عمّان)، آخرُ رسالته بلفظه: «إضافة ما تودعه من معرفة الثلاث مسارات»؛
والمساراتُ الثلاثة في نصٍّ ألصقه في الرسالة نفسِها، لا يُنسب إليه لفظًا. والتصميمُ والتعييناتُ قرارُ البنّاء، على المواصفة
`tahaqquq/dawabit/masarat/wasf.md` (دُفعت في `7e907c6` قبل الحالات، والحالاتُ جُمّدت في `92e53b7` قبل هذه الشفرة، ولم يقرأها البنّاء).

الدالّةُ `masarat` تأخذ نصًّا مشكولًا من جملةٍ أو جملتين وتُخرج أربعةَ حقول: حالَ كلّ جملةٍ فرعيّة، والحافّة، والفجوة، والمرسى.
وهي **فوق** `Nizam.IdaaNass.idaa` لا بديلٌ عنها: تعرف الشكلَ من ألفاظه (بحروفها بلا علامات)، وتقطع النصَّ إلى جملتيه،
وتسأل `idaa` عن كلّ جملةٍ وحدها؛ فلا تحليلَ ثانيًا للكلمة هنا.

## الأشكالُ وسندُها (الأسطرُ أسطرُ المودَعات المختومة)

- **إنْ** (`inn`): الجملتان معلَّقتان وبينهما حافّةُ تعليق — المغني س5905 «فإن تلك لعقد السببية والمسببية في المستقبل»،
  والقطر س115 «ويجزم فعلين إن». وبلا جوابٍ فجوةُ «جواب غائب». والمضارعُ المجزوم بعدها يُسأل عنه `idaa` بعد «لَمْ»
  (حيلةُ البنّاء: لا قراءةَ للمجزوم بلا جازمٍ في `idaa`).
- **لو** (`law`): الشرطُ يودَع منفيًّا والجوابُ «لا حكم» وبينهما سببيّةٌ ماضية — المغني س5952 «والثالث أنها تفيد امتناع
  الشرط خاصة ولا دلالة لها على امتناع الجواب»، وهو عنده «قول المحققين» (س5957)؛ **وفي النطاق قولان آخران** (س5911، س5939)،
  والأخذُ بالثالث تعيينُ البنّاء.
- **لولا** (`lawla`): وجودُ الاسم يودَع مثبتًا والجوابُ منفيًّا — المغني س6304 «لربط امتناع الثانية بوجود الأولى».
- **العطف** (`atf`): الجملتان بحاليهما، والحافّةُ جمعٌ بالواو وترتيبٌ وتعقيبٌ بالفاء وترتيبٌ وتراخٍ بثمّ — القطر س403
  «وعطف النسق بالواو، وهي لمطلق الجمع، والفاء للترتيب والتعقيب، وثم».
- **ما** (`ma`): مع الماضي منفيّ — الكتاب س9784 «فإن نفيه ما فعل»؛ ومع «إلّا» المفرَّغة يودَع الفعلُ مثبتًا للمستثنى
  ولا يودَع الحصر (تعيين؛ القطر س332 يذكر إعرابَه «على حسب العوامل» ولا ينصّ على المعنى).
- **إنما** (`innama`): ما بعدها بحاله، ولا حصرَ يودَع — الشخصيّة ج3 س1100 «لا يعمل بمفهوم «إنما»».
- **الموصول** (`mawsul`): الصلةُ قيدٌ على الموصول لا قضيّةٌ مستقلّة — القطر س141 «جملة خبرية ذات ضمير طبق للموصول يسمى
  عائدا، وقد يحذف»؛ والجملةُ الكبرى تُسأل عنها `idaa` باسمٍ ظاهرٍ مكانَ الموصول (حيلةُ البنّاء).
- **المرسى** (`irsa`): ضميرُ الغائب المتّصل في الثانية مرجعُه الاسمُ الظاهرُ الواحد في الأولى (تعيينُ البنّاء، لا نصّ)،
  وباسمين «محتمل» — ج3 س1419 (المجمل، ومنه التردّدُ في عود الضمير)؛ وبلا اسمٍ فجوةُ «مرجع غائب».

## ما بُرهن (لكلّ نصّ، بفكّ التعريف)

`inn_la_yudi` (ما بعد «إنْ» لا يودَع قضيّة)، `law_jawab_la_yudi` (جوابُ «لو» لا يودَع)، `law_shart_la_yuthbat`،
`lawla_qutb` (إن أُودعتا فالأولى مثبتةٌ والثانية منفيّة)، `ma_la_haffa`، `mawsul_sila_la_tudi` (الصلةُ لا تودَع قضيّة)،
`mawsul_marsa`، `irsa_muayyan` (لا مرجعَ معيَّنًا إلّا باسمٍ واحد). وهي خواصُّ التعريف لا مطابقتُه للنصوص.

## حدُّه

الشكلُ يُعرف من حروف الكلمة بلا علاماتها؛ والقطعُ إلى جملتين بتجربة كلّ موضعٍ وسؤال `idaa`، فإن صلح موضعان فـ«لا حكم»؛
وكلُّ ما لا تقرؤه `idaa` «لا حكم» هنا؛ والواوُ والفاءُ أوّلَ كلمةٍ تُجرَّبان عاطفتين ولو كانتا من بنيتها، ويحسمه سؤالُ `idaa`؛
والاسمُ بعد «لولا» يُفحص رفعُه بجعله فاعلًا لفعلٍ ثابت؛ وجنسُ الضمير وعددُه لا يُقرآن في المرسى؛ وغيرُ موصولٍ بالتغيير
المعرفيّ (`Nizam.IdaaTaghyir`) ولا بالقارئ.
-/

namespace Nizam.MasaratNass

open Nizam.IdaaNass

set_option autoImplicit false

/-! ## ١. المخرج -/

/-- حالُ الجملة الفرعيّة في المعرفة. -/
inductive Hal | muthbat | manfi | muallaqa | qayd | laHukm
  deriving DecidableEq, Repr

/-- الحافّةُ بين الجملتين. -/
inductive Haffa | taliq | sababiyyaMadiya | imtinaLiwujud | jam | tartibTaqib | tartibTarakhi | sila | laHaffa | laHukm
  deriving DecidableEq, Repr

/-- الفجوةُ المسمّاة. -/
inductive Fajwa | laFajwa | jawabGhaib | marjiGhaib | aidGhayrZahir | laHukm
  deriving DecidableEq, Repr

/-- المرسى: الكلمةُ برقمها من 1. -/
inductive Marsa | laMarsa | muhtamal | muayyan (k : Nat) | laHukm
  deriving DecidableEq, Repr

structure Natija where
  j1 : Hal
  j2 : Option Hal
  haffa : Haffa
  fajwa : Fajwa
  marsa : Marsa
  deriving DecidableEq, Repr

/-- خارجَ الأشكال: «لا حكم» في الحقول الأربعة. -/
def laHukmKull : Natija := ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩

/-! ## ٢. الكلماتُ والجملةُ الفرعيّة -/

/-- كلماتُ النصّ بالمسافة. -/
def qatta (t : List Char) : List (List Char) :=
  (t.foldr (fun c (acc : List Char × List (List Char)) => if c == ' ' then ([], acc.1 :: acc.2) else (c :: acc.1, acc.2)) ([], [])
    |> fun p => p.1 :: p.2).filter (!·.isEmpty)

/-- وصلُ الكلمات بمسافة. -/
def wasl : List (List Char) → List Char
  | [] => []
  | [w] => w
  | w :: r => w ++ ' ' :: wasl r

/-- حروفُ الكلمة بلا علاماتها. -/
def mujarrad (w : List Char) : List Char := w.filter (!alama ·)

/-- حكمُ `idaa` على جملةٍ من كلماتها. -/
def jumla (ws : List (List Char)) : Hukm := idaa (wasl ws)

def halOf : Hukm → Hal
  | .yudi .muthbat _ _ => .muthbat
  | .yudi .manfi _ _ => .manfi
  | _ => .laHukm

/-- أرقامُ الكلمات التي يذكرها ذكر. -/
def kalimatDhikr : Dhikr → List Nat
  | .kalima k => [k]
  | .mudaf k x => [k, x]
  | .mudafDamir k _ => [k]
  | .damir _ => []

/-- الأسماءُ الظاهرة في القائمة، بأرقام كلماتها بلا تكرار. -/
def asma (l : List Alaqa) : List Nat :=
  (l.flatMap fun
    | .minhu d | .naibuhu d | .mansubuhu d | .biharf _ d => kalimatDhikr d
    | .huwaHuwa m k | .kain _ m k => kalimatDhikr m ++ kalimatDhikr k
    | _ => []).eraseDups

/-- موضعُ ضمير الغائب المتّصل في القائمة (رقمُ كلمته، أو `n` إن كان بعد حرف جرّ)، إن وُجد. -/
def damirGhaib (n : Nat) (l : List Alaqa) : Option Nat :=
  let hadath := (l.findSome? fun | .hadath k => some k | _ => none).getD n
  let fi : Dhikr → Option Nat
    | .mudafDamir k .ghaib => some k
    | _ => none
  l.findSome? fun
    | .alayhi .ghaib | .mansubuhu (.damir .ghaib) => some hadath
    | .biharf _ (.damir .ghaib) => some n
    | .minhu d | .naibuhu d | .mansubuhu d | .biharf _ d => fi d
    | .huwaHuwa m k | .kain _ m k => (fi m).orElse fun _ => fi k
    | _ => none

/-- الفاعلُ أو نائبُه ضميرُ غائبٍ مستتر. -/
def mustatir (l : List Alaqa) : Bool :=
  l.any fun | .minhu (.damir .ghaib) | .naibuhu (.damir .ghaib) => true | _ => false

/-- ما يُقرأ من جملةٍ مودَعة: قوّتُها، وأسماؤها (مُزاحةً بـ`iz`)، وموضعُ ضميرها الغائب، وأفاعلُها مستتر. -/
structure Khabar where
  q : Quwwa
  madi : Bool
  asma : List Nat
  damir : Option Nat
  mustatir : Bool

def khabar (ws : List (List Char)) : Option Khabar :=
  match jumla ws with
  | .yudi q z l => some ⟨q, z == .mada, asma l, damirGhaib ws.length l, mustatir l⟩
  | _ => none

def lam : List Char := "لَمْ".toList

/-- خبرُ جملة الشرط بعد «إنْ»: كما هي، أو بعد «لم» إن كان فعلُها مجزومًا (والأرقامُ تُردّ إلى مواضعها). -/
def khabarShart (ws : List (List Char)) : Option Khabar :=
  match khabar ws with
  | some k => some k
  | none => (khabar (lam :: ws)).map fun k => { k with asma := k.asma.map (· - 1), damir := k.damir.map (· - 1) }

/-- ماضٍ مثبت. -/
def madiMuthbat (ws : List (List Char)) : Option Khabar := (khabar ws).filter fun k => k.madi && k.q == .muthbat

/-- مواضعُ القطع إلى جملتين غيرِ خاليتين. -/
def aqsam (ws : List (List Char)) : List (List (List Char) × List (List Char)) :=
  (List.range ws.length).filterMap fun i => if i == 0 then none else some (ws.take i, ws.drop i)

/-- الكلمةُ بلا لامٍ مفتوحةٍ في أوّلها. -/
def bilaLamFath : List (List Char) → List (List Char)
  | ('ل' :: 'َ' :: w) :: r => w :: r
  | ws => ws

def bilamFath : List (List Char) → Bool
  | ('ل' :: 'َ' :: _) :: _ => true
  | _ => false

/-! ## ٣. المرسى -/

/-- **المرسى والفجوة** لضميرٍ في الثانية: `a` أسماءُ الأولى (بإزاحتها في النصّ)، و`d` أفي الثانية ضميرُ غائبٍ متّصل. -/
def irsa (a : List Nat) (d : Bool) : Marsa × Fajwa :=
  if d then
    match a with
    | [k] => (.muayyan k, .laFajwa)
    | [] => (.laMarsa, .marjiGhaib)
    | _ => (.muhtamal, .laFajwa)
  else (.laMarsa, .laFajwa)

/-- نتيجةُ جملتين بحاليهما وحافّتهما، والمرسى من خبريهما؛ و`iz` عددُ الكلمات قبل الأولى. -/
def natijatan (h1 h2 : Hal) (f : Haffa) (iz : Nat) (a b : Khabar) : Natija :=
  let m := irsa (a.asma.map (· + iz)) b.damir.isSome
  ⟨h1, some h2, f, m.2, m.1⟩

/-! ## ٤. الربطُ والتعليق -/

/-- **إنْ**: ما بعدها جملتان فتعليق، أو جملةٌ فجوابٌ غائب. -/
def inn (r : List (List Char)) : Natija :=
  match (aqsam r).filterMap fun (a, b) => (khabarShart a).bind fun x => (khabarShart b).map fun y => (x, y) with
  | [(x, y)] => natijatan .muallaqa .muallaqa .taliq 1 x y
  | [] => if (khabarShart r).isSome then ⟨.muallaqa, none, .laHaffa, .jawabGhaib, .laMarsa⟩ else laHukmKull
  | _ => laHukmKull

/-- **لو**: الشرطُ منفيّ، والجوابُ لا حكم. -/
def law (r : List (List Char)) : Natija :=
  match (aqsam r).filterMap fun (a, b) => (madiMuthbat a).bind fun x => (madiMuthbat (bilaLamFath b)).map fun y => (x, y) with
  | [(x, y)] => natijatan .manfi .laHukm .sababiyyaMadiya 1 x y
  | [] => if (madiMuthbat r).isSome then ⟨.manfi, none, .laHaffa, .jawabGhaib, .laMarsa⟩ else laHukmKull
  | _ => laHukmKull

def afalThabita : List (List Char) := ["ذَهَبَ".toList, "ذَهَبَتْ".toList, "ذَهَبَتِ".toList]

/-- الاسمُ المرفوع بعد «لولا»: يصلح فاعلًا ظاهرًا لفعلٍ ثابت (فالمنصوبُ بعده مفعولٌ وفاعلُه مستتر، فلا يصلح). -/
def ismMarfu (ws : List (List Char)) : Option Khabar :=
  (afalThabita.findSome? fun v => (khabar (v :: ws)).filter (!·.mustatir)).map fun k => { k with asma := k.asma.map (· - 1), damir := none }

/-- **لولا**: اسمٌ مرفوع (كلمةٌ أو كلمتان) ثمّ جوابٌ بلامٍ مفتوحة ماضٍ. -/
def lawla (r : List (List Char)) : Natija :=
  match [1, 2].findSome? fun k =>
      if bilamFath (r.drop k) then (ismMarfu (r.take k)).bind fun x => (madiMuthbat (bilaLamFath (r.drop k))).map fun y => (x, y)
      else none with
  | some (x, y) => natijatan .muthbat .manfi .imtinaLiwujud 1 x y
  | none => laHukmKull

/-- مرشَّحُ عطف: الأولى، والثانية، والحافّة، وأهو بـ«ثمّ». -/
structure Murashshah where
  a : List (List Char)
  b : List (List Char)
  f : Haffa
  thumma : Bool

def murashshahat (ws : List (List Char)) : List Murashshah :=
  (List.range ws.length).filterMap fun i =>
    if i == 0 then none else
    match ws.drop i with
    | w :: r =>
      if mujarrad w == "ثم".toList then (if r.isEmpty then none else some ⟨ws.take i, r, .tartibTarakhi, true⟩)
      else match w with
        | 'و' :: 'َ' :: c :: w' => some ⟨ws.take i, (c :: w') :: r, .jam, false⟩
        | 'ف' :: 'َ' :: c :: w' => some ⟨ws.take i, (c :: w') :: r, .tartibTaqib, false⟩
        | _ => none
    | [] => none

/-- **العطف**: جملتان مودَعتان بحرفٍ بينهما؛ وإن لم تودَع إحداهما فحالُها والحافّةُ «لا حكم». -/
def atf (ws : List (List Char)) : Option Natija :=
  let ms := murashshahat ws
  match ms.filterMap fun m => (khabar m.a).bind fun x => (khabar m.b).map fun y => (m, x, y) with
  | [(m, x, y)] => some (natijatan (if x.q == .muthbat then .muthbat else .manfi) (if y.q == .muthbat then .muthbat else .manfi) m.f 0 x y)
  | _ :: _ :: _ => some laHukmKull
  | [] =>
    let juz (m : Murashshah) : Natija := ⟨halOf (jumla m.a), some (halOf (jumla m.b)), .laHukm, .laFajwa, .laMarsa⟩
    match ms.filter (·.thumma) with
    | m :: _ => some (juz m)
    | [] =>
      if (khabar ws).isSome then none
      else (ms.find? fun m => (khabar m.a).isSome || (khabar m.b).isSome).map juz

/-! ## ٥. القطبُ والمنعُ والحصر -/

def natijaWahida (h : Hal) : Natija := ⟨h, none, .laHaffa, .laFajwa, .laMarsa⟩

/-- **ما**: مع الماضي نفي؛ ومع «إلّا» إثباتٌ للمستثنى. -/
def ma (r : List (List Char)) : Natija :=
  match r.findIdx? (mujarrad · == "إلا".toList) with
  | some i => if i != 0 && (madiMuthbat (r.take i ++ r.drop (i + 1))).isSome then natijaWahida .muthbat else laHukmKull
  | none => if (madiMuthbat r).isSome then natijaWahida .manfi else laHukmKull

/-- **إنما**: ما بعدها بحاله. -/
def innama (r : List (List Char)) : Natija :=
  match khabar r with
  | some k => natijaWahida (if k.q == .muthbat then .muthbat else .manfi)
  | none => laHukmKull

/-! ## ٦. الإحالةُ والتعيين -/

def badailMawsul (w : List Char) : List (List Char) :=
  if mujarrad w == "الذي".toList then ["الرَّجُلُ".toList, "الرَّجُلَ".toList]
  else if mujarrad w == "التي".toList then ["الْبِنْتُ".toList, "الْبِنْتَ".toList] else []

/-- **الموصول**: الكبرى باسمٍ مكانَه، والصلةُ قيد، والمرسى الموصولُ نفسُه. -/
def mawsul (ws : List (List Char)) : Option Natija :=
  (ws.findIdx? fun w => !(badailMawsul w).isEmpty).bind fun i =>
    if i == 0 || (ws.drop (i + 1)).isEmpty then none else
    let kubra := (badailMawsul (ws.getD i [])).findSome? fun s => (khabar (ws.take i ++ [s])).map fun k => if k.q == .muthbat then Hal.muthbat else Hal.manfi
    match khabar (ws.drop (i + 1)) with
    | some k => some ⟨kubra.getD .laHukm, some .qayd, .sila,
        if k.damir.isSome || k.mustatir then .laFajwa else .aidGhayrZahir, .muayyan (i + 1)⟩
    | none => some ⟨kubra.getD .laHukm, some .laHukm, .laHukm, .laHukm, .muayyan (i + 1)⟩

/-- **جملةٌ وحدها فيها ضميرُ غائبٍ متّصل بلا اسمٍ قبله**: فجوةُ «مرجع غائب». -/
def mufrada (ws : List (List Char)) : Natija :=
  match khabar ws with
  | some k =>
    match k.damir with
    | some p => if k.asma.any (· < p) then laHukmKull
        else ⟨if k.q == .muthbat then .muthbat else .manfi, none, .laHaffa, .marjiGhaib, .laMarsa⟩
    | none => laHukmKull
  | none => laHukmKull

/-! ## ٧. الدالّة -/

/-- **ما تودِعه المساراتُ الثلاثة، من النصّ.** -/
def masaratKalimat (ws : List (List Char)) : Natija :=
  match ws with
  | [] => laHukmKull
  | w :: r =>
    let m := mujarrad w
    if m == "إن".toList && !w.contains 'ّ' then inn r
    else if m == "لو".toList then law r
    else if m == "لولا".toList then lawla r
    else if m == "ما".toList then ma r
    else if m == "إنما".toList then innama r
    else match mawsul ws with
      | some n => n
      | none => match atf ws with
        | some n => n
        | none => mufrada ws

def masarat (t : List Char) : Natija := masaratKalimat (qatta t)

/-! ## ٨. ما بُرهن -/

theorem irsa_muayyan (a : List Nat) (d : Bool) (k : Nat) (h : (irsa a d).1 = .muayyan k) : a = [k] ∧ d = true := by
  unfold irsa at h
  split at h
  · split at h <;> simp_all
  · simp at h

/-- **ما بعد «إنْ» لا يودَع قضيّة**: حالُ الأولى معلَّقةٌ أو «لا حكم»، والثانيةُ كذلك إن وُجدت. -/
theorem inn_la_yudi (r : List (List Char)) :
    ((inn r).j1 = .muallaqa ∨ (inn r).j1 = .laHukm) ∧ ((inn r).j2 = none ∨ (inn r).j2 = some .muallaqa) := by
  unfold inn
  split
  · simp [natijatan]
  · split <;> simp [laHukmKull]
  · simp [laHukmKull]

/-- **جوابُ «لو» لا يودَع**: الامتناعُ للشرط خاصّة. -/
theorem law_jawab_la_yudi (r : List (List Char)) : (law r).j2 = none ∨ (law r).j2 = some .laHukm := by
  unfold law
  split
  · simp [natijatan]
  · split <;> simp [laHukmKull]
  · simp [laHukmKull]

/-- **وشرطُ «لو» لا يودَع مثبتًا.** -/
theorem law_shart_la_yuthbat (r : List (List Char)) : (law r).j1 ≠ .muthbat := by
  unfold law
  split
  · simp [natijatan]
  · split <;> simp [laHukmKull]
  · simp [laHukmKull]

/-- **«لولا» بقطبين**: إن حكمت فالأولى مثبتةٌ والثانيةُ منفيّةٌ والحافّةُ امتناعٌ لوجود. -/
theorem lawla_qutb (r : List (List Char)) (h : (lawla r).j1 ≠ .laHukm) :
    (lawla r).j1 = .muthbat ∧ (lawla r).j2 = some .manfi ∧ (lawla r).haffa = .imtinaLiwujud := by
  unfold lawla at h ⊢
  split
  · simp [natijatan]
  · rename_i hn; simp [hn, laHukmKull] at h

/-- **«ما» وحدها بلا حافّة**: جملةٌ واحدة أو «لا حكم». -/
theorem ma_la_haffa (r : List (List Char)) : (ma r).j2 = none ∧ ((ma r).haffa = .laHaffa ∨ (ma r).haffa = .laHukm) := by
  unfold ma
  split <;> split <;> simp [natijaWahida, laHukmKull]

/-- **«إنما» لا تودِع حصرًا**: جملةٌ واحدةٌ بحالها. -/
theorem innama_wahida (r : List (List Char)) : (innama r).j2 = none := by
  unfold innama
  split <;> simp [natijaWahida, laHukmKull]

/-- **الصلةُ لا تودَع قضيّة**: قيدٌ أو «لا حكم». -/
theorem mawsul_sila_la_tudi (ws : List (List Char)) (n : Natija) (h : mawsul ws = some n) :
    n.j2 = some .qayd ∨ n.j2 = some .laHukm := by
  unfold mawsul at h
  simp only [Option.bind_eq_some_iff] at h
  obtain ⟨i, _, h⟩ := h
  split at h
  · simp at h
  · split at h <;> (simp at h; subst h; simp)

/-- **ومرساها الموصولُ نفسُه**: كلمةٌ معيَّنة. -/
theorem mawsul_marsa (ws : List (List Char)) (n : Natija) (h : mawsul ws = some n) : ∃ k, n.marsa = .muayyan k := by
  unfold mawsul at h
  simp only [Option.bind_eq_some_iff] at h
  obtain ⟨i, _, h⟩ := h
  split at h
  · simp at h
  · split at h <;> (simp at h; subst h; exact ⟨_, rfl⟩)

end Nizam.MasaratNass
