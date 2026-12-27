import Jisr.AwzanJadwal
import Aql.Qaida

/-!
# برهانُ الأوزان على «الجدول الجامع للأوزان — القطعة الأولى»

**الطلب.** قولُ المالك في الجلسة 2026-12-28 (00:07 بتوقيت عمّان): «ابحث عن شواهد لكل مبرهنة واودع الشاهد واختمه بتفويض من انا المالك واضع
امضائي وموافقتي على اعتماد البنية وبنية النية ايضا اوجد برهان الاوزان واودع جدولا جامعا للاوزان حتى لو بنيته بناء ان لم تجده او وجدته ناقص
أكمله واودع واختم بتفويض مني». وفي مرفقه: «اعد تنظيم مبرهنات lean وفق الترخيص الجبري المتدرج  واكمل البرهان».

**ما يُبرهَن على الجدول** (`Jisr/AwzanJadwal.lean`، مولَّدٌ من المودَع بأسطر الكتاب والألفيّة والقطر):
- §١ كلُّ وزنٍ تامٌّ على أصوله، زوائدُه من حروف الزيادة العشرة، ولا يجاوز سبعَ خلايا (`awzan_salima`)؛ فهو في غلاف `TanahiMufrad.anmat`.
- §٢ العددُ والتوليدُ والاسترجاع: `adad_awzan`، `adad_mushtaqqat`، `istirja_awzan`، و`jami_awzan` (المفردُ المرخَّص ⟺ قانونُ الدالّ وله اشتقاق).
- §٣ **لا شكلَ فيه يغني عنه سائرُ الأشكال على أصولٍ بعددها بلا لاحقة:** لكلّ شكلٍ لفظٌ لا يولّده غيرُه (`hadhf_yusqit`). والقيودُ الثلاثة من الدعوى:
  الأشكالُ متمايزةٌ لا الصفوف (صفّان على شكلٍ واحدٍ في بابين)، وعددُ الأصول واحد، وبلا لاحقة؛ وباللاحقة قد يولّد شكلٌ لفظَ شكلٍ آخر («فَعْلَان»
  من فَعْل و«ان»)، وقد يغطّي الرباعيُّ ثلاثيًّا بزيادته («أَفْعَل» على فَعْلَل).
- §٤ **كفايتُه قضيّةٌ على الشواهد** (`kifaya_iff`): يُسقطها لفظٌ مشهودٌ واحد. ولا يثبتها Lean، بل تُقاس (`hawkama/قياس_الأوزان.md`).
- §٥ **الترخيصُ المتدرّج:** الصفُّ والجذرُ واللاحقةُ وقانونُ الدالّ أصولٌ في الرتبة صفر، واللفظُ واحد، والمفردُ المرخَّص اثنان، على `Aql/Qaida.lean`؛
  واللفظُ مفردٌ في §٢ ⟺ لاشتقاقٍ له قاعدةٌ ترخّصه (`murakhkhas_mufrad_iff`)؛ والقاعدةُ قانونان لكلّ اشتقاق، لا قاعدةٌ واحدة للجدول كلِّه.
- §٦ أبنيةُ الاسم الثلاثيّ المجرّد عشرةٌ من اثنتي عشرة صورةً ممكنة، والساقطتان فِعُل وفُعِل (`mujarrad_ashara`): قولُ سيبويه (الكتاب
  س18640–18641)، والألفيّةُ تخالفه في فُعِل («وفعل أهمل والعكس يقل»، س1176) فلها بابٌ وحدها.

**حدُّه.** الجدولُ مبنيٌّ بأسطر المصادر، وتشكيلُه قراءةُ البنّاء. وفيه أوزانٌ مدغمةٌ وآخرُها ألفٌ كما كُتبت (اِفْعَلَّ، فَعْلَى)، ولا يُطبَّق على المولَّد
إعلالٌ ولا إدغامٌ ولا إبدال: فالمعتلُّ والمضعَّفُ يُسترجعان حيث وافقا السالم، وقد يُسترجع اللفظُ على جذرٍ غير جذره («قَالَ» على فَعْل بأصلٍ هو الألف).
ولا جردَ فيه للمبنيّات والأدوات، ولا يُدّعى أنّه استوعب كلَّ وزنٍ في المصادر الثلاثة. ولا قولَ هنا في لغةٍ خارج المودَع.
-/

