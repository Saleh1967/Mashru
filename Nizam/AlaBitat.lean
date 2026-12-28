import Dal.Thulathiyya
import Nizam.AlaBitatJadwal
import Nizam.Kifaya
import Nizam.Bitat

/-!
# القانونُ خانةً خانة بالترميز المعلن: آلةٌ بـ574 حالةً تحكم على كلّ ثنائيّ، ولا آلةَ على هذا الترميز بأقلّ

الثنائيُّ سلسلةُ خاناتٍ بأيّ طول. كلُّ سبعٍ منها رمزٌ (الأعلى أوّلًا): خليّةٌ ‎`4 · الحامل + الحالة`‎ بترتيب `Dal.hawamil` (0–115)، أو حدُّ كلمةٍ
(116)، وما فوقه يردّه القانون (`rumuz`، `kataba`؛ و`rumuz_radd`، `rumuz_kataba`: لا خانةَ تضيع في الاتّجاهين). وحكمُ القانون على الثنائيّ `LB`:
يُضمّ ما قُرئ من الرمز خانةً خانة، فإذا تمّت سبعٌ خطا `SLGE.Law.δ` بالرمز؛ والقبولُ برمزٍ تامٍّ ووقفٍ يقبله القانون (`LB_iff`).

ما بُرهن، لكلّ ثنائيّ:
* `ala_tahsub`: آلةُ الأصناف (`naql`، جدولُها `Nizam/AlaBitatJadwal.lean` المولَّد) تحكم حكمَ القانون بعينه، وحالاتُها 574 (`sinf_lt`)، كلُّها بالغةٌ
  من الابتداء (`bulugh_sahih`).
* `la_aqall`: كلُّ آلةٍ تقرأ هذه الكتابةَ وتحكم حكمَه — بأيّ نوعِ حالاتٍ وأيّ انتقال — لها 574 حالةً فأكثر؛ وعمادُه الفصل (`fasl`): لكلّ صنفين لاحقةٌ يختلفان
  عليها، و`saff_iff`: ثنائيّان لهما اللواحقُ المقبولةُ نفسُها إذا وفقط إذا كانا في صنفٍ واحد.
* `itmam_sahih` و`masafa_adna`: لكلّ صنفٍ حيٍّ إتمامٌ محسوبٌ إلى مقبول، ولا أقصرَ منه (تسعُ خاناتٍ فأقلّ).
* `mayyit_iff`: الصنفُ الميّتُ هو ما لا تُتمّه لاحقة.

**الجدولُ دعوى لا مقدّمة:** النواةُ تتحقّق منه بعينه (`muhakatB`، `abB_sahih`، `itmamB`، `mawdiB`، `tawqiB`)، فجدولٌ خاطئٌ لا يُبنى.

**حدُّه.** الحكمُ على القانون المعلَن `SLGE.Law` لا على اللغة؛ والثنائيُّ خاناتُ الرموز لا بايتاتُ نصٍّ مكتوب (وصلُ النصّ بالخلايا طبقةُ
التحصيل `Dal/Tahsil.lean`). و574 بهذه الكتابة، وتتغيّر بغيرها: 864 و530 و459 في ثلاثٍ جُرّبت (مفحوص: `scripts/bina_ala_bitat.py --tarmiz`)، والذي لا ينزل عنه ترميزٌ يكتب
كلَّ رمزٍ وحده 83 (`Nizam.MarifaMahsuba.tarmiz_83`). والحدُّ الأدنى للحالات عددٌ لا بناءٌ وحيد: لم تُكتب هنا وحدانيّةُ الآلة إلى تشاكل.

المبرهنات 47 (واثنتان خاصّتان) بالمعيار الموحَّد (`Nizam/Asas.lean`): بـ`decide` على الجدول أو على مجالٍ منتهٍ 10 — `muhakatB`، `phi_ibtida`،
`baligh_ibtida` (ومعه `mablugh_ibtida`)، `abB_sahih`، `itmamB`، `mayyit_lt`، `mayyit_la_yuqbal`، `mayyit_naql`، `mawdiB`، `tawqiB`؛ وتعريفيّة 2
(`kataba_cons`، `saba_khanat`)؛ والباقي 35 لكلّ ثنائيٍّ أو صنفٍ أو قائمة، ومنها ما يستدعي تلك العشر.
-/

namespace Nizam.AlaBitat

open SLGE Nizam.Hankel Nizam.Bitat Nizam.AlaBitatJadwal Dal.ThulathiyyaShuhud

/-! ## ١. الثنائيُّ رموزٌ وباقٍ -/

/-- رموزُ الثنائيّ: كلُّ سبع خاناتٍ رمز (الأعلى أوّلًا)، والباقي دون السبع. -/
def rumuz : List Bool → List Nat × List Bool
  | b1 :: b2 :: b3 :: b4 :: b5 :: b6 :: b7 :: bs =>
    (qima [b1, b2, b3, b4, b5, b6, b7] :: (rumuz bs).1, (rumuz bs).2)
  | r => ([], r)

