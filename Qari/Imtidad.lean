import Jisr.IkhtibarMabni

/-!
# الأداة `imtidad`: سلّمُ الامتدادات وحدودُ أصول الأفعال وحدودُ أصناف الأدوات، محسوبةً

`imtidad` (بلا وسائط): تطبع ثلاثةَ أنواعٍ من الأسطر (حقولُها مفصولةٌ بجدولة):

* `سلّم<TAB>الترتيب<TAB>الامتداد<TAB>الرتبة<TAB>اللوازم` — لكلّ امتدادٍ في `Jisr.SullamImtidad.allSp` بترتيبه: اسمُه (اسمُ المُنشئ في Lean)، و`rk`، و`needs`
  (البدائلُ مفصولةٌ بـ«|»، ولوازمُ البديل بـ«,»، و«-» للبديل الفارغ).
* `أصول<TAB>العدد<TAB>أفعال<TAB>غيرها` — لكلّ عددٍ من 0 إلى 7: صفوفُ `Jisr.AwzanJami.jadwal` أصولُها ذاك العددُ، في أبواب الأفعال (20 فما فوق) وفي غيرها.
* `صنف<TAB>الرقم<TAB>الاسم<TAB>الأقصى<TAB>الصفوف<TAB>فوق4` — لكلّ صنفٍ من أصناف `Jisr.Adawat.asnaf`: أطولُ صفٍّ بالخلايا (`Jisr.IkhtibarMabni.aqsa`)،
  وعددُ صفوفه، وعددُ ما فوق أربعِ خلايا منها.

الحسابُ بالدوالّ التي تتناولها مبرهناتُ الوحدتين نفسُها (`needs` و`rk` و`allSp` و`aqsa` و`AwzanJami.jadwal` و`Adawat.jadwal`) لا بحسابٍ آخر؛ وما تثبته المبرهناتُ
على الشاهد (`needs_rank`، `topo_ready`، `fil_usul_arba`، `hadd_sinf`، `fawq_arba`) يُقرأ هنا مطبوعًا. **حدُّه:** يطبع هذه الجداولَ ولا يحكم على لفظٍ؛ وأسماءُ الامتدادات
هي أسماءُ مُنشئات Lean لا تسميةً عربيّة جديدة.
-/

open Jisr Jisr.SullamImtidad Jisr.IkhtibarMabni

/-- اسمُ الامتداد: اسمُ مُنشئه في Lean. -/
def ismSp : Sp → String
  | .lafz => "lafz" | .harfJidhr => "harfJidhr" | .harfZaid => "harfZaid" | .harfNahwi => "harfNahwi"
  | .ism => "ism" | .fil => "fil" | .adat => "adat"
  | .ismMurab => "ismMurab" | .ismMabni => "ismMabni" | .filMabni => "filMabni" | .filMurab => "filMurab"
  | .ismJamid => "ismJamid" | .masdarMujarrad => "masdarMujarrad" | .masdarMazid => "masdarMazid" | .mushtaqIsmi => "mushtaqIsmi"
  | .tarkib => "tarkib" | .masdarMuawwal => "masdarMuawwal"

/-- لوازمُ الامتداد: بدائلُ مفصولةٌ بـ«|»، ولوازمُ كلّ بديلٍ مفصولةٌ بـ«,»، والفارغُ «-». -/
def kitabatNeeds (s : Sp) : String :=
  "|".intercalate ((needs s).map fun alt => if alt.isEmpty then "-" else ",".intercalate (alt.map ismSp))

def asatirSullam : List String :=
  allSp.zipIdx.map fun (s, i) => "\t".intercalate ["سلّم", toString i, ismSp s, toString (rk s), kitabatNeeds s]

def asatirUsul : List String :=
  (List.range 8).map fun k => "\t".intercalate ["أصول", toString k,
    toString (AwzanJami.jadwal.filter fun s => 20 ≤ s.bab && s.usul == k).length,
    toString (AwzanJami.jadwal.filter fun s => s.bab < 20 && s.usul == k).length]

def asatirAsnaf : List String :=
  Adawat.asnaf.zipIdx.map fun (n, s) => "\t".intercalate ["صنف", toString s, n, toString (aqsa s),
    toString (Adawat.jadwal.filter (·.sinf == s)).length,
    toString (Adawat.jadwal.filter fun a => a.sinf == s && 4 < a.khalaya.length).length]

def main (args : List String) : IO UInt32 := do
  match args with
  | [] =>
    for l in asatirSullam ++ asatirUsul ++ asatirAsnaf do IO.println l
    return 0
  | _ =>
    IO.eprintln "الاستعمال: imtidad (بلا وسائط)"
    return 2
