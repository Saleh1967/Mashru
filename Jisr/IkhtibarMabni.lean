import Jisr.AwzanJami
import Jisr.Adawat
import Jisr.MabniJabr
import Jisr.SullamImtidad

/-!
# اختبارُ المبنيّات على حدّ الواجهة 4c وبناءُ البرهان من المبنيّ وأنماط الأوزان

**الطلب** (رسالةُ المالك 2026-12-30، 23:57 بتوقيت عمّان، وقد سأل البنّاءُ «هل يغلق عند 4c للأفعال وحدها؟»): «موافق على ان الفعل الرباعي المبني 4c واختبر المبنيات
من الأفعال والاسماء وادوات الربط والاسماء المبنيات وبناء البرهان من المبني وانماط الاوزان». وقبله (22:47): «أغلق الفجوات ادخل الموقع باسمي اتا المالك وانت مفوض الامضاء».
**قراءةُ البنّاء للموافقة (تنتظر تصحيحَك إن أخطأت):** حدُّ **أصول الفعل** 4 (لا طولُ لفظه: «ضَرَبْتُمُوهُ» أطولُ من 4)، فالفعلُ يُغلق عند أربعةِ أصول، والاسمُ والحرفُ بحدٍّ لهما.
«أدواتُ الربط» هنا: صفوفُ الجدول التي بابُها (أوّلُ كلمةٍ منه) عطفٌ أو استدراكٌ أو إضرابٌ أو جزاءٌ أو جواب — تعيينُ البنّاء. وهذا الملفّ قطعةُ اختبارٍ لا حكمٌ على لفظٍ من مصدر
(خارج الضابط المجمَّد بقراءة البنّاء، ينتظر إمضاءَك)، وفوق `Jisr/SullamImtidad.lean` في الفرع نفسه.

**ما يُختبر وعلى أيّ مصدر** (الجدولان من مودَعين مختومين مولَّدين في المستودع؛ ولا مودَعَ هنا في الجلسة فلا يُعاد التحقّقُ من بصمتيهما):
* `Jisr.AwzanJami.jadwal` (682 صفًّا؛ أنماطُ الأوزان وعددُ أصول كلٍّ) — لحدّ الفعل 4، ولتسمية الصفوف الشاذّة بأرقامها.
* `Jisr.Adawat.jadwal` (271 صفًّا من الأدوات والمبنيّات بخلاياها وأصنافها الثمانية) — لحدود الأصناف ولاتّساق علامات البناء.
* `Jisr.MabniJabr` (قاعدةُ المبنيّ بسلاسلها: 26 قانونًا) — محرّكًا يُحكم به على صفوف الجدولين.

**حدودٌ لا بدّ من قولها:**
1. **اتّساقٌ بين مصدرين من وضع البنّاء، لا قياسٌ على مرجعٍ محجوب:** تشكيلُ جدول الأدوات وصنفُه تعيينُ البنّاء (`Adawat.lean`)، وعلاماتُ `MajariKalim.mabni` من أسطر الكتاب؛ فمطابقتُهما
   تفحص الاتّساق ولا تثبت صدقَ التشكيل. ومحرّكُ المبنيّ يُغذّى بصنف الصفّ (حرف ← `fia .harf`، اسم مبنيّ ← `fia .ghayrMutamakkin`) فحكمُه «مبنيّ» لكلّ صفٍّ منهما بالقانون لا بالاكتشاف.
2. **المطابقةُ باللفظ المجرَّد من التشكيل:** ألفاظٌ متجانسةُ الرسم (كُمْ الضميرُ و«كم» الاستفهاميّة، ثُمَّ وثَمَّ) تُطابَق باللفظ لا بالمعنى.
3. **تغطيةُ علامات المحرّك ضئيلة:** للمحرّك علامةٌ معجميّةٌ في 21 صفًّا فقط من 185 (حرف واسم مبنيّ)، وللباقي حكمُ «مبنيّ» بلا علامة. وخلايا الجدول نفسُها تحمل علامةَ كلّ صفّ، فاشتقاقُ الوضع المعجميّ منها
   ممكنٌ ولم يُفعل (يغيّر `MabniJabr` وقواعدَه).
