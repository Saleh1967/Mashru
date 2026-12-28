/-!
# مبرهنةُ التغطية: نقدُ صيغةٍ مقترَحة بأمثلةٍ مضادّة، وصيغتُها المصحَّحة، ومواصفةُ «المعرفة المحسوبة المرخَّصة»

**الطلب.** المالك في الجلسة (2026-12-28، 19:12 بتوقيت عمّان)، على مرفقٍ ألصقه:
«احتاج ان تنتقد البرهان المرفق وتكتب البرهان الذي انجزته هنا وما يلزم حتى نعلن برهان المعرفة المحسوبة المرخصة رياضيا بالحد الأدنى المكتمل رياضيا وترخيصا no weaker وبحيث يكون كل binary قابل للتفسير والتوليد والحساب في نطاق البرهان»
والتصميمُ وتعييناتُه قرارُ البنّاء. والمرفقُ خارج المستودع، ويقول عن جدوله إنّه «قالب إغلاق»، «لا شهادة إغلاق بعد». وصيغتُه هنا بتعريفاته، وأُسقط منها
شيئان (قراءةُ البنّاء): الدرجةُ ‎`k`‎ من ‎`L_k`‎؛ وشرطُ البقيّة: ‎`Residual(x) = ∅`‎ «أو بقية موسومة صراحةً: خارج النطاق، مؤجلة، مرفوضة بشاهد.»،
والمرفقُ لا يعرّف ‎`Residual(x)`‎. فإن أُريد به ما ليس من العالَم في `L` ولا في `E` صارت التغطيةُ فرضًا عنده لا نتيجة:
* العالَم ‎`U = C ∪ Closure_T(C ∪ R)`‎ (`Alam`)؛ ومجموعةُ الفشل ‎`F(U) = {u ∈ U : لا π ∈ L يرخّص u}`‎ (`Fashal`)؛
* الأساس ‎`C ⊆ Cover(L)`‎، والخطوة ‎`x ∈ L ⟹ T(x) ∈ L ∨ T(x) ∈ E`‎ (`FardMurfaq`)، و`E` عنده «مخرج صريح لا بقية»، بلا شرطٍ لدخولها؛
* والنتيجتان: ‎`∀ u ∈ U, u ∈ L ∨ u ∈ E`‎، «ومن ثم» ‎`F(U) = ∅`‎، «بشرط أن يكون الجدول مملوءًا فعلًا، لا مجرد قالب.»؛
* و`NoWeaker`: لا نظامَ أرخصُ «يحذف صفًا أو حقلاً أو عملية» إلّا فقد عنصرًا، أو سمح بما لم يُرخَّص، أو ترك بقيّة؛ وإثباتُه عنده
  «يتطلب شاهد عدم الاستغناء لكل صف، وشاهد إنتاج لكل عملية. وهذا لا يُدعى قبل ملء الجدول.»

**§١ النقد.** لا تلزم إحدى النتيجتين من الفرضين ولو مُلئ الجدول، ولكلّ خللٍ مثالٌ مضادّ (الثلاثةُ الأولى منتهيةٌ تحسبها النواة،
والرابعُ لكلّ عالَمٍ وعمليّات):
* `asas_la_yakfi`: الأساسُ يغطّي `C` وحده والعالَمُ مبنيٌّ على ‎`C ∪ R`‎، فعنصرٌ من `R` لا في `L` ولا في `E`.
* `khatwa_la_takfi`: الخطوةُ ساكتةٌ عمّا في `E`، فما تُنتجه عمليّةٌ من مخرجٍ في `E` يخرج منهما.
* `fashal_ghayr_khali`: ولو صحّت الأولى لم تلزم الثانية: ما في `E` من العالَم وليس في `L` هو في ‎`F(U)`‎ بتعريفها.
* `shahada_farigha`: ولا شرطَ عنده لدخول `E`، فالفرضان والنتيجةُ الأولى تصدق لأيّ جذورٍ وأيّ عمليّات بنظامٍ لا يرخّص إلّا `C`: ‎`L := C`‎
  و‎`E := ما سواه`‎. فهذه الثلاثةُ وحدها لا تقول شيئًا عن الإنتاج؛ ولا يمنع هذا النظامَ إلّا شاهدُ الإنتاج الذي يشترطه المرفقُ في `NoWeaker`،
  وهو خارجَ برهان التغطية.
