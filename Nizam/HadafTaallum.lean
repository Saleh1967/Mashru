import Nizam.Bitat
import SLGE.Law
import Dal.WiladaJadhr

/-!
# هدفُ التعلّم هو الحساب: ما يُبرهَن عن تمثيل البتّات الذي تُدرَّب عليه الشبكة

قولُ المالك في الجلسة (2026-12-27، 08:07 بتوقيت عمّان):
«الضعف واضح: التمثيل الحالي يعامل القيم الرقمية والخانات كرموز منعزلة، فلا يمنح الشبكة بنية البتات اللازمة لمقارنة السمات والخانات. سأحفظ الحلقة الأولى كما هي، ثم أضيف تمثيل البتات والقيم المطبعة إلى جانب التضمينات؛ تبقى القناة والأهداف والفاحص دون تغيير، ولا تُدخل نتيجة القاعدة نفسها إلى المدخل. المطلوب تحليل الحد الأدنى المكتمل المتحقق بقانون واستنتاج المنطق الرياضي وجعل الحساب هو هدف التعلم»
ثمّ (08:21) على مرفقه «نبت ٨٢» (صياغةٌ هندسيّة: تمثيلُ البتّات، وهامشُ الفصل، وضرورةُ المحاور ‎∀i ∃x,y: E₋ᵢ(x)=E₋ᵢ(y) ∧ g(x)≠g(y)‎):
«… الهدف تعلم ما هو منطق البرهان ومنطق رياضي ومنطق فراكتالي … منطق رياضي هو هدف التعلم والتدريب».
والتصميمُ قراءةُ البنّاء، والوثيقةُ `hawkama/منطق_البرهان_هدفًا.md`، والمولِّدُ `scripts/hadaf_taallum.py`.

**ما هنا** (كلُّه على تمثيلٍ قائم في Mashru، لا تمثيلٍ جديد): خليّةُ Mashru رقمُها `Dal.n k = 4·حامل + حالة` دون 116، وبتّاتُها السبعة بالبتّ الأعلى
أوّلًا `Nizam.Bitat.bitat 7` (= `khaliya7`)، والقانونُ `SLGE.Law.δ` على حالةٍ دون 97 وخليّةٍ دون 116 (وهو جدولُ `jadawil/law.json` بعينه:
`Jisr.Intrubiya.qanun_nabt_huwa_slge`).
١. **الخانتان في البتّات:** بتّاتُ الخليّة السبعُ هي بتّاتُ الحامل الخمسُ ثمّ بتّا الحالة (`bitat_hamil_hala` لكلّ عرضٍ وحامل، و`khaliya7_hamil_hala` على
   `Fin 116`): فالتمثيلُ الذي طلبه المالك («بنية البتات اللازمة لمقارنة السمات والخانات») هو بعينه ترتيبُ `Dal.n`، لا ترميزٌ منعزل.
٢. **ضرورةُ كلّ محور** (نبت ٨٢ §ضرورة المحاور، على الدالّة `δ` لا على شبكة): لكلّ بتٍّ من السبعة في الخليّة شاهدٌ — حالةٌ وخليّتان تختلفان في ذلك
   البتّ وحده (مسافةُ همنغ 1 على `bitat 7`) ويختلف `δ` عليهما (`khaliya_bit_lazim`، `kull_bit_khaliya_lazim`)؛ ولكلّ بتٍّ من السبعة في الحالة مثلُه
   (`hala_bit_lazim`). فلا يُسقَط بتٌّ من المدخل ويبقى القانونُ دالّةً فيما بقي.
٣. **هامشُ الفصل في فضاء البتّات صفر:** خليّتان على مسافة همنغ 1 إحداهما تُقبل وقفًا بعد الحالة 0 والأخرى تُغلق الآلة (`hamish_sifr`؛ والمواضعُ
   السبعةُ كلُّها تقلب القبولَ: `kull_bit_yaqlib_qubul`). فالهامشُ الذي يطلبه نبت ٨٢ لا يكون في فضاء البتّات الخامّ، وإنّما في تضمينٍ تتعلّمه الشبكة؛
   والهدفُ المدرَّب عليه هو `δ` وأعدادُه لا البتّاتُ وحدها.
