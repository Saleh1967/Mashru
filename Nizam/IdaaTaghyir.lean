import Nizam.IdaaBurhan
import Nizam.TaghyirBurhan
import A116.Unicode
import Nizam.Bitat

/-!
# التغييرُ من النصّ نفسِه: ما تغيّره الجملةُ في المعرفة هو ما أودعته وما يلزم عنه، باسمها، لا غير

الطلبُ والنطاقُ في `Nizam/IdaaNass.lean`، والمودَعُ `idaa` وبراهينُه في `Nizam/IdaaBurhan.lean`، والتغييرُ المعرفيُّ `taghyir` في `Nizam/TaghyirMarifi.lean` و`Nizam/TaghyirBurhan.lean`.

**١. اسمُ الجملة موضعُها** (`Ism`: مصدرُها ورقمُها فيه). والمودَعُ خواصُّ **الواقعة التي أخبرت بها تلك الجملة** (`Khassa`): علاقةٌ ثابتةٌ بزمنها، أو نفيُ اجتماع علاقاتٍ في زمنه.
ويدخل القاعدةَ قضيّةً **عرضيّةً** لذلك الاسم (`usul`): خبرُ جملةٍ عمّا وقع لا يقول شيئًا عن النوع.

**٢. فالتغيير** لكلّ قاعدةٍ قوانينُها من الهيئات الأربع (`Shakl`)، ولكلّ أصولٍ بلا شاهدِ ترقية، ولكلّ نصّ:
- لا تتغيّر به خاصّةٌ جوهريّةٌ لشيء (`jawhari_thabit`)، ولا شيءٌ عن غير واقعة الجملة (`la_yataadda`)؛ فكلُّ ما يتغيّر عرضيٌّ باسمها (`taghyir_biismiha`).
- وإن كان الاسمُ جديدًا (`Jadid`) فالتغييرُ **بعينه**: المودَعُ وما يلزم عنه بلزومٍ في الأصول (`Yalzam`، `taghyir_iff`). فكلُّ مودَعٍ تغيير (`mudaa_taghyir`)، وما ليس في اللفظ لا يُستنتج
  منه بلا شاهدِ لزومه (`la_qabiliyya_bila_luzum`).
- وما لا يودِع لا يغيّر (`la_idaa_la_taghyir`). وتغييرُ النصّ مجموعُ تغييرات جمله، كلٌّ باسمها، لا يغيّر ما أودعته جملةٌ جارتُها (`taghyir_nass`).

**٣. ولا تناقضَ يُعلم من اللفظ وحده** (`la_tanaqud_min_lafz`): لكلّ جملٍ بأسمائها تفسيرٌ تصدق فيه كلُّها، ولو نفت إحداها تركيبَ الأخرى. والتناقضُ بين مثبتٍ ومنفيٍّ يحتاج **شاهدَ تعيين**: أنّ
زمنَهما واحدٌ وأنّ أطرافَ هذه أطرافُ تلك (`taarud_nass`)؛ والشاهدُ معطًى لا يُستنتج من تكرار اللفظ: المغني يحكي قولَهم في إعادة النكرة والمعرفة (س15254–15255)، ثمّ يقول «ويشكل على ذلك أمور ثلاثة» (س15264).

**٤. وكلُّ ثنائيٍّ واقعةُ نصٍّ واحدٍ أو لا شيء** (`thunai`، `nassMin_iff`): بتّاتُ النصّ بايتاتُه في UTF-8، كلٌّ بثمانية؛ وفكُّها يردّه بعينه، وما لا يفكّ لا يغيّر (`waqiaThunai_ghayr`).

**٥. `burhan_idaa : BurhanIdaa`** يجمعها.

**التعيينات (البنّاء):** أنّ الموضعَ هو الاسم، وأنّ المودَع عرضيٌّ لواقعةٍ باسم الجملة، وصيغةُ شاهد التعيين. ووجها الخاصّة والهيئاتُ الأربع من `Nizam/TaghyirBurhan.lean`، تنتظر إمضاءَ المالك.

**حدُّه.** أنّ حدثين في جملتين واحد، وأنّ «k2» هنا و«k3» هناك شخصٌ واحد، وأنّ المنصوبَ وقع عليه الفعل: شواهدُ لا تُحسب من اللفظ، وهي هنا معاملات. و`idaa` محرّكٌ يقيسه ضابطُه، فالمبرهَنُ
أثرُ ما أخرجه لا صحّةُ إخراجه في اللغة.

المبرهنات 28 بالمعيار الموحَّد، كلُّها لكلّ.
-/

namespace Nizam.IdaaTaghyir

set_option autoImplicit false

open _root_.Qaida Nizam.TaghyirMarifi Nizam.TaghyirBurhan Nizam.IdaaNass

/-! ## ١. الجملةُ باسمها، وخواصُّ واقعتها -/

/-- اسمُ الجملة موضعُها: مصدرُها ورقمُها فيه. -/
structure Ism where
  masdar : String
  mawdi : Nat
  deriving DecidableEq, Repr

/-- خاصّةٌ للواقعة التي أخبرت بها الجملة: علاقةٌ في زمن، أو ألّا تجتمع علاقاتٌ في زمن. -/
inductive Khassa
  | thabit (z : Zaman) (a : Alaqa)
  | nafy (z : Zaman) (l : List Alaqa)
  deriving DecidableEq, Repr

/-- ما يودِعه الحكمُ خواصَّ. -/
def khawass : IdaaNass.Hukm → List Khassa
  | .yudi .muthbat z l => l.map (.thabit z)
  | .yudi .manfi z l => [.nafy z l]
  | _ => []

/-- صدقُ الخاصّة في تفسيرٍ للعلاقات في الأزمنة. -/
def SidqK (I : Zaman → Alaqa → Prop) : Khassa → Prop
  | .thabit z a => I z a
  | .nafy z l => ¬ ∀ a ∈ l, I z a