وفي شروط الشهادة وفي `NoWeaker`:
* `badil_yamna`، `la_badil_iff`: الحقلُ السابع («لا بديل عام في الدور نفسه») مقروءًا بأنّ لا لفظَ غيرَه له دورُه (قراءةُ البنّاء: `LaBadil`) هو تباينُ الأدوار،
  فلفظان لهما الدورُ كلُّه — والدورُ عند المرفق نحويٌّ وصرفيٌّ ودلاليّ — يمنعان الشهادةَ وهما مطلوبان معًا بـ`NoMissing`.
  والمبرهنتان على أيّ تعريفٍ للدور (`dawr` إلى أيّ نوع). وقاعدةُ المرفق لملء الحقل تكتفي بسياقٍ مشهود:
  «حذف المدخل أو إبداله يفقده دوره في سياق witnessed، أو يغيّر الدلالة/الرتبة/الوظيفة، ولا يوجد بديل عام.»
  فإن عُدّ السياقُ من الدور لم يمنع الشهادةَ إلّا لفظان يتبادلان في كلّ سياق.
* `lazim_la_adna`: و`NoWeaker` عدمُ استغناءٍ بالحذف، وهو أضعفُ من الحدّ الأدنى: ثلاثةُ صفوفٍ لا يُستغنى عن واحدٍ منها، وصفّان يغطّيان ما تغطّيه.
* `ighlaq_la_yatanaha`: وهذه تنبيهٌ لا ردّ. المرفقُ يشترط تناهي الجرد `C` وحده، والعالَمُ قد لا يتناهى (مثالُه عنصرٌ وعمليّةٌ واحدة)؛ فاكتمالُ الجدول لا يغني عن
  مبرهنةٍ لخطوة كلّ عمليّة.

**§٢ الصيغةُ المصحَّحة.** `taghtiya`: الأساسُ على ‎`C ∪ R`‎ والخطوةُ من ‎`L ∪ E`‎، فتلزم الأولى؛ و`fashal_iff`: حينئذٍ ‎`F(U) = ∅`‎ إذا وفقط إذا
كان كلُّ مخرجٍ في `E` من العالَم مرخَّصًا في `L` — أي لا عملَ لـ`E` داخل العالَم. و`taghtiya_tamma`: بلا `E`، أساسٌ وخطوةٌ يعطيان ‎`F(U) = ∅`‎.
و`wilada_adna` نظيرُها لعمليّاتٍ جزئيّةٍ على أيّ عددٍ من الأجزاء (التركيبُ ليس أحاديًّا). و`la_adaaf`: **النظامُ السليمُ الذي يحوي ‎`C ∪ R`‎ ويُغلق على
العمليّات هو العالَمُ بعينه** (وبلا ذلك لا يصحّ: `la_adaaf_shart`، النظامُ الفارغُ سليمٌ مغلق). فـ«أرخص» لا يكون في المدى (ما يُرخَّص) بل في الآلة (الحالات والخانات
والصفوف)، وهناك يُبرهَن.

**§٣ المواصفة.** `Marifa Y`: ما يُسمّى هنا «معرفةً محسوبةً مرخَّصة» على تراكيبَ `Y` تُكتب خاناتٍ — ترخيصٌ على التركيب، وتفسيرٌ محسوبٌ سليمٌ
مكتمل (`qiraat_iff`)، وإتمامٌ محسوبٌ أقصر (`itmam_yuqra`، `itmam_aqsar`، `itmam_none`). ومنها **لكلّ** طبقةٍ تستوفيها:
* `thulathiyya`: كلُّ ثنائيٍّ واحدٌ من ثلاثةٍ لا غير: مقبولٌ، أو ناقصٌ يُتمّ، أو مردودٌ لا يُتمّه شيء. **والثلاثةُ معرَّفةٌ باللغة المرخَّصة نفسِها، لا
  بقائمةٍ يكتبها أحد**؛ فهي بدلُ `E`.
* `bila_fashal`: كلُّ مرخَّصٍ يقرؤه تفسيرُ كتابته، فمجموعةُ الفشل فارغةٌ بلا `E`.
* `saqta_iff`: والمردودُ له أوّلُ خانةٍ سقط عندها، واحدةٌ بعينها.
* `mizan`: والميزانُ لكلّ طول: المقبولُ والناقصُ والمردودُ يجتمع منها ‎`2ⁿ`‎ بالضبط: لا بقيّة.
* `wahid_mada`: وكلُّ نظامين يتّفقان في الترخيص والكتابة يتّفقان في كلّ حكمٍ وطولِ إتمام.
ومع `Tarqim` (ترقيمٌ بالثنائيّات): `tawlid_shamil`: كلُّ ثنائيٍّ يولّد مرخَّصًا واحدًا، وكلُّ مقبولٍ يولّده ثنائيٌّ واحد.

**حدُّه.** المواصفةُ لا تقول إنّ الترخيصَ يوافق العربيّة: الترخيصُ حقلٌ يعلنه المودِع. وساكنُها لقانون الدالّ في `Nizam/MarifaMahsuba.lean`.

