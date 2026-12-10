import Madlul.MizanSarfi

/-!
# أداةُ الميزان الصرفيّ (`mizan`)

تطبع جدولَ `Madlul/MizanSarfi.lean` سطرًا لكلّ وزنٍ بترتيب المرفق، حقولًا بـTAB:
`لفظ الوزن ⇥ كتاب: معنى@ملف:سطر|… ⇥ مرفق: معنى@سطر|… ⇥ في المرفق لا في الأسانيد: معنى|… ⇥ في الأسانيد لا في المرفق: معنى|… ⇥ تحويلات: …`
ثمّ سطرًا لكلّ وزنٍ لازمٍ في معنًى بنصّ الكتاب: `لازم ⇥ لفظ الوزن ⇥ المعنى ⇥ ملف:سطر`. و`ملف:سطر` في الحقلين `ملف:أوّل–آخر` لنصٍّ في أكثر من سطر.
ويقابلها `tahaqquq/test_mizan.py` ١ب بحسابٍ في بايثون من جداول منسوخةٍ باليد من جداول Lean: مرآةٌ تكشف خللَ الطباعة، لا شاهدٌ مستقلّ.
-/

open Madlul.MizanSarfi Madlul.Shabaka

/-- اسمُ التحويل في `Shabaka`. -/
def uslubIsm : Uslub → String
  | .mujarrad => "المجرد" | .majhul => "المجهول" | .mutawaa => "المطاوعة" | .tadiya => "التعدية"
  | .musharaka => "المشاركة" | .talab => "الطلب"

def wasl (xs : List String) : String := if xs.isEmpty then "-" else "|".intercalate xs

def main : IO Unit := do
  for w in awzan do
    let k := (asanid.filter (·.wazn == w)).map fun r =>
      s!"{r.maana.ism}@{r.masdar}:{if r.satr == r.akhir then s!"{r.satr}" else s!"{r.satr}–{r.akhir}"}"
    let m := (asanidMilaf.filter (·.wazn == w)).map fun r => s!"{r.maana.ism}@{r.satr}"
    let lam := ((maaniMilaf w).filter fun x => !(maaniKitab w).contains x).map (·.ism)
    let zad := ((maaniKitab w).filter fun x => !(maaniMilaf w).contains x).map (·.ism)
    let u := (uslubWazn w).map uslubIsm
    IO.println s!"{w.lafz}\tكتاب: {wasl k}\tمرفق: {wasl m}\tفي المرفق لا في الأسانيد: {wasl lam}\tفي الأسانيد لا في المرفق: {wasl zad}\tتحويلات: {wasl u}"
  for (w, m, a, b, _) in lazimKitab do
    let mada := if a == b then s!"{a}" else s!"{a}–{b}"
    IO.println s!"لازم\t{w.lafz}\t{m.ism}\tsibawayhi.txt:{mada}"
