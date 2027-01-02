import Jisr.AdawatJadwal

/-
  Jisr/AdawatMulhaqJadwal.lean — مولَّدٌ بـ `python3 -I scripts/bina_adawat_mulhaq.py --lean` من صفوف المولِّد (ثوابتُه، بلا مودَع)، وبصمتُها بصمةُ المودَع المختوم
  «جدول الأدوات والمبنيّات — القطعة الثانية (ملحق الجسر: ياء المتكلم، و«ذلكم»)» (adawat_mulhaq.tsv، 78aa2e28f33b872e8dc43e59f75e42cea927a876c7dcd11fa5c368c095f8517c): يردّ المولِّدُ ما خالفها قبل الكتابة. لا يُحرَّر يدويًّا.
-/

namespace Jisr.AdawatMulhaq

/-- صفٌّ من الملحق: رقمُه كما خُتم، ولفظُه، ورقمُ صنفه في `Jisr.Adawat.asnaf`، وبابُه، وسندُه. ولا خلايا: عمودُها فارغٌ في المودَع. -/
structure Saff where
  raqm : String
  lafz : String
  sinf : Nat
  bab : String
  sanad : String
deriving DecidableEq, Repr

def basma : String := "78aa2e28f33b872e8dc43e59f75e42cea927a876c7dcd11fa5c368c095f8517c"

def jadwal : List Saff := [
  ⟨"م1", "ي", 1, "ضمير متّصل للمتكلّم (ياء الإضافة)", "alfiyya.txt:107"⟩,
  ⟨"م2", "ذَلِكُمْ", 1, "إشارة للبعد بكاف الجمع تفريعًا", "sibawayhi.txt:9867"⟩]

end Jisr.AdawatMulhaq
