import Nizam.Rabt
import Jisr.FilMuwallad
import Jisr.QawaidJadwal
import Jisr.AdawatJadwal

/-!
# ما تودِعه الجملةُ في المعرفة: من نصّها المشكول إلى ما أخبر به لفظُها

**الطلب.** رسالةُ المالك (2026-12-29، 23:24 بتوقيت عمّان؛ لفظُها ووقتُها من ملخّص الجلسة بعد ضغطها):
«يأتي التغييرُ من النصّ نفسِه: ما الذي تودِعه الجملةُ في المعرفة؟ لم يُبنَ  يجب ان تبنيه»
وصدرُها إلى «لم يُبنَ» بندٌ من جواب البنّاء ألصقه، ولفظُه هو «يجب ان تبنيه». والتصميمُ قرارُ البنّاء، والمواصفةُ وحالاتُها ضابطٌ مجمَّد دُفع قبل هذه الشفرة
(`tahaqquq/dawabit/wadaa/`؛ والنتيجةُ في `Nizam/IdaaQiyas.lean`).

**الدالّة** `idaa : List Char → Hukm` تأخذ نصَّ الجملة وحده وتُخرج واحدًا من ثلاثة: **تودِع** بقوّةٍ (مثبت، منفيّ) وزمنٍ (مضى، حالٌ أو مستقبل، مستقبل، لا ذكر) وقائمةِ علاقاتٍ من ثمانٍ
أطرافُها كلماتُ النصّ بأرقامها وضمائرُه؛ أو **لا تودِع** بسببه (أمر، نهي، استفهام، تنبيه، تعليق، مردود)؛ أو **لا حكم**. ومراحلُها:
1. السببُ الذي يُخرج الجملةَ من الخبر بكلمتها الأولى (`sababAwwal`).
2. قراءةُ الكلمات (`Dal.QiraaTahsil`، ولامُ التعريف المكسورةُ قبل همزة الوصل على أصلها: `rasmLam`)، ومعها ما تسقطه الخلايا من الرسم: التنوينُ بعلامته و«ال» و«ى» (`alfaz`، `Lafz`).
3. قراءاتُ كلّ كلمةٍ ببُعدها (`badail`): الفعلُ من الجدول الجامع للأوزان (`Jisr.FilMuwallad.afal`)، والاسمُ والحرفُ من `Jisr.Tahlil`، والكلمةُ خارجَ المجال من جدولَي الأدوات والأسماء
   الستّة المختومين؛ ثمّ قراءاتُ الجملة (`jumal`) في نسخها (`nusakh`: بنفسها، وبعد «قد»، وبعد «سوف» والسين، و«لمّا»).
4. لكلّ قراءةٍ بنيتُها ومرشَّحوها وحكمُ إعرابها من `Jisr.Tahlil` نفسِها (`bunya`، `murashshahunBunya`، `hukmIrab`)، وما تحمله (`nazar`).
5. القراءاتُ الباقية ما حمل شيئًا بأدنى البُعد (`baqiya`)، والحكمُ جمعُها (`jamia`): المثبتُ ما اتّفقت عليه كلُّها.

والبراهينُ في `Nizam/IdaaBurhan.lean`، وشواهدُها في `Nizam/IdaaShawahid.lean`، والوصلُ بالتغيير المعرفيّ في `Nizam/IdaaTaghyir.lean`.

**التعيينات (البنّاء)، سوى ما في المواصفة، بأسماء تعريفاتها.** كُتبت قبل أن تُقرأ الحالات، وسندُ ما له سندٌ عند تعريفه.
- **البُعد** يرتّب القراءات: 0 لوجهٍ من جذرٍ مشهودٍ على وزنٍ من الجدول، ويزيد حيث الوجهُ أبعد؛ وتُجمع أبعادُ الكلمات، ولا يُجمع إلّا ما حمل شيئًا بأدناها (`baqiya`). و**«مردودة»** حيث رُدّ كلُّ
  ما نُظر فيه بأدنى البُعد وبالذي يليه، ولا قراءةَ صحيحةً أبعدَ من ذلك بفعلٍ خارج المجال (`idaaKalimat`). و**قراءتان مثبتتان مختلفتا الزمن** «لا حكم» (`jamia`)؛ والمواصفةُ ساكتة. وما يردّه قانونُ الدالّ المعلَن وحده (تجاورُ حرفين من مخرجٍ في الوصل)
  لا يُسمّى مردودًا (`hukmIrab`).
- **الفعل:** تعييناتُه في `Jisr/FilMuwallad.lean`؛ والمبنيُّ للمفعول بضميرٍ منصوبٍ أبعدُ بواحد (`filDamir`)؛ والناقصُ اللام والناسخُ خارجَ المجال، ولا يُخرجان الجملةَ إلّا حيث يحمل التركيبُ شيئًا بفعلٍ
  مكانَهما (`nazar`، `nasikhMuhtamal`).
- **الاسم:** بُعدُه بوزنه في الجدول الجامع (`budIsm`)، ومعه فَيْعِل وفاعلُ المضعَّف وعِلَة ممّا فاؤه واو، وليست فيه (`fayil`، `faal`، `ilah`)؛ وما لا يقع أصلُه على الجدول بأعيانه (`asmaMufrada`، `bilaLam`)؛ وتسعةٌ أوّلُها كافٌ أو لامٌ أو باء
  ليست جارًّا واسمًا (`asmaKamila`)؛ والأسماءُ الستّة (`ismSitta`)؛
  وما نونُه من بنائه لا علامةُ تثنيةٍ ولا جمع (`ismNun`، `budNun`)؛ والمجموعُ بألفٍ وتاء (`ismQ`، `jamTaa`، `taaAsliyya`)؛ و«لَدَى» والظروفُ لا تُرفع (`ismQ`، `zarf`)؛ وما بلا «ال» ولا تنوينٍ ولا وزنٍ
  مشهود، أو على وزنٍ يُمنع من الصرف، قد يكون غيرَ ما قُرئ (`majhula`).
- **الأعلام:** اللفظُ لا يحمل أعلمٌ الاسمُ أم نكرة؛ فالمبتدأُ المنوَّنُ أو المضافُ إلى منوَّنٍ (`mudafNakira`، ومنه «كُلُّ رَجُلٍ») خارجَ الأشكال، إلّا خمسةً يسمّيها النطاقُ والمودَعات (`aalam`)،
  وثمانيةً ممنوعةً من الصرف بأعيانها (`aalamMamnua`).
- **الموازنةُ بين قراءات الكلمة** عشرُ قواعدَ بأرقامها عند `muwazana`؛ ولا يُقرأ فعلٌ من جذرٍ غيرِ مشهودٍ وللكلمة وجهٌ بلا بُعد، ولا اسمٌ لا وزنَ له ولها اسمٌ بلا بُعد.
- **الموضع** (`Siyaq`، `qiraatKalima`): لا فعلَ ولا جارَّ متّصلًا بعد حرف جرٍّ مفرد؛ ولا اسمَ بياء المتكلّم بعد حرفٍ يدخل على الفعل وللكلمة قراءةُ فعل؛ وآخرُ الكلمة قبل همزة وصلٍ يُقرأ محرَّكًا وأصلًا
  (`qablTahrik`، `yaqbalTahrik`)؛ ولا تُقرأ الكلمةُ مضافةً إلى ما لا يصلح مجرورًا ولها قراءةٌ بضميرٍ متّصل (`jarrBaad`)؛ ولا بضمير جمعٍ محرَّك الميم إلّا قبل همزة وصل (`mimMuharraka`).
- **ما يُقطع من أوّل الكلمة:** الواوُ والفاءُ من الأولى (`alaKitaba`)، و«سـ» (`nusakh`)، بزيادة واحدٍ في البُعد حيث الكلمةُ بها فعلٌ مشهود، وحيث ما بعد الواو والفاء لفظٌ قائمٌ بنفسه لا تُقرأ الكلمةُ إلّا بقطعهما
  (`qaimBaad`: «وَأَنَا»، «فَفِي»)؛ والهمزةُ، والواوُ والفاءُ في غير الأولى، حيث لا قراءةَ مشهودةً للكلمة كلِّها ولما بعد الحرف قراءةٌ مشهودة، تُخرج الجملةَ من المجال (`harfDakhil`)؛ و«لِلَّه» جارٌّ
  واسمُه (`lillah`).
- **التركيب** (`nazarMurashshah`، `nazarTarkib`، `nazarBunya`): ثلاثةُ أسماءٍ ظاهرةٍ بعد الفعل، وما بعد القول (`filQawl`)، ومنصوبٌ في جملةٍ لا فعلَ فيها (`mansubIsmi`، `jamZarf`)، وما ليس جملةً (`qitaMin`)، والتابعُ
  المجرور (`bilaTabi`)، وواوُ القسم (`qasam`): خارجَ الأشكال لا مردودة؛ وما خبرُه ظرفٌ من المسمّاة صحيحٌ خارجَ المجال (`khabarZarf`)؛ والمنصوبُ الظاهرُ قد يتقدّم المرفوعَ بعد ضمير الفعل المنصوب (`buna`).

**حدُّه:** اللفظُ من حيث هو: لا قصدَ ولا صدقَ خبرٍ ولا معجمَ معانٍ؛ والمنصوبُ «منصوب» لا «مفعولٌ به»، ولا يُعلم أنّ حدثين في جملتين واحد. والمجالُ أشكالُ المواصفة الخمسة، وما سواها
«لا حكم». ويُقرأ من الأسماء ما تتركه المواصفةُ للمؤلّف خارجَ حالاته: الستّةُ بصفّها، والمجموعُ بألفٍ وتاء، والأعلامُ الثمانية، والمقصورُ والمنقوصُ بـ«ال» بما تحتمله حركتُهما المقدَّرة
(«جَاءَ الْفَتَى» تودِع الحدثَ وحده). ولا يُحكم في تذكيرٍ ولا تأنيث، ولا في أنّ المعرفةَ بعد المعرفة صفةٌ لا خبر («الرَّجُلُ الطَّوِيلُ» تُودِع). و«إِنْ» أوّلَ الجملة تعليقٌ ولو كانت نافية:
لا يفرّق بينهما أوّلُ اللفظ. وما كُتب على رسم المصحف بحذف حرفٍ يُنطق يُقرأ كما كُتب («يَدْعُ الدَّاعِ» مردودةٌ بجزم الفعل). وما تودِعه جملةٌ من جنس «ما الذي يحمله اللفظ» (من حيث هي)، لا «ما الذي وقع».
-/

namespace Nizam.IdaaNass

open Dal Jisr.Tahlil
open SLGE.Tarkib SLGE.Simat SLGE.Maqam SLGE.Kull

/-! ## ١. ما تودِعه الجملة: الذكرُ والعلاقةُ والقوّةُ والزمن -/

/-- الشخص: القطر س124 «وهو ما دل على متكلم أو مخاطب أو غائب». -/
inductive Shakhs | mutakallim | mukhatab | ghaib
  deriving DecidableEq, Repr

/-- الذكر: من ذُكر في اللفظ. كلمةٌ برقمها (من 1)، أو مضافٌ مع ما أُضيف إليه، أو ضميرٌ بشخصه. -/
inductive Dhikr
  | kalima (k : Nat)
  | mudaf (k x : Nat)
  | mudafDamir (k : Nat) (s : Shakhs)
  | damir (s : Shakhs)
  deriving DecidableEq, Repr

/-- العلاقاتُ الثمان؛ وحرفُ الجرّ برقم صفّه في جدول العوامل (35–42). -/
inductive Alaqa
  | hadath (k : Nat)
  | minhu (d : Dhikr)
  | naibuhu (d : Dhikr)
  | mansubuhu (d : Dhikr)
  | alayhi (s : Shakhs)
  | biharf (r : Nat) (d : Dhikr)
  | huwaHuwa (m k : Dhikr)
  | kain (r : Nat) (m j : Dhikr)
  deriving DecidableEq, Repr

inductive Quwwa | muthbat | manfi
  deriving DecidableEq, Repr

inductive Zaman | mada | halAwMustaqbal | mustaqbal | laDhikr
  deriving DecidableEq, Repr

/-- سببُ ألّا تودِع. -/
inductive Sabab | amr | nahy | istifham | tanbih | taliq | mardud
  deriving DecidableEq, Repr

/-- الحكم: تودِع بقوّةٍ وزمنٍ وقائمةِ علاقات، أو لا تودِع بسببه، أو لا حكم. -/
inductive Hukm
  | yudi (q : Quwwa) (z : Zaman) (l : List Alaqa)
  | laYudi (s : Sabab)
  | laHukm
  deriving DecidableEq, Repr

/-- ما تحمله قراءةٌ واحدةٌ للجملة: خبرٌ بعلاقاته، أو طلب، أو تركيبٌ خارج الأشكال. -/
inductive Qiraa
  | khabar (q : Quwwa) (z : Zaman) (l : List Alaqa)
  | talab (s : Sabab)
  | kharij
  deriving DecidableEq, Repr

/-! ## ٢. الكلمة: فعلُها من جدول الأوزان، واسمُها وحرفُها من `Jisr.Tahlil` -/

/-- كلمةٌ كما كُتبت: خلاياها، وأفيها علامةُ تنوين، وأكُتبت فيها «ال» (أو لامان بعد حذف ألفها)، وأبألفها، وأآخرُها «ى»، وأآخرُها «ة»: ما تسقطه الخلايا. -/
structure Lafz where
  w : Kalima
  tanwin : Bool
  al : Bool
  alif : Bool
  maqsura : Bool
  marbuta : Bool

/-- وصفُ الصيغة في وحدة الفعل (الحقلُ `saff` لا تقرؤه `Jisr.Tahlil` من وحدة الفعل): المبنيُّ للمفعول برقم بابه في جدول الأوزان. -/
def saffMajhul : Nat := 21

/-- وما لا يكون ناسخًا إلّا بعد نفي (القطر س170–171: «ومازال وما فتئ وما انفك وما برح»، «وما دام»). -/
def saffNasikh : Nat := 20

/-- جذورُ ما لا يكون ناسخًا إلّا بعد نفي. -/
def judhurBaadNafy : List (List Nat) := [[19, 28, 13], [19, 11, 13], [26, 15, 4], [25, 18, 0], [25, 8, 8], [17, 28, 27]]

