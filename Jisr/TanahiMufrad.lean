import Jisr.IntrubiyaShahada
import SLGE.Law

/-!
# تناهي اللفظ المفرد: متى تنتهي توافيقُ الـ116، وما الفرضُ الذي يُنهيها

**الطلب.** رسالةُ المالك في الجلسة 2026-12-27 (23:31 بتوقيت عمّان)، وفيها: «هذا يحدد موضع الفرض الناقص في البرهان»، و«يجب عمل مبرهنة
تثبت ان الاوزان ثابتة وتبرهن no weaker»، و«اي لفظ لم يوجد له اي شاهد معجمي في معاجم العربية القديمة والحديثة  هو مهمل بالاثبات». والتصميمُ
للبنّاء، وعدُّ القطعة خارج الضابط المجمَّد (بنيةٌ لا حكمٌ على لفظٍ من مصدر) قراءتُه تنتظر إمضاءَ المالك.

**ما يُبرهَن.**
- §١–§٢ **الفرضُ الناقص حدُّ الطول، ولا أضعفَ منه:** تحصر الصنفَ قائمةٌ منتهية ⟺ لأطواله حدّ (`tanahi_iff_hadd`). وبلا الحدّ: مسارٌ يجتاز
  الابتداءَ والوصلَ والفصلَ والوقفَ ويتكرّر لأيّ طول (`takrar_hudud`، و«كَتَبَ» شاهدًا `kataba_takrar`)، فلا قائمةَ تحصر المرخَّص
  (`murakhkhas_ghayr_mutanahi`) مع أنّ الحالات 97 (`halat_97`). تناهي الحالات غيرُ تناهي الكلمات.
- §٣ **مع الحدّ العددُ محسوب:** الحدُّ منقولٌ لا مستنتَج: «أكثر ما تبلغ بالزيادة سبعة أحرف» (الكتاب س18480، في بنات الثلاثة)، والألفيّة س1174 في
  الاسم وس1178 في الفعل (ستّة). والمرخَّصُ دالًّا حتى سبع خلايا 131,601,964,847,472 (`adad_sabaa`).
- §٤–§٥ **التوليدُ والاسترجاعُ والتتبّع** على سابقةٍ ووزنٍ (وفيه الزوائدُ في الوسط) وجذرٍ ولاحقة: العددُ جداء (`adad_tawlid`)، والاسترجاعُ سليمٌ
  وتامّ (`istirja_iff`، `muwallad_iff`)، ولكلّ خليّةٍ نسبٌ (`tatabbu`).
- §٦ **ثباتُ الأوزان:** غلافُها بحدّ الطول منتهٍ ومحسوب ولا يخرج منه وزنٌ سُمع أو لم يُسمع (`mem_anmat`، `adad_anmat`، `ghilaf`). وأنّ جدولًا بعينه
  كافٍ قضيّةٌ على الشواهد، يُسقطها لفظٌ واحدٌ مشهودٌ بلا اشتقاق (`thabat_iff`). والسوابقُ واللواحقُ بحروف الزيادة العشرة منتهية (`lawasiq_muntahiya`).
- §٧ الجامع: `jami_mufrad`.
- §٨ **الإهمال:** نفيُ النقيض على المودَع (`qisma`)، وهو معدودٌ بحدّ الطول (`adad_ihmal`)، ينقص بزيادة المعاجم (`ihmal_yanqus`)، ولا ينفد
  (`muhmal_abadan`)، ويرفعه شاهدٌ واحد (`ihmal_nisbi`). ورفعُه إلى اللغة ⟺ استنفادُ المعاجم كلَّ مستعمَل (`ihmal_mutlaq_iff`)، وهو فرضٌ لا يثبته Lean.

**حدُّه.** الحرفُ خليّةٌ والمشدَّدُ خليّتان والمدُّ خليّة، وعدُّ سيبويه بهذا قراءةُ البنّاء. والحدُّ لبنية الكلمة قبل السوابق واللواحق النحويّة. ولا
تُودَع هنا قائمةُ أوزان العربيّة ولا أدواتُها، وجداولُ §٩ شاهدٌ لا حصر. والإعلالُ والإدغامُ والإبدالُ لا تُطبَّق على المولَّد: «قَالَ» لا يُسترجع على
فَعَلَ من ق و ل. ولا قولَ في الشبكة العصبيّة: أنّ مخرجَها لا يخرج من المرشَّحات مبرهنٌ في `Awzan/AwzanQina.lean`، والتعميمُ يُقاس ولا يُبرهَن.
-/

namespace Jisr.TanahiMufrad

set_option autoImplicit false

open SLGE.Law
open Jisr.Intrubiya (exactWords mem_exactWords exactWords_length)

/-! ## ١. التناهي هو حدُّ الطول، لا أقلَّ منه -/

/-- المرخَّص: خلاياه من الـ116، ويقبله قانونُ الوقف من الابتداء (`SLGE.Law`). -/
def Murakhkhas (l : List Nat) : Prop := (∀ a ∈ l, a < 116) ∧ Fwaqf (run 0 l) = true

/-- كلُّ سلاسل الـ116 بطولٍ لا يجاوز `n`. -/
def kull (n : Nat) : List (List Nat) := (List.range (n + 1)).flatMap (exactWords (List.range 116))