المبرهنات 27 بالمعيار الموحَّد (`Nizam/Asas.lean`): على الشاهد 5 (`asas_la_yakfi`، `khatwa_la_takfi`، `fashal_ghayr_khali`، `lazim_la_adna`،
`la_adaaf_shart`)، و`ighlaq_la_yatanaha` لكلّ قائمةٍ على مثالٍ واحد، والباقي 21 لكلّ عالَمٍ ونظامٍ وعمليّات، أو لكلّ `Marifa`.
-/

namespace Nizam.Taghtiya

variable {α Ω : Type}

/-! ## ٠. تعريفاتُ المرفق -/

/-- الإغلاقُ الاستقرائيّ: أصغرُ ما يحوي `A` ويبقى تحت كلّ عمليّةٍ من `T`. -/
inductive Ighlaq (A : α → Prop) (T : Ω → α → α) : α → Prop
  | asl {x : α} : A x → Ighlaq A T x
  | amal {x : α} (t : Ω) : Ighlaq A T x → Ighlaq A T (T t x)

/-- العالَمُ في المرفق: ‎`U = C ∪ Closure_T(C ∪ R)`‎. -/
def Alam (C R : α → Prop) (T : Ω → α → α) (u : α) : Prop := C u ∨ Ighlaq (fun x => C x ∨ R x) T u

/-- فرضا المرفق: الأساسُ على `C`، والخطوةُ من `L` إلى `L` أو `E`. -/
structure FardMurfaq (C : α → Prop) (T : Ω → α → α) (L E : α → Prop) : Prop where
  asas : ∀ c, C c → L c
  khatwa : ∀ x, L x → ∀ t, L (T t x) ∨ E (T t x)

/-- مجموعةُ الفشل في المرفق: ما في العالَم ولا يرخّصه `L`. -/
def Fashal (U L : α → Prop) (u : α) : Prop := U u ∧ ¬ L u

/-! ## ١. الأمثلةُ المضادّة -/

/-- **الأساسُ لا يكفي:** عنصرٌ من `R` يخرج من `L` و`E` معًا. -/
theorem asas_la_yakfi : ∃ (C R L E : Fin 3 → Prop) (T : Unit → Fin 3 → Fin 3),
    FardMurfaq C T L E ∧ ∃ u, Alam C R T u ∧ ¬ (L u ∨ E u) :=
  ⟨(· = 0), (· = 2), (· = 0), fun _ => False, fun _ x => x,
    ⟨fun _ h => h, fun _ h _ => Or.inl h⟩, 2, Or.inr (.asl (Or.inr rfl)), by decide⟩

/-- **الخطوةُ لا تكفي:** ما تُنتجه عمليّةٌ من مخرجٍ في `E` يخرج من `L` و`E` معًا. -/
theorem khatwa_la_takfi : ∃ (C R L E : Fin 3 → Prop) (T : Unit → Fin 3 → Fin 3),
    (∀ x, ¬ R x) ∧ FardMurfaq C T L E ∧ ∃ u, Alam C R T u ∧ ¬ (L u ∨ E u) :=
  ⟨(· = 0), fun _ => False, (· = 0), (· = 1), fun _ x => if x = 0 then 1 else 2,
    fun _ h => h, ⟨fun _ h => h, fun x h _ => Or.inr (by have e : x = 0 := h; subst e; decide)⟩, 2,
    Or.inr (.amal (x := 1) () (.amal (x := 0) () (.asl (Or.inl rfl)))), by decide⟩

/-- **ولا تلزم ‎`F(U) = ∅`‎:** الفرضان والتغطيةُ بـ‎`L ∪ E`‎ قائمان، ومجموعةُ الفشل غيرُ فارغة. -/
theorem fashal_ghayr_khali : ∃ (C R L E : Fin 2 → Prop) (T : Unit → Fin 2 → Fin 2),
    FardMurfaq C T L E ∧ (∀ u, Alam C R T u → L u ∨ E u) ∧ ∃ u, Fashal (Alam C R T) L u :=
  ⟨(· = 0), fun _ => False, (· = 0), (· = 1), fun _ _ => 1,
    ⟨fun _ h => h, fun _ _ _ => Or.inr rfl⟩, fun u _ => (by decide : ∀ u : Fin 2, u = 0 ∨ u = 1) u, 1,
    Or.inr (.amal (x := 0) () (.asl (Or.inl rfl))), by decide⟩

/-- **الشهادةُ فارغة:** لكلّ `C` و`R` و`T`، النظامُ الذي لا يرخّص إلّا `C` ويضع ما سواه في `E` يستوفي فرضَي المرفق ونتيجتَه الأولى. -/
theorem shahada_farigha (C R : α → Prop) (T : Ω → α → α) :
    FardMurfaq C T C (fun u => ¬ C u) ∧ ∀ u, Alam C R T u → C u ∨ ¬ C u :=
  ⟨⟨fun _ h => h, fun x _ t => Classical.em (C (T t x))⟩, fun u _ => Classical.em (C u)⟩

