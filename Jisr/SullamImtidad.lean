import Jisr.AwzanJami
import Jisr.Abniya
import Jisr.MabniJabr
import SLGE.Ladder2
import A116.Majaz

/-!
# سلّمُ الامتدادات (spans) وشرطُ إمكان الانتقال قبل ترخيص التركيب

**الطلب.** رسالةُ المالك في الجلسة 2026-12-30 (22:12 بتوقيت عمّان): «تمام ولكن ان يكون تحقق شرط امكان الانتقال من span لفظ مفرد span حرف جذر span حرف نحوي
span الحروف الزائدة لكل حرف زائد span أداة span اسم مبني span اسم معرب span فعل مبني span فعل معرب span الاسم الجامد span المصدر الجرد span المصدر المزيد
span المشتقات الاسمية من المصدر span المصدر المؤول من الجامد قبل ترخيص التركيب النحوي انت استنتج». ثمّ (22:47): «أغلق الفجوات ادخل الموقع باسمي اتا المالك
وانت مفوض الامضاء». **والتفويضُ هنا فرعٌ وطلبُ دمجٍ يراجعه المالك** (الدستور: لا دفعَ إلى main ولا ختمَ مودَعٍ إلّا بإذنه)، فلا دمجَ ولا ختم.
وعدُّ القطعة خارج الضابط المجمَّد (بنيةٌ ورابطٌ لا حكمٌ على لفظٍ من مصدر) قراءةُ البنّاء تنتظر إمضاءَ المالك. ووُضعت في `Jisr/` لا `Dal/` لأنّها تصل بين
`Dal` و`Madlul` و`Jisr` (`Jisr.AwzanJami` و`Jisr.Abniya` و`Jisr.MabniJabr`)، و`Jisr` تستورد `Dal` لا العكس.

**ما هو تعيينٌ معلَن (لا برهان):** السلّمُ نفسُه (`Sp` و`needs`) نموذجٌ من البنّاء ينتظر إمضاءَ المالك: أيّ امتدادٍ يلزمه أيّ امتداد. والمبرهَنُ فيه
بنيتُه (لا دَورَ، وقابليّةُ التنفيذ بترتيبه) وروابطُه بما في المشروع (أدناه).

**ما يغلقه الربطُ بالمشروع:**
- **المصدرُ المزيد** (`masdarMazid ← [ism, harfZaid]`): في الجدول الجامع `Jisr.AwzanJami.jadwal` بابُ «مصدر مزيد» (14 صفًّا) كلُّ صفٍّ فيه خانةُ زائدٍ واحدةٌ فأكثر
  (`masdar_mazid_zaid`)، وكلُّ زائدٍ في صفوف الأبواب المربوطة من حروف الزيادة العشرة (`zawaid_babs`)، وهي هي `Law.augs` (`zawaid_augs`). فشرطُ `harfZaid` مشهودٌ على الجدول
  لا مفروضٌ. **وما لم يُنقل** `Mazid` و`MazidGeneral` من SLGE (ملفّات المالك، في `SLGE/README.md`)؛ ولا وصلَ لصيغ المصدر بأوزان أفعالها (الجدولُ لا يقرن مصدرًا بفعله).
