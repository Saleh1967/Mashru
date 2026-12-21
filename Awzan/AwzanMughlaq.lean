import Awzan.AwzanKull

/-!
# حسابُ الـ116 مغلق، وكلُّ لفظٍ مكتوبٍ مغطًّى به — بالاستقراء التامّ على الخانات وعلى الكلمات

«مغلق» هنا خمسُ قضايا رياضيّةٍ مسمّاة، كلٌّ منها مبرهنةٌ لكلّ مدخل:

1. **الخانة** (`taqabul`، `badal_qawanin`، `tabdil_mughlaq`): ‎116 = 29 × 4‎ تقابلًا بلا زيادةٍ ولا نقص، وتغييرُ
   الحركة وتغييرُ الحامل وتبديلُ NABT↔SLGE لا تخرج عن الـ116.
2. **القانون** (`khatwa_mughlaqa`، `jary_mughlaq`): كلُّ حالةٍ وكلُّ رمزٍ — أيًّا كان — إلى حالةٍ من الـ97.
3. **المونويد** (`munoid_mughlaq`): أثرُ الكلمة دالّةٌ على الـ97، وأثرُ اللصق تركيبُ الأثرين؛ فصورُ الكلمات كلِّها
   مونويدٌ جزئيٌّ من مونويد التحويلات المنتهي: كلمةٌ بأيّ طولٍ قيمتُها في مجموعةٍ منتهية.
4. **العدّ** (`adad_tamm`، `mem_kalimat`، `kalimat_nodup`، `sadaa_eq`): لكلّ طول n، عددُ الكلمات المرخّصة من بين
   ‎116ⁿ‎ كلمةً يحسبه متّجهٌ من 97 عددًا يُبنى من سابقه؛ والأعدادُ 1–5 شاهدٌ (`adad_qiyam`).
5. **الوصل** (`wasl`، `jumla_hukm`): الفصلُ 116 يغلق الحسابَ على الجملة: حكمُ الجملة حكمُ كلماتها ووصلاتها، بقيدٍ
   واحدٍ مسمّى: بعد cvvc لا يأتي إلّا مِثلُ المُغلِق.

**والتغطية** (`kull_jumla`): كلُّ جملةٍ مكتوبةٍ — بأيّ عدد كلمات — كلُّ كلمةٍ منها مردودةٌ باسمها أو مقروءةٌ ليفًا
(`kull_lafz`)، ولكلّ اختيارٍ من قراءاتها حكمٌ يُحسب من الكلمات والوصلات وحدها، بالاستقراء على عدد الكلمات.

## ما ليس مغلقًا، بأسمائه

* **اللصقُ بلا فصل** (`lasq_la_yughliq`): «أَجْ» و«شَعُ» مرخّصتان، و«أَجْشَعُ» ميتةٌ بقناع التنافر.
* **الوصلُ بعد cvvc بغير المِثل** (`wasl_cvvc`): «قَالْ» ثمّ «بَ» ميت، و«قَالْ» ثمّ «لَهُ» حيّ.
* **لا ابتداءَ بساكنٍ بعد أيّ كلمة** (`fasl_la_sakin`): فالشدّةُ المكتوبةُ أوّلَ الكلمة إدغامًا من سابقتها لا يرخّصها
  القانونُ في الجملة أيضًا — دَينُ قانونٍ لا دَينُ قارئ.
* **«عُدْتُمْ»** (`udtum_mayyit`): ميتةٌ بقناع التنافر، كما في أوزان 22.

## ما لا يُبرهَن (م17)

أنّ كلَّ لفظٍ عربيٍّ مرخَّص: ليس قضيّةً رياضيّة، والشواهدُ المسمّاة أعلاه تنقضه للقانون الحاليّ.
-/

set_option autoImplicit false
set_option maxRecDepth 200000
set_option maxHeartbeats 400000000

namespace AwzanMughlaq

open AwzanQanun AwzanQawanin AwzanTayy AwzanKull

/-! ## ١. الخانة: 116 = 29 × 4 تقابلًا، والعمليّاتُ عليها مغلقة -/

def khana (c : Fin 29) (v : Fin 4) : Fin 116 :=
  ⟨4 * c.val + v.val, by have := c.isLt; have := v.isLt; omega⟩

def hamil (a : Fin 116) : Fin 29 := ⟨a.val / 4, by have := a.isLt; omega⟩

def haraka (a : Fin 116) : Fin 4 := ⟨a.val % 4, Nat.mod_lt _ (by decide)⟩

