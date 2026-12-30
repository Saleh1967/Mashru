import Jisr.IlalIdgham
import Jisr.Tahlil
import Madlul.JidhrMashhud

/-!
# الفعلُ المولَّد: قراءةُ اللفظ فعلًا من الجدول الجامع للأوزان، بلا معجمٍ للأفعال

حاجةُ `Nizam/IdaaNass.lean` (ما تودِعه الجملةُ في المعرفة؛ الطلبُ والنطاقُ هناك): أن يُعرف الفعلُ من لفظه وحده، بزمنه وفاعله وبنائه، في الأوزان كلِّها.

**القراءة.** لكلّ صفِّ فعلٍ في الجدول الجامع المختوم (`Jisr.AwzanJami.jadwal`، أبوابُه 20–33) ولكلّ لاحقةٍ من لواحق زمنه ينتهي بها اللفظ: يُقترح الجذرُ
بمحاذاة ما قبل اللاحقة للوزن (`muqtaraha`)، ثمّ **لا يُقبل إلّا إن ولّد الصفُّ على ذلك الجذر بتلك اللاحقة اللفظَ بعينه** بتحويلات الإعلال والإدغام
(`Jisr.IlalIdgham.suwar`؛ `yuwallid`). فلا قراءةَ إلّا بصفّها وجذرها ولاحقتها، يولّدها المرءُ بيده فتخرج اللفظ (`Jisr/FilBurhan.lean`: `afal_muwallad`)، ولا يفوت
ممّا يُقترح ويجيزه `mumkin` شيءٌ يولّده الجدول (`afal_tamm`).

**التعيينات (البنّاء)، بأسانيدها حيث لها سند:**
- **الجذرُ المشهود** عنوانٌ في اللسان أو في المقاييس، المختومَين (`fiMujam`)، والهمزةُ فيه همزةٌ أو ألف (`jidhrMashhud`). وما لا جذرَ له مشهودًا يُقرأ بجذره ببُعد 1 (`afal`):
  الغيابُ عن المعجم ليس امتناعًا.
- **زمنُ الصفّ من آخر وزنه** (`zamanSaff`)؛ وما خالف آخرُه زمنَ بابه لا يُقرأ عليه.
- **ثلاثٌ زِيدت على التحويلات من أسانيدها:** فتحُ العين الحلقيّة فيما حُذفت واوُه (`fathHalqi`)، والضمُّ المخلص في الأجوف المبنيّ للمفعول ببُعد 1 (`dammMukhlas`)، ومنعُ
  البابين اللذين لا يأتي عليهما الأجوف (`babAjwaf`).
- **ما يُجتنب للّبس** لا يُقرأ (`yujtanab`)؛ و**ما يحتاج بابَ الفعل** ولا يحمله اللفظُ أبعدُ بواحد (`yahtajBab`: «قَالُوا» أمرًا)، إلّا عشرةَ جذورٍ نُصّ على بابها
  (`mudariBilFath`: «خَافُوا» ماضٍ وأمر)؛ والناقصُ اللام أبعدُ بواحدٍ حيث معه غيرُه.
- **الناسخ** من أخوات «كان» بصيغته (`nasikhSigha`).
- **شرطان رخيصان قبل التوليد** (`mumkin`)، لكلفة الحساب وحدها: يُسقطان جذرًا يُقدَّر أنّ الصفَّ لا يولّد عليه اللفظ؛ ولا مبرهنةَ أنّهما لا يُسقطان مولَّدًا.

**حدُّه:** لا نونَ توكيد؛ ولا فعلَ جامدًا سوى «ليس» (`laysa`) وما وقع على الجدول؛ والاقتراحُ بخانة أصلٍ واحدةٍ ساقطةٍ لا بأكثر («قِ»، «فِ» لا يُقرآن)؛ و`babAjwaf` يمنع بابين ولا
يعيّن البابَ المسموع، فـ«يَخُوفُ» تُقرأ. والحكمُ على خلايا الكلمة كما يقرؤها القارئ (`Dal.QiraaTahsil`)، فلا يفرّق ما لا تفرّقه.
-/

namespace Jisr.FilMuwallad

set_option autoImplicit false

