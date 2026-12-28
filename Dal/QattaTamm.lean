import Dal.Jumla

/-!
# تمامُ التقطيع: كلُّ سلسلةٍ صحيحةِ المقاطع يقطّعها القارئ، وإلى مقاطعها بعينها

`Dal.qatta_sahih` و`Dal.qattaJumla_sahih` سلامةٌ (ما قُطّع صحيحٌ يعيد السلسلة)، و`Dal.qatta_wahid` و`Dal.qattaJumla_wahid` وحدانيّة. وبقي العكس:
أنّ التقطيعَ **لا يترك** سلسلةً صحيحةً بلا جواب. وهو هنا، لكلّ كلمةٍ ولكلّ جملة (`qatta_tamm`، `qattaJumla_tamm`)، فالتقطيعُ عكسٌ تامّ لـ
`SLGE.Law.wordChain` و`SLGE.Law.sentChain` على الصحيح (`qatta_iff`، `qattaJumla_iff`). وبه يصير التقطيعُ التنفيذيُّ تفسيرًا كاملًا لكلّ ما يرخّصه
القانون (`Nizam/MarifaMahsuba.lean`).

المبرهنات بالمعيار الموحَّد (`Nizam/Asas.lean`): لكلّ 9 — `akhudh_sawakin`، `ras_maqta`، `ras_kalima`، `qattaRaw_tamm`، `qatta_tamm`، `qatta_iff`،
`qattaKull_tamm`، `qattaJumla_tamm`، `qattaJumla_iff`.
-/

namespace Dal

open SLGE SLGE.Law

/-- السواكنُ المتوالية تؤخذ كلُّها، ويُترك ما بعدها إن لم يبدأ بساكن. -/
theorem akhudh_sawakin : ∀ (ks l : List Nat), (∀ a ∈ l.head?, a % 4 < 3) →
    akhudhSawakin (ks.map (fun k => 4 * k + 3) ++ l) = (ks, l)
  | [], [], _ => rfl
  | [], a :: l, h => by
    have ha := h a (by simp)
    simp only [List.map_nil, List.nil_append, akhudhSawakin]
    rw [ite_eq_right (by omega)]
  | k :: ks, l, h => by
    have ih := akhudh_sawakin ks l h
    simp only [List.map_cons, List.cons_append, akhudhSawakin, ih]
    rw [ite_eq_left (by omega), show (4 * k + 3) / 4 = k by omega]

/-- كلُّ مقطعٍ صحيحٍ متحرّكٌ ثمّ سواكنُ، و`maqta` يعيده منها. -/
theorem ras_maqta (x : Syl) (hx : Valid x) :
    ∃ a ks, chainOf x = a :: ks.map (fun k => 4 * k + 3) ∧ a % 4 < 3 ∧ maqta a ks = some x := by
  obtain ⟨t, o, k₁, k₂⟩ := x
  obtain ⟨ht, ho, h₁, h₂⟩ := hx
  dsimp only at ht ho h₁ h₂
  have e1 : (4 * (o / 3) + o % 3) % 4 = o % 3 := by omega
  have e2 : 3 * ((4 * (o / 3) + o % 3) / 4) + o % 3 = o := by omega
  have e3 : (4 * (o / 3) + o % 3) % 4 < 3 := by omega
  match t, ht with
  | 0, _ =>
    simp only [radix] at h₁ h₂
    obtain rfl : k₁ = 0 := by omega
    obtain rfl : k₂ = 0 := by omega
    exact ⟨_, [], chain0 o 0 0, e3, by simp only [maqta, e1, e2]⟩
  | 1, _ =>
    simp only [radix] at h₁ h₂
    obtain rfl : k₁ = 0 := by omega
    obtain rfl : k₂ = 0 := by omega
    exact ⟨_, [SLGE.maddOf (o % 3)], chain1 o 0 0, e3, by simp only [maqta, e1, e2, ite_true]⟩
  | 2, _ =>
    simp only [radix] at h₂
    obtain rfl : k₂ = 0 := by omega
    refine ⟨_, [skip (SLGE.maddOf (o % 3)) k₁], chain2 o k₁ 0, e3, ?_⟩
    simp only [maqta, e1, e2, unskip_skip]
    rw [ite_eq_right (skip_ne _ _)]
  | 3, _ =>
    simp only [radix] at h₂
    obtain rfl : k₂ = 0 := by omega
    exact ⟨_, [SLGE.maddOf (o % 3), k₁], chain3 o k₁ 0, e3, by simp only [maqta, e1, e2, ite_true]⟩
  | 4, _ =>
    refine ⟨_, [skip (SLGE.maddOf (o % 3)) k₁, k₂], chain4 o k₁ k₂, e3, ?_⟩
    simp only [maqta, e1, e2, unskip_skip]
    rw [ite_eq_right (skip_ne _ _)]
  | 5, _ => exact ⟨_, [SLGE.maddOf (o % 3), k₁, k₂], chain5 o k₁ k₂, e3, by simp only [maqta, e1, e2, ite_true]⟩
  | n + 6, h => omega

