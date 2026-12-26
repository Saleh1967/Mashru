/-
  Jisr/MabniJabr.lean — الجبرُ المرخَّص المتدرّج لتوليد المبنيّ: الصنفُ (معرب/مبني) ونوعُ البناء وعلامتُه ادّعاءاتٌ
  بسلاسلها على قاعدةٍ متدرّجة، لا حركةٌ تُقرأ من السطح.

  **أمرُ المالك** (2026-12-26، 18:52 بتوقيت عمّان): «اعمل معالجة للجبر المرخص تدريجيا لتوليد المبني اساسا»، ومعه مرفقٌ
  (`ca437744-attachment.txt`، غيرُ مودَع) يقترح تمثيلًا للمبنيّ: أربعةُ أنواعٍ للبناء (معجميّ، ومن الصيغة — أصيلان؛ وبالاتّصال،
  وتركيبيّ — عارضان)، وصنفُ الإعراب ثلاثيًّا، ووضعُ السطح (وصل/وقف) ليس نوعًا خامسًا، وقيدان: ثباتُ الآخر لا يعني غيابَ الموضع
  النحويّ، وغيابُ الحركة في النصّ لا يستلزم السكون. **التصميمُ قرارُ البنّاء**، والمرفقُ قُرئ بالأداة في الجلسة.

  **قطعةُ بنية خارج الضابط المجمَّد بقراءة البنّاء، تنتظر إمضاءَه:** لا تحكم على تركيبٍ من مصدرٍ بقراءةٍ جديدة، بل تعيد
  بناءَ أحكامٍ منقولةٍ بأسطرها (قطر الندى والألفية) قوانينَ في قاعدة `Aql/Qaida.lean`، وتستورد صفوفَ المبنيّ من
  `Jisr/MajariKalim.lean` (المبنيّ على ضابطٍ مجمَّد هناك) وضعًا معجميًّا. المدخلُ تحليلٌ يُعطى على عهدة المُدخِل (`Tahlil.haqaiq`):
  وقائعُ الرتبة صفر (الفئةُ المعجميّة، والقالبُ، واللاحقةُ، والبنيةُ، والموقعُ)؛ ولا تُقرأ من النصّ هنا.

  **البناء:**
  * القضايا `Qawl` ورتبتُها `rutba`: وقائعُ الرتبة صفر؛ و`murabAsl` (معربٌ أصلًا: الأصلُ في فئته الإعراب) و`bina` الأصيلُ في الرتبة ١؛
    و`bina` العارضُ في الرتبة ٢، ومقدّماتُه فيها `murabAsl` أبدًا (`arid_ala_murab`): العارضُ يُبنى فوق الإعراب الأصليّ.
  * القاعدةُ `qMabni` (الإصدار `mabni-0.1`، 26 قانونًا بالمحتوى) متدرّجة (`mutadarrija`)، وقوانينُها من قطر الندى والألفيّة
    بأسطرها (`asanidQatr`، `asanidAlfiyya`)، وما كان تعيينًا للبنّاء مسمًّى في «التعيين» أدناه.
  * الأصولُ `aslB`: وقائعُ التحليل في الرتبة صفر وحدها (`usul_sifr`)، والوضعُ المعجميّ `wadMujami a` لا يُدخله المُدخِل؛ يُقرأ من صفوف
    `MajariKalim.mabni` باللفظ (`wad_min_mujam`).
  * المرشَّحون `murashshahat` ثابتون من القاعدة (سلسلةٌ لكلّ قانونٍ ولكلّ ترخيصٍ لمقدّماته الوسطى)، والقبولُ بالفاحص `Qaida.maqbulM`
    على أصول التحليل (`maqbula`)؛ فكلُّ مقبولٍ مرخَّصٌ في القاعدة (`maqbula_murakhkhas`).
  * الحكمُ `hukm`: الرتبةُ الأعلى المقبولةُ تغلب (العارضُ فوق الأصيل)؛ ونوعان في رتبةٍ واحدة، أو معربٌ أصلًا مع مبنيٍّ أصيل، تعارضٌ
    يعلّق («لا حكم»)؛ وبلا مقبولٍ «لا حكم». والعلاماتُ المرخَّصة كلُّ ما قبله الفاحص في الرتبة الحاكمة (لغتان في «حيث» ليستا تعارضًا)،
    ولا علامةَ في الحكم إلّا من ادّعاءٍ مقبولٍ بسلسلته (`alama_min_maqbul`).
  * الحكمُ لا يقرأ الموضعَ ولا وضعَ السطح ولا تحقيقَ العلامة ولا المكتوب (`hukm_min_haqaiq` ونتائجُه): المبنيُّ ثابتُ الآخر في كلّ موضع
    والموضعُ باقٍ في السجلّ؛ وغيابُ الوقائع يعلّق كلَّ اقتراح (`ghiyab_yuallaq`): لا سكونَ من غياب الحركة في النصّ.
  * حكمُ الاقتراح `hukmIqtirah : Nizam.Phi.K3`: مرخَّصٌ إن وافق الصنفَ وعلامتُه مرخَّصة، وممتنعٌ إن خالف الصنفَ أو علامتُه خارج
    المرخَّصة، و«لا حكم» إن لا حكمَ أو لا علامةَ مرخَّصةً (كحرفٍ لا صفَّ له) أو كان الاقتراحُ «لا حكم» أو علامةَ معرب (تُحكم بالموضع
    في `Jisr/MajariKalim.lean`، لا هنا). ولا يُرخَّص سكونٌ إلّا وله سلسلةٌ مقبولة (`sukun_min_qanun`).

  **التعيين (البنّاء):** إدخالُ قطر الندى والألفيّة قوانينَ بألفاظ الأقسام في هذا الملفّ؛ و`murabAsl` للمضارع من «وأعربوا مضارعا
  إن عريا» وللاسم المتمكّن من «معرب وهو ما يتغير أواخره»، ولقبل/بعد من «وأعربوا نصبا إذا ما نكرا»؛ وبناءُ المنادى المفرد المعرفة
  على الضمّ وحدَه (المثنّى والجمعُ خارج المجال)؛ وعلامةُ الحرف وغيرِ المتمكّن من صفوف `MajariKalim.mabni` وحدها، وما لا صفَّ له
  مبنيٌّ بلا علامة؛ و«قبل» و«بعد» بوجهين على عهدة المُدخِل: بفئة `zarfQablBad` معربٌ أصلًا ثمّ مبنيٌّ تركيبيًّا مقطوعًا عن الإضافة (القطر
  س50–51)، وبفئة `ghayrMutamakkin` مبنيٌّ معجميًّا على الضمّ بصفّه في `MajariKalim.mabni` (سيبويه س139)، والوضعُ يُطبع في الحالين ولا يحكم
  إلّا بقانونه؛ وأمرُ المعتلّ على حذف الآخر، وأمرُ الاثنين والجماعة والمخاطبة على حذف النون؛ ولواحقُ لم يُبنَ لها قانون
  (ألفُ الاثنين وتاءُ التأنيث في الماضي) «لا حكم». و«والأصل في المبني أن يسكنا» (الألفيّة س68) منقولٌ ولا يُطبَّق: السكونُ لا
  يُرخَّص افتراضًا، بل بشاهدِ وضعٍ أو قانونٍ باسمه (`sukun_min_qanun`).

  **المبرهنات (37؛ بالمعيار الموحَّد في `Nizam/Asas.lean`):**
  * لكلّ (12): `usul_sifr`، `sifr_asl`، `wad_min_mujam`، `maqbula_sub`، `maqbula_murakhkhas`، `maqbulM_awwal`، `maqbula_farigh`،
    `ghiyab_la_hukm`، `ghiyab_yuallaq`، `alamat_hukmMin`، `alama_min_maqbul`، `sukun_min_qanun`.
  * تعريفيّة (10): `hukm_min_haqaiq`، `hukm_mawdi`، `hukm_wad`، `hukm_tahqiq`، `hukm_maktub`، `mabni_thabit_akhir`، `sath_ghayr_zahir`،
    `laHukm_U`، `iqtirah_laHukm_U`، `iqtirah_P`.
  * على الشاهد (15): `mutadarrija`، `arid_ala_murab`، `asil_min_sifr`، `murashshahat_awwal`، `hukmMin_farigh`، `adad_qawanin`،
    `shahid_mujami`، `shahid_sigha`، `shahid_amr`، `shahid_mudari`، `shahid_ittisal`، `shahid_tarkibi`، `shahid_taarud`،
    `shahid_iqtirah`، `murab_yataghayyar` (على `MajariKalim.jawab`).
  مسلّماتُها من الثلاث؛ بلا sorry ولا axiom ولا native_decide.

  **الحدّ:** المدخلُ تحليلٌ يُعطى، ولا يُقرأ قالبٌ ولا لاحقةٌ ولا موقعٌ من الخلايا هنا؛ وعلامةُ المعرب بالموضع في `Jisr/MajariKalim.lean`
  وليست هنا؛ والمنادى المثنّى والجمعُ، والمضارعُ المعتلّ، وبناءُ الأعداد المركّبة والأسماء المبنيّة بالشبه (الألفيّة س62–64) غيرُ مبنيّة
  قوانينَ؛ والوضعُ المعجميّ مقصورٌ على صفوف `MajariKalim.mabni` (22 صفًّا)؛ وسطحُ الوقف لـ`Dal/WaqfSibawayhi.lean`؛ ولا يستدعي هذه
  القطعةَ القارئُ ولا المحرّك.
