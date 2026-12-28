import Nizam.Taghtiya
import Nizam.Hankel
import Nizam.Kifaya

/-!
# ترقيمُ المقبول بالثنائيّات: كلُّ ثنائيٍّ عنوانُ مقبولٍ واحد، ولا عنوانَ أوفر

لكلّ آلةٍ على الخانات (`δ`، `F`، ابتداء `q0`) أطوالُ مقبولها مضاعفاتُ ‎`d`‎ ولكلّ مضاعفٍ مقبول (`Mutadarrij`):
* الثنائيّاتُ كلُّها مرتّبةٌ بالطول ثمّ بالأبجديّة، ولكلٍّ رقمُه (`raqm`) ولكلّ رقمٍ ثنائيُّه (`minRaqm`)، عكسان (`raqm_minRaqm`، `minRaqm_raqm`).
* والمقبولُ كذلك: `tarqim` تقابلٌ بين المقبول والأعداد الطبيعيّة، محسوبٌ في الاتّجاهين بعدّ الإتمامات (`rutba`، `fakk`)، بلا سرد. فالثنائيُّ رقم
  ‎`n`‎ يولّد المقبولَ رقم ‎`n`‎.
* والحسابُ على جداولَ من الأعداد (`sufuf`، `maqbulJ`، `raqmJ`)، مبرهنةُ المساواة للتعريف (`maqbulJ_eq`، `raqmJ_eq`).
* `la_awfar`: كلُّ ترميزٍ متباينٍ لا يسع فيما طولُه ‎`k`‎ فما دون إلّا ‎`2^(k+1) − 1`‎، والعنوانُ يبلغها لكلّ ‎`k`‎.
وساكنُها لقانون الجملة في `Nizam/MarifaMahsuba.lean`. (ترقيمُ المالك `SLGE.gDec` تقابلٌ في البرهان على الوزن؛ وهذا على الطول ويُحسب.)

المبرهنات 30 بالمعيار الموحَّد (`Nizam/Asas.lean`): تعريفيّة 3 (`adad_sifr`، `getD_ofFn`، `length_dunTul`)، والباقي 27 لكلّ آلةٍ تستوفي الشرطَ وكلّ ثنائيٍّ أو رقم.
-/

namespace Nizam.TarqimThunai

open Nizam.Hankel Nizam.Taghtiya.Marifa

/-! ## ١. رقمُ الثنائيّ بين الثنائيّات كلّها -/

/-- رقمُ الثنائيّ في ترتيب الثنائيّات كلّها: الأقصرُ أوّلًا، ثمّ بالقيمة. -/
def raqm : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 2 ^ bs.length else 0) + 2 ^ bs.length + raqm bs

/-- الثنائيُّ من رقمه: تنصيفٌ من آخر خاناته. -/
def minRaqm (n : Nat) : List Bool := aux n n []
where
  aux : Nat → Nat → List Bool → List Bool
    | 0, _, acc => acc
    | f + 1, n, acc => if n = 0 then acc else aux f ((n - 1) / 2) ((n % 2 == 0) :: acc)

theorem raqm_snoc : ∀ (bs : List Bool) (b : Bool), raqm (bs ++ [b]) = 2 * raqm bs + (if b then 2 else 1)
  | [], b => by cases b <;> rfl
  | a :: bs, b => by
    have ih := raqm_snoc bs b
    simp only [List.cons_append, raqm, ih, List.length_append, List.length_singleton, Nat.pow_succ]
    cases a <;> simp <;> omega

theorem aux_sahih : ∀ (f n : Nat) (acc : List Bool), n ≤ f →
    ∃ bs, minRaqm.aux f n acc = bs ++ acc ∧ raqm bs = n
  | 0, n, acc, h => ⟨[], rfl, by have : n = 0 := by omega
                                 rw [this]; rfl⟩
  | f + 1, n, acc, h => by
    unfold minRaqm.aux
    split
    · rename_i h0; exact ⟨[], rfl, h0.symm⟩
    · rename_i h0
      obtain ⟨bs, e1, e2⟩ := aux_sahih f ((n - 1) / 2) ((n % 2 == 0) :: acc) (by omega)
      refine ⟨bs ++ [n % 2 == 0], by rw [e1]; simp, ?_⟩
      rw [raqm_snoc, e2]
      have hm : n % 2 = 0 ∨ n % 2 = 1 := by omega
      rcases hm with hm | hm <;> simp [hm] <;> omega

