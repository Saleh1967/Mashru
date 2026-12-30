import Nizam.MasaratDawabit

/-!
# نتيجةُ ضابط «ما تودِعه المساراتُ الثلاثة»

- **التشغيلُ الأوّل** (`tahaqquq/dawabit/masarat/natija_1.json`): على شفرة الإيداع `596d89b`، قبل أن يقرأ البنّاءُ الحالات:
  **341 صوابًا من 372 حقلًا مسؤولًا** على 80 حالة؛ لا نقصَ تغطية، و21 تجاوزًا، و5 أخطاء، و5 اختياراتٍ بلا مرجّح. ومبرهناتُه في `03ad7ef`.
- **التشغيلُ الثاني** (`natija_2.json`، ومبرهناتُ هذا الملفّ): **على مادّةٍ مكشوفة**، بعد قراءة الحالات الأربعَ عشرةَ الفاشلة ومراجعة `murajii`:
  355 صوابًا من 372؛ لا نقصَ تغطية ولا خطأ، و12 تجاوزًا في أربع حالات (M60، M61، M76، M78: حكمٌ جزئيٌّ في العطف حيث يرى المؤلّفُ النصَّ خارجَ
  الأشكال)، و5 اختياراتٍ بلا مرجّح في حالات الغموض الأربع. وما تغيّر في الشفرة بأسبابه في `mulhaq_1.md` §٤؛ والزيادةُ من 341 إلى 355 ليست
  شاهدًا مستقلًّا: الشفرةُ عُدّلت والحالاتُ مقروءة.

وهي موافقةُ قراءتين للنطاق على حالاتٍ مؤلَّفة، لا دقّةٌ على نصّ ولا تغطيةُ اللغة. مخرجُ المحرّك على كلّ حالةٍ يُحسب في النواة من نصّها
(`decide +kernel` على قطعٍ من ثماني حالات)، ثمّ تُعدّ عليه الأصناف. سبعُ مبرهناتٍ على الشاهد: `majal`، `makharij_halat`، `natija`، `natija_haql`،
`natija_fia`، `akhta_1`، `azwaj_1` (والخمسُ الأخيرة بإعادة الكتابة بـ`makharij_halat` ثمّ `decide +kernel`، خارجَ حرف المعيار).
-/

namespace Nizam.MasaratNass
namespace Dabit

/-- المجال بترتيب `majalAadad`، ويحسبه `tahaqquq/test_masarat_dabit.py` من `cases.json`. -/
theorem majal : majalAadad halat = [80, 52, 14, 8, 6, 52, 4, 5, 4, 5, 5, 6, 8, 23, 20, 46, 8, 3, 3, 20, 41, 5, 14, 20, 30] := by decide +kernel

/-- الحالاتُ من الموضع k، 8 على الأكثر: يُحسب مخرجُ المحرّك على كلّ قطعةٍ في مبرهنة. -/
private def qita (k : Nat) : List Hala := (halat.drop k).take 8

private theorem halat_qita : halat = qita 0 ++ qita 8 ++ qita 16 ++ qita 24 ++ qita 32 ++ qita 40 ++ qita 48 ++ qita 56 ++ qita 64 ++ qita 72 := by rfl

private theorem jam {a b : List Hala} {x y : List (String × Natija)} (h₁ : makharij a = x) (h₂ : makharij b = y) : makharij (a ++ b) = x ++ y := by
  rw [← h₁, ← h₂]; exact List.map_append

private theorem makharij_0 : makharij (qita 0) =
    [("M01", ⟨.muallaqa, some .muallaqa, .taliq, .laFajwa, .laMarsa⟩),
     ("M02", ⟨.muallaqa, none, .laHaffa, .jawabGhaib, .laMarsa⟩),
     ("M03", ⟨.manfi, some .laHukm, .sababiyyaMadiya, .laFajwa, .laMarsa⟩),
     ("M04", ⟨.manfi, none, .laHaffa, .jawabGhaib, .laMarsa⟩),
     ("M05", ⟨.muthbat, some .manfi, .imtinaLiwujud, .laFajwa, .laMarsa⟩),
     ("M06", ⟨.muthbat, some .manfi, .jam, .laFajwa, .laMarsa⟩),
     ("M07", ⟨.muthbat, some .muthbat, .tartibTaqib, .laFajwa, .laMarsa⟩),
     ("M08", ⟨.manfi, some .muthbat, .tartibTarakhi, .laFajwa, .laMarsa⟩)] := by decide +kernel