/-- **وحدةُ الفعل المقروء** (`Jisr.FilMuwallad.Fil`) في موضعها. -/
def filWahda (x : List Nat) (k : Nat) (f : Jisr.FilMuwallad.Fil) : Wahda :=
  { khalaya := x, kalima := k, naw := .fil, sima := (f.z, 9, f.ft, f.z != 1), halat := f.hs, jidhr := f.mashhud, judhurQ := some f.judhur,
    saff := if f.majhul then some saffMajhul else if f.nasikh && f.judhur.any judhurBaadNafy.contains then some saffNasikh else none }

/-- وحدةٌ خارج المجال: ناقصُ اللام، أو ناسخ. -/
def kharijWahda (x : List Nat) (k : Nat) (f : Jisr.FilMuwallad.Fil) : Wahda := { filWahda x k f with naw := .kharij, jidhr := true }

/-! ### الضمائرُ المتّصلة -/

/-- ضمائرُ `Jisr.Tahlil`، ومعها نونُ النسوة («هُنَّ»، «هِنَّ»، «كُنَّ») و«هِمُ» قبل همزة وصل. -/
def damair : List (List Nat × Feat) :=
  damairMuttasila ++ [([kh 1 1, kh 14 3, kh 14 0], (3, 1, 2)), ([kh 1 2, kh 14 3, kh 14 0], (3, 1, 2)), ([kh 8 1, kh 14 3, kh 14 0], (2, 1, 2)), ([kh 1 2, kh 27 1], (3, 0, 2))]

/-- تقسيمُ الكلمة إلى ما قبل ضميرها المتّصل وضميرها. -/
def biDamir (s : List Nat) : List (List Nat × List Nat × Feat) :=
  damair.filterMap fun (p, ft) => if p.length < s.length && endsWith s p then some (s.take (s.length - p.length), p, ft) else none

/-- **قراءاتُ الخلايا فعلًا، ببُعد كلٍّ منها:** ما يولّده الجدول؛ والناقصُ اللام خارجَ المجال، والناسخُ خارجَه (إلّا ما لا يكون ناسخًا إلّا بعد نفي:
يُنظر فيه بعد التركيب، `nasikhMuhtamal`)، و«ليس». و`damirBaad`: بعده ضميرٌ منصوب، فلا يكون على اِنْفَعَلَ (`infial`). -/
def filKalima (damirBaad : Bool) (x : List Nat) (k : Nat) : List (Nat × Wahda) :=
  if Jisr.FilMuwallad.laysa.contains x then [(0, { khalaya := x, kalima := k, naw := .kharij })]
  else ((Jisr.FilMuwallad.afal damirBaad x).filter fun f => !(damirBaad && Jisr.FilMuwallad.infial f)).flatMap fun f =>
    if f.naqis then [(f.bud, kharijWahda x k f)]
    else (f.bud, filWahda x k f) ::
      if f.nasikh && !f.judhur.any judhurBaadNafy.contains then [(f.bud, kharijWahda x k f)] else []

/-- الفعلُ وحده، أو بضميره المتّصل المنصوب؛ والمبنيُّ للمفعول بضميرٍ منصوبٍ أبعدُ بواحد: لا يكون إلّا ممّا ينصب اثنين، ولا يدلّ عليه اللفظ. -/
def filDamir (s : List Nat) (k : Nat) : List (Nat × List Wahda) :=
  (filKalima false s k).map (fun (b, v) => (b, [v])) ++ (biDamir s).flatMap fun (j, p, ft) =>
    if yaMutakallim p then [] else (filKalima true j k).map fun (b, v) => (b + (if v.saff == some saffMajhul then 1 else 0), [v, damir p k ft])

/-- ولامُ الأمر قبل المضارع منه. -/
def lamFil (s : List Nat) (k : Nat) : List (Nat × List Wahda) :=
  match s with
  | c :: r => if c == kh 13 3 || c == kh 13 2 then
      ((filDamir r k).filter fun a => a.2.head?.any (·.sima.1 == 1)).map fun (b, a) =>
        (b, { khalaya := [c], kalima := k, naw := .adat, saff := some 61 } :: a)
    else []
  | [] => []

/-! ### الاسمُ على الجدول الجامع للأوزان -/

open Jisr.TanahiMufrad (Khana) in
/-- أصولُ الخلايا على الوزن (بآخرٍ مرسَل): حاملُ كلّ أصلٍ بموضعه؛ و`none` إن لم توافقه. -/
def usulAla : List Khana → List Nat → List (Nat × Nat) → Option (List (Nat × Nat))
  | [], [], acc => some acc
  | .zaid c h :: w, a :: m, acc => if a / 4 == c.val && (w.isEmpty || a % 4 == h.val) then usulAla w m acc else none
  | .asl i h :: w, a :: m, acc =>
    if w.isEmpty || a % 4 == h.val then
      match acc.lookup i with
      | some c => if c == a / 4 then usulAla w m acc else none
      | none => usulAla w m ((i, a / 4) :: acc)
    else none
  | _, _, _ => none

/-- جذورُ الأصول بإبدال المعتلّ والمهموز (`Jisr.Tahlil.asl`)؛ والهمزةُ في غير الأوّل قد تكون بدلَ ياءٍ أيضًا («بِنَاء»، «بَائِع»)؛ والواوُ والياءُ أوّلَ
الكلمة (`awwal`) بعينهما: لا يُقرأ «يَجِدُ» اسمًا من «وجد». -/
def judhurAla (awwal : Bool) (k : Nat) (acc : List (Nat × Nat)) : List (List Nat) :=
  (List.range k).foldr (fun i l =>
    (let c := (acc.lookup i).getD 0
     if c == 0 && i != 0 then [0, 28, 11] else if awwal && i == 0 && (c == 28 || c == 11) then [c] else asl (4 * c)).flatMap fun a => l.map (a :: ·)) [[]]

open Jisr.TanahiMufrad (Khana) in
/-- خانةُ أصلٍ لا زيادة. -/
def aslKhana : Option Khana → Bool
  | some (.asl _ _) => true
  | _ => false

/-- الجذعُ على وزنِ اسمٍ من الجدول الجامع (`Jisr.AwzanJami.jadwal`، أبوابُه 0–19) في صفٍّ يرضاه `p`، وجذرُه مشهود. -/
def alaWazn (p : Jisr.AwzanJami.Saff → Bool) (b : List Nat) : Bool :=
  Jisr.AwzanJami.jadwal.any fun s => s.bab ≤ 19 && p s &&
    match usulAla s.wazn b [] with
    | some acc => (judhurAla (aslKhana s.wazn.head?) s.usul acc).any Jisr.FilMuwallad.fiMujam
    | none => false

/-- **فَيْعِل:** وزنٌ ليس في الجدول الجامع، وهو في الكتاب: «فمن ذلك ميت وسيد وقيام وقيوم وإنما الأصل ميوت» (س13685)،
و«فيعل فبمنزلة فعال نحو قيم وسيد وبيع» (س15762). عينُه واوٌ أو ياءٌ أُدغمت فيها ياؤه. -/
def fayil (b : List Nat) : Bool :=
  match b with
  | [f, y, e, l] => f % 4 == 0 && y == kh 11 3 && e == kh 11 2 && [28, 11].any fun w => Jisr.FilMuwallad.fiMujam [f / 4, w, l / 4]
  | _ => false

/-- **فَاعِل من المضعَّف:** «راد» وأصلُه «رادد» (الكتاب س284: «فيقولون رادد في راد»). -/
def faal (b : List Nat) : Bool :=
  match b with
  | [f, a, e, l] => f % 4 == 0 && a == kh 2 3 && e % 4 == 3 && e / 4 == l / 4 && Jisr.FilMuwallad.fiMujam [f / 4, e / 4, l / 4]
  | _ => false

/-- **عِلَة ممّا فاؤُه واو:** «ثِقَة» و«صِفَة» (الألفية س1273: «فا أمر او مضارع من كوعد ... احذف وفي كعدة ذاك اطرد»). -/
def ilah (b : List Nat) : Bool :=
  match b with
  | [e, l, t] => e % 4 == 2 && l % 4 == 0 && t / 4 == 18 && Jisr.FilMuwallad.fiMujam [28, e / 4, l / 4]
  | _ => false

open Jisr.TanahiMufrad (Khana) in
/-- وزنا أَفْعَل وأَفْعَال. -/
def awzanAfal : List (List Khana) := [[.zaid 0 0, .asl 0 3, .asl 1 0, .asl 2 1], [.zaid 0 0, .asl 0 3, .asl 1 0, .zaid 2 3, .asl 2 1]]

/-- `zaid`: أيُقبل ما أوّلُه زائد؛ وإلّا فمنه أَفْعَل وأَفْعَال وحدهما («أَنْهَار»). -/
def alaWaznIsm (zaid : Bool) (b : List Nat) : Bool :=
  fayil b || faal b || ilah b || alaWazn (fun s => zaid || aslKhana s.wazn.head? || awzanAfal.contains s.wazn) b

/-- أسماءٌ من حرفين أو لا يقع أصلُها على الجدول: ابن، اسم، بنت، أخت، يد، دم، غد، ماء، الله؛ وأسماءٌ نونُها بعد ألفٍ أو واوٍ من بنائها ولما قبلهما وزنٌ
مشهود: إنسان، سلطان، بستان، حيوان، شيطان، قرآن، زيتون (تعيين). -/
def asmaMufrada : List (List Nat) :=
  [[kh 26 3, kh 14 3], [kh 20 3, kh 27 3], [kh 26 2, kh 14 3, kh 18 3], [kh 0 1, kh 6 3, kh 18 3], [kh 11 0, kh 17 3], [kh 17 0, kh 27 3], [kh 5 0, kh 17 3],
   [kh 27 0, kh 2 3, kh 0 3], [kh 13 0, kh 1 3], [kh 0 2, kh 14 3, kh 20 0, kh 2 3, kh 14 3], [kh 20 1, kh 13 3, kh 16 0, kh 2 3, kh 14 3],
   [kh 26 1, kh 20 3, kh 18 0, kh 2 3, kh 14 3], [kh 4 0, kh 11 0, kh 28 0, kh 2 3, kh 14 3], [kh 10 0, kh 11 3, kh 16 0, kh 2 3, kh 14 3],
   [kh 7 1, kh 15 3, kh 0 0, kh 2 3, kh 14 3], [kh 19 0, kh 11 3, kh 18 1, kh 28 3, kh 14 3]]

/-- **أسماءٌ أوّلُها كافٌ أو لامٌ أو باء، وليست جارًّا واسمًا:** جاءت بـ«ال» في المودَعات: «الكريم» (الكتاب س428)، «الكبير» (س3997)، «الكثير» (س7966)، «البلاد» (س4115)،
«الكلام» (القطر س73)، «الكلمة» (س41)، «اللسان» (س411)، «البناء» (س52)، «اللباس» (لسان العرب س8327). وليست حاصرة. -/
def asmaKamila : List (List Nat) :=
  [[kh 8 0, kh 15 2, kh 11 3, kh 27 3], [kh 8 0, kh 26 2, kh 11 3, kh 15 3], [kh 8 0, kh 24 2, kh 11 3, kh 15 3], [kh 26 2, kh 13 0, kh 2 3, kh 17 3],
   [kh 8 0, kh 13 0, kh 2 3, kh 27 3], [kh 8 0, kh 13 2, kh 27 3], [kh 13 2, kh 20 0, kh 2 3, kh 14 3], [kh 26 2, kh 14 0, kh 2 3, kh 0 3],
   [kh 13 2, kh 26 0, kh 2 3, kh 20 3]]

/-- آخرُ الجذع ألفٌ وتاء. -/
def alifTaa (b : List Nat) : Bool := (b.getLast?.any (· / 4 == 18)) && minAkhir b 1 == some (kh 2 3) && harakaQabl b 2 0

/-- جذعُ الاسم بلا «ال» ولا تنوينٍ ولا لاحقةِ عددٍ (`Nizam.Rabt.jidhIsm`)، بهمزة وصله إن بُدئ بساكن. -/
def jidhHamza (w : Wahda) : List Nat :=
  let b := Nizam.Rabt.jidhIsm w
  if b.head?.any sakin && w.sima.2.1 == 0 then kh 0 2 :: b else b

/-- الجذعُ بهمزة وصله وبلاها، وبلا تاء التأنيث، وبلا ألف الجمع وتائه. -/
def judhuIsm (w : Wahda) : List (List Nat) :=
  let b := jidhHamza w
  let bs := b :: match b with | a :: c :: r => if a == kh 0 2 && sakin c then [c :: r] else [] | _ => []
  bs ++ if (b.getLast?.any (· / 4 == 18)) && harakaQabl b 1 0 then bs.map (·.dropLast)
    else if alifTaa b then bs.map (·.dropLast.dropLast) else []

/-- الجذعُ بآخرٍ ساكن. -/
def sakkanAkhir (b : List Nat) : List Nat := b.dropLast ++ (b.getLast?.map fun c => [kh (c / 4) 3]).getD []

/-- **أعلامٌ ممنوعةٌ من الصرف بأعيانها** من أمثلة القطر (س422–423): أحمد، إبراهيم، عمر، سلمان، فاطمة، طلحة، زينب؛ و«ثمود» اسمًا للقبيلة (الكتاب س11149–11150). -/
def aalamMamnua : List (List Nat) :=
  [[kh 0 0, kh 4 3, kh 27 0, kh 17 3], [kh 0 2, kh 26 3, kh 15 0, kh 2 3, kh 1 2, kh 11 3, kh 27 3], [kh 3 1, kh 27 0, kh 15 3],
   [kh 20 0, kh 13 3, kh 27 0, kh 2 3, kh 14 3], [kh 25 0, kh 2 3, kh 16 2, kh 27 0, kh 18 3], [kh 16 0, kh 13 3, kh 4 0, kh 18 3],
   [kh 19 0, kh 11 3, kh 14 0, kh 26 3], [kh 24 0, kh 27 1, kh 28 3, kh 17 3]]

/-- هي بلا «ال» ولا تنوينٍ غيرَ مضافة: مرفوعةٌ بالضمّة، ومنصوبةٌ ومجرورةٌ بالفتحة (القطر س87: «وما لا ينصرف فيجر بالفتحة»). -/
def ismMamnu (s : List Nat) : List (Nat × Nat × List Nat × Bool × Bool) :=
  if aalamMamnua.contains (sakkanAkhir s) then
    match s.getLast?.map (· % 4) with
    | some 1 => [(0, 0, [1], false, false)]
    | some 0 => [(0, 0, [0, 2], false, false)]
    | _ => []
  else []