/-- قائمةُ `kull` هي ما طولُه لا يجاوز `n` بعينه. -/
theorem mem_kull (n : Nat) (l : List Nat) : l ∈ kull n ↔ l.length ≤ n ∧ ∀ a ∈ l, a < 116 := by
  simp only [kull, List.mem_flatMap, List.mem_range, mem_exactWords]
  constructor
  · rintro ⟨m, hm, rfl, h⟩; exact ⟨by omega, h⟩
  · rintro ⟨h1, h2⟩; exact ⟨l.length, by omega, rfl, h2⟩

theorem tul_le_sum (L : List (List Nat)) (l : List Nat) (h : l ∈ L) : l.length ≤ (L.map List.length).sum := by
  induction L with
  | nil => cases h
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rcases List.mem_cons.1 h with rfl | h
    · omega
    · have := ih h; omega

/-- **الفرضُ الناقص بعينه، ولا أضعفَ منه:** لكلّ صنفٍ من ألفاظ الـ116، تحصره قائمةٌ منتهية إذا وفقط إذا كان لأطواله حدّ. -/
theorem tanahi_iff_hadd (P : List Nat → Prop) (hP : ∀ l, P l → ∀ a ∈ l, a < 116) :
    (∃ L : List (List Nat), ∀ l, P l → l ∈ L) ↔ ∃ n, ∀ l, P l → l.length ≤ n := by
  constructor
  · rintro ⟨L, h⟩; exact ⟨_, fun l hl => tul_le_sum L l (h l hl)⟩
  · rintro ⟨n, h⟩; exact ⟨kull n, fun l hl => (mem_kull n l).2 ⟨h l hl, hP l hl⟩⟩

/-! ## ٢. مسارٌ يجتاز الحدودَ الأربعة ويتكرّر لأيّ طول -/

/-- الحدودُ الأربعة على اللفظ: الابتداءُ بمتحرّك، والوصلُ بما بعده، والفصلُ بحدّ الكلمة (116) ثمّ اللفظُ ثانيةً، والوقف. -/
structure Hudud (l : List Nat) : Prop where
  ibtida : ∃ a r, l = a :: r ∧ δ 0 a ≠ 96
  wasl : Fwasl (run 0 l) = true
  fasl : Fwaqf (run 0 (l ++ 116 :: l)) = true
  waqf : Fwaqf (run 0 l) = true

/-- `l` مكرَّرًا `n` مرّة. -/
def mukarrar (l : List Nat) (n : Nat) : List Nat := (List.replicate n l).flatten

theorem run_mukarrar (l : List Nat) (h : run 1 l = 1) : ∀ n, run 1 (mukarrar l n) = 1
  | 0 => rfl
  | n + 1 => by
    simp only [mukarrar, List.replicate_succ, List.flatten_cons, run_append, h]
    exact run_mukarrar l h n

/-- **التكرارُ لأيّ طول:** لفظٌ يعود من الابتداء ومن الفتحة ومن حدّ الكلمة إلى الحالة 1، كلُّ تكرارٍ له يجتاز الحدودَ الأربعة. -/
theorem takrar_hudud (l : List Nat) (h0 : run 0 l = 1) (h1 : run 1 l = 1) (h37 : run 37 l = 1) (n : Nat) :
    Hudud (mukarrar l (n + 1)) := by
  have e : ∀ q, run q l = 1 → run q (mukarrar l (n + 1)) = 1 := fun q hq => by
    simp only [mukarrar, List.replicate_succ, List.flatten_cons, run_append, hq]
    exact run_mukarrar l h1 n
  refine ⟨?_, by rw [e 0 h0]; decide, ?_, by rw [e 0 h0]; decide⟩
  · cases l with
    | nil => cases h0
    | cons a r =>
      refine ⟨a, r ++ mukarrar (a :: r) n, by simp [mukarrar, List.replicate_succ], fun hd => ?_⟩
      simp only [run, hd, run_dead] at h0; cases h0
  · rw [run_append, e 0 h0]
    show Fwaqf (run (δ 1 116) _) = true
    have : δ 1 116 = 37 := by decide
    rw [this, e 37 h37]; decide

theorem mukarrar_tul (l : List Nat) (n : Nat) : (mukarrar l n).length = n * l.length := by
  simp [mukarrar]

/-- على الشاهد: «كَتَبَ» (32، 72، 104) تكرارُها يجتاز الحدودَ الأربعة لكلّ عددٍ من المرّات. -/
theorem kataba_takrar (n : Nat) : Hudud (mukarrar [32, 72, 104] (n + 1)) :=
  takrar_hudud _ (by decide) (by decide) (by decide) n