theorem hamil_khana (c : Fin 29) (v : Fin 4) : hamil (khana c v) = c := by
  apply Fin.ext; simp only [hamil, khana]; have := v.isLt; omega

theorem haraka_khana (c : Fin 29) (v : Fin 4) : haraka (khana c v) = v := by
  apply Fin.ext; simp only [haraka, khana]; have := v.isLt; omega

theorem khana_tahlil (a : Fin 116) : khana (hamil a) (haraka a) = a := by
  apply Fin.ext; simp only [khana, hamil, haraka]; omega

/-- **التقابل**: كلُّ زوجٍ (حامل، حركة) خانةٌ واحدة، وكلُّ خانةٍ زوجٌ واحد — لا زيادة ولا نقص. -/
theorem taqabul :
    (∀ c v, hamil (khana c v) = c ∧ haraka (khana c v) = v) ∧
    (∀ a, khana (hamil a) (haraka a) = a) ∧
    (∀ c d v w, khana c v = khana d w → c = d ∧ v = w) := by
  refine ⟨fun c v => ⟨hamil_khana c v, haraka_khana c v⟩, khana_tahlil, ?_⟩
  intro c d v w h
  refine ⟨?_, ?_⟩
  · have := congrArg hamil h; rwa [hamil_khana, hamil_khana] at this
  · have := congrArg haraka h; rwa [haraka_khana, haraka_khana] at this

/-- تغييرُ الحركة مع حفظ الحامل (الإعلالُ بالحركة)، وتغييرُ الحامل مع حفظ الحركة (الإبدال). -/
def badalHaraka (a : Fin 116) (v : Fin 4) : Fin 116 := khana (hamil a) v
def badalHamil (a : Fin 116) (c : Fin 29) : Fin 116 := khana c (haraka a)

/-- **العمليّتان مغلقتان ومستقلّتان**: كلٌّ تحفظ ما لا تغيّره، والثانيةُ تمحو الأولى، وتطبيقُ القيمة نفسها لا يغيّر،
والعمليّتان تتبادلان. -/
theorem badal_qawanin (a : Fin 116) (v w : Fin 4) (c d : Fin 29) :
    hamil (badalHaraka a v) = hamil a ∧ haraka (badalHaraka a v) = v ∧
    badalHaraka (badalHaraka a v) w = badalHaraka a w ∧ badalHaraka a (haraka a) = a ∧
    hamil (badalHamil a c) = c ∧ haraka (badalHamil a c) = haraka a ∧
    badalHamil (badalHamil a c) d = badalHamil a d ∧ badalHamil a (hamil a) = a ∧
    badalHaraka (badalHamil a c) v = badalHamil (badalHaraka a v) c := by
  simp [badalHaraka, badalHamil, hamil_khana, haraka_khana, khana_tahlil]

/-- **تبديلُ NABT ↔ SLGE** تبديلٌ تامٌّ للـ116، معكوسُه من الجهتين، ويحفظ الحركة. -/
theorem tabdil_mughlaq : ∀ a : Fin 116,
    toSlge a.val < 116 ∧ fromSlge a.val < 116 ∧ fromSlge (toSlge a.val) = a.val ∧
    toSlge (fromSlge a.val) = a.val ∧ toSlge a.val % 4 = a.val % 4 := by
  decide +kernel

/-! ## ٢. القانونُ مغلق، والتشغيلُ فعلُ مونويدٍ في مونويدٍ منتهٍ -/

/-- **كلُّ حالةٍ وكلُّ رمزٍ أيًّا كان إلى حالةٍ من الـ97**، لكلّ قناع. -/
theorem khatwa_mughlaqa (cf : Nat → Nat → Bool) (q a : Nat) : rawStepC cf q a < 97 :=
  Nat.lt_succ_of_le (stepC_le cf q a)

theorem jary_mughlaq (cf : Nat → Nat → Bool) (q : Nat) (hq : q < 97) (w : List Nat) :
    runC cf q w < 97 := by
  induction w generalizing q with
  | nil => exact hq
  | cons a w ih => exact ih _ (khatwa_mughlaqa cf q a)

/-- أثرُ الكلمة: دالّةٌ على الحالات الـ97. -/
def athar (cf : Nat → Nat → Bool) (w : List Nat) (q : Fin 97) : Fin 97 :=
  ⟨runC cf q.val w, jary_mughlaq cf q.val q.isLt w⟩

theorem athar_nil (cf : Nat → Nat → Bool) : athar cf [] = id := by
  funext q; apply Fin.ext; rfl