٤. **الحدُّ الأدنى المكتمل على البتّات:** مدخلُ الجذر خمسةَ عشرَ بتًّا (ثلاثةُ حوامل بخمسةٍ لكلّ) يعيّن الحوامل (`qima_bitat`)، وحكمُ الجذر عليها هو
   قانونُ الوصل على «يَفْعَلُ» و«فَعْلُ» معًا (`kamil3_bitat` من `Dal.WiladaJadhr.kamil3`)؛ وعددُ المقبول منها 20,430 (`Dal.WiladaJadhr.wilada_awwal`)
   — فالهدفُ الثالث للتعلّم (العدُّ) عددُ الآلة نفسِه بالحساب الصنفيّ، لا إحصاءٌ على عيّنة.

**الوسم.** 12 مبرهنة بالمعيار الموحَّد: لكلّ 4 (`bitat_hamil_hala` بالحساب، و`farq_le` بالاستقراء، و`khaliya7_hamil_hala` و`kamil3_bitat`
تركيبًا من مبرهناتٍ لكلّ: `bitat_hamil_hala`، و`Nizam.Bitat.qima_bitat` مع `Dal.WiladaJadhr.kamil3`)؛ وعلى الشاهد 8 (`khaliya_bit_lazim`
و`hala_bit_lazim` و`kull_bit_yaqlib_qubul` و`hamish_sifr` بـ `decide +kernel` على `δ`، و`shahid_kamil3_bitat` و`farq_shahid` بـ `decide`؛
و`kull_bit_khaliya_lazim` و`kull_bit_hala_lazim` نقلٌ عن مبرهنةٍ على الشاهد، خارجَ حرف المعيار، معلَن).
والشواهدُ (`shQ`، `shM`، `shH`، `shHM`) وُجدت بسكربتٍ على `jadawil/law.json` في الجلسة ثمّ صدّقها Lean على `δ` نفسِها؛ ولا تزعم هذه القطعة شيئًا
عن شبكةٍ مدرَّبة: ما تثبته خواصُّ الدالّة التي تُدرَّب الشبكةُ عليها.
-/

namespace Nizam.HadafTaallum
open SLGE SLGE.Law Nizam.Bitat

/-! ## ١. الخانتان في البتّات -/

/-- بتّاتُ ‎4·h + s‎ على ‎w + 2‎ خانةً: بتّاتُ ‎h‎ على ‎w‎ ثمّ بتّا ‎s‎ (الحالةُ دون 4). -/
theorem bitat_hamil_hala (w h s : Nat) (hs : s < 4) :
    bitat (w + 2) (4 * h + s) = bitat w h ++ bitat 2 s := by
  simp only [bitat]
  have h1 : (4 * h + s) / 2 / 2 = h := by omega
  have h2 : (4 * h + s) / 2 % 2 = s / 2 % 2 := by omega
  have h3 : (4 * h + s) % 2 = s % 2 := by omega
  rw [h1, h2, h3]
  simp

/-- على خليّة Mashru: السبعةُ هي خمسةُ الحامل ثمّ اثنا الحالة. -/
theorem khaliya7_hamil_hala (k : Dal.Khaliya) :
    khaliya7 (Dal.n k) = bitat 5 k.hamil.val ++ bitat 2 k.hala.val := by
  unfold khaliya7
  show bitat 7 (4 * k.hamil.val + k.hala.val) = _
  exact bitat_hamil_hala 5 k.hamil.val k.hala.val k.hala.isLt

/-! ## ٢. ضرورةُ كلّ محور -/

/-- مسافةُ همنغ بين قائمتي بتّات (على الطول المشترك). -/
def farq (xs ys : List Bool) : Nat := (List.zipWith (fun a b => if a != b then 1 else 0) xs ys).sum