4. **أنماطُ الأوزان أشكالٌ بلا لواحق:** صفوفُ جدول الأوزان صيغٌ مجرّدة، فالماضي المتّصلُ بضمير الرفع المتحرّك (سكون) أو واو الجماعة (ضمّ) خارج هذا الاختبار (لواحقُها في `AwzanJami.lawahiq`).
   وبابُ «رباعيّ مجهول وأمر» (33) يخلط ماضيًا ومضارعًا وأمرًا في بابٍ واحد فلم يُفحص هنا.
5. حدُّ الفعل 4 **قيدٌ وافق عليه المالك**، وما يشهد له الجدولُ هو **غيابُ فعلٍ خماسيّ الأصول فيه** لا امتناعُه: الجذرُ الخماسيّ مرخَّصٌ في الجبر (`SullamImtidad.hadd_4_yamna5`).

**المبرهنات هنا: 18** بالمعيار الموحَّد (`Nizam/Asas.lean`؛ والتطبيقُ يدويّ): **15 على الشاهد** (decide على الجدولين أو على محرّك المبنيّ: `fil_usul_arba`، `khumasi_asma`، `hadd_sinf`، `fawq_arba`،
`fil_mabni_arba`، `rabt_hadd`، `mabni_kull_satr`، `wad_yuwafiq_khalaya`، `qabl_bad_murab`، `madi_akhir_fatha`، `amr_akhir_sukun`، `mudari_murab`، `shahid_burhan_darab`، `burhan_la_yukhalif_alama`، `khumasi_fil_marfud`)،
**1 تعريفيّة** (`salim_iff`)، **2 «لكلّ»** (`Burhan.salim_asl` و`Burhan.salim_bina`: عامّتان على كلّ برهان، تستدعيان `salim_iff` من الملف فلا تُعدّان تعريفيّتين).
بلا sorry ولا axiom مُعلَن ولا native_decide؛ مسلّماتُها بـ`#print axioms` في `Audit.lean`.
-/

namespace Jisr
namespace IkhtibarMabni

open Jisr.TanahiMufrad (Khana)

/-! ## ١. حدُّ الفعل 4 على جدول الأوزان -/

/-- **لا فعلَ خماسيَّ الأصول في الجدول:** كلُّ صفٍّ من أبواب الأفعال (20–33) أصولُه 4 فما دون. -/
theorem fil_usul_arba : ∀ s ∈ AwzanJami.jadwal, 20 ≤ s.bab → s.usul ≤ 4 := by decide +kernel

/-- **الخماسيُّ أسماءٌ كلُّه:** تسعةُ صفوفٍ أصولُها خمسة، وكلُّها في «اسم خماسيّ مجرّد» (7) أو «مزيد» (8). -/
theorem khumasi_asma :
    (AwzanJami.jadwal.filter (·.usul == 5)).length = 9 ∧
    ∀ s ∈ AwzanJami.jadwal, s.usul = 5 → s.bab = 7 ∨ s.bab = 8 := by decide +kernel

/-! ## ٢. حدودُ الأصناف في جدول الأدوات والمبنيّات -/

/-- أطولُ صفٍّ في صنفٍ بعدد الخلايا (الشدّةُ خليّتان). -/
def aqsa (s : Nat) : Nat :=
  (Adawat.jadwal.filter (·.sinf == s)).foldl (fun m a => max m a.khalaya.length) 0

/-- **حدُّ كلّ صنف:** الأقصى فعلًا لكلّ صنفٍ من الثمانية (حرف، اسم مبنيّ، اسم، اسم فعل، اسم صوت، مصدر، فعل جامد، فعل ناقص). -/
theorem hadd_sinf : (List.range 8).map aqsa = [6, 7, 5, 5, 2, 4, 5, 4] := by decide +kernel