theorem athar_append (cf : Nat → Nat → Bool) (u v : List Nat) :
    athar cf (u ++ v) = athar cf v ∘ athar cf u := by
  funext q; apply Fin.ext; simp only [athar, Function.comp, runC_append]

theorem athar_foldr (cf : Nat → Nat → Bool) :
    ∀ w : List Nat, athar cf w = (w.map fun a => athar cf [a]).foldr (fun f g => g ∘ f) id
  | [] => athar_nil cf
  | a :: w => by
    rw [show a :: w = [a] ++ w from rfl, athar_append, athar_foldr cf w]
    rfl

/-- **المونويد**: الكلمةُ الفارغة أثرُها الهويّة، وتركيبُ أثرين أثرُ اللصق، وأثرُ كلّ كلمةٍ — بأيّ طول — تركيبُ آثار
خاناتها؛ فكلُّ الآثار في مونويد الدوالّ على 97 حالة، وهو منتهٍ. -/
theorem munoid_mughlaq (cf : Nat → Nat → Bool) :
    athar cf [] = id ∧ (∀ u v, athar cf v ∘ athar cf u = athar cf (u ++ v)) ∧
    (∀ w, athar cf w = (w.map fun a => athar cf [a]).foldr (fun f g => g ∘ f) id) :=
  ⟨athar_nil cf, fun u v => (athar_append cf u v).symm, athar_foldr cf⟩

/-! ## ٣. العدُّ التامّ لكلّ طول -/

/-- الخاناتُ الـ116 بدائلَ لموضعٍ واحد. -/
def kull116 : List (List Nat) := (List.range 116).map (fun a => [a])

theorem kull116_mem (u : List Nat) (h : u ∈ kull116) : ∃ a, a < 116 ∧ u = [a] := by
  simp only [kull116, List.mem_map, List.mem_range] at h
  obtain ⟨a, ha, rfl⟩ := h
  exact ⟨a, ha, rfl⟩

/-- **كلماتُ الطول n** هي بالضبط كلُّ قائمةٍ طولُها n من خاناتٍ دون 116. -/
theorem mem_kalimat : ∀ (n : Nat) (w : List Nat),
    w ∈ expand (List.replicate n kull116) ↔ w.length = n ∧ ∀ a ∈ w, a < 116
  | 0, w => by
    cases w with
    | nil => simp [expand]
    | cons a w => simp [expand]
  | n + 1, w => by
    simp only [List.replicate_succ, expand, List.mem_flatMap, List.mem_map]
    constructor
    · rintro ⟨u, hu, v, hv, rfl⟩
      obtain ⟨a, ha, rfl⟩ := kull116_mem u hu
      obtain ⟨hl, hc⟩ := (mem_kalimat n v).mp hv
      refine ⟨by simp [hl], ?_⟩
      intro b hb
      simp only [List.singleton_append, List.mem_cons] at hb
      rcases hb with rfl | hb
      · exact ha
      · exact hc b hb
    · rintro ⟨hl, hc⟩
      cases w with
      | nil => simp at hl
      | cons a v =>
        refine ⟨[a], ?_, v, (mem_kalimat n v).mpr ⟨by simpa using hl, fun b hb => hc b (by simp [hb])⟩, rfl⟩
        simp only [kull116, List.mem_map, List.mem_range]
        exact ⟨a, hc a (by simp), rfl⟩

theorem kull116_nodup : kull116.Nodup := by decide +kernel

/-- **ولا تكرار**: كلُّ كلمةٍ تُعدّ مرّةً واحدة. -/
theorem kalimat_nodup : ∀ n : Nat, (expand (List.replicate n kull116)).Nodup
  | 0 => by simp [expand]
  | n + 1 => by
    simp only [List.replicate_succ, expand]
    rw [List.nodup_iff_pairwise_ne, List.pairwise_flatMap]
    constructor
    · intro u _
      rw [List.pairwise_map]
      exact List.Pairwise.imp (fun h e => h (List.append_cancel_left e))
        ((List.nodup_iff_pairwise_ne).mp (kalimat_nodup n))
    · refine List.Pairwise.imp_of_mem ?_ ((List.nodup_iff_pairwise_ne).mp kull116_nodup)
      intro u u' hu hu' hne x hx y hy e
      obtain ⟨a, _, rfl⟩ := kull116_mem u hu
      obtain ⟨b, _, rfl⟩ := kull116_mem u' hu'
      obtain ⟨v, _, rfl⟩ := List.mem_map.mp hx
      obtain ⟨v', _, rfl⟩ := List.mem_map.mp hy
      simp only [List.singleton_append, List.cons.injEq] at e
      exact hne (by rw [e.1])