-/
import Aql.Qaida
import Nizam.Phi
import Jisr.MajariKalim

namespace Jisr
namespace MabniJabr

open Jisr.MajariKalim (Alama)
open Qaida (Qanun KhatwaM IddiaM)

/-! ## الأنواع -/

/-- نوعُ البناء: معجميٌّ ومن الصيغة (أصيلان)، وبالاتّصال وتركيبيٌّ (عارضان). -/
inductive NawBina
  | mujami | sigha | ittisal | tarkibi
  deriving DecidableEq, Repr

def NawBina.asil : NawBina → Bool
  | .mujami | .sigha => true
  | .ittisal | .tarkibi => false

/-- وضعُ السطح: وصلٌ أو وقف — ليس نوعًا للبناء، ولا يقرؤه الحكم. -/
inductive Wad
  | wasl | waqf
  deriving DecidableEq, Repr

/-- تحقيقُ علامة الآخر في النصّ: ظاهرةٌ، أو مقدَّرةٌ، أو غيرُ مكتوبة — ولا يقرؤه الحكم. -/
inductive Tahqiq
  | zahir | muqaddar | ghayrMaktub
  deriving DecidableEq, Repr

/-- صنفُ الإعراب: معرب، مبني، لا حكم. -/
inductive Sinf
  | murab | mabni | laHukm
  deriving DecidableEq, Repr

/-- الفئةُ المعجميّة (واقعةٌ من التحليل). -/
inductive Fia
  | harf | ismMutamakkin | ghayrMutamakkin | zarfQablBad
  deriving DecidableEq, Repr

/-- قالبُ الفعل (واقعةٌ من التحليل). -/
inductive Qalib
  | madi | amr | mudari
  deriving DecidableEq, Repr

/-- لاحقةُ الفعل (واقعةٌ من التحليل؛ `bila`: التحليلُ يقرّر أن لا لاحقة). -/
inductive Lahiqa
  | bila | wawJamaa | damirRafMutaharrik | niswa | tawkidMubashir | alifIthnayn | yaMukhataba
  deriving DecidableEq, Repr

