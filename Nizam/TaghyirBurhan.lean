import Nizam.TaghyirMarifi
import Nizam.MarifaMahsuba

/-!
# برهانُ التغيير المعرفيّ: وجوهُ الوراثة ومنعُ التسرّب، والأمثلةُ المضادّة لصيغ المرفق، وكلُّ ثنائيٍّ واقعة

الطلبُ والنطاقُ في `Nizam/TaghyirMarifi.lean`. و«المرفق» هنا «نظام المحرف المحسوب: من الحدث إلى القابلية الأنطولوجية»، وأرقامُ فقراته أرقامُه.

**١. وجوهُ الخاصّة.** المرفقُ (§2) يقسم وراثةَ الخواصّ إلى جوهريٍّ وعرضيٍّ ومشتقّ، ويكتب «منع التسرّب» شعارًا بلا مبرهنة. وهنا الوجهان قضايا، والهيئاتُ أربع (`Shakl`): الجوهريُّ ينزل من النوع
إلى ما تحته؛ واللزومُ الجوهريُّ بين خاصّتين يحفظ الوجه؛ واللزومُ العرضيُّ يحتاج سياقًا ولا يُخرج إلّا عرضيًّا؛ والعرضيُّ يصير جوهريًّا بشاهدِ ترقيةٍ وحده. و«المشتقّ» ليس وجهًا ثالثًا: هو
طريقُ الثبوت، وسجلُّه السلسلةُ التي يقبلها الفاحص (`TaghyirMarifi.fahis_tamm`). ولكلّ قاعدةٍ من هذه الهيئات وكلّ أصولٍ بلا شاهدِ ترقية: لا يغيّر العرضيُّ حكمًا جوهريًّا (`la_tasarrub`)،
ولا جوهريَّ بلا أصلٍ جوهريّ (`la_jawhari_bila_asl`)، ولا يتعدّى العرضيُّ نوعَه (`aradi_la_yataadda`)؛ والسلالةُ ترث ما قبلها مهما طالت (`wiratha_silala`)؛ والترقيةُ وسحبُها بالمثال (`tarqiya_bi_shahid`).

**٢. الأمثلةُ المضادّة لصيغ المرفق كما كُتبت.** المشتقُّ يُسرّب (`mushtaqq_yatasarrab`، §2)؛ و«انتقاليّة» لا تمنع الدَّور، وتمنعه الرتبة (`intiqal_la_yamna_dawr`، `silala_bila_dawr`، §1)؛
وشرطُ §6 «لكلّ إضافةٍ شاهدٌ يشهد لها» يستوفيه كلُّ تغييرٍ ما لم يُعرَّف «يشهد» (`shart_la_yamna`)، وإن فُسّر بشاهدٍ مستقلٍّ يحمل كلَّ إضافةٍ منع الاشتقاق (`mustaqill_yamna_ishtiqaq`)؛ وبوّابةٌ من
المصدر وحده لا تفرّق نمطين للّفظ الواحد (`bawwaba_min_masdar`، §5–6)؛ ومثالُ §7 على قواعده هو لا يُخرج «متكرر» الذي أثبته (`mithal_murfaq`).

**٣. كلُّ ثنائيٍّ واقعة** (على `Nizam/MarifaMahsuba.lean`): لكلّ تعيينٍ `wadaa` لما تودِعه الجملة، كتابةُ الجملة المرخَّصة واقعتُها (`waqia_kataba`)، وكلُّ ثنائيٍّ عنوانًا يولّد واقعةَ جملته
(`waqia_tawlid`)، والناقصُ والمردودُ لا يغيّران شيئًا (`waqia_ghayr`)، وما تبلغه القراءةُ لا يتبع ترتيبًا ولا تكرارًا (`qiraa_tartib`).

**٤. `burhan_taghyir : Burhan`** يجمعها في أربعةَ عشرَ حقلًا بلا فرضٍ خارج عباراتها.

**حدُّه.** `wadaa` معطًى: أيُّ قضايا تودِعها الجملةُ يقرّره مصدرٌ لا هذه القطعة، ولا يُدّعى هنا معنًى لجملة. وقواعدُ `qMithal` قواعدُ المرفق نُقلت لتُمتحن، لا حكمٌ على العربيّة. والأوجهُ والهيئاتُ
الأربع تعيينُ البنّاء. ولم تُبنَ أنماطُ المصدر (المرّة والهيئة والمطلق والصناعيّ والمؤوّل) بوّاباتٍ: حكمٌ من مصدرٍ يحتاج ضابطًا مجمَّدًا.

المبرهنات 18 بالمعيار الموحَّد: 13 لكلّ، و3 على الشاهد (`tarqiya_bi_shahid`، `mustaqill_yamna_ishtiqaq`، `mithal_murfaq`)، و2 وجودٌ بمثالٍ مبنيّ (`intiqal_la_yamna_dawr`، `shart_la_yamna`).
-/