/-- الوحدةُ علمٌ منها غيرُ مضاف. -/
def mamnuWahda (w : Wahda) : Bool :=
  w.naw == .ism && !w.idafa && w.sima.2.1 == 0 && w.sima.2.2.1.2.2 == 0 && aalamMamnua.contains (sakkanAkhir w.khalaya)

/-- **الأسماءُ الستّة** بصورها من صفّها المختوم (`Jisr.QawaidJadwal.sitta`؛ القطر س79: «فترفع بالواو وتنصب بالألف وتجر بالياء») مضافةً. -/
def ismSitta (s : List Nat) : List (Nat × Nat × List Nat × Bool × Bool) :=
  Jisr.QawaidJadwal.sitta.flatMap fun r =>
    (if s == r.raf then [(0, 0, [1], true, false)] else []) ++ (if s == r.nasb then [(0, 0, [0], true, false)] else []) ++
    if s == r.jarr then [(0, 0, [2], true, false)] else []

/-- وحدةٌ من الأسماء الستّة. -/
def sittaWahda (w : Wahda) : Bool :=
  w.naw == .ism && (ismSitta w.khalaya).any fun q => w.sima.2.1 == q.1 && w.sima.2.2.1.2.2 == q.2.1 && w.halat == q.2.2.1 && w.idafa

/-- **ما آخرُه بصورة المثنّى والجمع مفردًا:** نونُه من بنائه لا علامةُ تثنيةٍ أو جمع («الْمَكَانِ»، «عَيْنِ»، «الْقَانُونَ»، «حِينَ»)؛
و`Jisr.Tahlil.ismQiraat` لا تقرؤه إلّا مثنًّى أو جمعًا. -/
def ismNun (s : List Nat) (al : Bool) : List (Nat × Nat × List Nat × Bool × Bool) :=
  if (endsWith s [kh 2 3, kh 14 2] || endsWith s [kh 11 3, kh 14 2]) && harakaQabl s 2 0 then [(if al then 1 else 0, 0, [2], !al, false)]
  else if (endsWith s [kh 28 3, kh 14 0] && harakaQabl s 2 1) || (endsWith s [kh 11 3, kh 14 0] && harakaQabl s 2 2) then [(if al then 1 else 0, 0, [0], !al, false)]
  else []

/-- قراءاتُ الاسم (`Jisr.Tahlil.ismQiraat`)، ومعها الستّة، والأعلامُ الممنوعةُ من الصرف المسمّاة (`ismMamnu`)، وما نونُه من بنائه، والمصدرُ المبدوءُ بهمزة وصل («انْطِلَاق») على وزنه في الجدول (بابُه 12،
من ستّ خاناتٍ فأكثر: انفعال، افتعال، استفعال وأخواتها)، والمنوَّنُ والمثنّى المضافُ اللذان خلاياهما بلاحقتهما صورةُ مضارعٍ مزيد («نُجُومٌ»، «تُرَابٌ»)؛
و«لَدَى» ظرفٌ لا يُرفع؛ وما آخرُه ألفٌ وتاءٌ مكسورةٌ منصوبٌ أو مجرور (القطر س86: «وما جمع بألف وتاء مزيدتين وما سمي به منهما فينصب بالكسرة»)، ومعه مجرورًا وحده
(ويفرّق بينهما وزنُه: `taaAsliyya`، وكتابتُه: ما كُتب بالتاء المربوطة ليس مجموعًا بهما، `kitabaTaadhan`). -/
def ismQ (s : List Nat) (al : Bool) : List (Nat × Nat × List Nat × Bool × Bool) :=
  let asl : List (Nat × Nat × List Nat × Bool × Bool) := match ismQiraat s al with
  | [] => if al then [] else
      if s.head?.any sakin then (ismQiraat (kh 0 2 :: s) al).filter fun q => (judhuIsm (ismWahda s 0 q)).any (alaWazn fun w => w.bab == 12 && 6 ≤ w.wazn.length)
      else if 3 ≤ s.length && endsWith s [kh 14 3] && (minAkhir s 1).any mutaharrik then [(0, 0, [haraka ((minAkhir s 1).getD 0)], false, false)]
      else if endsWith s [kh 2 3] && harakaQabl s 1 0 then [(0, 1, [1], true, false)]
      else if endsWith s [kh 11 3] && harakaQabl s 1 0 then [(0, 1, [0, 2], true, false)]
      else []
  | l => if s == [kh 13 0, kh 17 0, kh 2 3] then l.map fun (t, c, h, m, n) => (t, c, h.filter (· != 1), m, n) else l
  (if al then [] else ismSitta s ++ ismMamnu s) ++ ismNun s al ++ asl.flatMap fun q =>
    if q.2.2.1 == [2] && alifTaa (Nizam.Rabt.jidhIsm (ismWahda s 0 q)) then [q, (q.1, q.2.1, [0, 2], q.2.2.2)] else [q]

/-- **ظروفُ جدول الأدوات المختوم المعربة** بآخرٍ ساكن: مع، عند، قِبَل، قبل، بعد، خلف، أمام، قدّام، فوق، دون، قبالة (`zuruf_min_jadwal`). -/
def zuruf : List (List Nat) :=
  [[kh 27 0, kh 3 3], [kh 3 2, kh 14 3, kh 17 3], [kh 7 2, kh 26 0, kh 13 3], [kh 7 0, kh 26 3, kh 13 3], [kh 26 0, kh 3 3, kh 17 3], [kh 6 0, kh 13 3, kh 25 3],
   [kh 0 0, kh 27 0, kh 2 3, kh 27 3], [kh 7 1, kh 17 3, kh 17 0, kh 2 3, kh 27 3], [kh 25 0, kh 28 3, kh 7 3], [kh 17 1, kh 28 3, kh 14 3],
   [kh 7 1, kh 26 0, kh 2 3, kh 13 0, kh 18 3]]

/-- هي صفوفُ الجدول التي صنفُها اسمٌ معربٌ وبابُها «ظرف» وآخرُها مفتوح، بترتيبها. -/
theorem zuruf_min_jadwal :
    zuruf = (Jisr.Adawat.jadwal.filter fun a => a.sinf == 2 && a.bab.startsWith "ظرف" && a.khalaya.getLast?.any (· % 4 == 0)).map
      fun a => sakkanAkhir a.khalaya := by decide +kernel

/-- بقيّةُ الجهات وما هو مثلُها: تحت، يمين، شمال، يسار، وراء، بين (القطر س298–299: «وهو الجهات الست كالأمام والفوق واليمين وعكسهن»؛ والتعيينُ من البنّاء). -/
def jihat : List (List Nat) :=
  [[kh 18 0, kh 4 3, kh 18 3], [kh 11 0, kh 27 2, kh 11 3, kh 14 3], [kh 10 2, kh 27 0, kh 2 3, kh 13 3], [kh 11 0, kh 20 0, kh 2 3, kh 15 3],
   [kh 28 0, kh 15 0, kh 2 3, kh 0 3], [kh 26 0, kh 11 3, kh 14 3]]

/-- الجذعُ ظرفٌ منهما: منصوبٌ أو مجرور، فلا يُقرأ بياء المتكلّم مرفوعًا («عِنْدِي»). -/
def zarf (b : List Nat) : Bool := (zuruf ++ jihat).contains (sakkanAkhir b)

/-- يمين وشمال ويسار: جهةٌ، أو اليدُ نفسُها فتُرفع («ارْتَعَشَتْ يَمِينِي»). -/
def jihaYad (b : List Nat) : Bool :=
  [[kh 11 0, kh 27 2, kh 11 3, kh 14 3], [kh 10 2, kh 27 0, kh 2 3, kh 13 3], [kh 11 0, kh 20 0, kh 2 3, kh 15 3]].contains (sakkanAkhir b)

/-- الاسمُ وحده، أو بضميره المتّصل: شطرُ الاسم من `Jisr.Tahlil.kalimaMaDamir`؛ و«نِي» بنون الوقاية للفعل والحرف لا للاسم. -/
def ismDamir (s : List Nat) (al : Bool) (k : Nat) : List (List Wahda) :=
  (ismQ s al).map (fun q => [ismWahda s k q]) ++ ((biDamir s).filter (·.2.1 != [kh 14 2, kh 11 3])).flatMap fun (j, p, ft) =>
    if yaMutakallim p then
      (if p == [kh 11 3] && harakaQabl j 0 2 then
         ((ismQ j al).filter (·.2.2.2.1)).flatMap fun q =>
           ((if zarf j then [[0, 2]] else []) ++ if !zarf j || jihaYad j then [[0, 1, 2]] else []).map fun hs =>
             [{ ismWahda j k q with halat := hs }, damir p k ft]
       else [])
    else ((ismQ j al).filter (·.2.2.2.1)).map (fun q => [ismWahda j k q, damir p k ft]) ++
      ((ismQ j al).filter (fun q => q.2.1 ≥ 1 && !q.2.2.2.1)).map
        (fun q => [{ ismWahda j k q with halat := [], idafa := true }, damir p k ft])

/-- حرفٌ شمسيّ: ت ث د ذ ر ز س ش ص ض ط ظ ل ن. -/
def shamsi (c : Nat) : Bool := [18, 24, 17, 23, 15, 19, 20, 10, 21, 12, 16, 22, 13, 14].contains c

/-- ما أوّلُه لامٌ ساكنةٌ بعد همزة وصل، ولا يلزم أن تكون لامَ التعريف: بعدها حرفٌ شمسيٌّ لم تُدغم فيه («الْتَفَتَ»)، أو آخرُه ساكن («الْعَبْ»). -/
def lamAsliyya (s : List Nat) : Bool :=
  match s with
  | a :: b :: _ => a == kh 13 3 && ((shamsi (b / 4) && b / 4 != 13) || s.getLast?.any sakin)
  | _ => false

/-- `lamAsliyya` بعد ما قد يسبقها من رابطٍ أو جارٍّ متّصل («بِالْتِزَامِ»). -/
def lamBaadSabiq (s : List Nat) : Bool :=
  lamAsliyya s || match s with
    | c :: r => ((rabitSaff c).isSome || (jarrMuttasil c).isSome) && lamAsliyya r
    | [] => false

/-- قراءاتُ الاسم (`ismDamir`) بـ«ال» إن كُتبت؛ وبغيرها أيضًا حيث قد تكون اللامُ من الكلمة: المصدرُ «الْتِزَام» (`lamAsliyya`). -/
def ismAlts (s : List Nat) (al : Bool) (k : Nat) : List (List Wahda) :=
  ismDamir s al k ++ if al && lamAsliyya s then ismDamir s false k else []

/-- لامُ الجرّ قبل «ال» الشمسيّة: يكتب القارئ لامَ التعريف ساكنةً قبل المدغَم («لِلرَّجُلِ»)، ولا تُنطق. -/
def lamShamsiyya (s : List Nat) : List Nat :=
  match s with
  | c :: l :: x :: y :: r => if c == kh 13 2 && l == kh 13 3 && sakin x && mutaharrik y && x / 4 == y / 4 then c :: x :: y :: r else s
  | _ => s

/-- **الجارُّ المتّصلُ باسمه، وحده أو بضميره، والجارُّ بضميره** (`Jisr.Tahlil.maJarr` بقراءات الاسم هنا: «بِغُلَامِهِ»، «بِانْطِلَاقٍ»). -/
def jarrQiraat (s : List Nat) (k : Nat) : List (List Wahda) :=
  (match lamShamsiyya s with
   | c :: r => match jarrMuttasil c with
     | some i => (ismAlts r (alFi r) k).map ({ khalaya := [c], kalima := k, naw := .jarr, saff := some i } :: ·)
     | none => []
   | [] => []) ++
  jarrQablDamir.flatMap fun (j, i) => (damair.filter fun (p, _) => s == j ++ p).map fun (p, ft) =>
    [{ khalaya := j, kalima := k, naw := .jarr, saff := some i }, damir p k ft]

/-- صيغةُ منتهى الجموع بلا تاء («مَفَاعِل»، «مَفَاعِيل»): لا تُنوَّن. -/
def muntahaJumu (b : List Nat) : Bool :=
  match b with
  | [a, y, x, z, _] => a % 4 == 0 && y % 4 == 0 && x == kh 2 3 && z % 4 == 2
  | [a, y, x, z, i, _] => a % 4 == 0 && y % 4 == 0 && x == kh 2 3 && z % 4 == 2 && i == kh 11 3
  | _ => false

/-- مفردٌ نونُه من بنائه (`ismNun`). -/
def nunMufrad (w : Wahda) : Bool :=
  w.naw == .ism && w.sima.2.2.1.2.2 == 0 && !(ismNun w.khalaya true).isEmpty

/-- الجذعُ من الأسماء المعيَّنة بأعيانها، أو من ظروف الجدول المختوم. -/
def fiAsma (b : List Nat) : Bool := (asmaMufrada ++ zuruf).contains (sakkanAkhir b)

/-- أبٌ وأخٌ وحمٌ وفمٌ بلا حرف العلّة، مفردةً (تعيين): لا مثنّى لها ولا جمعَ بهذه الصورة. -/
def bilaLam (w : Wahda) : Bool :=
  w.sima.2.2.1.2.2 == 0 && (judhuIsm w).any fun b => [[kh 0 0, kh 26 3], [kh 0 0, kh 6 3], [kh 4 0, kh 27 3], [kh 25 0, kh 27 3]].contains (sakkanAkhir b)

/-- **بُعدُ ما نونُه من بنائه:** 0 إن كان من الأسماء المعيَّنة، أو نونُه أصلٌ في وزنٍ من الجدول جذرُه مشهود («مَكَان»، «قَانُون»)؛ وإلّا فإن كان ما قبل ألفه
وواوه على وزنٍ جذرُه مشهود، فالكلمةُ مثنًّى أو جمعٌ بظاهرها، وهو أبعدُ: 1 إن كان على وزنٍ آخرُه ألفٌ ونونٌ مزيدتان في الجموع والمصادر والصفات («الزَّيْدَانِ» على
فَعْلَان)، و9 (لا يُقرأ: `muwazana`) إن لم يكن («الْمُسْلِمُونَ»)؛ وإن لم يكن ما قبلهما على وزنٍ فبُعدُه 0 على ذلك الوزن، و2 بلا وزن. -/
def budNun (w : Wahda) : Nat :=
  let b := jidhHamza w
  if fiAsma b || alaWazn (fun s => aslKhana s.wazn.getLast?) b then 0
  else
    let zaid := alaWazn (fun s => 9 ≤ s.bab && !aslKhana s.wazn.getLast?) b
    if alaWaznIsm true (b.take (b.length - 2)) then (if zaid then 1 else 9) else if zaid then 0 else 2