/-- **العدُّ التامّ**: العدُّ الخلفيّ على الخانات الـ116 في n موضعًا يساوي عددَ الكلمات المرخّصة من بين كلّ كلمات
الطول n، لكلّ n ولكلّ حالةٍ ولكلّ قناعٍ ولكلّ ختم (لازمُ `bwd_exact`؛ ويطابق `continuations_exact` في أوزان 21). -/
theorem adad_tamm (fin : Nat → Bool) (cf : Nat → Nat → Bool) (n q : Nat) :
    bwd fin cf (List.replicate n kull116) q =
      (expand (List.replicate n kull116)).countP (fun w => fin (runC cf q w)) :=
  bwd_exact fin cf _ q

/-- خطوةُ المتّجه: لكلّ حالةٍ مجموعُ قيم ما تنتقل إليه بالخانات الـ116. -/
def tick (cf : Nat → Nat → Bool) (v : List Nat) : List Nat :=
  (List.range 97).map (fun q => ((List.range 116).map (fun a => v.getD (rawStepC cf q a) 0)).sum)

/-- متّجهُ الأعداد للطول n: 97 عددًا، كلٌّ من سابقه. -/
def sadaa (cf : Nat → Nat → Bool) (fin : Nat → Bool) : Nat → List Nat
  | 0 => (List.range 97).map (fun q => if fin q then 1 else 0)
  | n + 1 => tick cf (sadaa cf fin n)

theorem getD_range_map (f : Nat → Nat) (q : Nat) (hq : q < 97) :
    ((List.range 97).map f).getD q 0 = f q := by
  simp [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hq]

/-- **المتّجه هو العدُّ**: قيمتُه عند كلّ حالةٍ عددُ تتمّاتها المرخّصة بطول n، بالاستقراء على n. -/
theorem sadaa_eq (cf : Nat → Nat → Bool) (fin : Nat → Bool) :
    ∀ (n q : Nat), q < 97 → (sadaa cf fin n).getD q 0 = bwd fin cf (List.replicate n kull116) q
  | 0, q, hq => by
    rw [sadaa, getD_range_map _ q hq]; rfl
  | n + 1, q, hq => by
    rw [sadaa, tick, getD_range_map _ q hq, List.replicate_succ]
    simp only [bwd, kull116, List.map_map]
    apply congrArg List.sum
    apply List.map_congr_left
    intro a _
    simp only [Function.comp]
    exact sadaa_eq cf fin n _ (khatwa_mughlaqa cf q a)

/-- **الأعدادُ شاهدًا** للأطوال 1–5، وقفًا ووصلًا. -/
theorem adad_qiyam :
    ((List.range 6).map fun n => (sadaa conflict finalWasl n).getD 0 0) =
      [0, 84, 9436, 987840, 104650672, 11059529712] ∧
    ((List.range 6).map fun n => (sadaa conflict finalWaqf n).getD 0 0) =
      [0, 84, 9436, 1052128, 110116720, 11666282992] := by
  decide +kernel

/-! ## ٤. الوصلُ بين الكلمات -/

/-- حالاتُ الكلمة: ما تبلغه الخاناتُ من البداية بلا فصل — ليست 5 ولا 37…66. -/
def kalimiyya (q : Nat) : Bool := decide (q < 97 ∧ q ≠ 5 ∧ ¬(37 ≤ q ∧ q ≤ 66))

theorem kalimiyya_F : ∀ q : Fin 97, ∀ a : Fin 116,
    kalimiyya q.val = true → kalimiyya (rawStepF q.val a.val) = true := by
  decide +kernel

theorem kalimiyya_step (cf : Nat → Nat → Bool) (q a : Nat) (hq : kalimiyya q = true) (ha : a < 116) :
    kalimiyya (rawStepC cf q a) = true := by
  have hq97 : q < 97 := by
    unfold kalimiyya at hq; simp only [decide_eq_true_eq] at hq; exact hq.1
  unfold rawStepC
  split
  · decide
  · exact kalimiyya_F ⟨q, hq97⟩ ⟨a, ha⟩ hq

theorem kalimiyya_run (cf : Nat → Nat → Bool) :
    ∀ (w : List Nat) (q : Nat), kalimiyya q = true → (∀ a ∈ w, a < 116) → kalimiyya (runC cf q w) = true
  | [], _, hq, _ => hq
  | a :: w, q, hq, hw =>
    kalimiyya_run cf w _ (kalimiyya_step cf q a hq (hw a (by simp))) (fun b hb => hw b (by simp [hb]))

