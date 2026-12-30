import Nizam.IdaaDawabit
import Nizam.IdaaShawahid

/-!
# ما تودِعه الجملةُ في المعرفة على ضابطه المجمَّد — النتيجةُ على الشفرة الحاليّة

**ما يُقارَن** (`Nizam/IdaaDabit.lean`، بنصّ المواصفة `tahaqquq/dawabit/wadaa/wasf.md`): لكلّ حالةٍ من `Dabit.halat` (كتبها مؤلّفٌ مستقلٌّ إجرائيًّا من المواصفة والمصادر
الأربعة، وفي سياقه ما حُقن آليًّا — `taalif.md` —، وجُمّدت ببصمتها في `tahaqquq/dawabit/wadaa/tajmid.json` في الإيداع `0aae245` قبل إيداع الشفرة `e151ae9`) مخرجُ
`Nizam.IdaaNass.idaa` على محارف نصّها وحدها، يُقابَل بمتوقَّعها حقلًا حقلًا: الحكمُ لكلّ حالة، ومعه القوّةُ والزمنُ والقائمةُ حيث المتوقَّعُ «يودِع»، والسببُ حيث المتوقَّعُ «لا يودِع».

**الوسم.** ثماني مبرهناتٍ على الشاهد: `majal`، و`makharij_halat` (يُحسب فيها المحرّكُ على الحالات من نصوصها، قطعًا قطعًا)، و`azwaj_1`، ثمّ `natija` و`natija_haql` و`natija_fia` و`akhta_1`
بإعادة الكتابة بها ثمّ `decide` — خارجَ حرف المعيار، معلَن. ومعنى العدّ موافقةُ الشفرة لقراءةٍ مستقلّةٍ للنطاق في الحقول المسؤولة، لا تغطيةُ اللغة ولا دقّةٌ على نصّ: الحالاتُ مؤلَّفةٌ لا عيّنةٌ
من استعمال. وما لا يشهد له الضابطُ في `tahaqquq/dawabit/wadaa/qabl_alqiraa.md` §٤، كُتب قبل قراءة الحالات.

**التشغيلات.** المبرهناتُ هنا على الشفرة الحاليّة دائمًا، وسجلُّ كلّ تشغيلٍ ملفٌّ في `tahaqquq/dawabit/wadaa/`:
- `natija_1.json`: التشغيلُ الأوّل على الشفرة كما دُفعت في `e151ae9`، قبل أن يقرأ البنّاءُ الحالات: **200 صوابًا من 202 حقلًا مسؤولًا** على 64 حالة (الحكم 63 من 64، والقوّة 41 من 41، والزمن 41 من 41،
  والقائمة 41 من 41، والسبب 14 من 15)؛ نقصُ تغطيةٍ 2، ولا إيداعَ خاطئًا ولا امتناعَ خاطئًا ولا تجاوزَ ولا قائمةً ناقصةً ولا زائدة. والأزواجُ التسعةَ عشرَ في `azwaj_1`.

**الإخفاقاتُ بأسمائها:** **W20** («عَبْدُ اللَّهِ مُنْطَلِقًا»، المتوقَّع «لا يودِع: مردود»، في حقلَي الحكم والسبب): المحرّكُ «لا حكم» — منصوبٌ في جملةٍ لا فعلَ فيها خارجَ الأشكال عنده لا مردود
(`mansubIsmi`، تعيينٌ معلَنٌ قبل القراءة في `qabl_alqiraa.md` §٣)؛ وتُرك على الشفرة المجمَّدة.
-/

namespace Nizam.IdaaNass
namespace Dabit

/-- المجال بترتيب `majalAadad`، ويحسبه `tahaqquq/test_wadaa_dabit.py` من `cases.json`. -/
theorem majal : majalAadad halat = [64, 27, 15, 6, 12, 4, 41, 15, 8, 34, 7, 23, 4, 6, 8, 2, 2, 2, 3, 2, 4, 33, 27, 4, 10, 6, 8, 4, 4, 38] := by decide +kernel

/-- الحالاتُ من الموضع k، 8 على الأكثر: يُحسب مخرجُ المحرّك على كلّ قطعةٍ في مبرهنة. -/
private def qita (k : Nat) : List Hala := (halat.drop k).take 8

private theorem halat_qita : halat = qita 0 ++ qita 8 ++ qita 16 ++ qita 24 ++ qita 32 ++ qita 40 ++ qita 48 ++ qita 56 := by rfl