open Dal Jisr.Tahlil
open SLGE.Maqam (Feat)
open Jisr.TanahiMufrad (Khana)
open Jisr.AwzanJami (Saff jadwal biakhir)

/-! ## ١. صفوفُ الفعل من الجدول الجامع -/

/-- حالُ الخانة. -/
def hal : Khana → Nat
  | .asl _ h => h.val
  | .zaid _ h => h.val

/-- زمنُ باب الفعل: 0 ماضٍ، 1 مضارع، 2 أمر؛ والبابُ 33 فيه الثلاثة. -/
def zamanBab (b : Nat) : Nat :=
  if b == 20 || b == 21 || b == 25 || b == 26 || b == 27 || b == 31 then 0
  else if b == 22 || b == 23 || b == 28 || b == 29 || b == 32 then 1
  else if b == 24 || b == 30 then 2 else if b == 33 then 3 else 9

/-- زمنُ الصفّ: الماضي آخرُه مفتوح، والمضارعُ مضموم، والأمرُ ساكن؛ وما خالف آخرُه زمنَ بابه (الملحقُ بحرف علّة) لا يُقرأ عليه (9). -/
def zamanSaff (s : Saff) : Nat :=
  match s.wazn.getLast? with
  | some k =>
    let z := if hal k == 0 then 0 else if hal k == 1 then 1 else if hal k == 3 then 2 else 9
    if zamanBab s.bab == 3 || zamanBab s.bab == z then z else 9
  | none => 9

/-- صفوفُ زمنٍ بعينه (أبوابُ الأفعال 20–33). -/
def sufuf (z : Nat) : List Saff := jadwal.filter fun s => 20 ≤ s.bab && zamanSaff s == z

/-- بابُه مبنيٌّ للمفعول. -/
def babMajhul (s : Saff) : Bool := s.bab == 21 || s.bab == 23 || s.bab == 27 || s.bab == 29 || (s.bab == 33 && zamanSaff s != 2)

/-- أوّلُه همزةُ وصل: زائدةٌ مكسورة، أو مضمومةٌ وثالثُ الوزن مضموم، وثانيه ساكن؛ والمضارعُ لا وصلَ فيه. -/
def biWasl (z : Nat) : List Khana → Bool
  | .zaid c h :: x :: y :: _ => z != 1 && c.val == 0 && hal x == 3 && (h.val == 2 || (h.val == 1 && hal y == 1))
  | _ => false

/-! ## ٢. اقتراحُ الجذر -/

/-- ما يحتمله حاملُ الأصل في اللفظ: المعتلُّ واوٌ أو ياء (أو همزة)، والتاءُ فاءً واوٌ أو ياءٌ أو همزة (الافتعال). -/
def asliyya (i c : Nat) : List Nat :=
  if c == 2 || c == 28 || c == 11 then (if i == 2 then [28, 11] else [28, 11, 0])
  else if c == 18 && i == 0 then [18, 28, 11, 0] else [c]

/-- الزائدُ في اللفظ بعينه، وتاءُ الافتعال طاءٌ أو دالٌ أو من جنس ما قبلها. -/
def zaidYuwafiq (c a : Nat) : Bool := c == a || (c == 18 && (a == 16 || a == 17 || a == 21 || a == 12 || a == 23 || a == 24 || a == 22))

/-- المحاذاةُ بالموضع. -/
def muhadhat : List Khana → List Nat → Option (List (Nat × List Nat))
  | [], [] => some []
  | .zaid c _ :: w, a :: b => if zaidYuwafiq c.val (a / 4) then muhadhat w b else none
  | .asl i _ :: w, a :: b => (muhadhat w b).map ((i, asliyya i (a / 4)) :: ·)
  | _, _ => none

/-- الوزنُ بلا خانة أصلٍ واحدةٍ سقطت، وما يحتمله الساقط. -/
def naqs : List Khana → List (List Khana × (Nat × List Nat))
  | [] => []
  | k :: w =>
    (match k with | .asl i _ => [(w, (i, if i == 0 then [28, 0] else [28, 11]))] | _ => []) ++
    (naqs w).map fun (w', l) => (k :: w', l)

def dakk (k : Nat) (l : List (Nat × List Nat)) : List (List Nat) :=
  (List.range k).foldr (fun i acc => ((l.lookup i).getD []).flatMap fun a => acc.map (a :: ·)) [[]]