- **المشتقّاتُ الاسميّة** (`mushtaqIsmi`): كان السلّمُ يشترط المصدرَ (أطروحةُ المالك 2026-10-17 «المشتقّ تابعٌ للمصدر»: في المستودع مبرهنةٌ لها في بُعد **الحكم** بالحقيقة والمجاز — `A116.Majaz.tabi_lil_masdar` و`A116.Qabil.mushtaq_tabi`، سندُها ج3 س413، وبرهانُها `rfl` على تعريف `hukmKalima` فهي تعيينٌ معلَن لا اكتشاف — ولم أجد لها مبرهنةً في بُعد **ترتيب الاشتقاق** (ما يُبنى قبل ما): لا في SLGE ولا في المستودع، بالبحث في أسماء المبرهنات ونصوصها). وفي المشروع طريقٌ فعليٌّ
  مبرهنٌ على الشاهد: اسمُ الفاعل والمفعول من غير الثلاثيّ هو صيغةُ مضارع الفعل بميمٍ مضمومةٍ بدل حرف المضارعة (الألفية س603–605)؛ وعلى الجدول
  هذه العلاقةُ بين صفوف الفعل وصفوف الاسم قائمةٌ إلّا ثلاثةَ صفوفٍ بأرقامها (`ism_min_mudari`؛ وسببُها قراءةُ البنّاء: الإدغامُ وآخرُ الألف المقصورة، `istithna_bab`)؛ وبمبرهنة
  `Jisr.Abniya` كلُّ بناءٍ له صيغةُ اسم فاعلٍ مقبولة (`fil_maqbul_li_kull_bina`). فصار `mushtaqIsmi` يُرخَّص من المصدر **أو** من الفعل (`mushtaq_bila_masdar`)، فلا يتوقّف السلّمُ
  على أطروحة المصدر ولا ينقضها. **وأطروحةُ المصدر أصلًا للمشتقّ في ترتيب البناء بقيت رأيًا** (توازيها `mushtaq_tabi_lil_masdar` ولا تُشتقّ منها؛ وقسمةُ الاسم إلى مشتقٍّ وجامدٍ عند المالك بصفة المدلول `dhuSifa` (ج3 747: `TasnifAlism.mushtaq_iff`) لا بالاشتقاق)؛ وأنّ المصدر جنسٌ في قسمة ج3 (فيُشترط له الجامد) لم يُبنَ.
- **المبنيّ والمعرب:** `ismMabni` يلزمه `ismMurab` قبله، على صورة `MabniJabr.arid_ala_murab` (البناءُ العارض على المعرب أصلًا)؛ والمبرهنةُ في الملفّين متوازيتان
  (`mabni_arid_ala_murab`)، لا تُشتقّ إحداهما من الأخرى.
- وفي `Awzan/` (أوزانٌ ليفيّةٌ وأدلّةٌ ومخصّصٌ لا أبنيةٌ صرفيّة) و`Aql/` (ما فيها من «مصدر» مصدرُ سندٍ أو «المصدَّرة بظرف») لم أجد امتدادًا صرفيًّا يُربط.

**حدُّه.** حقولُ ما بعد «ما لم يُنقل» لم تُبنَ. وربطُ `Sp` بأبواب الجدول (`babs`) تعيينٌ مني؛ وبابُ «مصدر ثلاثيّ» يضمّ مصادرَ بزوائد (فُعُول، فِعَال)، فلا يُقرأ منه أنّ المصدر المجرّد بلا زائد.
والحدّ 4 للأفعال في `bKind` حدٌّ على طول **الجذر** (لا طولِ الكلمة: كلُّ صفٍّ في «مصدر مزيد» فيه زائدٌ فأكثر فوق جذره، `masdar_mazid_zaid`) وهو قيدٌ نحويّ كلاسيكيّ لم أتحقّق منه من مصدر؛ سألتُ المالك «هل يغلق عند 4c للأفعال وحدها؟» فأجاب (2026-12-30 23:52) «موافق» ملصقًا بسؤالٍ ثانٍ في رسالةٍ واحدة — وكرّر (23:57) صريحًا: «موافق على ان الفعل الرباعي المبني 4c» — فالموافقةُ على حدّ الفعل 4c قائمةٌ بلفظه؛ وكونُه حدًّا على **أصول** الفعل وعلى الأفعال وحدها قراءةُ البنّاء، وتنتظر تصحيحَه إن أخطأت؛ فهو تصريحُ المالك لا مبرهنةٌ ولا مفحوص (واختباره على الجدولين في `Jisr/IkhtibarMabni.lean`). والحدّ العامّ 4 يخالف مودَع المرادي (ثلاثُ أدواتٍ خماسيّة) ويخالف
الميزان الخماسيّ، فالحدُّ لكلّ امتدادٍ هو المتّسق.

