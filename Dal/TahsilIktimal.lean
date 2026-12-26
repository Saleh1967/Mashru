import Dal.Tahsil

/-!
# اكتمالُ التحصيل: القائمتان المغلقتان، وتسميةُ الليف، وترتيبُ العلامات

**الطلب.** قولُ المالك 2026-12-26 (20:30) على جواب 20:21: «قائمتا P وF المغلقتان مبرهنةً، وتسميةُ الليف في Sinf: إن أذنتَ كتبتُهما مع جسر»
— أذن. فهنا على `Dal.Tahsil.tasnif` (الإصدارُ الثالث من قواعد التحصيل) بلا تعديلٍ فيه:

**§١ القائمتان المغلقتان.** أسماءُ القواعد المعلَّقة عشرٌ (`asmaP`) وأسبابُ الفساد ثمانيةٌ (`asbabF`)، ولا يُخرج `tasnif` معلَّقًا إلّا باسمٍ
من الأولى (`P_mughlaq`) ولا فاسدًا إلّا بسببٍ من الثانية (`F_mughlaq`)؛ والبرهانُ على كلّ فرعٍ من فروع `tasnifRas` ومساعداته. ولكلّ اسمٍ
من العشرة شاهدٌ يُخرجه (`shawahidP`)، ولسبعةٍ من الثمانية شاهد (`shawahidF`)؛ و«خلل داخلي» حراسةٌ في أربعة مساعداتٍ لا يبلغها مدخلٌ بقراءة
البنّاء (كلُّ استدعاءٍ لها بعد فحص `hamilOf`)، ولم يُبرهَن عدمُ بلوغها.

**§٢ تسميةُ الليف.** أصنافُ الترخيص ستّةَ عشرَ منشئًا في `Sinf` (`sinf_mughlaq`)؛ وليفُ الصنف ما يعنيه `SahihL` (`Lif`): كلُّ مقطعٍ رُخِّص بصنفٍ
وخلايا فهو في ليف صنفه (`fi_lif`، على `tasnif_salim`)، فالصنفُ اسمُ الليف الذي أُخذت منه الخلايا، لا وسمٌ فوقها.

**§٣ ترتيبُ العلامات لا يُقرأ.** الحكمُ على المقطع لا يتغيّر بتبديل ترتيب علاماته (`tasnifRas_perm`، `tasnif_perm`: لكلّ سياقٍ ورأسٍ وقائمتي
علاماتٍ إحداهما تبديلٌ للأخرى)؛ لأنّ `tasnifRas` لا يقرأ من العلامات إلّا خلوَّها وعدَّها واحتواءَها، ورأسَ ما تصفّيه منها حركةً أو تنوينًا
— ولا يبلغ الرأسَ إلّا وقد ردّ «علامتين متعارضتين»، فما يصفّيه واحدٌ على الأكثر (`head?_filterMap_perm`). والشدّةُ مع الحركة بأيّ ترتيبٍ
كُتبتا حكمٌ واحد (`shadda_haraka_tartib` على الشاهد).

**الوسم.** «لكلّ»: `P_mughlaq`، `F_mughlaq`، `tasnif_mughlaq`، `tasnifRas_mughlaq`، `mughlaq_ite`، مساعداتُها الثماني، `sinf_mughlaq`، `fi_lif`، `any_perm`، `mutaarida_perm`،
`length_filterMap_le_filter`، `length_le_one_of_mutaarida`، `perm_eq_of_length_le_one`، `head?_filterMap_perm`، `beq_singleton_perm`،
`halaAlama_harakaB`، `tanwinHala_harakaB`، `alifTanwin_perm`، `alifJamaa_perm`، `alifWasl_perm`، `shaddaBilaHaraka_perm`، `shaddaAwwal_perm`، `taOf_perm`، `maqsuraOf_perm`، `tanwinOf_perm`، `shaddaIbtidaOf_perm`، `harfHarakaOf_perm`، `tasnifRas_perm`،
`tasnif_perm`؛ و«على الشاهد»: `shawahidP`، `shawahidF`، `shadda_haraka_tartib`. ومسلّماتُها من الثلاث (`Audit.lean`).