/-- لا بديلَ للفظ في دوره: كلُّ لفظٍ غيرِه في الجدول دورُه غيرُ دوره (قراءةُ البنّاء لـ«لا بديل عام في الدور نفسه»). -/
def LaBadil {γ δ : Type} (C : List γ) (dawr : γ → δ) (c : γ) : Prop := ∀ c' ∈ C, c' ≠ c → dawr c' ≠ dawr c

/-- الحقلُ السابع لكلّ صفٍّ هو تباينُ الأدوار على الجدول. -/
theorem la_badil_iff {γ δ : Type} (C : List γ) (dawr : γ → δ) :
    (∀ c ∈ C, LaBadil C dawr c) ↔ ∀ c ∈ C, ∀ c' ∈ C, dawr c = dawr c' → c = c' := by
  constructor
  · intro h c hc c' hc' e
    exact Classical.byContradiction fun hne => h c' hc' c hc hne e
  · intro h c hc c' hc' hne e
    exact hne (h c' hc' c hc e)

/-- **لفظان بدورٍ واحد يمنعان الشهادة**: فلا يجتمع الحقلُ السابع لكلّ صفٍّ و`NoMissing` على جدولٍ فيه لفظان بدورٍ واحد. -/
theorem badil_yamna {γ δ : Type} {C : List γ} {dawr : γ → δ} {c c' : γ} (hc : c ∈ C) (hc' : c' ∈ C) (hne : c ≠ c')
    (e : dawr c = dawr c') : ¬ ∀ x ∈ C, LaBadil C dawr x :=
  fun h => hne ((la_badil_iff C dawr).mp h c hc c' hc' e)

/-- ما يغطّيه نظامُ صفوف. -/
def yughatti (sufuf : List (List Nat)) (u : Nat) : Bool := sufuf.any (·.contains u)

/-- **ما لا يُستغنى عن صفٍّ منه ليس أقلَّ ما يمكن:** النظامُ ‎`[[1,2],[3],[4]]`‎ يفقد عنصرًا بحذف أيّ صفّ، ويغطّي مغطّاه صفّان. -/
theorem lazim_la_adna :
    (∀ i < 3, ∃ u, yughatti [[1, 2], [3], [4]] u = true ∧ yughatti ([[1, 2], [3], [4]].eraseIdx i) u = false) ∧
    (∀ u < 6, yughatti [[1, 2], [3], [4]] u = yughatti [[1, 2], [3, 4]] u) ∧
    ([[1, 2], [3, 4]] : List (List Nat)).length < ([[1, 2], [3], [4]] : List (List Nat)).length := by
  refine ⟨fun i hi => ?_, by decide, by decide⟩
  match i, hi with
  | 0, _ => exact ⟨1, by decide⟩
  | 1, _ => exact ⟨3, by decide⟩
  | 2, _ => exact ⟨4, by decide⟩

/-- **تناهي الجرد لا يجعل العالَمَ منتهيًا:** مثالُه الصفرُ و«+1»: لا قائمةَ تحصر الإغلاق. -/
theorem ighlaq_la_yatanaha (l : List Nat) :
    ∃ u, Ighlaq (fun x => x = 0) (fun (_ : Unit) x => x + 1) u ∧ u ∉ l := by
  have kull : ∀ n, Ighlaq (fun x => x = 0) (fun (_ : Unit) x => x + 1) n := by
    intro n
    induction n with
    | zero => exact .asl rfl
    | succ n ih => exact .amal () ih
  refine ⟨l.sum + 1, kull _, fun h => ?_⟩
  have hle : ∀ (l : List Nat) (x : Nat), x ∈ l → x ≤ l.sum := by
    intro l
    induction l with
    | nil => intro x hx; exact absurd hx List.not_mem_nil
    | cons a l ih =>
      intro x hx
      rw [List.sum_cons]
      rcases List.mem_cons.mp hx with e | hx
      · omega
      · have := ih x hx; omega
  have := hle l _ h
  omega

/-! ## ٢. الصيغةُ المصحَّحة -/

/-- **التغطية:** الأساسُ على ‎`C ∪ R`‎ والخطوةُ من ‎`L ∪ E`‎. -/
theorem taghtiya {C R L E : α → Prop} {T : Ω → α → α} (asas : ∀ x, C x ∨ R x → L x ∨ E x)
    (khatwa : ∀ x, L x ∨ E x → ∀ t, L (T t x) ∨ E (T t x)) : ∀ u, Alam C R T u → L u ∨ E u := by
  intro u hu
  rcases hu with h | h
  · exact asas u (Or.inl h)
  · induction h with
    | asl h => exact asas _ h
    | amal t _ ih => exact khatwa _ ih t

/-- ومجموعةُ الفشل حينئذٍ في `E`. -/
theorem fashal_fi_E {U L E : α → Prop} (h : ∀ u, U u → L u ∨ E u) : ∀ u, Fashal U L u → E u :=
  fun u hu => (h u hu.1).resolve_left hu.2

/-- **ولا تفرغ مجموعةُ الفشل إلّا إذا كان كلُّ مخرجٍ في `E` من العالَم مرخَّصًا في `L`.** -/
theorem fashal_iff {U L E : α → Prop} (h : ∀ u, U u → L u ∨ E u) :
    (∀ u, ¬ Fashal U L u) ↔ ∀ u, U u → E u → L u := by
  constructor
  · intro hf u hu _
    exact Classical.byContradiction fun hl => hf u ⟨hu, hl⟩
  · intro he u ⟨hu, hl⟩
    exact hl ((h u hu).elim id (he u hu))

/-- الإغلاقُ أصغرُ مغلقٍ يحوي أساسَه. -/
theorem ighlaq_adna {A L : α → Prop} {T : Ω → α → α} (asas : ∀ x, A x → L x) (khatwa : ∀ x, L x → ∀ t, L (T t x)) :
    ∀ u, Ighlaq A T u → L u := by
  intro u h
  induction h with
  | asl h => exact asas _ h
  | amal t _ ih => exact khatwa _ ih t

/-- **التغطيةُ التامّة:** بلا `E`، أساسٌ على ‎`C ∪ R`‎ وخطوةٌ في `L`: لا فشل. -/
theorem taghtiya_tamma {C R L : α → Prop} {T : Ω → α → α} (asas : ∀ x, C x ∨ R x → L x)
    (khatwa : ∀ x, L x → ∀ t, L (T t x)) : ∀ u, ¬ Fashal (Alam C R T) L u := by
  intro u ⟨hu, hl⟩
  exact hl (hu.elim (fun h => asas u (Or.inl h)) (ighlaq_adna asas khatwa u))

/-- **لا أضعفَ في المدى:** النظامُ السليمُ (لا يرخّص إلّا من العالَم) الذي يحوي ‎`C`‎ و‎`R`‎ ويُغلق على العمليّات هو العالَمُ بعينه. -/
theorem la_adaaf {C R L : α → Prop} {T : Ω → α → α} (salama : ∀ u, L u → Alam C R T u) (asas : ∀ x, C x ∨ R x → L x)
    (khatwa : ∀ x, L x → ∀ t, L (T t x)) : ∀ u, L u ↔ Alam C R T u :=
  fun u => ⟨salama u, fun hu => hu.elim (fun h => asas u (Or.inl h)) (ighlaq_adna asas khatwa u)⟩

/-- **واحتواءُ الأساس شرطٌ في `la_adaaf`:** النظامُ الفارغُ سليمٌ مغلقٌ على العمليّات وليس العالَم. -/
theorem la_adaaf_shart : ∃ (C R L : Fin 1 → Prop) (T : Unit → Fin 1 → Fin 1),
    (∀ u, L u → Alam C R T u) ∧ (∀ x, L x → ∀ t, L (T t x)) ∧ ¬ ∀ u, L u ↔ Alam C R T u :=
  ⟨fun _ => True, fun _ => False, fun _ => False, fun _ x => x, fun _ h => h.elim, fun _ h => h.elim,
    fun h => (h 0).mpr (Or.inl trivial)⟩

/-- التوليدُ بعمليّاتٍ جزئيّةٍ على أيّ عددٍ من الأجزاء (التركيبُ والزيادةُ والإسناد). -/
inductive Wilada (A : α → Prop) (T : Ω → List α → Option α) : α → Prop
  | asl {x : α} : A x → Wilada A T x
  | amal {xs : List α} {y : α} (t : Ω) : (∀ x ∈ xs, Wilada A T x) → T t xs = some y → Wilada A T y

/-- **وأصغرُ مغلقٍ كذلك**، والاستقراءُ على شجرة الاشتقاق لا على طولها. -/
theorem wilada_adna {A L : α → Prop} {T : Ω → List α → Option α} (asas : ∀ x, A x → L x)
    (khatwa : ∀ t xs y, (∀ x ∈ xs, L x) → T t xs = some y → L y) : ∀ u, Wilada A T u → L u := by
  intro u h
  induction h with
  | asl h => exact asas _ h
  | amal t _ e ih => exact khatwa t _ _ ih e

/-! ## ٣. المواصفةُ: المعرفةُ المحسوبةُ المرخَّصة -/

/-- **المعرفةُ المحسوبةُ المرخَّصة** على تراكيبَ `Y` تُكتب خاناتٍ. حقولُها البيانيّةُ دوالُّ تُحسب، وحقولُها الأربعةُ الباقيةُ براهين. -/
structure Marifa (Y : Type) where
  /-- الترخيص: قانونٌ على التركيب نفسِه. -/
  rukhsa : Y → Prop
  /-- الكتابةُ خاناتٍ. -/
  kataba : Y → List Bool
  /-- التفسير: تراكيبُ الثنائيّ. -/
  qiraat : List Bool → List Y
  /-- سلامةُ التفسير واكتمالُه: لا قراءةَ إلّا تركيبٌ مرخَّصٌ هذه كتابتُه، ولا يغيب منها واحد. -/
  qiraat_iff : ∀ bs y, y ∈ qiraat bs ↔ rukhsa y ∧ kataba y = bs
  /-- الإتمام: لاحقةٌ تُتمّ الثنائيَّ إلى مقروء، أو لا إتمام. -/
  itmam : List Bool → Option (List Bool)
  itmam_yuqra : ∀ bs v, itmam bs = some v → qiraat (bs ++ v) ≠ []
  itmam_aqsar : ∀ bs v, itmam bs = some v → ∀ v', qiraat (bs ++ v') ≠ [] → v.length ≤ v'.length
  itmam_none : ∀ bs, itmam bs = none → ∀ v, qiraat (bs ++ v) = []