private theorem jam {a b : List Hala} {x y : List (String × Hukm)} (h₁ : makharij a = x) (h₂ : makharij b = y) : makharij (a ++ b) = x ++ y := by
  rw [← h₁, ← h₂]; exact List.map_append

private theorem makharij_0 : makharij (qita 0) =
    [("W01", .yudi .muthbat .mada [.hadath 1, .minhu (.mudaf 2 3)]),
     ("W02", .yudi .muthbat .mada [.hadath 1, .minhu (.mudaf 2 3), .mansubuhu (.kalima 4)]),
     ("W03", .yudi .muthbat .mada [.hadath 1, .minhu (.mudaf 3 4), .mansubuhu (.kalima 2)]),
     ("W04", .yudi .muthbat .mada [.hadath 1, .minhu (.kalima 2)]),
     ("W05", .laYudi .istifham),
     ("W06", .yudi .muthbat .mada [.hadath 1, .naibuhu (.kalima 2)]),
     ("W07", .yudi .muthbat .mustaqbal [.hadath 1, .minhu (.damir .mutakallim), .mansubuhu (.kalima 2)]),
     ("W08", .yudi .muthbat .halAwMustaqbal [.hadath 1, .minhu (.damir .mutakallim), .mansubuhu (.kalima 2)])] := by decide +kernel

private theorem makharij_1 : makharij (qita 8) =
    [("W09", .yudi .muthbat .mada [.hadath 1, .minhu (.damir .mutakallim), .alayhi .ghaib, .mansubuhu (.kalima 2)]),
     ("W10", .yudi .muthbat .mada [.hadath 1, .minhu (.damir .mukhatab), .alayhi .ghaib, .mansubuhu (.kalima 2)]),
     ("W11", .yudi .muthbat .halAwMustaqbal [.hadath 1, .minhu (.kalima 2)]),
     ("W12", .laYudi .mardud),
     ("W13", .yudi .muthbat .halAwMustaqbal [.hadath 1, .minhu (.damir .mutakallim)]),
     ("W14", .yudi .muthbat .halAwMustaqbal [.hadath 1]),
     ("W15", .yudi .manfi .mada [.hadath 2, .minhu (.damir .ghaib)]),
     ("W16", .yudi .manfi .mada [.hadath 2, .naibuhu (.damir .ghaib)])] := by decide +kernel

private theorem makharij_2 : makharij (qita 16) =
    [("W17", .yudi .manfi .mustaqbal [.hadath 2, .minhu (.kalima 3)]),
     ("W18", .laYudi .nahy),
     ("W19", .yudi .muthbat .laDhikr [.huwaHuwa (.mudaf 1 2) (.kalima 3)]),
     ("W20", .laHukm),
     ("W21", .yudi .muthbat .mada [.hadath 1, .minhu (.damir .ghaib), .biharf 41 (.damir .mukhatab)]),
     ("W22", .yudi .muthbat .mada [.hadath 1, .biharf 41 (.damir .mukhatab)]),
     ("W23", .yudi .muthbat .laDhikr [.kain 39 (.kalima 1) (.kalima 3)]),
     ("W24", .yudi .muthbat .laDhikr [.huwaHuwa (.kalima 1) (.kalima 2), .biharf 39 (.kalima 4)])] := by decide +kernel

private theorem makharij_3 : makharij (qita 24) =
    [("W25", .yudi .manfi .mustaqbal [.hadath 2, .minhu (.kalima 3)]),
     ("W26", .yudi .manfi .mustaqbal [.hadath 2, .minhu (.damir .ghaib), .mansubuhu (.kalima 3)]),
     ("W27", .yudi .muthbat .mada [.hadath 1, .minhu (.damir .mutakallim), .biharf 40 (.kalima 2)]),
     ("W28", .laYudi .mardud),
     ("W29", .yudi .muthbat .mada [.hadath 2, .minhu (.damir .ghaib)]),
     ("W30", .laHukm),
     ("W31", .yudi .muthbat .mada [.hadath 1, .minhu (.damir .mutakallim), .mansubuhu (.mudaf 2 3)]),
     ("W32", .laYudi .mardud)] := by decide +kernel

private theorem makharij_4 : makharij (qita 32) =
    [("W33", .yudi .muthbat .mada [.hadath 2, .minhu (.damir .ghaib), .alayhi .mutakallim]),
     ("W34", .yudi .muthbat .mada [.hadath 2, .minhu (.damir .mutakallim)]),
     ("W35", .laYudi .nahy),
     ("W36", .laHukm),
     ("W37", .laYudi .tanbih),
     ("W38", .laHukm),
     ("W39", .yudi .muthbat .laDhikr [.kain 38 (.mudafDamir 1 .ghaib) (.kalima 3)]),
     ("W40", .laHukm)] := by decide +kernel

