import Nizam.MasaratNass

/-!
# الأداة `masarat`: ما تودِعه المساراتُ الثلاثة، من ملفّ جمل

`masarat <ملفّ>`: جملةٌ مشكولةٌ في كلّ سطر؛ ولكلٍّ سطرٌ بحقوله مفصولةً بجدولة: حالُ الأولى، حالُ الثانية (أو «-»)، الحافّة،
الفجوة، المرسى — بألفاظ المواصفة (`tahaqquq/dawabit/masarat/wasf.md`) بلا شكل. والحسابُ `Nizam.MasaratNass.masarat` بعينه.
-/

open Nizam.MasaratNass

def kitabatHal : Hal → String
  | .muthbat => "مودعة مثبت" | .manfi => "مودعة منفي" | .muallaqa => "معلقة" | .qayd => "قيد" | .laHukm => "لا_حكم"

def kitabatHaffa : Haffa → String
  | .taliq => "تعليق" | .sababiyyaMadiya => "سببية_ماضية" | .imtinaLiwujud => "امتناع_لوجود" | .jam => "جمع" | .tartibTaqib => "ترتيب_تعقيب"
  | .tartibTarakhi => "ترتيب_تراخ" | .sila => "صلة" | .laHaffa => "لا_حافة" | .laHukm => "لا_حكم"

def kitabatFajwa : Fajwa → String
  | .laFajwa => "لا_فجوة" | .jawabGhaib => "جواب_غائب" | .marjiGhaib => "مرجع_غائب" | .aidGhayrZahir => "عائد_غير_ظاهر" | .laHukm => "لا_حكم"

def kitabatMarsa : Marsa → String
  | .laMarsa => "لا_مرسى" | .muhtamal => "محتمل" | .muayyan k => s!"معين:{k}" | .laHukm => "لا_حكم"

def kitabatNatija (n : Natija) : String :=
  "\t".intercalate [kitabatHal n.j1, (n.j2.map kitabatHal).getD "-", kitabatHaffa n.haffa, kitabatFajwa n.fajwa, kitabatMarsa n.marsa]

def main (args : List String) : IO UInt32 := do
  match args with
  | [path] =>
    let nass ← IO.FS.readFile path
    for s in nass.splitOn "\n" do
      if !s.isEmpty then IO.println s!"{s}\t{kitabatNatija (masarat s.toList)}"
    return 0
  | _ =>
    IO.eprintln "الاستعمال: masarat <ملفّ>"
    return 2
