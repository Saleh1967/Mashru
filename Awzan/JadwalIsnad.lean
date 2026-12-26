import Awzan.AwzanIsnad
open AwzanIsnad

/-! جدولٌ مولَّد من Lean لتطابقه مرآةُ `isnad.py`: حكمُ كلّ شجرةٍ من العمق 1، ومن الإسناد إلى شجرةٍ من العمق 1. -/

def awraqL : List Shajara := [zayd, qaim, yawm, qital, jalasa, amam, masjid]
def nisabL : List Nisba := [.isnad, .taqyid .zarf, .taqyid .naat, .taqyid .hal, .idafa, .atf .wa, .atf .fa]
def flagsL : List (Bool × Bool) := [(false, false), (false, true), (true, false), (true, true)]
def umq1 : List Shajara :=
  nisabL.flatMap fun n => awraqL.flatMap fun a => awraqL.flatMap fun b => flagsL.map fun p => .damm n a b p.1 p.2
def umq2 : List Shajara := awraqL.flatMap fun a => umq1.flatMap fun t => [true, false].map fun r => .damm .isnad a t r false

def ramz : Hukm → String
  | .haqiqa => "H"
  | .majaz a => "M:" ++ a
  | .laHukm t s => "L:" ++ (match t with
      | .lafz => "lafz" | .tasawwur => "tasawwur" | .ibtida => "ibtida" | .rabt => "rabt" | .malumat => "malumat") ++ ":" ++ s

def jadwal_isnad : IO Unit := do
  for t in umq1 ++ umq2 do
    IO.println (ramz (hukm [] t))
  for t in umq1 do
    IO.println ("Q " ++ toString (qabl 0 t))