namespace Jisr.AwzanJami

set_option autoImplicit false

open Jisr.TanahiMufrad
open SLGE.Law (Fwaqf run)

/-! ## ١. الأوزانُ من الجدول -/

def bihal (h : Fin 4) : Khana → Khana
  | .asl i _ => .asl i h
  | .zaid c _ => .zaid c h

/-- الوزنُ بآخرٍ حالتُه `h`. -/
def biakhir (h : Fin 4) (w : List Khana) : List Khana :=
  match w.getLast? with
  | none => w
  | some x => w.dropLast ++ [bihal h x]

/-- وجوهُ الآخر الأربعة: آخرُ الوزن محلُّ الإعراب والبناء وحركةِ ما قبل اللاحقة. -/
def wujuh (w : List Khana) : List (List Khana) := (List.finRange 4).map fun h => biakhir h w

/-- قطعُ الأشكال على `k` أصول (المولَّدة من الجدول؛ `sulb_min_jadwal`). -/
def qita : Nat → List (List (List Khana))
  | 3 => sulbQ3
  | 4 => sulbQ4
  | 5 => sulbQ5
  | _ => []

/-- أشكالُ الأوزان على `k` أصول: كلُّ شكلٍ مرّةً، بآخرٍ مرسَل. -/
def ashkal (k : Nat) : List (List Khana) := (qita k).flatten

/-- أوزانُ `k` أصولٍ بوجوه أواخرها. -/
def awzan (k : Nat) : List (List Khana) := (ashkal k).flatMap wujuh

def awwal : Nat → List Nat
  | 3 => awwal3
  | 4 => awwal4
  | 5 => awwal5
  | _ => []

/-- شكلُ الصفّ في موضعه المكتوب من القطع. -/
def saffB (s : Saff) : Bool :=
  match (qita s.usul)[s.shakl / 50]? with
  | some q => q[s.shakl % 50]? == some (biakhir 3 s.wazn)
  | none => false

private theorem saff_qita : ∀ q ∈ jadwalQ, ∀ s ∈ q, saffB s = true := by decide +kernel

/-- للشكل `w` صفٌّ في الجدول في الموضع `i`. -/
def shaklB (k : Nat) (w : List Khana) (i : Nat) : Bool :=
  match jadwalQ[i / 60]? with
  | some q => match q[i % 60]? with
    | some s => s.usul == k && biakhir 3 s.wazn == w
    | none => false
  | none => false

/-- كلُّ شكلٍ مع موضع صفّه، بالترتيب. -/
def shaklKull (k : Nat) : List (List Khana) → List Nat → Bool
  | [], [] => true
  | w :: l, i :: m => shaklB k w i && shaklKull k l m
  | _, _ => false

private theorem shakl_qita : ∀ k ∈ [3, 4, 5], shaklKull k (ashkal k) (awwal k) = true := by decide +kernel

theorem shaklKull_mem (k : Nat) : ∀ (l : List (List Khana)) (m : List Nat), shaklKull k l m = true →
    ∀ w ∈ l, ∃ s ∈ jadwal, s.usul = k ∧ biakhir 3 s.wazn = w
  | [], _, _, w, hw => by cases hw
  | v :: l, [], h, _, _ => by simp [shaklKull] at h
  | v :: l, i :: m, h, w, hw => by
    simp only [shaklKull, Bool.and_eq_true] at h
    rcases List.mem_cons.1 hw with rfl | hw
    · have h1 := h.1
      unfold shaklB at h1
      split at h1
      · next q hq =>
        split at h1
        · next s hs =>
          simp only [Bool.and_eq_true, beq_iff_eq] at h1
          exact ⟨s, List.mem_flatten.2 ⟨q, List.mem_of_getElem? hq, List.mem_of_getElem? hs⟩, h1⟩
        · cases h1
      · cases h1
    · exact shaklKull_mem k l m h.2 w hw