theorem stepC_fasl (cf : Nat → Nat → Bool) (q : Nat) : rawStepC cf q 116 = rawStepF q 116 := by
  have hm : maskBranch q 116 = false := by unfold maskBranch; simp
  unfold rawStepC; rw [hm]; simp only [Bool.false_and, Bool.false_eq_true, ↓reduceIte]

/-- **الفصلُ بعد الكلمة** ثلاثةُ أحوال: بعد مقطعٍ تامٍّ غيرِ cvvc إلى 37، وبعد cvvc إلى إدغامٍ معلّق، وبعد ما سواهما موت؛
والأوّلان وحدهما نهايتا وصل. -/
theorem fasl_kalimi : ∀ q : Fin 97, kalimiyya q.val = true →
    ((1 ≤ q.val ∧ q.val ≤ 4 ∨ 67 ≤ q.val ∧ q.val < 96) → rawStepF q.val 116 = 37 ∧ finalWasl q.val = true) ∧
    (6 ≤ q.val ∧ q.val < 35 → rawStepF q.val 116 = q.val + 32 ∧ finalWasl q.val = true) ∧
    (¬(1 ≤ q.val ∧ q.val ≤ 4 ∨ 67 ≤ q.val ∧ q.val < 96) → ¬(6 ≤ q.val ∧ q.val < 35) →
      rawStepF q.val 116 = 96 ∧ finalWasl q.val = false) := by
  decide +kernel

/-- الحالةُ 37 هي البدايةُ بعينها لكلّ رمز. -/
theorem bidaya37F : ∀ a : Fin 117, rawStepF 37 a.val = rawStepF 0 a.val := by decide +kernel

theorem bidaya37 (cf : Nat → Nat → Bool) (a : Nat) : rawStepC cf 37 a = rawStepC cf 0 a := by
  have m1 : maskBranch 37 a = false := by unfold maskBranch; simp
  have m0 : maskBranch 0 a = false := by unfold maskBranch; simp
  unfold rawStepC; rw [m1, m0]; simp only [Bool.false_and, Bool.false_eq_true, ↓reduceIte]
  by_cases ha : a < 117
  · exact bidaya37F ⟨a, ha⟩
  · have e1 : rawStepF 37 a = 96 := by unfold rawStepF; simp [show 117 ≤ a by omega]
    have e0 : rawStepF 0 a = 96 := by unfold rawStepF; simp [show 117 ≤ a by omega]
    rw [e1, e0]

/-- **الإدغامُ المعلّق**: بعد cvvc والفصل لا يحيا إلّا مِثلُ المُغلِق متحرّكًا، وحينئذٍ كالبداية. -/
theorem muallaqF : ∀ q : Fin 35, 6 ≤ q.val → ∀ a : Fin 117,
    rawStepF (q.val + 32) a.val = (if a.val / 4 = q.val - 6 ∧ a.val % 4 < 3 then rawStepF 0 a.val else 96) := by
  decide +kernel

theorem muallaq (cf : Nat → Nat → Bool) (q : Nat) (hq : 6 ≤ q ∧ q < 35) (a : Nat) :
    rawStepC cf (q + 32) a = (if a / 4 = q - 6 ∧ a % 4 < 3 then rawStepC cf 0 a else 96) := by
  have m1 : maskBranch (q + 32) a = false := by unfold maskBranch; simp; omega
  have m0 : maskBranch 0 a = false := by unfold maskBranch; simp
  unfold rawStepC; rw [m1, m0]; simp only [Bool.false_and, Bool.false_eq_true, ↓reduceIte]
  by_cases ha : a < 117
  · exact muallaqF ⟨q, hq.2⟩ hq.1 ⟨a, ha⟩
  · have e1 : rawStepF (q + 32) a = 96 := by unfold rawStepF; simp [show 117 ≤ a by omega]
    have h2 : ¬ (a / 4 = q - 6 ∧ a % 4 < 3) := by omega
    rw [e1, if_neg h2]

/-- شرطُ الوصل: بعد cvvc لا يأتي إلّا مِثلُ المُغلِق، وما سواه حرّ. -/
def waslOK (q : Nat) (w : List Nat) : Bool :=
  !(decide (6 ≤ q ∧ q < 35)) || (w.head?.map (· / 4) == some (q - 6))