/-- **القانونُ وحده لا يُنهي:** الحالاتُ 97 ولا قائمةَ منتهيةً تحصر المرخَّص. -/
theorem murakhkhas_ghayr_mutanahi : ¬ ∃ L : List (List Nat), ∀ l, Murakhkhas l → l ∈ L := by
  rw [tanahi_iff_hadd Murakhkhas fun _ h => h.1]
  rintro ⟨n, h⟩
  have hm : Murakhkhas (mukarrar [32, 72, 104] (n + 1)) := by
    refine ⟨fun a ha => ?_, (kataba_takrar n).waqf⟩
    simp only [mukarrar, List.mem_flatten, List.mem_replicate] at ha
    obtain ⟨_, ⟨_, rfl⟩, ha⟩ := ha
    simp at ha; omega
  have := h _ hm
  rw [mukarrar_tul] at this; simp at this; omega

/-- وعددُ حالات الآلة منتهٍ: لا يبلغ اللفظُ بأيّ طولٍ غيرَ السبع والتسعين. -/
theorem halat_97 (l : List Nat) : run 0 l < 97 := run_lt68 0 l (by decide)

/-! ## ٣. مع حدّ الطول: العددُ محسوب -/

/-- المرخَّصُ بطولٍ لا يجاوز `n`، قائمةً. -/
def murakhkhasHatta (n : Nat) : List (List Nat) := (kull n).filter fun l => Fwaqf (run 0 l)

theorem mem_murakhkhasHatta (n : Nat) (l : List Nat) :
    l ∈ murakhkhasHatta n ↔ Murakhkhas l ∧ l.length ≤ n := by
  simp only [murakhkhasHatta, List.mem_filter, mem_kull, Murakhkhas]
  constructor
  · rintro ⟨⟨a, b⟩, c⟩; exact ⟨⟨b, c⟩, a⟩
  · rintro ⟨⟨b, c⟩, a⟩; exact ⟨⟨a, b⟩, c⟩

/-- آلةُ `SLGE.Law` على الأعداد بصورة آلات NABT، ليُعدّ عليها بالطول. -/
def ala : Nabt.Machine Nat Nat := ⟨δ, ω, Fwaqf⟩

theorem ala_run : ∀ (l : List Nat) (q : Nat), ala.run q l = run q l
  | [], _ => rfl
  | a :: l, q => ala_run l (δ q a)

theorem adad_ala : ∀ (n q : Nat), q < 97 →
    Jisr.Intrubiya.lenCount ala ((List.finRange 116).map fun a => Nabt.Law.toSlge a.val) n q =
      Jisr.Intrubiya.lenCount (Nabt.Law.machine false) Nabt.Law.alphabet n q
  | 0, q, hq => by
    have := (Jisr.Intrubiya.nihaya_nabt_huwa_slge ⟨q, hq⟩).1
    simp only [Jisr.Intrubiya.lenCount, ala, Nabt.Law.machine]
    simp only at this
    by_cases h : Fwaqf q = true <;> simp [this, h]
  | n + 1, q, hq => by
    simp only [Jisr.Intrubiya.lenCount, List.map_map, Nabt.Law.alphabet]
    congr 1
    apply List.map_congr_left
    intro a _
    have hs : Nabt.Law.toSlge a.val < 117 := by
      have : ∀ a : Fin 116, Nabt.Law.toSlge a.val < 117 := by decide +kernel
      exact this a
    have e : (Nabt.Law.machine false).step q a = δ q (Nabt.Law.toSlge a.val) :=
      Jisr.Intrubiya.qanun_nabt_huwa_slge ⟨q, hq⟩ ⟨_, hs⟩
    simp only [Function.comp]
    rw [e]
    exact adad_ala n _ (fin_close q hq _ hs)

theorem tabdil_116 : ((List.finRange 116).map fun a => Nabt.Law.toSlge a.val).Perm (List.range 116) := by
  decide +kernel

/-- عددُ المرخَّص بطول `n` بالضبط هو `lawCount` المحسوبُ بمتّجه الحالات. -/
theorem adad_tul (n : Nat) :
    ((exactWords (List.range 116) n).filter fun l => Fwaqf (run 0 l)).length = Jisr.Intrubiya.lawCount false n := by
  have h1 := Jisr.Intrubiya.lenCount_eq_spec ala (List.range 116) n 0
  have h2 := Jisr.Intrubiya.lenCount_perm ala tabdil_116 n 0
  have h3 := adad_ala n 0 (by decide)
  rw [Jisr.Intrubiya.lawCount, Jisr.Intrubiya.lawVec_eq false n 0 (by decide), ← h3, h2, h1]
  simp only [Jisr.Intrubiya.lenSpec, ala_run]; rfl

theorem adad_hatta (n : Nat) :
    (murakhkhasHatta n).length = ((List.range (n + 1)).map (Jisr.Intrubiya.lawCount false)).sum := by
  simp only [murakhkhasHatta, kull, List.filter_flatMap, List.length_flatMap]
  congr 1
  apply List.map_congr_left
  intro m _
  exact adad_tul m

/-- **الكتاب س18480: «أكثر ما تبلغ بالزيادة سبعة أحرف».** بهذا الحدّ المنقول: المرخَّصُ دالًّا بكلّ طولٍ من 1 إلى 7، ومجموعُه. -/
theorem adad_sabaa :
    (List.range 8).map (Jisr.Intrubiya.lawCount false) =
      [0, 84, 9436, 1052128, 110116720, 11666282992, 1232884139200, 130357303246912] ∧
    (murakhkhasHatta 7).length = 131601964847472 := by
  rw [adad_hatta]; decide +kernel