theorem raqm_minRaqm (n : Nat) : raqm (minRaqm n) = n := by
  obtain ⟨bs, e1, e2⟩ := aux_sahih n n [] (Nat.le_refl n)
  unfold minRaqm
  rw [e1, List.append_nil, e2]

theorem raqm_hadd (bs : List Bool) : 2 ^ bs.length ≤ raqm bs + 1 ∧ raqm bs + 1 < 2 * 2 ^ bs.length := by
  induction bs with
  | nil => exact ⟨Nat.le_refl _, by decide⟩
  | cons b bs ih => simp only [raqm, List.length_cons, Nat.pow_succ]; cases b <;> simp <;> omega

theorem raqm_injective : ∀ (bs bs' : List Bool), raqm bs = raqm bs' → bs = bs' := by
  have tul : ∀ bs bs' : List Bool, raqm bs = raqm bs' → ¬ bs.length < bs'.length := by
    intro bs bs' e h
    have h1 := raqm_hadd bs
    have h2 := raqm_hadd bs'
    have h3 : 2 ^ (bs.length + 1) ≤ 2 ^ bs'.length := Nat.pow_le_pow_right (by decide) h
    rw [Nat.pow_succ] at h3
    omega
  have key : ∀ bs bs' : List Bool, bs.length = bs'.length → raqm bs = raqm bs' → bs = bs' := by
    intro bs
    induction bs with
    | nil => intro bs' hl _; exact (List.eq_nil_of_length_eq_zero hl.symm).symm
    | cons b bs ih =>
      intro bs' hl e
      cases bs' with
      | nil => exact absurd hl (by simp)
      | cons b' bs' =>
        have hl' : bs.length = bs'.length := Nat.succ.inj hl
        have h1 := raqm_hadd bs
        have h2 := raqm_hadd bs'
        simp only [raqm] at e
        rw [hl'] at e h1
        have hb : b = b' := by
          cases b <;> cases b' <;> simp at e ⊢ <;> omega
        subst hb
        rw [ih bs' hl' (by omega)]
  intro bs bs' e
  have a := tul bs bs' e
  have b := tul bs' bs e.symm
  exact key bs bs' (by omega) e

theorem minRaqm_raqm (bs : List Bool) : minRaqm (raqm bs) = bs := raqm_injective _ _ (raqm_minRaqm _)

/-! ## ٢. الرتبةُ بين المقبول بطولٍ واحد -/

section Ala

variable {σ : Type} (δ : σ → Bool → σ) (F : σ → Bool)

/-- عددُ ما يُقبل بطول ‎`k`‎ من الحالة ‎`q`‎. -/
def adad (k : Nat) (q : σ) : Nat := (kullTul k).countP fun v => F (runA δ q v)

theorem adad_sifr (q : σ) : adad δ F 0 q = if F q then 1 else 0 := by
  unfold adad
  cases h : F q <;> simp [kullTul, runA, h]

theorem adad_tali (k : Nat) (q : σ) : adad δ F (k + 1) q = adad δ F k (δ q false) + adad δ F k (δ q true) := by
  simp only [adad, kullTul, List.countP_append, List.countP_map]
  rfl

/-- رتبةُ المقبول بين المقبول بطوله: ما قبله بترتيب القيمة. -/
def rutba : σ → List Bool → Nat
  | _, [] => 0
  | q, b :: bs => (if b then adad δ F bs.length (δ q false) else 0) + rutba (δ q b) bs

/-- المقبولُ من طوله ورتبته. -/
def fakk : Nat → σ → Nat → List Bool
  | 0, _, _ => []
  | k + 1, q, i =>
    if i < adad δ F k (δ q false) then false :: fakk k (δ q false) i
    else true :: fakk k (δ q true) (i - adad δ F k (δ q false))

theorem rutba_lt : ∀ (bs : List Bool) (q : σ), F (runA δ q bs) = true → rutba δ F q bs < adad δ F bs.length q
  | [], q, h => by
    have h' : F q = true := h
    simp [rutba, adad_sifr, h']
  | b :: bs, q, h => by
    have ih := rutba_lt bs (δ q b) h
    simp only [rutba, List.length_cons, adad_tali]
    cases b <;> simp at ih ⊢ <;> omega

theorem fakk_rutba : ∀ (bs : List Bool) (q : σ), F (runA δ q bs) = true →
    fakk δ F bs.length q (rutba δ F q bs) = bs
  | [], _, _ => rfl
  | b :: bs, q, h => by
    have hl := rutba_lt δ F bs (δ q b) h
    have ih := fakk_rutba bs (δ q b) h
    simp only [List.length_cons, fakk, rutba]
    cases b with
    | false =>
      simp only [Bool.false_eq_true, ite_false, Nat.zero_add]
      rw [ite_eq_left hl, ih]
    | true =>
      simp only [ite_true]
      rw [ite_eq_right (by omega), Nat.add_sub_cancel_left, ih]

theorem fakk_sahih : ∀ (k : Nat) (q : σ) (i : Nat), i < adad δ F k q →
    (fakk δ F k q i).length = k ∧ F (runA δ q (fakk δ F k q i)) = true ∧ rutba δ F q (fakk δ F k q i) = i
  | 0, q, i, h => by
    rw [adad_sifr] at h
    cases hq : F q with
    | false => rw [hq] at h; simp at h
    | true => rw [hq] at h; exact ⟨rfl, hq, by simp at h; simp [rutba, fakk, h]⟩
  | k + 1, q, i, h => by
    rw [adad_tali] at h
    unfold fakk
    split
    · rename_i h1
      obtain ⟨a, b, c⟩ := fakk_sahih k (δ q false) i h1
      exact ⟨by rw [List.length_cons, a], b, by simp only [rutba, Bool.false_eq_true, ite_false, Nat.zero_add]; exact c⟩
    · rename_i h1
      obtain ⟨a, b, c⟩ := fakk_sahih k (δ q true) (i - adad δ F k (δ q false)) (by omega)
      exact ⟨by rw [List.length_cons, a], b, by simp only [rutba, ite_true, a, c]; omega⟩

/-! ## ٣. الترقيمُ على الأطوال كلّها -/

/-- مجموعُ ما قبل الدرجة. -/
def qabla (L : Nat → Nat) : Nat → Nat
  | 0 => 0
  | m + 1 => qabla L m + L m

/-- الدرجةُ والباقي من الرقم: يُسقَط عددُ كلّ درجةٍ حتى لا يسع. -/
def bahth (L : Nat → Nat) : Nat → Nat → Nat → Nat × Nat
  | 0, m, i => (m, i)
  | f + 1, m, i => if i < L m then (m, i) else bahth L f (m + 1) (i - L m)

theorem bahth_sahih (L : Nat → Nat) (hpos : ∀ m, 0 < L m) : ∀ (f m i : Nat), i < f →
    (bahth L f m i).2 < L (bahth L f m i).1 ∧ qabla L (bahth L f m i).1 + (bahth L f m i).2 = qabla L m + i
  | 0, _, _, h => by omega
  | f + 1, m, i, h => by
    unfold bahth
    split
    · rename_i h1; exact ⟨h1, rfl⟩
    · rename_i h1
      have := hpos m
      obtain ⟨a, b⟩ := bahth_sahih L hpos f (m + 1) (i - L m) (by omega)
      exact ⟨a, by rw [b]; simp only [qabla]; omega⟩

theorem qabla_ratib (L : Nat → Nat) (m : Nat) : ∀ k, qabla L m + L m ≤ qabla L (m + 1 + k)
  | 0 => Nat.le_refl _
  | k + 1 => Nat.le_trans (qabla_ratib L m k) (Nat.le_add_right _ _)

theorem qabla_wahid (L : Nat → Nat) {a b x y : Nat} (hx : x < L a) (hy : y < L b) (e : qabla L a + x = qabla L b + y) :
    a = b ∧ x = y := by
  rcases Nat.lt_trichotomy a b with h | h | h
  · have := qabla_ratib L a (b - a - 1)
    rw [show a + 1 + (b - a - 1) = b by omega] at this
    omega
  · subst h; exact ⟨rfl, by omega⟩
  · have := qabla_ratib L b (a - b - 1)
    rw [show b + 1 + (a - b - 1) = a by omega] at this
    omega

variable (q0 : σ) (d : Nat)

/-- شرطا الترقيم: المقبولُ أطوالُه مضاعفاتُ ‎`d`‎ غيرُ صفر، وفي كلّ مضاعفٍ مقبول. -/
structure Mutadarrij : Prop where
  mujab : 0 < d
  tul : ∀ bs, F (runA δ q0 bs) = true → ∃ m, bs.length = d * (m + 1)
  mawjud : ∀ m, 0 < adad δ F (d * (m + 1)) q0

/-- عددُ المقبول في الدرجة. -/
def daraja (m : Nat) : Nat := adad δ F (d * (m + 1)) q0

/-- رقمُ المقبول بين المقبول كلِّه. -/
def raqmMaqbul (bs : List Bool) : Nat := qabla (daraja δ F q0 d) (bs.length / d - 1) + rutba δ F q0 bs

/-- المقبولُ من رقمه. -/
def maqbulRaqm (n : Nat) : List Bool :=
  fakk δ F (d * ((bahth (daraja δ F q0 d) (n + 1) 0 n).1 + 1)) q0 (bahth (daraja δ F q0 d) (n + 1) 0 n).2

variable {δ F q0 d}

/-- **الترقيمُ تقابل:** كلُّ مقبولٍ له رقمٌ واحدٌ يُفكّ إليه، وكلُّ عددٍ رقمُ مقبولٍ واحد. -/
theorem tarqim (h : Mutadarrij δ F q0 d) :
    (∀ bs, F (runA δ q0 bs) = true → maqbulRaqm δ F q0 d (raqmMaqbul δ F q0 d bs) = bs) ∧
    ∀ n, F (runA δ q0 (maqbulRaqm δ F q0 d n)) = true ∧ raqmMaqbul δ F q0 d (maqbulRaqm δ F q0 d n) = n := by
  have hdiv : ∀ m, d * (m + 1) / d - 1 = m := fun m => by
    rw [Nat.mul_div_cancel_left _ h.mujab, Nat.add_sub_cancel]
  constructor
  · intro bs hb
    obtain ⟨m, hm⟩ := h.tul bs hb
    have hr := rutba_lt δ F bs q0 hb
    have e : raqmMaqbul δ F q0 d bs = qabla (daraja δ F q0 d) m + rutba δ F q0 bs := by
      unfold raqmMaqbul; rw [hm, hdiv]
    obtain ⟨a, b⟩ := bahth_sahih (daraja δ F q0 d) h.mawjud (raqmMaqbul δ F q0 d bs + 1) 0 (raqmMaqbul δ F q0 d bs) (by omega)
    have hz : qabla (daraja δ F q0 d) 0 = 0 := rfl
    rw [hz, Nat.zero_add] at b
    have := qabla_wahid (daraja δ F q0 d) a (show rutba δ F q0 bs < daraja δ F q0 d m by unfold daraja; rw [← hm]; exact hr)
      (by rw [b, e])
    unfold maqbulRaqm
    rw [this.1, this.2, ← hm]
    exact fakk_rutba δ F bs q0 hb
  · intro n
    obtain ⟨a, b⟩ := bahth_sahih (daraja δ F q0 d) h.mawjud (n + 1) 0 n (by omega)
    obtain ⟨x, y, z⟩ := fakk_sahih δ F _ q0 _ a
    refine ⟨y, ?_⟩
    unfold raqmMaqbul maqbulRaqm
    rw [x, z, hdiv, b]
    exact Nat.zero_add n

/-- **والتدرّج:** لا يُرقَّم مقبولٌ إلّا بعد استنفاد كلّ ما هو أقصرُ منه. -/
theorem raqm_tartib (h : Mutadarrij δ F q0 d) {bs bs' : List Bool} (hb : F (runA δ q0 bs) = true)
    (hb' : F (runA δ q0 bs') = true) (hl : bs.length < bs'.length) : raqmMaqbul δ F q0 d bs < raqmMaqbul δ F q0 d bs' := by
  obtain ⟨m, hm⟩ := h.tul bs hb
  obtain ⟨m', hm'⟩ := h.tul bs' hb'
  have hr := rutba_lt δ F bs q0 hb
  have hdiv : ∀ m, d * (m + 1) / d - 1 = m := fun m => by
    rw [Nat.mul_div_cancel_left _ h.mujab, Nat.add_sub_cancel]
  have hmm : m < m' := by
    rw [hm, hm'] at hl
    have := Nat.lt_of_mul_lt_mul_left hl
    omega
  have hq := qabla_ratib (daraja δ F q0 d) m (m' - m - 1)
  rw [show m + 1 + (m' - m - 1) = m' by omega] at hq
  unfold raqmMaqbul
  rw [hm, hm', hdiv, hdiv]
  rw [hm] at hr
  unfold daraja at hq ⊢
  omega

end Ala

/-! ## ٤. الحسابُ بالجداول -/

section Jadwal

variable (δ : Nat → Bool → Nat) (F : Nat → Bool) (A : Nat)

/-- صفُّ الأعداد التالي من صفٍّ. -/
def tali (v : Array Nat) : Array Nat := Array.ofFn (n := A) fun c => v.getD (δ c false) 0 + v.getD (δ c true) 0

/-- صفوفُ الأعداد من ‎`k`‎ إلى الصفر، الأطولُ أوّلًا. -/
def sufuf : Nat → List (Array Nat)
  | 0 => [Array.ofFn (n := A) fun c => if F c then 1 else 0]
  | k + 1 => tali δ A ((sufuf k).headD #[]) :: sufuf k

theorem getD_ofFn {n : Nat} (f : Fin n → Nat) {c : Nat} (hc : c < n) : (Array.ofFn f).getD c 0 = f ⟨c, hc⟩ := by
  simp [Array.getD, hc]

variable {δ F A}

theorem sufuf_ras (hδ : ∀ c < A, ∀ b, δ c b < A) : ∀ (k c : Nat), c < A →
    ((sufuf δ F A k).headD #[]).getD c 0 = adad δ F k c
  | 0, c, hc => by
    simp only [sufuf, List.headD_cons]
    rw [getD_ofFn _ hc, adad_sifr]
  | k + 1, c, hc => by
    simp only [sufuf, List.headD_cons, tali]
    rw [getD_ofFn _ hc, adad_tali, sufuf_ras hδ k _ (hδ c hc _), sufuf_ras hδ k _ (hδ c hc _)]

variable (δ)

/-- الفكُّ على الصفوف: صفٌّ لكلّ خانة. -/
def fakkJ : List (Array Nat) → Nat → Nat → List Bool
  | [], _, _ => []
  | v :: vs, c, i =>
    if i < v.getD (δ c false) 0 then false :: fakkJ vs (δ c false) i
    else true :: fakkJ vs (δ c true) (i - v.getD (δ c false) 0)

/-- الرتبةُ على الصفوف. -/
def rutbaJ : List (Array Nat) → Nat → List Bool → Nat
  | v :: vs, c, b :: bs => (if b then v.getD (δ c false) 0 else 0) + rutbaJ vs (δ c b) bs
  | _, _, _ => 0

variable {δ}

theorem fakkJ_eq (hδ : ∀ c < A, ∀ b, δ c b < A) : ∀ (k c i : Nat), c < A →
    fakkJ δ (sufuf δ F A k) c i = fakk δ F (k + 1) c i
  | 0, c, i, hc => by
    have h := sufuf_ras (F := F) hδ 0 _ (hδ c hc false)
    simp only [sufuf, List.headD_cons] at h
    simp only [sufuf, fakkJ, fakk, h]
  | k + 1, c, i, hc => by
    have h := sufuf_ras (F := F) hδ (k + 1) _ (hδ c hc false)
    simp only [sufuf, List.headD_cons] at h
    rw [fakk]
    simp only [sufuf, fakkJ, h]
    rw [fakkJ_eq hδ k _ _ (hδ c hc _), fakkJ_eq hδ k _ _ (hδ c hc _)]

theorem rutbaJ_eq (hδ : ∀ c < A, ∀ b, δ c b < A) : ∀ (k c : Nat) (bs : List Bool), c < A → bs.length = k + 1 →
    rutbaJ δ (sufuf δ F A k) c bs = rutba δ F c bs
  | _, _, [], _, hl => by simp at hl
  | 0, c, b :: bs, hc, hl => by
    have hb : bs = [] := List.eq_nil_of_length_eq_zero (Nat.succ.inj hl)
    subst hb
    have h := sufuf_ras (F := F) hδ 0 _ (hδ c hc false)
    simp only [sufuf, List.headD_cons] at h
    simp only [sufuf, rutbaJ, rutba, h, List.length_nil]
  | k + 1, c, b :: bs, hc, hl => by
    have hl' : bs.length = k + 1 := Nat.succ.inj hl
    have h := sufuf_ras (F := F) hδ (k + 1) _ (hδ c hc false)
    simp only [sufuf, List.headD_cons] at h
    rw [rutba]
    simp only [sufuf, rutbaJ, h, hl']
    rw [rutbaJ_eq hδ k _ bs (hδ c hc _) hl']

variable (δ A)

/-- ‎`d`‎ صفوفٍ أخرى. -/
def zid : Nat → List (Array Nat) → List (Array Nat)
  | 0, vs => vs
  | d + 1, vs => zid d (tali δ A (vs.headD #[]) :: vs)

/-- البحثُ عن الدرجة بصفوفٍ تُبنى عند الحاجة. -/
def bahthJ (d q0 : Nat) : Nat → List (Array Nat) → Nat → List (Array Nat) × Nat
  | 0, vs, i => (vs, i)
  | f + 1, vs, i =>
    if i < (vs.headD #[]).getD q0 0 then (vs, i)
    else bahthJ d q0 f (zid δ A d vs) (i - (vs.headD #[]).getD q0 0)

variable {δ A}

theorem zid_sufuf : ∀ (d k : Nat), zid δ A d (sufuf δ F A k) = sufuf δ F A (k + d)
  | 0, _ => rfl
  | d + 1, k => by
    show zid δ A d (sufuf δ F A (k + 1)) = _
    rw [zid_sufuf d (k + 1)]; congr 1; omega

theorem bahthJ_eq (hδ : ∀ c < A, ∀ b, δ c b < A) {q0 : Nat} (hq : q0 < A) (d : Nat) : ∀ (f m i : Nat),
    bahthJ δ A d q0 f (sufuf δ F A (d * (m + 1))) i =
      (sufuf δ F A (d * ((bahth (daraja δ F q0 d) f m i).1 + 1)), (bahth (daraja δ F q0 d) f m i).2)
  | 0, _, _ => rfl
  | f + 1, m, i => by
    unfold bahthJ bahth
    rw [sufuf_ras hδ _ q0 hq]
    unfold daraja
    split
    · rfl
    · have ih := bahthJ_eq hδ hq d f (m + 1) (i - adad δ F (d * (m + 1)) q0)
      rw [zid_sufuf, show d * (m + 1) + d = d * (m + 1 + 1) by rw [Nat.mul_succ d (m + 1)]]
      exact ih

variable (δ F A)

/-- المقبولُ من رقمه، بالجداول. -/
def maqbulJ (d q0 n : Nat) : List Bool :=
  let r := bahthJ δ A d q0 (n + 1) (sufuf δ F A d) n
  fakkJ δ r.1.tail q0 r.2

/-- رقمُ المقبول، بالجداول. -/
def raqmJ (d q0 : Nat) (bs : List Bool) : Nat :=
  let vs := sufuf δ F A (bs.length - 1)
  qabla (fun j => (vs.getD (bs.length - 1 - d * (j + 1)) #[]).getD q0 0) (bs.length / d - 1) + rutbaJ δ vs q0 bs

variable {δ F A}

theorem maqbulJ_eq (hδ : ∀ c < A, ∀ b, δ c b < A) {q0 d : Nat} (hq : q0 < A) (hd : 0 < d) (n : Nat) :
    maqbulJ δ F A d q0 n = maqbulRaqm δ F q0 d n := by
  have e := bahthJ_eq (F := F) hδ hq d (n + 1) 0 n
  rw [Nat.zero_add, Nat.mul_one] at e
  unfold maqbulJ maqbulRaqm
  rw [e]
  simp only
  have hp : 0 < d * ((bahth (daraja δ F q0 d) (n + 1) 0 n).1 + 1) := Nat.mul_pos hd (Nat.succ_pos _)
  obtain ⟨k, hk⟩ : ∃ k, d * ((bahth (daraja δ F q0 d) (n + 1) 0 n).1 + 1) = k + 1 :=
    ⟨d * ((bahth (daraja δ F q0 d) (n + 1) 0 n).1 + 1) - 1, by omega⟩
  rw [hk]
  exact fakkJ_eq hδ k q0 _ hq

theorem sufuf_getD : ∀ (k i : Nat), i ≤ k → (sufuf δ F A k).getD i #[] = (sufuf δ F A (k - i)).headD #[]
  | 0, i, h => by
    have : i = 0 := by omega
    subst this; rfl
  | k + 1, 0, _ => rfl
  | k + 1, i + 1, h => by
    rw [Nat.add_sub_add_right, ← sufuf_getD k i (by omega)]
    simp only [sufuf, List.getD_cons_succ]

theorem qabla_congr {L L' : Nat → Nat} : ∀ (m : Nat), (∀ j < m, L j = L' j) → qabla L m = qabla L' m
  | 0, _ => rfl
  | m + 1, h => by
    simp only [qabla]
    rw [qabla_congr m (fun j hj => h j (by omega)), h m (by omega)]

theorem raqmJ_eq (hδ : ∀ c < A, ∀ b, δ c b < A) {q0 d : Nat} (hq : q0 < A) (h : Mutadarrij δ F q0 d) {bs : List Bool}
    (hb : F (runA δ q0 bs) = true) : raqmJ δ F A d q0 bs = raqmMaqbul δ F q0 d bs := by
  obtain ⟨m, hm⟩ := h.tul bs hb
  have hpos : 0 < d * (m + 1) := Nat.mul_pos h.mujab (Nat.succ_pos m)
  have hdiv : bs.length / d - 1 = m := by
    rw [hm, Nat.mul_div_cancel_left _ h.mujab, Nat.add_sub_cancel]
  unfold raqmJ raqmMaqbul
  simp only
  rw [rutbaJ_eq hδ (bs.length - 1) q0 bs hq (by omega), hdiv]
  congr 1
  apply qabla_congr
  intro j hj
  have h1 : d * (j + 1) ≤ d * m := Nat.mul_le_mul_left d (by omega)
  have h2 : d * (m + 1) = d * m + d := Nat.mul_succ d m
  have := h.mujab
  rw [sufuf_getD _ _ (by omega), sufuf_ras hδ _ q0 hq]
  unfold daraja
  congr 1
  omega

end Jadwal

/-! ## ٥. لا ترقيمَ أوفرُ خاناتٍ -/

/-- الثنائيّاتُ بطولٍ لا يتجاوز ‎`k`‎. -/
def dunTul (k : Nat) : List (List Bool) := (List.range (2 ^ (k + 1) - 1)).map minRaqm

theorem length_dunTul (k : Nat) : (dunTul k).length = 2 ^ (k + 1) - 1 := by simp [dunTul]

theorem mem_dunTul (k : Nat) (bs : List Bool) : bs ∈ dunTul k ↔ bs.length ≤ k := by
  have h1 := raqm_hadd bs
  constructor
  · intro h
    obtain ⟨n, hn, e⟩ := List.mem_map.mp h
    have hn' := List.mem_range.mp hn
    have er : raqm bs = n := by rw [← e, raqm_minRaqm]
    have hlt : 2 ^ bs.length < 2 ^ (k + 1) := by omega
    have := (Nat.pow_lt_pow_iff_right (a := 2) (by decide)).mp hlt
    omega
  · intro h
    refine List.mem_map.mpr ⟨raqm bs, List.mem_range.mpr ?_, minRaqm_raqm bs⟩
    have h2 : 2 ^ (bs.length + 1) ≤ 2 ^ (k + 1) := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.pow_succ] at h2
    omega

theorem nodup_dunTul (k : Nat) : (dunTul k).Nodup := by
  unfold dunTul List.Nodup
  rw [List.pairwise_map]
  refine List.Pairwise.imp ?_ (List.nodup_range (n := 2 ^ (k + 1) - 1))
  intro a b hne e
  exact hne (by rw [← raqm_minRaqm a, e, raqm_minRaqm])

/-- **لا ترميزَ أوفرُ:** إن كان ‎`wallid`‎ يولّد بلا تكرارٍ من كلّ ثنائيٍّ عنصرًا، فعناوينُ ما طولُ عنوانه ‎`k`‎ فما دون هي الثنائيّاتُ كلُّها إلى
‎`k`‎، ‎`2^(k+1) − 1`‎؛ وكلُّ ترميزٍ متباينٍ آخر لا يسع فيما طولُه ‎`k`‎ فما دون أكثرَ من ذلك. -/
theorem la_awfar {β : Type} (wallid : List Bool → β) (hw : ∀ a a', wallid a = wallid a' → a = a') (k : Nat) :
    (∃ l : List β, l.Nodup ∧ l.length = 2 ^ (k + 1) - 1 ∧ ∀ x ∈ l, ∃ a, a.length ≤ k ∧ wallid a = x) ∧
    ∀ (g : β → List Bool) (l : List β), l.Nodup → (∀ x ∈ l, ∀ y ∈ l, g x = g y → x = y) → (∀ x ∈ l, (g x).length ≤ k) →
      l.length ≤ 2 ^ (k + 1) - 1 := by
  constructor
  · refine ⟨(dunTul k).map wallid, ?_, by rw [List.length_map, length_dunTul], fun x hx => ?_⟩
    · unfold List.Nodup
      rw [List.pairwise_map]
      exact List.Pairwise.imp (fun hne e => hne (hw _ _ e)) (nodup_dunTul k)
    · obtain ⟨a, ha, e⟩ := List.mem_map.mp hx
      exact ⟨a, (mem_dunTul k a).mp ha, e⟩
  · intro g l hl hi ht
    have hn : (l.map g).Nodup := by
      unfold List.Nodup
      rw [List.pairwise_map]
      exact List.Pairwise.imp_of_mem (fun ha hb hne e => hne (hi _ ha _ hb e)) hl
    have := Nizam.Kifaya.tul_le hn (m := dunTul k) (fun y hy => by
      obtain ⟨x, hx, e⟩ := List.mem_map.mp hy
      rw [← e]; exact (mem_dunTul k _).mpr (ht x hx))
    rwa [List.length_map, length_dunTul] at this

end Nizam.TarqimThunai