/-- كتابةُ الرموز خاناتٍ، سبعًا سبعًا. -/
def kataba (l : List Nat) : List Bool := l.flatMap (bitat 7)

theorem kataba_cons (a : Nat) (l : List Nat) : kataba (a :: l) = bitat 7 a ++ kataba l := by
  simp [kataba]

theorem kataba_append (l l' : List Nat) : kataba (l ++ l') = kataba l ++ kataba l' := by
  simp [kataba, List.flatMap_append]

theorem length_kataba (l : List Nat) : (kataba l).length = 7 * l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => rw [kataba_cons, List.length_append, length_bitat, ih, List.length_cons]; omega

theorem rumuz_baqi (bs : List Bool) : (rumuz bs).2.length < 7 := by
  induction bs using rumuz.induct with
  | case1 b1 b2 b3 b4 b5 b6 b7 bs ih => simpa [rumuz] using ih
  | case2 r h =>
    rw [rumuz]
    · match r, h with
      | [], _ | [_], _ | [_, _], _ | [_, _, _], _ | [_, _, _, _], _ | [_, _, _, _, _], _ | [_, _, _, _, _, _], _ => simp
      | b1 :: b2 :: b3 :: b4 :: b5 :: b6 :: b7 :: bs, h => exact absurd rfl (h b1 b2 b3 b4 b5 b6 b7 bs)
    · exact h

theorem rumuz_lt (bs : List Bool) : ∀ a ∈ (rumuz bs).1, a < 128 := by
  induction bs using rumuz.induct with
  | case1 b1 b2 b3 b4 b5 b6 b7 bs ih =>
    intro a ha
    simp only [rumuz, List.mem_cons] at ha
    rcases ha with rfl | ha
    · exact qima_lt [b1, b2, b3, b4, b5, b6, b7]
    · exact ih a ha
  | case2 r h =>
    rw [rumuz]
    · intro a ha; exact absurd ha (List.not_mem_nil)
    · exact h

/-- الرموزُ والباقي تعيد الثنائيَّ بعينه: لا خانةَ تضيع. -/
theorem rumuz_radd (bs : List Bool) : kataba (rumuz bs).1 ++ (rumuz bs).2 = bs := by
  induction bs using rumuz.induct with
  | case1 b1 b2 b3 b4 b5 b6 b7 bs ih =>
    simp only [rumuz, kataba_cons, List.append_assoc, ih]
    have h := bitat_qima [b1, b2, b3, b4, b5, b6, b7]
    have e : ([b1, b2, b3, b4, b5, b6, b7] : List Bool).length = 7 := rfl
    rw [e] at h
    rw [h]; rfl
  | case2 r h =>
    rw [rumuz]
    · rfl
    · exact h

theorem saba_khanat {l : List Bool} (h : l.length = 7) : ∃ b1 b2 b3 b4 b5 b6 b7, l = [b1, b2, b3, b4, b5, b6, b7] := by
  match l, h with
  | [b1, b2, b3, b4, b5, b6, b7], _ => exact ⟨b1, b2, b3, b4, b5, b6, b7, rfl⟩

/-- وكلُّ رموزٍ دون 128 وباقٍ دون السبع هي رموزُ ما تكتبه وباقيه. -/
theorem rumuz_kataba : ∀ (l : List Nat) (r : List Bool), (∀ a ∈ l, a < 128) → r.length < 7 →
    rumuz (kataba l ++ r) = (l, r)
  | [], r, _, hr => by
    match r, hr with
    | [], _ | [_], _ | [_, _], _ | [_, _, _], _ | [_, _, _, _], _ | [_, _, _, _, _], _ | [_, _, _, _, _, _], _ => rfl
  | a :: l, r, h, hr => by
    have ih := rumuz_kataba l r (fun x hx => h x (List.mem_cons_of_mem _ hx)) hr
    have ha : a < 2 ^ 7 := h a (List.mem_cons_self ..)
    have hq := qima_bitat 7 a ha
    obtain ⟨b1, b2, b3, b4, b5, b6, b7, e⟩ := saba_khanat (length_bitat 7 a)
    rw [kataba_cons, List.append_assoc]
    rw [e] at hq ⊢
    show rumuz (b1 :: b2 :: b3 :: b4 :: b5 :: b6 :: b7 :: (kataba l ++ r)) = _
    rw [rumuz, ih, hq]