/-- الجذورُ المقترحة لجذعٍ على وزن. -/
def muqtaraha (k : Nat) (w : List Khana) (b : List Nat) : List (List Nat) :=
  if w.length == b.length then ((muhadhat w b).map (dakk k)).getD []
  else if w.length == b.length + 1 then
    ((naqs w).flatMap fun (w', l) => ((muhadhat w' b).map fun m => dakk k (l :: m)).getD []).eraseDups
  else []

/-! ## ٣. الحكم: التوليدُ يعيد اللفظَ بعينه -/

/-- اللفظُ بلا همزة وصله. -/
def bilaHamza (y : List Nat) : List Nat :=
  match y with
  | a :: b :: t => if (a == kh 0 2 || a == kh 0 1) && sakin b then b :: t else y
  | _ => y

/-- حرفُ حلق: الهمزةُ والهاءُ والعينُ والحاءُ والغينُ والخاء. -/
def halqi (c : Nat) : Bool := c == 0 || c == 1 || c == 3 || c == 4 || c == 5 || c == 6

/-- **فتحُ عين ما فاؤُه واوٌ محذوفة** وعينُه أو لامُه حلقيّة: «وطئت ووطىء يطأ ووسع يسع»، «ولكنهم فتحوا يفعل وأصله»
«الكسر»، «ومثله وضع يضع» (الكتاب س16433–16435)؛ والتحويلاتُ تُخرج المكسورَ وحده. -/
def fathHalqi (z : Nat) (s : Saff) (r y : List Nat) : List (List Nat) :=
  if r.getD 0 0 == 28 && (halqi (r.getD 1 9) || halqi (r.getD 2 9)) && (s.bab == 22 || s.bab == 24) then
    let i := if z == 1 then 1 else 0
    if (y.getD i 0) % 4 == 2 then [y.modify i (· - 2)] else []
  else []

/-- **الضمُّ المخلص في الأجوف المبنيّ للمفعول** (القطر س244: «ولك في نحو قال وباع الكسر مخلصا ومشما ضما والضم مخلصا»): «قُولَ»، «بُعْتُ». -/
def dammMukhlas (s : Saff) (r y : List Nat) : List (List Nat) :=
  if s.bab == 21 && (r.getD 1 0 == 28 || r.getD 1 0 == 11) then
    match y with
    | a :: b :: t => if a % 4 == 2 then (if b == kh 11 3 then [(a - 1) :: kh 28 3 :: t] else if sakin b then [(a - 1) :: b :: t] else []) else []
    | _ => []
  else []

/-- **بابُ الأجوف** (الكتاب س19911–19915: «وإذا قلت يفعل من قلت قلت يقول»، «وإذا قلت يفعل من بعت قلت يبيع ألزموه يفعل»، «وأما يفعل من» «خفت وهبت فإنه يخاف ويهاب»): الواويُّ لا يُكسر مضارعُه، واليائيُّ لا يُضمّ. -/
def babAjwaf (s : Saff) (r : List Nat) : Bool :=
  !((s.bab == 22 || s.bab == 24) && r.getD 2 0 != 28 && r.getD 2 0 != 11 && s.wazn.any fun
    | .asl i h => i == 1 && ((h.val == 2 && r.getD 1 0 == 28) || (h.val == 1 && r.getD 1 0 == 11))
    | _ => false)

/-- صورُ الصفّ على الجذر، بآخرٍ حالتُه `h` ولاحقةٍ `t`: الثلاثيُّ بتحويلات الإعلال والإدغام، والرباعيُّ بأصله. -/
def suwarSaff (z : Nat) (s : Saff) (h : Fin 4) (t r : List Nat) : List (List Nat) :=
  let w := biakhir h s.wazn
  (if s.usul == 3 then (Jisr.IlalIdgham.suwar true w r t).map (·.1) else [Jisr.TanahiMufrad.kalima [] w r t]).map
    fun y => if biWasl z s.wazn then bilaHamza y else y