**المبرهنات هنا: 23** بالمعيار الموحَّد (`Nizam/Asas.lean`؛ والتطبيقُ يدويٌّ بقائمة البنّاء لا مصنِّفَ آليّ):
**17 على الشاهد** (`needs_rank`، `topo_ready`، `muawwal_ba3d`، `ism_wasmayn`، `harf_fil_wasm_wahid`، `mushtaq_bila_masdar`، `dawr_thulathi`، `abwab_asma`،
`masdar_mazid_zaid`، `masdar_tamm`، `zawaid_babs`، `zawaid_augs`، `ism_min_mudari`، `istithna_bab`، `hadd_4_yamna5`، `hadd_4_yamna_adawat`، `bKind_qarar`)،
**3 تعريفيّة** (`mem_allSp`، `abniya_ghayr_thulathi`، `fil_maqbul_li_kull_bina` — تفكيكُ حالاتٍ ثمّ decide على كلّ حالة)،
**3 «لكلّ»** بالعدّ الحرفيّ للمعيار لأنّها تستدعي مبرهنةً مسمّاة (`mabni_arid_ala_murab` تستدعي `MabniJabr.arid_ala_murab`، و`mushtaq_tabi_lil_masdar` تستدعي `A116.Majaz.tabi_lil_masdar`،
و`khumasi_marfud_bil_hadd4` تستدعي `Law.root5`) — **ومضمونُ كلٍّ منها على شاهدٍ أو بتعريف**، فلا مبرهنةَ هنا تعمّ ما وراء معطياتٍ مسمّاة.
بلا sorry ولا axiom مُعلَن ولا native_decide؛ مسلّماتُها المطبوعةُ بـ`#print axioms` في `Audit.lean` (propext وClassical.choice وQuot.sound وحدها).
-/

set_option autoImplicit false

namespace Jisr
namespace SullamImtidad

open SLGE SLGE.Law
open Jisr.TanahiMufrad (Khana)

/-! ## ١. السلّم -/

inductive Sp
  | lafz | harfJidhr | harfZaid | harfNahwi
  | ism | fil | adat
  | ismMurab | ismMabni | filMabni | filMurab
  | ismJamid | masdarMujarrad | masdarMazid | mushtaqIsmi
  | tarkib | masdarMuawwal
  deriving DecidableEq, Repr

def allSp : List Sp :=
  [.lafz, .harfJidhr, .harfNahwi, .harfZaid, .ism, .fil, .adat,
   .ismMurab, .ismMabni, .filMabni, .filMurab, .ismJamid,
   .masdarMujarrad, .masdarMazid, .mushtaqIsmi, .tarkib, .masdarMuawwal]

theorem mem_allSp (s : Sp) : s ∈ allSp := by cases s <;> simp [allSp]

/-- ما يلزم قبل أن يصير الامتدادُ مهيَّأً: بدائلُ (أو)، وكلُّ بديلٍ قائمةُ لوازمَ (و). -/
def needs : Sp → List (List Sp)
  | .lafz => [[]]
  | .harfJidhr => [[.lafz]]
  | .harfNahwi => [[.lafz]]
  | .harfZaid => [[.harfJidhr]]
  | .ism => [[.lafz]]
  | .fil => [[.harfJidhr]]
  | .adat => [[.harfNahwi]]
  | .ismMurab => [[.ism]]
  | .ismMabni => [[.ism, .ismMurab]]
  | .filMabni => [[.fil]]
  | .filMurab => [[.fil]]
  | .ismJamid => [[.ism]]
  | .masdarMujarrad => [[.ism, .harfJidhr]]
  | .masdarMazid => [[.ism, .harfZaid]]
  | .mushtaqIsmi => [[.masdarMujarrad], [.masdarMazid], [.fil]]
  | .tarkib => [[.adat], [.filMabni], [.filMurab],
      [.ismMabni, .ismJamid], [.ismMabni, .masdarMujarrad], [.ismMabni, .masdarMazid], [.ismMabni, .mushtaqIsmi],
      [.ismMurab, .ismJamid], [.ismMurab, .masdarMujarrad], [.ismMurab, .masdarMazid], [.ismMurab, .mushtaqIsmi]]
  | .masdarMuawwal => [[.tarkib]]