/-- **الأشكالُ من الجدول وإليه:** شكلُ كلّ صفٍّ في الأشكال، ولكلّ شكلٍ صفٌّ في الجدول. -/
theorem sulb_min_jadwal :
    (∀ s ∈ jadwal, biakhir 3 s.wazn ∈ ashkal s.usul) ∧
      ∀ k ∈ [3, 4, 5], ∀ w ∈ ashkal k, ∃ s ∈ jadwal, s.usul = k ∧ biakhir 3 s.wazn = w := by
  refine ⟨fun s hs => ?_, fun k hk w hw => shaklKull_mem k _ _ (shakl_qita k hk) w hw⟩
  obtain ⟨q, hq, hs⟩ := List.mem_flatten.1 hs
  have h := saff_qita q hq s hs
  unfold saffB at h
  split at h
  · next q' hq' =>
    exact List.mem_flatten.2 ⟨q', List.mem_of_getElem? hq', List.mem_of_getElem? (beq_iff_eq.1 h)⟩
  · cases h

/-- خلايا اللواحق بوجوه أواخرها، ومعها «لا لاحقة». -/
def lawahiqKhalaya : List (List Nat) := [] :: ((lawahiq.flatMap fun p => wujuh p.2).map fun w => w.map (imla [])).eraseDups

def tammB (k : Nat) (w : List Khana) : Bool :=
  (List.range k).all fun i => (List.finRange 4).any fun h => decide (Khana.asl i h ∈ w)

theorem tammB_iff (k : Nat) (w : List Khana) : tammB k w = true ↔ Tamm k w := by
  simp [tammB, Tamm]

/-- سلامةُ الوزن: تامٌّ، وكلُّ أصلٍ فيه من الـ`k`، وكلُّ زائدٍ من حروف الزيادة العشرة، وطولُه لا يجاوز سبعًا. -/
def salimB (k : Nat) (w : List Khana) : Bool :=
  tammB k w && decide (w.length ≤ 7) &&
    w.all fun x => match x with
      | .asl i _ => decide (i < k)
      | .zaid c _ => zawaid.contains c.val

private theorem salima_qita : ∀ k ∈ [3, 4, 5], ∀ q ∈ qita k, ∀ w ∈ q, ∀ v ∈ wujuh w, salimB k v = true := by decide +kernel

/-- **على الجدول كلِّه** (بالاستنفاد): كلُّ وزنٍ بكلّ وجهٍ سالم. -/
theorem awzan_salima : ∀ k ∈ [3, 4, 5], ∀ w ∈ awzan k, salimB k w = true := by
  intro k hk w hw
  simp only [awzan, ashkal, List.mem_flatMap, List.mem_flatten] at hw
  obtain ⟨v, ⟨q, hq, hv⟩, hw⟩ := hw
  exact salima_qita k hk q hq v hv w hw

theorem awzan_tamm {k : Nat} (hk : k ∈ [3, 4, 5]) : ∀ w ∈ awzan k, Tamm k w := fun w hw => by
  have := awzan_salima k hk w hw
  simp only [salimB, Bool.and_eq_true] at this
  exact (tammB_iff k w).1 this.1.1