namespace Nizam.TaghyirBurhan

open _root_.Qaida Nizam.TaghyirMarifi Nizam.MarifaMahsuba

/-! ## ١. وجوهُ الخاصّة ووراثتُها: جبرٌ واحد، ومنعُ التسرّب مبرهنةٌ فيه -/

/-- وجهُ ثبوت الخاصّة: عرضيٌّ أو جوهريّ. -/
inductive Wajh where
  | aradi
  | jawhari
  deriving DecidableEq, Repr

/-- القضايا التي يحكم بها جبرُ الوراثة، على أنواعٍ `T` وخواصّ `K`. -/
inductive Qadiyya (T K : Type) where
  /-- للنوع خاصّةٌ بوجهها. -/
  | lahu (w : Wajh) (t : T) (k : K)
  /-- الأولى تلزمها الثانية: لزومًا جوهريًّا، أو عرضيًّا يحتاج سياقًا. -/
  | luzum (w : Wajh) (k₁ k₂ : K)
  /-- السياقُ مطابقٌ في النوع. -/
  | siyaq (t : T)
  /-- الأوّلُ تحت الثاني. -/
  | taht (adna ala : T)
  /-- شاهدُ ترقية: العرضيُّ جوهريٌّ في هذا النوع. -/
  | tarqiya (t : T) (k : K)
  deriving DecidableEq, Repr

variable {T K : Type}

/-- هيئاتُ القوانين الأربع: وراثةُ الجوهريّ نزولًا؛ واللزومُ الجوهريُّ يحفظ الوجه؛ واللزومُ العرضيُّ بسياقه لا يُخرج إلّا عرضيًّا؛ والترقيةُ بشاهدها. -/
inductive Shakl : Qanun (Qadiyya T K) → Prop
  | wiratha (s : String) (t₂ t₁ : T) (k : K) : Shakl ⟨s, [.lahu .jawhari t₁ k, .taht t₂ t₁], .lahu .jawhari t₂ k⟩
  | luzumJ (s : String) (w : Wajh) (t : T) (k₁ k₂ : K) : Shakl ⟨s, [.lahu w t k₁, .luzum .jawhari k₁ k₂], .lahu w t k₂⟩
  | luzumA (s : String) (w : Wajh) (t : T) (k₁ k₂ : K) : Shakl ⟨s, [.lahu w t k₁, .luzum .aradi k₁ k₂, .siyaq t], .lahu .aradi t k₂⟩
  | tarqiya (s : String) (t : T) (k : K) : Shakl ⟨s, [.lahu .aradi t k, .tarqiya t k], .lahu .jawhari t k⟩

/-- لا شاهدَ ترقيةٍ في الأصول. -/
def BilaTarqiya (A : Qadiyya T K → Prop) : Prop := ∀ t k, ¬ A (.tarqiya t k)

/-- العرضيُّ من الأصول: خاصّةٌ عرضيّة، ولزومٌ عرضيّ، وسياق. -/
def Aradi : Qadiyya T K → Prop
  | .lahu .aradi _ _ => True
  | .luzum .aradi _ _ => True
  | .siyaq _ => True
  | _ => False

/-- **منعُ التسرّب، لكلّ قاعدةٍ من هذه الهيئات وكلّ أصول:** بلا شاهدِ ترقية، ما يُرخَّص جوهريًّا هو هو، بقي العرضيُّ من الأصول أو زال أو تبدّل. -/
theorem la_tasarrub {q : Qaida (Qadiyya T K)} (hq : ∀ r ∈ q.qawanin, Shakl r) {A B : Qadiyya T K → Prop}
    (hA : BilaTarqiya A) (hAB : ∀ x, ¬ Aradi x → A x → B x) (t : T) (k : K)
    (h : Murakhkhas q A (.lahu .jawhari t k)) : Murakhkhas q B (.lahu .jawhari t k) := by
  refine hal_asghar (S := fun x => match x with
    | .lahu .jawhari t k => Murakhkhas q B (.lahu .jawhari t k)
    | .tarqiya _ _ => False
    | .luzum .jawhari k₁ k₂ => B (.luzum .jawhari k₁ k₂)
    | .taht a b => B (.taht a b)
    | _ => True) ?_ ?_ _ h
  · intro x hx
    match x with
    | .lahu .jawhari t k => exact .asl (hAB _ (fun h => h) hx)
    | .lahu .aradi _ _ => exact trivial
    | .luzum .jawhari _ _ => exact hAB _ (fun h => h) hx
    | .luzum .aradi _ _ => exact trivial
    | .siyaq _ => exact trivial
    | .taht _ _ => exact hAB _ (fun h => h) hx
    | .tarqiya t k => exact hA t k hx
  · intro r hr hm
    cases hq r hr with
    | wiratha s t₂ t₁ k =>
      have h1 := hm (.lahu .jawhari t₁ k) (by simp)
      have h2 := hm (.taht t₂ t₁) (by simp)
      refine .qanun _ hr fun m hm' => ?_
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hm'
      rcases hm' with rfl | rfl
      · exact h1
      · exact .asl h2
    | luzumJ s w t k₁ k₂ =>
      cases w with
      | aradi => exact trivial
      | jawhari =>
        have h1 := hm (.lahu .jawhari t k₁) (by simp)
        have h2 := hm (.luzum .jawhari k₁ k₂) (by simp)
        refine .qanun _ hr fun m hm' => ?_
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hm'
        rcases hm' with rfl | rfl
        · exact h1
        · exact .asl h2
    | luzumA s w t k₁ k₂ => exact trivial
    | tarqiya s t k => exact absurd (hm (.tarqiya t k) (by simp)) (fun h => h)