namespace Marifa

variable {Y : Type} (M : Marifa Y)

/-- ثنائيٌّ مقبول: له قراءة. -/
def Maqbul (bs : List Bool) : Prop := M.qiraat bs ≠ []

/-- ثنائيٌّ يُتمّ: له لاحقةٌ تجعله مقبولًا. -/
def Yutamm (bs : List Bool) : Prop := ∃ v, M.Maqbul (bs ++ v)

theorem maqbul_iff (bs : List Bool) : M.Maqbul bs ↔ ∃ y, M.rukhsa y ∧ M.kataba y = bs := by
  constructor
  · intro h
    obtain ⟨y, hy⟩ := List.exists_mem_of_ne_nil _ h
    exact ⟨y, (M.qiraat_iff bs y).mp hy⟩
  · rintro ⟨y, hy⟩ e
    have := (M.qiraat_iff bs y).mpr hy
    rw [e] at this
    exact List.not_mem_nil this

/-- **بلا فشل:** كلُّ تركيبٍ مرخَّصٍ يقرؤه تفسيرُ كتابته. -/
theorem bila_fashal (y : Y) (h : M.rukhsa y) : y ∈ M.qiraat (M.kataba y) := (M.qiraat_iff _ _).mpr ⟨h, rfl⟩

theorem itmam_iff (bs : List Bool) : (M.itmam bs).isSome = true ↔ M.Yutamm bs := by
  cases h : M.itmam bs with
  | none => exact ⟨fun e => Bool.noConfusion e, fun ⟨v, hv⟩ => absurd (M.itmam_none bs h v) hv⟩
  | some v => exact ⟨fun _ => ⟨v, M.itmam_yuqra bs v h⟩, fun _ => rfl⟩