/-- **مبرهنةُ الوصل**: حكمُ «كلمةٍ ثمّ فصلٍ ثمّ ما بعده» = وصليّةُ الكلمة ∧ شرطُ الوصل ∧ حكمُ ما بعده من البداية —
لكلّ قناعٍ ولكلّ ختمٍ يُميت البدايةَ والموتَ وحالاتِ الفصل. -/
theorem wasl (cf : Nat → Nat → Bool) (fin : Nat → Bool)
    (h0 : fin 0 = false) (h96 : fin 96 = false) (hm : ∀ q, 37 ≤ q → q ≤ 66 → fin q = false)
    (w1 w2 : List Nat) (hw1 : ∀ a ∈ w1, a < 116) :
    fin (runC cf 0 (w1 ++ 116 :: w2)) =
      (finalWasl (runC cf 0 w1) && waslOK (runC cf 0 w1) w2 && fin (runC cf 0 w2)) := by
  rw [runC_append]
  have hk : kalimiyya (runC cf 0 w1) = true := kalimiyya_run cf w1 0 (by decide) hw1
  generalize runC cf 0 w1 = q at hk ⊢
  have hq97 : q < 97 := by
    unfold kalimiyya at hk; simp only [decide_eq_true_eq] at hk; exact hk.1
  obtain ⟨hA, hB, hC⟩ := fasl_kalimi ⟨q, hq97⟩ hk
  show fin (runC cf (rawStepC cf q 116) w2) = _
  rw [stepC_fasl]
  by_cases A : (1 ≤ q ∧ q ≤ 4 ∨ 67 ≤ q ∧ q < 96)
  · obtain ⟨e, fw⟩ := hA A
    have wo : waslOK q w2 = true := by
      unfold waslOK
      have : ¬ (6 ≤ q ∧ q < 35) := by omega
      simp [this]
    rw [e, fw, wo, Bool.true_and, Bool.true_and]
    cases w2 with
    | nil => show fin 37 = fin 0; rw [h0, hm 37 (by omega) (by omega)]
    | cons a w =>
      show fin (runC cf (rawStepC cf 37 a) w) = fin (runC cf (rawStepC cf 0 a) w)
      rw [bidaya37]
  · by_cases B : (6 ≤ q ∧ q < 35)
    · obtain ⟨e, fw⟩ := hB B
      rw [e, fw, Bool.true_and]
      cases w2 with
      | nil =>
        have : waslOK q [] = false := by unfold waslOK; simp [B]
        rw [this, Bool.false_and]
        exact hm (q + 32) (by omega) (by omega)
      | cons a w =>
        show fin (runC cf (rawStepC cf (q + 32) a) w) = (waslOK q (a :: w) && fin (runC cf (rawStepC cf 0 a) w))
        rw [muallaq cf q B a]
        by_cases c1 : a / 4 = q - 6
        · by_cases c2 : a % 4 < 3
          · rw [if_pos ⟨c1, c2⟩]
            have : waslOK q (a :: w) = true := by unfold waslOK; simp [c1]
            rw [this, Bool.true_and]
          · rw [if_neg (fun h => c2 h.2), runC_dead, h96]
            have hs : rawStepC cf 0 a = 96 := by
              have hc : a / 4 < 29 := by omega
              have := ibtida_no_sukun cf ⟨0, by omega⟩ ⟨a / 4, hc⟩ (Or.inl rfl)
              have ea : 4 * (a / 4) + 3 = a := by omega
              simpa [ea] using this
            rw [hs, runC_dead, h96, Bool.and_false]
        · rw [if_neg (fun h => c1 h.1), runC_dead, h96]
          have : waslOK q (a :: w) = false := by unfold waslOK; simp [B, c1]
          rw [this, Bool.false_and]
    · obtain ⟨e, fw⟩ := hC A B
      rw [e, fw, runC_dead, h96, Bool.false_and, Bool.false_and]

/-! ## ٥. الجملةُ بالاستقراء التامّ على عدد كلماتها -/

/-- الجملة: كلماتٌ بينها الفصلُ 116. -/
def jumla : List (List Nat) → List Nat
  | [] => []
  | [w] => w
  | w :: w' :: ws => w ++ 116 :: jumla (w' :: ws)