/-- **الحدُّ العامّ 4 يكذب على المبنيّات:** ثمانيةٌ وثلاثون صفًّا فوق أربع خلايا، موزّعةٌ على الأصناف بالترتيب نفسه (حرف 3، اسم مبنيّ 23، اسم 8، اسم فعل 3، فعل جامد 1). -/
theorem fawq_arba :
    (List.range 8).map (fun s => (Adawat.jadwal.filter fun a => a.sinf == s && 4 < a.khalaya.length).length) =
      [3, 23, 8, 3, 0, 0, 1, 0] ∧
    (Adawat.jadwal.filter fun a => 4 < a.khalaya.length).length = 38 := by decide +kernel

/-- **الأفعالُ المبنيّة في جدول الأدوات** (فعل جامد 6 وفعل ناقص 7؛ سبعةَ عشرَ صفًّا): كلُّها 4 خلايا فما دون إلّا «حَبَّذَا» (271)، وقراءةُ البنّاء أنّها فعلٌ مركّبٌ مع اسم الإشارة «ذا». -/
theorem fil_mabni_arba :
    (Adawat.jadwal.filter fun a => a.sinf == 6 || a.sinf == 7).length = 17 ∧
    (∀ a ∈ Adawat.jadwal, (a.sinf = 6 ∨ a.sinf = 7) → a.khalaya.length ≤ 4 ∨ a.raqm = 271) ∧
    (Adawat.jadwal.filter fun a => (a.sinf == 6 || a.sinf == 7) && 4 < a.khalaya.length).map (fun a => (a.raqm, a.lafz)) =
      [(271, "حَبَّذَا")] := by decide +kernel

/-- أوّلُ كلمةٍ من البابِ نصًّا. -/
def awwalBab (a : Adawat.Adat) : List Char := a.bab.toList.takeWhile (· != ' ')

/-- أبوابُ الربط (تعيينُ البنّاء): عطف، استدراك، إضراب، جزاء، جواب. -/
def rabtBab : List (List Char) := ["عطف", "استدراك", "إضراب", "جزاء", "جواب"].map String.toList

def rabtB (a : Adawat.Adat) : Bool := rabtBab.contains (awwalBab a)

/-- **أدواتُ الربط:** الحروفُ منها ثلاثةَ عشرَ صفًّا، أطولُها أربعُ خلايا («حَتَّى»، «لَكِنَّ»، «إِذْمَا»)؛ وأسماءُ الجزاء المبنيّة ثلاثةٌ أطولُها «حَيْثُمَا» (48) بخمس. -/
theorem rabt_hadd :
    (Adawat.jadwal.filter fun a => a.sinf == 0 && rabtB a).length = 13 ∧
    (∀ a ∈ Adawat.jadwal, a.sinf = 0 → rabtB a = true → a.khalaya.length ≤ 4) ∧
    (Adawat.jadwal.filter fun a => a.sinf == 1 && rabtB a).length = 3 ∧
    (Adawat.jadwal.filter fun a => a.sinf == 1 && rabtB a && 4 < a.khalaya.length).map (·.raqm) = [48] := by decide +kernel

/-! ## ٣. محرّكُ المبنيّ على صفوف الجدول -/

/-- اللفظُ بلا تشكيل (الفتحتان إلى السكون والشدّة والألف الخنجريّة). -/
def mahw (s : String) : String :=
  String.ofList (s.toList.filter fun c => !((0x064B ≤ c.toNat && c.toNat ≤ 0x0652) || c.toNat == 0x0670))

/-- وقائعُ التحليل من صنف الصفّ وحده: حرف، أو اسمٌ مبنيّ (غير متمكّن). -/
def haqaiq (sinf : Nat) : List MabniJabr.Qawl :=
  if sinf == 0 then [.fia .harf] else if sinf == 1 then [.fia .ghayrMutamakkin] else []

/-- حكمُ المحرّك على الصفّ. -/
def hukmSatr (a : Adawat.Adat) : MabniJabr.Hukm :=
  MabniJabr.hukm (MabniJabr.tahlil (mahw a.lafz) (haqaiq a.sinf))