theorem kataba_injective {l l' : List Nat} (h : ∀ a ∈ l, a < 128) (h' : ∀ a ∈ l', a < 128)
    (e : kataba l = kataba l') : l = l' := by
  have e1 := rumuz_kataba l [] h (by decide)
  have e2 := rumuz_kataba l' [] h' (by decide)
  rw [e, e2] at e1
  exact (congrArg Prod.fst e1).symm

/-! ## ٢. قراءةُ القانون خانةً خانة -/

/-- خطوةُ القراءة: تُضمّ الخانةُ إلى ما قُرئ من الرمز، فإن تمّت سبعٌ خطا القانونُ بالرمز. -/
def khatwaB (s : Nat × Nat) (b : Bool) : Nat × Nat :=
  if 2 * s.2 + b.toNat < 128 then (s.1, 2 * s.2 + b.toNat) else (Law.δ s.1 (2 * s.2 + b.toNat - 128), 1)

/-- القبول: لا رمزَ ناقصٌ والقانونُ يقبل الوقف. -/
def FB (s : Nat × Nat) : Bool := s.2 == 1 && Law.Fwaqf s.1

/-- **حكمُ القانون على ثنائيّ.** -/
def LB (bs : List Bool) : Bool := FB (runA khatwaB (0, 1) bs)

theorem runB_qasir : ∀ (r : List Bool) (q m : Nat), (m + 1) * 2 ^ r.length ≤ 128 →
    runA khatwaB (q, m) r = (q, m * 2 ^ r.length + qima r)
  | [], q, m, _ => by simp [runA, qima]
  | b :: r, q, m, h => by
    have hb := toNat_le_one b
    have h2 : 0 < 2 ^ r.length := Nat.two_pow_pos _
    rw [List.length_cons, Nat.pow_succ] at h
    have h3 : (2 * m + b.toNat + 1) * 2 ^ r.length ≤ 128 := by
      refine Nat.le_trans ?_ h
      rw [Nat.mul_comm (2 ^ r.length) 2, ← Nat.mul_assoc]
      exact Nat.mul_le_mul_right _ (by omega)
    have h4 : 2 * m + b.toNat < 128 := by
      have : 2 * m + b.toNat + 1 ≤ (2 * m + b.toNat + 1) * 2 ^ r.length := Nat.le_mul_of_pos_right _ h2
      omega
    show runA khatwaB (khatwaB (q, m) b) r = _
    rw [show khatwaB (q, m) b = (q, 2 * m + b.toNat) from ite_eq_left h4]
    rw [runB_qasir r q (2 * m + b.toNat) h3]
    simp only [qima, List.length_cons, Nat.pow_succ, Nat.add_mul]
    rw [Nat.mul_comm (2 ^ r.length) 2, ← Nat.mul_assoc, Nat.mul_comm m 2, Nat.add_assoc]

theorem runB_saba (q : Nat) (b1 b2 b3 b4 b5 b6 b7 : Bool) (bs : List Bool) :
    runA khatwaB (q, 1) (b1 :: b2 :: b3 :: b4 :: b5 :: b6 :: b7 :: bs) =
      runA khatwaB (Law.δ q (qima [b1, b2, b3, b4, b5, b6, b7]), 1) bs := by
  have e : b1 :: b2 :: b3 :: b4 :: b5 :: b6 :: b7 :: bs = [b1, b2, b3, b4, b5, b6] ++ (b7 :: bs) := rfl
  rw [e, runA_append, runB_qasir [b1, b2, b3, b4, b5, b6] q 1 (by show (1 + 1) * 2 ^ 6 ≤ 128; decide)]
  have hs := qima_snoc [b1, b2, b3, b4, b5, b6] b7
  have e2 : ([b1, b2, b3, b4, b5, b6] : List Bool) ++ [b7] = [b1, b2, b3, b4, b5, b6, b7] := rfl
  rw [e2] at hs
  have hl : ([b1, b2, b3, b4, b5, b6] : List Bool).length = 6 := rfl
  have hk : khatwaB (q, 1 * 2 ^ 6 + qima [b1, b2, b3, b4, b5, b6]) b7 =
      (Law.δ q (qima [b1, b2, b3, b4, b5, b6, b7]), 1) := by
    unfold khatwaB
    rw [ite_eq_right (by simp only; omega)]
    simp only
    rw [show 2 * (1 * 2 ^ 6 + qima [b1, b2, b3, b4, b5, b6]) + b7.toNat - 128 = qima [b1, b2, b3, b4, b5, b6, b7] by omega]
  rw [hl]
  show runA khatwaB (khatwaB (q, 1 * 2 ^ 6 + qima [b1, b2, b3, b4, b5, b6]) b7) bs = _
  rw [hk]

/-- القراءةُ خانةً خانة هي القانونُ على الرموز، ومعه ما قُرئ من الرمز الأخير. -/
theorem runB_rumuz (bs : List Bool) : ∀ q, runA khatwaB (q, 1) bs =
    (Law.run q (rumuz bs).1, 2 ^ (rumuz bs).2.length + qima (rumuz bs).2) := by
  induction bs using rumuz.induct with
  | case1 b1 b2 b3 b4 b5 b6 b7 bs ih =>
    intro q
    rw [runB_saba, ih]
    simp only [rumuz, Law.run]
  | case2 r h =>
    intro q
    have hr := rumuz_baqi r
    have e : rumuz r = ([], r) := by rw [rumuz]; exact h
    rw [e] at hr ⊢
    have h2 : (1 + 1) * 2 ^ r.length ≤ 128 := by
      have : 2 ^ r.length ≤ 2 ^ 6 := Nat.pow_le_pow_right (by decide) (by simp only at hr; omega)
      omega
    rw [runB_qasir r q 1 h2]
    simp [Law.run]

/-- الثنائيُّ مقبولٌ إذا وفقط إذا كان رموزًا تامّةً يقبلها القانون. -/
theorem LB_iff (bs : List Bool) : LB bs = true ↔ (rumuz bs).2 = [] ∧ Dal.Thulathiyya.f (rumuz bs).1 = true := by
  unfold LB FB Dal.Thulathiyya.f
  rw [runB_rumuz bs 0]
  simp only [Bool.and_eq_true, beq_iff_eq]
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨?_, h2⟩
    cases hr : (rumuz bs).2 with
    | nil => rfl
    | cons b r =>
      rw [hr, List.length_cons, Nat.pow_succ] at h1
      have := Nat.two_pow_pos r.length
      omega
  · rintro ⟨h1, h2⟩
    exact ⟨by rw [h1]; rfl, h2⟩

theorem LB_kataba (l : List Nat) (h : ∀ a ∈ l, a < 128) : LB (kataba l) = Dal.Thulathiyya.f l := by
  have e := rumuz_kataba l [] h (by decide)
  rw [List.append_nil] at e
  have := LB_iff (kataba l)
  rw [e] at this
  cases hf : Dal.Thulathiyya.f l <;> cases hb : LB (kataba l) <;> simp_all

/-! ## ٣. آلةُ الأصناف: الجدولُ يطابق القانون -/

/-- الخانةُ ‎i‎ بعرض ‎w‎ من جدولٍ مرصوفٍ في عدد. -/
def khana (n w i : Nat) : Nat := Nat.mod (Nat.shiftRight n (Nat.mul w i)) (Nat.pow 2 w)

/-- الصنفُ بعد خانة. -/
def naql (c : Nat) (b : Bool) : Nat := khana (bif b then naql1 else naql0) 10 c

/-- قبولُ الصنف. -/
def qabulC (c : Nat) : Bool := Nat.beq (khana qabulD 1 c) 1

/-- صنفُ حالةِ القراءة. -/
def phi (s : Nat × Nat) : Nat := khana (saffPhi.getD s.1 0) 10 s.2

/-- تشغيلُ آلة الأصناف. -/
abbrev runC : Nat → List Bool → Nat := runA naql

def shartMuhakat (q : Nat) : Bool :=
  (List.range 128).all fun m => Nat.beq m 0 ||
    (Nat.beq (phi (khatwaB (q, m) false)) (naql (phi (q, m)) false) &&
     Nat.beq (phi (khatwaB (q, m) true)) (naql (phi (q, m)) true) &&
     (qabulC (phi (q, m)) == FB (q, m)) && Nat.blt (phi (q, m)) adadAsnaf)

theorem muhakatB : mablughHalat.all shartMuhakat = true := by decide +kernel

/-- حالاتُ القراءة البالغة: حالةُ القانون بالغةٌ من الابتداء، وما قُرئ من الرمز بين 1 و127. -/
def Baligh (s : Nat × Nat) : Prop := s.1 ∈ mablughHalat ∧ 1 ≤ s.2 ∧ s.2 < 128

theorem baligh_ibtida : Baligh (0, 1) := ⟨Dal.Thulathiyya.mablugh_ibtida, by decide, by decide⟩

theorem baligh_khatwa {s : Nat × Nat} (h : Baligh s) (b : Bool) : Baligh (khatwaB s b) := by
  obtain ⟨h1, h2, h3⟩ := h
  unfold khatwaB
  split
  · rename_i h4; exact ⟨h1, by simp only; omega, h4⟩
  · exact ⟨Dal.Thulathiyya.mablugh_khatwa h1 _, by simp only; omega, by simp only; omega⟩

theorem muhakat {s : Nat × Nat} (h : Baligh s) :
    (∀ b, phi (khatwaB s b) = naql (phi s) b) ∧ qabulC (phi s) = FB s ∧ phi s < adadAsnaf := by
  obtain ⟨h1, h2, h3⟩ := h
  obtain ⟨q, m⟩ := s
  simp only at h1 h2 h3
  have t := List.all_eq_true.mp muhakatB q h1
  have t2 := List.all_eq_true.mp t m (List.mem_range.mpr h3)
  have hm : Nat.beq m 0 = false := by
    cases e : Nat.beq m 0 with
    | false => rfl
    | true => exact absurd (Nat.eq_of_beq_eq_true e) (by omega)
  simp only [hm, Bool.false_or, Bool.and_eq_true] at t2
  obtain ⟨⟨⟨a, b⟩, c⟩, d⟩ := t2
  refine ⟨fun x => ?_, eq_of_beq c, Nat.le_of_ble_eq_true d⟩
  cases x
  · exact Nat.eq_of_beq_eq_true a
  · exact Nat.eq_of_beq_eq_true b

theorem runC_phi (bs : List Bool) : ∀ s, Baligh s → runC (phi s) bs = phi (runA khatwaB s bs) ∧ Baligh (runA khatwaB s bs) := by
  induction bs with
  | nil => intro s h; exact ⟨rfl, h⟩
  | cons b bs ih =>
    intro s h
    show runC (naql (phi s) b) bs = phi (runA khatwaB (khatwaB s b) bs) ∧ Baligh (runA khatwaB (khatwaB s b) bs)
    rw [← (muhakat h).1 b]
    exact ih _ (baligh_khatwa h b)

theorem phi_ibtida : phi (0, 1) = 0 := by decide

/-- صنفُ الثنائيّ: ما تبلغه آلةُ الأصناف من الابتداء. -/
def sinf (bs : List Bool) : Nat := runC 0 bs

theorem sinf_phi (bs : List Bool) : sinf bs = phi (runA khatwaB (0, 1) bs) := by
  have := (runC_phi bs (0, 1) baligh_ibtida).1
  rw [phi_ibtida] at this
  exact this

theorem sinf_lt (bs : List Bool) : sinf bs < adadAsnaf := by
  rw [sinf_phi]
  exact (muhakat (runC_phi bs (0, 1) baligh_ibtida).2).2.2

/-- **آلةُ الأصناف تحسب حكمَ القانون على كلّ ثنائيّ.** -/
theorem ala_tahsub (bs : List Bool) : qabulC (sinf bs) = LB bs := by
  rw [sinf_phi]
  exact (muhakat (runC_phi bs (0, 1) baligh_ibtida).2).2.1

theorem sinf_append (u v : List Bool) : sinf (u ++ v) = runC (sinf u) v := runA_append naql 0 u v

/-! ## ٤. كلُّ صنفٍ بالغ -/

/-- أبُ الصنف وخانتُه. -/
def abC (c : Nat) : Nat := khana abD 10 c
def abB (c : Nat) : Bool := Nat.beq (khana abKhana 1 c) 1

/-- ثنائيٌّ يبلغ الصنف، صعودًا إلى أبيه حتى الابتداء. -/
def wusul : Nat → Nat → List Bool
  | 0, _ => []
  | f + 1, c => if c = 0 then [] else wusul f (abC c) ++ [abB c]

theorem abB_sahih : (List.range adadAsnaf).all (fun c => Nat.beq c 0 ||
    (Nat.blt (abC c) c && Nat.beq (naql (abC c) (abB c)) c)) = true := by decide +kernel

theorem wusul_sahih : ∀ (f c : Nat), c ≤ f → c < adadAsnaf → sinf (wusul f c) = c
  | 0, c, h, _ => by
    have : c = 0 := by omega
    subst this; rfl
  | f + 1, c, h, hc => by
    unfold wusul
    split
    · rename_i h0; subst h0; rfl
    · rename_i h0
      have t := List.all_eq_true.mp abB_sahih c (List.mem_range.mpr hc)
      have h1 : Nat.beq c 0 = false := by
        cases e : Nat.beq c 0 with
        | false => rfl
        | true => exact absurd (Nat.eq_of_beq_eq_true e) h0
      simp only [h1, Bool.false_or, Bool.and_eq_true] at t
      have hl : abC c < c := Nat.le_of_ble_eq_true t.1
      rw [sinf_append, wusul_sahih f (abC c) (by omega) (by omega)]
      exact Nat.eq_of_beq_eq_true t.2

/-- أقصرُ ثنائيٍّ يبلغ الصنفَ في شجرة البحث. -/
def bulugh (c : Nat) : List Bool := wusul adadAsnaf c

theorem bulugh_sahih {c : Nat} (hc : c < adadAsnaf) : sinf (bulugh c) = c := wusul_sahih _ c (by omega) hc

/-! ## ٥. الإتمامُ الأقصر، والميّت -/

def masafa (c : Nat) : Nat := khana masafaD 4 c
def khuta (c : Nat) : Bool := Nat.beq (khana khutaD 1 c) 1

def shartItmam (c : Nat) : Bool :=
  bif Nat.beq c mayyit then
    !qabulC c && Nat.beq (naql c false) mayyit && Nat.beq (naql c true) mayyit
  else
    (Nat.beq (masafa c) 0 == qabulC c) && Nat.blt (masafa c) 10 &&
    (Nat.beq (naql c false) mayyit || Nat.ble (masafa c) (Nat.succ (masafa (naql c false)))) &&
    (Nat.beq (naql c true) mayyit || Nat.ble (masafa c) (Nat.succ (masafa (naql c true)))) &&
    (Nat.beq (masafa c) 0 ||
      (!Nat.beq (naql c (khuta c)) mayyit && Nat.beq (Nat.succ (masafa (naql c (khuta c)))) (masafa c))) &&
    Nat.blt (naql c false) adadAsnaf && Nat.blt (naql c true) adadAsnaf

theorem itmamB : (List.range adadAsnaf).all shartItmam = true := by decide +kernel

theorem beq_iff {a b : Nat} : Nat.beq a b = true ↔ a = b := ⟨Nat.eq_of_beq_eq_true, fun h => by rw [h]; exact Nat.beq_refl b⟩

theorem beq_false_iff {a b : Nat} : Nat.beq a b = false ↔ a ≠ b := by
  constructor
  · intro h e; rw [beq_iff.mpr e] at h; exact Bool.noConfusion h
  · intro h
    cases e : Nat.beq a b with
    | false => rfl
    | true => exact absurd (beq_iff.mp e) h

theorem mayyit_lt : mayyit < adadAsnaf := by decide

theorem mayyit_la_yuqbal : qabulC mayyit = false := by decide

theorem mayyit_naql (b : Bool) : naql mayyit b = mayyit := by cases b <;> decide

theorem mayyit_run (v : List Bool) : runC mayyit v = mayyit := by
  induction v with
  | nil => rfl
  | cons b v ih => show runC (naql mayyit b) v = mayyit; rw [mayyit_naql]; exact ih

private theorem hayy_fields {c : Nat} (hc : c < adadAsnaf) (hm : c ≠ mayyit) :
    (masafa c = 0 ↔ qabulC c = true) ∧ masafa c < 10 ∧
    (∀ b, naql c b = mayyit ∨ masafa c ≤ masafa (naql c b) + 1) ∧
    (masafa c = 0 ∨ (naql c (khuta c) ≠ mayyit ∧ masafa (naql c (khuta c)) + 1 = masafa c)) ∧
    ∀ b, naql c b < adadAsnaf := by
  have t := List.all_eq_true.mp itmamB c (List.mem_range.mpr hc)
  unfold shartItmam at t
  rw [beq_false_iff.mpr hm] at t
  simp only [Bool.cond_false, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true'] at t
  obtain ⟨⟨⟨⟨⟨⟨a, b⟩, c0⟩, c1⟩, d⟩, e0⟩, e1⟩ := t
  refine ⟨?_, Nat.le_of_ble_eq_true b, fun x => ?_, ?_, fun x => ?_⟩
  · have a' := eq_of_beq a
    rw [← a']; exact beq_iff.symm
  · cases x
    · exact c0.imp beq_iff.mp Nat.le_of_ble_eq_true
    · exact c1.imp beq_iff.mp Nat.le_of_ble_eq_true
  · exact d.imp beq_iff.mp fun h => ⟨beq_false_iff.mp h.1, beq_iff.mp h.2⟩
  · cases x
    · exact Nat.le_of_ble_eq_true e0
    · exact Nat.le_of_ble_eq_true e1

theorem naql_lt {c : Nat} (hc : c < adadAsnaf) (b : Bool) : naql c b < adadAsnaf := by
  by_cases hm : c = mayyit
  · rw [hm, mayyit_naql]; exact mayyit_lt
  · exact (hayy_fields hc hm).2.2.2.2 b

theorem runC_lt (v : List Bool) : ∀ c, c < adadAsnaf → runC c v < adadAsnaf := by
  induction v with
  | nil => intro c hc; exact hc
  | cons b v ih => intro c hc; exact ih _ (naql_lt hc b)

/-- الإتمامُ بخانة الصنف ثمّ ما بعدها حتى القبول. -/
def itmamF : Nat → Nat → List Bool
  | 0, _ => []
  | f + 1, c => bif qabulC c then [] else khuta c :: itmamF f (naql c (khuta c))

/-- إتمامُ الصنف. -/
def itmam (c : Nat) : List Bool := itmamF 9 c

theorem itmamF_sahih : ∀ (f c : Nat), c < adadAsnaf → c ≠ mayyit → masafa c ≤ f →
    qabulC (runC c (itmamF f c)) = true ∧ (itmamF f c).length = masafa c
  | 0, c, hc, hm, h => by
    have h0 : masafa c = 0 := by omega
    exact ⟨(hayy_fields hc hm).1.mp h0, h0.symm⟩
  | f + 1, c, hc, hm, h => by
    obtain ⟨h1, _, _, h4, h5⟩ := hayy_fields hc hm
    unfold itmamF
    cases hq : qabulC c with
    | true => exact ⟨hq, (h1.mpr hq).symm⟩
    | false =>
      have hne : masafa c ≠ 0 := fun e => by rw [h1.mp e] at hq; exact Bool.noConfusion hq
      obtain ⟨h6, h7⟩ := h4.resolve_left hne
      obtain ⟨i1, i2⟩ := itmamF_sahih f _ (h5 (khuta c)) h6 (by omega)
      exact ⟨i1, by simp only [Bool.cond_false, List.length_cons]; omega⟩

/-- **الإتمامُ يُقبل** لكلّ صنفٍ غير الميّت، وطولُه مسافتُه. -/
theorem itmam_sahih {c : Nat} (hc : c < adadAsnaf) (hm : c ≠ mayyit) :
    qabulC (runC c (itmam c)) = true ∧ (itmam c).length = masafa c :=
  itmamF_sahih 9 c hc hm (by have := (hayy_fields hc hm).2.1; omega)

/-- **ولا إتمامَ أقصرُ منه.** -/
theorem masafa_adna : ∀ (v : List Bool) (c : Nat), c < adadAsnaf → c ≠ mayyit → qabulC (runC c v) = true →
    masafa c ≤ v.length
  | [], c, hc, hm, h => by rw [(hayy_fields hc hm).1.mpr h]; exact Nat.zero_le _
  | b :: v, c, hc, hm, h => by
    have h' : qabulC (runC (naql c b) v) = true := h
    by_cases hd : naql c b = mayyit
    · rw [hd, mayyit_run, mayyit_la_yuqbal] at h'; exact Bool.noConfusion h'
    · have i := masafa_adna v _ (naql_lt hc b) hd h'
      have := ((hayy_fields hc hm).2.2.1 b).resolve_left hd
      rw [List.length_cons]; omega

/-- **الميّتُ ما لا لاحقةَ تُتمّه، بعينه.** -/
theorem mayyit_iff (bs : List Bool) : sinf bs = mayyit ↔ ∀ v, LB (bs ++ v) = false := by
  constructor
  · intro h v
    rw [← ala_tahsub, sinf_append, h, mayyit_run, mayyit_la_yuqbal]
  · intro h
    apply Decidable.byContradiction
    intro hm
    have := (itmam_sahih (sinf_lt bs) hm).1
    rw [← sinf_append, ala_tahsub, h] at this
    exact Bool.noConfusion this

/-! ## ٦. الفصل: لا صنفان بسلوكٍ واحد -/

def mawdi (c : Nat) : Nat := khana mawdiD 3 c

def shartMawdi (c : Nat) : Bool :=
  bif Nat.beq c mayyit then Nat.beq (mawdi c) 7 else
    Nat.blt (mawdi c) 7 && (!qabulC c || Nat.beq (mawdi c) 0) &&
    (Nat.beq (naql c false) mayyit || Nat.beq (mawdi (naql c false)) (Nat.mod (Nat.succ (mawdi c)) 7)) &&
    (Nat.beq (naql c true) mayyit || Nat.beq (mawdi (naql c true)) (Nat.mod (Nat.succ (mawdi c)) 7))

theorem mawdiB : (List.range adadAsnaf).all shartMawdi = true := by decide +kernel

/-- توقيعُ الصنف: قبولُه بعد كلّ لاحقةٍ من لواحق موضعه، وموضعُه. -/
def tawqi (c : Nat) : Nat :=
  Nat.add (Nat.mul 8 ((fawasil.getD (mawdi c) []).foldl (fun n v => bif qabulC (runC c v) then Nat.succ (Nat.mul 2 n) else Nat.mul 2 n) 1))
    (mawdi c)

def mutamayiz : List Nat → Bool
  | [] => true
  | a :: l => l.all (fun b => !Nat.beq b a) && mutamayiz l

theorem tawqiB : mutamayiz ((List.range adadAsnaf).map tawqi) = true := by decide +kernel

private theorem mawdi_fields {c : Nat} (hc : c < adadAsnaf) (hm : c ≠ mayyit) :
    mawdi c < 7 ∧ (qabulC c = true → mawdi c = 0) ∧
    ∀ b, naql c b = mayyit ∨ mawdi (naql c b) = (mawdi c + 1) % 7 := by
  have t := List.all_eq_true.mp mawdiB c (List.mem_range.mpr hc)
  unfold shartMawdi at t
  rw [beq_false_iff.mpr hm] at t
  simp only [Bool.cond_false, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true'] at t
  obtain ⟨⟨⟨a, b⟩, c0⟩, c1⟩ := t
  refine ⟨Nat.le_of_ble_eq_true a, fun h => ?_, fun x => ?_⟩
  · rcases b with b | b
    · rw [h] at b; exact Bool.noConfusion b
    · exact beq_iff.mp b
  · cases x
    · exact c0.imp beq_iff.mp beq_iff.mp
    · exact c1.imp beq_iff.mp beq_iff.mp

/-- ما يُقبل بعد لاحقةٍ فموضعُه وطولُها يتمّان السبع. -/
theorem mawdi_tul : ∀ (v : List Bool) (c : Nat), c < adadAsnaf → qabulC (runC c v) = true →
    (mawdi c + v.length) % 7 = 0 := by
  intro v
  induction v with
  | nil =>
    intro c hc h
    have hm : c ≠ mayyit := fun e => by
      have h' : qabulC c = true := h
      rw [e, mayyit_la_yuqbal] at h'; exact Bool.noConfusion h'
    rw [(mawdi_fields hc hm).2.1 h]; rfl
  | cons b v ih =>
    intro c hc h
    have h' : qabulC (runC (naql c b) v) = true := h
    have hm : c ≠ mayyit := fun e => by
      rw [e, mayyit_naql, mayyit_run, mayyit_la_yuqbal] at h'; exact Bool.noConfusion h'
    have hd : naql c b ≠ mayyit := fun e => by
      rw [e, mayyit_run, mayyit_la_yuqbal] at h'; exact Bool.noConfusion h'
    have i := ih _ (naql_lt hc b) h'
    have hp := ((mawdi_fields hc hm).2.2 b).resolve_left hd
    rw [hp] at i
    rw [List.length_cons]; omega

theorem mutamayiz_wahid {α : Type} (f : α → Nat) : ∀ l : List α, mutamayiz (l.map f) = true →
    ∀ x ∈ l, ∀ y ∈ l, f x = f y → x = y
  | [], _, x, hx, _, _, _ => absurd hx List.not_mem_nil
  | a :: l, h, x, hx, y, hy, e => by
    simp only [List.map_cons, mutamayiz, Bool.and_eq_true] at h
    obtain ⟨h1, h2⟩ := h
    have hne : ∀ z ∈ l, f z ≠ f a := fun z hz => by
      have := List.all_eq_true.mp h1 (f z) (List.mem_map_of_mem hz)
      simp only [Bool.not_eq_true'] at this
      exact beq_false_iff.mp this
    rcases List.mem_cons.mp hx with ex | hx'
    · rcases List.mem_cons.mp hy with ey | hy'
      · rw [ex, ey]
      · exact absurd (by rw [← e, ex]) (hne y hy')
    · rcases List.mem_cons.mp hy with ey | hy'
      · exact absurd (by rw [e, ey]) (hne x hx')
      · exact mutamayiz_wahid f l h2 x hx' y hy' e

/-- **الفصل:** صنفان لا تفرّق بينهما لاحقةٌ هما صنفٌ واحد. -/
theorem fasl {c c' : Nat} (hc : c < adadAsnaf) (hc' : c' < adadAsnaf)
    (h : ∀ v, qabulC (runC c v) = qabulC (runC c' v)) : c = c' := by
  have hp : mawdi c = mawdi c' := by
    by_cases hm : c = mayyit
    · by_cases hm' : c' = mayyit
      · rw [hm, hm']
      · exfalso
        have a := (itmam_sahih hc' hm').1
        rw [← h, hm, mayyit_run, mayyit_la_yuqbal] at a; exact Bool.noConfusion a
    · have a := (itmam_sahih hc hm).1
      have a' := a
      rw [h] at a'
      have hm' : c' ≠ mayyit := fun e => by
        rw [e, mayyit_run, mayyit_la_yuqbal] at a'; exact Bool.noConfusion a'
      have t := mawdi_tul _ _ hc a
      have t' := mawdi_tul _ _ hc' a'
      have l := (mawdi_fields hc hm).1
      have l' := (mawdi_fields hc' hm').1
      omega
  apply mutamayiz_wahid tawqi _ tawqiB c (List.mem_range.mpr hc) c' (List.mem_range.mpr hc')
  unfold tawqi
  rw [hp]
  simp only [h]

/-- **صفّا ثنائيّين في مصفوفة هانكل سواءٌ إذا وفقط إذا كان صنفاهما واحدًا.** -/
theorem saff_iff (u u' : List Bool) : saff LB u = saff LB u' ↔ sinf u = sinf u' := by
  constructor
  · intro h
    apply fasl (sinf_lt u) (sinf_lt u')
    intro v
    have := congrFun h v
    simp only [saff] at this
    rw [← ala_tahsub, ← ala_tahsub, sinf_append, sinf_append] at this
    exact this
  · intro h
    funext v
    simp only [saff]
    rw [← ala_tahsub, ← ala_tahsub, sinf_append, sinf_append, h]

/-- **لا آلةَ بأقلّ من 574 حالة:** كلُّ آلةٍ على الخانات تحكم على كلّ ثنائيّ حكمَ القانون، وكلُّ حالاتها البالغة في قائمة، فطولُ القائمة
574 على الأقلّ. -/
theorem la_aqall {σ : Type} (δ' : σ → Bool → σ) (F' : σ → Bool) (q0 : σ) (hf : ∀ bs, F' (runA δ' q0 bs) = LB bs)
    (l : List σ) (hl : ∀ bs, runA δ' q0 bs ∈ l) : adadAsnaf ≤ l.length := by
  have hL : lugha δ' F' q0 = LB := funext hf
  have hn : ((List.range adadAsnaf).map fun c => runA δ' q0 (bulugh c)).Nodup := by
    unfold List.Nodup
    rw [List.pairwise_map]
    refine List.Pairwise.imp_of_mem ?_ (List.nodup_range (n := adadAsnaf))
    intro c c' hc hc' hne
    apply hala_mukhtalifa δ' F' q0
    rw [hL]
    intro e
    rw [saff_iff, bulugh_sahih (List.mem_range.mp hc), bulugh_sahih (List.mem_range.mp hc')] at e
    exact hne e
  have := Nizam.Kifaya.tul_le hn (m := l) (fun x hx => by
    obtain ⟨c, _, rfl⟩ := List.mem_map.mp hx
    exact hl _)
  rw [List.length_map, List.length_range] at this
  exact this

end Nizam.AlaBitat