/-- **الصفُّ على الجذر يُخرج اللفظَ `x`:** بصورته، أو بفتح عينه الحلقيّ؛ و`lugha` بالضمّ المخلص وحده. -/
def yuwallid (lugha : Bool) (z : Nat) (s : Saff) (h : Fin 4) (t x r : List Nat) : Bool :=
  babAjwaf s r && (suwarSaff z s h t r).any fun y =>
    if lugha then (dammMukhlas s r y).contains x else y == x || (fathHalqi z s r y).contains x

/-! ## ٤. لواحقُ الفعل -/

/-- لاحقةٌ: خلاياها، وحالُ آخر الجذع قبلها، والسماتُ بها، والحالاتُ التي تصلح لها (للمضارع). -/
structure Lahiqa where
  t : List Nat
  h : Fin 4
  ft : List Feat
  hs : List Nat := []

/-- لواحقُ الماضي (القطر س55–56: «وبناؤه على الفتح كضرب، إلا مع واو» «الجماعة فيضم»، «والضمير المرفوع المتحرك فيسكن»)، ومعها «تُمُو» قبل ضميرٍ متّصل. -/
def lawahiqMadi (damir : Bool) : List Lahiqa :=
  [⟨[], 0, [(3, 0, 0)], []⟩, ⟨[kh 18 3], 0, [(3, 1, 0)], []⟩, ⟨[kh 2 3], 0, [(3, 0, 1)], []⟩,
   ⟨[kh 18 0, kh 2 3], 0, [(3, 1, 1)], []⟩, ⟨[kh 28 3], 1, [(3, 0, 2)], []⟩, ⟨[kh 14 0], 3, [(3, 1, 2)], []⟩,
   ⟨[kh 18 0], 3, [(2, 0, 0)], []⟩, ⟨[kh 18 2], 3, [(2, 1, 0)], []⟩, ⟨[kh 18 1, kh 27 0, kh 2 3], 3, [(2, 0, 1)], []⟩,
   ⟨[kh 18 1, kh 27 3], 3, [(2, 0, 2)], []⟩, ⟨[kh 18 1, kh 14 3, kh 14 0], 3, [(2, 1, 2)], []⟩, ⟨[kh 18 1], 3, [(1, 0, 0)], []⟩,
   ⟨[kh 14 0, kh 2 3], 3, [(1, 0, 2)], []⟩] ++
  if damir then [⟨[kh 18 1, kh 27 1, kh 28 3], 3, [(2, 0, 2)], []⟩] else []

/-- لواحقُ المضارع بسابقته: ي للغائب، وت للمخاطب والغائبة، والهمزةُ والنونُ للمتكلّم. -/
def lawahiqMudari (p : Nat) : List Lahiqa :=
  let c := p / 4
  let m := if c == 11 then [(3, 0, 0)] else if c == 18 then [(2, 0, 0), (3, 1, 0)] else if c == 0 then [(1, 0, 0)] else [(1, 0, 2)]
  [⟨[], 1, m, [1]⟩, ⟨[], 0, m, [0]⟩, ⟨[], 3, m, [3]⟩] ++
  if c == 11 || c == 18 then
    let y := c == 11
    [⟨[kh 28 3, kh 14 0], 1, [(if y then 3 else 2, 0, 2)], [1]⟩, ⟨[kh 28 3], 1, [(if y then 3 else 2, 0, 2)], [0, 3]⟩,
     ⟨[kh 2 3, kh 14 2], 0, if y then [(3, 0, 1)] else [(2, 0, 1), (3, 1, 1)], [1]⟩,
     ⟨[kh 2 3], 0, if y then [(3, 0, 1)] else [(2, 0, 1), (3, 1, 1)], [0, 3]⟩,
     ⟨[kh 14 0], 3, [(if y then 3 else 2, 1, 2)], [0, 1, 3]⟩] ++
    if y then [] else [⟨[kh 11 3, kh 14 0], 2, [(2, 1, 0)], [1]⟩, ⟨[kh 11 3], 2, [(2, 1, 0)], [0, 3]⟩]
  else []

/-- لواحقُ الأمر (القطر س58–61: «ونحو قوما»، «وقوموا وقومي فعلى حذف النون»). -/
def lawahiqAmr : List Lahiqa :=
  [⟨[], 3, [(2, 0, 0)], []⟩, ⟨[kh 28 3], 1, [(2, 0, 2)], []⟩, ⟨[kh 2 3], 0, [(2, 0, 1)], []⟩,
   ⟨[kh 11 3], 2, [(2, 1, 0)], []⟩, ⟨[kh 14 0], 3, [(2, 1, 2)], []⟩]