/-! ## ٤. الميزانُ الصرفيّ: خانةُ أصلٍ أو خانةُ زيادة -/

/-- خانةُ الوزن: الأصلُ رقمُ `i` بحركته، أو حرفٌ زائدٌ بحركته. -/
inductive Khana
  | asl (i : Nat) (h : Fin 4)
  | zaid (c : Fin 29) (h : Fin 4)
deriving DecidableEq, Repr

/-- خليّةُ الخانة على الجذر `r`. -/
def imla (r : List Nat) : Khana → Nat
  | .asl i h => 4 * r.getD i 0 + h.val
  | .zaid c h => 4 * c.val + h.val

/-- اللفظُ المفرد: سوابقُه، ثمّ وزنُه على جذره (وفيه الزوائدُ في الوسط)، ثمّ لواحقُه. -/
def kalima (s : List Nat) (w : List Khana) (r t : List Nat) : List Nat := s ++ w.map (imla r) ++ t

/-- الجذورُ: كلُّ `k` حوامل من التسعة والعشرين، مستعملُها ومهملُها. -/
def judhur (k : Nat) : List (List Nat) := exactWords (List.range 29) k

/-- **التوليد:** كلُّ سابقةٍ في `S` بكلّ وزنٍ في `W` بكلّ جذرٍ بكلّ لاحقةٍ في `T`. -/
def tawlid (S : List (List Nat)) (W : List (List Khana)) (k : Nat) (T : List (List Nat)) : List (List Nat) :=
  S.flatMap fun s => W.flatMap fun w => (judhur k).flatMap fun r => T.map fun t => kalima s w r t

theorem mem_judhur (k : Nat) (r : List Nat) : r ∈ judhur k ↔ r.length = k ∧ ∀ c ∈ r, c < 29 := by
  simp [judhur, mem_exactWords]

theorem mem_tawlid (S : List (List Nat)) (W : List (List Khana)) (k : Nat) (T : List (List Nat)) (x : List Nat) :
    x ∈ tawlid S W k T ↔ ∃ s ∈ S, ∃ w ∈ W, ∃ r ∈ judhur k, ∃ t ∈ T, kalima s w r t = x := by
  simp only [tawlid, List.mem_flatMap, List.mem_map]

/-- **التوليدُ منتهٍ ومحسوب:** عددُ الاشتقاقات جداءُ أعداد السوابق والأوزان والجذور واللواحق. -/
theorem adad_tawlid (S : List (List Nat)) (W : List (List Khana)) (k : Nat) (T : List (List Nat)) :
    (tawlid S W k T).length = S.length * (W.length * (29 ^ k * T.length)) := by
  have hc : ∀ {α : Type} (l : List α) (c : Nat), (l.map fun _ => c).sum = l.length * c := by
    intro α l c
    induction l with
    | nil => simp
    | cons a l ih => simp [ih, Nat.succ_mul, Nat.add_comm]
  simp only [tawlid, List.length_flatMap, List.length_map, hc]
  simp [judhur, exactWords_length]

/-- كلُّ خليّةٍ في المولَّد من الـ116، إن كانت السابقةُ واللاحقةُ منها. -/
theorem kalima_majal (s : List Nat) (w : List Khana) (r t : List Nat) (hs : ∀ a ∈ s, a < 116) (ht : ∀ a ∈ t, a < 116)
    (hr : ∀ c ∈ r, c < 29) : ∀ a ∈ kalima s w r t, a < 116 := by
  intro a ha
  simp only [kalima, List.mem_append, List.mem_map] at ha
  rcases ha with (ha | ⟨x, _, rfl⟩) | ha
  · exact hs a ha
  · cases x with
    | asl i h =>
      have hh := h.isLt
      have : r.getD i 0 < 29 := by
        rw [List.getD_eq_getElem?_getD]
        cases e : r[i]? with
        | none => simp
        | some c => exact hr c (List.mem_of_getElem? e)
      simp only [imla]; omega
    | zaid c h => have := c.isLt; have := h.isLt; simp only [imla]; omega
  · exact ht a ha

/-! ## ٥. الاسترجاع والتتبّع -/

/-- حاملُ الأصل رقمِ `i` كما يُقرأ من الخلايا على الوزن. -/
def aslMin (i : Nat) : List Khana → List Nat → Nat
  | .asl j _ :: w, a :: m => if j = i then a / 4 else aslMin i w m
  | .zaid _ _ :: w, _ :: m => aslMin i w m
  | _, _ => 0

/-- الوزنُ تامٌّ على `k`: كلُّ أصلٍ من أصوله ظاهرٌ فيه. -/
def Tamm (k : Nat) (w : List Khana) : Prop := ∀ i < k, ∃ h, Khana.asl i h ∈ w

