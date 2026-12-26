import Awzan.AwzanTawfiq

/-!
# طبقةُ 2c على القانون: cvc وcvvc

* **cvc** = خانةٌ متحرّكةٌ مرخَّصة (84) + ساكنٌ ليس مدَّ حركتها (28): 2352 مرشَّحًا، 2296 مرخَّصًا.
* **cvvc** = وحدةُ cvv مرخَّصة (84) + ساكن (29): 2436 مرشَّحًا، 2352 مرخَّصًا.

البرهانُ بنيويّ لا عدٌّ وحدةً وحدة: صورةُ الفعل ‎mkQ c t‎ تُبرهَن على cv (84) وcvv (84) بالحساب، ثمّ
**تُورَّث** إلى كلّ امتداد (`mk_extend`، `action_extend`). وتُبنى الأصنافُ من ممثّلين صريحين:
‎28 × 20‎ لـ cvc و‎28 × 28‎ لـ cvvc.
-/

set_option autoImplicit false
set_option maxRecDepth 200000
set_option maxHeartbeats 400000000

namespace AwzanMaqati2c

open AwzanQanun AwzanQanun.Data AwzanQaida AwzanTabaqat AwzanTawfiq

/-! ## وراثةُ صورة الفعل صعودًا -/

theorem qT_dead_fin : ∀ a : Fin 116, qT deadCls a.val = deadCls := by decide +kernel

theorem qT_dead (a : Nat) : qT deadCls a = deadCls := by
  by_cases h : a < 116
  · exact qT_dead_fin ⟨a, h⟩
  · unfold qT; rw [if_neg (fun h' => h h'.2)]

theorem qrun_dead (w : List Nat) : qrun deadCls w = deadCls := by
  induction w with
  | nil => rfl
  | cons a w ih => show qrun (qT deadCls a) w = deadCls; rw [qT_dead]; exact ih

theorem actQ_getD (w : List Nat) (k : Nat) (hk : k < 54) : (actQ w).getD k deadCls = qrun k w := by
  simp [actQ, List.getD_eq_getElem?_getD, List.getElem?_range hk]

/-- **وراثةُ صورة المقطع**: إن كان فعلُ `u` صورةَ ‎mkQ c t‎ فلامتداده بأيّ خاناتٍ `w` صورةُ ‎mkQ c t'‎،
حيث ‎t'‎ نهايةُ `w` بعد `t`. -/
theorem mk_extend (u w : List Nat) (c t : Nat) (ht : t < 54) (hu : actQ u = mkQ c t) :
    actQ (u ++ w) = mkQ c (qrun t w) := by
  rw [actQ_append, hu]
  unfold mkQ
  rw [List.map_map]
  apply List.map_congr_left
  intro k _
  show (actQ w).getD (if domQ c k then t else deadCls) deadCls = if domQ c k then qrun t w else deadCls
  cases domQ c k with
  | true =>
    show (actQ w).getD t deadCls = qrun t w
    exact actQ_getD w t ht
  | false =>
    show (actQ w).getD deadCls deadCls = deadCls
    rw [actQ_getD w deadCls deadCls_lt]; exact qrun_dead w

theorem action_extend (u w : List Nat) (hne : u ≠ []) (hu : actQ u = mkQ (onset u) (tgtQ u)) :
    actQ (u ++ w) = mkQ (onset (u ++ w)) (tgtQ (u ++ w)) := by
  have ho : onset (u ++ w) = onset u := by
    cases u with
    | nil => exact absurd rfl hne
    | cons x xs => rfl
  have htg : tgtQ (u ++ w) = qrun (tgtQ u) w := qrun_append _ u w
  rw [ho, htg]
  exact mk_extend u w _ _ (qrun_lt _ cls0_lt u) hu

/-! ## الطبقات -/

def cvV : List Nat := (List.range 116).filter fun a => a % 4 < 3 && licensableCell a
def cvL : List (List Nat) := cvV.map fun a => [a]
def sakin : List Nat := (List.range 116).filter fun b => b % 4 == 3
def codas : List Nat := sakin.filter fun b => b != 3

def cvcCand : List (List Nat) :=
  cvV.flatMap fun a => (sakin.filter fun b => b != AwzanTabaqat.maddOf (a % 4)).map fun b => [a, b]
def cvcLic : List (List Nat) := cvcCand.filter licensedQ
def cvvcCand : List (List Nat) := cvvLicensed.flatMap fun u => sakin.map fun b => u ++ [b]
def cvvcLic : List (List Nat) := cvvcCand.filter licensedQ