/-- كلمةٌ صحيحةٌ لا تبدأ بساكن. -/
theorem ras_kalima (w : List Syl) (h : ∀ x ∈ w, Valid x) : ∀ a ∈ (wordChain w).head?, a % 4 < 3 := by
  cases w with
  | nil => intro a ha; simp [wordChain] at ha
  | cons x w =>
    obtain ⟨a, ks, e, ha, _⟩ := ras_maqta x (h x (List.mem_cons_self ..))
    intro b hb
    simp only [wordChain, List.flatMap_cons, e, List.cons_append, List.head?_cons, Option.mem_def, Option.some.injEq] at hb
    rw [← hb]; exact ha

theorem qattaRaw_tamm : ∀ w : List Syl, (∀ x ∈ w, Valid x) → qattaRaw (wordChain w) = some w
  | [], _ => by simp only [wordChain, List.flatMap_nil, qattaRaw]
  | x :: w, h => by
    have hw : ∀ y ∈ w, Valid y := fun y hy => h y (List.mem_cons_of_mem _ hy)
    have ih := qattaRaw_tamm w hw
    obtain ⟨a, ks, e, ha, hm⟩ := ras_maqta x (h x (List.mem_cons_self ..))
    have e' : wordChain (x :: w) = a :: (ks.map (fun k => 4 * k + 3) ++ wordChain w) := by
      simp only [wordChain, List.flatMap_cons, e, List.cons_append]
    rw [e', qattaRaw, ite_eq_right (by omega), akhudh_sawakin ks _ (ras_kalima w hw)]
    simp only [hm, ih]

/-- **تمامُ تقطيع الكلمة.** -/
theorem qatta_tamm (w : List Syl) (h : ∀ x ∈ w, Valid x ∧ AlifOK x) : qatta (wordChain w) = some w := by
  unfold qatta
  rw [qattaRaw_tamm w (fun x hx => (h x hx).1)]
  exact ite_eq_left ⟨rfl, h⟩

/-- التقطيعُ عكسُ السلسلة: سلامةٌ واكتمال. -/
theorem qatta_iff (l : List Nat) (w : List Syl) :
    qatta l = some w ↔ wordChain w = l ∧ ∀ x ∈ w, Valid x ∧ AlifOK x :=
  ⟨qatta_sahih l w, fun ⟨e, h⟩ => by rw [← e]; exact qatta_tamm w h⟩

theorem qattaKull_tamm : ∀ S : List (List Syl), ValidS S → qattaKull (S.map wordChain) = some S
  | [], _ => rfl
  | w :: S, h => by
    have h1 := qatta_tamm w (h w (List.mem_cons_self ..)).2
    have h2 := qattaKull_tamm S (fun v hv => h v (List.mem_cons_of_mem _ hv))
    simp only [List.map_cons, qattaKull, h1, h2]

/-- **تمامُ تقطيع الجملة.** -/
theorem qattaJumla_tamm (S : List (List Syl)) (h : ValidS S) (hne : S ≠ []) : qattaJumla (sentChain S) = some S := by
  unfold qattaJumla
  rw [splitH_sent S h hne, qattaKull_tamm S h]
  rw [ite_eq_right]
  intro hany
  obtain ⟨p, hp, hpe⟩ := List.any_eq_true.mp hany
  obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hp
  have hv0 : v ≠ [] := (h v hv).1
  cases v with
  | nil => exact hv0 rfl
  | cons x v =>
    obtain ⟨a, ks, e, _, _⟩ := ras_maqta x ((h _ hv).2 x (List.mem_cons_self ..)).1
    simp only [wordChain, List.flatMap_cons, e, List.cons_append] at hpe
    exact absurd (eq_of_beq hpe) (List.cons_ne_nil _ _)

/-- تقطيعُ الجملة عكسُ سلسلتها: سلامةٌ واكتمال. -/
theorem qattaJumla_iff (l : List Nat) (S : List (List Syl)) :
    qattaJumla l = some S ↔ S ≠ [] ∧ ValidS S ∧ sentChain S = l := by
  constructor
  · intro h
    obtain ⟨h1, h2⟩ := qattaJumla_sahih l S h
    refine ⟨?_, h1, h2⟩
    rintro rfl
    have e : l = [] := h2.symm
    subst e
    exact absurd h (by decide)
  · rintro ⟨hne, hv, e⟩
    rw [← e]; exact qattaJumla_tamm S hv hne

end Dal