private theorem makharij_5 : makharij (qita 40) =
    [("W41", .laYudi .amr),
     ("W42", .yudi .muthbat .mada [.hadath 1, .minhu (.damir .mutakallim), .alayhi .ghaib, .biharf 35 (.mudaf 3 4)]),
     ("W43", .yudi .muthbat .mada [.hadath 1, .minhu (.damir .mutakallim), .alayhi .mukhatab]),
     ("W44", .yudi .muthbat .mada [.hadath 1, .minhu (.kalima 2)]),
     ("W45", .yudi .manfi .mada [.hadath 2, .minhu (.damir .ghaib)]),
     ("W46", .yudi .muthbat .laDhikr [.huwaHuwa (.kalima 1) (.mudafDamir 2 .mutakallim)]),
     ("W47", .yudi .muthbat .laDhikr [.kain 41 (.kalima 1) (.kalima 2)]),
     ("W48", .yudi .muthbat .mada [.hadath 1, .naibuhu (.kalima 2), .mansubuhu (.kalima 3)])] := by decide +kernel

private theorem makharij_6 : makharij (qita 48) =
    [("W49", .yudi .muthbat .mustaqbal [.hadath 2, .naibuhu (.kalima 5), .biharf 35 (.kalima 4)]),
     ("W50", .yudi .manfi .mustaqbal [.hadath 2, .minhu (.damir .ghaib), .alayhi .mukhatab, .biharf 39 (.kalima 4)]),
     ("W51", .yudi .muthbat .mada [.hadath 1, .minhu (.damir .mukhatab), .biharf 37 (.kalima 3), .biharf 36 (.kalima 5)]),
     ("W52", .yudi .muthbat .laDhikr [.huwaHuwa (.kalima 1) (.kalima 2)]),
     ("W53", .yudi .muthbat .laDhikr [.kain 42 (.kalima 1) (.mudaf 2 3)]),
     ("W54", .yudi .muthbat .mada [.hadath 1, .minhu (.kalima 2), .mansubuhu (.kalima 3)]),
     ("W55", .laYudi .istifham),
     ("W56", .laYudi .amr)] := by decide +kernel

private theorem makharij_7 : makharij (qita 56) =
    [("W57", .laYudi .tanbih),
     ("W58", .laYudi .tanbih),
     ("W59", .laYudi .taliq),
     ("W60", .laYudi .taliq),
     ("W61", .laHukm),
     ("W62", .laHukm),
     ("W63", .laHukm),
     ("W64", .laHukm)] := by decide +kernel