/-- العلامةُ حركةً بقيمة الخليّة (فتحة 0، ضمّة 1، كسرة 2، سكون 3)؛ وغيرُ الحركة لا قيمةَ له. -/
def harakaOf : MajariKalim.Alama → Option Nat
  | .fatha => some 0 | .damma => some 1 | .kasra => some 2 | .sukun => some 3 | _ => none

/-- حركةُ آخر خلايا الصفّ. -/
def akhir (a : Adawat.Adat) : Nat := (a.khalaya.getLast?.getD 0) % 4

/-- **كلُّ حرفٍ واسمٍ مبنيّ في الجدول مبنيّ بحكم المحرّك:** 185 صفًّا (81 حرفًا و104 أسماء). حكمٌ بالقانون من صنف الصفّ فهو فحصُ اتّساقٍ لا اكتشاف (الحدّ ١). -/
theorem mabni_kull_satr :
    (Adawat.jadwal.filter fun a => a.sinf < 2).length = 185 ∧
    (Adawat.jadwal.filter fun a => a.sinf < 2).all (fun a => (hukmSatr a).sinf == .mabni) = true := by decide +kernel

/-- الصفوفُ التي لها علامةٌ معجميّةٌ في `MajariKalim.mabni`. -/
def mughtatta : List Adawat.Adat :=
  Adawat.jadwal.filter fun a => (a.sinf == 0 || a.sinf == 1) && !(MabniJabr.wadOf (mahw a.lafz)).isEmpty

/-- **علاماتُ المحرّك تطابق آخرَ خلايا الجدول:** من 185 صفًّا مبنيًّا لإحدى وعشرين علامةٌ معجميّة، وآخرُ خلايا كلٍّ منها إحدى علاماتها المرخَّصة، بلا مخالف. -/
theorem wad_yuwafiq_khalaya :
    mughtatta.length = 21 ∧
    mughtatta.all (fun a => ((hukmSatr a).alamat.filterMap harakaOf).contains (akhir a)) = true ∧
    (mughtatta.filter fun a => !(((hukmSatr a).alamat.filterMap harakaOf).contains (akhir a))).map (·.raqm) = [] := by
  decide +kernel

/-- **«قبل» و«بعد» المعرَبان:** ستّةُ صفوفٍ صنفُها «اسم» (لا مبنيّ) لفظُها قبل أو بعد، آخرُها فتحةٌ أو كسرة؛ وفئتُها `zarfQablBad` يحكم المحرّك بإعرابها (الضمّةُ بناءٌ لمقطوعٍ عن الإضافة وهو صنفٌ آخر في الجدول). -/
theorem qabl_bad_murab :
    (Adawat.jadwal.filter fun a => a.sinf == 2 && (mahw a.lafz == "قبل" || mahw a.lafz == "بعد")).map
        (fun a => (a.raqm, akhir a, (MabniJabr.hukm (MabniJabr.tahlil (mahw a.lafz) [.fia .zarfQablBad])).sinf == .murab)) =
      [(96, 0, true), (97, 2, true), (107, 0, true), (108, 2, true), (109, 0, true), (110, 2, true)] := by
  decide +kernel

/-! ## ٤. أنماطُ الأوزان وقاعدةُ البناء -/

def babs (l : List Nat) : List AwzanJami.Saff := AwzanJami.jadwal.filter fun s => l.contains s.bab

/-- حركةُ آخر خانات الوزن. -/
def harakaAkhir (w : List Khana) : Option Nat :=
  match w.getLast? with
  | some (.asl _ h) => some h.val
  | some (.zaid _ h) => some h.val
  | none => none

/-- أبوابُ الماضي: مجرّد، مجهول، مزيد، ملحق بالرباعيّ، مزيد مجهول، رباعيّ. -/
def madiBabs : List Nat := [20, 21, 25, 26, 27, 31]
/-- أبوابُ الأمر: مجرّد ومزيد. -/
def amrBabs : List Nat := [24, 30]
/-- أبوابُ المضارع: مجرّد، مجهول، مزيد، مزيد مجهول، رباعيّ. -/
def mudariBabs : List Nat := [22, 23, 28, 29, 32]

