/-
  Jisr/MufradShawahid.lean — مولَّدٌ بـ `python3 -I scripts/bina_shawahid.py <مجلّد المودَعات> --lean` من «شواهد مبرهنات المفرد والأوزان»
  (shawahid_mufrad.tsv، b2b4ae97e9faee839967acabb8221171b82210d7e796ced13e003380ac991fd4). لا يُحرَّر يدويًّا.
  لكلّ مبرهنةٍ شاهدُها المنقول وقضيّتُها عليه يفحصها البناء. والشاهدُ مثالٌ لا برهان.
-/
import Jisr.AwzanJami

set_option autoImplicit false

namespace Jisr.MufradShawahid

open Jisr Jisr.TanahiMufrad Jisr.AwzanJami
open SLGE.Law (Fwaqf run)

/-- بصمةُ الجدول المودَع. -/
def basma : String := "b2b4ae97e9faee839967acabb8221171b82210d7e796ced13e003380ac991fd4"

/-- 1. `mem_kull` (مثال): quranic-corpus-morphology-0.4.txt 2:187:28:1: kataba. -/
example : [32, 72, 104] ∈ kull 3 := (mem_kull 3 _).2 (by decide)

/-- 2. `tul_le_sum` (مثال): quranic-corpus-morphology-0.4.txt 2:187:28:1: kataba. -/
example : ([32, 72, 104] : List Nat).length ≤ ([[32, 72, 104], [48, 60, 104]].map List.length).sum := tul_le_sum _ _ (by simp)

/-- 3. `tanahi_iff_hadd` (حدّ): sibawayhi.txt 18480: أكثر ما تبلغ بالزيادة سبعة أحرف وهي أقصى الغاية. -/
example : ∃ L : List (List Nat), ∀ l, (l.length ≤ 7 ∧ ∀ a ∈ l, a < 116) → l ∈ L := (tanahi_iff_hadd _ fun _ h => h.2).2 ⟨7, fun _ h => h.1⟩

/-- 4. `run_mukarrar` (مثال): quranic-corpus-morphology-0.4.txt 2:187:28:1: kataba. -/
example : run 1 (mukarrar [32, 72, 104] 5) = 1 := run_mukarrar _ (by decide) 5

/-- 5. `takrar_hudud` (مثال): quranic-corpus-morphology-0.4.txt 14:24:4:1: Daraba. -/
example : Hudud (mukarrar [48, 60, 104] 3) := takrar_hudud _ (by decide) (by decide) (by decide) 2

/-- 6. `mukarrar_tul` (مثال): quranic-corpus-morphology-0.4.txt 2:187:28:1: kataba. -/
example : (mukarrar [32, 72, 104] 4).length = 12 := mukarrar_tul _ 4

/-- 7. `kataba_takrar` (مثال): quranic-corpus-morphology-0.4.txt 2:187:28:1: kataba. -/
example : Hudud (mukarrar [32, 72, 104] 3) := kataba_takrar 2

/-- 8. `murakhkhas_ghayr_mutanahi` (حدّ): sibawayhi.txt 18480: أكثر ما تبلغ بالزيادة سبعة أحرف وهي أقصى الغاية. -/
example : ¬ ∀ l, TanahiMufrad.Murakhkhas l → l ∈ murakhkhasHatta 7 := fun h => murakhkhas_ghayr_mutanahi ⟨_, h⟩

/-- 9. `halat_97` (مثال): quranic-corpus-morphology-0.4.txt 2:282:17:1: kaAtibN. -/
example : run 0 [32, 11, 74, 105] < 97 := halat_97 _

/-- 10. `mem_murakhkhasHatta` (مثال): quranic-corpus-morphology-0.4.txt 2:282:17:1: kaAtibN. -/
example : [32, 11, 74, 105] ∈ murakhkhasHatta 7 := (mem_murakhkhasHatta 7 _).2 ⟨⟨by decide, by decide⟩, by decide⟩