/-- مجموعٌ بألفٍ وتاءٍ مزيدتين: لما قبلهما وزنٌ مشهود («كَلِمَات»)، وليست تاؤه أصلًا في وزنٍ مشهود («نَبَات»). -/
def jamTaa (w : Wahda) : Bool :=
  let b := jidhHamza w
  let m := b.dropLast.dropLast
  alifTaa b && !alaWazn (fun s => aslKhana s.wazn.getLast?) b && (alaWaznIsm true m || alaWaznIsm true (m ++ [kh 18 3]))

/-- ما قُرئ منصوبًا بالكسرة ولا يشهد وزنُه لجمعه بألفٍ وتاء («النَّبَاتِ»، «صَلَاتِهِ»): أبعدُ بواحدٍ من قراءته مجرورًا وحده. -/
def taaAsliyya (w : Wahda) : Bool := w.halat == [0, 2] && alifTaa (Nizam.Rabt.jidhIsm w) && !jamTaa w

/-- **بُعدُ الاسم:** 1 إن نُوّن وهو على منتهى الجموع، أو كان علمًا من المسمّاة مضافًا (`aalamMamnua`)؛ و0 إن كان من الستّة أو من الأعلام الممنوعة
المسمّاة، أو على وزنٍ من الجدول وجذرُه مشهود (وما هو بصورة مضارعٍ مرفوعٍ مشهودِ الجذر فعلى أَفْعَل أو أَفْعَال أو على وزنٍ أوّلُه أصل)؛ و2 إن لم يكن كذلك وللكلمة
قراءةُ فعلٍ مشهودِ الجذر؛ و1 فيما سوى ذلك. ويزيد واحدًا إن قُرئ منصوبًا بالكسرة على خلاف وزنه (`taaAsliyya`). -/
def budIsm (fil mudari : Bool) (w : Wahda) : Nat :=
  if sittaWahda w || mamnuWahda w then 0 else if nunMufrad w then budNun w else
  if (muntahaJumu (Nizam.Rabt.jidhIsm w) && w.sima.2.1 == 0 && !w.idafa) || (w.idafa && aalamMamnua.contains (sakkanAkhir w.khalaya)) then 1 else
  let js := judhuIsm w
  let mudari := mudari && w.sima.2.1 == 0 && (w.khalaya.head?.any fun c => c / 4 == 0 || c / 4 == 11 || c / 4 == 18 || c / 4 == 14)
  (if js.any (alaWaznIsm (!mudari)) || js.any fiAsma || bilaLam w then 0 else if fil && w.sima.2.1 == 0 then 2 else 1) + if taaAsliyya w then 1 else 0

/-- اسمٌ في المجال: ليس مقصورًا ولا منقوصًا (آخرُ جذعه ليس حرفَ علّة). -/
def ismFiMajal (w : Wahda) : Bool :=
  !((Nizam.Rabt.jidhIsm w).getLast?.any fun c => c / 4 == 2 || c / 4 == 11 || c / 4 == 28)

/-- جذعُ اسمٍ على وزنٍ يُمنع من الصرف: أفعل، ومفاعل ومفاعيل، وفُعَل، وفعلان، وفعلاء، وما فيه تاءُ التأنيث. -/
def waznMamnu (b : List Nat) : Bool :=
  (match b with
   | [a, x, y, _] => a == kh 0 0 && sakin x && y % 4 == 0
   | [_, y, a, z, _] => (y % 4 == 0 && a == kh 2 3 && z % 4 == 2) || (sakin y && z == kh 2 3) || (y % 4 == 3 && a % 4 == 0 && z == kh 2 3)
   | [_, y, a, z, i, _] => y % 4 == 0 && a == kh 2 3 && z % 4 == 2 && i == kh 11 3
   | [f, y, _] => f % 4 == 1 && y % 4 == 0 && mutaharrik f
   | _ => false) || ((b.getLast?.any (· / 4 == 18)) && harakaQabl b 1 0)

/-- قراءةُ «لا يُعرف»: كلمةٌ بلا «ال» ولا تنوينٍ لا قراءةَ فعلٍ لها، والاسمُ فيها لا وزنَ له مشهودًا أو على وزنٍ يُمنع من الصرف. -/
def majhula (s : List Nat) (k : Nat) : Wahda := { khalaya := s, kalima := k, naw := .kharij, jidhr := false }

/-- الكلمةُ بآخرها قبل أن يُحرَّك لالتقاء الساكنين (الكتاب س17600: «فجملة هذا الباب في التحرك أن يكون الساكن الأول مكسورا»): ساكنًا (وحركتُه الكسرُ، أو الضمُّ في ميم الجمع)، أو مفتوحًا في المضعَّف
المجزوم («رُدِّ الْكِتَابَ»). -/
def qablTahrik (s : List Nat) : List (Fin 4 × List Nat) :=
  match s.getLast? with
  | some c =>
    (if haraka c == 2 || c == kh 27 1 then [(3, s.dropLast ++ [kh (c / 4) 3])] else []) ++
    if haraka c == 2 && mudaaf s then [(0, s.dropLast ++ [kh (c / 4) 0])] else []
  | none => []

/-- قراءةٌ يصلح لها ذلك: آخرُها ضميرُ جمع، أو فعلٌ أو حرفٌ حُرّك بالكسر (والمضارعُ مجزوم)، أو مثنًّى مضافٌ آخرُه ياء («غُلَامَيِ الرَّجُلِ»)؛ والمفتوحُ أمرٌ أو
مضارعٌ مجزوم. -/
def yaqbalTahrik (h : Fin 4) (s : List Nat) (a : List Wahda) : Bool :=
  match s.getLast?, a.getLast? with
  | some c, some v =>
    -- فعلٌ، ومنه ما هو خارجَ المجال بقراءة فعل (الناسخُ والناقص: `kharijWahda`): يُحرَّك آخرُه كغيره، فتبقى قراءتُه «خارج» مع المحرَّك
    let fl := v.naw == .fil || (v.naw == .kharij && v.judhurQ.isSome)
    if h == 0 then fl && (v.sima.1 == 2 || (v.sima.1 == 1 && v.halat.contains 0)) else
    ((v.naw == .damir || (fl && v.sima.2.2.1 == (2, 0, 2))) && c / 4 == 27) ||
      (haraka c == 2 && ((fl && (v.sima.1 != 1 || v.halat.contains 3)) || v.naw == .adat || v.naw == .nafiya || v.naw == .jarr ||
        (v.naw == .ism && v.idafa && v.sima.2.2.1.2.2 == 1 && c / 4 == 11)))
  | _, _ => false


/-- ظرفٌ مركَّبٌ مع «إذ» المنوَّنة («يَوْمَئِذٍ»، «حِينَئِذٍ»؛ و«إذ» ظرفٌ لما مضى في جدول الأدوات، صفّ 65). -/
def zarfIdh (s : List Nat) : Bool := 5 ≤ s.length && endsWith s [kh 0 2, kh 23 2, kh 14 3]

/-- **كلمةٌ من جدول الأدوات والمبنيّات المختوم** (`Jisr.Adawat.jadwal`): حرفٌ أو اسمٌ مبنيٌّ أو اسمُ فعلٍ أو صوتٌ أو فعلٌ جامد؛ والنواسخُ يقرؤها
جدولُ الأوزان (`filKalima`)، والمعربُ منه اسم، والضمائرُ المتّصلةُ لا تقوم بنفسها. -/
def adatKharija (s : List Nat) : Bool :=
  2 ≤ s.length && Jisr.Adawat.jadwal.any fun a => a.khalaya == s && [0, 1, 3, 4, 6].contains a.sinf && !a.bab.startsWith "ضمير متّصل"

/-- خارج المجال: من قائمة `Jisr.Tahlil`، أو من ذلك الجدول، أو منهما وقبله حرفُ جرٍّ متّصل أو همزة. وما صورتُه من الأسماء الستّة ليس كذلك وحدَه. -/
def lafzKharij (s : List Nat) : Bool :=
  kharijKalima s || zarfIdh s || (ismSitta s).isEmpty && adatKharija s || match s with
    | c :: r => ((jarrMuttasil c).isSome || c == kh 0 0) && (kharijKalima r || (ismSitta r).isEmpty && adatKharija r)
    | [] => false

/-- **لفظٌ مغلقٌ قائمٌ بنفسه:** خارجَ المجال (`lafzKharij`)، أو «ليس» بضمائرها؛ فما قبله من واوٍ أو فاءٍ رابطٌ لا جزءٌ من كلمة («وَإِنَّ»، «فَإِنَّكَ»، «وَأَنَا»، «وَلَسْتُ»)؛
إلّا «عَدَا» و«لَدُ» و«تَا» و«قَدْنَا»: «وَعَدَا» مثنّى «وَعَدَ»، و«وَلَدُ» و«فَتَى» اسمان، و«فَقَدْنَا» من «فَقَدَ». و`tanwin`: في الكلمة علامةُ تنوين، فليس لفظًا مغلقًا إلّا مع «إذٍ» («وَلَدٌ» ليست «لَدُنْ» بعد واو). -/
def mughlaqa (tanwin : Bool) (s : List Nat) : Bool :=
  2 ≤ s.length && (!tanwin || zarfIdh s) && ![[kh 3 0, kh 17 0, kh 2 3], [kh 13 0, kh 17 1], [kh 18 0, kh 2 3], [kh 7 0, kh 17 3, kh 14 0, kh 2 3]].contains s &&
    (lafzKharij s || Jisr.FilMuwallad.laysa.contains s)

/-- «لِلَّه» بأيّ حركةٍ لآخرها: جارٌّ واسمُ «الله»، لا اسمٌ مضافٌ إلى ضمير. -/
def lillah (s : List Nat) : Bool := s.length == 4 && s.take 3 == [kh 13 2, kh 13 3, kh 13 0] && s.getLast?.any (· / 4 == 1)

/-- **قراءاتُ خلايا كلمةٍ بلا رابط**، ببُعد فعلها، وبُعدُ ما سواه يُحسب بعدُ (`budIsm`): كلمةٌ من القوائم المغلقة، أو جارٌّ وضمير، أو «لِلَّه»، أو فعل
(ومعه لامُ الأمر حيث `lam`)، أو جارٌّ متّصلٌ باسم، أو اسم. -/
def bilaRabitAlts (s : List Nat) (al : Bool) (k : Nat) (lam : Bool) : List (Nat × List Wahda) :=
  match hurufMufrada.filter (·.1 == s) with
    | [] =>
      if lillah s || jarrQablDamir.any fun (j, _) => damair.any fun (p, _) => s == j ++ p then (jarrQiraat s k).map (0, ·)
      else if lafzKharij s then [(0, [{ khalaya := s, kalima := k, naw := .kharij }])]
      else (if al && !lamAsliyya s then [] else filDamir s k ++ if lam then lamFil s k else []) ++ (jarrQiraat s k ++ ismAlts s al k).map (0, ·)
    | l => l.map fun (c, n, i) => (0, [{ khalaya := c, kalima := k, naw := n, saff := i }])

/-- اسمٌ نكرةٌ مفردٌ آخرُه نونٌ ساكنة بعد خلاياه: صورةُ المنوَّن في الخلايا. -/
def munawwanU (v : Wahda) : Bool :=
  v.naw == .ism && !v.idafa && v.sima.2.1 == 0 && v.sima.2.2.1.2.2 == 0 && v.khalaya.getLast? == some (kh 14 3)

/-- ما تأذن به كتابةُ الكلمة: ما فيه تنوينٌ اسمٌ منوَّن (أو لفظٌ خارج المجال)، وما ليس فيه لا يُقرأ منوَّنًا؛ والمعرَّفُ بـ«ال» ما كُتبت فيه، وما كُتبت فيه بألفها لا يُقرأ اسمًا
بغيرها (إلّا أن تكون لامُه أصلًا: «الْتِزَام»)؛ وما آخرُه «ى» ليس مثنًّى ولا من الستّة؛ وما آخرُه «ة» لا يُنصب بالكسرة
(«الصَّلَاةِ»)، والمجموعُ بألفٍ وتاءٍ لا يُنصب بالفتحة. -/
def kitabaTaadhan (l : Lafz) (a : List Wahda) : Bool :=
  (l.tanwin == a.any munawwanU || a.any fun v => v.naw == .kharij && v.judhurQ.isNone) && !(l.tanwin && a.any (·.naw == .fil)) && (l.al || a.all fun v => v.naw != .ism || v.sima.2.1 == 0) &&
    (!l.alif || l.tanwin || lamBaadSabiq l.w.khalaya || a.all fun v => v.naw != .ism || v.sima.2.1 != 0) &&
    !(l.maqsura && a.getLast?.any fun v => v.sima.2.2.1.2.2 == 1 || sittaWahda v) &&
    a.all fun v => v.naw != .ism || if l.marbuta then !(v.halat == [0, 2] && alifTaa (Nizam.Rabt.jidhIsm v)) else !(v.halat == [0] && jamTaa v)

/-- الكلمةُ بلا رابطها. -/
def bilaRabit (s : List Nat) : List Nat :=
  match s with
  | c :: r => if (rabitSaff c).isSome && 2 ≤ r.length then r else s
  | [] => []

/-- الخلايا معرَّفةٌ بـ«ال»: وسمها القارئ بها، أو كُتبت بألفها وهذه خلاياها بعد الرابط («وَالْوَلَدُ»: لا يسم القارئ من ذلك إلّا الشمسيّة). -/
def muarraf (l : Lafz) (s : List Nat) : Bool := l.w.al || (l.alif && alFi s)

/-- قراءاتُ خلايا الكلمة كاملةً بلا قطع رابط؛ وما كُتبت لامُه بعد ألفٍ («الْتَحَقْنَا») ليست لامَ الأمر. -/
def kamila (l : Lafz) (k : Nat) (s : List Nat) : List (Nat × List Wahda) :=
  if l.w.al && !alFi s then (jarrQiraat s k).map (0, ·) else bilaRabitAlts s (muarraf l s) k (k == 0 && !l.alif)