/-- فالجدولُ في غلاف السبعة المبرهَن منتهيًا: لا يخرج منه وزن. -/
theorem awzan_fi_ghilaf {k : Nat} (hk : k ∈ [3, 4, 5]) : ∀ w ∈ awzan k, w ∈ anmat k 7 := fun w hw => by
  have h := awzan_salima k hk w hw
  simp only [salimB, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at h
  refine (mem_anmat k 7 w).2 ⟨h.1.2, fun i hh hi => ?_⟩
  simpa using h.2 _ hi

theorem lawahiq_majal : ∀ t ∈ lawahiqKhalaya, ∀ a ∈ t, a < 116 := by decide +kernel

/-! ## ٢. العددُ والتوليدُ والاسترجاع -/

/-- الصفوف، والأشكالُ لكلّ عددٍ من الأصول، ووجوهُها، واللواحقُ بوجوهها. -/
theorem adad_awzan :
    jadwal.length = 682 ∧ lawahiq.length = 20 ∧ [3, 4, 5].map (fun k => (ashkal k).length) = [492, 104, 9] ∧
      [3, 4, 5].map (fun k => (awzan k).length) = [1968, 416, 36] ∧ lawahiqKhalaya.length = 77 := by
  decide +kernel

/-- **عددُ الاشتقاقات منتهٍ محسوب** على الجذور كلِّها، مستعملِها ومهملِها. -/
theorem adad_mushtaqqat :
    [3, 4, 5].map (fun k => (tawlid [[]] (awzan k) k lawahiqKhalaya).length) = [3695811504, 22655624992, 56856905028] := by
  simp only [List.map_cons, List.map_nil, adad_tawlid]
  decide +kernel

/-- **الاسترجاعُ على الجدول سليمٌ وتامّ.** -/
theorem istirja_awzan {k : Nat} (hk : k ∈ [3, 4, 5]) (x r t : List Nat) (w : List Khana) :
    ([], w, r, t) ∈ istirja [[]] (awzan k) k lawahiqKhalaya x ↔
      w ∈ awzan k ∧ r ∈ judhur k ∧ t ∈ lawahiqKhalaya ∧ kalima [] w r t = x := by
  rw [istirja_iff _ _ _ _ (awzan_tamm hk)]; simp

/-- **الجامعُ على الجدول:** المفردُ المرخَّص ما قبله قانونُ الدالّ وله اشتقاقٌ من الجدول، لا غير. -/
theorem jami_awzan {k : Nat} (hk : k ∈ [3, 4, 5]) (x : List Nat) :
    x ∈ mufradat [[]] (awzan k) k lawahiqKhalaya ↔
      Jisr.TanahiMufrad.Murakhkhas x ∧ istirja [[]] (awzan k) k lawahiqKhalaya x ≠ [] :=
  (jami_mufrad _ _ _ _ (awzan_tamm hk) (by simp) lawahiq_majal).1 x

/-! ## ٣. لا شكلَ يغني عنه غيرُه -/

/-- جذرٌ شاهدٌ لكلّ عددٍ من الأصول، حروفُه متمايزةٌ ليس منها حرفُ زيادة: ض ر ب، د ح ر ج، ق ر ط ع ب. -/
def jidhrShahid : Nat → List Nat
  | 3 => [12, 15, 26]
  | 4 => [17, 4, 15, 9]
  | _ => [7, 15, 16, 3, 26]

/-- الخلايا توافق الوزنَ في الزوائد وفي حالات الأصول (شرطٌ لازمٌ للاشتقاق). -/
def tuwafiq : List Khana → List Nat → Bool
  | [], [] => true
  | .asl _ h :: w, a :: m => a % 4 == h.val && tuwafiq w m
  | .zaid c h :: w, a :: m => a == 4 * c.val + h.val && tuwafiq w m
  | _, _ => false

theorem tuwafiq_imla (r : List Nat) : ∀ w : List Khana, tuwafiq w (w.map (imla r)) = true
  | [] => rfl
  | .asl i h :: w => by
    have := h.isLt
    simp only [List.map_cons, tuwafiq, imla, tuwafiq_imla r w, Bool.and_true, beq_iff_eq]; omega
  | .zaid c h :: w => by simp [tuwafiq, imla, tuwafiq_imla r w]

/-- لا يوافق لفظَ شكلٍ من القطعة `q` على الجذر الشاهد شكلٌ آخرُ في القطعة `q'` إلّا كذّبه الجذرُ المقروء منه. -/
def wahidB (k : Nat) (q q' : List (List Khana)) : Bool :=
  q.all fun w =>
    let x := w.map (imla (jidhrShahid k))
    q'.all fun w' => !tuwafiq w' x || decide (w' = w) || !decide (w'.map (imla (jidhrMin k w' x)) = x)