theorem aslMin_imla (r : List Nat) (i : Nat) : ∀ w : List Khana, (∃ h, Khana.asl i h ∈ w) →
    aslMin i w (w.map (imla r)) = r.getD i 0
  | [], ⟨_, h⟩ => by cases h
  | .asl j h' :: w, ⟨h, hm⟩ => by
    simp only [List.map_cons, aslMin]
    by_cases e : j = i
    · subst e; have := h'.isLt; simp only [ite_true, imla]; omega
    · rw [ite_eq_right e]
      refine aslMin_imla r i w ⟨h, ?_⟩
      rcases List.mem_cons.1 hm with h1 | h1
      · cases h1; exact absurd rfl e
      · exact h1
  | .zaid _ _ :: w, ⟨h, hm⟩ => by
    simp only [List.map_cons, aslMin]
    refine aslMin_imla r i w ⟨h, ?_⟩
    rcases List.mem_cons.1 hm with h1 | h1
    · cases h1
    · exact h1

/-- الجذرُ المقروء من خلايا الوزن. -/
def jidhrMin (k : Nat) (w : List Khana) (m : List Nat) : List Nat := (List.range k).map fun i => aslMin i w m

theorem jidhrMin_imla (k : Nat) (w : List Khana) (hw : Tamm k w) (r : List Nat) (hr : r.length = k) :
    jidhrMin k w (w.map (imla r)) = r := by
  apply List.ext_getElem
  · simp [jidhrMin, hr]
  · intro i h1 h2
    have hi : i < k := by omega
    simp only [jidhrMin, List.getElem_map, List.getElem_range]
    rw [aslMin_imla r i w (hw i hi), List.getD_eq_getElem?_getD, List.getElem?_eq_getElem h2]; rfl

/-- **الاسترجاع:** كلُّ اشتقاقٍ (سابقة، وزن، جذر، لاحقة) يُخرج اللفظَ `x`. -/
def istirja (S : List (List Nat)) (W : List (List Khana)) (k : Nat) (T : List (List Nat)) (x : List Nat) :
    List (List Nat × List Khana × List Nat × List Nat) :=
  S.flatMap fun s => W.flatMap fun w => T.flatMap fun t =>
    let r := jidhrMin k w ((x.drop s.length).take w.length)
    if kalima s w r t = x ∧ (∀ c ∈ r, c < 29) then [(s, w, r, t)] else []

/-- **الاسترجاعُ سليمٌ وتامّ:** يُخرج الاشتقاقَ إذا وفقط إذا كان يولّد اللفظَ بعينه؛ فلا يفوته اشتقاقٌ ولا يخترع. -/
theorem istirja_iff (S : List (List Nat)) (W : List (List Khana)) (k : Nat) (T : List (List Nat)) (hW : ∀ w ∈ W, Tamm k w)
    (x s r t : List Nat) (w : List Khana) :
    (s, w, r, t) ∈ istirja S W k T x ↔ s ∈ S ∧ w ∈ W ∧ r ∈ judhur k ∧ t ∈ T ∧ kalima s w r t = x := by
  simp only [istirja, List.mem_flatMap]
  constructor
  · rintro ⟨s', hs, w', hw, t', ht, h⟩
    split at h
    · next hc =>
      simp only [List.mem_singleton, Prod.mk.injEq] at h
      obtain ⟨rfl, rfl, rfl, rfl⟩ := h
      exact ⟨hs, hw, (mem_judhur k _).2 ⟨by simp [jidhrMin], hc.2⟩, ht, hc.1⟩
    · cases h
  · rintro ⟨hs, hw, hr, ht, rfl⟩
    refine ⟨s, hs, w, hw, t, ht, ?_⟩
    obtain ⟨hl, hb⟩ := (mem_judhur k r).1 hr
    have e : ((kalima s w r t).drop s.length).take w.length = w.map (imla r) := by
      simp [kalima, List.append_assoc]
    rw [e, jidhrMin_imla k w (hW w hw) r hl]
    simp only [true_and]; rw [ite_eq_left hb]; simp

/-- فاللفظُ مولَّدٌ إذا وفقط إذا كان له اشتقاقٌ مسترجَع. -/
theorem muwallad_iff (S : List (List Nat)) (W : List (List Khana)) (k : Nat) (T : List (List Nat)) (hW : ∀ w ∈ W, Tamm k w)
    (x : List Nat) : x ∈ tawlid S W k T ↔ istirja S W k T x ≠ [] := by
  rw [mem_tawlid]
  constructor
  · rintro ⟨s, hs, w, hw, r, hr, t, ht, h⟩ he
    have := (istirja_iff S W k T hW x s r t w).2 ⟨hs, hw, hr, ht, h⟩
    rw [he] at this; cases this
  · intro h
    obtain ⟨⟨s, w, r, t⟩, hm⟩ := List.exists_mem_of_ne_nil _ h
    obtain ⟨hs, hw, hr, ht, e⟩ := (istirja_iff S W k T hW x s r t w).1 hm
    exact ⟨s, hs, w, hw, r, hr, t, ht, e⟩

/-- نسبُ الخليّة: من سابقة، أو أصلٌ برقمه، أو زيادةُ وزن، أو من لاحقة. -/
inductive Nasab
  | sabiqa (a : Nat)
  | jidhr (i : Nat) (h : Fin 4)
  | zaida (c : Fin 29) (h : Fin 4)
  | lahiqa (a : Nat)
deriving DecidableEq, Repr

def nasabKhana : Khana → Nasab
  | .asl i h => .jidhr i h
  | .zaid c h => .zaida c h