**الحدّ.** القوائمُ مغلقةٌ على الشفرة كما هي، وتغييرُ `tasnif` يغيّرها؛ و«خلل داخلي» بلا شاهدٍ ولا برهانِ غياب؛ وترتيبُ العلامات في مقاطع السياق
(`sabiq`، `lahiq`) لم يُبحث: فيها مقارناتٌ بقائمةٍ واحدة (`['و', '\u0652']`، `['ا', '\u064B']`) لا تتبدّل.
-/

namespace Dal.TahsilIktimal

open Dal.Tahsil

/-! ## ١. القائمتان المغلقتان -/

/-- أسماءُ القواعد المعلَّقة العشر، كما يُخرجها `tasnif` (`Dal/Tahsil.lean`). -/
def asmaP : List String :=
  ["قاعدة التطويل بعلامة", "قاعدة همزة الوصل", "قاعدة الألف الممدودة", "قاعدة التاء المربوطة", "قاعدة الألف المقصورة",
   "قاعدة التنوين", "قاعدة الشدّة بلا حركة", "قاعدة الشدّة في أوّل الكلمة", "قاعدة لام التعريف المدغمة",
   "قاعدة الحرف الأخير بلا حركة"]

/-- أسبابُ الفساد الثمانية، كما يُخرجها `tasnif`. -/
def asbabF : List String :=
  ["مقطع فارغ", "علامة على فاصل", "علامة بلا حامل", "حرف ليس في جدول المخارج", "علامتان متعارضتان",
   "ألف محرّكة في أوّل الكلمة", "حرف بلا حركة في غير آخر الكلمة", "خلل داخلي"]

/-- الحكمُ مغلق: معلَّقُه باسمٍ من `asmaP` وفاسدُه بسببٍ من `asbabF`. -/
def Mughlaq (h : Hukm) : Prop := (∀ n, h = .P n → n ∈ asmaP) ∧ (∀ n, h = .F n → n ∈ asbabF)

theorem mughlaq_L (s : Sinf) (ks : List Khaliya) : Mughlaq (.L s ks) :=
  ⟨fun _ e => (nomatch e), fun _ e => (nomatch e)⟩

theorem mughlaq_P {n : String} (h : n ∈ asmaP) : Mughlaq (.P n) :=
  ⟨fun _ e => (Hukm.P.inj e) ▸ h, fun _ e => (nomatch e)⟩

theorem mughlaq_F {n : String} (h : n ∈ asbabF) : Mughlaq (.F n) :=
  ⟨fun _ e => (nomatch e), fun _ e => (Hukm.F.inj e) ▸ h⟩

/-- الشرطُ لا يُقرأ: فرعا `ite` مغلقان فهو مغلق. -/
theorem mughlaq_ite {c : Prop} [Decidable c] {t e : Hukm} (ht : Mughlaq t) (he : Mughlaq e) : Mughlaq (ite c t e) := by
  by_cases h : c
  · rw [ite_eq_left h]; exact ht
  · rw [ite_eq_right h]; exact he

/-- يغلق كلَّ فرعٍ: ترخيصٌ، أو تعليقٌ باسمٍ من القائمة، أو فسادٌ بسببٍ منها. -/
syntax "mughlaq_fru" : tactic
macro_rules
  | `(tactic| mughlaq_fru) =>
    `(tactic| first
        | exact mughlaq_L _ _
        | exact mughlaq_P (by decide)
        | exact mughlaq_F (by decide))

theorem taOf_mughlaq (c : Siyaq) (ms : List Char) : Mughlaq (taOf c ms) := by
  unfold taOf
  repeat' split
  all_goals mughlaq_fru

theorem maqsuraOf_mughlaq (c : Siyaq) (ms : List Char) : Mughlaq (maqsuraOf c ms) := by
  unfold maqsuraOf
  repeat' split
  all_goals mughlaq_fru

theorem tanwinOf_mughlaq (c : Siyaq) (r : Char) (ms : List Char) : Mughlaq (tanwinOf c r ms) := by
  unfold tanwinOf
  repeat' split
  all_goals mughlaq_fru