def rk : Sp → Nat
  | .lafz => 0 | .harfJidhr => 1 | .harfNahwi => 1
  | .harfZaid => 2 | .ism => 1 | .fil => 2 | .adat => 2
  | .ismMurab => 2 | .ismMabni => 3 | .filMabni => 3 | .filMurab => 3
  | .ismJamid => 2 | .masdarMujarrad => 3 | .masdarMazid => 3 | .mushtaqIsmi => 4
  | .tarkib => 5 | .masdarMuawwal => 6

/-- **لا دورَ في السلّم:** كلُّ لازمٍ أدنى رتبةً من لازِمه. -/
theorem needs_rank : ∀ s ∈ allSp, ∀ alt ∈ needs s, ∀ t ∈ alt, rk t < rk s := by decide

def ReadyBy (done : List Sp) (s : Sp) : Bool := (needs s).any fun alt => alt.all done.contains

/-- **السلّمُ قابلٌ للتنفيذ بترتيبه:** كلُّ امتدادٍ مهيَّأٌ حين يحين دورُه ممّا قبله. -/
theorem topo_ready : ∀ i < allSp.length, ReadyBy (allSp.take i) (allSp.getD i .lafz) = true := by decide

/-- **المصدرُ المؤوَّل بعد التركيب لا قبله.** -/
theorem muawwal_ba3d : (∀ s ∈ allSp, s ≠ .tarkib → s ≠ .masdarMuawwal → rk s < rk .tarkib) ∧
    rk .tarkib < rk .masdarMuawwal ∧ needs .masdarMuawwal = [[.tarkib]] := by decide

/-- **الاسمُ لا يُهيَّأ للتركيب إلّا بوسمين:** (مبنيّ/معرب) و(جامد/مصدر/مشتق) — لا يكفي أحدُهما. -/
theorem ism_wasmayn :
    ReadyBy [.lafz, .ism, .ismMabni] .tarkib = false ∧ ReadyBy [.lafz, .ism, .ismJamid] .tarkib = false ∧
    ReadyBy [.lafz, .ism, .ismMabni, .ismJamid] .tarkib = true := by decide

/-- **الحرفُ والفعلُ يكفي وسمٌ واحد.** -/
theorem harf_fil_wasm_wahid :
    ReadyBy [.adat] .tarkib = true ∧ ReadyBy [.filMabni] .tarkib = true ∧ ReadyBy [.filMurab] .tarkib = true := by decide

/-- **المشتقُّ يُرخَّص من المصدر أو من الفعل:** الفعلُ وحده يكفي (طريقُ `Jisr.Abniya`)، والمصدرُ وحده يكفي (أطروحةُ المالك)،
والاسمُ وحده لا يكفي. -/
theorem mushtaq_bila_masdar :
    ReadyBy [.lafz, .harfJidhr, .fil] .mushtaqIsmi = true ∧
    ReadyBy [.lafz, .harfJidhr, .ism, .masdarMujarrad] .mushtaqIsmi = true ∧
    ReadyBy [.lafz, .harfJidhr, .ism] .mushtaqIsmi = false := by decide

/-- **توازي ما في `A116.Majaz` (بُعدُ الحكم: المشتقُّ بحكم المصدر) وما هنا (بُعدُ ترتيب البناء: المشتقُّ يُرخَّص من المصدر):** المبرهنتان في بُعدين،
لا تُشتقّ إحداهما من الأخرى؛ وهنا مجرّدُ إثباتِ أنّ المصدرين طريقان لـ`mushtaqIsmi` في السلّم، وأنّ حكمَ المشتقّ في A116 هو حكمُ المصدر بالتعريف. -/
theorem mushtaq_tabi_lil_masdar (d a m : A116.Majaz.Hukm) :
    [Sp.masdarMujarrad] ∈ needs .mushtaqIsmi ∧ [Sp.masdarMazid] ∈ needs .mushtaqIsmi ∧
    A116.Majaz.hukmKalima .mushtaq d a m = A116.Majaz.hukmKalima .masdar a d m :=
  ⟨by decide, by decide, (A116.Majaz.tabi_lil_masdar d a m).1⟩

/-! ## ٢. الدالُّ وحده لا يعيّن الدور -/