/-- **الماضي مبنيٌّ على الفتح في كلّ أنماطه:** المحرّكُ يرخّص للماضي العاري الفتحةَ وحدها، وآخرُ كلّ نمطٍ من الثلاثة والأربعين فتحةٌ إلّا ثلاثةَ صفوفٍ من «ملحق بالرباعيّ»
(498، 500، 507) آخرُها ألفٌ ساكنة — وقراءةُ البنّاء أنّها الألفُ المقصورة، فالفتحةُ مقدَّرة (`Tahqiq.muqaddar` في `MabniJabr`). -/
theorem madi_akhir_fatha :
    ((MabniJabr.hukm (MabniJabr.tahlil "ضرب" [.qalib .madi, .lahiqa .bila])).alamat.filterMap harakaOf) = [0] ∧
    (babs madiBabs).length = 43 ∧
    ((babs madiBabs).filter fun s => harakaAkhir s.wazn != some 0).map (·.raqm) = [498, 500, 507] ∧
    ((babs madiBabs).filter fun s => harakaAkhir s.wazn != some 0).all (fun s => s.wazn.getLast? == some (Khana.zaid 2 3)) = true := by
  decide +kernel

/-- **الأمرُ مبنيٌّ على السكون في أنماطه الأحد عشر:** المحرّكُ يرخّص للأمر الصحيح السكونَ وحدَه، وآخرُ كلّ نمطٍ سكون. -/
theorem amr_akhir_sukun :
    ((MabniJabr.hukm (MabniJabr.tahlil "اضرب" [.qalib .amr, .lahiqa .bila, .bunya .sahih])).alamat.filterMap harakaOf) = [3] ∧
    (babs amrBabs).length = 11 ∧
    (babs amrBabs).all (fun s => harakaAkhir s.wazn == some 3) = true := by
  decide +kernel

/-- **المضارعُ معرَبٌ أصلًا لا مبنيّ:** المحرّكُ يحكم للمضارع العاري بالإعراب بلا علامة، وأنماطُه في الجدول بآخرٍ مرسَل (الضمّةُ وجهُ الرفع في الوزن المخزَّن) إلّا ما آخرُه خانةُ زائدٍ ساكنة (ياءٌ أو ألفٌ). -/
theorem mudari_murab :
    MabniJabr.hukm (MabniJabr.tahlil "يكتب" [.qalib .mudari, .lahiqa .bila]) = ⟨.murab, none, []⟩ ∧
    (babs mudariBabs).all (fun s => harakaAkhir s.wazn == some 1 || harakaAkhir s.wazn == some 3) = true ∧
    ((babs mudariBabs).filter fun s => harakaAkhir s.wazn != some 1).all
      (fun s => s.wazn.getLast? == some (Khana.zaid 11 3) || s.wazn.getLast? == some (Khana.zaid 2 3)) = true := by
  decide +kernel

/-! ## ٥. بناءُ البرهان من المبنيّ والوزن -/

/-- برهانُ ولادةِ كلمةٍ مبنيّة: جذرٌ، وصفُّ وزنٍ من الجدول، وتحليلٌ للمحرّك، وحدُّ نوعها. -/
structure Burhan where
  jidhr  : List Nat
  saff   : AwzanJami.Saff
  tahlil : MabniJabr.Tahlil
  hadd   : Nat

/-- اللفظُ: وزنُ الصفّ على الجذر. -/
def Burhan.kalima (b : Burhan) : List Nat := TanahiMufrad.kalima [] b.saff.wazn b.jidhr []

/-- **سلامةُ الأصل:** الجذرُ مرخَّصٌ بالجبر، وفي حدّ نوعه، وعددُه أصولُ الوزن، والصفُّ من الجدول. -/
def Burhan.asl (b : Burhan) : Bool :=
  SullamImtidad.lic b.jidhr && SullamImtidad.Admits b.hadd b.jidhr && b.jidhr.length == b.saff.usul &&
    AwzanJami.jadwal.contains b.saff

