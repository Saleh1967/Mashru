import Awzan.AwzanTarkib
open AwzanTarkib A116.Awamil

/-! جدولٌ مولَّدٌ من تعريفات Lean لتطابقه المرآة (`tarkib.py`): نواتجُ المئة، والصور، والأنماطُ الأساسيّة، والأعداد. -/

#eval (rows.map natija).map fun (n, i, a, b, t) => s!"NATIJA\t{n}\t{repr i}\t{repr a}\t{repr b}\t{repr t}"
#eval suratIsmiyya.map fun p => s!"ISMI\t{repr p}"
#eval suratMizaj.map fun p => s!"MIZAJ\t{repr p}"
#eval suratShibh.map fun p => s!"SHIBH\t{repr p}"
#eval asas.map fun j => s!"ASAS\t{repr j}\t{repr (nasaq j)}\t{waznJ j}"
#eval (List.range 5).map fun d => s!"ADAD\t{d}\t{(anmat d).length}\t{((anmat d).map waznJ).sum}"
