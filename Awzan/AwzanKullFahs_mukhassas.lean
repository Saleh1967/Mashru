import Awzan.AwzanKull
open AwzanKull

/-- برنامجُ الفحص (v19): يقرأ كلماتِ الملفّ `p` خاناتٍ ويطبع بدائلها وردَّها. كان يُشغَّل بـ`#eval` عند البناء على ملفٍّ في جلسة البناء. -/
def fahs_mukhassas (p : System.FilePath) : IO Unit := do
  let ls ← IO.FS.lines p
  for l in ls do
    let w := (l.splitOn " ").filterMap String.toNat?
    IO.println s!"{(repr (alts w)).pretty 1000000}"
    IO.println s!"{(repr (radd w)).pretty 1000000}"