/-- وزنُ البتّ ذي الفهرس ‎i‎ من السبعة (الأعلى أوّلًا): ‎2^(6−i)‎. -/
def wazn (i : Nat) : Nat := 1 <<< (6 - i)

/-- شواهدُ بتّات الخليّة: للفهرس ‎i‎ حالةٌ ‎shQ i‎ وخليّةٌ ‎shM i‎؛ والأخرى ‎shM i ^^^ wazn i‎. وُجدت بسكربتٍ على الجدول. -/
def shQ : List Nat := [0, 0, 0, 0, 0, 0, 0]
def shM : List Nat := [8, 8, 8, 0, 8, 1, 2]

/-- شواهدُ بتّات الحالة: للفهرس ‎i‎ حالةٌ ‎shH i‎ (والأخرى ‎shH i ^^^ wazn i‎) وخليّةٌ ‎shHM i‎. -/
def shH : List Nat := [0, 0, 0, 0, 0, 0, 0]
def shHM : List Nat := [0, 0, 0, 0, 3, 3, 3]

/-- فحصُ شاهد بتٍّ في الخليّة: الحالةُ دون 97، والخليّتان دون 116 على مسافة همنغ 1 في بتّاتهما السبعة، و`δ` يختلف عليهما. -/
def fahsKhaliya (i : Nat) : Bool :=
  let q := shQ.getD i 0
  let m := shM.getD i 0
  let m' := m ^^^ wazn i
  q < 97 && m < 116 && m' < 116 && farq (bitat 7 m) (bitat 7 m') == 1 && δ q m != δ q m'

/-- فحصُ شاهد بتٍّ في الحالة. -/
def fahsHala (i : Nat) : Bool :=
  let q := shH.getD i 0
  let q' := q ^^^ wazn i
  let m := shHM.getD i 0
  q < 97 && q' < 97 && m < 116 && farq (bitat 7 q) (bitat 7 q') == 1 && δ q m != δ q' m

/-- **كلُّ بتٍّ في الخليّة لازم** (على الشاهد): للسبعة كلِّها شاهدٌ يستوفي الفحص. -/
theorem khaliya_bit_lazim : ∀ i < 7, fahsKhaliya i = true := by decide +kernel

/-- **كلُّ بتٍّ في الحالة لازم** (على الشاهد). -/
theorem hala_bit_lazim : ∀ i < 7, fahsHala i = true := by decide +kernel

/-- المسافةُ لا تزيد على طول الأولى (لكلّ). -/
theorem farq_le (xs : List Bool) : ∀ ys : List Bool, farq xs ys ≤ xs.length := by
  induction xs with
  | nil => intro ys; simp [farq]
  | cons x t ih =>
    intro ys
    cases ys with
    | nil => simp [farq]
    | cons y u =>
      have h := ih u
      simp only [farq, List.zipWith_cons_cons, List.sum_cons, List.length_cons] at h ⊢
      split <;> omega