private theorem wahid3_0 : ∀ q' ∈ sulbQ3, wahidB 3 sulb3_0 q' = true := by decide +kernel
private theorem wahid3_1 : ∀ q' ∈ sulbQ3, wahidB 3 sulb3_1 q' = true := by decide +kernel
private theorem wahid3_2 : ∀ q' ∈ sulbQ3, wahidB 3 sulb3_2 q' = true := by decide +kernel
private theorem wahid3_3 : ∀ q' ∈ sulbQ3, wahidB 3 sulb3_3 q' = true := by decide +kernel
private theorem wahid3_4 : ∀ q' ∈ sulbQ3, wahidB 3 sulb3_4 q' = true := by decide +kernel
private theorem wahid3_5 : ∀ q' ∈ sulbQ3, wahidB 3 sulb3_5 q' = true := by decide +kernel
private theorem wahid3_6 : ∀ q' ∈ sulbQ3, wahidB 3 sulb3_6 q' = true := by decide +kernel
private theorem wahid3_7 : ∀ q' ∈ sulbQ3, wahidB 3 sulb3_7 q' = true := by decide +kernel
private theorem wahid3_8 : ∀ q' ∈ sulbQ3, wahidB 3 sulb3_8 q' = true := by decide +kernel
private theorem wahid3_9 : ∀ q' ∈ sulbQ3, wahidB 3 sulb3_9 q' = true := by decide +kernel
private theorem wahid4 : ∀ q ∈ sulbQ4, ∀ q' ∈ sulbQ4, wahidB 4 q q' = true := by decide +kernel
private theorem wahid5 : ∀ q ∈ sulbQ5, ∀ q' ∈ sulbQ5, wahidB 5 q q' = true := by decide +kernel