/-- من الحروف العشرة `سألتمونيها` (augs) تسعةٌ غيرُ الألف، وكلٌّ منها جذرٌ مرخَّص أحاديّ (`licB [c]`) وزائدٌ (`augs`) وحرفُ معنًى أحاديّ
(`harf1`) معًا. فالحاملُ لا يعيّن امتدادَه؛ وتعيينه مدلولٌ (وضعٌ أو موضعٌ أو وزن). -/
theorem dawr_thulathi :
    (augs.filter (· ≠ 2)).length = 9 ∧
    ∀ c ∈ augs.filter (· ≠ 2), licB [c] = true ∧ augs.contains c = true ∧ harf1.contains [c] = true := by
  refine ⟨by decide, ?_⟩
  decide

/-! ## ٣. ربطُ الامتدادات بالجدول الجامع `Jisr.AwzanJami` -/

/-- صفوفُ بابٍ من أبواب الجدول الجامع. -/
def babOf (b : Nat) : List AwzanJami.Saff := AwzanJami.jadwal.filter (·.bab == b)

def isZaid : Khana → Bool
  | .zaid _ _ => true
  | .asl _ _ => false

def zaidOk : Khana → Bool
  | .zaid c _ => TanahiMufrad.zawaid.contains c.val
  | .asl _ _ => true

/-- أبوابُ الجدول التي يفترضها الربط، بأسمائها فيه (فإن تغيّر ترتيبُ الأبواب أو اسمُها انكسر الربط). -/
theorem abwab_asma :
    AwzanJami.abwab[11]? = some "مصدر ثلاثيّ" ∧
    AwzanJami.abwab[12]? = some "مصدر مزيد" ∧
    AwzanJami.abwab[14]? = some "اسم فاعل ومفعول" ∧
    AwzanJami.abwab[15]? = some "اسم فاعل من غير الثلاثيّ" ∧
    AwzanJami.abwab[16]? = some "اسم مفعول من غير الثلاثيّ" ∧
    AwzanJami.abwab[28]? = some "فعل مضارع مزيد" ∧
    AwzanJami.abwab[32]? = some "فعل مضارع رباعيّ" := by decide

/-- **المصدرُ المزيد:** أربعةَ عشرَ صفًّا، في كلٍّ منها خانةُ زائدٍ واحدةٌ فأكثر — فشرطُ `harfZaid` في `needs .masdarMazid` مشهودٌ على الجدول. -/
theorem masdar_mazid_zaid :
    (babOf 12).length = 14 ∧ (babOf 12).all (fun s => s.wazn.any isZaid) = true := by decide +kernel

/-- **المصدرُ الثلاثيّ والمزيد تامّان على أصولهما** (`Tamm 3`): شرطُ `harfJidhr`. وفي المصدر الثلاثيّ ما فيه زائدٌ (11 من 13)، فلا يُقرأ منه أنّه بلا زائد. -/
theorem masdar_tamm :
    (babOf 11).length = 13 ∧ (babOf 11).all (fun s => AwzanJami.tammB 3 s.wazn) = true ∧
    (babOf 12).all (fun s => AwzanJami.tammB 3 s.wazn) = true ∧
    ((babOf 11).filter (fun s => s.wazn.any isZaid)).length = 11 := by decide +kernel

/-- **كلُّ زائدٍ في صفوف الأبواب المربوطة من حروف الزيادة العشرة** (مصدرٌ ثلاثيّ ومزيد، اسمُ فاعلٍ ومفعولٍ، ومن غير الثلاثيّ، ومضارعٌ مزيدٌ ورباعيّ). -/
theorem zawaid_babs :
    [11, 12, 14, 15, 16, 28, 32].all (fun b => (babOf b).all fun s => s.wazn.all zaidOk) = true := by decide +kernel

/-- حروفُ الزيادة في الجدول الجامع هي `Law.augs` بعينها. -/
theorem zawaid_augs :
    TanahiMufrad.zawaid.all augs.contains = true ∧ augs.all TanahiMufrad.zawaid.contains = true := by decide

/-! ## ٤. اشتقاقُ الاسم من الفعل بالوزن، على صفوف الجدول -/