/-- **سلامةُ البناء:** المحرّكُ يحكم بالبناء، وحركةُ آخر اللفظ المبنيّ من الجذر والوزن إحدى علاماتِه المرخَّصة. -/
def Burhan.bina (b : Burhan) : Bool :=
  (MabniJabr.hukm b.tahlil).sinf == .mabni &&
    ((MabniJabr.hukm b.tahlil).alamat.filterMap harakaOf).contains ((b.kalima.getLast?.getD 0) % 4)

def Burhan.salim (b : Burhan) : Bool := b.asl && b.bina

/-- (تعريفيّة) السلامةُ أصلٌ وبناء. -/
theorem salim_iff (b : Burhan) : b.salim = true ↔ b.asl = true ∧ b.bina = true := by
  unfold Burhan.salim; simp

/-- (تعريفيّة) ما سلم فأصلُه سليم. -/
theorem Burhan.salim_asl {b : Burhan} (h : b.salim = true) : b.asl = true := ((salim_iff b).1 h).1

/-- (تعريفيّة) ما سلم فبناؤه سليم. -/
theorem Burhan.salim_bina {b : Burhan} (h : b.salim = true) : b.bina = true := ((salim_iff b).1 h).2

/-- **«ضَرَبَ»:** الجذرُ ض ر ب (ثلاثةُ أصولٍ في حدّ الفعل 4)، على كلّ نمطٍ من أنماط «ماضٍ مجرّد»، وسلسلةُ القبول عن المحرّك: الماضي (واقعة)، بلا لاحقة (واقعة)، قانونُ الفتح `mf`. -/
theorem shahid_burhan_darab :
    (∀ s ∈ SullamImtidad.babOf 20,
      Burhan.salim ⟨[12, 15, 26], s, MabniJabr.tahlil "ضرب" [.qalib .madi, .lahiqa .bila], SullamImtidad.bKind .fil⟩ = true) ∧
    (MabniJabr.maqbula (MabniJabr.tahlil "ضرب" [.qalib .madi, .lahiqa .bila])).map (·.silsila) =
      [[.asl (.qalib .madi), .asl (.lahiqa .bila),
        .qanun ⟨"mf", [.qalib .madi, .lahiqa .bila], .bina .sigha (some .fatha)⟩]] := by
  decide +kernel

/-- **البرهانُ يربط الوزنَ بالعلامة:** تحليلُ «ضربتُ» (ضميرُ رفعٍ متحرّك: سكون) على وزن الماضي العاري (آخرُه فتحة) مرفوضٌ في كلّ نمطٍ — لا تُبنى كلمةٌ بعلامةٍ لا يحملها شكلُها. -/
theorem burhan_la_yukhalif_alama :
    ∀ s ∈ SullamImtidad.babOf 20,
      Burhan.salim ⟨[12, 15, 26], s, MabniJabr.tahlil "ضربت" [.qalib .madi, .lahiqa .damirRafMutaharrik], SullamImtidad.bKind .fil⟩ = false := by
  decide +kernel

/-- **حدُّ الفعل 4 بوّابةٌ في البرهان:** الجذرُ الخماسيّ المرخَّص (ميزان فعلل) على نمطٍ خماسيّ من الجدول يجوز بحدّ الاسم 5 ويُرفض بحدّ الفعل 4، في كلّ صفوف «اسم خماسيّ مجرّد». -/
theorem khumasi_fil_marfud :
    (∃ s ∈ SullamImtidad.babOf 7,
      (Burhan.mk (SLGE.Law.mizan 5) s (MabniJabr.tahlil "" []) (SullamImtidad.bKind .ismJamid)).asl = true) ∧
    (∀ s ∈ SullamImtidad.babOf 7,
      (Burhan.mk (SLGE.Law.mizan 5) s (MabniJabr.tahlil "" []) (SullamImtidad.bKind .fil)).asl = false) := by
  decide +kernel

end IkhtibarMabni
end Jisr
