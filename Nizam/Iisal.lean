/-!
# الإيصالُ على الحارس المجرّد، وشهادةُ البديل: الترخيصُ والسحب

**المصدر.** مواصفةٌ رفعها المالك في الجلسة (2026-12-10، 20:59 بتوقيت عمّان؛ `A116_FORMAL_VERIFICATION_AR.md`، الإصدار
`slge.a116-formal/1.0`، §7)، وأمرُه في الرسالة نفسِها: «نفذ في mash»، وقراءتُه نفّذ في Mashru قراءةُ البنّاء.
وجدولُ المواصفة (§1) يضع «تكرر عقد التمثيل والحفظ، والفرع والفجوة والإيصال وشهادات البدائل» في `RecursiveContracts.lean`،
و«… والسند والسحب المشروط» في `Composition.lean`؛ ولم يُرفع الملفّان ولم يوجدا في مستودعات المالك التي بلغها البحث.

**ما هنا.**
- `Haris`: حارسٌ مجرّد — صحّةُ الشكل، ومعرفةُ العمليّة، ونشاطُ قوانينها، ونتيجةٌ في مجالها. `iisal` يفحصها بهذا الترتيب.
  - `najah_iff`: الحالُ `najah` ⟺ الشكلُ والمعرفةُ والقوانينُ ووجودُ النتيجة (§7).
  - `ghayr_maaruf_taliq`: العمليّةُ غيرُ المعروفة، بشكلٍ صحيح، تُعلَّق بسبب `representationGap`.
  - `qanun_masluk_yamna`: القانونُ غيرُ النشط يمنع النتيجة. والنموذجُ لا يحمل سحبَ القانون ولا تغييرَه: نشاطُه قيمةٌ بوليانيّة
    (`qawaninNashita`)، وقراءةُ «المسحوب أو المتغير» في §7 قيمةً كاذبةً قراءةُ البنّاء.
  - `sulta_daiman`: سلطةُ الإيصال تمثيلٌ فقط — **ضمانٌ بالنوع لا مبرهنةٌ عن `iisal`**: لـ`Sulta` مُنشئٌ واحد، فتصدق على كلّ
    إيصالٍ أيًّا كان تعريفُ `iisal`، ولا طفرةَ تكسرها (كسابقة INV-08 في `Aql/SimAql.lean`).
- `Shahada`: حمولةٌ وتبعيّات؛ والترخيصُ ‎Check(payload) ∧ Active(dependencies)‎.
  - `tabaiyyat_farigha_la_tukfi`: فشلُ الفحص لا تتجاوزه تبعيّاتٌ فارغة.
  - `badil_yabqa`؛ و`naql_sihha`: سلامةُ `Check` مقدّمةٌ ظاهرة، لا نتيجة.
  - السحب: `sahb_la_yurakhkhis` (لا يُنشئ رخصة)، و`sahb_yuqif` (يوقف ما يعتمد على المسحوب)، و`badil_baad_sahb` (البديلُ
    الذي لا يعتمد عليه يبقى).

**أقربُ الموجود في Mashru.** `Nizam.Shahada` (عقدُ الشهادة على الانتقال، وحكمُ الفاحص بأسباب)؛ و`Aql.TafkirMuharrik` (السحبُ يوقف
في مسارٍ واحد: مفهومٌ من مقدّمات القاعدة كلُّ شاهدٍ فاعلٍ له هو المسحوب، `sahb_yuqif_mafhum` وأختاها)؛ وفي `Nabt/`: لا يُقبل إيصالٌ بلا دعومٍ
أو محجوبٌ، والقبولُ يشترط معهما الهويّةَ والنشاط (`Nabt/PersonEvidence.lean`: `accepts`، و`unsupported_receipt_rejected`،
و`blocked_receipt_rejected`)، وسحبٌ يوقف الشجرة
(`Nabt/SourceSemantics.lean`: `recursive_withdrawal_blocks`)، ومعلومةٌ مسحوبةٌ لا تُكتسب (`Nabt/ThinkingRules.lean`:
`withdrawn_information_unavailable`). هذا الملفُّ نموذجٌ لنصّ §7 (شفرةُ المواصفة لم تُرَ)، ولا يستورد شيئًا منها.

