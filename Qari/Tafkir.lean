import Aql.TafkirMuharrik

/-!
# أداةُ التفكير (`tafkir`)

تطبع لقطاتِ عرض «محرّك المصفوفات المعرفيّة» (`Aql/TafkirMuharrik.lean`، `shahidLaqatat`) سطرًا سطرًا، ثمّ سطرَ الأسرار:
- `لقطة next حال مفهوم|- فعل درجة|- سبب` — «المفهوم التالي» (`altali`)، والسببُ فجواتٌ مفصولةٌ بـ«|».
- `لقطة concept|rule|vector|case معرّف حال فجوات`.
- `لقطة eval قاعدة حال فجوات موانع شروط_ناقصة نتيجة|-` — تقويمُ القاعدة على وقائع الحالة (`taqyim`).
- `checks passed|failed` — أسرارُ العرض العشرة (`asrar`).
ويقابلها `tahaqquq/test_tafkir.py` بمخرج الملفّ المرفوع نفسِه (`--demo`) محوَّلًا إلى هذه الصيغة.
-/

open Aql.TafkirMuharrik

def main : IO Unit := do
  for l in makhraj do
    IO.println l
  IO.println ("checks\t" ++ if asrar then "passed" else "failed")