/-! ## ٥. قراءاتُ الفعل -/

/-- أوّلُ وزن المضارع سابقتُه بحركتها. -/
def awwalYuwafiq (z : Nat) (w : List Khana) (x : List Nat) : Bool :=
  z != 1 || match w.head?, x.head? with
    | some (.zaid c h), some a => a == 4 * c.val + h.val
    | _, _ => false

/-- عنوانٌ في اللسان المختوم (`Jisr.Tahlil.mashhud`)، أو ثلاثيٌّ في المقاييس المختومة (`Madlul.JidhrMashhud.fiMaqayis`). -/
def fiMujam (r : List Nat) : Bool := mashhud r || Madlul.JidhrMashhud.fiMaqayis r

/-- **الجذرُ مشهود:** عنوانٌ في أحد المعجمين، والهمزةُ فيه همزةٌ أو ألف (يُرمَّز واوًا: `Jisr.Tahlil.asl`). -/
def jidhrMashhud (r : List Nat) : Bool :=
  (r.foldr (fun c acc => (if c == 0 then [0, 28] else [c]).flatMap fun a => acc.map (a :: ·)) [[]]).any fiMujam

/-- لامُ الجذر حرفُ علّة. -/
def naqis (r : List Nat) : Bool := r.getLast?.any fun c => c == 28 || c == 11

/-- **شرطان رخيصان قبل التوليد:** آخرُ الجذع `b` على حال لاحقته `h`، إلّا أن تكون اللامُ حرفَ علّة أو يُدغم الساكنُ فيُحرَّك؛ والماضي بلا لاحقةٍ لا
يسقط منه أصل. (تعيينٌ لا مبرهنةَ أنّه لازم للتوليد.) -/
def mumkin (z : Nat) (w : List Khana) (h : Fin 4) (t b r : List Nat) : Bool :=
  ((b.getLast?.any fun a => a % 4 == h.val) || naqis r || (h == 3 && mudaaf b)) && !(z == 0 && t.isEmpty && b.length != w.length)

/-- الجذورُ التي تولّد اللفظَ على صفٍّ بلاحقة؛ و`kull` أتُقبل غيرُ المشهودة. -/
def judhurSaff (lugha kull : Bool) (z : Nat) (s : Saff) (h : Fin 4) (t x : List Nat) : List (List Nat) :=
  if !awwalYuwafiq z s.wazn x then [] else
  let w := if biWasl z s.wazn then s.wazn.tail else s.wazn
  let b := x.take (x.length - t.length)
  (muqtaraha s.usul w b).filter fun r => mumkin z w h t b r && (kull || jidhrMashhud r) && yuwallid lugha z s h t x r

/-- صيغةُ الصفّ من صيغ الثلاثيّ: 1 المجرّد، و4 أَفْعَلَ، و7 اِنْفَعَلَ، و0 سواها. -/
def sigha (z : Nat) : List Khana → Nat
  | [.asl _ _, .asl _ _, .asl _ _] => if z == 0 then 1 else 0
  | [.zaid _ h, .asl i _, .asl j _, .asl _ _] => if i == 0 && j == 1 then (if z == 1 then (if h.val == 0 then 1 else 4) else if h.val == 0 then 4 else 1) else 0
  | [.zaid _ _, .zaid c _, .asl _ _, .asl _ _, .asl _ _] => if c.val == 14 then 7 else 0
  | _ => 0

/-- **أخواتُ «كان» بصيغها** (القطر س170–174: «كان وأمسى وأصبح وأضحى وظل وبات ومازال وما فتئ وما انفك وما برح» «وما دام»، و«صار» من
«وتختص الخمسة الأول بمرادفة صار»)؛ و«ليس» في `laysa`. -/
def nasikhSigha : List (Nat × List Nat) :=
  [(1, [8, 28, 14]), (1, [26, 11, 18]), (1, [21, 11, 15]), (1, [22, 13, 13]), (1, [19, 28, 13]), (1, [19, 11, 13]), (1, [26, 15, 4]),
   (1, [25, 18, 0]), (1, [17, 28, 27]), (4, [21, 26, 4]), (4, [12, 4, 28]), (4, [12, 4, 11]), (4, [27, 20, 28]), (4, [27, 20, 11]), (7, [25, 8, 8])]