/-- بنيةُ الفعل: صحيحُ الآخر أو معتلُّه (واقعةٌ من التحليل). -/
inductive Bunya
  | sahih | mutall
  deriving DecidableEq, Repr

/-- شاهدُ الموقع النحويّ الذي يُبنى له الاسم (واقعةٌ من التحليل). -/
inductive Mawqi
  | nidaMufradMarifa | ismLaNafiya | qatIdafa
  deriving DecidableEq, Repr

/-- القضايا: وقائعُ الرتبة صفر، والوضعُ المعجميّ، والمعربُ أصلًا، والبناءُ بنوعه وعلامته. -/
inductive Qawl
  | fia (f : Fia)
  | qalib (q : Qalib)
  | lahiqa (l : Lahiqa)
  | bunya (b : Bunya)
  | mawqi (m : Mawqi)
  | wadMujami (a : Alama)
  | murabAsl
  | bina (n : NawBina) (a : Option Alama)
  deriving DecidableEq, Repr

/-- الرتبة: الوقائعُ والوضعُ صفر؛ المعربُ أصلًا والبناءُ الأصيل ١؛ البناءُ العارض ٢. -/
def rutba : Qawl → Nat
  | .fia _ | .qalib _ | .lahiqa _ | .bunya _ | .mawqi _ | .wadMujami _ => 0
  | .murabAsl => 1
  | .bina n _ => if n.asil then 1 else 2

def aridB : Qawl → Bool
  | .bina n _ => !n.asil
  | _ => false

def isWad : Qawl → Bool
  | .wadMujami _ => true
  | _ => false

/-! ## القاعدة -/

def q (ism : String) (muq : List Qawl) (nat : Qawl) : Qanun Qawl := ⟨ism, muq, nat⟩

/-- قوانينُ الوضع المعجميّ للحرف ولغير المتمكّن، على العلامات الأربع. -/
def qawaninWad : List (Qanun Qawl) :=
  [Alama.damma, .fatha, .kasra, .sukun].flatMap fun a =>
    [q "hw" [.fia .harf, .wadMujami a] (.bina .mujami (some a)),
     q "gw" [.fia .ghayrMutamakkin, .wadMujami a] (.bina .mujami (some a))]

/-- القاعدة: 26 قانونًا بالمحتوى، إصدارُها `mabni-0.1`. -/
def qMabni : Qaida.Qaida Qawl := ⟨"mabni-0.1",
  [-- الرتبة ١، أصيل: الماضي (قطر س55–57)
   q "mf" [.qalib .madi, .lahiqa .bila] (.bina .sigha (some .fatha)),
   q "mwd" [.qalib .madi, .lahiqa .wawJamaa] (.bina .sigha (some .damma)),
   q "mds" [.qalib .madi, .lahiqa .damirRafMutaharrik] (.bina .sigha (some .sukun)),
   -- الأمر (قطر س59–62)
   q "as" [.qalib .amr, .lahiqa .bila, .bunya .sahih] (.bina .sigha (some .sukun)),
   q "aha" [.qalib .amr, .lahiqa .bila, .bunya .mutall] (.bina .sigha (some .hadhfAkhir)),
   q "ana" [.qalib .amr, .lahiqa .alifIthnayn] (.bina .sigha (some .hadhfNun)),
   q "anw" [.qalib .amr, .lahiqa .wawJamaa] (.bina .sigha (some .hadhfNun)),
   q "any" [.qalib .amr, .lahiqa .yaMukhataba] (.bina .sigha (some .hadhfNun)),
   -- المعربُ أصلًا (قطر س47، س68؛ الألفيّة س65، س66، س535)
   q "mu" [.qalib .mudari] .murabAsl,
   q "iu" [.fia .ismMutamakkin] .murabAsl,
   q "zu" [.fia .zarfQablBad] .murabAsl,
   -- الحرفُ وغيرُ المتمكّن (قطر س49، س71–72؛ الألفيّة س62، س68)
   q "hm" [.fia .harf] (.bina .mujami none),
   q "gm" [.fia .ghayrMutamakkin] (.bina .mujami none)]
  ++ qawaninWad ++
  [-- الرتبة ٢، عارض بالاتّصال (قطر س67–68؛ الألفيّة س66–67)
   q "ns" [.murabAsl, .qalib .mudari, .lahiqa .niswa] (.bina .ittisal (some .sukun)),
   q "tf" [.murabAsl, .qalib .mudari, .lahiqa .tawkidMubashir] (.bina .ittisal (some .fatha)),
   -- عارض تركيبيّ (قطر س272–273، س202–203، س50–51؛ الألفيّة س533–534)
   q "nd" [.murabAsl, .fia .ismMutamakkin, .mawqi .nidaMufradMarifa] (.bina .tarkibi (some .damma)),
   q "ln" [.murabAsl, .fia .ismMutamakkin, .mawqi .ismLaNafiya] (.bina .tarkibi (some .fatha)),
   q "qi" [.murabAsl, .fia .zarfQablBad, .mawqi .qatIdafa] (.bina .tarkibi (some .damma))]⟩

/-- **متدرّجة** (على الشاهد): لا قانونَ بلا مقدّمة، ومقدّماتُه أدنى رتبةً من نتيجته. -/
theorem mutadarrija : Qaida.Mutadarrija qMabni rutba := by
  unfold Qaida.Mutadarrija; decide

/-- **العارضُ على المعرب أصلًا** (على الشاهد): كلُّ قانونٍ نتيجتُه بناءٌ عارض، `murabAsl` من مقدّماته. -/
theorem arid_ala_murab : ∀ r ∈ qMabni.qawanin, aridB r.natija = true → Qawl.murabAsl ∈ r.muqaddimat := by
  decide