def nasab (s : List Nat) (w : List Khana) (t : List Nat) : List Nasab :=
  s.map .sabiqa ++ w.map nasabKhana ++ t.map .lahiqa

def qimaNasab (r : List Nat) : Nasab → Nat
  | .sabiqa a => a
  | .jidhr i h => 4 * r.getD i 0 + h.val
  | .zaida c h => 4 * c.val + h.val
  | .lahiqa a => a

/-- **التتبّع:** لكلّ خليّةٍ في اللفظ نسبٌ واحدٌ بموضعها، وقيمتُه هي الخليّة: لا خليّةَ بلا مصدر. -/
theorem tatabbu (s : List Nat) (w : List Khana) (r t : List Nat) :
    (nasab s w t).map (qimaNasab r) = kalima s w r t := by
  have e : (qimaNasab r) ∘ nasabKhana = imla r := by funext x; cases x <;> rfl
  simp only [nasab, kalima, List.map_append, List.map_map, e]
  simp [Function.comp_def, qimaNasab]

/-! ## ٦. الأوزانُ والزوائد: غلافٌ منتهٍ ثابت -/

/-- خاناتُ الوزن الممكنة بـ`k` أصول: `4k` خانةَ أصلٍ و116 خانةَ زيادة. -/
def khanat (k : Nat) : List Khana :=
  (List.range k).flatMap (fun i => (List.finRange 4).map (Khana.asl i)) ++
    (List.finRange 29).flatMap fun c => (List.finRange 4).map (Khana.zaid c)

theorem khanat_adad (k : Nat) : (khanat k).length = 4 * k + 116 := by
  have h : ((List.finRange 29).flatMap fun c => (List.finRange 4).map (Khana.zaid c)).length = 116 := by decide +kernel
  rw [khanat, List.length_append, h]
  congr 1
  induction k with
  | zero => rfl
  | succ k ih => rw [List.range_succ, List.flatMap_append, List.length_append, ih]; simp; omega

/-- كلُّ وزنٍ يمكن أن يكون بطولٍ لا يجاوز `n` وبـ`k` أصول. -/
def anmat (k n : Nat) : List (List Khana) := (List.range (n + 1)).flatMap (exactWords (khanat k))

/-- الوزنُ على `k` أصول: لا أصلَ فيه رقمُه `k` فما فوق. -/
def Ala (k : Nat) (w : List Khana) : Prop := ∀ i h, Khana.asl i h ∈ w → i < k

theorem mem_khanat (k : Nat) (x : Khana) : x ∈ khanat k ↔ ∀ i h, x = .asl i h → i < k := by
  cases x with
  | asl i h => simp [khanat]
  | zaid c h => simp [khanat]

/-- **الأوزانُ ثابتةُ الغلاف:** كلُّ وزنٍ — مسموعًا كان أو لم يُسمع بعد — بطولٍ لا يجاوز `n` على `k` أصولٍ عضوٌ في `anmat k n`، ولا غيرُه. -/
theorem mem_anmat (k n : Nat) (w : List Khana) : w ∈ anmat k n ↔ w.length ≤ n ∧ Ala k w := by
  simp only [anmat, List.mem_flatMap, List.mem_range, mem_exactWords, mem_khanat, Ala]
  constructor
  · rintro ⟨m, hm, rfl, h⟩; exact ⟨by omega, fun i hh hi => h _ hi i hh rfl⟩
  · rintro ⟨h1, h2⟩; exact ⟨w.length, by omega, rfl, fun x hx i hh e => h2 i hh (e ▸ hx)⟩

/-- وعددُ الغلاف محسوب. -/
theorem adad_anmat (k n : Nat) :
    (anmat k n).length = ((List.range (n + 1)).map fun m => (4 * k + 116) ^ m).sum := by
  simp only [anmat, List.length_flatMap, exactWords_length, khanat_adad]

/-- **لا يخرج بوزنٍ جديد لفظٌ من الغلاف:** أيُّ جدول أوزانٍ `W` في الحدّ، مهما زيد فيه، مولَّدُه بعضُ مولَّد الغلاف الواحد. -/
theorem ghilaf (S : List (List Nat)) (W : List (List Khana)) (k n : Nat) (T : List (List Nat))
    (hW : ∀ w ∈ W, w.length ≤ n ∧ Ala k w) : ∀ x ∈ tawlid S W k T, x ∈ tawlid S (anmat k n) k T := by
  intro x hx
  rw [mem_tawlid] at hx ⊢
  obtain ⟨s, hs, w, hw, h⟩ := hx
  exact ⟨s, hs, w, (mem_anmat k n w).2 (hW w hw), h⟩

/-- **ثباتُ جدولٍ بعينه على الشواهد:** جدولُ الأوزان `W` كافٍ لصنف الألفاظ `P` إذا وفقط إذا كان لكلّ لفظٍ فيه اشتقاق؛
فلفظٌ واحدٌ مشهودٌ بلا اشتقاقٍ يُسقطه. -/
theorem thabat_iff (S : List (List Nat)) (W : List (List Khana)) (k : Nat) (T : List (List Nat)) (hW : ∀ w ∈ W, Tamm k w)
    (P : List Nat → Prop) :
    (∀ x, P x → x ∈ tawlid S W k T) ↔ ¬ ∃ x, P x ∧ istirja S W k T x = [] := by
  constructor
  · rintro h ⟨x, hx, he⟩; exact (muwallad_iff S W k T hW x).1 (h x hx) he
  · intro h x hx; exact (muwallad_iff S W k T hW x).2 fun he => h ⟨x, hx, he⟩