/-- الصيغةُ الوجوديّة (نبت ٨٢): لكلّ فهرسٍ خليّتان على مسافة همنغ 1 في بتّاتهما يختلف `δ` عليهما من حالةٍ واحدة. نقلٌ عن `khaliya_bit_lazim`. -/
theorem kull_bit_khaliya_lazim : ∀ i < 7, ∃ q < 97, ∃ m < 116, ∃ m' < 116,
    farq (bitat 7 m) (bitat 7 m') = 1 ∧ δ q m ≠ δ q m' := by
  intro i hi
  have h := khaliya_bit_lazim i hi
  simp only [fahsKhaliya, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, bne_iff_ne, ne_eq] at h
  obtain ⟨⟨⟨⟨hq, hm⟩, hm'⟩, hf⟩, hd⟩ := h
  exact ⟨_, hq, _, hm, _, hm', hf, hd⟩

/-- ولكلّ فهرسٍ حالتان على مسافة همنغ 1 يختلف `δ` عليهما على خليّةٍ واحدة. نقلٌ عن `hala_bit_lazim`. -/
theorem kull_bit_hala_lazim : ∀ i < 7, ∃ q < 97, ∃ q' < 97, ∃ m < 116,
    farq (bitat 7 q) (bitat 7 q') = 1 ∧ δ q m ≠ δ q' m := by
  intro i hi
  have h := hala_bit_lazim i hi
  simp only [fahsHala, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, bne_iff_ne, ne_eq] at h
  obtain ⟨⟨⟨⟨hq, hq'⟩, hm⟩, hf⟩, hd⟩ := h
  exact ⟨_, hq, _, hq', _, hm, hf, hd⟩

/-! ## ٣. هامشُ الفصل في فضاء البتّات صفر -/

/-- في الشواهد السبعة كلِّها يقلب البتُّ قبولَ الوقف بعد الحالة 0 (`shQ i = 0` فيها كلِّها). -/
theorem kull_bit_yaqlib_qubul : ∀ i < 7,
    Fwaqf (δ 0 (shM.getD i 0)) ≠ Fwaqf (δ 0 (shM.getD i 0 ^^^ wazn i)) := by decide +kernel

/-- **الهامشُ صفر:** «بَ» (الخليّة 0: الباءُ مفتوحة) تُقبل وقفًا بعد الابتداء، و«اَ» (الخليّة 8: الألفُ مفتوحة) تُغلق الآلة، وبينهما بتٌّ واحد. -/
theorem hamish_sifr : farq (bitat 7 0) (bitat 7 8) = 1 ∧ Fwaqf (δ 0 0) = true ∧ Fwaqf (δ 0 8) = false := by decide +kernel

/-- شاهدُ المسافة: ‎farq‎ على الشاهدين هو عددُ البتّات المختلفة بعينها (على الشاهد). -/
theorem farq_shahid : farq [true, false, true] [true, true, false] = 2 := by decide

/-! ## ٤. الحدُّ الأدنى المكتمل على البتّات -/

/-- **قانونُ الجذر على خمسةَ عشرَ بتًّا:** ثلاثةُ حوامل بخمسة بتّاتٍ لكلٍّ تعيّنها (`qima_bitat`)، وحكمُ الجذر عليها قانونُ الوصل على
«يَفْعَلُ» و«فَعْلُ» معًا (`Dal.WiladaJadhr.kamil3`). -/
theorem kamil3_bitat (a b c : Nat) (ha : a < 29) (hb : b < 29) (hc : c < 29) :
    Mroot.F ([qima (bitat 5 a), qima (bitat 5 b), qima (bitat 5 c)].foldl δr 0) = true ↔
      (Fwasl (run 0 (Dal.WiladaJadhr.yafal (qima (bitat 5 a)) (qima (bitat 5 b)) (qima (bitat 5 c)))) = true ∧
       Fwasl (run 0 (Dal.WiladaJadhr.fal (qima (bitat 5 a)) (qima (bitat 5 b)) (qima (bitat 5 c)))) = true) := by
  have ea := qima_bitat 5 a (Nat.lt_of_lt_of_le ha (by decide))
  have eb := qima_bitat 5 b (Nat.lt_of_lt_of_le hb (by decide))
  have ec := qima_bitat 5 c (Nat.lt_of_lt_of_le hc (by decide))
  rw [ea, eb, ec]
  exact Dal.WiladaJadhr.kamil3 a b c ha hb hc

/-- الشاهدُ على البتّات: «لطد» (13، 16، 17) — بتّاتُه الخمسةَ عشرَ تُقرأ بأعيانها، و«يَفْعَلُ» يقبله والجذرُ يردّه (`Dal.WiladaJadhr.la_yakfi_wahid`). -/
theorem shahid_kamil3_bitat :
    bitat 5 13 ++ bitat 5 16 ++ bitat 5 17 =
      [false, true, true, false, true, true, false, false, false, false, true, false, false, false, true] ∧
    qima (bitat 5 13) = 13 ∧ qima (bitat 5 16) = 16 ∧ qima (bitat 5 17) = 17 := by decide

end Nizam.HadafTaallum