/-- **مخرجُ المحرّك على الحالات، من نصوصها.** -/
theorem makharij_halat : makharij halat =
    [("W01", .yudi .muthbat .mada [.hadath 1, .minhu (.mudaf 2 3)]),
     ("W02", .yudi .muthbat .mada [.hadath 1, .minhu (.mudaf 2 3), .mansubuhu (.kalima 4)]),
     ("W03", .yudi .muthbat .mada [.hadath 1, .minhu (.mudaf 3 4), .mansubuhu (.kalima 2)]),
     ("W04", .yudi .muthbat .mada [.hadath 1, .minhu (.kalima 2)]),
     ("W05", .laYudi .istifham),
     ("W06", .yudi .muthbat .mada [.hadath 1, .naibuhu (.kalima 2)]),
     ("W07", .yudi .muthbat .mustaqbal [.hadath 1, .minhu (.damir .mutakallim), .mansubuhu (.kalima 2)]),
     ("W08", .yudi .muthbat .halAwMustaqbal [.hadath 1, .minhu (.damir .mutakallim), .mansubuhu (.kalima 2)]),
     ("W09", .yudi .muthbat .mada [.hadath 1, .minhu (.damir .mutakallim), .alayhi .ghaib, .mansubuhu (.kalima 2)]),
     ("W10", .yudi .muthbat .mada [.hadath 1, .minhu (.damir .mukhatab), .alayhi .ghaib, .mansubuhu (.kalima 2)]),
     ("W11", .yudi .muthbat .halAwMustaqbal [.hadath 1, .minhu (.kalima 2)]),
     ("W12", .laYudi .mardud),
     ("W13", .yudi .muthbat .halAwMustaqbal [.hadath 1, .minhu (.damir .mutakallim)]),
     ("W14", .yudi .muthbat .halAwMustaqbal [.hadath 1]),
     ("W15", .yudi .manfi .mada [.hadath 2, .minhu (.damir .ghaib)]),
     ("W16", .yudi .manfi .mada [.hadath 2, .naibuhu (.damir .ghaib)]),
     ("W17", .yudi .manfi .mustaqbal [.hadath 2, .minhu (.kalima 3)]),
     ("W18", .laYudi .nahy),
     ("W19", .yudi .muthbat .laDhikr [.huwaHuwa (.mudaf 1 2) (.kalima 3)]),
     ("W20", .laHukm),
     ("W21", .yudi .muthbat .mada [.hadath 1, .minhu (.damir .ghaib), .biharf 41 (.damir .mukhatab)]),
     ("W22", .yudi .muthbat .mada [.hadath 1, .biharf 41 (.damir .mukhatab)]),
     ("W23", .yudi .muthbat .laDhikr [.kain 39 (.kalima 1) (.kalima 3)]),
     ("W24", .yudi .muthbat .laDhikr [.huwaHuwa (.kalima 1) (.kalima 2), .biharf 39 (.kalima 4)]),
     ("W25", .yudi .manfi .mustaqbal [.hadath 2, .minhu (.kalima 3)]),
     ("W26", .yudi .manfi .mustaqbal [.hadath 2, .minhu (.damir .ghaib), .mansubuhu (.kalima 3)]),
     ("W27", .yudi .muthbat .mada [.hadath 1, .minhu (.damir .mutakallim), .biharf 40 (.kalima 2)]),
     ("W28", .laYudi .mardud),
     ("W29", .yudi .muthbat .mada [.hadath 2, .minhu (.damir .ghaib)]),
     ("W30", .laHukm),
     ("W31", .yudi .muthbat .mada [.hadath 1, .minhu (.damir .mutakallim), .mansubuhu (.mudaf 2 3)]),
     ("W32", .laYudi .mardud),
     ("W33", .yudi .muthbat .mada [.hadath 2, .minhu (.damir .ghaib), .alayhi .mutakallim]),
     ("W34", .yudi .muthbat .mada [.hadath 2, .minhu (.damir .mutakallim)]),
     ("W35", .laYudi .nahy),
     ("W36", .laHukm),
     ("W37", .laYudi .tanbih),
     ("W38", .laHukm),
     ("W39", .yudi .muthbat .laDhikr [.kain 38 (.mudafDamir 1 .ghaib) (.kalima 3)]),
     ("W40", .laHukm),
     ("W41", .laYudi .amr),
     ("W42", .yudi .muthbat .mada [.hadath 1, .minhu (.damir .mutakallim), .alayhi .ghaib, .biharf 35 (.mudaf 3 4)]),
     ("W43", .yudi .muthbat .mada [.hadath 1, .minhu (.damir .mutakallim), .alayhi .mukhatab]),
     ("W44", .yudi .muthbat .mada [.hadath 1, .minhu (.kalima 2)]),
     ("W45", .yudi .manfi .mada [.hadath 2, .minhu (.damir .ghaib)]),
     ("W46", .yudi .muthbat .laDhikr [.huwaHuwa (.kalima 1) (.mudafDamir 2 .mutakallim)]),
     ("W47", .yudi .muthbat .laDhikr [.kain 41 (.kalima 1) (.kalima 2)]),
     ("W48", .yudi .muthbat .mada [.hadath 1, .naibuhu (.kalima 2), .mansubuhu (.kalima 3)]),
     ("W49", .yudi .muthbat .mustaqbal [.hadath 2, .naibuhu (.kalima 5), .biharf 35 (.kalima 4)]),
     ("W50", .yudi .manfi .mustaqbal [.hadath 2, .minhu (.damir .ghaib), .alayhi .mukhatab, .biharf 39 (.kalima 4)]),
     ("W51", .yudi .muthbat .mada [.hadath 1, .minhu (.damir .mukhatab), .biharf 37 (.kalima 3), .biharf 36 (.kalima 5)]),
     ("W52", .yudi .muthbat .laDhikr [.huwaHuwa (.kalima 1) (.kalima 2)]),
     ("W53", .yudi .muthbat .laDhikr [.kain 42 (.kalima 1) (.mudaf 2 3)]),
     ("W54", .yudi .muthbat .mada [.hadath 1, .minhu (.kalima 2), .mansubuhu (.kalima 3)]),
     ("W55", .laYudi .istifham),
     ("W56", .laYudi .amr),
     ("W57", .laYudi .tanbih),
     ("W58", .laYudi .tanbih),
     ("W59", .laYudi .taliq),
     ("W60", .laYudi .taliq),
     ("W61", .laHukm),
     ("W62", .laHukm),
     ("W63", .laHukm),
     ("W64", .laHukm)] := by
  rw [halat_qita]
  exact (jam (jam (jam (jam (jam (jam (jam makharij_0 makharij_1) makharij_2) makharij_3) makharij_4) makharij_5) makharij_6) makharij_7).trans (by rfl)