/-- 11. `ala_run` (مثال): quranic-corpus-morphology-0.4.txt 2:187:28:1: kataba. -/
example : ala.run 0 [32, 72, 104] = run 0 [32, 72, 104] := ala_run _ 0

/-- 12. `adad_ala` (حدّ): sibawayhi.txt 18480: أكثر ما تبلغ بالزيادة سبعة أحرف وهي أقصى الغاية. -/
example : Jisr.Intrubiya.lenCount ala ((List.finRange 116).map fun a => Nabt.Law.toSlge a.val) 7 0 = Jisr.Intrubiya.lenCount (Nabt.Law.machine false) Nabt.Law.alphabet 7 0 := adad_ala 7 0 (by decide)

/-- 13. `tabdil_116` (مثال): quranic-corpus-morphology-0.4.txt 2:187:28:1: kataba. -/
example : 32 ∈ (List.finRange 116).map fun a => Nabt.Law.toSlge a.val := tabdil_116.mem_iff.2 (by simp)

/-- 14. `adad_tul` (حدّ): sibawayhi.txt 18480: أكثر ما تبلغ بالزيادة سبعة أحرف وهي أقصى الغاية. -/
example : ((Jisr.Intrubiya.exactWords (List.range 116) 7).filter fun l => Fwaqf (run 0 l)).length = Jisr.Intrubiya.lawCount false 7 := adad_tul 7

/-- 15. `adad_hatta` (حدّ): sibawayhi.txt 18480: أكثر ما تبلغ بالزيادة سبعة أحرف وهي أقصى الغاية. -/
example : (murakhkhasHatta 7).length = ((List.range 8).map (Jisr.Intrubiya.lawCount false)).sum := adad_hatta 7

/-- 16. `adad_sabaa` (حدّ): alfiyya.txt 1174: وإن يزد فيه فما سبعا عدا. -/
example : (murakhkhasHatta 7).length = 131601964847472 := adad_sabaa.2

/-- 17. `mem_judhur` (مثال): quranic-corpus-morphology-0.4.txt 2:187:28:1: kataba. -/
example : [8, 18, 26] ∈ judhur 3 := (mem_judhur 3 _).2 (by decide)

/-- 18. `mem_tawlid` (مثال): quranic-corpus-morphology-0.4.txt 14:24:4:1: Daraba. -/
example : [48, 60, 104] ∈ tawlid sawabiqShahid awzanShahid 3 lawahiqShahid := (mem_tawlid ..).2 ⟨[], by decide, [.asl 0 0, .asl 1 0, .asl 2 0], by decide, [12, 15, 26], (mem_judhur 3 _).2 (by decide), [], by decide, rfl⟩

/-- 19. `adad_tawlid` (مثال): quranic-corpus-morphology-0.4.txt 14:24:4:1: Daraba. -/
example : (tawlid [[]] [[.asl 0 0, .asl 1 0, .asl 2 0]] 3 [[]]).length = 24389 := (adad_tawlid ..).trans (by decide)

/-- 20. `kalima_majal` (مثال): quranic-corpus-morphology-0.4.txt 2:282:17:1: kaAtibN. -/
example : ∀ a ∈ kalima [] [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 1] [8, 18, 26] [], a < 116 := kalima_majal _ _ _ _ (by simp) (by simp) (by decide)

/-- 21. `aslMin_imla` (مثال): quranic-corpus-morphology-0.4.txt 2:282:17:1: kaAtibN. -/
example : aslMin 1 [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 1] [32, 11, 74, 105] = 18 := aslMin_imla [8, 18, 26] 1 [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 1] ⟨2, by decide⟩

/-- 22. `jidhrMin_imla` (مثال): quranic-corpus-morphology-0.4.txt 14:24:4:1: Daraba. -/
example : jidhrMin 3 [.asl 0 0, .asl 1 0, .asl 2 0] [48, 60, 104] = [12, 15, 26] := jidhrMin_imla 3 [.asl 0 0, .asl 1 0, .asl 2 0] (awzanShahid_tamm _ (by decide)) [12, 15, 26] rfl

