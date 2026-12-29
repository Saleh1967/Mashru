import Jisr.IlalDabit

/-!
# نتيجةُ ضابط «من الأصل إلى الصورة» على الشفرة الحاليّة

**النتيجةُ الأولى** (`tahaqquq/dawabit/ilal/natija_1.json`، على الشفرة المجمَّدة `4c25015` قبل قراءة الحالات): **77 صوابًا من 89** (نقص 5، زيادة 3، خطأ 4،
ولا تجاوز). وما هنا على **مادّةٍ مكشوفة** بعد تعديل الأحكام بقراءة الحالات الخائبة (`natija_2.json`، ثمّ `natija_3.json` بعد مراجعةٍ مستقلّة): 86 من 89. وهي موافقةُ قراءتين للمصدرين، لا تغطيةُ
اللغة: الحالاتُ مؤلَّفةٌ لا عيّنةٌ من استعمال.

والزياداتُ الثلاثُ الباقية تُركت (رأيُ البنّاء، وتنتظر المالك): A39 «عُصُوّ» يُطلقه بيتُ الألفيّة س1261 ويصفه الكتابُ بالقلّة؛ وA67 «إِعْدة» من همزِ الواو المكسورة
أوّلًا؛ وA70 «مُذَّكِر» قولُ الكتاب س21681–21682 «وقد سمعناهم يقولون ذلك».
-/

namespace Jisr.IlalIdgham.Dabit

/-- **المجال:** 89 حالة؛ والفئات: نصّ 24، وعموم 23، واستثناء 19، وسالم 5، ووجهان 14، وشاذّ 4. -/
theorem majal : halat.length = 89 ∧
    [Fia.nass, .umum, .istithna, .salim, .wajhan, .shadh].map (fun f => (halat.filter (·.fia == f)).length) = [24, 23, 19, 5, 14, 4] := by
  decide +kernel

/-- **النتيجة** (صواب، نقص، زيادة، تجاوز، خطأ). -/
theorem natija : ihsa natayij = [86, 0, 3, 0, 0] := by decide +kernel

theorem natija_fia : [Fia.nass, .umum, .istithna, .salim, .wajhan, .shadh].map (fun f => ihsa (natayij.filter (·.2.1 == f))) =
    [[23, 0, 1, 0, 0], [23, 0, 0, 0, 0], [19, 0, 0, 0, 0], [5, 0, 0, 0, 0], [12, 0, 2, 0, 0], [4, 0, 0, 0, 0]] := by decide +kernel

theorem akhta_2 : akhta = [("A39", .ziyada), ("A67", .ziyada), ("A70", .ziyada)] := by decide +kernel

end Jisr.IlalIdgham.Dabit