/-- حروفُ المضارعة «نأيت» بأرقام الحوامل: ن ء ي ت. -/
def mudaraa : List Nat := [14, 0, 11, 18]

/-- الوزنُ بعد تصفير حركة ما قبل الآخر. -/
def mahw (w : List Khana) : List Khana :=
  match w.reverse with
  | z :: y :: r => (z :: AwzanJami.bihal 0 y :: r).reverse
  | _ => w

/-- حركةُ ما قبل الآخر. -/
def penH (w : List Khana) : Option (Fin 4) :=
  match w.reverse with
  | _ :: .asl _ h :: _ => some h
  | _ :: .zaid _ h :: _ => some h
  | _ => none

/-- `n` هو `v` (مضارعٌ مزيد) بميمٍ مضمومةٍ بدل حرف المضارعة وبحركةٍ `h` على ما قبل الآخر (الألفية س603–605: «مع كسر متلو الأخير وضم ميم زائد»، «وإن فتحت منه ما كان انكسر»). -/
def minMudari (h : Fin 4) (v n : List Khana) : Bool :=
  match v, n with
  | .zaid c _ :: vt, .zaid c' h' :: nt =>
      mudaraa.contains c.val && c'.val == 27 && h' == 1 && mahw vt == mahw nt && penH n == some h
  | _, _ => false

def mudariRows : List (List Khana) := (babOf 28 ++ babOf 32).map (·.wazn)

/-- أرقامُ صفوف البابِ `b` التي ليس لها مضارعٌ بهذه العلاقة. -/
def bilaMudari (b : Nat) (h : Fin 4) : List Nat :=
  ((babOf b).filter fun s => !(mudariRows.any fun v => minMudari h v s.wazn)).map (·.raqm)

/-- **العلاقةُ بين صفوف الفعل وصفوف الاسم:** من 19 صفًّا في «اسم فاعل من غير الثلاثيّ» لكلٍّ مضارعٌ في المضارع المزيد أو الرباعيّ إلّا 414 و415، ومن 16 في «اسم مفعول من غير
الثلاثيّ» إلّا 440. وهي علاقةٌ بين وزنين في جدولٍ واحد على الشاهد، لا اشتقاقٌ للّفظ ولا دعوى أنّها كلُّ طرق الاشتقاق. -/
theorem ism_min_mudari :
    (babOf 15).length = 19 ∧ bilaMudari 15 2 = [414, 415] ∧
    (babOf 16).length = 16 ∧ bilaMudari 16 0 = [440] := by decide +kernel

/-- **الصفوفُ الثلاثةُ المستثناة** (قراءةُ البنّاء لسببها): صفّا اسم الفاعل (414 و415) ما قبل آخرهما ساكنٌ (حرفٌ مضعَّفٌ مدغم)، وصفُّ اسم المفعول (440) آخرُه ألفٌ ساكنة. -/
theorem istithna_bab :
    ((babOf 15).filter (fun s => [414, 415].contains s.raqm)).length = 2 ∧
    ((babOf 15).filter (fun s => [414, 415].contains s.raqm)).all (fun s => penH s.wazn == some 3) = true ∧
    ((babOf 16).filter (fun s => s.raqm == 440)).length = 1 ∧
    ((babOf 16).filter (fun s => s.raqm == 440)).all (fun s => s.wazn.getLast? == some (Khana.zaid 2 3)) = true := by decide +kernel

/-- **في `Jisr.Abniya`:** من غير الثلاثيّ اسمُ الفاعل بصيغة المضارع بميمٍ مكسورةٍ، والمفعولُ بميمٍ مفتوحة، قياسٌ لكلّ تعدٍّ (الألفية س603–605). والربطُ بين هذه
وعلاقة `minMudari` قراءةُ البنّاء: النصُّ يصف تلك العلاقة. -/
theorem abniya_ghayr_thulathi :
    (∀ t, Abniya.jawab ⟨.ghayrThulathi, t, .fail, .mudariMaksur⟩ = Abniya.maqbulJ .qiyas) ∧
    (∀ t, Abniya.jawab ⟨.ghayrThulathi, t, .mafool, .mudariMaftuh⟩ = Abniya.maqbulJ .qiyas) := by
  refine ⟨fun t => ?_, fun t => ?_⟩ <;> cases t <;> rfl