/-- الإتمامُ فارغٌ إذا وفقط إذا كان الثنائيُّ مقبولًا. -/
theorem itmam_sifr (bs : List Bool) : M.itmam bs = some [] ↔ M.Maqbul bs := by
  constructor
  · intro h
    have := M.itmam_yuqra bs [] h
    rwa [List.append_nil] at this
  · intro h
    have hy : M.Yutamm bs := ⟨[], by rw [List.append_nil]; exact h⟩
    obtain ⟨v, hv⟩ := Option.isSome_iff_exists.mp ((M.itmam_iff bs).mpr hy)
    have := M.itmam_aqsar bs v hv [] (by rw [List.append_nil]; exact h)
    rw [hv, List.eq_nil_of_length_eq_zero (Nat.le_zero.mp this)]

/-- الأحكامُ الثلاثة. -/
inductive Hukm
  | maqbul
  | naqis
  | mardud
  deriving DecidableEq, Repr

/-- حكمُ الثنائيّ من إتمامه. -/
def hukm (bs : List Bool) : Hukm :=
  match M.itmam bs with
  | none => .mardud
  | some [] => .maqbul
  | some (_ :: _) => .naqis

/-- **الثلاثيّة:** كلُّ ثنائيٍّ مقبولٌ، أو ناقصٌ يُتمّ، أو مردودٌ لا يُتمّه شيء؛ والثلاثةُ معرَّفةٌ باللغة المرخَّصة نفسِها. -/
theorem thulathiyya (bs : List Bool) :
    (M.hukm bs = .maqbul ↔ M.Maqbul bs) ∧
    (M.hukm bs = .naqis ↔ ¬ M.Maqbul bs ∧ M.Yutamm bs) ∧
    (M.hukm bs = .mardud ↔ ¬ M.Yutamm bs) := by
  unfold hukm
  cases h : M.itmam bs with
  | none =>
    have hy : ¬ M.Yutamm bs := fun e => by
      have := (M.itmam_iff bs).mpr e
      rw [h] at this; exact Bool.noConfusion this
    have hm : ¬ M.Maqbul bs := fun e => hy ⟨[], by rw [List.append_nil]; exact e⟩
    exact ⟨⟨fun e => Hukm.noConfusion e, fun e => absurd e hm⟩, ⟨fun e => Hukm.noConfusion e, fun e => absurd e.2 hy⟩,
      ⟨fun _ => hy, fun _ => rfl⟩⟩
  | some v =>
    have hy : M.Yutamm bs := (M.itmam_iff bs).mp (by rw [h]; rfl)
    cases v with
    | nil =>
      have hm : M.Maqbul bs := (M.itmam_sifr bs).mp h
      exact ⟨⟨fun _ => hm, fun _ => rfl⟩, ⟨fun e => Hukm.noConfusion e, fun e => absurd hm e.1⟩,
        ⟨fun e => Hukm.noConfusion e, fun e => absurd hy e⟩⟩
    | cons b v =>
      have hm : ¬ M.Maqbul bs := fun e => by
        rw [(M.itmam_sifr bs).mpr e] at h
        cases h
      exact ⟨⟨fun e => Hukm.noConfusion e, fun e => absurd e hm⟩, ⟨fun _ => ⟨hm, hy⟩, fun _ => rfl⟩,
        ⟨fun e => Hukm.noConfusion e, fun e => absurd hy e⟩⟩

