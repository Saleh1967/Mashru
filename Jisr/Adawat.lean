import Jisr.AdawatJadwal
import Nizam.Athar

/-!
# الأدواتُ والمبنيّات: ما يُعرف بلفظه لا بوزنه

**الطلب** (رسالةُ المالك 2026-12-28، 01:40 بتوقيت عمّان): «ووتبني جدولُ الأدوات والمبنيّات وتختمه بتفويض مني». والصفوفُ في `Jisr/AdawatJadwal.lean` مولَّدةٌ من
المودَع المختوم (`adawat.tsv`)؛ والتشكيلُ والصنفُ تعيينُ البنّاء، والأسطرُ في الجدول.

ما هنا خواصُّ **هذا الجدول**: لا تقول إنّه يحصر أدواتِ اللغة، ولا تتحقّق من صدق سندٍ (نقلٌ يُراجَع).
-/

namespace Jisr.Adawat

/-- صفوفُ اللفظ بخلاياه. -/
def sufuf (k : List Nat) : List Adat := jadwal.filter fun a => a.khalaya == k

theorem mem_sufuf (k : List Nat) (a : Adat) : a ∈ sufuf k ↔ a ∈ jadwal ∧ a.khalaya = k := by simp [sufuf]

/-- كلُّ صفٍّ: رقمُه بترتيبه، وصنفُه من الأصناف، وله خلايا، كلُّها من الـ116. -/
theorem jadwal_salim : jadwal.map (·.raqm) = (List.range jadwal.length).map (· + 1) ∧
    ∀ a ∈ jadwal, a.sinf < asnaf.length ∧ a.khalaya ≠ [] ∧ ∀ c ∈ a.khalaya, c < 116 := by decide +kernel

/-- **الاشتراك:** ألفاظٌ لها أكثرُ من صنفٍ في هذا الجدول، فلا يعيّن اللفظُ وحده صنفَها. -/
def mushtaraka : List String :=
  ((jadwal.filter fun a => jadwal.any fun b => b.sinf != a.sinf && b.khalaya == a.khalaya).map (·.lafz)).eraseDups

/-- في الجدول لفظٌ على هذا النمط (`Nizam.Athar.tatabaq`). -/
def bilNamat (n : List (Nat × List Nat)) : Bool := jadwal.any fun a => Nizam.Athar.tatabaq a.khalaya n

/-- صفوفُ العوامل المئة ذواتُ الصورة التي ليس في هذا الجدول لفظٌ يطابقها. -/
def awamilBilaAdat : List Nat :=
  (List.range 100).filter fun i => Nizam.Athar.sathiya i && !bilNamat (Nizam.Athar.namatSaff i)

theorem mushtaraka_ashara :
    mushtaraka = ["كَ", "تَ", "مَا", "مُذْ", "مُنْذُ", "عَنْ", "عَلَى", "بَلْهَ", "هَا", "رُوَيْدَ"] := by decide +kernel

/-- **التغطيةُ على جدول العوامل:** كلُّ عاملٍ ذي صورةٍ من المئة له لفظٌ هنا، إلّا أفعالَ الظنّ التسعة وأفعالَ المقاربة والشروع الخمسة، و«أينما» و«كيفما» و«ماذا». -/
theorem awamil_bila_adat :
    awamilBilaAdat = [19, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 32, 33, 34, 76, 79, 88] := by decide +kernel

end Jisr.Adawat