/-- **المودَعُ يصدق حيث تصدق الجملة** بأيّ قراءةٍ من قراءاتها؛ والمنفيُّ يكافئها. -/
theorem khawass_sadiqa {t : List Char} {q : Quwwa} {z : Zaman} {l : List Alaqa} (h : idaa t = .yudi q z l) (I : Zaman → Alaqa → Prop) :
    (SidqNass (I z) t → ∀ k ∈ khawass (idaa t), SidqK I k) ∧ (q = .manfi → (∀ k ∈ khawass (idaa t), SidqK I k) → SidqNass (I z) t) := by
  rw [h]
  cases q with
  | muthbat =>
    refine ⟨fun hs k hk => ?_, fun e => by cases e⟩
    obtain ⟨a, ha, rfl⟩ := List.mem_map.1 hk
    exact (idaa_lazim h a).1 ha _ hs
  | manfi =>
    refine ⟨fun hs k hk => ?_, fun _ hk => ?_⟩
    · cases List.mem_singleton.1 hk
      exact ((idaa_nafy h).1 _).1 hs
    · exact ((idaa_nafy h).1 _).2 (hk _ (List.mem_singleton.2 rfl))

variable {T K : Type}

/-- قضايا القاعدة: على الأنواع والوقائع، وعلى الخواصّ وما أودعته الجمل. -/
abbrev Q (T K : Type) := Qadiyya (Ism ⊕ T) (Khassa ⊕ K)

/-- خواصُّ الحكم قضايا عرضيّةً باسم الجملة. -/
def usulHukm (h : Ism) (m : IdaaNass.Hukm) : List (Q T K) := (khawass m).map fun k => .lahu .aradi (.inl h) (.inl k)

/-- **ما تودِعه الجملةُ `t` باسمها `h`:** خواصُّ عرضيّةٌ لواقعتها. -/
def usul (h : Ism) (t : List Char) : List (Q T K) := usulHukm h (idaa t)

theorem mem_usul {h : Ism} {t : List Char} {p : Q T K} : p ∈ usul h t ↔ ∃ k ∈ khawass (idaa t), p = .lahu .aradi (.inl h) (.inl k) := by
  simp only [usul, usulHukm, List.mem_map, eq_comm]

/-! ## ٢. التغييرُ باسم الجملة وحدها -/

variable {q : Qaida (Q T K)} {A : Q T K → Prop} {h : Ism} {t : List Char}

/-- لا شاهدَ ترقيةٍ في المودَع. -/
theorem bilaTarqiya_idaa (hA : BilaTarqiya A) (h : Ism) (t : List Char) : BilaTarqiya (jam A (· ∈ usul h t)) := by
  rintro x k (hx | hx)
  · exact hA x k hx
  · obtain ⟨_, _, e⟩ := mem_usul.1 hx
    cases e

/-- **ولا تتغيّر بجملةٍ خاصّةٌ جوهريّةٌ لشيء.** -/
theorem jawhari_thabit (hq : ∀ r ∈ q.qawanin, Shakl r) (hA : BilaTarqiya A) (x : Ism ⊕ T) (k : Khassa ⊕ K) :
    ¬ taghyir q A (· ∈ usul h t) (.lahu .jawhari x k) := fun ⟨h1, h2⟩ =>
  h2 (la_tasarrub hq (bilaTarqiya_idaa hA h t) (fun y hy hW => hW.elim id fun hW => by
    obtain ⟨_, _, rfl⟩ := mem_usul.1 hW
    exact absurd trivial hy) x k h1)

/-- **ولا شيءٌ عن غير واقعتها.** -/
theorem la_yataadda (hq : ∀ r ∈ q.qawanin, Shakl r) (hA : BilaTarqiya A) {x : Ism ⊕ T} (hx : x ≠ .inl h) (w : Wajh) (k : Khassa ⊕ K) :
    ¬ taghyir q A (· ∈ usul h t) (.lahu w x k) := fun ⟨h1, h2⟩ =>
  h2 (aradi_la_yataadda hq (bilaTarqiya_idaa hA h t) x (fun y hy hW => hW.elim id fun hW => by
    obtain ⟨_, _, rfl⟩ := mem_usul.1 hW
    exact absurd (hy _ _ rfl).symm hx) w k h1)

/-- ما ليس خاصّةً لشيء لا يُرخَّص في هذه الهيئات إلّا أصلًا. -/
theorem asl_min_shakl (hq : ∀ r ∈ q.qawanin, Shakl r) {B : Q T K → Prop} {p : Q T K} (hp : ∀ w x k, p ≠ .lahu w x k)
    (hB : Murakhkhas q B p) : B p := by
  cases hB with
  | asl hB => exact hB
  | qanun r hr hm => cases hq r hr <;> exact absurd rfl (hp _ _ _)

/-- **فكلُّ ما تغيّره الجملةُ خاصّةٌ عرضيّةٌ باسمها.** -/
theorem taghyir_biismiha (hq : ∀ r ∈ q.qawanin, Shakl r) (hA : BilaTarqiya A) {p : Q T K} (hp : taghyir q A (· ∈ usul h t) p) :
    ∃ k, p = .lahu .aradi (.inl h) k := by
  match p, hp with
  | .lahu .jawhari x k, hp => exact absurd hp (jawhari_thabit hq hA x k)
  | .lahu .aradi x k, hp =>
    by_cases hx : x = .inl h
    · exact ⟨k, by rw [hx]⟩
    · exact absurd hp (la_yataadda hq hA hx _ k)
  | .luzum w k₁ k₂, hp => exact ghayr (fun _ _ _ e => by cases e) hp
  | .siyaq x, hp => exact ghayr (fun _ _ _ e => by cases e) hp
  | .taht x y, hp => exact ghayr (fun _ _ _ e => by cases e) hp
  | .tarqiya x k, hp => exact ghayr (fun _ _ _ e => by cases e) hp