theorem cv_count_84 : cvV.length = 84 := by decide +kernel
theorem cvc_candidates_2352 : cvcCand.length = 2352 := by decide +kernel
theorem cvc_licensed_2296 : cvcLic.length = 2296 := by decide +kernel
theorem cvvc_candidates_2436 : cvvcCand.length = 2436 := by decide +kernel
theorem cvvc_licensed_2352 : cvvcLic.length = 2352 := by decide +kernel

/-- **الممتنعُ في cvc ⟺ الإقفالُ ألف** (بعد ضمّةٍ أو كسرة؛ بعد الفتحة هو مدُّها فليس cvc). -/
theorem cvc_forbidden_iff_alif : cvcCand.all (fun u => (!licensedQ u) == (u.getD 1 0 == 3)) = true := by
  decide +kernel
/-- **الممتنعُ في cvvc ⟺ الإقفالُ ألف.** -/
theorem cvvc_forbidden_iff_alif : cvvcCand.all (fun u => (!licensedQ u) == (u.getD 2 0 == 3)) = true := by
  decide +kernel

/-! ### cv وcvv بالحساب (84 + 84 وحدة) -/

theorem cv_action : cvL.all (fun u => actQ u == mkQ (onset u) (tgtQ u)) = true := by decide +kernel
theorem cvv_action : cvvLicensed.all (fun u => actQ u == mkQ (onset u) (tgtQ u)) = true := by decide +kernel
theorem cv_sig_ok : cvL.all (fun u => onsets.contains (onset u) && tgtQ u != deadCls) = true := by
  decide +kernel
theorem cvv_sig_ok : cvvLicensed.all (fun u => onsets.contains (onset u) && tgtQ u != deadCls) = true := by
  decide +kernel
theorem cv_reps : (repsBy cvL).length = 84 ∧ ((repsBy cvL).map sig).Nodup ∧
    (repsBy cvL).all (fun r => cvL.contains r) = true ∧
    cvL.all (fun u => (repsBy cvL).any fun r => sig r == sig u) = true := by decide +kernel
theorem cvv_reps : (repsBy cvvLicensed).length = 28 ∧ ((repsBy cvvLicensed).map sig).Nodup ∧
    (repsBy cvvLicensed).all (fun r => cvvLicensed.contains r) = true ∧
    cvvLicensed.all (fun u => (repsBy cvvLicensed).any fun r => sig r == sig u) = true := by decide +kernel

/-- الحدُّ الأدنى المكتمل لـ cv: 84 (وهو `cv_actions_distinct` في صورة التوقيع). -/
theorem cv_classes_84 :
    ∃ R : List (List Nat), R.length = 84 ∧ (R.map actQ).Nodup ∧ (∀ r ∈ R, r ∈ cvL) ∧ ∀ u ∈ cvL, ∃ r ∈ R, actQ r = actQ u :=
  classes_count cvL 84 cv_action cv_sig_ok cv_reps
/-- الحدُّ الأدنى المكتمل لـ cvv: 28. -/
theorem cvv_classes_28 :
    ∃ R : List (List Nat), R.length = 28 ∧ (R.map actQ).Nodup ∧ (∀ r ∈ R, r ∈ cvvLicensed) ∧ ∀ u ∈ cvvLicensed, ∃ r ∈ R, actQ r = actQ u :=
  classes_count cvvLicensed 28 cvv_action cvv_sig_ok cvv_reps

/-! ### cvc وcvvc بالوراثة -/

theorem mem_cvcCand (u : List Nat) :
    u ∈ cvcCand ↔ ∃ a ∈ cvV, ∃ b ∈ sakin, b ≠ AwzanTabaqat.maddOf (a % 4) ∧ u = [a, b] := by
  unfold cvcCand
  simp only [List.mem_flatMap, List.mem_map, List.mem_filter, bne_iff_ne, ne_eq]
  constructor
  · rintro ⟨a, ha, b, ⟨hb, hm⟩, rfl⟩; exact ⟨a, ha, b, hb, hm, rfl⟩
  · rintro ⟨a, ha, b, hb, hm, rfl⟩; exact ⟨a, ha, b, ⟨hb, hm⟩, rfl⟩

theorem mem_cvvcCand (u : List Nat) : u ∈ cvvcCand ↔ ∃ v ∈ cvvLicensed, ∃ b ∈ sakin, u = v ++ [b] := by
  unfold cvvcCand
  simp only [List.mem_flatMap, List.mem_map]
  constructor
  · rintro ⟨v, hv, b, hb, rfl⟩; exact ⟨v, hv, b, hb, rfl⟩
  · rintro ⟨v, hv, b, hb, rfl⟩; exact ⟨v, hv, b, hb, rfl⟩