/-- أوّلُ خانةٍ لا يُتمّ بعدها الثنائيّ: أقلُّ `i` بادئتُه مردودة. -/
def saqta (bs : List Bool) : Option Nat :=
  (List.range (bs.length + 1)).find? fun i => (M.itmam (bs.take i)).isNone

/-- **والمردودُ يسقط عند خانةٍ بعينها:** بادئتُه بها مردودة، وكلُّ بادئةٍ أقصرَ منها تُتمّ. -/
theorem saqta_iff (bs : List Bool) (i : Nat) :
    M.saqta bs = some i ↔ i ≤ bs.length ∧ ¬ M.Yutamm (bs.take i) ∧ ∀ j < i, M.Yutamm (bs.take j) := by
  have key : ∀ j, (M.itmam (bs.take j)).isNone = true ↔ ¬ M.Yutamm (bs.take j) := fun j => by
    rw [← M.itmam_iff]
    cases M.itmam (bs.take j) <;> simp
  unfold saqta
  rw [List.find?_range_eq_some]
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨by have := List.mem_range.mp h2; omega, (key i).mp h1, fun j hj => ?_⟩
    have := h3 j hj
    exact Classical.byContradiction fun e => by
      rw [(key j).mpr e] at this
      exact Bool.noConfusion this
  · rintro ⟨h1, h2, h3⟩
    refine ⟨(key i).mpr h2, List.mem_range.mpr (by omega), fun j hj => ?_⟩
    cases e : (M.itmam (bs.take j)).isNone with
    | false => rfl
    | true => exact absurd (h3 j hj) ((key j).mp e)

/-- الثنائيّاتُ بطولٍ معلوم. -/
def kullTul : Nat → List (List Bool)
  | 0 => [[]]
  | n + 1 => (kullTul n).map (false :: ·) ++ (kullTul n).map (true :: ·)

theorem mem_kullTul : ∀ (n : Nat) (bs : List Bool), bs ∈ kullTul n ↔ bs.length = n
  | 0, bs => by
    cases bs with
    | nil => exact ⟨fun _ => rfl, fun _ => List.mem_cons_self ..⟩
    | cons b bs => exact ⟨fun h => by simp [kullTul] at h, fun h => by simp at h⟩
  | n + 1, bs => by
    cases bs with
    | nil => exact ⟨fun h => by simp [kullTul] at h, fun h => by simp at h⟩
    | cons b bs =>
      have ih := mem_kullTul n bs
      cases b <;> simp [kullTul, ih]

theorem length_kullTul : ∀ n : Nat, (kullTul n).length = 2 ^ n
  | 0 => rfl
  | n + 1 => by
    have ih := length_kullTul n
    simp only [kullTul, List.length_append, List.length_map, ih, Nat.pow_succ]
    omega