/-- حروفُ الزيادة العشرة (الكتاب س18541–18564) بأرقام `Dal.hawamil`: ء ه ا ي ل ن ت س م و. -/
def zawaid : List Nat := [0, 1, 2, 11, 13, 14, 18, 20, 27, 28]

/-- خلايا حروف الزيادة: عشرةٌ في أربع حالات. -/
def khalayaZawaid : List Nat := zawaid.flatMap fun c => (List.range 4).map fun h => 4 * c + h

/-- سوابقُ أو لواحقُ من حروف الزيادة بطولٍ لا يجاوز `m`. -/
def lawasiq (m : Nat) : List (List Nat) := (List.range (m + 1)).flatMap (exactWords khalayaZawaid)

/-- **السوابقُ واللواحقُ بحروف الزيادة منتهيةٌ ومحسوبة** لكلّ حدّ. -/
theorem lawasiq_muntahiya (m : Nat) :
    (∀ l, l ∈ lawasiq m ↔ l.length ≤ m ∧ ∀ a ∈ l, a ∈ khalayaZawaid) ∧
    (lawasiq m).length = ((List.range (m + 1)).map fun j => 40 ^ j).sum := by
  constructor
  · intro l
    simp only [lawasiq, List.mem_flatMap, List.mem_range, mem_exactWords]
    constructor
    · rintro ⟨j, hj, rfl, h⟩; exact ⟨by omega, h⟩
    · rintro ⟨h1, h2⟩; exact ⟨l.length, by omega, rfl, h2⟩
  · have : khalayaZawaid.length = 40 := by decide
    simp only [lawasiq, List.length_flatMap, exactWords_length, this]

/-! ## ٧. الترخيصُ فوق التوليد -/

/-- المفردُ المرخَّص: مولَّدٌ يجتاز قانونَ الدالّ. -/
def mufradat (S : List (List Nat)) (W : List (List Khana)) (k : Nat) (T : List (List Nat)) : List (List Nat) :=
  (tawlid S W k T).filter fun x => Fwaqf (run 0 x)

/-- **البرهانُ الجامع للّفظ المفرد:** على سوابقَ ولواحقَ من الـ116 وأوزانٍ تامّة، اللفظُ في قائمة المفردات إذا وفقط إذا كان مرخَّصًا
وله اشتقاقٌ مسترجَع؛ والقائمةُ منتهيةٌ لا تزيد على الجداء. -/
theorem jami_mufrad (S : List (List Nat)) (W : List (List Khana)) (k : Nat) (T : List (List Nat)) (hW : ∀ w ∈ W, Tamm k w)
    (hS : ∀ s ∈ S, ∀ a ∈ s, a < 116) (hT : ∀ t ∈ T, ∀ a ∈ t, a < 116) :
    (∀ x, x ∈ mufradat S W k T ↔ Murakhkhas x ∧ istirja S W k T x ≠ []) ∧
    (mufradat S W k T).length ≤ S.length * (W.length * (29 ^ k * T.length)) := by
  refine ⟨fun x => ?_, by rw [← adad_tawlid]; exact List.length_filter_le _ _⟩
  rw [mufradat, List.mem_filter, ← muwallad_iff S W k T hW]
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨⟨?_, h2⟩, h1⟩
    obtain ⟨s, hs, w, _, r, hr, t, ht, rfl⟩ := (mem_tawlid S W k T x).1 h1
    exact kalima_majal s w r t (hS s hs) (hT t ht) ((mem_judhur k r).1 hr).2
  · rintro ⟨⟨_, h2⟩, h1⟩; exact ⟨h1, h2⟩

/-! ## ٨. المستعملُ والمهمل -/

/-- المستعملُ على مودَع `M`: مرخَّصٌ مشهودٌ فيه. -/
def Mustamal (M : List (List Nat)) (x : List Nat) : Prop := Murakhkhas x ∧ x ∈ M
/-- المهملُ على مودَع `M`: مرخَّصٌ لا شاهدَ له فيه. -/
def Muhmal (M : List (List Nat)) (x : List Nat) : Prop := Murakhkhas x ∧ x ∉ M

/-- **نفيُ النقيض:** كلُّ مرخَّصٍ مستعملٌ أو مهمل على المودَع، ولا يجتمعان. -/
theorem qisma (M : List (List Nat)) (x : List Nat) (h : Murakhkhas x) :
    (Muhmal M x ↔ ¬ Mustamal M x) ∧ (Mustamal M x ∨ Muhmal M x) := by
  by_cases hx : x ∈ M <;> simp [Mustamal, Muhmal, h, hx]