where
  ghayr {p : Q T K} (hn : ∀ w x k, p ≠ .lahu w x k) (hp : taghyir q A (· ∈ usul h t) p) : ∃ k, p = .lahu .aradi (.inl h) k := by
    rcases asl_min_shakl hq hn hp.1 with h1 | h1
    · exact absurd (.asl h1) hp.2
    · obtain ⟨_, _, e⟩ := mem_usul.1 h1
      exact absurd e (hn _ _ _)

/-- **وما لا يودِع لا يغيّر:** الطلبُ والتعليقُ والمردودُ وما لا حكمَ فيه، في كلّ قاعدةٍ وكلّ حال. -/
theorem la_idaa_la_taghyir (q : Qaida (Q T K)) (A : Q T K → Prop) (h : Ism) {t : List Char} (ht : ∀ q z l, idaa t ≠ .yudi q z l) (p : Q T K) :
    ¬ taghyir q A (· ∈ usul h t) p := by
  refine (la_taghyir_iff q A _).2 (fun w hw => ?_) p
  obtain ⟨k, hk, _⟩ := mem_usul.1 hw
  cases e : idaa t with
  | yudi q z l => exact absurd e (ht _ _ _)
  | laYudi s => rw [e] at hk; cases hk
  | laHukm => rw [e] at hk; cases hk

/-! ## ٣. والاسمُ الجديد: التغييرُ المودَعُ وما يلزم عنه، بعينه -/

/-- اسمٌ لم يُقَل عنه شيء. -/
def Jadid (h : Ism) (A : Q T K → Prop) : Prop := (∀ w k, ¬ A (.lahu w (.inl h) k)) ∧ ∀ x, ¬ A (.taht (.inl h) x)

/-- ولا يُرخَّص عنه شيءٌ قبل جملته. -/
theorem bila_ism (hq : ∀ r ∈ q.qawanin, Shakl r) (hj : Jadid h A) (w : Wajh) (k : Khassa ⊕ K) : ¬ Murakhkhas q A (.lahu w (.inl h) k) := by
  intro hm
  refine hal_asghar (S := fun x => match x with
    | .lahu _ y _ => y ≠ .inl h
    | .taht y _ => y ≠ .inl h
    | _ => True) ?_ ?_ _ hm rfl
  · intro x hx
    match x with
    | .lahu w y k => exact fun e => hj.1 w k (e ▸ hx)
    | .taht y z => exact fun e => hj.2 z (e ▸ hx)
    | .luzum _ _ _ => exact trivial
    | .siyaq _ => exact trivial
    | .tarqiya _ _ => exact trivial
  · intro r hr hm
    cases hq r hr with
    | wiratha s t₂ t₁ k => exact hm (.taht t₂ t₁) (by simp)
    | luzumJ s w t k₁ k₂ => exact hm (.lahu w t k₁) (by simp)
    | luzumA s w t k₁ k₂ => exact hm (.lahu w t k₁) (by simp)
    | tarqiya s t k => exact hm (.lahu .aradi t k) (by simp)

/-- **ما يلزم عن المودَع:** هو نفسُه، أو ما بلغه لزومٌ في الأصول بقانونه في القاعدة، جوهريًّا، أو عرضيًّا بسياقه. -/
inductive Yalzam (q : Qaida (Q T K)) (A : Q T K → Prop) (h : Ism) (ks : List Khassa) : Khassa ⊕ K → Prop
  | mudaa {k : Khassa} (hk : k ∈ ks) : Yalzam q A h ks (.inl k)
  | jawhari {s : String} {k₁ k₂ : Khassa ⊕ K} (h₁ : Yalzam q A h ks k₁)
      (hr : ⟨s, [.lahu .aradi (.inl h) k₁, .luzum .jawhari k₁ k₂], .lahu .aradi (.inl h) k₂⟩ ∈ q.qawanin) (ha : A (.luzum .jawhari k₁ k₂)) :
      Yalzam q A h ks k₂
  | aradi {s : String} {k₁ k₂ : Khassa ⊕ K} (h₁ : Yalzam q A h ks k₁)
      (hr : ⟨s, [.lahu .aradi (.inl h) k₁, .luzum .aradi k₁ k₂, .siyaq (.inl h)], .lahu .aradi (.inl h) k₂⟩ ∈ q.qawanin)
      (ha : A (.luzum .aradi k₁ k₂)) (hs : A (.siyaq (.inl h))) : Yalzam q A h ks k₂