**ما ليس هنا.** أنّ هذا الحارسَ هو دالّةُ بايثون `execute` بتفاصيل JSON والاستثناءات (§7: «المطابقة بينهما بند منفصل»)؛ ولا
أنّ رسمَ الأدلّة خالٍ من الدَّور؛ ولا أنّ السحبَ لا يُتيح نتيجةً في نظامٍ ذي موانع (مبرهناتُ السحب هنا لسندٍ موجب وحده).
-/

namespace Nizam.Iisal

/-- حالُ الإيصال. -/
inductive Hala where
  | najah
  | hajb
  | taliq
  deriving DecidableEq, Repr

/-- سلطةُ الإيصال: تمثيلٌ فقط. -/
inductive Sulta where
  | tamthilFaqat
  deriving DecidableEq, Repr

/-- إيصال. -/
structure Iisal (R : Type) where
  hala : Hala
  sabab : String
  natija : Option R
  sulta : Sulta

/-- حارسٌ مجرّد على طلباتٍ ‎T‎ ونتائجَ ‎R‎. -/
structure Haris (T R : Type) where
  shakl : T → Bool
  amaliyya : T → String
  maaruf : String → Bool
  qawaninNashita : String → Bool
  tanfidh : T → Option R

/-- الإيصال: الشكلُ، ثمّ المعرفة، ثمّ القوانين، ثمّ النتيجة. -/
def iisal {T R : Type} (h : Haris T R) (t : T) : Iisal R :=
  if h.shakl t = false then ⟨.hajb, "shape", none, .tamthilFaqat⟩
  else if h.maaruf (h.amaliyya t) = false then ⟨.taliq, "representationGap", none, .tamthilFaqat⟩
  else if h.qawaninNashita (h.amaliyya t) = false then ⟨.hajb, "lawInactive", none, .tamthilFaqat⟩
  else match h.tanfidh t with
    | some r => ⟨.najah, "", some r, .tamthilFaqat⟩
    | none => ⟨.hajb, "noResult", none, .tamthilFaqat⟩

/-- النجاح ⟺ الشكلُ والمعرفةُ والقوانينُ ووجودُ النتيجة، لكلّ حارسٍ وطلب. -/
theorem najah_iff {T R : Type} (h : Haris T R) (t : T) :
    (iisal h t).hala = .najah ↔
      h.shakl t = true ∧ h.maaruf (h.amaliyya t) = true ∧ h.qawaninNashita (h.amaliyya t) = true ∧
        (h.tanfidh t).isSome = true := by
  unfold iisal
  cases hs : h.shakl t <;> cases hm : h.maaruf (h.amaliyya t) <;> cases hq : h.qawaninNashita (h.amaliyya t) <;>
    cases ht : h.tanfidh t <;> simp

/-- العمليّةُ غيرُ المعروفة، بشكلٍ صحيح، تُعلَّق بسبب `representationGap`. -/
theorem ghayr_maaruf_taliq {T R : Type} (h : Haris T R) (t : T) (hs : h.shakl t = true)
    (hm : h.maaruf (h.amaliyya t) = false) :
    (iisal h t).hala = .taliq ∧ (iisal h t).sabab = "representationGap" := by
  unfold iisal; simp [hs, hm]

/-- القانونُ غيرُ النشط يمنع النتيجة. -/
theorem qanun_masluk_yamna {T R : Type} (h : Haris T R) (t : T)
    (hq : h.qawaninNashita (h.amaliyya t) = false) : (iisal h t).natija = none := by
  unfold iisal
  cases hs : h.shakl t <;> cases hm : h.maaruf (h.amaliyya t) <;> simp [hq]

/-- سلطةُ الإيصال تمثيلٌ فقط، لكلّ حارسٍ وطلب — ضمانٌ بالنوع (لـ`Sulta` مُنشئٌ واحد)، لا مبرهنةٌ عن `iisal`. -/
theorem sulta_daiman {T R : Type} (h : Haris T R) (t : T) : (iisal h t).sulta = .tamthilFaqat := by
  unfold iisal
  split
  · rfl
  · split
    · rfl
    · split
      · rfl
      · split <;> rfl