/-- **الأصيلُ من الصفر** (على الشاهد): كلُّ قانونٍ نتيجتُه في الرتبة ١ مقدّماتُه كلُّها وقائعُ الرتبة صفر. -/
theorem asil_min_sifr : ∀ r ∈ qMabni.qawanin, rutba r.natija = 1 → ∀ m ∈ r.muqaddimat, rutba m = 0 := by
  decide

/-- **عددُ القوانين** (على الشاهد): 26. -/
theorem adad_qawanin : qMabni.qawanin.length = 26 := by decide

/-! ## التحليلُ والأصول -/

/-- سجلُّ الكلمة: اللفظُ، ووقائعُ التحليل، والموضعُ النحويّ (يبقى في السجلّ ولا يقرؤه الحكم)، ووضعُ السطح،
    وتحقيقُ العلامة في النصّ، والمكتوبُ منها. -/
structure Tahlil where
  lafz   : String
  haqaiq : List Qawl
  mawdi  : MajariKalim.Mawdi
  wad    : Wad
  tahqiq : Tahqiq
  maktub : Option Alama
  deriving DecidableEq, Repr

/-- الوضعُ المعجميّ للفظ: علاماتُ صفّه في `MajariKalim.mabni`، وإلّا لا شيء. -/
def wadOf (lafz : String) : List Alama :=
  match MajariKalim.mabniOf lafz with
  | .alamat l true => l
  | _ => []

/-- الأصول: وقائعُ التحليل في الرتبة صفر، والوضعُ المعجميّ من الصفوف لا من المُدخِل؛ وما فوق الصفر ليس أصلًا. -/
def aslB (t : Tahlil) : Qawl → Bool
  | .wadMujami a => decide (a ∈ wadOf t.lafz)
  | .murabAsl => false
  | .bina _ _ => false
  | p => decide (p ∈ t.haqaiq)

/-- **الأصولُ في الصفر** (لكلّ): ما قبله `aslB` رتبتُه صفر. -/
theorem usul_sifr (t : Tahlil) (p : Qawl) (h : aslB t p = true) : rutba p = 0 := by
  cases p <;> simp_all [aslB, rutba]

/-- **ما رتبتُه صفر لا يُرخَّص إلّا أصلًا** (لكلّ؛ من `Qaida.rutba_sifr_asl` بالتدرّج). -/
theorem sifr_asl (A : Qawl → Prop) {p : Qawl} (h : Qaida.Murakhkhas qMabni A p) (h0 : rutba p = 0) : A p :=
  Qaida.rutba_sifr_asl qMabni rutba A mutadarrija h h0

/-- **الوضعُ من المعجم** (لكلّ): الوضعُ المعجميّ يُقبل أصلًا إذا وفقط إذا كانت علامتُه في صفّ اللفظ، أيًّا كانت الوقائع. -/
theorem wad_min_mujam (t : Tahlil) (a : Alama) : aslB t (.wadMujami a) = true ↔ a ∈ wadOf t.lafz := by
  simp [aslB]

/-! ## المرشَّحون والقبول -/

def qawaninNatija (p : Qawl) : List (Qanun Qawl) := qMabni.qawanin.filter (·.natija == p)

/-- سلاسلُ قضيّةٍ وسطى (الرتبة ١): لكلّ قانونٍ نتيجتُه هي، أصولُه ثمّ هو. -/
def salasil1 (p : Qawl) : List (List (KhatwaM Qawl)) :=
  (qawaninNatija p).map fun s => s.muqaddimat.map KhatwaM.asl ++ [KhatwaM.qanun s]

/-- سلاسلُ قانون: أصولُه، ثمّ سلسلةٌ لكلّ مقدّمةٍ وسطى (جداءً)، ثمّ القانون. -/
def salasil (r : Qanun Qawl) : List (List (KhatwaM Qawl)) :=
  let usul := (r.muqaddimat.filter (rutba · == 0)).map KhatwaM.asl
  let wusta := r.muqaddimat.filter (rutba · == 1)
  (wusta.foldl (fun acc p => acc.flatMap fun pre => (salasil1 p).map (pre ++ ·)) [usul]).map (· ++ [KhatwaM.qanun r])

/-- المرشَّحون: ادّعاءٌ بسلسلته لكلّ قانونٍ ولكلّ سلسلةٍ له — ثابتون من القاعدة، لا من التحليل. -/
def murashshahat : List (IddiaM Qawl) :=
  qMabni.qawanin.flatMap fun r => (salasil r).map fun s => ⟨r.natija, s⟩

/-- المقبولُ: ما قبله الفاحص بالمحتوى على أصول التحليل. -/
def maqbula (t : Tahlil) : List (IddiaM Qawl) :=
  murashshahat.filter fun c => Qaida.maqbulM qMabni (aslB t) c

/-- (لكلّ) المقبولُ من المرشَّحين. -/
theorem maqbula_sub (t : Tahlil) : ∀ c ∈ maqbula t, c ∈ murashshahat := fun _ hc =>
  (List.mem_filter.1 hc).1

/-- **سلامةُ القبول** (لكلّ): كلُّ مقبولٍ مرخَّصٌ في القاعدة على أصول التحليل. -/
theorem maqbula_murakhkhas (t : Tahlil) :
    ∀ c ∈ maqbula t, Qaida.Murakhkhas qMabni (fun y => aslB t y = true) c.qawl := fun c hc =>
  Qaida.maqbulM_murakhkhas qMabni (aslB t) c (List.mem_filter.1 hc).2

/-- أوّلُ خطوة المرشَّح أصلٌ ليس وضعًا معجميًّا. -/
def awwalGhayrWad (c : IddiaM Qawl) : Bool :=
  match c.silsila with
  | .asl p :: _ => !isWad p
  | _ => false

/-- (على الشاهد) كلُّ مرشَّحٍ أوّلُ خطوته واقعةٌ من التحليل. -/
theorem murashshahat_awwal : ∀ c ∈ murashshahat, awwalGhayrWad c = true := by decide