/-- **المهملُ معدود:** بحدّ الطول، المستعملُ والمهملُ معًا هما المرخَّصُ كلُّه عددًا. -/
theorem adad_ihmal (M : List (List Nat)) (n : Nat) :
    ((murakhkhasHatta n).filter fun x => decide (x ∈ M)).length +
      ((murakhkhasHatta n).filter fun x => !decide (x ∈ M)).length = (murakhkhasHatta n).length := by
  induction murakhkhasHatta n with
  | nil => rfl
  | cons a l ih => by_cases h : a ∈ M <;> simp_all <;> omega

/-- زيادةُ المعاجم لا تزيد المهمل: ما أُهمل على الأوسع مهملٌ على الأضيق. -/
theorem ihmal_yanqus (M M' : List (List Nat)) (h : ∀ x ∈ M, x ∈ M') (x : List Nat) (hx : Muhmal M' x) : Muhmal M x :=
  ⟨hx.1, fun hm => hx.2 (h x hm)⟩

/-- ولا يستنفد مودَعٌ منتهٍ المرخَّصَ: يبقى مهملٌ أبدًا. -/
theorem muhmal_abadan (M : List (List Nat)) : ∃ x, Muhmal M x :=
  Classical.byContradiction fun h => murakhkhas_ghayr_mutanahi
    ⟨M, fun x hx => Classical.byContradiction fun hm => h ⟨x, hx, hm⟩⟩

/-- والإهمالُ نسبيٌّ إلى المودَع: شاهدٌ واحدٌ يرفعه. -/
theorem ihmal_nisbi (M : List (List Nat)) (x : List Nat) (h : Muhmal M x) : Mustamal (x :: M) x :=
  ⟨h.1, by simp⟩

/-- **الفرضُ الذي يرفع الإهمالَ من المودَع إلى اللغة، ولا أضعفَ منه:** «ما لا شاهدَ له فغيرُ مستعملٍ في اللغة» ⟺ «كلُّ مستعملٍ في
اللغة مشهودٌ في المودَع» (استنفادُ المعاجم). -/
theorem ihmal_mutlaq_iff (Lugha : List Nat → Prop) (M : List (List Nat)) :
    (∀ x, Muhmal M x → ¬ Lugha x) ↔ ∀ x, Murakhkhas x → Lugha x → x ∈ M := by
  constructor
  · intro h x hx hl; exact Classical.byContradiction fun hm => h x ⟨hx, hm⟩ hl
  · intro h x hx hl; exact hx.2 (h x hx.1 hl)

/-! ## ٩. شاهد -/

/-- خمسةُ أوزانٍ بخلاياها: فَعَلَ، فَعُلَ، أَفْعَلَ، فَعَّلَ، فَاعَلَ (ألفاظُها في `Madlul.MizanSarfi.Wazn.lafz`). -/
def awzanShahid : List (List Khana) :=
  [[.asl 0 0, .asl 1 0, .asl 2 0], [.asl 0 0, .asl 1 1, .asl 2 0], [.zaid 0 0, .asl 0 3, .asl 1 0, .asl 2 0],
   [.asl 0 0, .asl 1 3, .asl 1 0, .asl 2 0], [.asl 0 0, .zaid 2 3, .asl 1 0, .asl 2 0]]

/-- السوابقُ: لا شيء، و«وَ»؛ واللواحقُ: لا شيء، و«تْ» التأنيث. -/
def sawabiqShahid : List (List Nat) := [[], [112]]
def lawahiqShahid : List (List Nat) := [[], [75]]

theorem awzanShahid_tamm : ∀ w ∈ awzanShahid, Tamm 3 w := by
  intro w hw i hi
  have : ∀ w ∈ awzanShahid, ∀ i ∈ List.range 3, ∃ h ∈ List.finRange 4, Khana.asl i h ∈ w := by decide
  obtain ⟨h, _, h2⟩ := this w hw i (List.mem_range.2 hi)
  exact ⟨h, h2⟩

/-- «وَكَاتَبَتْ»: اشتقاقٌ واحدٌ مسترجَع — سابقةُ الواو، ووزنُ فَاعَلَ، والجذرُ ك ت ب (8، 18، 26)، ولاحقةُ التاء — وهو مرخَّص.
و«كَتَبَ» كذلك؛ و«قَالْتُ» يمنعه القانون؛ وعددُ الاشتقاقات 487780. -/
theorem shahid_mufrad :
    istirja sawabiqShahid awzanShahid 3 lawahiqShahid [112, 32, 11, 72, 104, 75] =
      [([112], [.asl 0 0, .zaid 2 3, .asl 1 0, .asl 2 0], [8, 18, 26], [75])] ∧
    Fwaqf (run 0 [112, 32, 11, 72, 104, 75]) = true ∧
    istirja sawabiqShahid awzanShahid 3 lawahiqShahid [32, 72, 104] =
      [([], [.asl 0 0, .asl 1 0, .asl 2 0], [8, 18, 26], [])] ∧
    Fwaqf (run 0 [28, 11, 55, 73]) = false ∧
    (tawlid sawabiqShahid awzanShahid 3 lawahiqShahid).length = 487780 := by
  refine ⟨by decide +kernel, by decide, by decide +kernel, by decide, ?_⟩
  rw [adad_tawlid]; decide

end Jisr.TanahiMufrad