/-- قراءةٌ فيها فعلٌ ليس ماضيًا على فَعُلَ: ما أوّلُه واوٌ أو فاءٌ على هذا الوزن قد يكون ماضيًا أجوفَ بعد رابط («فَقُلْتُ»). -/
def filTamm (a : List Wahda) : Bool := a.any fun v => v.naw == .fil && !(v.sima.1 == 0 && (v.khalaya.getD 1 0) % 4 == 1)

/-- الكلمةُ كلُّها فعلٌ مشهودُ الجذر (`filTamm`) بهذه الخلايا، وتأذن به كتابتُها. -/
def kullFil (l : Lafz) (k : Nat) (s : List Nat) : Bool := (kamila l k s).any fun (b, a) => b == 0 && filTamm a && kitabaTaadhan l a

/-- اسمٌ من الأسماء المعيَّنة بأعيانها (`asmaMufrada`). -/
def ismMuayyan (v : Wahda) : Bool := v.naw == .ism && (judhuIsm v).any fiAsma

/-- ما بعد الرابط لفظٌ قائمٌ بنفسه، فلا يُقرأ الرابطُ معه من كلمةٍ واحدة: حرفٌ مفرد («وَفِي»، «فَلَا») أو لفظٌ مغلق (`mughlaqa`)، وما كُتب بالألف ليس «على» ولا «إلى» ولا «بلى» («فَعَلَا»)؛ أو اسمٌ من
المعيَّنة («وَبِنْتُ»، «وَمَعَ»). و`z` قراءاتُ ما بعد الرابط. -/
def qaimBaad (l : Lafz) (r : List Nat) (z : List (Nat × List Wahda)) : Bool :=
  ((l.maqsura || ![[kh 3 0, kh 13 0, kh 2 3], [kh 0 2, kh 13 0, kh 2 3], [kh 26 0, kh 13 0, kh 2 3]].contains r) && (hurufMufrada.any (·.1 == r) || mughlaqa l.tanwin r)) ||
    z.any fun p => p.2.any ismMuayyan

/-- ما بعد الرابط بلا ألف الوصل المكتوبة («وَاكْتُبْ»). -/
def bilaWasl (r : List Nat) : List Nat :=
  match r with
  | a :: b :: t => if a == kh 2 3 && sakin b then b :: t else r
  | _ => r

/-- قراءاتُ خلايا الكلمة كاملةً، ومقطوعًا منها الرابطُ في الكلمة الأولى؛ وقطعُه يزيد البُعدَ واحدًا إن كانت الكلمةُ كلُّها فعلًا مشهودًا (`fiha`)؛
وحيث ما بعده لفظٌ قائمٌ بنفسه (`qaimBaad`) لا تُقرأ إلّا به. -/
def alaKitaba (fiha : Bool) (l : Lafz) (k : Nat) (s : List Nat) : List (Nat × List Wahda) :=
  let kull := kamila l k s
  (match s with
    | c :: r => match rabitSaff c with
      | some i => if k == 0 && 2 ≤ r.length then
          let z := bilaRabitAlts (bilaWasl r) (muarraf l (bilaWasl r)) k (!l.alif)
          let qaim := qaimBaad l (bilaWasl r) z
          (if qaim then [] else kull) ++ z.map fun (b, ws) =>
            (b + (if fiha && !qaim then 1 else 0), ({ khalaya := [c], kalima := k, naw := .rabit, saff := some i } : Wahda) :: ws)
        else kull
      | none => kull
    | [] => kull).filter fun p => kitabaTaadhan l p.2

/-- **ما يأذن به موضعُ الكلمة:** أقبلها حرفُ جرٍّ مفرد، وأهي أوّلُ الجملة، وأقبلها حرفٌ يدخل على الفعل وحده، وأبعدها همزةُ وصل، وأيصلح ما بعدها مضافًا إليه. -/
structure Siyaq where
  baadJarr : Bool := false
  awwal : Bool := true
  baadHarfFil : Bool := false
  waslBaad : Bool := false
  jarrBaad : Bool := true

/-- يصلح مجرورًا: ليس مرفوعًا بضمّةٍ ظاهرة، ولا منوَّنًا بغير الكسر. -/
def yaslahMajrur (l : Lafz) : Bool :=
  if l.tanwin then harakaQabl l.w.khalaya 1 2 else !harakaQabl l.w.khalaya 0 1

/-- سياقُ الكلمة من خلايا التي قبلها (`none` في أوّل الجملة) ومن التي بعدها. -/
def siyaqOf (qabl : Option (List Nat)) (baad : Option Lafz) : Siyaq :=
  let suwar := qabl.toList.flatMap fun s => let l := s :: (qablTahrik s).map (·.2); l ++ l.map bilaRabit
  let naw := (hurufMufrada.filter fun x => suwar.contains x.1).map (·.2.1)
  { baadJarr := naw.contains .jarr, awwal := qabl.isNone, baadHarfFil := naw.contains .adat || naw.contains .nafiya, waslBaad := baad.any (·.w.wasl),
    jarrBaad := baad.any yaslahMajrur }

/-- قراءةٌ تصلح بعد حرف جرٍّ مفرد: اسمٌ بضميره أو بلا ضمير، أو لفظٌ خارج المجال ليس فعلًا؛ فلا فعلَ ولا جارَّ متّصلًا («فِي كِتَابٍ»). -/
def yaqaBaadJarr (a : List Wahda) : Bool := a.all fun v => (v.naw == .ism || v.naw == .damir || v.naw == .kharij) && v.judhurQ.isNone

/-- ضميرُ جمعٍ حُرّكت ميمُه («كُمُ»، «هِمِ»): لا يكون إلّا قبل همزة وصل. -/
def mimMuharraka (a : List Wahda) : Bool :=
  a.getLast?.any fun v => v.naw == .damir && v.khalaya.getLast?.any fun c => c / 4 == 27 && mutaharrik c

/-- مضافٌ إلى ما بعد الكلمة: آخرُ القراءة اسمٌ مضافٌ بلا ضمير. -/
def mudafBaad (a : List Wahda) : Bool := a.getLast?.any fun v => v.naw == .ism && v.idafa

/-- قراءاتُ الكلمة في سياقها قبل الموازنة بينها، ومعها قراءاتُها قبل تحريك آخرها إن كان بعدها همزةُ وصل؛ والاسمُ بياء المتكلّم لا يُقرأ بعد حرفٍ يدخل
على الفعل وللكلمة قراءةُ فعل؛ ولا تُقرأ مضافةً إلى ما بعدها حيث لا يصلح مضافًا إليه وللكلمة قراءةٌ بضميرٍ متّصل («مَقَامِهِ» آخرَ الجملة)؛ ولا بضميرٍ محرَّك الميم إلّا قبل همزة
وصل («يَحْكُمُ بِالْحَقِّ»). -/
def qiraatKalima (l : Lafz) (k : Nat) (q : Siyaq) : List (Nat × List Wahda) :=
  let s := l.w.khalaya
  let tahrik := if q.waslBaad then qablTahrik s else []
  let fiha := kullFil l k s || tahrik.any fun (h, s') => (kamila l k s').any fun (b, a) => b == 0 && filTamm a && kitabaTaadhan l a && yaqbalTahrik h s a
  let j := alaKitaba fiha l k s ++ tahrik.flatMap fun (h, s') => (alaKitaba fiha l k s').filter fun (_, a) => yaqbalTahrik h s a
  let fil := q.baadHarfFil && j.any fun (_, a) => a.any (·.naw == .fil)
  let damir := !q.jarrBaad && j.any fun (_, a) => a.getLast?.any (·.naw == .damir)
  j.filter fun p => (!q.baadJarr || yaqaBaadJarr p.2) && (q.waslBaad || !mimMuharraka p.2) && !(damir && mudafBaad p.2) && !(fil && match p.2.getLast?, p.2.dropLast.getLast? with
      | some p, some n => p.naw == .damir && yaMutakallim p.khalaya && n.naw == .ism
      | _, _ => false)

/-- ليس في القراءة اسمٌ بعد جارٍّ متّصلٍ لا يقبل الجرّ. -/
def jarrSahih : List Wahda → Bool
  | j :: v :: _ => j.naw != .jarr || v.naw != .ism || v.halat.contains 2
  | _ => true

/-- جذعُ الاسم على صورة وزنٍ ثلاثيٍّ من الجدول، أيًّا كان جذرُه. -/
def shaklWazn (v : Wahda) : Bool :=
  (judhuIsm v).any fun b => Jisr.AwzanJami.jadwal.any fun s => s.bab ≤ 19 && s.usul == 3 && (usulAla s.wazn b []).isSome

/-- للكلمة قراءةٌ بلا بُعدٍ فيها ما يرضاه `q`. -/
def bilaBud (q : Wahda → Bool) (z : List (Nat × List Wahda)) : Bool := z.any fun (b, a) => b == 0 && a.any q

/-- يزيد بُعدَ ما يرضاه `q` من القراءات واحدًا حيث يصدق عليها `c`. -/
def zid (c : List (Nat × List Wahda) → Bool) (q : Nat × List Wahda → Bool) (z : List (Nat × List Wahda)) : List (Nat × List Wahda) :=
  if c z then z.map fun p => (if q p then p.1 + 1 else p.1, p.2) else z

/-- وحدةُ فعلٍ ناقص اللام. -/
def naqisLam (v : Wahda) : Bool := v.naw == .kharij && (v.judhurQ.getD []).any Jisr.FilMuwallad.naqis

/-- الكلمةُ آخرُها ياءٌ ساكنة. -/
def akhirYa (a : List Wahda) : Bool := a.getLast?.any fun v => endsWith v.khalaya [kh 11 3]

/-- أمرٌ من الأجوف بفتحٍ («نَمْ») من جذرٍ لم يُنصّ على فتح مضارعه (`Jisr.FilMuwallad.mudariBilFath`). -/
def amrFath (v : Wahda) : Bool :=
  v.naw == .fil && v.sima.1 == 2 && !(v.judhurQ.getD []).any Jisr.FilMuwallad.mudariBilFath.contains &&
    match v.khalaya with | [f, l] => f % 4 == 0 && l % 4 == 3 | _ => false

/-- ماضٍ بواو الجماعة. -/
def madiJamaa (v : Wahda) : Bool := v.naw == .fil && v.sima.1 == 0 && v.sima.2.2.1 == (3, 0, 2)

/-- ماضٍ على فَعُلَ. -/
def madiFaula (v : Wahda) : Bool := v.naw == .fil && v.sima.1 == 0 && (v.khalaya.getD 1 0) % 4 == 1

/-- جارٌّ متّصلٌ باسمٍ من الستّة بصورتها، أو بلا حرف العلّة (`bilaLam`). -/
def jarrSitta (a : List Wahda) : Bool := a.head?.any (·.naw == .jarr) && a.any fun v => sittaWahda v || (v.naw == .ism && bilaLam v)

/-- أوّلُ القراءة اسمٌ لا يكون إلّا مجرورًا. -/
def majrurWahdahu (a : List Wahda) : Bool := a.head?.any fun v => v.naw == .ism && v.halat == [2]

/-- **الموازنة** بين قراءات الكلمة: يُزاد بُعدُ الاسم (`budIsm`)، ثمّ يبعُد بواحد:
1. الأمرُ من الأجوف بفتحٍ لم يُنصّ عليه حيث هي ناقصُ اللام («أَبْنِي»)؛ ثمّ ناقصُ اللام حيث لها قراءةُ اسمٍ في المجال أو فعلٍ غيرِ ناقصٍ بلا بُعد،
إلّا اسمًا آخرُه ياءٌ حيث يصلح الموضعُ للفعل («أُمْلِي»، «تَبْكِي»: `fi`)؛
2. وما بعد رابطٍ من لفظٍ خارج المجال أو ماضٍ على فَعُلَ، حيث الكلمةُ كلُّها اسمٌ بلا بُعد («وَلَدُ»، «وَلَدُكَ»، «فَرَسُنَا»)؛
3. والفعلُ حيث صورتُها من الأسماء الستّة، أو هي بلا بُعدٍ من الأسماء المعيَّنة («بِنْتُهُ»)؛
4. وجمعُ المذكّر السالم حيث هي ماضٍ بواو الجماعة («قَتَلُونَا»)، أو وهو مضافٌ إلى ضميرٍ حيث هي أمرُ المخاطبة («قُصِّيهِ»)؛
5. والمقصورُ المنوَّن حيث هي منصوبٌ من الأسماء المعيَّنة («غَدًا»، «يَدًا»)؛
6. والاسمُ الذي لا وزنَ له حيث لها قراءةٌ بجارٍّ متّصل («كَأُسْتَاذِي»)؛
7. والاسمُ كلُّه حيث هي جارٌّ متّصلٌ باسمٍ من الستّة، أو بأبٍ وأخٍ وحمٍ وفم («بِأَبِي»، «لِأَخِيكَ»: `jarrSitta`)؛
8. والاسمُ الذي لا يكون إلّا مجرورًا حيث هي أيضًا جارٌّ متّصلٌ باسمٍ لا وزنَ له، ولا اسمَ لها بلا بُعدٍ غيرُه («بِزِلْزَالٍ»): يحتملهما اللفظُ سواء، والموضعُ يفصل؛
9. والمثنّى والجمعُ حيث هي مفردٌ معيَّنٌ نونُه من بنائه («الْإِنْسَانِ»)؛
10. والجارُّ المتّصلُ باسمٍ حيث هي من الأسماء التي أوّلُها كافٌ أو لامٌ أو باء (`asmaKamila`: «كَرِيمٍ» ليست «كَـ» و«رِيمٍ»).