/-- (لكلّ) ادّعاءٌ أوّلُ خطوته أصلٌ مردود لا يقبله الفاحص. -/
theorem maqbulM_awwal (A : Qawl → Bool) (c : IddiaM Qawl) (p : Qawl) (ks : List (KhatwaM Qawl))
    (hc : c.silsila = .asl p :: ks) (hp : A p = false) : Qaida.maqbulM qMabni A c = false := by
  unfold Qaida.maqbulM
  rw [hc]
  simp [Qaida.fahsM, Qaida.tatbiqM, hp]

/-- **بلا وقائع لا مقبول** (لكلّ). -/
theorem maqbula_farigh (t : Tahlil) (h : t.haqaiq = []) : maqbula t = [] := by
  apply List.filter_eq_nil_iff.2
  intro c hc
  have ha := murashshahat_awwal c hc
  unfold awwalGhayrWad at ha
  split at ha
  · rename_i p ks hs
    have hp : aslB t p = false := by
      cases p <;> simp_all [isWad, aslB]
    simp [maqbulM_awwal (aslB t) c p ks hs hp]
  · cases ha

/-! ## الحكم -/

/-- حكمُ الكلمة: الصنفُ، ونوعُ البناء إن كانت مبنيّة، والعلاماتُ المرخَّصة. -/
structure Hukm where
  sinf   : Sinf
  naw    : Option NawBina
  alamat : List Alama
  deriving DecidableEq, Repr

/-- ادّعاءاتُ البناء المقبولة في رتبةٍ (أصيل أو عارض) بنوعها وعلامتها. -/
def binat (asil : Bool) (acc : List Qawl) : List (NawBina × Option Alama) :=
  acc.filterMap fun p =>
    match p with
    | .bina n a => if n.asil == asil then some (n, a) else none
    | _ => none

def alamatMin (l : List (NawBina × Option Alama)) : List Alama := l.filterMap (·.2)

/-- النوعُ الواحد في القائمة، وإلّا تعارض. -/
def nawWahid : List (NawBina × Option Alama) → Option NawBina
  | [] => none
  | (n, _) :: rest => if rest.all (·.1 == n) then some n else none

def laHukm : Hukm := ⟨.laHukm, none, []⟩

/-- الحكمُ من القضايا المقبولة: العارضُ يغلب، ثمّ الأصيلُ ما لم يعارضه المعربُ أصلًا، ثمّ المعرب؛ والتعارضُ يعلّق. -/
def hukmMin (acc : List Qawl) : Hukm :=
  let arid := binat false acc
  let asil := binat true acc
  let murab := acc.contains .murabAsl
  if arid ≠ [] then
    match nawWahid arid with
    | some n => ⟨.mabni, some n, alamatMin arid⟩
    | none => laHukm
  else if asil ≠ [] then
    if murab then laHukm
    else match nawWahid asil with
      | some n => ⟨.mabni, some n, alamatMin asil⟩
      | none => laHukm
  else if murab then ⟨.murab, none, []⟩ else laHukm

/-- القضايا المقبولة. -/
def aqwal (t : Tahlil) : List Qawl := (maqbula t).map (·.qawl)

def hukm (t : Tahlil) : Hukm := hukmMin (aqwal t)

/-- (تعريفيّة) الحكمُ من اللفظ والوقائع وحدهما. -/
theorem hukm_min_haqaiq (t : Tahlil) : hukm t = hukm ⟨t.lafz, t.haqaiq, .bilaAmil, .wasl, .zahir, none⟩ := rfl

/-- (تعريفيّة) **الحكمُ لا يقرأ الموضع**: المبنيُّ ثابتُ الآخر في كلّ موضع، والموضعُ باقٍ في السجلّ. -/
theorem hukm_mawdi (t : Tahlil) (m : MajariKalim.Mawdi) : hukm { t with mawdi := m } = hukm t := rfl

/-- (تعريفيّة) **وضعُ السطح لا يغيّر الحكم**: الوقفُ ليس نوعًا للبناء. -/
theorem hukm_wad (t : Tahlil) (w : Wad) : hukm { t with wad := w } = hukm t := rfl

/-- (تعريفيّة) **تحقيقُ العلامة لا يغيّر الحكم**: الظاهرةُ والمقدَّرةُ وغيرُ المكتوبة سواء. -/
theorem hukm_tahqiq (t : Tahlil) (x : Tahqiq) : hukm { t with tahqiq := x } = hukm t := rfl

/-- (تعريفيّة) **المكتوبُ لا يغيّر الحكم**: لا حركةَ تُقرأ من السطح. -/
theorem hukm_maktub (t : Tahlil) (a : Option Alama) : hukm { t with maktub := a } = hukm t := rfl