/-- 23. `istirja_iff` (مثال): quranic-corpus-morphology-0.4.txt 14:24:4:1: Daraba. -/
example : ([], [.asl 0 0, .asl 1 0, .asl 2 0], [12, 15, 26], []) ∈ istirja sawabiqShahid awzanShahid 3 lawahiqShahid [48, 60, 104] := (istirja_iff _ _ 3 _ awzanShahid_tamm ..).2 ⟨by decide, by decide, (mem_judhur 3 _).2 (by decide), by decide, rfl⟩

/-- 24. `muwallad_iff` (مثال): quranic-corpus-morphology-0.4.txt 7:154:2:1: sakata. -/
example : [80, 32, 72] ∈ tawlid sawabiqShahid awzanShahid 3 lawahiqShahid := (muwallad_iff _ _ 3 _ awzanShahid_tamm _).2 (by decide +kernel)

/-- 25. `tatabbu` (مثال): quranic-corpus-morphology-0.4.txt 2:282:17:1: kaAtibN. -/
example : (nasab [] [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 1] []).map (qimaNasab [8, 18, 26]) = [32, 11, 74, 105] := tatabbu [] [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 1] [8, 18, 26] []

/-- 26. `khanat_adad` (مثال): quranic-corpus-morphology-0.4.txt 2:282:17:1: kaAtibN. -/
example : (khanat 3).length = 128 := khanat_adad 3

/-- 27. `mem_khanat` (مثال): quranic-corpus-morphology-0.4.txt 2:282:17:1: kaAtibN. -/
example : Khana.asl 2 1 ∈ khanat 3 := (mem_khanat 3 _).2 (by rintro i h ⟨⟩; decide)

/-- 28. `mem_anmat` (مثال): quranic-corpus-morphology-0.4.txt 2:282:17:1: kaAtibN. -/
example : [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 1] ∈ anmat 3 7 := (mem_anmat 3 7 _).2 ⟨by decide, by intro i h hm; simp at hm; omega⟩

/-- 29. `adad_anmat` (حدّ): sibawayhi.txt 18480: أكثر ما تبلغ بالزيادة سبعة أحرف وهي أقصى الغاية. -/
example : (anmat 3 7).length = 567382630219905 := (adad_anmat 3 7).trans (by decide +kernel)

/-- 30. `ghilaf` (مثال): quranic-corpus-morphology-0.4.txt 14:24:4:1: Daraba. -/
example : ∀ x ∈ tawlid [[]] [[.asl 0 0, .asl 1 0, .asl 2 0]] 3 [[]], x ∈ tawlid [[]] (anmat 3 7) 3 [[]] := ghilaf _ _ 3 7 _ (by intro w hw; simp at hw; subst hw; exact ⟨by decide, by intro i h hm; simp at hm; omega⟩)

/-- 31. `thabat_iff` (دعوى): sibawayhi.txt 19331: ولا نعلم أنه جاء شيء من الأسماء والوصف مزيدا وغير مزيد إلا وقد ذكرناه. -/
example : ¬ ∀ x, x ∈ [[48, 60, 104], [32, 11, 74, 105]] → x ∈ tawlid sawabiqShahid awzanShahid 3 lawahiqShahid := fun h => (thabat_iff sawabiqShahid awzanShahid 3 lawahiqShahid awzanShahid_tamm _).1 h ⟨[32, 11, 74, 105], by simp, by decide +kernel⟩

/-- 32. `lawasiq_muntahiya` (نقل): sibawayhi.txt 18541: وهي عشرة أحرف فالهمزة تزاد. -/
example : (lawasiq 2).length = 1641 := (lawasiq_muntahiya 2).2.trans (by decide)

/-- 33. `jami_mufrad` (مثال): quranic-corpus-morphology-0.4.txt 14:24:4:1: Daraba. -/
example : [48, 60, 104] ∈ mufradat sawabiqShahid awzanShahid 3 lawahiqShahid := ((jami_mufrad _ _ 3 _ awzanShahid_tamm (by decide) (by decide)).1 _).2 ⟨⟨by decide, by decide⟩, by decide +kernel⟩