/-- **ولا جوهريَّ من عدم:** بلا أصلٍ جوهريٍّ ولا شاهدِ ترقيةٍ لا تُرخَّص خاصّةٌ جوهريّةٌ لنوع. -/
theorem la_jawhari_bila_asl {q : Qaida (Qadiyya T K)} (hq : ∀ r ∈ q.qawanin, Shakl r) {A : Qadiyya T K → Prop}
    (hA : BilaTarqiya A) (hJ : ∀ t k, ¬ A (.lahu .jawhari t k)) (t : T) (k : K) : ¬ Murakhkhas q A (.lahu .jawhari t k) := by
  intro h
  refine hal_asghar (S := fun x => match x with
    | .lahu .jawhari _ _ => False
    | .tarqiya _ _ => False
    | _ => True) ?_ ?_ _ h
  · intro x hx
    match x with
    | .lahu .jawhari t k => exact hJ t k hx
    | .tarqiya t k => exact hA t k hx
    | .lahu .aradi _ _ => exact trivial
    | .luzum _ _ _ => exact trivial
    | .siyaq _ => exact trivial
    | .taht _ _ => exact trivial
  · intro r hr hm
    cases hq r hr with
    | wiratha s t₂ t₁ k => exact absurd (hm (.lahu .jawhari t₁ k) (by simp)) (fun h => h)
    | luzumJ s w t k₁ k₂ =>
      cases w with
      | aradi => exact trivial
      | jawhari => exact absurd (hm (.lahu .jawhari t k₁) (by simp)) (fun h => h)
    | luzumA s w t k₁ k₂ => exact trivial
    | tarqiya s t k => exact absurd (hm (.tarqiya t k) (by simp)) (fun h => h)