/-! ## الشهادةُ والبديلُ والسحب -/

/-- شهادة: حمولةٌ وتبعيّات. -/
structure Shahada (P D : Type) where
  hamula : P
  tabaiyyat : List D

/-- الترخيص: ‎Check(payload) ∧ Active(dependencies)‎. -/
def murakhkhasa {P D : Type} (check : P → Bool) (nashit : D → Bool) (c : Shahada P D) : Bool :=
  check c.hamula && c.tabaiyyat.all nashit

/-- فشلُ الفحص لا تتجاوزه التبعيّات، ولو كانت فارغة. -/
theorem tabaiyyat_farigha_la_tukfi {P D : Type} (check : P → Bool) (nashit : D → Bool) (p : P)
    (hc : check p = false) : murakhkhasa check nashit ⟨p, []⟩ = false := by
  simp [murakhkhasa, hc]

/-- البديلُ الذي نجح فحصُه وبقيت تبعيّاتُه نشطةً مرخَّص. -/
theorem badil_yabqa {P D : Type} (check : P → Bool) (nashit : D → Bool) (c : Shahada P D)
    (hc : check c.hamula = true) (hd : ∀ d ∈ c.tabaiyyat, nashit d = true) : murakhkhasa check nashit c = true := by
  simp only [murakhkhasa, hc, Bool.true_and, List.all_eq_true]
  exact hd

/-- نقلُ الصحّة: سلامةُ الفحص مقدّمة، والمرخَّصُ صالحٌ بها. -/
theorem naql_sihha {P D : Type} (check : P → Bool) (nashit : D → Bool) (Valid : P → Prop)
    (hs : ∀ p, check p = true → Valid p) (c : Shahada P D) (hc : murakhkhasa check nashit c = true) :
    Valid c.hamula := by
  simp only [murakhkhasa, Bool.and_eq_true] at hc
  exact hs _ hc.1

/-- سحبُ التبعيّة ‎d₀‎: تصير غيرَ نشطة. -/
def sahb {D : Type} [DecidableEq D] (nashit : D → Bool) (d₀ : D) : D → Bool := fun d => nashit d && !(d == d₀)

/-- السحبُ لا يُنشئ رخصة. -/
theorem sahb_la_yurakhkhis {P D : Type} [DecidableEq D] (check : P → Bool) (nashit : D → Bool) (d₀ : D)
    (c : Shahada P D) (h : murakhkhasa check (sahb nashit d₀) c = true) : murakhkhasa check nashit c = true := by
  simp only [murakhkhasa, Bool.and_eq_true, List.all_eq_true, sahb] at h ⊢
  exact ⟨h.1, fun d hd => (h.2 d hd).1⟩

/-- السحبُ يوقف ما يعتمد على المسحوب. -/
theorem sahb_yuqif {P D : Type} [DecidableEq D] (check : P → Bool) (nashit : D → Bool) (d₀ : D)
    (c : Shahada P D) (hm : d₀ ∈ c.tabaiyyat) : murakhkhasa check (sahb nashit d₀) c = false := by
  cases hc : murakhkhasa check (sahb nashit d₀) c with
  | false => rfl
  | true =>
    simp only [murakhkhasa, Bool.and_eq_true, List.all_eq_true, sahb] at hc
    have := (hc.2 d₀ hm).2
    simp at this

/-- البديلُ المرخَّصُ الذي لا يعتمد على المسحوب يبقى مرخَّصًا بعد السحب. -/
theorem badil_baad_sahb {P D : Type} [DecidableEq D] (check : P → Bool) (nashit : D → Bool) (d₀ : D)
    (c : Shahada P D) (hc : murakhkhasa check nashit c = true) (hm : d₀ ∉ c.tabaiyyat) :
    murakhkhasa check (sahb nashit d₀) c = true := by
  simp only [murakhkhasa, Bool.and_eq_true, List.all_eq_true, sahb] at hc ⊢
  refine ⟨hc.1, fun d hd => ⟨hc.2 d hd, ?_⟩⟩
  have : d ≠ d₀ := fun h => hm (h ▸ hd)
  simp [this]

end Nizam.Iisal