/-- الحقولُ المسؤولةُ على الحالات بنتائجها. -/
def natayijuhu : List (String × Fia × Haql × Natija) := natayij halat (makharij halat)

/-- **النتيجة:** (صواب، نقصُ تغطية، إيداعٌ خاطئ، امتناعٌ خاطئ، تجاوز، خطأ، ناقصة، زائدة). -/
theorem natija : ihsa natayijuhu = ⟨200, 2, 0, 0, 0, 0, 0, 0⟩ := by
  rw [natayijuhu, makharij_halat]; decide +kernel

/-- الحقولُ الخمسة: الحكم، والقوّة، والزمن، والقائمة، والسبب. -/
theorem natija_haql :
    ihsa (fiHaql .hukm natayijuhu) = ⟨63, 1, 0, 0, 0, 0, 0, 0⟩ ∧
    ihsa (fiHaql .quwwa natayijuhu) = ⟨41, 0, 0, 0, 0, 0, 0, 0⟩ ∧
    ihsa (fiHaql .zaman natayijuhu) = ⟨41, 0, 0, 0, 0, 0, 0, 0⟩ ∧
    ihsa (fiHaql .wadia natayijuhu) = ⟨41, 0, 0, 0, 0, 0, 0, 0⟩ ∧
    ihsa (fiHaql .sabab natayijuhu) = ⟨14, 1, 0, 0, 0, 0, 0, 0⟩ := by
  rw [natayijuhu, makharij_halat]; decide +kernel

/-- الفئاتُ الخمس: موجب، وحدّ، وخارج، وعموم، وغموض. -/
theorem natija_fia :
    ihsa (fiFia .mujib natayijuhu) = ⟨108, 0, 0, 0, 0, 0, 0, 0⟩ ∧
    ihsa (fiFia .hadd natayijuhu) = ⟨28, 2, 0, 0, 0, 0, 0, 0⟩ ∧
    ihsa (fiFia .kharij natayijuhu) = ⟨6, 0, 0, 0, 0, 0, 0, 0⟩ ∧
    ihsa (fiFia .umum natayijuhu) = ⟨48, 0, 0, 0, 0, 0, 0, 0⟩ ∧
    ihsa (fiFia .ghumud natayijuhu) = ⟨10, 0, 0, 0, 0, 0, 0, 0⟩ := by
  rw [natayijuhu, makharij_halat]; decide +kernel

/-- الإخفاقاتُ بأسمائها. -/
theorem akhta_1 :
    akhta natayijuhu = [("W20", .hukm, .naqsTaghtiya),
     ("W20", .sabab, .naqsTaghtiya)] := by
  rw [natayijuhu, makharij_halat]; decide +kernel

/-- الأزواجُ: (الحالة، زوجُها، أيختلف مخرجُ المحرّك فيهما، أيصيب فيهما كلَّ حقل). -/
theorem azwaj_1 :
    azwaj halat (makharij halat) = [("W01", "W02", true, true),
     ("W04", "W05", true, true),
     ("W07", "W08", true, true),
     ("W09", "W10", true, true),
     ("W11", "W17", true, true),
     ("W13", "W14", true, true),
     ("W15", "W16", true, true),
     ("W18", "W45", true, true),
     ("W19", "W20", true, false),
     ("W21", "W22", true, true),
     ("W23", "W24", true, true),
     ("W25", "W26", true, true),
     ("W27", "W28", true, true),
     ("W29", "W30", true, true),
     ("W31", "W32", true, true),
     ("W33", "W34", true, true),
     ("W35", "W36", true, true),
     ("W37", "W38", true, true),
     ("W39", "W40", true, true)] := by
  rw [makharij_halat]; decide +kernel

end Dabit
end Nizam.IdaaNass