theorem harakaTanwinOf_mughlaq (r : Char) (sh : Bool) : Mughlaq (harakaTanwinOf r sh) := by
  unfold harakaTanwinOf
  repeat' split
  all_goals mughlaq_fru

theorem shaddaIbtidaOf_mughlaq (r : Char) (ms : List Char) : Mughlaq (shaddaIbtidaOf r ms) := by
  unfold shaddaIbtidaOf
  repeat' split
  all_goals mughlaq_fru

theorem sukunOf_mughlaq (r : Char) : Mughlaq (sukunOf r) := by
  unfold sukunOf
  repeat' split
  all_goals mughlaq_fru

theorem harfHarakaOf_mughlaq (r : Char) (ms : List Char) : Mughlaq (harfHarakaOf r ms) := by
  unfold harfHarakaOf
  repeat' split
  all_goals mughlaq_fru

theorem harfMaddOf_mughlaq (r : Char) : Mughlaq (harfMaddOf r) := by
  unfold harfMaddOf
  repeat' split
  all_goals mughlaq_fru

/-- **كلُّ فرعٍ من فروع التصنيف مغلق** (الشجرةُ أكبرُ من أن يقسمها `split`، فتُنزَل بـ`mughlaq_ite` فرعًا فرعًا). -/
theorem tasnifRas_mughlaq (c : Siyaq) (r : Char) (ms : List Char) : Mughlaq (tasnifRas c r ms) := by
  unfold tasnifRas
  repeat first
    | mughlaq_fru
    | exact taOf_mughlaq _ _
    | exact maqsuraOf_mughlaq _ _
    | exact tanwinOf_mughlaq _ _ _
    | exact harakaTanwinOf_mughlaq _ _
    | exact shaddaIbtidaOf_mughlaq _ _
    | exact sukunOf_mughlaq _
    | exact harfHarakaOf_mughlaq _ _
    | exact harfMaddOf_mughlaq _
    | apply mughlaq_ite

theorem tasnif_mughlaq (c : Siyaq) (s : List Char) : Mughlaq (tasnif c s) := by
  cases s with
  | nil => exact mughlaq_F (by decide)
  | cons r ms => exact tasnifRas_mughlaq c r ms

/-- **القائمةُ المغلقة للمعلَّق:** لا يُخرج `tasnif` معلَّقًا إلّا باسمٍ من العشرة. -/
theorem P_mughlaq (c : Siyaq) (s : List Char) (n : String) (h : tasnif c s = .P n) : n ∈ asmaP :=
  (tasnif_mughlaq c s).1 n h

/-- **القائمةُ المغلقة للفاسد:** لا يُخرج `tasnif` فاسدًا إلّا بسببٍ من الثمانية. -/
theorem F_mughlaq (c : Siyaq) (s : List Char) (n : String) (h : tasnif c s = .F n) : n ∈ asbabF :=
  (tasnif_mughlaq c s).2 n h

/-- سياقاتٌ للشواهد: أوّلُ الكلمة بلا تالٍ، وأوّلُها بتالٍ، ووسطُها، وآخرُها، وبعد ألفٍ أوّلَ الكلمة وقبل مشدَّد. -/
def cAwwal : Siyaq := ⟨none, true, false, false, none, none, []⟩
def cAwwalLahiq : Siyaq := ⟨none, true, false, false, some ['ب', '\u064E'], none, [['ب', '\u064E']]⟩
def cWasat : Siyaq := ⟨some ['ب', '\u064E'], true, false, false, some ['ب', '\u064E'], none, [['ب', '\u064E']]⟩
def cLam : Siyaq := ⟨some ['ا'], true, false, false, some ['ب', shadda, '\u064E'], none, [['ب', shadda, '\u064E']]⟩