/-- 34. `qisma` (مثال): quranic-corpus-morphology-0.4.txt 2:187:28:1: kataba. -/
example : Mustamal [[32, 72, 104]] [32, 72, 104] ∨ Muhmal [[32, 72, 104]] [32, 72, 104] := (qisma _ _ ⟨by decide, by decide⟩).2

/-- 35. `adad_ihmal` (حدّ): sibawayhi.txt 18480: أكثر ما تبلغ بالزيادة سبعة أحرف وهي أقصى الغاية. -/
example : ((murakhkhasHatta 7).filter fun x => decide (x ∈ [[32, 72, 104]])).length + ((murakhkhasHatta 7).filter fun x => !decide (x ∈ [[32, 72, 104]])).length = (murakhkhasHatta 7).length := adad_ihmal _ 7

/-- 36. `ihmal_yanqus` (مثال): quranic-corpus-morphology-0.4.txt 7:154:2:1: sakata. -/
example : Muhmal [[32, 72, 104]] [80, 32, 72] := ihmal_yanqus _ [[32, 72, 104], [48, 60, 104]] (by simp) _ ⟨⟨by decide, by decide⟩, by decide⟩

/-- 37. `muhmal_abadan` (مثال): quranic-corpus-morphology-0.4.txt 2:187:28:1: kataba. -/
example : ∃ x, Muhmal [[32, 72, 104], [48, 60, 104]] x := muhmal_abadan _

/-- 38. `ihmal_nisbi` (مثال): quranic-corpus-morphology-0.4.txt 7:154:2:1: sakata. -/
example : Mustamal [[80, 32, 72], [32, 72, 104]] [80, 32, 72] := ihmal_nisbi [[32, 72, 104]] _ ⟨⟨by decide, by decide⟩, by decide⟩

/-- 39. `ihmal_mutlaq_iff` (مثال): quranic-corpus-morphology-0.4.txt 7:154:2:1: sakata. -/
example : ¬ ∀ x, Muhmal [[32, 72, 104]] x → ¬ (x = [32, 72, 104] ∨ x = [80, 32, 72]) := fun h => h [80, 32, 72] ⟨⟨by decide, by decide⟩, by decide⟩ (Or.inr rfl)

/-- 40. `awzanShahid_tamm` (مثال): quranic-corpus-morphology-0.4.txt 2:187:28:1: kataba. -/
example : Tamm 3 [.asl 0 0, .asl 1 0, .asl 2 0] := awzanShahid_tamm _ (by decide)

/-- 41. `shahid_mufrad` (مثال): quranic-corpus-morphology-0.4.txt 2:187:28:1: kataba. -/
example : istirja sawabiqShahid awzanShahid 3 lawahiqShahid [32, 72, 104] = [([], [.asl 0 0, .asl 1 0, .asl 2 0], [8, 18, 26], [])] := shahid_mufrad.2.2.1

/-- 42. `shaklKull_mem` (مثال): quranic-corpus-morphology-0.4.txt 7:40:17:2: jamalu. -/
example : ∃ s ∈ jadwal, s.usul = 3 ∧ biakhir 3 s.wazn = [.asl 0 0, .asl 1 0, .asl 2 3] := shaklKull_mem 3 [[.asl 0 0, .asl 1 0, .asl 2 3]] [3] (by decide) _ (by simp)

/-- 43. `sulb_min_jadwal` (مثال): quranic-corpus-morphology-0.4.txt 2:282:60:2: rajulN. -/
example : ∃ s ∈ jadwal, s.usul = 3 ∧ biakhir 3 s.wazn = [.asl 0 0, .asl 1 1, .asl 2 3] := sulb_min_jadwal.2 3 (by decide) _ (by decide +kernel)

/-- 44. `tammB_iff` (مثال): quranic-corpus-morphology-0.4.txt 2:282:17:1: kaAtibN. -/
example : Tamm 3 [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 1] := (tammB_iff 3 _).1 (by decide)