ولا يُقرأ الفعلُ من جذرٍ غيرِ مشهودٍ حيث لها قراءةٌ بلا بُعد، ولا الاسمُ الذي لا وزنَ له ولها قراءةُ اسمٍ بوزنه (إلّا مفردًا نونُه من بنائه على وزنها: «بُسْتَان» مع مثنّى «بُسْت»، وما نُصب بالكسرة وتاؤه أصل)؛
فإن لم يكن لها بوزنه إلّا مرفوعٌ أو منصوبٌ بعد جارٍّ متّصل («بِ» و«نَاءٌ» في «بِنَاءٌ») قُرئ ما كان على صورة وزنٍ ثلاثيٍّ وإن لم يُشهد جذرُه
(`shaklWazn`؛ وليس منه «بِزَيْدٌ»). -/
def muwazana (fi : Bool) (j : List (Nat × List Wahda)) : List (Nat × List Wahda) :=
  let mashhud := bilaBud (·.naw == .fil) j
  let mudari := bilaBud (fun v => v.naw == .fil && v.sima.1 == 1 && v.halat.contains 1) j
  let z := ((j.map fun p => (p.1 + ((p.2.filter (·.naw == .ism)).map (budIsm mashhud mudari)).sum, p.2)).eraseDups).filter (·.1 < 9)
  let z := zid (bilaBud naqisLam) (fun p => p.2.any amrFath) z
  let z := zid (fun z => z.any fun (b, a) => b == 0 && a.any (fun v => v.naw == .ism && ismFiMajal v) && !(fi && akhirYa a)) (fun p => p.2.any naqisLam) z
  let z := zid (bilaBud (·.naw == .fil)) (fun p => p.1 == 0 && p.2.any naqisLam) z
  let z := if z.any (·.1 == 0) then z.filter fun p => p.2.all fun v => v.judhurQ.isNone || v.jidhr else z
  let z := zid (fun z => z.any fun (b, a) => b == 0 && a.head?.any (·.naw == .ism))
    (fun p => p.2.head?.any (·.naw == .rabit) && p.2.any fun v => (v.naw == .kharij && v.judhurQ.isNone) || madiFaula v) z
  let z := zid (fun z => (z.any fun (_, a) => a.any sittaWahda) || bilaBud ismMuayyan z) (fun p => p.2.any (·.judhurQ.isSome)) z
  let z := zid (bilaBud madiJamaa) (fun p => p.2.any fun v => v.naw == .ism && v.sima.2.2.1.2.2 == 2) z
  let z := zid (bilaBud fun v => v.naw == .fil && v.sima.1 == 2 && v.sima.2.2.1 == (2, 1, 0))
    (fun p => (p.2.any fun v => v.naw == .ism && v.sima.2.2.1.2.2 == 2) && p.2.any (·.naw == .damir)) z
  let z := zid (bilaBud fun v => munawwanU v && v.halat == [0] && ismMuayyan v) (fun p => p.2.any fun v => munawwanU v && v.halat == [0, 1, 2]) z
  let z := zid (fun z => z.any fun (_, a) => a.head?.any (·.naw == .jarr) && jarrSahih a) (fun p => 1 ≤ p.1 && p.2.head?.any (·.naw == .ism)) z
  let z := zid (fun z => z.any fun (b, a) => b == 0 && jarrSitta a) (fun p => p.2.head?.any (·.naw == .ism)) z
  let z := zid (fun z => (z.any fun (b, a) => b == 1 && a.head?.any (·.naw == .jarr) && jarrSahih a) &&
      z.all fun (b, a) => b != 0 || !a.any (·.naw == .ism) || majrurWahdahu a) (fun p => p.1 == 0 && majrurWahdahu p.2) z
  let z := zid (bilaBud fun v => ismMuayyan v && nunMufrad v) (fun p => p.2.any fun v => v.naw == .ism && v.sima.2.2.1.2.2 != 0) z
  let z := zid (fun z => z.any fun (b, a) => b == 0 && !a.any (·.naw == .jarr) && a.any fun v => v.naw == .ism && (judhuIsm v).any (asmaKamila.contains <| sakkanAkhir ·))
    (fun p => p.2.any (·.naw == .jarr)) z
  let sifr := z.filter fun (b, a) => b == 0 && a.any (·.naw == .ism)
  if sifr.isEmpty then z else
    z.filter fun p => p.1 == 0 || !p.2.any (·.naw == .ism) || (p.1 == 1 && p.2.any fun v => nunMufrad v || taaAsliyya v) ||
      (!(sifr.any fun (_, a) => jarrSahih a) && p.2.all fun v => v.naw != .ism || shaklWazn v)

/-- ما بعد واوٍ أو فاءٍ في غير الكلمة الأولى. -/
def baadRabit (l : Lafz) (k : Nat) : List Nat :=
  match l.w.khalaya with
  | c :: r => if k != 0 && (rabitSaff c).isSome then r else []
  | [] => []

/-- ما بعد همزةٍ (استفهامٍ أو نداء). -/
def baadHamza (l : Lafz) : List Nat :=
  match l.w.khalaya with
  | c :: r => if c == kh 0 0 then r else []
  | [] => []

/-- للخلايا قراءةٌ مشهودةٌ يرضاها `q`. -/
def baadMashhud (l : Lafz) (k : Nat) (q : List Wahda → Bool) (s : List Nat) : Bool :=
  2 ≤ s.length && (alaKitaba false l k s).any fun (b, a) => q a && b + ((a.filter (·.naw == .ism)).map (budIsm false false)).sum == 0

/-- اسمٌ من ثلاث خلايا مضعَّفٌ ليس آخرُه ياءً («رَبّ»، «كُلّ»). -/
def ismMudaaf (a : List Wahda) : Bool := a.any fun v => v.naw == .ism && (judhuIsm v).any fun s =>
  match s with | [_, y, z] => sakin y && y / 4 == z / 4 && z / 4 != 11 | _ => false

/-- **حرفٌ دخيل:** همزةُ استفهامٍ أو نداء، أو واوٌ أو فاءٌ في غير الأولى: حيث لا قراءةَ مشهودةً للكلمة كلِّها، ولما بعد ذلك الحرف قراءةٌ مشهودة؛ أو ما بعد الواو والفاء
لفظٌ مغلق («فَإِنَّكَ»)، أو اسمٌ من ثلاثٍ مضعَّف («وَرَبُّ»، «وَكُلُّ»). -/
def harfDakhil (l : Lafz) (k : Nat) (z : List (Nat × List Wahda)) : Bool :=
  (z.all (fun (b, _) => 1 ≤ b) && (baadMashhud l k (fun _ => true) (baadHamza l) || baadMashhud l k (fun _ => true) (baadRabit l k))) ||
    mughlaqa l.tanwin (baadRabit l k) || baadMashhud l k ismMudaaf (baadRabit l k)

/-- **قراءاتُ الكلمة في موضعها ببُعدها:** ما تأذن به كتابتُها بعد الموازنة، ومعه «خارج المجال» حيث فيها حرفٌ دخيل (`harfDakhil`)، و«لا يُعرف» حيث يحتمل أوّلُها
في غير الأولى عطفًا («وَزِيرِ»: و«زِيرِ») وحيث لا قراءةَ لها إلّا اسمًا بلا «ال» ولا تنوينٍ لا وزنَ له مشهودًا أو على وزنٍ يُمنع من الصرف. وكلُّ وحدةٍ موسومةٌ برقم كلمتها. -/
def badail (l : Lafz) (k : Nat) (q : Siyaq) : List (Nat × List Wahda) :=
  let j := qiraatKalima l k q
  let z := muwazana (q.awwal || q.baadHarfFil) j
  let z := if harfDakhil l k z then z ++ [(0, [{ khalaya := l.w.khalaya, kalima := k, naw := .kharij }])]
    else if !z.isEmpty && baadMashhud l k (fun _ => true) (baadRabit l k) then z ++ [(0, [majhula l.w.khalaya k])] else z
  let ism := z.filter fun (_, a) => a.any (·.naw == .ism)
  let z := if l.tanwin || l.al || (j.any fun (_, a) => a.any (·.naw == .fil)) || (ism.isEmpty && !z.isEmpty) then z
    else if ism.all (fun (b, a) => 1 ≤ b || a.any fun v => v.naw == .ism && v.idafa && waznMamnu (Nizam.Rabt.jidhIsm v)) then
      z ++ [(1, [majhula l.w.khalaya k])]
    else z
  z.map fun p => (p.1, p.2.map fun v => { v with kalima := k })

/-- قراءاتُ الجملة ببُعدها: حاصلُ ضرب قراءات كلماتها، كلٌّ في سياقها؛ و`qabl` خلايا الكلمة قبلها. -/
def jumal : Option (List Nat) → List Lafz → Nat → List (Nat × List Wahda)
  | _, [], _ => [(0, [])]
  | qabl, l :: r, k => (badail l k (siyaqOf qabl r.head?)).flatMap fun (b, a) => (jumal (some l.w.khalaya) r (k + 1)).map fun (c, x) => (b + c, a ++ x)

/-! ## ٣. صدرُ الجملة -/

/-- الألفاظُ التي تُخرج الجملةَ من الخبر بأوّلها: خلاياها، وصفُّها في جدول العوامل، وسببُها. -/
def sudur : List (List Nat × Nat × Sabab) :=
  [([kh 1 0, kh 13 3], 85, .istifham), ([kh 13 0, kh 11 3, kh 18 0], 4, .tanbih), ([kh 13 0, kh 3 0, kh 13 3, kh 13 0], 5, .tanbih),
   ([kh 11 0, kh 2 3], 94, .tanbih), ([kh 0 2, kh 14 3], 70, .taliq)]

/-- **السببُ من الكلمة الأولى:** بنفسها أو بعد الرابط، وساكنُ آخرها محرَّكٌ بالكسر أو لا («هَلِ»، «إِنِ»)، و«ليت» و«لعلّ» بضميرٍ متّصل. -/
def sababAwwal (s : List Nat) : Option Sabab :=
  let suwar := [s, bilaRabit s]
  (sudur.find? fun (k, i, _) => suwar.any fun x => x == k ||
      ((i == 85 || i == 70) && x.length == k.length && x.dropLast == k.dropLast && x.getLast? == k.getLast?.map (· - 1)) ||
      ((i == 4 || i == 5) && x.take k.length == k && damairMuttasila.any (·.1 == x.drop k.length))).map (·.2.2)

/-- صيغةُ القراءة: الجملةُ بنفسها، أو ما بعد «قد» و«لقد»، أو ما بعد «سوف» والسين، أو ما كُتبت «لمّا» فيه «لم». -/
inductive Sigha | asl | qad | sawfa | lamma
  deriving DecidableEq, Repr

/-- نسخةُ الجملة التي تُقرأ: صيغتُها، وكم كلمةً حُذف من أوّلها، وكلماتُها. -/
structure Nuskha where
  sigha : Sigha
  izaha : Nat
  kalimat : List Lafz
  bud : Nat

def kalimatQad : List (List Nat) :=
  [[kh 7 0, kh 17 3], [kh 7 0, kh 17 2], [kh 13 0, kh 7 0, kh 17 3], [kh 13 0, kh 7 0, kh 17 2]]
def kalimatSawfa : List Nat := [kh 20 0, kh 28 3, kh 25 0]
def kalimatLamma : List Nat := [kh 13 0, kh 27 3, kh 27 0, kh 2 3]
def kalimatLam : List Nat := [kh 13 0, kh 27 3]

/-- السينُ المتّصلة: ما بعدها. -/
def baadSin (s : List Nat) : Option (List Nat) :=
  match s with
  | c :: y => if c == kh 20 0 && 3 ≤ y.length then some y else none
  | [] => none

/-- الخلايا كلُّها فعلٌ مشهودُ الجذر. -/
def filMashhud (s : List Nat) : Bool := (filDamir s 0).any (·.1 == 0)

/-- **النسخ:** والسينُ المتّصلة تُقرأ حرفًا حيث ما بعدها يُقرأ مضارعًا (فلا سينَ في «سَيِّدُ»)، ومعها الجملةُ بنفسها (فقد تكون من الكلمة)؛ وقطعُها يزيد البُعدَ
واحدًا إن كانت الكلمةُ بها فعلًا مشهودًا («سَأَلْنَا»). -/
def nusakh (ws : List Lafz) : List Nuskha :=
  match ws with
  | [] => []
  | l :: r =>
    let s := l.w.khalaya
    let bi (x : List Nat) : List Lafz := { l with w := { l.w with khalaya := x } } :: r
    let s' := bilaRabit s
    if kalimatQad.contains s || kalimatQad.contains s' then [⟨.qad, 1, r, 0⟩]
    else if s == kalimatSawfa || s' == kalimatSawfa then [⟨.sawfa, 1, r, 0⟩]
    else if s == kalimatLamma || s' == kalimatLamma then [⟨.lamma, 0, bi kalimatLam, 0⟩]
    else
      let sin (x : List Nat) : List Nuskha :=
        (((baadSin x).filter fun y => !l.tanwin && !l.al && (filDamir y 0).any fun a => a.2.head?.any (·.sima.1 == 1)).toList).map
          fun y => ⟨.sawfa, 0, bi y, if filMashhud x then 1 else 0⟩
      ⟨.asl, 0, ws, 0⟩ :: (sin s ++ if s' == s then [] else sin s')

/-! ## ٤. ما تحمله قراءةٌ واحدة -/

def shakhsOf (w : Wahda) : Shakhs := if w.sima.2.2.1.1 == 1 then .mutakallim else if w.sima.2.2.1.1 == 2 then .mukhatab else .ghaib

/-- رقمُ الكلمة في الجملة، من 1. -/
def raqm (iz : Nat) (w : Wahda) : Nat := w.kalima + iz + 1

/-- ذكرُ الاسم بمضافه إليه. -/
def dhikrU (iz : Nat) (u : Unsur) : Dhikr :=
  match u.2 with
  | some x => if x.naw == .damir then .mudafDamir (raqm iz u.1) (shakhsOf x) else .mudaf (raqm iz u.1) (raqm iz x)
  | none => if u.1.naw == .damir then .damir (shakhsOf u.1) else .kalima (raqm iz u.1)

/-- الفعلُ مبنيٌّ للمفعول (القطر س241–243). -/
def majhulFil (v : Wahda) : Bool := v.saff == some saffMajhul

def alaqatShibh (iz : Nat) (b : Bunya) : List Alaqa := b.shibh.map fun s => .biharf (s.1.saff.getD 0) (dhikrU iz (s.2.1, s.2.2))

/-- **علاقاتُ الجملة الفعليّة** بفاعلها الظاهر `fl` أو بلا فاعلٍ ظاهر: الحدث، ومن هو منه أو نائبُه، والضميرُ الواقعُ عليه، والمنصوبُ، والمجرورُ بحرفه.
والمبنيُّ للمفعول للغائب المفرد بلا مرفوعٍ ظاهرٍ ومعه مجرور: قد ينوب المجرورُ (القطر س241–242) فلا يُذكر النائب. -/
def alaqatFil (iz : Nat) (b : Bunya) (v : Wahda) (fl : Option Wahda) : List Alaqa :=
  let maj := majhulFil v
  .hadath (raqm iz v) ::
    ((match b.anasir.find? fun u => some u.1 == fl with
      | some u => [if maj then .naibuhu (dhikrU iz u) else .minhu (dhikrU iz u)]
      | none => if maj then (if v.sima.2.2.1 == (3, 0, 0) && !b.shibh.isEmpty then [] else [.naibuhu (.damir (shakhsOf v))])
                else [.minhu (.damir (shakhsOf v))]) ++
     ((b.anasir.filter fun u => some u.1 != fl).map fun u =>
        if u.1.naw == .damir then .alayhi (shakhsOf u.1) else .mansubuhu (dhikrU iz u)) ++
     alaqatShibh iz b)