theorem cv_action' (a : Nat) (ha : a ∈ cvV) : actQ [a] = mkQ (onset [a]) (tgtQ [a]) := by
  have h := (List.all_eq_true.mp cv_action) [a] (List.mem_map.mpr ⟨a, ha, rfl⟩)
  simpa using h

/-- **فعلُ كلّ مرشَّحٍ في cvc صورةُ ‎mkQ‎** — موروثٌ من cv، بلا فحصٍ لكلّ وحدة. -/
theorem cvc_action (u : List Nat) (hu : u ∈ cvcCand) : actQ u = mkQ (onset u) (tgtQ u) := by
  obtain ⟨a, ha, b, _, _, rfl⟩ := (mem_cvcCand u).mp hu
  exact action_extend [a] [b] (List.cons_ne_nil _ _) (cv_action' a ha)

theorem cvv_nonempty : cvvLicensed.all (fun u => !u.isEmpty) = true := by decide +kernel

/-- **وفعلُ كلّ مرشَّحٍ في cvvc صورةُ ‎mkQ‎** — موروثٌ من cvv. -/
theorem cvvc_action (u : List Nat) (hu : u ∈ cvvcCand) : actQ u = mkQ (onset u) (tgtQ u) := by
  obtain ⟨v, hv, b, _, rfl⟩ := (mem_cvvcCand u).mp hu
  have hne : v ≠ [] := by
    have := (List.all_eq_true.mp cvv_nonempty) v hv
    cases v with
    | nil => simp at this
    | cons x xs => exact List.cons_ne_nil _ _
  have hA : actQ v = mkQ (onset v) (tgtQ v) := by
    simpa using (List.all_eq_true.mp cvv_action) v hv
  exact action_extend v [b] hne hA

/-! ### النهاية: الحركةُ ليف -/

/-- صنفُ ما بعد «بَ» وما بعد «بَا»: منهما يُقرأ صنفُ الإقفال. -/
def afterV : Nat := qT (cls 0) 4
def afterMadd : Nat := qT afterV 3
def codaC (b : Nat) : Nat := qT afterV b
def codaV (b : Nat) : Nat := qT afterMadd b

/-- صنفُ ما بعد الخانة المتحرّكة دالّةٌ في حركتها وحدها. -/
theorem after_cv_vowel_only : cvV.all (fun a => qT (cls 0) a == qT (cls 0) (4 + a % 4)) = true := by
  decide +kernel
/-- وبعد الحركة يُقرأ الساكنُ (غيرُ مدّها وغيرُ الألف) إلى صنف إقفاله نفسه أيًّا كانت الحركة. -/
theorem coda_vowel_free : (List.range 3).all (fun v => codas.all fun b =>
    b == AwzanTabaqat.maddOf v || qT (qT (cls 0) (4 + v)) b == codaC b) = true := by
  decide +kernel
/-- وبعد مدّ أيّ حركةٍ يُقرأ الساكنُ إلى صنفه بعد «بَا». -/
theorem after_cvv : cvvLicensed.all (fun u => tgtQ u == afterMadd) = true := by decide +kernel

theorem onset_cvV : cvV.all (fun a => onsets.contains (a / 4)) = true := by decide +kernel
theorem fatha_cvV : onsets.all (fun c => cvV.contains (4 * c)) = true := by decide +kernel
theorem codaC_live : codas.all (fun b => codaC b != deadCls) = true := by decide +kernel
theorem codaV_live : codas.all (fun b => codaV b != deadCls) = true := by decide +kernel

theorem mem_codas (b : Nat) : b ∈ codas ↔ b ∈ sakin ∧ b ≠ 3 := by
  unfold codas; simp [List.mem_filter]

theorem cvc_lic_shape (u : List Nat) (hu : u ∈ cvcLic) :
    ∃ a ∈ cvV, ∃ b ∈ codas, b ≠ AwzanTabaqat.maddOf (a % 4) ∧ u = [a, b] := by
  have hc : u ∈ cvcCand := (List.mem_filter.mp hu).1
  have hl : licensedQ u = true := (List.mem_filter.mp hu).2
  obtain ⟨a, ha, b, hb, hm, rfl⟩ := (mem_cvcCand u).mp hc
  have hf := (List.all_eq_true.mp cvc_forbidden_iff_alif) [a, b] hc
  rw [hl] at hf
  have hb3 : b ≠ 3 := by intro e; subst e; simp at hf
  exact ⟨a, ha, b, (mem_codas b).mpr ⟨hb, hb3⟩, hm, rfl⟩

/-- **نهايةُ cvc المرخَّص صنفُ إقفاله**، لا أثرَ فيها للحركة ولا للبداية. -/
theorem cvc_tgt (u : List Nat) (hu : u ∈ cvcLic) : tgtQ u = codaC (u.getD 1 0) := by
  obtain ⟨a, ha, b, hb, hm, rfl⟩ := cvc_lic_shape u hu
  have h1 : qT (cls 0) a = qT (cls 0) (4 + a % 4) := by
    simpa using (List.all_eq_true.mp after_cv_vowel_only) a ha
  have hv : a % 4 < 3 := by
    unfold cvV at ha; have := (List.mem_filter.mp ha).2; simp at this; exact this.1
  have h2 := (List.all_eq_true.mp ((List.all_eq_true.mp coda_vowel_free) (a % 4)
    (List.mem_range.mpr hv))) b hb
  simp only [Bool.or_eq_true, beq_iff_eq] at h2
  show qT (qT (cls 0) a) b = codaC b
  rw [h1]
  rcases h2 with h2 | h2
  · exact absurd h2 hm
  · exact h2

theorem cvvc_lic_shape (u : List Nat) (hu : u ∈ cvvcLic) :
    ∃ v ∈ cvvLicensed, ∃ b ∈ codas, u = v ++ [b] := by
  have hc : u ∈ cvvcCand := (List.mem_filter.mp hu).1
  have hl : licensedQ u = true := (List.mem_filter.mp hu).2
  obtain ⟨v, hv, b, hb, rfl⟩ := (mem_cvvcCand u).mp hc
  have hf := (List.all_eq_true.mp cvvc_forbidden_iff_alif) (v ++ [b]) hc
  rw [hl] at hf
  have hlen : v.length = 2 := by
    have : cvvLicensed.all (fun u => u.length == 2) = true := by decide +kernel
    simpa using (List.all_eq_true.mp this) v hv
  have hg : (v ++ [b]).getD 2 0 = b := by
    rw [List.getD_eq_getElem?_getD, List.getElem?_append_right (by omega), hlen]; simp
  rw [hg] at hf
  have hb3 : b ≠ 3 := by intro e; subst e; simp at hf
  exact ⟨v, hv, b, (mem_codas b).mpr ⟨hb, hb3⟩, rfl⟩

/-- **نهايةُ cvvc المرخَّص صنفُ حامل إقفاله**. -/
theorem cvvc_tgt (v : List Nat) (hv : v ∈ cvvLicensed) (b : Nat) : tgtQ (v ++ [b]) = codaV b := by
  have h := (List.all_eq_true.mp after_cvv) v hv
  simp only [beq_iff_eq] at h
  show qrun (cls 0) (v ++ [b]) = qT afterMadd b
  rw [qrun_append]
  show qT (tgtQ v) b = qT afterMadd b
  rw [h]

/-! ### الممثّلون والأصنافُ بالضبط -/

/-- ممثّلُ كلّ صنف إقفالٍ في cvc: أوّلُ ساكنٍ منه. -/
def codaReps : List Nat :=
  codas.foldl (fun acc b => if acc.any (fun b' => codaC b' == codaC b) then acc else acc ++ [b]) []

theorem codaReps_facts : codaReps.length = 20 ∧ (codaReps.map codaC).Nodup ∧
    codaReps.all (fun b => codas.contains b) = true ∧
    codas.all (fun b => codaReps.any fun b' => codaC b' == codaC b) = true := by decide +kernel

theorem codaV_inj : (codas.map codaV).Nodup := by decide +kernel

/-- **أصنافُ الإقفال بعد الحركة 20، وبعد المدّ 28.** -/
theorem coda_classes : (codas.map codaC).eraseDups.length = 20 ∧ (codas.map codaV).eraseDups.length = 28 := by
  decide +kernel

def cvcReps : List (List Nat) := onsets.flatMap fun c => codaReps.map fun b => [4 * c, b]
def cvvcReps : List (List Nat) := onsets.flatMap fun c => codas.map fun b => [4 * c, 3, b]

theorem cvcReps_len : cvcReps.length = 560 := by decide +kernel
theorem cvvcReps_len : cvvcReps.length = 784 := by decide +kernel
theorem cvcReps_lic : cvcReps.all licensedQ = true := by decide +kernel
theorem cvvcReps_lic : cvvcReps.all licensedQ = true := by decide +kernel
theorem fatha_cvv : onsets.all (fun c => cvvLicensed.contains [4 * c, 3]) = true := by decide +kernel

theorem sig_cvcRep (c b : Nat) (hc : c ∈ onsets) (hb : b ∈ codas) : sig [4 * c, b] = (c, codaC b) := by
  have ha : 4 * c ∈ cvV := by simpa using (List.all_eq_true.mp fatha_cvV) c hc
  have h1 : qT (cls 0) (4 * c) = qT (cls 0) (4 + 4 * c % 4) := by
    simpa using (List.all_eq_true.mp after_cv_vowel_only) (4 * c) ha
  have h0 : 4 * c % 4 = 0 := by omega
  rw [h0] at h1
  simp only [sig, onset, tgtQ, qrun, List.headD]
  refine Prod.ext (by simp <;> omega) ?_
  show qT (qT (cls 0) (4 * c)) b = codaC b
  rw [h1]; rfl

theorem cvc_classes_560 : ∃ R : List (List Nat), R.length = 560 ∧ (R.map actQ).Nodup ∧
    (∀ r ∈ R, r ∈ cvcLic) ∧ ∀ u ∈ cvcLic, ∃ r ∈ R, actQ r = actQ u := by
  obtain ⟨_, hnd, hsub, hcov⟩ := codaReps_facts
  have mem_R : ∀ r ∈ cvcReps, ∃ c ∈ onsets, ∃ b ∈ codaReps, r = [4 * c, b] := by
    intro r hr
    unfold cvcReps at hr
    simp only [List.mem_flatMap, List.mem_map] at hr
    obtain ⟨c, hc, b, hb, rfl⟩ := hr
    exact ⟨c, hc, b, hb, rfl⟩
  have rep_codas : ∀ b ∈ codaReps, b ∈ codas := fun b hb => by
    simpa using (List.all_eq_true.mp hsub) b hb
  have R_lic : ∀ r ∈ cvcReps, r ∈ cvcLic := by
    intro r hr
    have hl : licensedQ r = true := (List.all_eq_true.mp cvcReps_lic) r hr
    obtain ⟨c, hc, b, hb, rfl⟩ := mem_R r hr
    have hb' := (mem_codas b).mp (rep_codas b hb)
    have ha : 4 * c ∈ cvV := by simpa using (List.all_eq_true.mp fatha_cvV) c hc
    refine List.mem_filter.mpr ⟨(mem_cvcCand _).mpr ⟨4 * c, ha, b, hb'.1, ?_, rfl⟩, hl⟩
    have h0 : 4 * c % 4 = 0 := by omega
    rw [h0]; exact hb'.2
  have act_R : ∀ r ∈ cvcReps, actQ r = mkQ (onset r) (tgtQ r) := fun r hr =>
    cvc_action r (List.mem_filter.mp (R_lic r hr)).1
  -- الفعلُ يحدّد التوقيع على الممثّلين
  have sig_ok : ∀ u ∈ cvcLic, onset u ∈ onsets ∧ tgtQ u ≠ deadCls := by
    intro u hu
    obtain ⟨a, ha, b, hb, _, rfl⟩ := cvc_lic_shape u hu
    refine ⟨by simpa [onset] using (List.all_eq_true.mp onset_cvV) a ha, ?_⟩
    rw [cvc_tgt _ hu]
    simpa using (List.all_eq_true.mp codaC_live) b hb
  have iff_sig : ∀ u ∈ cvcLic, ∀ v ∈ cvcLic, actQ u = actQ v ↔ sig u = sig v := by
    intro u hu v hv
    have aU := cvc_action u (List.mem_filter.mp hu).1
    have aV := cvc_action v (List.mem_filter.mp hv).1
    constructor
    · intro h; rw [aU, aV] at h
      obtain ⟨h1, h2⟩ := mkQ_inj _ _ _ _ (sig_ok u hu).1 (sig_ok v hv).1 (sig_ok u hu).2 h
      simp [sig, h1, h2]
    · intro h; simp only [sig, Prod.mk.injEq] at h; rw [aU, aV, h.1, h.2]
  refine ⟨cvcReps, cvcReps_len, ?_, R_lic, ?_⟩
  · -- التواقيعُ (c، صنفُ الإقفال) مختلفةٌ مثنى مثنى
    unfold List.Nodup
    rw [List.pairwise_map]
    have hP : cvcReps.Pairwise (fun r s => sig r ≠ sig s) := by
      unfold cvcReps
      rw [List.pairwise_flatMap]
      constructor
      · intro c hc
        rw [List.pairwise_map]
        have := hnd; unfold List.Nodup at this; rw [List.pairwise_map] at this
        refine List.Pairwise.imp_of_mem ?_ this
        intro b b' hb hb' hne e
        rw [sig_cvcRep c b hc (rep_codas b hb), sig_cvcRep c b' hc (rep_codas b' hb')] at e
        exact hne (Prod.mk.inj e).2
      · have hon : onsets.Nodup := by decide
        refine List.Pairwise.imp_of_mem ?_ hon
        intro c c' hc hc' hne r hr s hs e
        simp only [List.mem_map] at hr hs
        obtain ⟨b, hb, rfl⟩ := hr
        obtain ⟨b', hb', rfl⟩ := hs
        rw [sig_cvcRep c b hc (rep_codas b hb), sig_cvcRep c' b' hc' (rep_codas b' hb')] at e
        exact hne (Prod.mk.inj e).1
    refine List.Pairwise.imp_of_mem ?_ hP
    intro r s hr hs hne e
    exact hne ((iff_sig r (R_lic r hr) s (R_lic s hs)).mp e)
  · intro u hu
    obtain ⟨a, ha, b, hb, _, rfl⟩ := cvc_lic_shape u hu
    obtain ⟨b', hb', e⟩ := List.any_eq_true.mp ((List.all_eq_true.mp hcov) b hb)
    have c_on : a / 4 ∈ onsets := by simpa using (List.all_eq_true.mp onset_cvV) a ha
    refine ⟨[4 * (a / 4), b'], ?_, ?_⟩
    · unfold cvcReps; simp only [List.mem_flatMap, List.mem_map]
      exact ⟨a / 4, c_on, b', hb', rfl⟩
    · have hr := R_lic [4 * (a / 4), b'] (by
        unfold cvcReps; simp only [List.mem_flatMap, List.mem_map]; exact ⟨a / 4, c_on, b', hb', rfl⟩)
      refine (iff_sig _ hr _ hu).mpr ?_
      rw [sig_cvcRep _ _ c_on (rep_codas b' hb')]
      simp only [beq_iff_eq] at e
      simp only [sig, onset, List.headD]
      rw [cvc_tgt _ hu]
      simp [e]

theorem sig_cvvcRep (c b : Nat) (hc : c ∈ onsets) : sig [4 * c, 3, b] = (c, codaV b) := by
  have hv : [4 * c, 3] ∈ cvvLicensed := by simpa using (List.all_eq_true.mp fatha_cvv) c hc
  have e := cvvc_tgt [4 * c, 3] hv b
  simp only [List.cons_append, List.nil_append] at e
  simp only [sig, onset, List.headD]
  rw [e]; simp <;> omega

theorem cvvc_classes_784 : ∃ R : List (List Nat), R.length = 784 ∧ (R.map actQ).Nodup ∧
    (∀ r ∈ R, r ∈ cvvcLic) ∧ ∀ u ∈ cvvcLic, ∃ r ∈ R, actQ r = actQ u := by
  have mem_R : ∀ r ∈ cvvcReps, ∃ c ∈ onsets, ∃ b ∈ codas, r = [4 * c, 3, b] := by
    intro r hr
    unfold cvvcReps at hr
    simp only [List.mem_flatMap, List.mem_map] at hr
    obtain ⟨c, hc, b, hb, rfl⟩ := hr
    exact ⟨c, hc, b, hb, rfl⟩
  have R_lic : ∀ r ∈ cvvcReps, r ∈ cvvcLic := by
    intro r hr
    have hl : licensedQ r = true := (List.all_eq_true.mp cvvcReps_lic) r hr
    obtain ⟨c, hc, b, hb, rfl⟩ := mem_R r hr
    have hv : [4 * c, 3] ∈ cvvLicensed := by simpa using (List.all_eq_true.mp fatha_cvv) c hc
    exact List.mem_filter.mpr ⟨(mem_cvvcCand _).mpr ⟨[4 * c, 3], hv, b, ((mem_codas b).mp hb).1, rfl⟩, hl⟩
  have sig_ok : ∀ u ∈ cvvcLic, onset u ∈ onsets ∧ tgtQ u ≠ deadCls := by
    intro u hu
    obtain ⟨v, hv, b, hb, rfl⟩ := cvvc_lic_shape u hu
    have h1 := (List.all_eq_true.mp cvv_sig_ok) v hv
    simp only [Bool.and_eq_true] at h1
    have hne : v ≠ [] := by
      intro e; subst e; simp [onset, onsets] at h1
    have ho : onset (v ++ [b]) = onset v := by
      cases v with
      | nil => exact absurd rfl hne
      | cons x xs => rfl
    refine ⟨by rw [ho]; simpa using h1.1, ?_⟩
    rw [cvvc_tgt v hv b]
    simpa using (List.all_eq_true.mp codaV_live) b hb
  have iff_sig : ∀ u ∈ cvvcLic, ∀ v ∈ cvvcLic, actQ u = actQ v ↔ sig u = sig v := by
    intro u hu v hv
    have aU := cvvc_action u (List.mem_filter.mp hu).1
    have aV := cvvc_action v (List.mem_filter.mp hv).1
    constructor
    · intro h; rw [aU, aV] at h
      obtain ⟨h1, h2⟩ := mkQ_inj _ _ _ _ (sig_ok u hu).1 (sig_ok v hv).1 (sig_ok u hu).2 h
      simp [sig, h1, h2]
    · intro h; simp only [sig, Prod.mk.injEq] at h; rw [aU, aV, h.1, h.2]
  refine ⟨cvvcReps, cvvcReps_len, ?_, R_lic, ?_⟩
  · unfold List.Nodup
    rw [List.pairwise_map]
    have hP : cvvcReps.Pairwise (fun r s => sig r ≠ sig s) := by
      unfold cvvcReps
      rw [List.pairwise_flatMap]
      constructor
      · intro c hc
        rw [List.pairwise_map]
        have := codaV_inj; unfold List.Nodup at this; rw [List.pairwise_map] at this
        refine List.Pairwise.imp_of_mem ?_ this
        intro b b' _ _ hne e
        rw [sig_cvvcRep c b hc, sig_cvvcRep c b' hc] at e
        exact hne (Prod.mk.inj e).2
      · have hon : onsets.Nodup := by decide
        refine List.Pairwise.imp_of_mem ?_ hon
        intro c c' hc hc' hne r hr s hs e
        simp only [List.mem_map] at hr hs
        obtain ⟨b, _, rfl⟩ := hr
        obtain ⟨b', _, rfl⟩ := hs
        rw [sig_cvvcRep c b hc, sig_cvvcRep c' b' hc'] at e
        exact hne (Prod.mk.inj e).1
    refine List.Pairwise.imp_of_mem ?_ hP
    intro r s hr hs hne e
    exact hne ((iff_sig r (R_lic r hr) s (R_lic s hs)).mp e)
  · intro u hu
    obtain ⟨v, hv, b, hb, rfl⟩ := cvvc_lic_shape u hu
    have h1 := (List.all_eq_true.mp cvv_sig_ok) v hv
    simp only [Bool.and_eq_true] at h1
    have c_on : onset v ∈ onsets := by simpa using h1.1
    have hne : v ≠ [] := by
      intro e; subst e; simp [onset, onsets] at h1
    have ho : onset (v ++ [b]) = onset v := by
      cases v with
      | nil => exact absurd rfl hne
      | cons x xs => rfl
    have hr : [4 * onset v, 3, b] ∈ cvvcReps := by
      unfold cvvcReps; simp only [List.mem_flatMap, List.mem_map]
      exact ⟨onset v, c_on, b, hb, rfl⟩
    refine ⟨[4 * onset v, 3, b], hr, (iff_sig _ (R_lic _ hr) _ hu).mpr ?_⟩
    rw [sig_cvvcRep _ _ c_on]
    simp only [sig]
    rw [ho, cvvc_tgt v hv b]

/-! ## مصفوفةُ الالتقاء -/

/-- بعد المقطع المفتوح (cv، cvv) تُقبل كلُّ بداية. -/
theorem junction_open : (cvL ++ cvvLicensed).all (fun u => onsets.all fun c => domQ c (tgtQ u)) = true := by
  decide +kernel

/-- **بعد cvc يمتنع 28 زوجًا (حاملُ الإقفال، حاملُ البداية) بأعيانها** — بترتيب NABT:
ب‌م، ت‌د، ت‌ط، ث‌ذ، ث‌ظ، ج‌ش، ح‌ع، خ‌غ، د‌ت، د‌ط، ذ‌ث، ذ‌ظ، ز‌س، ز‌ص، س‌ز، س‌ص، ش‌ج، ص‌ز، ص‌س، ط‌ت، ط‌د،
ظ‌ث، ظ‌ذ، ع‌ح، غ‌خ، م‌ب، ه‌ء، ء‌ه. -/
theorem junction_cvc : (codas.flatMap fun b =>
    (onsets.filter fun c => !domQ c (codaC b)).map fun c => (b / 4, c)) =
    [(1, 23), (2, 7), (2, 15), (3, 8), (3, 16), (4, 12), (5, 17), (6, 18), (7, 2), (7, 15), (8, 3),
     (8, 16), (10, 11), (10, 13), (11, 10), (11, 13), (12, 4), (13, 10), (13, 11), (15, 2), (15, 7),
     (16, 3), (16, 8), (17, 5), (18, 6), (23, 1), (25, 28), (28, 25)] := by
  decide +kernel

/-- وهي بعينها **تعارضُ المخرج** في القانون: مجموعةٌ واحدة، حرفان مختلفان، ليس أحدُهما علّة. -/
theorem junction_cvc_conflict : codas.all (fun b => onsets.all fun c =>
    (!domQ c (codaC b)) == conflict (toSlgeCarrier.getD (b / 4) 0) (toSlgeCarrier.getD c 0)) = true := by
  decide +kernel

/-- **بعد cvvc لا تُقبل إلّا بدايةٌ بحامل الإقفال نفسه** (الإدغام). -/
theorem junction_cvvc : codas.all (fun b => onsets.all fun c => domQ c (codaV b) == (b / 4 == c)) = true := by
  decide +kernel

/-! ## التوفيقُ بين مقطعين من الطبقات الأربع -/

def syll : List (List Nat) := cvL ++ cvvLicensed ++ cvcLic ++ cvvcLic

theorem syll_form (u : List Nat) (hu : u ∈ syll) :
    actQ u = mkQ (onset u) (tgtQ u) ∧ onset u ∈ onsets ∧ tgtQ u ≠ deadCls := by
  unfold syll at hu
  simp only [List.mem_append] at hu
  rcases hu with ((hu | hu) | hu) | hu
  · have h1 := (List.all_eq_true.mp cv_action) u hu
    have h2 := (List.all_eq_true.mp cv_sig_ok) u hu
    simp only [Bool.and_eq_true, beq_iff_eq] at h1 h2
    exact ⟨h1, by simpa using h2.1, by simpa using h2.2⟩
  · have h1 := (List.all_eq_true.mp cvv_action) u hu
    have h2 := (List.all_eq_true.mp cvv_sig_ok) u hu
    simp only [Bool.and_eq_true, beq_iff_eq] at h1 h2
    exact ⟨h1, by simpa using h2.1, by simpa using h2.2⟩
  · obtain ⟨a, ha, b, hb, _, rfl⟩ := cvc_lic_shape u hu
    refine ⟨cvc_action _ (List.mem_filter.mp hu).1, by simpa [onset] using (List.all_eq_true.mp onset_cvV) a ha, ?_⟩
    rw [cvc_tgt _ hu]; simpa using (List.all_eq_true.mp codaC_live) b hb
  · obtain ⟨v, hv, b, hb, rfl⟩ := cvvc_lic_shape u hu
    have h1 := (List.all_eq_true.mp cvv_sig_ok) v hv
    simp only [Bool.and_eq_true] at h1
    have hne : v ≠ [] := by intro e; subst e; simp [onset, onsets] at h1
    have ho : onset (v ++ [b]) = onset v := by
      cases v with
      | nil => exact absurd rfl hne
      | cons x xs => rfl
    refine ⟨cvvc_action _ (List.mem_filter.mp hu).1, by rw [ho]; simpa using h1.1, ?_⟩
    rw [cvvc_tgt v hv b]; simpa using (List.all_eq_true.mp codaV_live) b hb

/-- **التوفيقُ الجبريّ في 2c**: تركيبُ أيّ مقطعين من الطبقات الأربع مرخَّصٌ ⟺ تُقبل بدايةُ الثاني بعد نهاية
الأول — خانةٌ واحدةٌ في مصفوفة الالتقاء، لا سياقَ يُعدّ ولا مودَعَ يُقرأ. -/
theorem tawfiq_2c (u w : List Nat) (hu : u ∈ syll) (hw : w ∈ syll) :
    licensedQ (u ++ w) = domQ (onset w) (tgtQ u) := by
  obtain ⟨aU, oU, _⟩ := syll_form u hu
  obtain ⟨aW, _, tW⟩ := syll_form w hw
  exact licensed_pair u w _ _ _ _ oU (qrun_lt _ cls0_lt u) tW aU aW

end AwzanMaqati2c

#print axioms AwzanMaqati2c.mk_extend
#print axioms AwzanMaqati2c.action_extend
#print axioms AwzanMaqati2c.cvc_candidates_2352
#print axioms AwzanMaqati2c.cvc_licensed_2296
#print axioms AwzanMaqati2c.cvc_forbidden_iff_alif
#print axioms AwzanMaqati2c.cvvc_candidates_2436
#print axioms AwzanMaqati2c.cvvc_licensed_2352
#print axioms AwzanMaqati2c.cvvc_forbidden_iff_alif
#print axioms AwzanMaqati2c.cvc_action
#print axioms AwzanMaqati2c.cvvc_action
#print axioms AwzanMaqati2c.cv_classes_84
#print axioms AwzanMaqati2c.cvv_classes_28
#print axioms AwzanMaqati2c.cvc_tgt
#print axioms AwzanMaqati2c.cvvc_tgt
#print axioms AwzanMaqati2c.coda_classes
#print axioms AwzanMaqati2c.cvc_classes_560
#print axioms AwzanMaqati2c.cvvc_classes_784
#print axioms AwzanMaqati2c.junction_open
#print axioms AwzanMaqati2c.junction_cvc
#print axioms AwzanMaqati2c.junction_cvc_conflict
#print axioms AwzanMaqati2c.junction_cvvc
#print axioms AwzanMaqati2c.tawfiq_2c