/-- **الميزان:** لكلّ طول، المقبولُ والناقصُ والمردودُ يجتمع منها كلُّ الثنائيّات: ‎`2ⁿ`‎، لا بقيّةَ ولا عدٌّ مرّتين. -/
theorem mizan (n : Nat) :
    (kullTul n).countP (M.hukm · = .maqbul) + (kullTul n).countP (M.hukm · = .naqis) +
      (kullTul n).countP (M.hukm · = .mardud) = 2 ^ n := by
  rw [← length_kullTul n]
  generalize kullTul n = l
  induction l with
  | nil => rfl
  | cons b l ih =>
    simp only [List.countP_cons, List.length_cons]
    cases h : M.hukm b <;> simp <;> omega

/-- **لا أضعفَ ولا أقوى في المدى:** نظامان يتّفقان في الترخيص والكتابة يتّفقان في حكم كلّ ثنائيٍّ وفي طول إتمامه. -/
theorem wahid_mada {Y : Type} (M M' : Marifa Y) (h : ∀ y, M.rukhsa y ↔ M'.rukhsa y) (hk : ∀ y, M.kataba y = M'.kataba y)
    (bs : List Bool) :
    M.hukm bs = M'.hukm bs ∧ (M.itmam bs).map List.length = (M'.itmam bs).map List.length := by
  have hq : ∀ bs, M.Maqbul bs ↔ M'.Maqbul bs := fun bs => by
    rw [M.maqbul_iff, M'.maqbul_iff]
    exact ⟨fun ⟨y, a, b⟩ => ⟨y, (h y).mp a, by rw [← hk]; exact b⟩, fun ⟨y, a, b⟩ => ⟨y, (h y).mpr a, by rw [hk]; exact b⟩⟩
  have hy : M.Yutamm bs ↔ M'.Yutamm bs :=
    ⟨fun ⟨v, hv⟩ => ⟨v, (hq _).mp hv⟩, fun ⟨v, hv⟩ => ⟨v, (hq _).mpr hv⟩⟩
  constructor
  · obtain ⟨a, b, c⟩ := M.thulathiyya bs
    obtain ⟨a', b', c'⟩ := M'.thulathiyya bs
    cases e : M.hukm bs with
    | maqbul => exact (a'.mpr ((hq _).mp (a.mp e))).symm
    | naqis => exact (b'.mpr ⟨fun x => (b.mp e).1 ((hq _).mpr x), hy.mp (b.mp e).2⟩).symm
    | mardud => exact (c'.mpr fun x => c.mp e (hy.mpr x)).symm
  · cases e : M.itmam bs with
    | none =>
      cases e' : M'.itmam bs with
      | none => rfl
      | some v' =>
        have := (M.itmam_iff bs).mpr ⟨v', (hq _).mpr (M'.itmam_yuqra bs v' e')⟩
        rw [e] at this; exact Bool.noConfusion this
    | some v =>
      cases e' : M'.itmam bs with
      | none =>
        have := (M'.itmam_iff bs).mpr ⟨v, (hq _).mp (M.itmam_yuqra bs v e)⟩
        rw [e'] at this; exact Bool.noConfusion this
      | some v' =>
        have h1 := M.itmam_aqsar bs v e v' ((hq _).mpr (M'.itmam_yuqra bs v' e'))
        have h2 := M'.itmam_aqsar bs v' e' v ((hq _).mp (M.itmam_yuqra bs v e))
        exact congrArg some (Nat.le_antisymm h1 h2)

/-- ترقيمُ المقبول بالثنائيّات: `wallid` يولّد من كلّ عنوانٍ مقبولًا، و`unwan` عنوانُ المقبول. -/
structure Tarqim {Y : Type} (M : Marifa Y) where
  wallid : List Bool → List Bool
  unwan : List Bool → List Bool
  maqbul : ∀ a, M.Maqbul (wallid a)
  unwan_wallid : ∀ a, unwan (wallid a) = a
  wallid_unwan : ∀ bs, M.Maqbul bs → wallid (unwan bs) = bs

/-- **التوليدُ شاملٌ بلا تكرار:** كلُّ ثنائيٍّ يولّد مقبولًا، وكلُّ مقبولٍ يولّده ثنائيٌّ واحدٌ بعينه. -/
theorem tawlid_shamil {Y : Type} {M : Marifa Y} (T : Tarqim M) :
    (∀ a, M.Maqbul (T.wallid a)) ∧ ∀ bs, M.Maqbul bs → ∃ a, T.wallid a = bs ∧ ∀ a', T.wallid a' = bs → a' = a :=
  ⟨T.maqbul, fun bs h => ⟨T.unwan bs, T.wallid_unwan bs h, fun a' e => by rw [← T.unwan_wallid a', e]⟩⟩

end Marifa

end Nizam.Taghtiya