/-- علاقاتُ الجملة الاسميّة. -/
def alaqatIsm (iz : Nat) (b : Bunya) (m : Unsur) : Option Unsur → List Alaqa
  | some k => .huwaHuwa (dhikrU iz m) (dhikrU iz k) :: alaqatShibh iz b
  | none => b.shibh.map fun s => .kain (s.1.saff.getD 0) (dhikrU iz m) (dhikrU iz (s.2.1, s.2.2))

/-- حالُ الجملة الفعليّة بصيغتها وصدرها وفعلها. -/
inductive HalFil
  | khabar (q : Quwwa) (z : Zaman)
  | talab (s : Sabab)
  | kharij
  | mardud
  deriving DecidableEq, Repr

def halFil (sg : Sigha) (sd : Option Wahda) (v : Wahda) : HalFil :=
  let mudari := v.sima.1 == 1
  match sg, sd with
  | .asl, none => if v.sima.1 == 0 then .khabar .muthbat .mada else if mudari then .khabar .muthbat .halAwMustaqbal else .talab .amr
  | .qad, none => if v.sima.1 == 0 then .khabar .muthbat .mada else if mudari then .kharij else .mardud
  | .sawfa, none => if mudari then .khabar .muthbat .mustaqbal else .mardud
  | .lamma, some s => if mudari && s.saff == some 58 then .khabar .manfi .mada else if v.sima.1 == 2 then .mardud else .kharij
  | .asl, some s =>
    if s.naw == .nafiya then (if mudari then .khabar .manfi .mustaqbal else if v.sima.1 == 0 then .kharij else .mardud)
    else if s.saff == some 62 then .kharij
    else if !mudari then .mardud
    else if s.saff == some 58 then .khabar .manfi .mada
    else if s.saff == some 63 then .khabar .manfi .mustaqbal
    else if s.saff == some 60 then .talab .nahy
    else if s.saff == some 61 then .talab .amr
    else .kharij
  | _, _ => .kharij

/-- الحالةُ التي يطلبها الصدرُ في المضارع: الجزمُ أو النصبُ أو الرفع (القطر س88–91، س96–97، س112–114). -/
def halaMatluba (sd : Option Wahda) : Nat :=
  match sd.bind (·.saff) with
  | some i => if adatItar i == 5 then 3 else if adatItar i == 4 then 0 else 1
  | none => 1

def irabFil (sd : Option Wahda) (v : Wahda) : Bool := v.sima.1 != 1 || v.halat.contains (halaMatluba sd)

/-- المنصوباتُ الظاهرةُ سوى الفاعل: أكثرُ من واحد، أو ما ليست حالتُه النصب (تابعٌ مرفوعٌ أو مجرور): تركيبٌ خارج الأشكال. -/
def anasirKharij (b : Bunya) (fl : Option Wahda) : Bool :=
  let asma := b.anasir.filter fun u => some u.1 != fl && u.1.naw != .damir
  2 ≤ asma.length || asma.any fun u => !(u.1.taqdir || u.1.halat.contains 0)

/-- ناسخٌ محتمَل: فعلٌ لا يكون ناسخًا إلّا بعد نفي، بعد نفي، ومعه ما يصلح خبرًا. -/
def nasikhMuhtamal (b : Bunya) (v : Wahda) : Bool :=
  v.saff == some saffNasikh && b.sadr.isSome && (!b.shibh.isEmpty || b.anasir.any fun u => u.1.naw != .damir && u.1.halat.contains 0)

/-- **حكمُ المرشَّح بإعرابه:** `Jisr.Tahlil.hukmM` بلا حكم التركيب الصوتيّ في الوصل: ما يردّه قانونُ الدالّ المعلَن (تجاورُ حرفين من مخرج) لا
يخالف حالةً يذكرها النطاق، فلا يُسمّى مردودًا هنا (`hukmM_tafsil`). -/
def hukmIrab (m : Murashshah) : Jisr.Utur.Hukm :=
  Jisr.Utur.damm (Jisr.Utur.ofBool (Jisr.Mulhaqat.itarOK m.itar && kafZahir m))
    (Jisr.Utur.damm (dammKull (m.shibh.map hukmShibh))
      (Jisr.Utur.damm (dammKull (m.khanat.map (hukmHala m)))
        (Jisr.Utur.damm (dammKull (m.kharij.map hukmKharij)) (if m.fard then .laHukm else .murakhkhas))))

/-- ما تُخرجه قراءةُ كلمات الجملة: مردودةٌ بحالٍ فيها، أو صحيحةُ القطع خارج الأشكال، أو تحمل شيئًا. -/
inductive Nazra
  | mardud
  | kharijTarkib
  | tahmil (q : Qiraa)
  deriving DecidableEq, Repr

/-- **أعلامٌ يسمّيها النطاقُ والمودَعات:** زيد (الكتاب س4437، القطر س129)، هند (القطر س222–223)، محمد (القطر س153)، جعفر (الألفية س126)، سعيد (القطر س131). والعلمُ يُعرف بالنقل
لا من اللفظ، وما سواها لا يُفرض علمًا. -/
def aalam : List (List Nat) :=
  [[kh 19 0, kh 11 3, kh 17 3], [kh 1 2, kh 14 3, kh 17 3], [kh 27 1, kh 4 0, kh 27 3, kh 27 0, kh 17 3], [kh 9 0, kh 3 3, kh 25 0, kh 15 3], [kh 20 0, kh 3 2, kh 11 3, kh 17 3]]

def alamMarwi (w : Wahda) : Bool :=
  mamnuWahda w || w.naw == .ism && !w.idafa && w.sima.2.1 == 0 && w.sima.2.2.1.2.2 == 0 && (judhuIsm w).any fun b => aalam.contains (sakkanAkhir b)

/-- مضافٌ إلى نكرةٍ ليست علمًا مرويًّا: قد يكون ما بعده صفتَه لا خبرَه («كِتَابُ وَلَدٍ جَدِيدٌ»). -/
def mudafNakira (u : Unsur) : Bool := u.2.any fun x => x.naw == .ism && x.sima.2.1 == 0 && !alamMarwi x

/-- فعلُ القول: ما بعده محكيّ (الكتاب س1272–1273)، فلا يُردّ بحالته. -/
def filQawl (v : Wahda) : Bool := (v.judhurQ.getD []).contains [7, 28, 13]

/-- الفاعلُ الظاهر في المرشَّح. -/
def failZahir (m : Murashshah) : Option Wahda := (m.adwar.find? (·.2 == .fail)).map (·.1)

/-- **ما يحمله المرشَّح:** مردودٌ بحالةٍ من حالاته أو بقانون الإطار، أو خارج الأشكال، أو ما يحمله. والمبتدأُ المنوَّنُ (`Murashshah.fard`) أو المضافُ إلى منوَّنٍ
(`mudafNakira`) لا يحمل اللفظُ أعلمٌ هو أم نكرةٌ وما بعده صفتُه («كِتَابٌ مَرْقُومٌ»)، فخارج الأشكال إلّا أن يكون علمًا مرويًّا (`alamMarwi`)؛ وما فيه ثلاثةُ أسماءٍ ظاهرةٍ بعد الفعل فخارج
الأشكال. -/
def nazarMurashshah (n : Nuskha) (b : Bunya) (m : Murashshah) : Nazra :=
  let fl := failZahir m
  match b.fil with
  | some v =>
    match halFil n.sigha b.sadr v with
    | .kharij => if irabFil b.sadr v then .tahmil .kharij else .mardud
    | .mardud => .mardud
    | h =>
      if !irabFil b.sadr v then .mardud
      else if 3 ≤ (b.anasir.filter fun u => u.1.naw != .damir).length || (hukmIrab m == .mumtani && filQawl v) then .kharijTarkib
      else if hukmIrab m == .mumtani then .mardud
      else if nasikhMuhtamal b v then .tahmil .kharij
      else if anasirKharij b fl then .kharijTarkib
      else match h with
        | .talab s => .tahmil (.talab s)
        | .khabar q z => .tahmil (.khabar q z (alaqatFil n.izaha b v fl))
        | _ => .mardud
  | none =>
    if n.sigha != .asl then .mardud
    else if hukmIrab m == .mumtani then .mardud
    else match b.anasir with
      | [u] => if (m.fard && !alamMarwi u.1) || mudafNakira u then .kharijTarkib else .tahmil (.khabar .muthbat .laDhikr (alaqatIsm n.izaha b u none))
      | [u, k] =>
        let baad := b.shibh.all fun s => s.1.kalima ≥ k.1.kalima
        let nakira := k.1.sima.2.1 == 0 && k.2.isNone
        if (!b.shibh.isEmpty && (!baad || !nakira)) || (m.fard && !alamMarwi u.1) || mudafNakira u then .kharijTarkib
        else .tahmil (.khabar .muthbat .laDhikr (alaqatIsm n.izaha b u (some k)))
      | _ => .kharijTarkib

/-- وحدةٌ تبدأ بها جملةٌ فعليّة. -/
def bidayaFil (x : Wahda) : Bool := x.naw == .fil || x.naw == .adat || x.naw == .nafiya

/-- **قطعٌ صحيحة:** كلُّ حرف جرٍّ بعده مجرور، وكلُّ مضافٍ بعده مضافٌ إليه مجرور أو جملةٌ فعليّة («يَوْمَ ذَهَبَ الْوَلَدُ»)، وكلُّ فعلٍ على ما يطلبه صدرُه، ولا مجرورَ بلا جارّ. -/
def qitaSahiha : Option Wahda → Bool → List Wahda → Bool
  | _, _, [] => true
  | sd, jarr, w :: r =>
    match w.naw with
    | .rabit => qitaSahiha none jarr r
    | .adat => (r.head?.any (·.naw == .fil)) && qitaSahiha (some w) false r
    | .nafiya => (r.head?.any (·.naw == .fil)) && qitaSahiha none false r
    | .fil => irabFil sd w && qitaSahiha none false r
    | .damir => qitaSahiha none true r
    | .jarr => (r.head?.any fun x => x.naw == .damir || (x.naw == .ism && x.halat.contains 2)) && qitaSahiha none true r
    | .ism => (jarr || w.halat != [2]) &&
        (!w.idafa || r.head?.any fun x => bidayaFil x || x.naw == .damir || (x.naw == .ism && !x.idafa && x.halat.contains 2)) &&
        qitaSahiha none (w.idafa || w.halat.contains 2) r
    | .kharij => false

/-- الأسماءُ القائمةُ بأنفسها: كلُّ اسمٍ أو ضميرٍ ليس مضافًا إليه ولا مجرورًا بحرف. -/
def qaimat : Bool → List Wahda → List Wahda
  | _, [] => []
  | tabi, w :: r =>
    match w.naw with
    | .jarr => qaimat true r
    | .ism | .damir => (if tabi then [] else [w]) ++ qaimat w.idafa r
    | _ => qaimat false r

/-- جملةٌ لا بعضُها: فيها فعلٌ أو قطعتان: اسمان قائمان، أو اسمٌ وجارّ، أو جارّان. -/
def mufida (a : List Wahda) : Bool := a.any (·.naw == .fil) || 2 ≤ (a.filter (·.naw == .jarr)).length + (qaimat false a).length

/-- جموعُ المذكّر السالمُ إعرابُها التي تكون ظرفًا أو عددًا (القطر س84–85: «وأولو وعشرون وأخواته»، «وأرضون وسنون وبابه»): «سنين» والعقود. -/
def jamZarf : List (List Nat) :=
  [[kh 20 2, kh 14 3], [kh 3 2, kh 10 3, kh 15 3], [kh 24 0, kh 13 0, kh 2 3, kh 24 3], [kh 0 0, kh 15 3, kh 26 0, kh 3 3], [kh 6 0, kh 27 3, kh 20 3],
   [kh 20 2, kh 18 3, kh 18 3], [kh 20 0, kh 26 3, kh 3 3], [kh 24 0, kh 27 0, kh 2 3, kh 14 3], [kh 18 2, kh 20 3, kh 3 3]]

/-- **منصوبٌ في جملةٍ لا فعلَ فيها، ومعه مرفوع:** المبنيُّ على المبتدأ يكون «شيئا هو هو أو يكون في مكان أو زمان» (الكتاب س5710)، «وظرفا منصوبا» (القطر س159)،
ولا يحمل اللفظُ أظرفٌ المنصوبُ أم لا. فالجملةُ صحيحةُ القطع خارجَ الأشكال لا مردودة؛ إلّا جمعَ المذكّر السالمَ وليس معه جارٌّ ومجرور ولا هو من `jamZarf`. -/
def mansubIsmi (a : List Wahda) : Bool :=
  let q := qaimat false a
  !a.any (·.naw == .fil) && q.any (·.halat.contains 1) && qitaSahiha none false a &&
    q.any fun v => v.halat.contains 0 && !v.halat.contains 1 && (v.sima.2.2.1.2.2 != 2 || a.any (·.naw == .jarr) || (judhuIsm v).any fun b => jamZarf.contains (sakkanAkhir b))

/-- **ليست جملةً اسميّةً من الأشكال أيًّا كانت أحوالُها:** صحيحةُ القطع ولو بدأت بمجرور، ولا فعلَ فيها، ولا اسمَ قائمًا بنفسه فيها إلّا نكرةٌ ليست علمًا مرويًّا («نُزُلًا مِنْ غَفُورٍ»)، أو لا مرفوعَ
فيها ولا جارّ («الرَّحْمَنِ الرَّحِيمِ»، «وَعْدَ اللَّهِ حَقًّا»). -/
def qitaMin (a : List Wahda) : Bool :=
  !a.any (·.naw == .fil) && qitaSahiha none true a &&
    ((qaimat false a).all (fun v => v.naw == .ism && v.sima.2.1 == 0 && !v.idafa && !alamMarwi v) || (!a.any (·.naw == .jarr) && !(qaimat false a).any (·.halat.contains 1)))