/-- (تعريفيّة) المبنيُّ ثابتُ الآخر: حكمُه واحدٌ في المواضع كلّها. -/
theorem mabni_thabit_akhir (t : Tahlil) (_ : (hukm t).sinf = .mabni) (m m' : MajariKalim.Mawdi) :
    hukm { t with mawdi := m } = hukm { t with mawdi := m' } := rfl

/-- (على الشاهد) بلا مقبولٍ «لا حكم». -/
theorem hukmMin_farigh : hukmMin [] = laHukm := by decide

/-- **الغيابُ لا يُنشئ حكمًا** (لكلّ): بلا وقائع «لا حكم»، أيًّا كان اللفظُ والموضعُ والسطح. -/
theorem ghiyab_la_hukm (t : Tahlil) (h : t.haqaiq = []) : hukm t = laHukm := by
  unfold hukm aqwal
  rw [maqbula_farigh t h]
  exact hukmMin_farigh

/-- (لكلّ) كلُّ علامةٍ في حكم القضايا من ادّعاء بناءٍ فيها. -/
theorem alamat_hukmMin (acc : List Qawl) (a : Alama) (h : a ∈ (hukmMin acc).alamat) :
    ∃ n, Qawl.bina n (some a) ∈ acc := by
  have key : ∀ b, a ∈ alamatMin (binat b acc) → ∃ n, Qawl.bina n (some a) ∈ acc := by
    intro b hb
    simp only [alamatMin, binat, List.mem_filterMap] at hb
    obtain ⟨⟨n, oa⟩, ⟨p, hp, hpf⟩, hoa⟩ := hb
    cases p <;> simp at hpf
    obtain ⟨-, rfl, rfl⟩ := hpf
    simp at hoa
    subst hoa
    exact ⟨_, hp⟩
  unfold hukmMin at h
  simp only at h
  split at h
  · split at h
    · exact key false h
    · simp [laHukm] at h
  · split at h
    · split at h
      · simp [laHukm] at h
      · split at h
        · exact key true h
        · simp [laHukm] at h
    · split at h
      · simp at h
      · simp [laHukm] at h

/-- **لا علامةَ بلا سلسلة** (لكلّ): كلُّ علامةٍ في الحكم من ادّعاءٍ مقبولٍ بسلسلته. -/
theorem alama_min_maqbul (t : Tahlil) (a : Alama) (h : a ∈ (hukm t).alamat) :
    ∃ c ∈ maqbula t, ∃ n, c.qawl = Qawl.bina n (some a) := by
  obtain ⟨n, hn⟩ := alamat_hukmMin (aqwal t) a h
  unfold aqwal at hn
  obtain ⟨c, hc, hq⟩ := List.mem_map.1 hn
  exact ⟨c, hc, n, hq⟩

/-! ## حكمُ الاقتراح -/

/-- اقتراحٌ يُحكم عليه: صنفٌ وعلامةٌ اختياريّة. -/
structure Iqtirah where
  sinf  : Sinf
  alama : Option Alama
  deriving DecidableEq, Repr

/-- حكمُ الاقتراح ثلاثيًّا: الاقتراحُ لا يُرخِّص شيئًا، والحكمُ من الوقائع وحدها. -/
def hukmIqtirah (t : Tahlil) (iq : Iqtirah) : Nizam.Phi.K3 :=
  let h := hukm t
  if iq.sinf = .laHukm then .U
  else match h.sinf with
    | .laHukm => .U
    | .murab => if iq.sinf = .murab then (if iq.alama = none then .P else .U) else .N
    | .mabni =>
      if iq.sinf = .mabni then
        match iq.alama with
        | none => .P
        | some a => if h.alamat.contains a then .P else if h.alamat = [] then .U else .N
      else .N

/-- (تعريفيّة) لا حكمَ على الكلمة فكلُّ اقتراحٍ معلَّق. -/
theorem laHukm_U (t : Tahlil) (iq : Iqtirah) (h : (hukm t).sinf = .laHukm) : hukmIqtirah t iq = .U := by
  unfold hukmIqtirah; simp [h]

/-- السطحُ: العلامةُ المكتوبةُ إن كانت ظاهرةً في النصّ، وإلّا لا شيء — عرضٌ لا يدخل الحكم. -/
def sath (t : Tahlil) : Option Alama := if t.tahqiq = .zahir then t.maktub else none

/-- (تعريفيّة) **السطحُ لا يُقرأ إلّا ظاهرًا**: ما ليس ظاهرًا في النصّ (مقدَّرٌ أو غيرُ مكتوب) لا يُطبع علامةً — وهو عرضٌ لا حكم. -/
theorem sath_ghayr_zahir (t : Tahlil) (h : t.tahqiq ≠ .zahir) : sath t = none := by
  unfold sath; simp [h]

/-- (تعريفيّة) الاقتراحُ «لا حكم» معلَّقٌ أبدًا: الامتناعُ لا يُرخَّص ولا يُمنع. -/
theorem iqtirah_laHukm_U (t : Tahlil) (iq : Iqtirah) (h : iq.sinf = .laHukm) : hukmIqtirah t iq = .U := by
  unfold hukmIqtirah; simp [h]

/-- (تعريفيّة) لا يُرخَّص اقتراحٌ إلّا بموافقة صنفه حكمَ الوقائع. -/
theorem iqtirah_P (t : Tahlil) (iq : Iqtirah) (h : hukmIqtirah t iq = .P) : iq.sinf = (hukm t).sinf := by
  unfold hukmIqtirah at h
  simp only at h
  cases hs : (hukm t).sinf <;> cases hi : iq.sinf <;> simp [hs, hi] at h ⊢

/-- **الغيابُ يعلّق كلَّ اقتراح** (لكلّ): بلا وقائع لا يُرخَّص سكونٌ ولا يُمنع — غيابُ الحركة في النصّ ليس سكونًا. -/
theorem ghiyab_yuallaq (t : Tahlil) (h : t.haqaiq = []) (iq : Iqtirah) : hukmIqtirah t iq = .U :=
  laHukm_U t iq (by rw [ghiyab_la_hukm t h]; rfl)

/-- **لا سكونَ بلا قانون** (لكلّ): السكونُ المرخَّص له ادّعاءٌ مقبولٌ بسلسلته في القاعدة. -/
theorem sukun_min_qanun (t : Tahlil) (h : hukmIqtirah t ⟨.mabni, some .sukun⟩ = .P) :
    ∃ c ∈ maqbula t, ∃ n, c.qawl = Qawl.bina n (some .sukun) := by
  apply alama_min_maqbul
  unfold hukmIqtirah at h
  simp only at h
  cases hs : (hukm t).sinf <;> simp [hs] at h
  by_cases hm : Alama.sukun ∈ (hukm t).alamat
  · exact hm
  · exfalso
    simp [hm] at h
    split at h <;> simp at h

/-! ## الشواهد -/

/-- سجلٌّ في الوصل بلا عامل، علامتُه ظاهرة. -/
def tahlil (lafz : String) (h : List Qawl) : Tahlil := ⟨lafz, h, .bilaAmil, .wasl, .zahir, none⟩

/-- **الوضعُ المعجميّ** (على الشاهد): «من» وغيرُ المتمكّن على السكون، و«قد» على السكون، و«حيث» بلغتين، و«لو» (لا صفَّ له)
    مبنيٌّ بلا علامة. -/
theorem shahid_mujami :
    hukm (tahlil "من" [.fia .ghayrMutamakkin]) = ⟨.mabni, some .mujami, [.sukun]⟩ ∧
    hukm (tahlil "قد" [.fia .harf]) = ⟨.mabni, some .mujami, [.sukun]⟩ ∧
    hukm (tahlil "حيث" [.fia .ghayrMutamakkin]) = ⟨.mabni, some .mujami, [.damma, .fatha]⟩ ∧
    hukm (tahlil "لو" [.fia .harf]) = ⟨.mabni, some .mujami, []⟩ := by
  decide

/-- **البناءُ من الصيغة: الماضي** (على الشاهد): «ضرب» فتحة، و«ضربوا» ضمّة، و«ضربت» سكون؛ وبألف الاثنين «لا حكم». -/
theorem shahid_sigha :
    hukm (tahlil "ضرب" [.qalib .madi, .lahiqa .bila]) = ⟨.mabni, some .sigha, [.fatha]⟩ ∧
    hukm (tahlil "ضربوا" [.qalib .madi, .lahiqa .wawJamaa]) = ⟨.mabni, some .sigha, [.damma]⟩ ∧
    hukm (tahlil "ضربت" [.qalib .madi, .lahiqa .damirRafMutaharrik]) = ⟨.mabni, some .sigha, [.sukun]⟩ ∧
    hukm (tahlil "ضربا" [.qalib .madi, .lahiqa .alifIthnayn]) = laHukm := by
  decide

/-- **البناءُ من الصيغة: الأمر** (على الشاهد): «اضرب» سكون، و«اغز» حذفُ الآخر، و«قوموا» حذفُ النون. -/
theorem shahid_amr :
    hukm (tahlil "اضرب" [.qalib .amr, .lahiqa .bila, .bunya .sahih]) = ⟨.mabni, some .sigha, [.sukun]⟩ ∧
    hukm (tahlil "اغز" [.qalib .amr, .lahiqa .bila, .bunya .mutall]) = ⟨.mabni, some .sigha, [.hadhfAkhir]⟩ ∧
    hukm (tahlil "قوموا" [.qalib .amr, .lahiqa .wawJamaa]) = ⟨.mabni, some .sigha, [.hadhfNun]⟩ := by
  decide

/-- **المعرب** (على الشاهد): المضارعُ العاري، والاسمُ المتمكّن، و«قبل» مضافًا؛ ولا علامةَ هنا. -/
theorem shahid_mudari :
    hukm (tahlil "يكتب" [.qalib .mudari, .lahiqa .bila]) = ⟨.murab, none, []⟩ ∧
    hukm (tahlil "زيد" [.fia .ismMutamakkin]) = ⟨.murab, none, []⟩ ∧
    hukm (tahlil "قبل" [.fia .zarfQablBad]) = ⟨.murab, none, []⟩ := by
  decide

/-- **البناءُ العارض بالاتّصال** (على الشاهد): «يكتبن» سكون، و«لينبذن» فتحة — فوق الإعراب الأصليّ. -/
theorem shahid_ittisal :
    hukm (tahlil "يكتبن" [.qalib .mudari, .lahiqa .niswa]) = ⟨.mabni, some .ittisal, [.sukun]⟩ ∧
    hukm (tahlil "لينبذن" [.qalib .mudari, .lahiqa .tawkidMubashir]) = ⟨.mabni, some .ittisal, [.fatha]⟩ := by
  decide

/-- **البناءُ العارض التركيبيّ** (على الشاهد): «يا زيد» ضمّة، و«لا رجل» فتحة، و«قبل» مقطوعًا عن الإضافة ضمّة؛ و«قبل» بفئة غير المتمكّن
    معجميًّا على الضمّ (صفُّها في `MajariKalim.mabni`). -/
theorem shahid_tarkibi :
    hukm (tahlil "زيد" [.fia .ismMutamakkin, .mawqi .nidaMufradMarifa]) = ⟨.mabni, some .tarkibi, [.damma]⟩ ∧
    hukm (tahlil "رجل" [.fia .ismMutamakkin, .mawqi .ismLaNafiya]) = ⟨.mabni, some .tarkibi, [.fatha]⟩ ∧
    hukm (tahlil "قبل" [.fia .zarfQablBad, .mawqi .qatIdafa]) = ⟨.mabni, some .tarkibi, [.damma]⟩ ∧
    hukm (tahlil "قبل" [.fia .ghayrMutamakkin]) = ⟨.mabni, some .mujami, [.damma]⟩ := by
  decide

/-- **التعارضُ يعلّق** (على الشاهد): حرفٌ ومضارعٌ معًا، أو ماضٍ ومضارع (معربٌ أصلًا مع مبنيٍّ أصيل)، ونوعان أصيلان (حرفٌ وماضٍ)، ونوعان
    عارضان (نونُ النسوة ونداءٌ) «لا حكم»؛ وبلا وقائع «لا حكم». -/
theorem shahid_taarud :
    hukm (tahlil "قد" [.fia .harf, .qalib .mudari]) = laHukm ∧
    hukm (tahlil "ضرب" [.qalib .madi, .lahiqa .bila, .qalib .mudari]) = laHukm ∧
    hukm (tahlil "قد" [.fia .harf, .qalib .madi, .lahiqa .bila]) = laHukm ∧
    hukm (tahlil "زيد" [.qalib .mudari, .lahiqa .niswa, .fia .ismMutamakkin, .mawqi .nidaMufradMarifa]) = laHukm ∧
    hukm (tahlil "ضرب" []) = laHukm := by
  decide

/-- **حكمُ الاقتراح** (على الشاهد): السكونُ على «من» مرخَّص، والفتحةُ عليها ممتنعة، و«معرب» لها ممتنع؛ والسكونُ على «لو»
    معلَّق (لا شاهدَ وضع)، وعلى «يكتب» مبنيًّا ممتنع، ومعربًا بعلامةٍ معلَّق (العلامةُ بالموضع لا هنا)، ومعربًا بلا علامة مرخَّص؛
    والسكونُ بلا وقائع وبعلامةٍ غيرِ مكتوبة معلَّق. -/
theorem shahid_iqtirah :
    hukmIqtirah (tahlil "من" [.fia .ghayrMutamakkin]) ⟨.mabni, some .sukun⟩ = .P ∧
    hukmIqtirah (tahlil "من" [.fia .ghayrMutamakkin]) ⟨.mabni, some .fatha⟩ = .N ∧
    hukmIqtirah (tahlil "من" [.fia .ghayrMutamakkin]) ⟨.murab, none⟩ = .N ∧
    hukmIqtirah (tahlil "لو" [.fia .harf]) ⟨.mabni, some .sukun⟩ = .U ∧
    hukmIqtirah (tahlil "يكتب" [.qalib .mudari, .lahiqa .bila]) ⟨.mabni, some .sukun⟩ = .N ∧
    hukmIqtirah (tahlil "يكتب" [.qalib .mudari, .lahiqa .bila]) ⟨.murab, some .damma⟩ = .U ∧
    hukmIqtirah (tahlil "يكتب" [.qalib .mudari, .lahiqa .bila]) ⟨.murab, none⟩ = .P ∧
    hukmIqtirah ⟨"ضرب", [], .bilaAmil, .waqf, .ghayrMaktub, none⟩ ⟨.mabni, some .sukun⟩ = .U := by
  decide

/-- **المعربُ يتغيّر آخرُه بالموضع** (على الشاهد، على `MajariKalim.jawab`): «زيد» رفعًا غيرُه نصبًا؛ وما هنا لا يقرأ الموضع. -/
theorem murab_yataghayyar :
    MajariKalim.jawab ⟨.ismMutamakkin, "زيد", .raf⟩ ≠ MajariKalim.jawab ⟨.ismMutamakkin, "زيد", .nasb⟩ ∧
    hukm { tahlil "زيد" [.fia .ismMutamakkin] with mawdi := .raf } =
      hukm { tahlil "زيد" [.fia .ismMutamakkin] with mawdi := .nasb } := by
  decide

/-! ## الأسانيد (بأسطر المودَعين المختومين؛ يطابقها `tahaqquq/test_mabni.py` إن حضرا) -/

/-- قطر الندى (`qatr.txt`): (القانون، أوّلُ السطر، آخرُه، النصّ). -/
def asanidQatr : List (String × Nat × Nat × String) := [
  ("iu", 47, 47, "معرب وهو ما يتغير أواخره بسبب العوامل الداخلة عليه"),
  ("gm", 49, 49, "ومبني وهو بخلافه"),
  ("qi", 50, 51, "وكقبل وبعد وأخواتهما في لزوم الضم إذا حذف المضاف إليه ونوي معناه"),
  ("gw", 51, 52, "وكمن وكم في لزوم السكون وهو أصل البناء"),
  ("mf", 55, 55, "وبناؤه على الفتح كضرب"),
  ("mwd", 55, 56, "إلا مع واو الجماعة فيضم"),
  ("mds", 56, 56, "والضمير المرفوع المتحرك فيسكن"),
  ("mf_shibh", 56, 57, "ومنه نعم وبئس وعسى وليس في الأصح"),
  ("as", 59, 59, "وبناؤه على السكون"),
  ("aha", 60, 60, "إلا المعتل فعلى حذف آخره"),
  ("anw", 62, 62, "وقوموا وقومي فعلى حذف النون"),
  ("ns", 67, 67, "ويسكن آخره مع نون النسوة نحو يتربصن"),
  ("tf", 67, 68, "ويفتح مع نون التوكيد المباشرة لفظا وتقديرا نحو لينبذن"),
  ("mu", 68, 68, "ويعرب فيما عدا ذلك"),
  ("hm", 71, 72, "وجميع الحروف مبنية"),
  ("ln_shart", 202, 202, "وإن كان اسمها غير مضاف ولا شبهه"),
  ("ln", 203, 203, "بني على الفتح في نحو"),
  ("nd", 272, 273, "والمفرد المعرفة يبنى على ما يرفع به")]

/-- الألفيّة (`alfiyya.txt`). و«والأصل في المبني أن يسكنا» (س68) منقولٌ ولا يُطبَّق. -/
def asanidAlfiyya : List (String × Nat × Nat × String) := [
  ("gm", 62, 62, "والاسم منه معرب ومبني"),
  ("iu", 65, 65, "ومعرب الأسماء ما قد سلما"),
  ("mf", 66, 66, "وفعل أمر ومضي بنيا"),
  ("mu", 66, 67, "وأعربوا مضارعا إن عريا من نون توكيد مباشر ومن"),
  ("ns", 67, 67, "نون إناث كيرعن من فتن"),
  ("hm", 68, 68, "وكل حرف مستحق للبنا"),
  ("asl_sukun", 68, 68, "والأصل في المبني أن يسكنا"),
  ("gw", 69, 69, "ومنه ذو فتح وذو كسر وضم"),
  ("qi", 533, 533, "واضمم بناء غيرا ان عدمت ما"),
  ("qi_qabl", 534, 534, "قبل كغير بعد حسب أول"),
  ("zu", 535, 535, "وأعربوا نصبا إذا ما نكرا")]

end MabniJabr
end Jisr