/-- لكلّ اسمٍ من العشرة مقطعٌ في سياقٍ يُخرجه. -/
theorem shawahidP :
    tasnif cAwwal ['ـ', '\u064E'] = .P "قاعدة التطويل بعلامة" ∧
    tasnif cAwwal ['ا'] = .P "قاعدة همزة الوصل" ∧
    tasnif cAwwal ['آ', '\u064E'] = .P "قاعدة الألف الممدودة" ∧
    tasnif cWasat ['ة'] = .P "قاعدة التاء المربوطة" ∧
    tasnif cAwwal ['ى'] = .P "قاعدة الألف المقصورة" ∧
    tasnif cWasat ['ا', '\u064B'] = .P "قاعدة التنوين" ∧
    tasnif cWasat ['ب', shadda] = .P "قاعدة الشدّة بلا حركة" ∧
    tasnif cAwwal ['ب', shadda, '\u0652'] = .P "قاعدة الشدّة في أوّل الكلمة" ∧
    tasnif cLam ['ل'] = .P "قاعدة لام التعريف المدغمة" ∧
    tasnif cAwwal ['ب'] = .P "قاعدة الحرف الأخير بلا حركة" := by
  decide +kernel

/-- لسبعةٍ من الثمانية مقطعٌ يُخرجها؛ و«خلل داخلي» بلا شاهد. -/
theorem shawahidF :
    tasnif cAwwal [] = .F "مقطع فارغ" ∧
    tasnif cAwwal [' ', '\u064E'] = .F "علامة على فاصل" ∧
    tasnif cAwwal ['\u064E'] = .F "علامة بلا حامل" ∧
    tasnif cAwwal ['x'] = .F "حرف ليس في جدول المخارج" ∧
    tasnif cAwwal ['ب', '\u064E', '\u064F'] = .F "علامتان متعارضتان" ∧
    tasnif cAwwal ['ا', '\u064E'] = .F "ألف محرّكة في أوّل الكلمة" ∧
    tasnif cAwwalLahiq ['ب'] = .F "حرف بلا حركة في غير آخر الكلمة" := by
  decide +kernel

/-! ## ٢. تسميةُ الليف -/

/-- أصنافُ الترخيص الستّةَ عشرَ بأسمائها. -/
def asnafL : List Sinf :=
  [.fasil, .tatwil, .harfMadd, .harfHaraka, .hamzaWasl, .hamzaWaslAl, .madda, .taMarbuta, .alifMaqsura, .alifKhatt,
   .tanwin, .tanwinAlif, .harakaMinTanwin, .shaddaIbtida, .lamMudgham, .sukunMuqaddar]

theorem sinf_mughlaq (s : Sinf) : s ∈ asnafL := by cases s <;> decide

/-- ليفُ الصنف: المقاطعُ التي يعنيها الصنفُ بخلاياه (`SahihL`). -/
def Lif (sinf : Sinf) (ks : List Khaliya) (s : List Char) : Prop := SahihL sinf s ks

/-- **كلُّ مقطعٍ مرخَّصٍ في ليف صنفه**: الصنفُ اسمٌ لليف الذي أُخذت منه الخلايا. -/
theorem fi_lif (c : Siyaq) (s : List Char) (sinf : Sinf) (ks : List Khaliya) (hm : ∀ x ∈ s.tail, alama x = true)
    (h : tasnif c s = .L sinf ks) : Lif sinf ks s :=
  tasnif_salim c s sinf ks hm h

/-! ## ٣. ترتيبُ العلامات لا يُقرأ -/

theorem any_perm {l l' : List Char} (h : l.Perm l') (p : Char → Bool) : l.any p = l'.any p := by
  apply Bool.eq_iff_iff.mpr
  simp only [List.any_eq_true]
  constructor
  · intro ⟨x, hx, hp⟩; exact ⟨x, h.mem_iff.mp hx, hp⟩
  · intro ⟨x, hx, hp⟩; exact ⟨x, h.mem_iff.mpr hx, hp⟩

theorem mutaarida_perm {ms ms' : List Char} (h : ms.Perm ms') : mutaarida ms = mutaarida ms' := by
  unfold mutaarida
  rw [h.count_eq, (h.filter harakaB).length_eq]