/-- **لكلّ بناءٍ للفعل صيغةُ اسم فاعلٍ مقبولة** (فَعَلَ، فَعِلَ، فَعُلَ، غيرُ الثلاثيّ)، فطريقُ الفعل إلى المشتقّ مفتوحٌ من كلّ بناء. -/
theorem fil_maqbul_li_kull_bina :
    ∀ b : Abniya.Bina, ∃ t s, (Abniya.jawab ⟨b, t, .fail, s⟩).hukm = .maqbul := by
  intro b
  cases b
  · exact ⟨.lazim, .faail, by decide⟩
  · exact ⟨.lazim, .faiil_k, by decide⟩
  · exact ⟨.lazim, .faail, by decide⟩
  · exact ⟨.lazim, .mudariMaksur, by decide⟩

/-! ## ٥. المبنيُّ بعد المعرب -/

/-- **`ismMabni` يلزمه `ismMurab` في السلّم، ومثلُه في `MabniJabr`:** كلُّ قانونٍ نتيجتُه بناءٌ عارض `murabAsl` من مقدّماته. توازٍ لا اشتقاق. -/
theorem mabni_arid_ala_murab :
    (∀ alt ∈ needs .ismMabni, Sp.ismMurab ∈ alt) ∧
    (∀ r ∈ MabniJabr.qMabni.qawanin, MabniJabr.aridB r.natija = true → MabniJabr.Qawl.murabAsl ∈ r.muqaddimat) :=
  ⟨by decide, MabniJabr.arid_ala_murab⟩

/-! ## ٦. حدُّ الواجهة: معلَنٌ، وأثرُه مبرهَنٌ على مودعاتك -/

def Admits (b : Nat) (l : List Nat) : Bool := l.length ≤ b

def lic (r : List Nat) : Bool := Mroot.F (r.foldl δr 0)

/-- **الحدّ 4 يمنع 5c، والحدّ 5 يسمح:** الميزانُ الخماسيّ `فعلل` جذرٌ مرخَّص طولُه 5. -/
theorem hadd_4_yamna5 : lic (mizan 5) = true ∧ Admits 4 (mizan 5) = false ∧ Admits 5 (mizan 5) = true := by decide +kernel

/-- **الحدّ 4 يمنع من مودَع المرادي المختوم ثلاثَ أدواتٍ** (لكنّ، أنتما، أنتنّ — بالحروف المنطوقة)؛ والحدّ 5 يسع المودَعَ كلَّه. -/
theorem hadd_4_yamna_adawat :
    harf5.length = 3 ∧ harf5.all (Admits 4 · == false) = true ∧
    (harf1 ++ harf2 ++ harf3 ++ harf4 ++ harf5).all (Admits 5) = true ∧
    (harf1 ++ harf2 ++ harf3 ++ harf4).all (Admits 4) = true := by decide

/-- **ولا ينفي حدُّ 4 كثرةَ المرخَّص:** عددُ الخماسيّ المرخَّص 14,918,778 (من `root5`)، كلُّه فوق الحدّ 4. -/
theorem khumasi_marfud_bil_hadd4 : 0 < Mroot.lev 3 0 5 := by
  rw [SLGE.Law.root5]; decide

/-- حدٌّ لكلّ امتداد (معلَن) على طول الجذر: 4 للأفعال (تصريحُ المالك 23:52 وتكراره 23:57، بقراءة البنّاء المعلَنة في الترويسة؛ لم يُتحقَّق منه من مصدر) و5 لغيرها. -/
def bKind : Sp → Nat
  | .fil | .filMabni | .filMurab => 4
  | _ => 5

theorem bKind_qarar :
    Admits (bKind .adat) (harf5.headD []) = true ∧ Admits (bKind .ismMurab) (mizan 5) = true ∧
    Admits (bKind .filMurab) (mizan 5) = false ∧ Admits (bKind .filMurab) (mizan 4) = true := by decide +kernel

end SullamImtidad
end Jisr