/-- **فعلٌ مقروء:** زمنُه (0 ماضٍ، 1 مضارع، 2 أمر) وسمتُه وحالاتُه، وأمبنيٌّ للمفعول، وأناقصُ اللام، وأيكون ناسخًا، وجذورُه، وبُعدُه. -/
structure Fil where
  z : Nat
  ft : Feat
  hs : List Nat
  majhul : Bool
  naqis : Bool
  nasikh : Bool
  /-- على لغة الضمّ المخلص. -/
  lugha : Bool
  judhur : List (List Nat)
  /-- صفوفُه في الجدول. -/
  sufuf : List Nat
  mashhud : Bool
  bud : Nat := 0
deriving DecidableEq, Repr

/-- **لا يتعدّى بصيغته:** اِنْفَعَلَ في صفوفه كلِّها، فلا يلحقه ضميرٌ منصوب: «ليس في الكلام انفعلته» (الكتاب س16662، من «باب ما لا يجوز فيه فعلته»). -/
def infial (f : Fil) : Bool := f.sufuf.all fun n => jadwal.any fun s => s.raqm == n && sigha 0 s.wazn == 7

/-- يضمّ قراءةً إلى ما وافقها في الزمن والسمة والبناء. -/
def damm (q : Fil) : List Fil → List Fil
  | [] => [q]
  | y :: l => if y.z == q.z && y.ft == q.ft && y.majhul == q.majhul && y.naqis == q.naqis && y.lugha == q.lugha then
      { y with hs := y.hs ++ q.hs.filter (!y.hs.contains ·), judhur := y.judhur ++ q.judhur.filter (!y.judhur.contains ·),
               sufuf := y.sufuf ++ q.sufuf.filter (!y.sufuf.contains ·), nasikh := y.nasikh || q.nasikh } :: l
    else y :: damm q l

/-- قراءةٌ على صفٍّ بلاحقةٍ بجذورها، لكلّ سمةٍ تحملها اللاحقة. -/
def filSaff (kull : Bool) (z : Nat) (s : Saff) (l : Lahiqa) (lugha n : Bool) (rs : List (List Nat)) : List Fil :=
  if rs.isEmpty then [] else l.ft.map fun f =>
    { z := z, ft := f, hs := l.hs, majhul := babMajhul s, naqis := n, lugha := lugha, judhur := rs, sufuf := [s.raqm], mashhud := !kull,
      nasikh := !babMajhul s && rs.any fun r => nasikhSigha.contains (sigha z s.wazn, r) }

/-- القراءاتُ على صفٍّ بلاحقة. -/
def qiraatSaff (kull : Bool) (z : Nat) (x : List Nat) (l : Lahiqa) (s : Saff) : List Fil :=
  let rs := judhurSaff false kull z s l.h l.t x
  filSaff kull z s l false false (rs.filter (!naqis ·)) ++ filSaff kull z s l false true (rs.filter (naqis ·)) ++
    if s.bab == 21 then filSaff kull z s l true false (judhurSaff true kull z s l.h l.t x) else []

/-- القراءاتُ في زمنٍ بلواحقه التي ينتهي بها اللفظ. -/
def qiraatZ (kull : Bool) (z : Nat) (ls : List Lahiqa) (x : List Nat) : List Fil :=
  (ls.filter fun l => l.t.length + 2 ≤ x.length && endsWith x l.t).flatMap fun l => (sufuf z).flatMap (qiraatSaff kull z x l)

/-- لواحقُ الزمن في اللفظ: والمضارعُ بحرفٍ من «نأيت» أوّلَه. -/
def lawahiqZ (damir : Bool) (x : List Nat) (z : Nat) : List Lahiqa :=
  if z == 0 then lawahiqMadi damir
  else if z == 1 then (match x.head? with
    | some p => if p / 4 == 11 || p / 4 == 18 || p / 4 == 0 || p / 4 == 14 then lawahiqMudari p else []
    | none => [])
  else lawahiqAmr