theorem beq_singleton_perm {ms ms' : List Char} (h : ms.Perm ms') (a : Char) : (ms == [a]) = (ms' == [a]) := by
  apply Bool.eq_iff_iff.mpr
  simp only [beq_iff_eq]
  constructor
  · intro e; rw [e] at h; exact h.singleton_eq.symm
  · intro e; rw [e] at h; exact h.eq_singleton

theorem length_filterMap_le_filter (f : Char → Option HalaIsm) (hf : ∀ x, (f x).isSome = true → harakaB x = true) :
    ∀ l : List Char, (l.filterMap f).length ≤ (l.filter harakaB).length
  | [] => by simp
  | x :: l => by
    have ih := length_filterMap_le_filter f hf l
    cases hx : f x with
    | none =>
      rw [List.filterMap_cons_none hx, List.filter_cons]
      split
      · simp only [List.length_cons]; omega
      · exact ih
    | some y =>
      have hb : harakaB x = true := hf x (by rw [hx]; rfl)
      rw [List.filterMap_cons_some hx, List.filter_cons, ite_eq_left hb]
      simp only [List.length_cons]
      omega

theorem length_le_one_of_mutaarida {ms : List Char} (hm : mutaarida ms = false) (f : Char → Option HalaIsm)
    (hf : ∀ x, (f x).isSome = true → harakaB x = true) : (ms.filterMap f).length ≤ 1 := by
  have h1 : (ms.filter harakaB).length ≤ 1 := by
    unfold mutaarida at hm
    simp only [Bool.or_eq_false_iff, decide_eq_false_iff_not] at hm
    have := hm.2
    omega
  exact Nat.le_trans (length_filterMap_le_filter f hf ms) h1

theorem perm_eq_of_length_le_one {α : Type} {l l' : List α} (h : l.Perm l') (hl : l.length ≤ 1) : l = l' := by
  match l, hl with
  | [], _ => exact h.nil_eq
  | [a], _ => exact h.singleton_eq
  | _ :: _ :: _, hl => simp at hl

/-- ما يُصفّى من العلامات واحدٌ على الأكثر بلا تعارض، فرأسُه لا يتبدّل بتبديلها. -/
theorem head?_filterMap_perm {ms ms' : List Char} (h : ms.Perm ms') (hm : mutaarida ms = false) (f : Char → Option HalaIsm)
    (hf : ∀ x, (f x).isSome = true → harakaB x = true) : (ms.filterMap f).head? = (ms'.filterMap f).head? := by
  rw [perm_eq_of_length_le_one (h.filterMap f) (length_le_one_of_mutaarida hm f hf)]

theorem halaAlama_harakaB (x : Char) (h : (halaAlama x).isSome = true) : harakaB x = true := by
  unfold harakaB
  rw [h]
  rfl

theorem tanwinHala_harakaB (x : Char) (h : (tanwinHala x).isSome = true) : harakaB x = true := by
  cases ha : (x == '\u064B') <;> cases hb : (x == '\u064C') <;> cases hc : (x == '\u064D') <;>
    simp [tanwinHala, harakaB, tanwin, ha, hb, hc] at h ⊢

theorem alifTanwin_perm {ms ms' : List Char} (h : ms.Perm ms') (c : Siyaq) (r : Char) :
    alifTanwin c r ms = alifTanwin c r ms' := by
  unfold alifTanwin; rw [h.isEmpty_eq]

theorem alifJamaa_perm {ms ms' : List Char} (h : ms.Perm ms') (c : Siyaq) (r : Char) :
    alifJamaa c r ms = alifJamaa c r ms' := by
  unfold alifJamaa; rw [h.isEmpty_eq]

theorem alifWasl_perm {ms ms' : List Char} (h : ms.Perm ms') (c : Siyaq) (r : Char) :
    alifWasl c r ms = alifWasl c r ms' := by
  unfold alifWasl; rw [h.isEmpty_eq]

theorem shaddaBilaHaraka_perm {ms ms' : List Char} (h : ms.Perm ms') :
    shaddaBilaHaraka ms = shaddaBilaHaraka ms' := by
  unfold shaddaBilaHaraka; rw [h.contains_eq, any_perm h]

theorem shaddaAwwal_perm {ms ms' : List Char} (h : ms.Perm ms') (c : Siyaq) (r : Char) :
    shaddaAwwal c r ms = shaddaAwwal c r ms' := by
  unfold shaddaAwwal; rw [h.contains_eq]

theorem taOf_perm {ms ms' : List Char} (h : ms.Perm ms') (c : Siyaq) : taOf c ms = taOf c ms' := by
  match ms, ms', h with
  | [], _, h => rw [← h.nil_eq]
  | [m], _, h => rw [← h.singleton_eq]
  | _ :: _ :: _, [], h => exact absurd h.length_eq (by simp)
  | _ :: _ :: _, [_], h => exact absurd h.length_eq (by simp)
  | _ :: _ :: _, _ :: _ :: _, _ => rfl

theorem maqsuraOf_perm {ms ms' : List Char} (h : ms.Perm ms') (c : Siyaq) : maqsuraOf c ms = maqsuraOf c ms' := by
  unfold maqsuraOf
  rw [h.isEmpty_eq]

theorem tanwinOf_perm {ms ms' : List Char} (h : ms.Perm ms') (hm : mutaarida ms = false) (c : Siyaq) (r : Char) :
    tanwinOf c r ms = tanwinOf c r ms' := by
  unfold tanwinOf
  rw [head?_filterMap_perm h hm tanwinHala tanwinHala_harakaB, h.contains_eq, beq_singleton_perm h]

theorem shaddaIbtidaOf_perm {ms ms' : List Char} (h : ms.Perm ms') (hm : mutaarida ms = false) (r : Char) :
    shaddaIbtidaOf r ms = shaddaIbtidaOf r ms' := by
  unfold shaddaIbtidaOf
  rw [head?_filterMap_perm h hm halaAlama halaAlama_harakaB]

theorem harfHarakaOf_perm {ms ms' : List Char} (h : ms.Perm ms') (hm : mutaarida ms = false) (r : Char) :
    harfHarakaOf r ms = harfHarakaOf r ms' := by
  unfold harfHarakaOf
  rw [head?_filterMap_perm h hm halaAlama halaAlama_harakaB, h.contains_eq]

/-- **ترتيبُ العلامات لا يُقرأ**: الحكمُ على المقطع واحدٌ لكلّ تبديلٍ لعلاماته. -/
theorem tasnifRas_perm {ms ms' : List Char} (h : ms.Perm ms') (c : Siyaq) (r : Char) :
    tasnifRas c r ms = tasnifRas c r ms' := by
  by_cases hm : mutaarida ms = true
  · have hm' : mutaarida ms' = true := by rw [← mutaarida_perm h]; exact hm
    unfold tasnifRas
    simp only [hm, hm', h.isEmpty_eq, ite_true]
  · have hm0 : mutaarida ms = false := by simpa using hm
    unfold tasnifRas
    rw [h.isEmpty_eq, mutaarida_perm h, any_perm h harakaB, any_perm h tanwin, alifTanwin_perm h, alifJamaa_perm h,
      shaddaBilaHaraka_perm h, shaddaAwwal_perm h, alifWasl_perm h, taOf_perm h, maqsuraOf_perm h, tanwinOf_perm h hm0,
      shaddaIbtidaOf_perm h hm0, harfHarakaOf_perm h hm0]

theorem tasnif_perm {ms ms' : List Char} (h : ms.Perm ms') (c : Siyaq) (r : Char) :
    tasnif c (r :: ms) = tasnif c (r :: ms') :=
  tasnifRas_perm h c r

/-- الشدّةُ مع الحركة بأيّ ترتيبٍ حكمٌ واحد («بَّ»: ساكنٌ ثمّ مفتوح). -/
theorem shadda_haraka_tartib :
    tasnif cWasat ['ب', shadda, '\u064E'] = tasnif cWasat ['ب', '\u064E', shadda] ∧
    tasnif cWasat ['ب', shadda, '\u064E'] = .L .harfHaraka [⟨26, 3⟩, ⟨26, 0⟩] := by
  decide +kernel

end Dal.TahsilIktimal