/-- 45. `awzan_salima` (نقل): sibawayhi.txt 18480: أكثر ما تبلغ بالزيادة سبعة أحرف وهي أقصى الغاية. -/
example : salimB 3 [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 1] = true := awzan_salima 3 (by decide) _ (by decide +kernel)

/-- 46. `awzan_tamm` (مثال): quranic-corpus-morphology-0.4.txt 35:13:28:1: qiTomiyrK. -/
example : Tamm 4 [.asl 0 2, .asl 1 3, .asl 2 2, .zaid 11 3, .asl 3 2] := awzan_tamm (by decide) _ (by decide +kernel)

/-- 47. `awzan_fi_ghilaf` (مثال): quranic-corpus-morphology-0.4.txt 35:13:28:1: qiTomiyrK. -/
example : [.asl 0 2, .asl 1 3, .asl 2 2, .zaid 11 3, .asl 3 2] ∈ anmat 4 7 := awzan_fi_ghilaf (by decide) _ (by decide +kernel)

/-- 48. `lawahiq_majal` (مثال): qatr.txt 82: وجمع المذكر السالم كالزيدون فيرفع بالواو. -/
example : ∀ a ∈ [115, 56], a < 116 := lawahiq_majal _ (by decide +kernel)

/-- 49. `adad_awzan` (مثال): quranic-corpus-morphology-0.4.txt 7:40:17:2: jamalu. -/
example : jadwal.length = 682 := adad_awzan.1

/-- 50. `adad_mushtaqqat` (مثال): quranic-corpus-morphology-0.4.txt 35:13:28:1: qiTomiyrK. -/
example : [3, 4, 5].map (fun k => (tawlid [[]] (awzan k) k lawahiqKhalaya).length) = [3695811504, 22655624992, 56856905028] := adad_mushtaqqat

/-- 51. `istirja_awzan` (مثال): quranic-corpus-morphology-0.4.txt 35:13:28:1: qiTomiyrK. -/
example : ([], [.asl 0 2, .asl 1 3, .asl 2 2, .zaid 11 3, .asl 3 2], [7, 16, 27, 15], []) ∈ istirja [[]] (awzan 4) 4 lawahiqKhalaya [30, 67, 110, 47, 62] := (istirja_awzan (by decide) ..).2 ⟨by decide +kernel, (mem_judhur 4 _).2 (by decide), by simp [lawahiqKhalaya], rfl⟩

/-- 52. `jami_awzan` (مثال): quranic-corpus-morphology-0.4.txt 35:13:28:1: qiTomiyrK. -/
example : [30, 67, 110, 47, 62] ∈ mufradat [[]] (awzan 4) 4 lawahiqKhalaya := (jami_awzan (by decide) _).2 ⟨⟨by decide, by decide⟩, List.ne_nil_of_mem ((istirja_awzan (by decide) _ [7, 16, 27, 15] [] [.asl 0 2, .asl 1 3, .asl 2 2, .zaid 11 3, .asl 3 2]).2 ⟨by decide +kernel, (mem_judhur 4 _).2 (by decide), by simp [lawahiqKhalaya], rfl⟩)⟩

/-- 53. `tuwafiq_imla` (مثال): quranic-corpus-morphology-0.4.txt 2:282:17:1: kaAtibN. -/
example : tuwafiq [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 1] [32, 11, 74, 105] = true := tuwafiq_imla [8, 18, 26] [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 1]

/-- 54. `wahid_awzan` (مثال): quranic-corpus-morphology-0.4.txt 2:282:60:2: rajulN. -/
example : wahidB 3 sulb3_0 sulb3_1 = true := wahid_awzan 3 (by decide) _ (by simp [qita, sulbQ3]) _ (by simp [qita, sulbQ3])

/-- 55. `ashkal_tamm` (مثال): quranic-corpus-morphology-0.4.txt 7:40:17:2: jamalu. -/
example : tammB 3 [.asl 0 0, .asl 1 0, .asl 2 3] = true := ashkal_tamm 3 (by decide) _ (by decide +kernel)