theorem wahid_awzan : ∀ k ∈ [3, 4, 5], ∀ q ∈ qita k, ∀ q' ∈ qita k, wahidB k q q' = true := by
  intro k hk q hq q' hq'
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk
  rcases hk with rfl | rfl | rfl
  · simp only [qita, sulbQ3, List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact wahid3_0 q' hq'
    · exact wahid3_1 q' hq'
    · exact wahid3_2 q' hq'
    · exact wahid3_3 q' hq'
    · exact wahid3_4 q' hq'
    · exact wahid3_5 q' hq'
    · exact wahid3_6 q' hq'
    · exact wahid3_7 q' hq'
    · exact wahid3_8 q' hq'
    · exact wahid3_9 q' hq'
  · exact wahid4 q hq q' hq'
  · exact wahid5 q hq q' hq'

private theorem tamm_qita : ∀ k ∈ [3, 4, 5], ∀ q ∈ qita k, ∀ w ∈ q, tammB k w = true := by decide +kernel

theorem ashkal_tamm : ∀ k ∈ [3, 4, 5], ∀ w ∈ ashkal k, tammB k w = true := by
  intro k hk w hw
  obtain ⟨q, hq, hw⟩ := List.mem_flatten.1 hw
  exact tamm_qita k hk q hq w hw

/-- **حذفُ أيّ شكلٍ يُسقط لفظًا:** لكلّ شكلٍ في الجدول لفظٌ يولّده، ولا يولّده سائرُ أشكاله على أيّ جذرٍ (بلا لاحقة، وبآخرٍ واحد). -/
theorem hadhf_yusqit {k : Nat} (hk : k ∈ [3, 4, 5]) (w : List Khana) (hw : w ∈ ashkal k) :
    kalima [] w (jidhrShahid k) [] ∈ tawlid [[]] (ashkal k) k [[]] ∧
      kalima [] w (jidhrShahid k) [] ∉ tawlid [[]] ((ashkal k).filter fun w' => decide (w' ≠ w)) k [[]] := by
  constructor
  · refine (mem_tawlid ..).2 ⟨[], by simp, w, hw, jidhrShahid k, ?_, [], by simp, rfl⟩
    rw [mem_judhur]
    have : ∀ k ∈ [3, 4, 5], (jidhrShahid k).length = k ∧ ∀ c ∈ jidhrShahid k, c < 29 := by decide
    exact this k hk
  · intro h
    obtain ⟨s, hs, w', hw', r, hr, t, ht, e⟩ := (mem_tawlid ..).1 h
    simp only [List.mem_singleton] at hs ht
    subst hs ht
    simp only [List.mem_filter, decide_eq_true_eq] at hw'
    simp only [kalima, List.nil_append, List.append_nil] at e
    obtain ⟨q, hq, hwq⟩ := List.mem_flatten.1 hw
    obtain ⟨q', hq', hwq'⟩ := List.mem_flatten.1 hw'.1
    have hB := wahid_awzan k hk q hq q' hq'
    simp only [wahidB, List.all_eq_true] at hB
    have := hB w hwq w' hwq'
    rw [← e] at this
    rw [tuwafiq_imla, jidhrMin_imla k w' ((tammB_iff k w').1 (ashkal_tamm k hk w' hw'.1)) r ((mem_judhur k r).1 hr).1] at this
    simp [hw'.2] at this

/-! ## ٤. الكفاية -/

/-- **كفايةُ الجدول لصنفٍ مشهود** ⟺ لا لفظَ فيه بلا اشتقاق: لفظٌ واحدٌ يُسقطها، ولا يثبتها إلّا استنفادُ الشواهد. -/
theorem kifaya_iff {k : Nat} (hk : k ∈ [3, 4, 5]) (P : List Nat → Prop) :
    (∀ x, P x → x ∈ tawlid [[]] (awzan k) k lawahiqKhalaya) ↔
      ¬ ∃ x, P x ∧ istirja [[]] (awzan k) k lawahiqKhalaya x = [] :=
  thabat_iff _ _ _ _ (awzan_tamm hk) P

/-! ## ٥. الترخيصُ المتدرّج -/

/-- القضايا: ما يُودَع (الصفُّ، والجذرُ، واللاحقةُ، وقبولُ قانون الدالّ)، ثمّ اللفظُ، ثمّ المفردُ المرخَّص. -/
inductive Qadiyya
  | wazn (w : List Khana)
  | jidhr (r : List Nat)
  | lahiqa (t : List Nat)
  | qanun (x : List Nat)
  | lafz (x : List Nat)
  | mufrad (x : List Nat)
deriving DecidableEq, Repr

open Qadiyya

def rutba : Qadiyya → Nat
  | wazn _ | jidhr _ | lahiqa _ | qanun _ => 0
  | lafz _ => 1
  | mufrad _ => 2

def qLafz (w : List Khana) (r t : List Nat) : Qaida.Qanun Qadiyya := ⟨"توليد", [wazn w, jidhr r, lahiqa t], lafz (kalima [] w r t)⟩
def qMufrad (x : List Nat) : Qaida.Qanun Qadiyya := ⟨"ترخيص", [lafz x, qanun x], mufrad x⟩

/-- قاعدةُ الاشتقاق `(w, r, t)`، وإصدارُها بصمةُ الجدول. -/
def qaidaOf (w : List Khana) (r t : List Nat) : Qaida.Qaida Qadiyya := ⟨basma, [qLafz w r t, qMufrad (kalima [] w r t)]⟩

/-- الأصول على `k`: صفٌّ من الجدول بوجهه، وجذرٌ من الـ29، ولاحقةٌ من الجدول، ولفظٌ يقبله قانونُ الدالّ. -/
def Asl (k : Nat) : Qadiyya → Prop
  | wazn w => w ∈ awzan k
  | jidhr r => r ∈ judhur k
  | lahiqa t => t ∈ lawahiqKhalaya
  | qanun x => Jisr.TanahiMufrad.Murakhkhas x
  | _ => False

theorem mutadarrija (w : List Khana) (r t : List Nat) : Qaida.Mutadarrija (qaidaOf w r t) rutba := by
  intro q hq
  simp only [qaidaOf, List.mem_cons, List.not_mem_nil, or_false] at hq
  rcases hq with rfl | rfl
  · refine ⟨by simp [qLafz], fun m hm => ?_⟩
    simp only [qLafz, List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with rfl | rfl | rfl <;> simp [rutba, qLafz]
  · refine ⟨by simp [qMufrad], fun m hm => ?_⟩
    simp only [qMufrad, List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with rfl | rfl <;> simp [rutba, qMufrad]

/-- المفردُ مرخَّصٌ بالقاعدة ⟺ اجتمعت أصولُه الأربعة. -/
theorem murakhkhas_iff (k : Nat) (w : List Khana) (r t : List Nat) :
    Qaida.Murakhkhas (qaidaOf w r t) (Asl k) (mufrad (kalima [] w r t)) ↔
      w ∈ awzan k ∧ r ∈ judhur k ∧ t ∈ lawahiqKhalaya ∧ Jisr.TanahiMufrad.Murakhkhas (kalima [] w r t) := by
  constructor
  · intro h
    have sifr : ∀ p, rutba p = 0 → Qaida.Murakhkhas (qaidaOf w r t) (Asl k) p → Asl k p :=
      fun p h0 hp => Qaida.rutba_sifr_asl _ rutba _ (mutadarrija w r t) hp h0
    have lafzH : ∀ p, Qaida.Murakhkhas (qaidaOf w r t) (Asl k) p → p = lafz (kalima [] w r t) →
        w ∈ awzan k ∧ r ∈ judhur k ∧ t ∈ lawahiqKhalaya := by
      intro p hp e
      cases hp with
      | asl ha => subst e; cases ha
      | qanun q hq hm =>
        simp only [qaidaOf, List.mem_cons, List.not_mem_nil, or_false] at hq
        rcases hq with rfl | rfl
        · exact ⟨sifr (wazn w) rfl (hm _ (by simp [qLafz])), sifr (jidhr r) rfl (hm _ (by simp [qLafz])),
            sifr (lahiqa t) rfl (hm _ (by simp [qLafz]))⟩
        · simp [qMufrad] at e
    have key : ∀ p, Qaida.Murakhkhas (qaidaOf w r t) (Asl k) p → p = mufrad (kalima [] w r t) →
        w ∈ awzan k ∧ r ∈ judhur k ∧ t ∈ lawahiqKhalaya ∧ Jisr.TanahiMufrad.Murakhkhas (kalima [] w r t) := by
      intro p hp e
      cases hp with
      | asl ha => subst e; cases ha
      | qanun q hq hm =>
        simp only [qaidaOf, List.mem_cons, List.not_mem_nil, or_false] at hq
        rcases hq with rfl | rfl
        · simp [qLafz] at e
        · obtain ⟨a, b, c⟩ := lafzH _ (hm (lafz _) (by simp [qMufrad])) rfl
          exact ⟨a, b, c, sifr (Qadiyya.qanun _) rfl (hm _ (by simp [qMufrad]))⟩
    exact key _ h rfl
  · rintro ⟨a, b, c, d⟩
    refine .qanun (qMufrad _) (by simp [qaidaOf]) fun m hm => ?_
    simp only [qMufrad, List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with rfl | rfl
    · refine .qanun (qLafz w r t) (by simp [qaidaOf]) fun m hm => ?_
      simp only [qLafz, List.mem_cons, List.not_mem_nil, or_false] at hm
      rcases hm with rfl | rfl | rfl
      · exact .asl a
      · exact .asl b
      · exact .asl c
    · exact .asl d

/-- **القاعدةُ المتدرّجةُ والتوليدُ واحد:** اللفظُ في قائمة المفردات ⟺ رخّصته قاعدةُ اشتقاقٍ له. -/
theorem murakhkhas_mufrad_iff (k : Nat) (x : List Nat) :
    x ∈ mufradat [[]] (awzan k) k lawahiqKhalaya ↔
      ∃ w r t, kalima [] w r t = x ∧ Qaida.Murakhkhas (qaidaOf w r t) (Asl k) (mufrad x) := by
  simp only [mufradat, List.mem_filter, mem_tawlid, List.mem_singleton]
  constructor
  · rintro ⟨⟨s, rfl, w, hw, r, hr, t, ht, rfl⟩, h⟩
    exact ⟨w, r, t, rfl, (murakhkhas_iff k w r t).2
      ⟨hw, hr, ht, kalima_majal [] w r t (by simp) (lawahiq_majal t ht) ((mem_judhur k r).1 hr).2, h⟩⟩
  · rintro ⟨w, r, t, rfl, h⟩
    obtain ⟨a, b, c, d⟩ := (murakhkhas_iff k w r t).1 h
    exact ⟨⟨[], rfl, w, a, r, b, t, c, rfl⟩, d.2⟩

/-! ## ٦. على الجدول -/

/-- أبنيةُ الاسم الثلاثيّ المجرّد في الجدول هي الاثنتا عشرةَ الممكنةُ (ثلاثُ حركاتٍ للفاء في أربعِ حالاتٍ للعين) إلّا فِعُل وفُعِل. -/
theorem mujarrad_ashara :
    ∀ f ∈ List.finRange 3, ∀ e ∈ List.finRange 4,
      ([Khana.asl 0 (f.castSucc), .asl 1 e, .asl 2 1] ∈ (jadwalQ.flatMap fun q => q.filter (·.bab == 0)).map (·.wazn)) ↔
        ¬ ((f = 2 ∧ e = 1) ∨ (f = 1 ∧ e = 2)) := by decide +kernel

private theorem murakhkhas_qita : ∀ q ∈ jadwalQ, ∀ s ∈ q,
    Fwaqf (run 0 (s.wazn.map (imla (jidhrShahid s.usul)))) = true := by decide +kernel

/-- كلُّ صفٍّ في الجدول، بآخره المكتوب وعلى الجذر الشاهد وحده، يقبله قانونُ الدالّ. -/
theorem kull_murakhkhas :
    ∀ s ∈ jadwal, Fwaqf (run 0 (s.wazn.map (imla (jidhrShahid s.usul)))) = true := by
  intro s hs
  obtain ⟨q, hq, hs⟩ := List.mem_flatten.1 hs
  exact murakhkhas_qita q hq s hs

/-- «كَاتِبَانِ»: فَاعِل من ك ت ب ولاحقةُ «ان»؛ يسترجعه الجدولُ بهذا الاشتقاق، وترخّصه القاعدةُ المتدرّجة. -/
theorem shahid_katiban :
    ([], [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 0], [8, 18, 26], [11, 58]) ∈
        istirja [[]] (awzan 3) 3 lawahiqKhalaya [32, 11, 74, 104, 11, 58] ∧
      Qaida.Murakhkhas (qaidaOf [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 0] [8, 18, 26] [11, 58]) (Asl 3)
        (mufrad [32, 11, 74, 104, 11, 58]) := by
  have h1 : [Khana.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 0] ∈ awzan 3 := by decide +kernel
  have h2 : [8, 18, 26] ∈ judhur 3 := (mem_judhur 3 _).2 (by decide)
  have h3 : [11, 58] ∈ lawahiqKhalaya := by decide +kernel
  exact ⟨(istirja_awzan (by decide) _ _ _ _).2 ⟨h1, h2, h3, rfl⟩,
    (murakhkhas_iff 3 _ [8, 18, 26] [11, 58]).2 ⟨h1, h2, h3, by decide, by decide⟩⟩

end Jisr.AwzanJami
