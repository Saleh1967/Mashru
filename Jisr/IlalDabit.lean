import Jisr.IlalDawabit
import Jisr.IlalShawahid

/-!
# مقارنةُ «من الأصل إلى الصورة» بحالات ضابطه المجمَّد

لكلّ حالةٍ حقلٌ واحدٌ مسؤول: قائمةُ الصور. **صواب** إن كانت الصورُ المُخرَجة هي المتوقَّعة بعينها؛ و**نقص** إن كانت بعضَها؛ و**زيادة** إن كانت فيها المتوقَّعةُ كلُّها
وغيرُها؛ و**تجاوز** إن كان المتوقَّعُ «لا حكم»؛ وما سواها **خطأ**. والمحرّكُ لا يقول «لا حكم» أبدًا (`tahwil_ghayr_khali`).
-/

namespace Jisr.IlalIdgham.Dabit

inductive Natija | sawab | naqs | ziyada | tajawuz | khata
deriving DecidableEq, Repr

def mukhraj (h : Hala) : List (List Nat) := (suwar h.fil h.wazn h.jidhr h.lahiqa).map (·.1)

def qarin (m l : List (List Nat)) : Natija :=
  if l.isEmpty then .tajawuz
  else if sawa m l then .sawab
  else if m.all (l.contains ·) then .naqs
  else if l.all (m.contains ·) then .ziyada
  else .khata

def natayij : List (String × Fia × Nat × Natija) := halat.map fun h => (h.id, h.fia, h.qaida, qarin (mukhraj h) h.suwar)

def anwa : List Natija := [.sawab, .naqs, .ziyada, .tajawuz, .khata]
def ihsa (l : List (String × Fia × Nat × Natija)) : List Nat := anwa.map fun n => (l.filter (·.2.2.2 == n)).length
def akhta : List (String × Natija) := (natayij.filter (·.2.2.2 != .sawab)).map fun x => (x.1, x.2.2.2)

/-- **المقارنةُ لا تعدّ صوابًا إلّا التساوي:** ما قيل فيه «صواب» فكلُّ مُخرَجٍ متوقَّعٌ وكلُّ متوقَّعٍ مُخرَج. -/
theorem qarin_sawab (m l : List (List Nat)) (h : qarin m l = .sawab) : (∀ x ∈ m, x ∈ l) ∧ ∀ x ∈ l, x ∈ m := by
  unfold qarin at h
  split at h
  · cases h
  · split at h
    · next hs => simpa [sawa, List.all_eq_true] using hs
    · split at h
      · cases h
      · split at h <;> cases h

end Jisr.IlalIdgham.Dabit