/-- **والعرضيُّ لا يتعدّى نوعَه:** بلا شاهدِ ترقية، ما يُرخَّص لنوعٍ بأيّ وجهٍ هو هو، تبدّلت عرضيّاتُ سائر الأنواع أو زالت. -/
theorem aradi_la_yataadda {q : Qaida (Qadiyya T K)} (hq : ∀ r ∈ q.qawanin, Shakl r) {A B : Qadiyya T K → Prop}
    (hA : BilaTarqiya A) (t : T) (hAB : ∀ x, (∀ t' k, x = .lahu .aradi t' k → t' = t) → A x → B x) (w : Wajh) (k : K)
    (h : Murakhkhas q A (.lahu w t k)) : Murakhkhas q B (.lahu w t k) := by
  have key := hal_asghar (q := q) (A := A) (S := fun x => match x with
    | .lahu .jawhari t' k => Murakhkhas q B (.lahu .jawhari t' k)
    | .lahu .aradi t' k => t' = t → Murakhkhas q B (.lahu .aradi t' k)
    | .tarqiya _ _ => False
    | x => B x) ?_ ?_ _ h
  · cases w with
    | aradi => exact key rfl
    | jawhari => exact key
  · intro x hx
    match x with
    | .lahu .jawhari t' k => exact .asl (hAB _ (fun _ _ e => by cases e) hx)
    | .lahu .aradi t' k => exact fun e => .asl (hAB _ (fun _ _ e' => by cases e'; exact e) hx)
    | .luzum _ _ _ => exact hAB _ (fun _ _ e => by cases e) hx
    | .siyaq _ => exact hAB _ (fun _ _ e => by cases e) hx
    | .taht _ _ => exact hAB _ (fun _ _ e => by cases e) hx
    | .tarqiya t k => exact hA t k hx
  · intro r hr hm
    cases hq r hr with
    | wiratha s t₂ t₁ k =>
      have h1 := hm (.lahu .jawhari t₁ k) (by simp)
      have h2 := hm (.taht t₂ t₁) (by simp)
      refine .qanun _ hr fun m hm' => ?_
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hm'
      rcases hm' with rfl | rfl
      · exact h1
      · exact .asl h2
    | luzumJ s w t' k₁ k₂ =>
      have h2 := hm (.luzum .jawhari k₁ k₂) (by simp)
      cases w with
      | aradi =>
        intro e
        have h1 := hm (.lahu .aradi t' k₁) (by simp) e
        refine .qanun _ hr fun m hm' => ?_
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hm'
        rcases hm' with rfl | rfl
        · exact h1
        · exact .asl h2
      | jawhari =>
        have h1 := hm (.lahu .jawhari t' k₁) (by simp)
        refine .qanun _ hr fun m hm' => ?_
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hm'
        rcases hm' with rfl | rfl
        · exact h1
        · exact .asl h2
    | luzumA s w t' k₁ k₂ =>
      intro e
      have h2 := hm (.luzum .aradi k₁ k₂) (by simp)
      have h3 := hm (.siyaq t') (by simp)
      have h1 : Murakhkhas q B (.lahu w t' k₁) := by
        have := hm (.lahu w t' k₁) (by simp)
        cases w with
        | aradi => exact this e
        | jawhari => exact this
      refine .qanun _ hr fun m hm' => ?_
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hm'
      rcases hm' with rfl | rfl | rfl
      · exact h1
      · exact .asl h2
      · exact .asl h3
    | tarqiya s t k => exact absurd (hm (.tarqiya t k) (by simp)) (fun h => h)

/-- **والسلالةُ ترث ما قبلها:** إن كان في القاعدة قانونُ الوراثة لكلّ نوعين وكلّ خاصّة، نزل الجوهريُّ على كلّ سلسلةِ «تحت» مهما طالت. -/
theorem wiratha_silala {q : Qaida (Qadiyya T K)}
    (hq : ∀ (t₂ t₁ : T) (k : K), ∃ s, (⟨s, [.lahu .jawhari t₁ k, .taht t₂ t₁], .lahu .jawhari t₂ k⟩ : Qanun (Qadiyya T K)) ∈ q.qawanin)
    {A : Qadiyya T K → Prop} {t₂ t₁ : T} (h : Relation.TransGen (fun a b => Murakhkhas q A (.taht a b)) t₂ t₁) (k : K)
    (hk : Murakhkhas q A (.lahu .jawhari t₁ k)) : Murakhkhas q A (.lahu .jawhari t₂ k) := by
  have khutwa : ∀ a b, Murakhkhas q A (.taht a b) → Murakhkhas q A (.lahu .jawhari b k) → Murakhkhas q A (.lahu .jawhari a k) := by
    intro a b hab hb
    obtain ⟨s, hs⟩ := hq a b k
    refine .qanun _ hs fun m hm => ?_
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with rfl | rfl
    · exact hb
    · exact hab
  induction h with
  | single hab => exact khutwa _ _ hab hk
  | tail _ hbc ih => exact ih (khutwa _ _ hbc hk)

/-- **والترقيةُ حيث شاهدُها، وسحبُه يردّها:** «له عرضيًّا» و«شاهدُ ترقيةٍ» و«تحته نوع»: يصير جوهريًّا له ولما تحته، وبسحب الشاهد يسقط الجوهريّان وحدهما. -/
def qTarqiya : Qaida (Qadiyya Bool Unit) :=
  ⟨"", [⟨"tarqiya", [.lahu .aradi true (), .tarqiya true ()], .lahu .jawhari true ()⟩,
        ⟨"wiratha", [.lahu .jawhari true (), .taht false true], .lahu .jawhari false ()⟩]⟩

theorem tarqiya_bi_shahid :
    taghyirL qTarqiya [.lahu .aradi true (), .taht false true] [.tarqiya true ()] =
      [.tarqiya true (), .lahu .jawhari true (), .lahu .jawhari false ()] ∧
    saqitL qTarqiya [.lahu .aradi true (), .taht false true, .tarqiya true ()] [.tarqiya true ()] =
      [.tarqiya true (), .lahu .jawhari true (), .lahu .jawhari false ()] ∧
    taghyirL qTarqiya [.taht false true] [.lahu .aradi true ()] = [.lahu .aradi true ()] := by decide

/-! ## ٢. الأمثلةُ المضادّة لصيغ المرفق -/

/-- **صيغةُ المشتقّ تُسرّب:** كما كُتبت («سجلُّ اشتقاقٍ بين الأولى والثانية، فالثانيةُ للنوع») لا تشترط أن تكون الأولى له، فتعطي الثانيةَ لكلّ نوع. -/
theorem mushtaqq_yatasarrab {T K : Type} (lahu : T → K → Prop) (der : K → K → Prop)
    (h : ∀ p₁ p₂, der p₁ p₂ → ∀ t, lahu t p₂) {p₁ p₂ : K} (hd : der p₁ p₂) : ∀ t, ¬ lahu t p₁ → lahu t p₂ :=
  fun t _ => h p₁ p₂ hd t

/-- **«انتقاليّة» وحدها لا تمنع الدَّور:** علاقةٌ انتقاليّةٌ كلٌّ من طرفيها سلالةٌ من الآخر. -/
theorem intiqal_la_yamna_dawr : ∃ R : Bool → Bool → Prop,
    (∀ a b c, R a b → R b c → R a c) ∧ R false true ∧ R true false := ⟨fun _ _ => True, by simp⟩

/-- **والسلالةُ إغلاقُ خطوةِ «فصيلة من»، وشرطُها رتبة:** إن نزلت كلُّ خطوةٍ برتبةٍ فلا شيءَ سلالةٌ من نفسه. -/
theorem silala_bila_dawr {T : Type} {fasila : T → T → Prop} (rutba : T → Nat) (h : ∀ a b, fasila a b → rutba a < rutba b) :
    ∀ a, ¬ Relation.TransGen fasila a a := by
  have key : ∀ a b, Relation.TransGen fasila a b → rutba a < rutba b := by
    intro a b hab
    induction hab with
    | single hb => exact h _ _ hb
    | tail _ hc ih => exact Nat.lt_trans ih (h _ _ hc)
  exact fun a ha => Nat.lt_irrefl _ (key a a ha)

/-- **شرطُ «لكلّ إضافةٍ شاهدٌ يشهد لها» لا يمنع شيئًا ما لم يُعرَّف «يشهد»:** لكلّ قائمة إضافاتٍ شاهدٌ وشهادةٌ يستوفيانه. -/
theorem shart_la_yamna {D : Type} (idafat : List D) :
    ∃ (W : Type) (yashhad : W → D → Prop), ∀ d ∈ idafat, ∃ w, yashhad w d := ⟨Unit, fun _ _ => True, fun _ _ => ⟨(), trivial⟩⟩

/-- **وإن اشتُرط لكلّ إضافةٍ شاهدٌ مستقلٌّ يحملها امتنع الاشتقاق:** قانونٌ واحدٌ وواقعةٌ من قضيّةٍ واحدة، وتغييرُها قضيّتان ثانيتُهما ليست في الواقعة. -/
theorem mustaqill_yamna_ishtiqaq :
    taghyirL ⟨"", [⟨"", [false], true⟩]⟩ [] [false] = [false, true] ∧ true ∉ [false] := by decide

/-- **بوّابةٌ من المصدر وحده لا تفرّق نمطيه:** إن كان للّفظ الواحد نمطان مختلفا البوّابة (كـ«ضَرْبَةً» مرّةً ومفعولًا مطلقًا) فلا دالّةَ في اللفظ تعطي بوّابةَ كلّ نمط. -/
theorem bawwaba_min_masdar {M N G : Type} {namat : M → N → Prop} {bawwaba : N → G} {m : M} {p₁ p₂ : N}
    (h₁ : namat m p₁) (h₂ : namat m p₂) (h : bawwaba p₁ ≠ bawwaba p₂) :
    ¬ ∃ f : M → G, ∀ m p, namat m p → f m = bawwaba p :=
  fun ⟨_, hf⟩ => h ((hf m p₁ h₁).symm.trans (hf m p₂ h₂))

/-- مثالُ المرفق (§7) بقواعده هو: الأصولُ ما ذكره في الحدث والنمط والوصف، والنتائجُ ما نسبه إليها. -/
inductive Mithal where
  | hadath
  | fail
  | maful
  | mutlaq
  | marra
  | shadid
  | darib
  | madrub
  | quwwa
  | mutakarrir
  deriving DecidableEq, Repr

/-- قواعدُ المرفق كما قالها: الفاعلُ ضارب، والمفعولُ مضروب، والمفعولُ المطلق يفتح القوّة، والتكرارُ «يُفعَّل بنمط المرّة». -/
def qMithal : Qaida Mithal :=
  ⟨"murfaq", [⟨"darib", [.hadath, .fail], .darib⟩, ⟨"madrub", [.hadath, .maful], .madrub⟩,
    ⟨"quwwa", [.hadath, .mutlaq], .quwwa⟩, ⟨"takrar", [.hadath, .marra], .mutakarrir⟩]⟩

/-- **مثالُ المرفق على قواعده نفسِها:** التغييرُ «ضارب» و«مضروب» و«قوّة» مع ما في الواقعة، و«متكرر» الذي أثبته ليس منه؛ ويصير منه إن كان النمطُ مرّة.
وتكرارُ الواقعة لا يزيد شيئًا، وسحبُ الفاعل يُسقط «ضارب» وحده معه. -/
theorem mithal_murfaq :
    taghyirL qMithal [] [.hadath, .fail, .maful, .mutlaq, .shadid] =
      [.hadath, .fail, .maful, .mutlaq, .shadid, .darib, .madrub, .quwwa] ∧
    .mutakarrir ∉ taghyirL qMithal [] [.hadath, .fail, .maful, .mutlaq, .shadid] ∧
    .mutakarrir ∈ taghyirL qMithal [] [.hadath, .fail, .maful, .marra, .shadid] ∧
    taghyirL qMithal [.hadath, .fail, .maful, .mutlaq, .shadid] [.hadath, .fail, .maful, .mutlaq, .shadid] = [] ∧
    saqitL qMithal [.hadath, .fail, .maful, .mutlaq, .shadid] [.fail] = [.fail, .darib] := by decide

/-! ## ٣. كلُّ ثنائيٍّ واقعة -/

variable {P : Type}

/-- **الثنائيُّ واقعةً:** ما تودِعه جملتُه إن كان مقبولًا، ولا شيءَ من ناقصٍ ولا مردود. -/
def waqia (wadaa : Jumla → List P) (bs : List Bool) : List P :=
  match fassir bs with
  | .maqbul S => wadaa S
  | _ => []

/-- كتابةُ الجملة المرخَّصة واقعتُها بعينها. -/
theorem waqia_kataba (wadaa : Jumla → List P) {S : Jumla} (h : Rukhsa S) : waqia wadaa (katabaJ S) = wadaa S := by
  unfold waqia
  rw [(fassir_maqbul (katabaJ S) S).2 ⟨h, rfl⟩]

/-- **وكلُّ ثنائيٍّ عنوانًا يولّد واقعةً:** واقعةُ الجملة التي يولّدها. -/
theorem waqia_tawlid (wadaa : Jumla → List P) (a : List Bool) : waqia wadaa (wallid a) = wadaa (tawlid a) := by
  obtain ⟨h, e⟩ := tawlid_murakhkhas a
  rw [← e]
  exact waqia_kataba wadaa h

/-- **وما لا جملةَ مرخَّصةً له لا يغيّر شيئًا**، في كلّ قاعدةٍ وكلّ حال. -/
theorem waqia_ghayr (q : Qaida P) (A : P → Prop) (wadaa : Jumla → List P) {bs : List Bool}
    (h : ¬ ∃ S, Rukhsa S ∧ katabaJ S = bs) : waqia wadaa bs = [] ∧ ∀ p, ¬ taghyir q A (· ∈ waqia wadaa bs) p := by
  have e : waqia wadaa bs = [] := by
    unfold waqia
    split
    · rename_i S hS
      exact absurd ⟨S, (fassir_maqbul bs S).1 hS⟩ h
    · rfl
  refine ⟨e, ?_⟩
  rw [e]
  exact (la_taghyir_iff q A _).2 fun w hw => absurd hw List.not_mem_nil

/-- الأصولُ بعد قراءة ثنائيّاتٍ واحدًا واحدًا. -/
def qiraa (wadaa : Jumla → List P) (A : P → Prop) (bss : List (List Bool)) : P → Prop :=
  bss.foldl (fun A bs => jam A (· ∈ waqia wadaa bs)) A

theorem qiraa_iff (wadaa : Jumla → List P) : ∀ (bss : List (List Bool)) (A : P → Prop) (p : P),
    qiraa wadaa A bss p ↔ A p ∨ ∃ bs ∈ bss, p ∈ waqia wadaa bs := by
  intro bss
  induction bss with
  | nil => intro A p; simp [qiraa]
  | cons b bss ih =>
    intro A p
    have : qiraa wadaa A (b :: bss) = qiraa wadaa (jam A (· ∈ waqia wadaa b)) bss := rfl
    rw [this, ih]
    simp only [jam, List.mem_cons, exists_eq_or_imp, or_assoc]

/-- **والقراءةُ لا يغيّرها ترتيبٌ ولا تكرار:** مجموعتان من الثنائيّات بأعيانٍ واحدة تُبلغان حالًا واحدة. -/
theorem qiraa_tartib (q : Qaida P) (wadaa : Jumla → List P) (A : P → Prop) {bss bss' : List (List Bool)}
    (h : ∀ bs, bs ∈ bss ↔ bs ∈ bss') (p : P) :
    Murakhkhas q (qiraa wadaa A bss) p ↔ Murakhkhas q (qiraa wadaa A bss') p := by
  have e : qiraa wadaa A bss = qiraa wadaa A bss' := funext fun p => propext (by
    rw [qiraa_iff, qiraa_iff]
    simp only [h])
  rw [e]

/-! ## ٤. البرهان -/

/-- **التغييرُ المعرفيُّ المرخَّص المحسوب:** أربعةَ عشرَ حقلًا على قاعدةٍ وأصولٍ وواقعةٍ أيًّا كانت. -/
structure Burhan : Prop where
  /-- ١. الحالُ أصغرُ مغلقٍ يحوي الأصول. -/
  hal : ∀ {P : Type} (q : Qaida P) (A : P → Prop), (∀ p, A p → Murakhkhas q A p) ∧ Mughlaq q (Murakhkhas q A) ∧
    ∀ S : P → Prop, (∀ p, A p → S p) → Mughlaq q S → ∀ p, Murakhkhas q A p → S p
  /-- ٢. ولا إضافةَ بلا شاهدٍ جديد، ولا تغييرَ إذا وفقط إذا كان كلُّ شاهدٍ مرخَّصًا من قبل. -/
  shahid : ∀ {P : Type} (q : Qaida P) (A W : P → Prop), (∀ p, taghyir q A W p → ∃ w, W w ∧ taghyir q A W w) ∧
    ((∀ p, ¬ taghyir q A W p) ↔ ∀ w, W w → Murakhkhas q A w)
  /-- ٣. وهو الحدُّ الأدنى المكتمل: لا زيادةَ أقلُّ منه تُغلق ما كان على الواقعة. -/
  adna : ∀ {P : Type} (q : Qaida P) (A W : P → Prop),
    (Mughlaq q (jam (Murakhkhas q A) (taghyir q A W)) ∧ ∀ w, W w → jam (Murakhkhas q A) (taghyir q A W) w) ∧
    ∀ D : P → Prop, Mughlaq q (jam (Murakhkhas q A) D) → (∀ w, W w → jam (Murakhkhas q A) D w) → ∀ p, taghyir q A W p → D p
  /-- ٤. ودالّةٌ في الحال والواقعة: لا تكفي الواقعةُ وحدها. -/
  hala : ∀ {P : Type} (q : Qaida P) (W : P → Prop), (∃ w, W w ∧ ¬ Murakhkhas q khali w) →
    ¬ ∃ f : P → Prop, ∀ (A : P → Prop) (p : P), taghyir q A W p ↔ f p
  /-- ٥. والتتابعُ جمعٌ بلا تكرار، والواقعةُ ثانيةً لا تزيد. -/
  taaqub : ∀ {P : Type} (q : Qaida P) (A W₁ W₂ : P → Prop) (p : P),
    (taghyir q A (jam W₁ W₂) p ↔ taghyir q A W₁ p ∨ taghyir q (jam A W₁) W₂ p) ∧
    ¬ (taghyir q A W₁ p ∧ taghyir q (jam A W₁) W₂ p) ∧ ¬ taghyir q (jam A W₁) W₁ p
  /-- ٦. والسحبُ يردّ ما زادته الواقعةُ بعينه إن لم يكن شيءٌ منها أصلًا قبلها؛ ويُبقي ما له سندٌ منتهٍ لا يمسّ المسحوب، وحده. -/
  sahb : ∀ {P : Type} (q : Qaida P) (A W : P → Prop) (p : P),
    ((∀ x, A x → ¬ W x) → (saqit q (jam A W) W p ↔ taghyir q A W p)) ∧
    (Murakhkhas q (tarh A W) p ↔ ∃ L : List P, (∀ x ∈ L, A x ∧ ¬ W x) ∧ Murakhkhas q (· ∈ L) p)
  /-- ٧. وباسمٍ لكلّ إيداعٍ يتمّ الردُّ بلا شرطٍ على القول: سحبُ الاسم يردّ الحالَ، ويُسقط ما زادته واقعتُه بعينه. -/
  huwiyya : ∀ {P H : Type} (q : Qaida P) (D : H → P → Prop) (h₀ : H), (∀ p, ¬ D h₀ p) → ∀ (W : P → Prop) (p : P),
    (Murakhkhas q (fi (radd (idaa D h₀ W) h₀)) p ↔ Murakhkhas q (fi D) p) ∧
    (Murakhkhas q (fi (idaa D h₀ W)) p ∧ ¬ Murakhkhas q (fi (radd (idaa D h₀ W) h₀)) p ↔ taghyir q (fi D) W p)
  /-- ٨. وأدنى ما يُحفظ: للنموّ وحده الحالُ، وللنموّ والسحب الأصولُ أنفسُها. -/
  dhakira : ∀ {P : Type} (q : Qaida P) (A B : P → Prop),
    (Jada.Mutakafi (numuw q) A B ↔ ∀ p, Murakhkhas q A p ↔ Murakhkhas q B p) ∧
    ((∀ r ∈ q.qawanin, r.muqaddimat ≠ []) → (Jada.Mutakafi (numuwSahb q) A B ↔ ∀ p, A p ↔ B p))
  /-- ٩. والحسابُ تامٌّ سليم: التغييرُ والساقطُ قائمتان محسوبتان على كلّ أصولٍ منتهية. -/
  hisab : ∀ {P : Type} [DecidableEq P] (q : Qaida P) (l w : List P) (p : P),
    (p ∈ taghyirL q l w ↔ taghyir q (· ∈ l) (· ∈ w) p) ∧ (p ∈ saqitL q l w ↔ saqit q (· ∈ l) (· ∈ w) p)
  /-- ١٠. ولكلّ مرخَّصٍ سلسلةٌ يقبلها فاحصُ المحرّك، ولا يقبل غيرَه. -/
  shahada : ∀ {P : Type} [DecidableEq P] (q : Qaida P) (a : P → Bool) (p : P),
    Murakhkhas q (fun x => a x = true) p ↔ ∃ ks, maqbul q a ⟨p, ks⟩ = true
  /-- ١١. ولا قابليّةَ بلا بوّابتها: ما في مقدّمات كلّ قانونٍ يُنتجه قضيّةٌ بعينها لا تزيده واقعةٌ إلّا وهو فيها أو تلك القضيّةُ مرخَّصةٌ بعدها. -/
  bawwaba : ∀ {P : Type} (q : Qaida P) (A W : P → Prop) (c n : P), (∀ r ∈ q.qawanin, r.natija = c → n ∈ r.muqaddimat) →
    taghyir q A W c → W c ∨ Murakhkhas q (jam A W) n
  /-- ١٢. ولا يتسرّب عرضيٌّ إلى جوهريٍّ بلا شاهدِ ترقية. -/
  tasarrub : ∀ {T K : Type} (q : Qaida (Qadiyya T K)), (∀ r ∈ q.qawanin, Shakl r) → ∀ A B : Qadiyya T K → Prop,
    BilaTarqiya A → BilaTarqiya B → (∀ x, ¬ Aradi x → (A x ↔ B x)) →
    ∀ t k, Murakhkhas q A (.lahu .jawhari t k) ↔ Murakhkhas q B (.lahu .jawhari t k)
  /-- ١٣. وكلُّ ثنائيٍّ واقعة: كتابةُ الجملة المرخَّصة واقعتُها، والعنوانُ يولّد واقعةَ جملته، وما سواهما لا يغيّر شيئًا. -/
  thunai : ∀ {P : Type} (q : Qaida P) (A : P → Prop) (wadaa : Jumla → List P) (bs : List Bool),
    (∀ S, Rukhsa S → waqia wadaa (katabaJ S) = wadaa S) ∧ waqia wadaa (wallid bs) = wadaa (tawlid bs) ∧
    ((¬ ∃ S, Rukhsa S ∧ katabaJ S = bs) → ∀ p, ¬ taghyir q A (· ∈ waqia wadaa bs) p)
  /-- ١٤. ولا يغيّر الحالَ ترتيبُ القراءة ولا تكرارُها. -/
  tartib : ∀ {P : Type} (q : Qaida P) (A : P → Prop) (wadaa : Jumla → List P) (bss bss' : List (List Bool)),
    (∀ bs, bs ∈ bss ↔ bs ∈ bss') → ∀ p, Murakhkhas q (qiraa wadaa A bss) p ↔ Murakhkhas q (qiraa wadaa A bss') p

theorem burhan_taghyir : Burhan where
  hal q A := ⟨fun _ => .asl, hal_mughlaq q A, fun _ => hal_asghar⟩
  shahid q A W := ⟨fun _ => shahid_jadid, la_taghyir_iff q A W⟩
  adna := adna_mukammil
  hala _ _ h := la_dalla_min_alwaqia h
  taaqub q A W₁ W₂ p := ⟨TaghyirMarifi.taaqub q A W₁ W₂ p, taaqub_munfasil q A W₁ W₂ p, tikrar q A W₁ p⟩
  sahb q A W p := ⟨fun h => (irtijaa q A W h p).2, baqi_iff q A W p⟩
  huwiyya := irtijaa_bihuwiyya
  dhakira q A B := ⟨mutakafi_numuw q A B, fun h => mutakafi_numuwSahb h A B⟩
  hisab q l w p := ⟨mem_taghyirL q l w p, mem_saqitL q l w p⟩
  shahada := fahis_tamm
  bawwaba _ _ _ _ _ := bawwaba_lazima
  tasarrub _ hq _ _ hA hB hAB t k :=
    ⟨la_tasarrub hq hA (fun x hx => (hAB x hx).1) t k, la_tasarrub hq hB (fun x hx => (hAB x hx).2) t k⟩
  thunai q A wadaa bs := ⟨fun _ => waqia_kataba wadaa, waqia_tawlid wadaa bs, fun h => (waqia_ghayr q A wadaa h).2⟩
  tartib q A wadaa _ _ h := qiraa_tartib q wadaa A h

end Nizam.TaghyirBurhan