/-- **بلا التابع المجرور:** اسمٌ مجرورٌ ليس مضافًا ولا مجرورًا بجارٍّ أو إضافة، يلي مجرورًا تمّ مثلَه في التعريف، نعتٌ أو بدلٌ أو توكيد: يُحذف. `jarr`: ما قبله
جارٌّ أو مضاف؛ و`q`: تعريفُ المجرور التامّ قبله. -/
def bilaTabi : Bool → Option Bool → List Wahda → List Wahda
  | _, _, [] => []
  | jarr, q, w :: r =>
    match w.naw with
    | .jarr => w :: bilaTabi true none r
    | .damir => w :: bilaTabi false (if jarr then some true else none) r
    | .ism =>
      if !jarr && !w.idafa && w.halat == [2] && q == some (w.sima.2.1 != 0) then bilaTabi false q r
      else w :: bilaTabi w.idafa (if jarr && !w.idafa then some (w.sima.2.1 != 0) else none) r
    | _ => w :: bilaTabi false none r

/-- موضعُ العنصرين الثاني والثالث بعد تبادلهما. -/
def badal : Mawdi → Mawdi
  | .unsur 1 => .unsur 2
  | .unsur 2 => .unsur 1
  | .ilayh 1 => .ilayh 2
  | .ilayh 2 => .ilayh 1
  | m => m

/-- **بنيةُ القراءة** (`Jisr.Tahlil.bunya`)؛ وحيث بعد ضمير الفعل المنصوب اسمان فمعها بنيةٌ ثانيةٌ بتبادلهما: `Jisr.Tahlil.filiyya` لا تجعل الفاعلَ إلّا أحدَ
العنصرين الأوّلين، والمنصوبُ يتقدّم المرفوع («زَارَنِي الْيَوْمَ زَيْدٌ»). -/
def buna (a : List Wahda) : List Bunya :=
  match bunya a with
  | none => []
  | some b => b :: match b.anasir with
    | [d, x, y] => if d.1.naw == .damir then [{ b with anasir := [d, y, x], nutq := b.nutq.map fun (w, m) => (w, badal m) }] else []
    | _ => []

/-- **ما تُخرجه قراءةٌ بلا نظرٍ في تابع:** تركيبٌ خارج الأشكال صحيحُ القطع، أو مرشَّحو بناها: ما يحمل شيئًا منها، وإلّا فخارجَ الأشكال إن
كان فيها أو كان فيها منصوبٌ يصلح ظرفًا (`mansubIsmi`) أو لم تكن جملةً (`qitaMin`)، وإلّا فمردودة. -/
def nazarTarkib (n : Nuskha) (a : List Wahda) : List Nazra :=
  match (buna a).flatMap fun b => (murashshahunBunya b).map (nazarMurashshah n b) with
  | [] => if qitaSahiha none false a && mufida a then [.kharijTarkib] else []
  | r =>
    let t := r.filter fun | .tahmil _ => true | _ => false
    if !t.isEmpty then t else if mansubIsmi a || qitaMin a || r.contains .kharijTarkib then [.kharijTarkib] else [.mardud]

/-- **جملةٌ خبرُها ظرفٌ من المسمّاة** (`zarf`؛ القطر س159: «وظرفا منصوبا»): صحيحةٌ خارجَ الأشكال الخمسة («وَرَاءَكَ رَجُلٌ»، «تَحْتِي كِتَابٌ»). -/
def khabarZarf (a : List Wahda) : Bool :=
  mansubIsmi a && a.any fun v => v.naw == .ism && v.halat.contains 0 && !v.halat.contains 1 && zarf (Nizam.Rabt.jidhIsm v)

/-- **ما تُخرجه قراءةٌ لا لفظَ خارج المجال فيها** (`nazarTarkib`)؛ إلّا ما خبرُه ظرف (`khabarZarf`) فوجهٌ صحيحٌ خارج المجال؛ فإن كان فيها ما يصلح تابعًا مجرورًا فمعه حكمُ ما
بقي بعد حذفه: ما يحمل شيئًا فوجهٌ صحيحٌ خارج المجال («فِي الْبَيْتِ الْكَبِيرِ»، «إِلَى بَيْتٍ كَبِيرٍ»). -/
def nazarBunya (n : Nuskha) (a : List Wahda) : List Nazra :=
  let a' := bilaTabi false none a
  if khabarZarf a then [.tahmil .kharij]
  else if a'.length == a.length then nazarTarkib n a
  else nazarTarkib n a ++ (nazarTarkib n a').map fun | .tahmil _ => .tahmil .kharij | x => x

/-- واوُ القسم أوّلَ الجملة: واوٌ يليها اسمٌ مجرورٌ بلا جارّ (الكتاب س18343). -/
def qasam : List Wahda → Bool
  | r :: x :: _ => r.naw == .rabit && r.khalaya == [kh 28 0] && x.naw == .ism && x.halat == [2]
  | _ => false

/-- **ما تُخرجه قراءةٌ من قراءات كلمات الجملة:** كلمةٌ لا تُعرف؛ أو قسم؛ أو لفظٌ خارج المجال؛ أو ما ينظر فيه `nazarBunya`. والفعلُ الناقصُ أو الناسخ
خارجٌ حيث يحمل التركيبُ شيئًا بفعلٍ من المجال مكانَه، وإلّا فحكمُه حكمُ ذلك الفعل («اسْمُهُ زَيْدٌ» لا تُقرأ أمرًا، ولا «ظِلَّكَ» بعد فعلٍ وفاعله). -/
def nazar (n : Nuskha) (a : List Wahda) : List Nazra :=
  if a.isEmpty || qasam a || a.any (fun w => w.naw == .kharij && !w.jidhr) then [.kharijTarkib]
  else if n.sigha == .sawfa && !(a.any fun w => (w.naw == .fil || w.naw == .kharij) && w.sima.1 == 1) then [.mardud]
  else if fihaKharij a then
    if a.any fun w => w.naw == .kharij && w.judhurQ.isNone then [.tahmil .kharij]
    else
      let r := nazarBunya n (a.map fun w => if w.naw == .kharij then { w with naw := .fil } else w)
      if r.any (fun | .tahmil _ => true | _ => false) then [.tahmil .kharij] else r
  else nazarBunya n a

/-- كلماتُ النسخة بعد إسقاط ساكن الشدّة المدغَمِ ما قبلها فيها (`Jisr.Tahlil.idgham`). -/
def kalimatNuskha (n : Nuskha) : List Lafz := ((idgham (n.kalimat.map (·.w))).zip n.kalimat).map fun (w, l) => { l with w := w }

/-- كلُّ ما نُظر فيه من قراءات الجملة، ببُعد كلٍّ منها. -/
def manzur (ws : List Lafz) : List (Nat × Nazra) :=
  (nusakh ws).flatMap fun n => (jumal none (kalimatNuskha n) 0).flatMap fun (c, a) => (nazar n a).map (c + n.bud, ·)

/-- ما نُظر فيه ببُعدٍ بعينه. -/
def fiBud (l : List (Nat × Nazra)) (c : Nat) : List Nazra := (l.filter (·.1 == c)).map (·.2)

def tahmilat (l : List Nazra) : List Qiraa := l.filterMap fun | .tahmil q => some q | _ => none

/-- أدنى البُعد. -/
def adna : List (Nat × Nazra) → Nat
  | [] => 0
  | x :: r => r.foldl (fun m y => min m y.1) x.1

/-- **القراءاتُ الباقية:** ما يحمل شيئًا بأدنى البُعد. -/
def baqiya (ws : List Lafz) : List Qiraa := tahmilat (fiBud (manzur ws) (adna (manzur ws)))

/-! ## ٥. الجمع: ما يحمله اللفظُ في كلّ وجه -/

def alaqatQ : Qiraa → List Alaqa
  | .khabar _ _ l => l
  | _ => []

/-- القائمتان بأعيانٍ واحدة. -/
def mithl (l l' : List Alaqa) : Bool := l.all l'.contains && l'.all l.contains

/-- **الجمع:** المثبتُ ما اتّفقت عليه القراءاتُ كلُّها؛ والمنفيُّ حيث التركيبُ واحد؛ والطلبُ حيث السببُ واحد؛ وما سوى ذلك «لا حكم». -/
def jamia : List Qiraa → Hukm
  | [] => .laHukm
  | .kharij :: _ => .laHukm
  | .talab s :: rs => if rs.all (· == .talab s) then .laYudi s else .laHukm
  | .khabar .muthbat z l :: rs =>
    if rs.all (fun x => match x with | .khabar .muthbat z' _ => z' == z | _ => false) then
      match l.filter fun a => rs.all fun x => (alaqatQ x).contains a with
      | [] => .laHukm
      | c => .yudi .muthbat z c
    else .laHukm
  | .khabar .manfi z l :: rs =>
    if rs.all (fun x => match x with | .khabar .manfi z' l' => z' == z && mithl l l' | _ => false) then .yudi .manfi z l else .laHukm

/-- **حكمُ كلماتٍ قُرئت كلُّها:** جمعُ ما بقي بأدنى البُعد؛ فإن لم يبقَ شيءٌ فمردودةٌ إن رُدّ كلُّ ما نُظر فيه بأدنى البُعد وبالذي يليه، ولم تكن لها قراءةٌ خارجَ المجال صحيحةٌ
أبعدَ من ذلك («وَدَعَا الْوَلَدُ الرَّجُلَ»: «وَدَعَا» مثنّى «وَدَعَ» أقربُ وتُردّ، و«دَعَا» بعد الواو أبعدُ وتصحّ)؛ وإلّا «لا حكم». -/
def idaaKalimat (ws : List Lafz) : Hukm :=
  let l := manzur ws
  match baqiya ws with
  | [] => if l.isEmpty || l.any (fun p => p.2 == .tahmil .kharij || p.1 ≤ adna l + 1 && p.2 != .mardud) then .laHukm else .laYudi .mardud
  | rs => jamia rs

/-- خلايا الكلمة الأولى كما يقرؤها القارئ. -/
def awwalKhalaya (t : List Char) : List Nat :=
  match Nizam.Silsila.kalimatM t with
  | [] => []
  | k :: _ => Nizam.Athar.khalaya k.w

/-- الكلمةُ فيها علامةُ تنوين. -/
def fihiTanwin (w : List Char) : Bool := w.any fun c => c == 'ً' || c == 'ٌ' || c == 'ٍ'

/-- علامةُ شكل. -/
def alama (c : Char) : Bool := 'ً'.toNat ≤ c.toNat && c.toNat ≤ 'ْ'.toNat

/-- الكلمةُ بلا حرفها الأوّل وعلاماته إن كان من `l`. -/
def bilaAwwal (l w : List Char) : List Char :=
  match w with
  | c :: r => if l.contains c then r.dropWhile alama else w
  | [] => []

/-- الكلمةُ كُتبت فيها «ال»: بعد واوٍ أو فاءٍ أو باءٍ أو كاف، ولامُها ساكنةٌ أو بلا علامةٍ أو مشدَّدة، أو مكسورةٌ قبل ألف وصل (وفي «وَالِد» و«بَالُهُ» ألفُ مدٍّ ولامٌ محرَّكة)؛ أو أوّلُها لامان
(«لِلرَّجُلِ»، ومثلُها «لِلَيْلٍ» وليست فيها)؛ ومعه: أبألفها. -/
def fihiAl (w : List Char) : Bool × Bool :=
  let h := bilaAwwal ['و', 'ف'] w
  let alif := match bilaAwwal ['ب', 'ك'] h with
    | 'ا' :: 'ل' :: c :: r => !alama c || c == 'ْ' || c == 'ّ' || (c == 'ِ' && r.head? == some 'ا')
    | _ => false
  (alif || (h.head? == some 'ل' && (bilaAwwal ['ل'] h).head? == some 'ل'), alif)

/-- **لامُ التعريف المحرَّكةُ قبل همزة وصل** («الِاجْتِمَاعُ»، «بِالِاسْمِ»، «لِلِابْنِ»): كُسرت لالتقاء الساكنين (الكتاب س17600)، ولا يقرأ `Dal.QiraaTahsil` همزةَ وصلٍ في غير
أوّل الكلمة؛ فتُقرأ على أصلها: لامٌ ساكنةٌ وهمزةٌ مكسورة. وما سواها كما كُتب. -/
def rasmLam : List Char → List Char
  | 'ا' :: 'ل' :: 'ِ' :: 'ا' :: r => 'ا' :: 'ل' :: 'ْ' :: 'إ' :: 'ِ' :: r
  | 'ل' :: 'ِ' :: 'ل' :: 'ِ' :: 'ا' :: r => 'ل' :: 'ِ' :: 'ل' :: 'ْ' :: 'إ' :: 'ِ' :: r
  | c :: h :: r => if c == 'و' || c == 'ف' || c == 'ب' || c == 'ك' then c :: h :: rasmLam r else c :: h :: r
  | w => w

/-- قراءةُ الكلمة على رسمها ذاك في الوصل. -/
def qiraaKalima (w : List Char) : Except String Dal.QiraaTahsil.Qiraa := Dal.QiraaTahsil.qiraa (rasmLam w) false

/-- كلماتُ النصّ قُرئت كلُّها. -/
def maqrua (t : List Char) : Bool := (Nizam.Silsila.kalimatM t).all fun k => Nizam.Silsila.qariOk (qiraaKalima k.w)

/-- كلماتُ النصّ كما كُتبت. -/
def alfaz (t : List Char) : List Lafz :=
  (Nizam.Silsila.kalimatM t).filterMap fun k =>
    match qiraaKalima k.w with
    | .ok q => some ⟨Nizam.Silsila.kalimaDal q, fihiTanwin k.w, (fihiAl k.w).1, (fihiAl k.w).2, k.w.getLast? == some 'ى', k.w.contains 'ة'⟩
    | .error _ => none

/-- **ما تودِعه الجملة، من نصّها:** أوّلُها إن أخرجها من الخبر، وإلّا «لا حكم» إن لم تُقرأ كلمةٌ منها، وإلّا حكمُ كلماتها. -/
def idaa (t : List Char) : Hukm :=
  match sababAwwal (awwalKhalaya t) with
  | some s => .laYudi s
  | none => if maqrua t then idaaKalimat (alfaz t) else .laHukm

end Nizam.IdaaNass