/-- حكمُ الجملة من كلماتها ووصلاتها وحدها. -/
def hukmJumla (cf : Nat → Nat → Bool) (fin : Nat → Bool) : List (List Nat) → Bool
  | [] => fin 0
  | [w] => fin (runC cf 0 w)
  | w :: w' :: ws => finalWasl (runC cf 0 w) && waslOK (runC cf 0 w) w' && hukmJumla cf fin (w' :: ws)

theorem waslOK_jumla (q : Nat) (w' : List Nat) (ws : List (List Nat)) :
    waslOK q (jumla (w' :: ws)) = waslOK q w' := by
  cases ws with
  | nil => rfl
  | cons w'' ws =>
    cases w' with
    | nil =>
      show waslOK q (116 :: jumla (w'' :: ws)) = waslOK q []
      unfold waslOK
      by_cases B : 6 ≤ q ∧ q < 35
      · have : ¬ (29 = q - 6) := by omega
        simp [B, this]
      · simp [B]
    | cons a w => rfl

/-- **حكمُ الجملة بالاستقراء على عدد كلماتها**: لكلّ جملةٍ بأيّ عددٍ من الكلمات، حكمُها حكمُ كلماتها ووصلاتها. -/
theorem jumla_hukm (cf : Nat → Nat → Bool) (fin : Nat → Bool)
    (h0 : fin 0 = false) (h96 : fin 96 = false) (hm : ∀ q, 37 ≤ q → q ≤ 66 → fin q = false) :
    ∀ ws : List (List Nat), (∀ w ∈ ws, ∀ a ∈ w, a < 116) →
      fin (runC cf 0 (jumla ws)) = hukmJumla cf fin ws
  | [], _ => by rw [jumla, hukmJumla]; rfl
  | [_], _ => rfl
  | w :: w' :: ws, h => by
    show fin (runC cf 0 (w ++ 116 :: jumla (w' :: ws))) =
      (finalWasl (runC cf 0 w) && waslOK (runC cf 0 w) w' && hukmJumla cf fin (w' :: ws))
    rw [wasl cf fin h0 h96 hm w _ (h w (by simp)), waslOK_jumla,
      jumla_hukm cf fin h0 h96 hm (w' :: ws) (fun v hv => h v (by simp [hv]))]

/-- الختمان المعهودان يحقّقان الشرط. -/
theorem khatm_shurut :
    (finalWasl 0 = false ∧ finalWasl 96 = false ∧ ∀ q, 37 ≤ q → q ≤ 66 → finalWasl q = false) ∧
    (finalWaqf 0 = false ∧ finalWaqf 96 = false ∧ ∀ q, 37 ≤ q → q ≤ 66 → finalWaqf q = false) := by
  refine ⟨⟨by decide, by decide, ?_⟩, ⟨by decide, by decide, ?_⟩⟩
  · intro q h1 h2; unfold finalWasl; simp only [decide_eq_false_iff_not]; omega
  · intro q h1 h2
    unfold finalWaqf finalWasl
    have a : ¬ (q = 35) := by omega
    have b : ¬ (q = 36) := by omega
    simp only [Bool.or_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne, ne_eq]
    exact ⟨⟨by omega, a⟩, b⟩

/-! ## ٦. التغطية: كلُّ جملةٍ مكتوبةٍ مغطّاةٌ بالحساب المغلق -/

theorem qiraa_khanat (t : List Nat) (F : List (List (List Nat))) (h : alts t = some F) (w : List Nat)
    (hw : w ∈ expand (slge F)) : ∀ a ∈ w, a < 116 := by
  intro a ha
  obtain ⟨A, hA, o, ho, hao⟩ := mem_expand_cell (slge F) w hw a ha
  exact slge_lt F (fun A hA => (alts_salim t F h A hA).2) A hA o ho a hao

/-- **كلُّ لفظٍ مكتوبٍ مغطًّى بالحساب المغلق**، كلمةً وجملة:
* كلُّ كلمةٍ مكتوبةٍ — أيًّا كانت — مردودةٌ باسم سببها إذا وفقط إذا لم تُقرأ؛
* وكلُّ قراءةٍ لها قائمةُ خاناتٍ دون 116، فقيمتُها حالةٌ من الـ97 تحت الحساب؛
* وكلُّ جملةٍ — بأيّ عدد كلمات — حكمُها لكلّ اختيارٍ من قراءات كلماتها حكمُ الكلمات والوصلات وحدها. -/
theorem kull_jumla (fin : Nat → Bool)
    (h0 : fin 0 = false) (h96 : fin 96 = false) (hm : ∀ q, 37 ≤ q → q ≤ 66 → fin q = false) :
    (∀ t : List Nat, alts t = none ↔ radd t ≠ none) ∧
    (∀ t F, alts t = some F → ∀ w ∈ expand (slge F), (∀ a ∈ w, a < 116) ∧ runC conflict 0 w < 97) ∧
    ∀ ps : List (List Nat × List Nat), (∀ p ∈ ps, ∃ F, alts p.1 = some F ∧ p.2 ∈ expand (slge F)) →
      fin (runC conflict 0 (jumla (ps.map Prod.snd))) = hukmJumla conflict fin (ps.map Prod.snd) := by
  refine ⟨radd_iff, fun t F h w hw => ⟨qiraa_khanat t F h w hw, jary_mughlaq conflict 0 (by decide) w⟩, ?_⟩
  intro ps hp
  apply jumla_hukm conflict fin h0 h96 hm
  intro w hw
  obtain ⟨p, hp', rfl⟩ := List.mem_map.mp hw
  obtain ⟨F, hF, hmem⟩ := hp p hp'
  exact qiraa_khanat p.1 F hF p.2 hmem

/-! ## ٧. ما ليس مغلقًا، بأسمائه (`decide` على الشاهد) -/

def slgeW (w : List Nat) : List Nat := w.map toSlge

/-- **اللصقُ بلا فصلٍ لا يحفظ الترخيص**: «أَجْ» و«شَعُ» نهايتا وصل، و«أَجْشَعُ» ميتة (ج وش من مجموعةٍ واحدة). -/
theorem lasq_la_yughliq :
    finalWasl (runC conflict 0 (slgeW [112, 19])) = true ∧
    finalWasl (runC conflict 0 (slgeW [48, 69])) = true ∧
    runC conflict 0 (slgeW [112, 19] ++ slgeW [48, 69]) = 96 := by decide

/-- **بعد cvvc لا يأتي إلّا المِثل**: «قَالْ» ثمّ «بَ» ميت، و«قَالْ» ثمّ «لَهُ» حيّ، في الجملة. -/
theorem wasl_cvvc :
    finalWasl (runC conflict 0 (slgeW [80, 3, 91])) = true ∧ finalWasl (runC conflict 0 (slgeW [4])) = true ∧
    runC conflict 0 (jumla [slgeW [80, 3, 91], slgeW [4]]) = 96 ∧
    finalWasl (runC conflict 0 (jumla [slgeW [80, 3, 91], slgeW [88, 101]])) = true := by decide

/-- **لا ابتداءَ بساكنٍ بعد أيّ كلمة**، لكلّ حالةٍ ولكلّ قناع. -/
theorem fasl_la_sakin (cf : Nat → Nat → Bool) (q : Nat) (c : Fin 29) (w : List Nat) :
    runC cf q (116 :: (4 * c.val + 3) :: w) = 96 := by
  show runC cf (rawStepC cf (rawStepC cf q 116) (4 * c.val + 3)) w = 96
  rw [stepC_fasl]
  have hr : rawStepF q 116 = 96 ∨ (37 ≤ rawStepF q 116 ∧ rawStepF q 116 < 67) := by
    unfold rawStepF
    by_cases h96 : 96 ≤ q
    · simp [h96]
    · simp only [h96, show ¬ (117 ≤ 116) by decide, or_false, if_false, if_true]
      split
      · right; omega
      · split
        · right; omega
        · left; rfl
  rcases hr with h | ⟨h1, h2⟩
  · rw [h]
    have : rawStepC cf 96 (4 * c.val + 3) = 96 := by
      unfold rawStepC rawStepF; simp [maskBranch]
    rw [this, runC_dead]
  · rw [ibtida_no_sukun cf ⟨rawStepF q 116, h2⟩ c (Or.inr h1), runC_dead]

/-- **«عُدْتُمْ»** ميتةٌ بقناع التنافر (الدال قبل التاء)، كما في `Awzan22.Link.rejected_literal`. -/
theorem udtum_mayyit : runC conflict 0 (slgeW [69, 31, 9, 95]) = 96 := by decide

end AwzanMughlaq

#print axioms AwzanMughlaq.taqabul
#print axioms AwzanMughlaq.badal_qawanin
#print axioms AwzanMughlaq.tabdil_mughlaq
#print axioms AwzanMughlaq.khatwa_mughlaqa
#print axioms AwzanMughlaq.jary_mughlaq
#print axioms AwzanMughlaq.munoid_mughlaq
#print axioms AwzanMughlaq.mem_kalimat
#print axioms AwzanMughlaq.kalimat_nodup
#print axioms AwzanMughlaq.adad_tamm
#print axioms AwzanMughlaq.sadaa_eq
#print axioms AwzanMughlaq.adad_qiyam
#print axioms AwzanMughlaq.wasl
#print axioms AwzanMughlaq.jumla_hukm
#print axioms AwzanMughlaq.khatm_shurut
#print axioms AwzanMughlaq.kull_jumla
#print axioms AwzanMughlaq.lasq_la_yughliq
#print axioms AwzanMughlaq.wasl_cvvc
#print axioms AwzanMughlaq.fasl_la_sakin
#print axioms AwzanMughlaq.udtum_mayyit