/-- 56. `hadhf_yusqit` (مثال): quranic-corpus-morphology-0.4.txt 14:24:4:1: Daraba. -/
example : [48, 60, 107] ∉ tawlid [[]] ((ashkal 3).filter fun w' => decide (w' ≠ [.asl 0 0, .asl 1 0, .asl 2 3])) 3 [[]] := (hadhf_yusqit (by decide) [.asl 0 0, .asl 1 0, .asl 2 3] (by decide +kernel)).2

/-- 57. `kifaya_iff` (مثال): quranic-corpus-morphology-0.4.txt 35:13:28:1: qiTomiyrK. -/
example : ∀ x, x = [30, 67, 110, 47, 62] → x ∈ tawlid [[]] (awzan 4) 4 lawahiqKhalaya := (kifaya_iff (by decide) _).2 (by rintro ⟨_, rfl, h⟩; exact List.ne_nil_of_mem ((istirja_awzan (by decide) _ [7, 16, 27, 15] [] [.asl 0 2, .asl 1 3, .asl 2 2, .zaid 11 3, .asl 3 2]).2 ⟨by decide +kernel, (mem_judhur 4 _).2 (by decide), by simp [lawahiqKhalaya], rfl⟩) h)

/-- 58. `mutadarrija` (مثال): quranic-corpus-morphology-0.4.txt 2:282:17:1: kaAtibN. -/
example : _root_.Qaida.Mutadarrija (qaidaOf [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 1] [8, 18, 26] []) rutba := mutadarrija _ _ _

/-- 59. `murakhkhas_iff` (مثال): quranic-corpus-morphology-0.4.txt 2:282:17:1: kaAtibN. -/
example : _root_.Qaida.Murakhkhas (qaidaOf [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 1] [8, 18, 26] []) (Asl 3) (.mufrad [32, 11, 74, 105]) := (murakhkhas_iff 3 [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 1] [8, 18, 26] []).2 ⟨by decide +kernel, (mem_judhur 3 _).2 (by decide), by simp [lawahiqKhalaya], by decide, by decide⟩

/-- 60. `murakhkhas_mufrad_iff` (مثال): quranic-corpus-morphology-0.4.txt 2:282:17:1: kaAtibN. -/
example : [32, 11, 74, 105] ∈ mufradat [[]] (awzan 3) 3 lawahiqKhalaya := (murakhkhas_mufrad_iff 3 _).2 ⟨[.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 1], [8, 18, 26], [], rfl, (murakhkhas_iff 3 [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 1] [8, 18, 26] []).2 ⟨by decide +kernel, (mem_judhur 3 _).2 (by decide), by simp [lawahiqKhalaya], by decide, by decide⟩⟩

/-- 61. `mujarrad_ashara` (نقل): sibawayhi.txt 18640: ليس في الأسماء والصفات فعل ولا يكون إلا في الفعل وليس في الكلام فعل. -/
example : [Khana.asl 0 2, .asl 1 1, .asl 2 1] ∉ (jadwalQ.flatMap fun q => q.filter (·.bab == 0)).map (·.wazn) := fun h => (mujarrad_ashara 2 (by decide) 1 (by decide)).1 h (Or.inl ⟨rfl, rfl⟩)

/-- 62. `kull_murakhkhas` (مثال): quranic-corpus-morphology-0.4.txt 14:24:4:1: Daraba. -/
example : Fwaqf (run 0 [48, 60, 104]) = true := kull_murakhkhas ⟨459, 20, 3, 3, [.asl 0 0, .asl 1 0, .asl 2 0]⟩ (List.mem_flatten.2 ⟨qita7, by simp [jadwalQ], by decide⟩)

/-- 63. `shahid_katiban` (مثال): qatr.txt 82: والمثنى كالزيدان فيرفع بالألف. -/
example : ([], [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 0], [8, 18, 26], [11, 58]) ∈ istirja [[]] (awzan 3) 3 lawahiqKhalaya [32, 11, 74, 104, 11, 58] := shahid_katiban.1

end Jisr.MufradShawahid