/-- كلُّ ما يولّده الجدول، في الأزمنة الثلاثة. -/
def kullFil (damir kull : Bool) (x : List Nat) : List Fil :=
  [0, 1, 2].flatMap fun z => qiraatZ kull z (lawahiqZ damir x z) x

/-- ما يولّده الجدولُ مجموعًا: القراءتان المتّفقتان في الزمن والسمة والبناء واحدةٌ بجذورهما. -/
def majmua (damir kull : Bool) (x : List Nat) : List Fil := (kullFil damir kull x).foldl (fun l q => damm q l) []

/-- صفُّ أمر الثلاثيّ مفتوحَ العين (ءِفْعَلْ). -/
def amrMaftuh (s : Nat) : Bool := jadwal.any fun x => x.raqm == s && x.bab == 24 && x.wazn.any fun | .asl i h => i == 1 && h.val == 0 | _ => false

/-- **ما يُجتنب للّبس** (الألفية س337: «وإن بشكل خيف لبس يجتنب»): المبنيُّ للمفعول من الماضي حيث صورتُه صورةُ المبنيّ للفاعل من جذره. -/
def yujtanab (l : List Fil) (f : Fil) : Bool :=
  f.z == 0 && f.majhul && l.any fun g => g.z == 0 && !g.majhul && g.ft == f.ft && f.judhur.all g.judhur.contains

/-- **جذورٌ من الأجوف والمضعَّف نُصّ على أنّ مضارعَها بالفتح**، فصورةُ الأمر منها صورةُ الماضي: خاف وهاب (الكتاب س19914–19915: «وأما يفعل من»
«خفت وهبت فإنه يخاف ويهاب»)، ومن اللسان: «نام ينام» (س242083)، و«نال ينال» (س218138)، و«شاء يشاء» (س3465)، و«حار بصره يحار» (س79911)،
و«عاف الشيء يعافه» (س169387)، و«مسسته، بالكسر، أمسه» (س120134)، و«مصصت الشيء، بالكسر، أمصه» (س129247)، و«والأمر منه عض واعضض» (س132758).
وليست حاصرة. -/
def mudariBilFath : List (List Nat) :=
  [[6, 28, 25], [1, 11, 26], [14, 28, 27], [14, 11, 13], [10, 11, 0], [4, 11, 15], [3, 11, 25], [27, 20, 20], [27, 21, 21], [3, 12, 12]]

/-- **ما يحتاج بابَ الفعل، ولا يحمله اللفظ:** الأمرُ على ءِفْعَلْ وحده حيث صورتُه صورةُ الماضي («قَالُوا» أمرًا)، إلّا ما نُصّ على فتح مضارعه («خَافُوا»). -/
def yahtajBab (l : List Fil) (f : Fil) : Bool :=
  f.z == 2 && f.sufuf.all amrMaftuh && !f.judhur.any mudariBilFath.contains && l.any fun g => g.z == 0 && !g.majhul

/-- **قراءاتُ اللفظ فعلًا:** ما يولّده الجدولُ من جذرٍ مشهود؛ فإن لم يكن فمن جذرٍ غيرِ مشهود، ببُعد 1. وناقصُ اللام ومعه غيرُه بُعدُه 1، وكذلك ما
يحتاج بابَ الفعل، والضمُّ المخلص (الكتاب س19922–19923: «وهذه اللغات دواخل على قيل» «وبيع وخيف وهيب والأصل الكسر»). و`damir` أبعده ضميرٌ متّصل. -/
def afal (damir : Bool) (x : List Nat) : List Fil :=
  let (b, l) := match majmua damir false x with
    | [] => (1, majmua damir true x)
    | l => (0, l)
  let l := l.filter fun f => !yujtanab l f
  l.map fun f => { f with bud := b + (if f.naqis && l.any (!·.naqis) then 1 else 0) + (if yahtajBab l f then 1 else 0) + if f.lugha then 1 else 0 }

/-- صورُ «ليس»: «لَيْسَ» و«لَسْـ» بلواحق الماضي. -/
def laysa : List (List Nat) :=
  (lawahiqMadi true).map fun l => (if l.h == 3 then [kh 13 0, kh 20 3] else [kh 13 0, kh 11 3, kh 20 l.h.val]) ++ l.t

end Jisr.FilMuwallad