/-- **التغييرُ بعينه:** لاسمٍ جديد، ما تغيّره الجملةُ هو ما أودعته وما يلزم عنه في الأصول، لا أزيدَ ولا أقلّ. -/
theorem taghyir_iff (hq : ∀ r ∈ q.qawanin, Shakl r) (hA : BilaTarqiya A) (hj : Jadid h A) (p : Q T K) :
    taghyir q A (· ∈ usul h t) p ↔ ∃ k, p = .lahu .aradi (.inl h) k ∧ Yalzam q A h (khawass (idaa t)) k := by
  constructor
  · intro hp
    have key := hal_asghar (q := q) (A := jam A (· ∈ usul h t))
      (S := fun x => Murakhkhas q A x ∨ ∃ k, x = .lahu .aradi (.inl h) k ∧ Yalzam q A h (khawass (idaa t)) k) ?_ ?_ p hp.1
    · exact key.resolve_left hp.2
    · rintro x (hx | hx)
      · exact .inl (.asl hx)
      · obtain ⟨k, hk, e⟩ := mem_usul.1 hx
        exact .inr ⟨_, e, .mudaa hk⟩
    · intro r hr hm
      have asl : ∀ {y : Q T K}, (∀ w x k, y ≠ .lahu w x k) →
          (Murakhkhas q A y ∨ ∃ k, y = .lahu .aradi (.inl h) k ∧ Yalzam q A h (khawass (idaa t)) k) → A y := fun hn hy =>
        asl_min_shakl hq hn (hy.resolve_right fun ⟨_, e, _⟩ => hn _ _ _ e)
      have hrr := hr
      cases hq r hr with
      | wiratha s t₂ t₁ k =>
        have h1 := hm (.lahu .jawhari t₁ k) (by simp)
        have h2 := asl (fun _ _ _ e => by cases e) (hm (.taht t₂ t₁) (by simp))
        have h1 : Murakhkhas q A (.lahu .jawhari t₁ k) := h1.resolve_right fun ⟨_, e, _⟩ => by cases e
        refine .inl (.qanun _ hrr fun m hm' => ?_)
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hm'
        rcases hm' with rfl | rfl
        · exact h1
        · exact .asl h2
      | luzumJ s w t' k₁ k₂ =>
        have h2 := asl (fun _ _ _ e => by cases e) (hm (.luzum .jawhari k₁ k₂) (by simp))
        rcases hm (.lahu w t' k₁) (by simp) with h1 | ⟨k, e, h1⟩
        · refine .inl (.qanun _ hrr fun m hm' => ?_)
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hm'
          rcases hm' with rfl | rfl
          · exact h1
          · exact .asl h2
        · cases e
          exact .inr ⟨k₂, rfl, .jawhari h1 hrr h2⟩
      | luzumA s w t' k₁ k₂ =>
        have h2 := asl (fun _ _ _ e => by cases e) (hm (.luzum .aradi k₁ k₂) (by simp))
        have h3 := asl (fun _ _ _ e => by cases e) (hm (.siyaq t') (by simp))
        rcases hm (.lahu w t' k₁) (by simp) with h1 | ⟨k, e, h1⟩
        · refine .inl (.qanun _ hrr fun m hm' => ?_)
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hm'
          rcases hm' with rfl | rfl | rfl
          · exact h1
          · exact .asl h2
          · exact .asl h3
        · cases e
          exact .inr ⟨k₂, rfl, .aradi h1 hrr h2 h3⟩
      | tarqiya s t' k => exact absurd (asl (fun _ _ _ e => by cases e) (hm (.tarqiya t' k) (by simp))) (hA t' k)
  · rintro ⟨k, rfl, hk⟩
    refine ⟨?_, bila_ism hq hj _ _⟩
    induction hk with
    | mudaa hk => exact .asl (.inr (mem_usul.2 ⟨_, hk, rfl⟩))
    | jawhari _ hr ha ih =>
      refine .qanun _ hr fun m hm => ?_
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
      rcases hm with rfl | rfl
      · exact ih
      · exact .asl (.inl ha)
    | aradi _ hr ha hs ih =>
      refine .qanun _ hr fun m hm => ?_
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
      rcases hm with rfl | rfl | rfl
      · exact ih
      · exact .asl (.inl ha)
      · exact .asl (.inl hs)

/-- فكلُّ مودَعٍ تغيير. -/
theorem mudaa_taghyir (hq : ∀ r ∈ q.qawanin, Shakl r) (hj : Jadid h A) {p : Q T K} (hp : p ∈ usul h t) : taghyir q A (· ∈ usul h t) p := by
  obtain ⟨k, _, rfl⟩ := mem_usul.1 hp
  exact ⟨.asl (.inr hp), bila_ism hq hj _ _⟩

/-- **وحيث لا لزومَ عن المودَع في الأصول فالتغييرُ هو المودَعُ بعينه.** -/
theorem taghyir_aynuh (hq : ∀ r ∈ q.qawanin, Shakl r) (hA : BilaTarqiya A) (hj : Jadid h A)
    (hl : ∀ k ∈ khawass (idaa t), ∀ w k', ¬ A (.luzum w (.inl k) k')) (p : Q T K) : taghyir q A (· ∈ usul h t) p ↔ p ∈ usul h t := by
  refine ⟨fun hp => ?_, mudaa_taghyir hq hj⟩
  obtain ⟨k, rfl, hk⟩ := (taghyir_iff hq hA hj p).1 hp
  have : ∃ k' ∈ khawass (idaa t), k = .inl k' := by
    clear hp
    induction hk with
    | mudaa hk => exact ⟨_, hk, rfl⟩
    | jawhari _ _ ha ih => obtain ⟨k', hk', rfl⟩ := ih; exact absurd ha (hl k' hk' _ _)
    | aradi _ _ ha _ ih => obtain ⟨k', hk', rfl⟩ := ih; exact absurd ha (hl k' hk' _ _)
  obtain ⟨k', hk', rfl⟩ := this
  exact mem_usul.2 ⟨k', hk', rfl⟩

/-- **وما ليس في اللفظ لا يُستنتج منه:** خاصّةٌ ليست ممّا تودِعه الجملُ (كأنّ المنصوبَ وقع عليه الفعل) لا تثبت لواقعةٍ بجملتها إلّا وفي الأصول لزومٌ إليها. -/
theorem la_qabiliyya_bila_luzum (hq : ∀ r ∈ q.qawanin, Shakl r) (hA : BilaTarqiya A) (hj : Jadid h A) {k : K}
    (hl : ∀ w k', ¬ A (.luzum w k' (.inr k))) (w : Wajh) (x : Ism ⊕ T) : ¬ taghyir q A (· ∈ usul h t) (.lahu w x (.inr k)) := by
  intro hp
  obtain ⟨k', e, hk⟩ := (taghyir_iff hq hA hj _).1 hp
  cases e
  cases hk with
  | jawhari _ _ ha => exact hl _ _ ha
  | aradi _ _ ha _ => exact hl _ _ ha

/-! ## ٤. النصُّ جملًا: كلٌّ باسمها -/

/-- ما يودِعه نصٌّ من جمل: كلُّ جملةٍ باسم موضعها، من ١. -/
def usulNass (m : String) (js : List (List Char)) : List (Q T K) := js.zipIdx.flatMap fun (t, i) => usul ⟨m, i + 1⟩ t

theorem mem_usulNass {m : String} {js : List (List Char)} {p : Q T K} :
    p ∈ usulNass m js ↔ ∃ i t, js[i]? = some t ∧ p ∈ usul ⟨m, i + 1⟩ t := by
  simp only [usulNass, List.mem_flatMap, Prod.exists, List.mem_zipIdx_iff_getElem?]
  exact ⟨fun ⟨t, i, h1, h2⟩ => ⟨i, t, h1, h2⟩, fun ⟨i, t, h1, h2⟩ => ⟨t, i, h1, h2⟩⟩

/-- **وتغييرُ النصّ مجموعُ تغييرات جمله:** لا تزيد جملةٌ ولا تنقص ما تغيّره جارتُها. -/
theorem taghyir_nass (hq : ∀ r ∈ q.qawanin, Shakl r) (hA : BilaTarqiya A) (m : String) (js : List (List Char)) (p : Q T K) :
    taghyir q A (· ∈ usulNass m js) p ↔ ∃ i t, js[i]? = some t ∧ taghyir q A (· ∈ usul ⟨m, i + 1⟩ t) p := by
  have hN : BilaTarqiya (jam A (· ∈ usulNass m js)) := by
    rintro x k (hx | hx)
    · exact hA x k hx
    · obtain ⟨_, _, _, hx⟩ := mem_usulNass.1 hx
      obtain ⟨_, _, e⟩ := mem_usul.1 hx
      cases e
  constructor
  · intro ⟨h1, h2⟩
    match p, h1, h2 with
    | .lahu w x k, h1, h2 =>
      by_cases hx : ∃ i t, js[i]? = some t ∧ x = .inl ⟨m, i + 1⟩
      · obtain ⟨i, t, hi, rfl⟩ := hx
        refine ⟨i, t, hi, aradi_la_yataadda hq hN _ (fun y hy hW => hW.imp id fun hW => ?_) w k h1, h2⟩
        obtain ⟨j, t', hj, hW⟩ := mem_usulNass.1 hW
        obtain ⟨_, _, rfl⟩ := mem_usul.1 hW
        have e := hy _ _ rfl
        simp only [Sum.inl.injEq, Ism.mk.injEq, true_and, Nat.add_right_cancel_iff] at e
        subst e
        rw [hi] at hj
        cases hj
        exact hW
      · refine absurd (aradi_la_yataadda hq hN x (fun y hy hW => hW.elim id fun hW => ?_) w k h1) h2
        obtain ⟨j, t', hj, hW⟩ := mem_usulNass.1 hW
        obtain ⟨_, _, rfl⟩ := mem_usul.1 hW
        exact absurd ⟨j, t', hj, (hy _ _ rfl).symm⟩ hx
    | .luzum _ _ _, h1, h2 => exact ghayr (fun _ _ _ e => by cases e) h1 h2
    | .siyaq _, h1, h2 => exact ghayr (fun _ _ _ e => by cases e) h1 h2
    | .taht _ _, h1, h2 => exact ghayr (fun _ _ _ e => by cases e) h1 h2
    | .tarqiya _ _, h1, h2 => exact ghayr (fun _ _ _ e => by cases e) h1 h2
  · rintro ⟨i, t, hi, h1, h2⟩
    exact ⟨hal_ratib (fun x hx => hx.imp id fun hx => mem_usulNass.2 ⟨i, t, hi, hx⟩) h1, h2⟩
where
  ghayr {m : String} {js : List (List Char)} {p : Q T K} (hn : ∀ w x k, p ≠ .lahu w x k)
      (h1 : Murakhkhas q (jam A (· ∈ usulNass m js)) p) (h2 : ¬ Murakhkhas q A p) :
      ∃ i t, js[i]? = some t ∧ taghyir q A (· ∈ usul ⟨m, i + 1⟩ t) p := by
    rcases asl_min_shakl hq hn h1 with h1 | h1
    · exact absurd (.asl h1) h2
    · obtain ⟨_, _, _, h1⟩ := mem_usulNass.1 h1
      obtain ⟨_, _, e⟩ := mem_usul.1 h1
      exact absurd e (hn _ _ _)

/-! ## ٥. التناقضُ يحتاج شاهدَ تعيين -/

/-- **ولا تناقضَ بين جملٍ يُعلم من لفظها:** لكلّ جملٍ بأسمائها تفسيرٌ تصدق فيه خواصُّها كلُّها. -/
theorem la_tanaqud_min_lafz (nass : Ism → List Char) :
    ∃ I : Ism → Zaman → Alaqa → Prop, ∀ h, ∀ k ∈ khawass (idaa (nass h)), SidqK (I h) k := by
  refine ⟨fun h _ a => match idaa (nass h) with | .yudi .muthbat _ l => a ∈ l | _ => False, fun h k hk => ?_⟩
  cases e : idaa (nass h) with
  | laYudi s => rw [e] at hk; cases hk
  | laHukm => rw [e] at hk; cases hk
  | yudi q z l =>
    rw [e] at hk
    cases q with
    | muthbat =>
      obtain ⟨a, ha, rfl⟩ := List.mem_map.1 hk
      simpa only [SidqK, e] using ha
    | manfi =>
      cases List.mem_singleton.1 hk
      obtain ⟨a, ha⟩ := List.exists_mem_of_ne_nil l (idaa_la_yakhlu e)
      simp only [SidqK, e]
      exact fun hl => hl a ha

/-- **ومعيارُ التناقض بشاهد التعيين:** مثبتٌ بعلاقاته في زمنه، ومنفيٌّ بعلاقاته في زمنه، و`f` تعيّن أطرافَ الثاني في الأوّل: لا يجتمعان إذا وفقط إذا كان الزمنُ واحدًا وكلُّ علاقةٍ
في المنفيّ، بعد التعيين، في المثبت. -/
theorem taarud_iff {z z' : Zaman} {l l' : List Alaqa} (hl : l' ≠ []) (f : Alaqa → Alaqa) :
    (¬ ∃ I : Zaman → Alaqa → Prop, (∀ a ∈ l, SidqK I (.thabit z a)) ∧ SidqK I (.nafy z' (l'.map f))) ↔ z = z' ∧ ∀ a ∈ l', f a ∈ l := by
  simp only [SidqK, List.mem_map, forall_exists_index, and_imp, forall_apply_eq_imp_iff₂]
  constructor
  · intro hn
    refine ⟨Classical.byContradiction fun hz => hn ⟨fun y _ => y = z, fun _ _ => rfl, fun ha => ?_⟩,
      fun a ha => Classical.byContradiction fun hf => hn ⟨fun _ b => b ∈ l, fun _ hb => hb, fun hb => hf (hb a ha)⟩⟩
    obtain ⟨a, h⟩ := List.exists_mem_of_ne_nil l' hl
    exact hz (ha a h).symm
  · rintro ⟨rfl, hf⟩ ⟨I, h1, h2⟩
    exact h2 fun a ha => h1 _ (hf a ha)

/-- الخاصّةُ وقد عُيّنت أطرافُها. -/
def Khassa.naql (f : Alaqa → Alaqa) : Khassa → Khassa
  | .thabit z a => .thabit z (f a)
  | .nafy z l => .nafy z (l.map f)

/-- **والمعيارُ على النصّين أنفسِهما:** جملةٌ مثبتةٌ وأخرى منفيّة، وشاهدُ تعيينٍ `f` لأطراف الثانية في الأولى. -/
theorem taarud_nass {t t' : List Char} {z z' : Zaman} {l l' : List Alaqa} (h : idaa t = .yudi .muthbat z l) (h' : idaa t' = .yudi .manfi z' l')
    (f : Alaqa → Alaqa) :
    (¬ ∃ I : Zaman → Alaqa → Prop, (∀ k ∈ khawass (idaa t), SidqK I k) ∧ ∀ k ∈ khawass (idaa t'), SidqK I (k.naql f)) ↔
      z = z' ∧ ∀ a ∈ l', f a ∈ l := by
  rw [← taarud_iff (idaa_la_yakhlu h') f, h, h']
  simp only [khawass, List.forall_mem_map, List.forall_mem_singleton, Khassa.naql]

/-- **ولا يتناقض مثبتان ولا منفيّان بأيّ تعيين.** -/
theorem la_taarud_quwwa {t t' : List Char} {q : Quwwa} {z z' : Zaman} {l l' : List Alaqa} (h : idaa t = .yudi q z l) (h' : idaa t' = .yudi q z' l')
    (f : Alaqa → Alaqa) : ∃ I : Zaman → Alaqa → Prop, (∀ k ∈ khawass (idaa t), SidqK I k) ∧ ∀ k ∈ khawass (idaa t'), SidqK I (k.naql f) := by
  have hl := idaa_la_yakhlu h
  have hl' := idaa_la_yakhlu h'
  rw [h, h']
  cases q with
  | muthbat => exact ⟨fun _ _ => True, by simp only [khawass, List.forall_mem_map, SidqK, implies_true],
      by simp only [khawass, List.forall_mem_map, Khassa.naql, SidqK, implies_true]⟩
  | manfi =>
    refine ⟨fun _ _ => False, ?_, ?_⟩
    · simp only [khawass, List.forall_mem_singleton, SidqK]
      obtain ⟨a, ha⟩ := List.exists_mem_of_ne_nil l hl
      exact fun hn => hn a ha
    · simp only [khawass, List.forall_mem_singleton, Khassa.naql, SidqK]
      obtain ⟨a, ha⟩ := List.exists_mem_of_ne_nil l' hl'
      exact fun hn => hn (f a) (List.mem_map_of_mem ha)

/-! ## ٦. كلُّ ثنائيٍّ واقعةُ نصٍّ واحدٍ أو لا شيء -/

/-- بايتاتُ النصّ في UTF-8 كما هو، بلا تطبيع. -/
def baytat (t : List Char) : List Nat := A116.Unicode.encodeAll (t.map Char.toNat)

/-- بتّاتُ النصّ: كلُّ بايتٍ بثمانية، أعلاها أوّلًا. -/
def thunai (t : List Char) : List Bool := (baytat t).flatMap (Bitat.bitat 8)

/-- البتّاتُ ثمانيةً ثمانية. -/
def thumaniyat : List Bool → List Nat
  | a :: b :: c :: d :: e :: f :: g :: h :: bs => Bitat.qima [a, b, c, d, e, f, g, h] :: thumaniyat bs
  | _ => []

/-- النصُّ من بتّاته، إن كانت بتّاتِ نصٍّ بعينها. -/
def nassMin (bs : List Bool) : Option (List Char) :=
  let b := thumaniyat bs
  let t := (A116.Unicode.decodeN b.length b).map Char.ofNat
  if thunai t = bs then some t else none

theorem utf8_bayt (c : Nat) (hc : c < 0x110000) : ∀ b ∈ A116.Unicode.utf8Encode c, b < 2 ^ 8 := by
  intro b hb
  unfold A116.Unicode.utf8Encode at hb
  repeat' split at hb
  all_goals simp only [List.mem_cons, List.not_mem_nil, or_false] at hb
  all_goals omega

theorem thumaniyat_bitat : ∀ l : List Nat, (∀ b ∈ l, b < 2 ^ 8) → thumaniyat (l.flatMap (Bitat.bitat 8)) = l
  | [], _ => rfl
  | b :: l, h => by
    have hb := h b List.mem_cons_self
    have ih := thumaniyat_bitat l fun x hx => h x (List.mem_cons_of_mem _ hx)
    have hq := Bitat.qima_bitat 8 b hb
    rw [List.flatMap_cons]
    match e : Bitat.bitat 8 b, Bitat.length_bitat 8 b with
    | [a1, a2, a3, a4, a5, a6, a7, a8], _ =>
      rw [e] at hq
      simp only [List.cons_append, List.nil_append, thumaniyat, ih, hq]

theorem decodeN_encodeAll : ∀ (cs : List Nat) (n : Nat), cs.length ≤ n → (∀ c ∈ cs, c < 0x110000) →
    A116.Unicode.decodeN n (A116.Unicode.encodeAll cs) = cs
  | [], n, _, _ => by cases n <;> simp [A116.Unicode.encodeAll, A116.Unicode.decodeN]
  | c :: cs, 0, h, _ => absurd h (by simp)
  | c :: cs, n + 1, h, hall => by
    have hc := hall c List.mem_cons_self
    have ih := decodeN_encodeAll cs n (Nat.le_of_succ_le_succ h) fun d hd => hall d (List.mem_cons_of_mem _ hd)
    simp only [A116.Unicode.encodeAll, List.flatMap_cons] at ih ⊢
    have hne : A116.Unicode.utf8Encode c ++ cs.flatMap A116.Unicode.utf8Encode ≠ [] := fun h =>
      A116.Unicode.encode_ne_nil c (List.append_eq_nil_iff.1 h).1
    simp only [A116.Unicode.decodeN, A116.Unicode.decode_encode c hc, ih]

theorem tul_encodeAll : ∀ cs : List Nat, cs.length ≤ (A116.Unicode.encodeAll cs).length
  | [] => Nat.le_refl _
  | c :: cs => by
    have ih := tul_encodeAll cs
    have : 1 ≤ (A116.Unicode.utf8Encode c).length := List.length_pos_iff.2 (A116.Unicode.encode_ne_nil c)
    simp only [A116.Unicode.encodeAll, List.flatMap_cons, List.length_append, List.length_cons] at ih ⊢
    omega

theorem char_hadd (c : Char) : c.toNat < 0x110000 := by
  have h : c.val.toNat < 0xd800 ∨ 0xdfff < c.val.toNat ∧ c.val.toNat < 0x110000 := c.valid
  show c.val.toNat < 0x110000
  omega

/-- **والثنائيُّ بتّاتُ نصٍّ واحدٍ أو لا نصَّ له.** -/
theorem nassMin_iff {bs : List Bool} {t : List Char} : nassMin bs = some t ↔ thunai t = bs := by
  constructor
  · intro h
    simp only [nassMin] at h
    split at h
    · rename_i e
      cases h
      exact e
    · cases h
  · rintro rfl
    have hall : ∀ c ∈ t.map Char.toNat, c < 0x110000 := by
      intro c hc
      obtain ⟨x, _, rfl⟩ := List.mem_map.1 hc
      exact char_hadd x
    have hb : thumaniyat (thunai t) = baytat t := thumaniyat_bitat _ fun b hb => by
      obtain ⟨c, hc, hb⟩ := List.mem_flatMap.1 hb
      exact utf8_bayt c (hall c hc) b hb
    have hd : (A116.Unicode.decodeN (baytat t).length (baytat t)).map Char.ofNat = t := by
      rw [baytat, decodeN_encodeAll _ _ (tul_encodeAll _) hall, List.map_map]
      refine (List.map_congr_left fun c _ => ?_).trans (List.map_id t)
      exact Char.ofNat_toNat c
    simp only [nassMin, hb, hd, ite_true]

/-- ما يودِعه ثنائيٌّ باسمه: ما تودِعه جملتُه إن كان بتّاتِ نصّ، وإلّا لا شيء. -/
def waqiaThunai (h : Ism) (bs : List Bool) : List (Q T K) := ((nassMin bs).map (usul h)).getD []

theorem waqiaThunai_nass (h : Ism) (t : List Char) : waqiaThunai (T := T) (K := K) h (thunai t) = usul h t := by
  rw [waqiaThunai, nassMin_iff.2 rfl]; rfl

/-- **وما ليس بتّاتِ نصٍّ لا يغيّر شيئًا.** -/
theorem waqiaThunai_ghayr (q : Qaida (Q T K)) (A : Q T K → Prop) (h : Ism) {bs : List Bool} (hb : ¬ ∃ t, thunai t = bs) (p : Q T K) :
    ¬ taghyir q A (· ∈ waqiaThunai h bs) p := by
  have : nassMin bs = none := by
    cases e : nassMin bs with
    | none => rfl
    | some t => exact absurd ⟨t, nassMin_iff.1 e⟩ hb
  refine (la_taghyir_iff q A _).2 (fun w hw => ?_) p
  rw [waqiaThunai, this] at hw
  cases hw

/-! ## ٧. البرهان -/

/-- **التغييرُ المعرفيُّ من النصّ نفسِه:** على كلّ نصٍّ، وكلّ قاعدةٍ من الهيئات الأربع، وكلّ أصولٍ بلا شاهدِ ترقية؛ وشرطُ كلّ حقلٍ في عبارته. -/
structure BurhanIdaa : Prop where
  /-- ١. ما يُذكر في المودَع كلماتٌ من النصّ، وكلُّ حدثٍ فيه فعلٌ مولَّد من الجدول المختوم. -/
  asl : ∀ {t : List Char} {q : Quwwa} {z : Zaman} {l : List Alaqa}, idaa t = .yudi q z l →
    (∀ a ∈ l, ∀ k ∈ arqam a, 1 ≤ k ∧ k ≤ (Nizam.Silsila.kalimatM t).length) ∧
    ∀ k, .hadath k ∈ l → ∃ n ∈ nusakh (alfaz t), ∃ w, (kalimatNuskha n)[k - (n.izaha + 1)]? = some w ∧ ∃ s ∈ suwarKalima w, ∃ x, x <:+: s ∧
      ∃ damir, ∃ f ∈ Jisr.FilMuwallad.afal damir x, Jisr.FilMuwallad.Muwallad damir x f
  /-- ٢. والمثبتُ ما يلزم من صدق الجملة بأيّ قراءةٍ من قراءاتها بعينه؛ والمنفيُّ ألّا تجتمع العلاقات، ولا يعيّن واحدةً. -/
  diqqa : ∀ {t : List Char} {z : Zaman} {l : List Alaqa},
    (idaa t = .yudi .muthbat z l → ∀ a, a ∈ l ↔ ∀ I : Alaqa → Prop, SidqNass I t → I a) ∧
    (idaa t = .yudi .manfi z l → (∀ I : Alaqa → Prop, SidqNass I t ↔ ¬ ∀ a ∈ l, I a) ∧
      ∀ a, (¬ ∀ I : Alaqa → Prop, SidqNass I t → ¬ I a) ∧ ¬ ∀ I : Alaqa → Prop, SidqNass I t → I a)
  /-- ٣. والتغييرُ باسم الجملة وحدها، عرضيّ؛ وما لا يودِع لا يغيّر. -/
  biism : ∀ {T K : Type} {q : Qaida (Q T K)} {A : Q T K → Prop} (h : Ism) (t : List Char), (∀ r ∈ q.qawanin, Shakl r) → BilaTarqiya A →
    (∀ p, taghyir q A (· ∈ usul h t) p → ∃ k, p = .lahu .aradi (.inl h) k) ∧
    ((∀ q z l, idaa t ≠ .yudi q z l) → ∀ p, ¬ taghyir q A (· ∈ usul h t) p)
  /-- ٤. وهو لاسمٍ جديدٍ المودَعُ وما يلزم عنه في الأصول، بعينه. -/
  aynuh : ∀ {T K : Type} {q : Qaida (Q T K)} {A : Q T K → Prop} (h : Ism) (t : List Char), (∀ r ∈ q.qawanin, Shakl r) → BilaTarqiya A →
    Jadid h A → ∀ p, taghyir q A (· ∈ usul h t) p ↔ ∃ k, p = .lahu .aradi (.inl h) k ∧ Yalzam q A h (khawass (idaa t)) k
  /-- ٥. وتغييرُ نصٍّ من جملٍ مجموعُ تغييرات جمله. -/
  nass : ∀ {T K : Type} {q : Qaida (Q T K)} {A : Q T K → Prop} (m : String) (js : List (List Char)), (∀ r ∈ q.qawanin, Shakl r) → BilaTarqiya A →
    ∀ p, taghyir q A (· ∈ usulNass m js) p ↔ ∃ i t, js[i]? = some t ∧ taghyir q A (· ∈ usul ⟨m, i + 1⟩ t) p
  /-- ٦. وسحبُ الجملة باسمها كأنّها لم تُقرأ، مهما أُودع أو سُحب أو طُرح بعدها، إن كان الاسمُ جديدًا ولم يُودَع به ثانيةً. -/
  sahb : ∀ {T K : Type} (q : Qaida (Q T K)) (D : Ism → Q T K → Prop) (h : Ism) (t : List Char), (∀ p, ¬ D h p) →
    ∀ (w : List (Amal Ism (Q T K) ⊕ (Q T K → Prop))), (∀ a ∈ w, ∀ V, a ≠ .inl (.inl (h, V))) →
      ∀ p, Murakhkhas q (fi (radd (baad w (TaghyirMarifi.idaa D h (· ∈ usul h t))) (· = h))) p ↔ Murakhkhas q (fi (baad w D)) p
  /-- ٧. ولا يتناقض خبران من لفظهما؛ ويتناقض مثبتٌ ومنفيٌّ بشاهد تعيينٍ إذا وفقط إذا اتّحد الزمنُ وكان كلُّ ما في المنفيّ، بعد التعيين، في المثبت. -/
  tanaqud : (∀ nass : Ism → List Char, ∃ I : Ism → Zaman → Alaqa → Prop, ∀ h, ∀ k ∈ khawass (idaa (nass h)), SidqK (I h) k) ∧
    ∀ {t t' : List Char} {z z' : Zaman} {l l' : List Alaqa}, idaa t = .yudi .muthbat z l → idaa t' = .yudi .manfi z' l' → ∀ f : Alaqa → Alaqa,
      ((¬ ∃ I : Zaman → Alaqa → Prop, (∀ k ∈ khawass (idaa t), SidqK I k) ∧ ∀ k ∈ khawass (idaa t'), SidqK I (k.naql f)) ↔
        z = z' ∧ ∀ a ∈ l', f a ∈ l)
  /-- ٨. وكلُّ ثنائيٍّ بتّاتُ نصٍّ واحدٍ يودِع ما يودِعه، أو لا يغيّر شيئًا. -/
  thunaiyy : ∀ {T K : Type} (h : Ism) (bs : List Bool), (∃ t, thunai t = bs ∧ (∀ t', thunai t' = bs → t' = t) ∧ waqiaThunai (T := T) (K := K) h bs = usul h t) ∨
    ∀ (q : Qaida (Q T K)) (A : Q T K → Prop) (p : Q T K), ¬ taghyir q A (· ∈ waqiaThunai h bs) p

/-- **البرهان.** -/
theorem burhan_idaa : BurhanIdaa where
  asl h := ⟨idaa_arqam h, fun _ hk => idaa_hadath h hk⟩
  diqqa := ⟨idaa_lazim, idaa_nafy⟩
  biism h t hq hA := ⟨fun _ hp => taghyir_biismiha hq hA hp, fun ht => la_idaa_la_taghyir _ _ h ht⟩
  aynuh _ _ hq hA hj := taghyir_iff hq hA hj
  nass m js hq hA := taghyir_nass hq hA m js
  sahb q D h t hj w hw p := by rw [kaan_lam_taqa h (· ∈ usul h t) w D hj hw]
  tanaqud := ⟨la_tanaqud_min_lafz, taarud_nass⟩
  thunaiyy h bs := by
    cases e : nassMin bs with
    | some t =>
      have ht := nassMin_iff.1 e
      refine .inl ⟨t, ht, fun t' ht' => ?_, ?_⟩
      · rw [nassMin_iff.2 ht'] at e
        exact Option.some.inj e
      · rw [← ht, waqiaThunai_nass]
    | none =>
      refine .inr fun q A p => waqiaThunai_ghayr q A h (fun ⟨t, ht⟩ => ?_) p
      rw [nassMin_iff.2 ht] at e
      cases e

end Nizam.IdaaTaghyir