private theorem makharij_1 : makharij (qita 8) =
    [("M09", ⟨.manfi, none, .laHaffa, .marjiGhaib, .laMarsa⟩),
     ("M10", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M11", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M12", ⟨.muthbat, some .qayd, .sila, .laFajwa, (.muayyan 2)⟩),
     ("M13", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M14", ⟨.muthbat, some .muthbat, .tartibTaqib, .laFajwa, .muhtamal⟩),
     ("M15", ⟨.manfi, some .laHukm, .sababiyyaMadiya, .laFajwa, .laMarsa⟩),
     ("M16", ⟨.muallaqa, none, .laHaffa, .jawabGhaib, .laMarsa⟩)] := by decide +kernel

private theorem makharij_2 : makharij (qita 16) =
    [("M17", ⟨.manfi, some .laHukm, .sababiyyaMadiya, .laFajwa, (.muayyan 3)⟩),
     ("M18", ⟨.manfi, none, .laHaffa, .jawabGhaib, .laMarsa⟩),
     ("M19", ⟨.muthbat, some .manfi, .imtinaLiwujud, .laFajwa, .laMarsa⟩),
     ("M20", ⟨.muthbat, some .muthbat, .jam, .laFajwa, (.muayyan 2)⟩),
     ("M21", ⟨.muthbat, some .manfi, .tartibTaqib, .laFajwa, .laMarsa⟩),
     ("M22", ⟨.muthbat, some .muthbat, .tartibTarakhi, .laFajwa, (.muayyan 2)⟩),
     ("M23", ⟨.manfi, none, .laHaffa, .marjiGhaib, .laMarsa⟩),
     ("M24", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩)] := by decide +kernel

private theorem makharij_3 : makharij (qita 24) =
    [("M25", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M26", ⟨.muthbat, some .qayd, .sila, .aidGhayrZahir, (.muayyan 2)⟩),
     ("M27", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M28", ⟨.muthbat, some .muthbat, .jam, .laFajwa, (.muayyan 2)⟩),
     ("M29", ⟨.muallaqa, some .muallaqa, .taliq, .laFajwa, .laMarsa⟩),
     ("M30", ⟨.muallaqa, none, .laHaffa, .jawabGhaib, .laMarsa⟩),
     ("M31", ⟨.manfi, some .laHukm, .sababiyyaMadiya, .laFajwa, .muhtamal⟩),
     ("M32", ⟨.manfi, none, .laHaffa, .jawabGhaib, .laMarsa⟩)] := by decide +kernel

private theorem makharij_4 : makharij (qita 32) =
    [("M33", ⟨.muthbat, some .manfi, .imtinaLiwujud, .laFajwa, .laMarsa⟩),
     ("M34", ⟨.muthbat, some .muthbat, .jam, .laFajwa, .laMarsa⟩),
     ("M35", ⟨.muthbat, some .muthbat, .tartibTaqib, .laFajwa, .muhtamal⟩),
     ("M36", ⟨.muthbat, some .muthbat, .tartibTarakhi, .laFajwa, .muhtamal⟩),
     ("M37", ⟨.manfi, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M38", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M39", ⟨.muthbat, none, .laHaffa, .marjiGhaib, .laMarsa⟩),
     ("M40", ⟨.muthbat, some .qayd, .sila, .laFajwa, (.muayyan 2)⟩)] := by decide +kernel

private theorem makharij_5 : makharij (qita 40) =
    [("M41", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M42", ⟨.muthbat, some .qayd, .sila, .aidGhayrZahir, (.muayyan 2)⟩),
     ("M43", ⟨.muallaqa, some .muallaqa, .taliq, .laFajwa, .muhtamal⟩),
     ("M44", ⟨.muallaqa, none, .laHaffa, .jawabGhaib, .laMarsa⟩),
     ("M45", ⟨.manfi, some .laHukm, .sababiyyaMadiya, .laFajwa, .laMarsa⟩),
     ("M46", ⟨.manfi, none, .laHaffa, .jawabGhaib, .laMarsa⟩),
     ("M47", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M48", ⟨.muthbat, some .muthbat, .jam, .laFajwa, .laMarsa⟩)] := by decide +kernel

private theorem makharij_6 : makharij (qita 48) =
    [("M49", ⟨.muthbat, some .muthbat, .tartibTaqib, .laFajwa, .laMarsa⟩),
     ("M50", ⟨.muthbat, some .muthbat, .tartibTarakhi, .laFajwa, (.muayyan 2)⟩),
     ("M51", ⟨.manfi, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M52", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M53", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M54", ⟨.muthbat, some .qayd, .sila, .aidGhayrZahir, (.muayyan 2)⟩),
     ("M55", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M56", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩)] := by decide +kernel

private theorem makharij_7 : makharij (qita 56) =
    [("M57", ⟨.muallaqa, some .muallaqa, .taliq, .laFajwa, (.muayyan 3)⟩),
     ("M58", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M59", ⟨.muthbat, some .manfi, .imtinaLiwujud, .laFajwa, .laMarsa⟩),
     ("M60", ⟨.muthbat, some .laHukm, .laHukm, .laFajwa, .laMarsa⟩),
     ("M61", ⟨.muthbat, some .laHukm, .laHukm, .laFajwa, .laMarsa⟩),
     ("M62", ⟨.muthbat, some .muthbat, .tartibTarakhi, .laFajwa, .laMarsa⟩),
     ("M63", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M64", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩)] := by decide +kernel

private theorem makharij_8 : makharij (qita 64) =
    [("M65", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M66", ⟨.muthbat, some .qayd, .sila, .laFajwa, (.muayyan 2)⟩),
     ("M67", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M68", ⟨.muthbat, some .muthbat, .tartibTarakhi, .laFajwa, .laMarsa⟩),
     ("M69", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M70", ⟨.manfi, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M71", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M72", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩)] := by decide +kernel

private theorem makharij_9 : makharij (qita 72) =
    [("M73", ⟨.muthbat, some .qayd, .sila, .aidGhayrZahir, (.muayyan 2)⟩),
     ("M74", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M75", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M76", ⟨.muthbat, some .laHukm, .laHukm, .laFajwa, .laMarsa⟩),
     ("M77", ⟨.manfi, some .qayd, .sila, .laFajwa, (.muayyan 3)⟩),
     ("M78", ⟨.muthbat, some .laHukm, .laHukm, .laFajwa, .laMarsa⟩),
     ("M79", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M80", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩)] := by decide +kernel

/-- **مخرجُ المحرّك على الحالات، من نصوصها.** -/
theorem makharij_halat : makharij halat =
    [("M01", ⟨.muallaqa, some .muallaqa, .taliq, .laFajwa, .laMarsa⟩),
     ("M02", ⟨.muallaqa, none, .laHaffa, .jawabGhaib, .laMarsa⟩),
     ("M03", ⟨.manfi, some .laHukm, .sababiyyaMadiya, .laFajwa, .laMarsa⟩),
     ("M04", ⟨.manfi, none, .laHaffa, .jawabGhaib, .laMarsa⟩),
     ("M05", ⟨.muthbat, some .manfi, .imtinaLiwujud, .laFajwa, .laMarsa⟩),
     ("M06", ⟨.muthbat, some .manfi, .jam, .laFajwa, .laMarsa⟩),
     ("M07", ⟨.muthbat, some .muthbat, .tartibTaqib, .laFajwa, .laMarsa⟩),
     ("M08", ⟨.manfi, some .muthbat, .tartibTarakhi, .laFajwa, .laMarsa⟩),
     ("M09", ⟨.manfi, none, .laHaffa, .marjiGhaib, .laMarsa⟩),
     ("M10", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M11", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M12", ⟨.muthbat, some .qayd, .sila, .laFajwa, (.muayyan 2)⟩),
     ("M13", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M14", ⟨.muthbat, some .muthbat, .tartibTaqib, .laFajwa, .muhtamal⟩),
     ("M15", ⟨.manfi, some .laHukm, .sababiyyaMadiya, .laFajwa, .laMarsa⟩),
     ("M16", ⟨.muallaqa, none, .laHaffa, .jawabGhaib, .laMarsa⟩),
     ("M17", ⟨.manfi, some .laHukm, .sababiyyaMadiya, .laFajwa, (.muayyan 3)⟩),
     ("M18", ⟨.manfi, none, .laHaffa, .jawabGhaib, .laMarsa⟩),
     ("M19", ⟨.muthbat, some .manfi, .imtinaLiwujud, .laFajwa, .laMarsa⟩),
     ("M20", ⟨.muthbat, some .muthbat, .jam, .laFajwa, (.muayyan 2)⟩),
     ("M21", ⟨.muthbat, some .manfi, .tartibTaqib, .laFajwa, .laMarsa⟩),
     ("M22", ⟨.muthbat, some .muthbat, .tartibTarakhi, .laFajwa, (.muayyan 2)⟩),
     ("M23", ⟨.manfi, none, .laHaffa, .marjiGhaib, .laMarsa⟩),
     ("M24", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M25", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M26", ⟨.muthbat, some .qayd, .sila, .aidGhayrZahir, (.muayyan 2)⟩),
     ("M27", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M28", ⟨.muthbat, some .muthbat, .jam, .laFajwa, (.muayyan 2)⟩),
     ("M29", ⟨.muallaqa, some .muallaqa, .taliq, .laFajwa, .laMarsa⟩),
     ("M30", ⟨.muallaqa, none, .laHaffa, .jawabGhaib, .laMarsa⟩),
     ("M31", ⟨.manfi, some .laHukm, .sababiyyaMadiya, .laFajwa, .muhtamal⟩),
     ("M32", ⟨.manfi, none, .laHaffa, .jawabGhaib, .laMarsa⟩),
     ("M33", ⟨.muthbat, some .manfi, .imtinaLiwujud, .laFajwa, .laMarsa⟩),
     ("M34", ⟨.muthbat, some .muthbat, .jam, .laFajwa, .laMarsa⟩),
     ("M35", ⟨.muthbat, some .muthbat, .tartibTaqib, .laFajwa, .muhtamal⟩),
     ("M36", ⟨.muthbat, some .muthbat, .tartibTarakhi, .laFajwa, .muhtamal⟩),
     ("M37", ⟨.manfi, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M38", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M39", ⟨.muthbat, none, .laHaffa, .marjiGhaib, .laMarsa⟩),
     ("M40", ⟨.muthbat, some .qayd, .sila, .laFajwa, (.muayyan 2)⟩),
     ("M41", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M42", ⟨.muthbat, some .qayd, .sila, .aidGhayrZahir, (.muayyan 2)⟩),
     ("M43", ⟨.muallaqa, some .muallaqa, .taliq, .laFajwa, .muhtamal⟩),
     ("M44", ⟨.muallaqa, none, .laHaffa, .jawabGhaib, .laMarsa⟩),
     ("M45", ⟨.manfi, some .laHukm, .sababiyyaMadiya, .laFajwa, .laMarsa⟩),
     ("M46", ⟨.manfi, none, .laHaffa, .jawabGhaib, .laMarsa⟩),
     ("M47", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M48", ⟨.muthbat, some .muthbat, .jam, .laFajwa, .laMarsa⟩),
     ("M49", ⟨.muthbat, some .muthbat, .tartibTaqib, .laFajwa, .laMarsa⟩),
     ("M50", ⟨.muthbat, some .muthbat, .tartibTarakhi, .laFajwa, (.muayyan 2)⟩),
     ("M51", ⟨.manfi, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M52", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M53", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M54", ⟨.muthbat, some .qayd, .sila, .aidGhayrZahir, (.muayyan 2)⟩),
     ("M55", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M56", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M57", ⟨.muallaqa, some .muallaqa, .taliq, .laFajwa, (.muayyan 3)⟩),
     ("M58", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M59", ⟨.muthbat, some .manfi, .imtinaLiwujud, .laFajwa, .laMarsa⟩),
     ("M60", ⟨.muthbat, some .laHukm, .laHukm, .laFajwa, .laMarsa⟩),
     ("M61", ⟨.muthbat, some .laHukm, .laHukm, .laFajwa, .laMarsa⟩),
     ("M62", ⟨.muthbat, some .muthbat, .tartibTarakhi, .laFajwa, .laMarsa⟩),
     ("M63", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M64", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M65", ⟨.muthbat, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M66", ⟨.muthbat, some .qayd, .sila, .laFajwa, (.muayyan 2)⟩),
     ("M67", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M68", ⟨.muthbat, some .muthbat, .tartibTarakhi, .laFajwa, .laMarsa⟩),
     ("M69", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M70", ⟨.manfi, none, .laHaffa, .laFajwa, .laMarsa⟩),
     ("M71", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M72", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M73", ⟨.muthbat, some .qayd, .sila, .aidGhayrZahir, (.muayyan 2)⟩),
     ("M74", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M75", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M76", ⟨.muthbat, some .laHukm, .laHukm, .laFajwa, .laMarsa⟩),
     ("M77", ⟨.manfi, some .qayd, .sila, .laFajwa, (.muayyan 3)⟩),
     ("M78", ⟨.muthbat, some .laHukm, .laHukm, .laFajwa, .laMarsa⟩),
     ("M79", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩),
     ("M80", ⟨.laHukm, none, .laHukm, .laHukm, .laHukm⟩)] := by
  rw [halat_qita]
  exact (jam (jam (jam (jam (jam (jam (jam (jam (jam makharij_0 makharij_1) makharij_2) makharij_3) makharij_4) makharij_5) makharij_6) makharij_7) makharij_8) makharij_9).trans (by rfl)

/-- الحقولُ المسؤولةُ على الحالات بأصنافها. -/
def natayijuhu : List (String × Fia × Haql × Sinf) := natayij halat (makharij halat)

/-- **النتيجة:** (صواب، نقصُ تغطية، تجاوز، خطأ، اختيارٌ بلا مرجّح). -/
theorem natija : ihsa natayijuhu = ⟨355, 0, 12, 0, 5⟩ := by
  rw [natayijuhu, makharij_halat]; decide +kernel

/-- الحقولُ الخمسة: حالُ الأولى، وحالُ الثانية، والحافّة، والفجوة، والمرسى. -/
theorem natija_haql :
    ihsa (fiHaql .j1 natayijuhu) = ⟨76, 0, 4, 0, 0⟩ ∧
    ihsa (fiHaql .j2 natayijuhu) = ⟨52, 0, 0, 0, 0⟩ ∧
    ihsa (fiHaql .haffa natayijuhu) = ⟨79, 0, 0, 0, 1⟩ ∧
    ihsa (fiHaql .fajwa natayijuhu) = ⟨74, 0, 4, 0, 2⟩ ∧
    ihsa (fiHaql .marsa natayijuhu) = ⟨74, 0, 4, 0, 2⟩ := by
  rw [natayijuhu, makharij_halat]; decide +kernel

/-- الفئاتُ الأربع: موجب، وحدّ، وخارج، وغموض. -/
theorem natija_fia :
    ihsa (fiFia .mujib natayijuhu) = ⟨239, 0, 0, 0, 0⟩ ∧
    ihsa (fiFia .hadd natayijuhu) = ⟨58, 0, 6, 0, 0⟩ ∧
    ihsa (fiFia .kharij natayijuhu) = ⟨34, 0, 6, 0, 0⟩ ∧
    ihsa (fiFia .ghumud natayijuhu) = ⟨24, 0, 0, 0, 5⟩ := by
  rw [natayijuhu, makharij_halat]; decide +kernel

/-- الإخفاقاتُ بأسمائها. -/
theorem akhta_1 :
    akhta natayijuhu = [("M14", .marsa, .ikhtiyar),
     ("M28", .fajwa, .ikhtiyar),
     ("M28", .marsa, .ikhtiyar),
     ("M42", .fajwa, .ikhtiyar),
     ("M60", .j1, .tajawuz),
     ("M60", .fajwa, .tajawuz),
     ("M60", .marsa, .tajawuz),
     ("M61", .j1, .tajawuz),
     ("M61", .fajwa, .tajawuz),
     ("M61", .marsa, .tajawuz),
     ("M68", .haffa, .ikhtiyar),
     ("M76", .j1, .tajawuz),
     ("M76", .fajwa, .tajawuz),
     ("M76", .marsa, .tajawuz),
     ("M78", .j1, .tajawuz),
     ("M78", .fajwa, .tajawuz),
     ("M78", .marsa, .tajawuz)] := by
  rw [natayijuhu, makharij_halat]; decide +kernel

/-- الأزواجُ: (الحالة، زوجُها، أيختلف مخرجُ المحرّك فيهما، أيصيب فيهما كلَّ حقل). -/
theorem azwaj_1 :
    azwaj halat (makharij halat) = [("M01", "M15", true, true),
     ("M07", "M34", true, true),
     ("M12", "M26", true, true),
     ("M33", "M47", true, true),
     ("M37", "M52", true, true),
     ("M44", "M46", true, true),
     ("M45", "M58", true, true),
     ("M49", "M61", true, false),
     ("M50", "M62", true, true),
     ("M51", "M63", true, true),
     ("M53", "M72", true, true),
     ("M59", "M69", true, true),
     ("M64", "M71", true, true),
     ("M65", "M70", true, true),
     ("M66", "M73", true, true)] := by
  rw [makharij_halat]; decide +kernel

end Dabit
end Nizam.MasaratNass
