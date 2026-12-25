import Awzan.AwzanTabaqat
import Awzan.AwzanQT

/-!
# طبقةُ 2c: cvc وcvvc — الترخيصُ، والحدُّ الأدنى المكتمل، والتوفيقُ الجبريّ

القانونُ هو المنسوخُ في `AwzanQanun`، وأصنافُه أصنافُ أصغر آلة (54). الطبقتان:

* **cvc** = خانةٌ متحرّكةٌ مرخَّصة (84) + خانةٌ ساكنةٌ ليست مدَّ حركتها (28): ‎2352‎ مرشَّحًا.
* **cvvc** = وحدةُ cvv مرخَّصة (84) + خانةٌ ساكنة (29): ‎2436‎ مرشَّحًا.

## ما يُبرهَن

١. **التوفيقُ جبريّ** (`actQ_append`): فعلُ التركيب `u ++ w` تركيبُ فعليهما؛ فحكمُ أيّ تركيبٍ يُحسب من
   فعلي جزأيه وحدهما، بلا سياقٍ يُعدّ. والجدولُ المرصوص الذي يُحسب به هو القانون (`qT_ok`، `actQ_eq_actV`).
٢. **صورةُ فعل المقطع**: لكلّ مقطعٍ من الطبقات الأربع (cv، cvv، cvc، cvvc) فعلُه `mkQ c t`: يُقبل حيث تُقبل
   بدايتُه (حاملُها `c`) وينتهي إلى صنفٍ واحدٍ `t` أيًّا كان ما قبله.
٣. **قانونُ الضرب** (`mkQ_compose`، `tawfiq`): ‎mkQ c₁ t₁ ثمّ mkQ c₂ t₂ = mkQ c₁ t₂‎ إن قُبلت بدايةُ الثاني بعد
   نهاية الأول، وإلّا الموت. فحكمُ تركيب مقطعين خانةٌ في مصفوفة الالتقاء (`licensed_pair`).
٤. **الحدُّ الأدنى المكتمل** (`*_classes`): عددُ الأفعال المختلفة = عددُ التواقيع (حاملُ البداية، صنفُ النهاية):
   cv ‏84، cvv ‏28، **cvc ‏560 = 28 × 20**، **cvvc ‏784 = 28 × 28**. والحركةُ ليفٌ في الأربع.
٥. **مصفوفةُ الالتقاء**: بعد المقطع المفتوح تُقبل كلُّ بداية (`junction_open`)؛ وبعد cvc يمتنع 28 زوجًا بأعيانها،
   هي تعارضُ المخرج في القانون نفسه (`junction_cvc`، `junction_cvc_conflict`)؛ وبعد cvvc لا تُقبل إلّا بدايةٌ
   بحامل الإقفال نفسه، أي الإدغام (`junction_cvvc`).

لا شيءَ هنا عن صحّة القانون للعربيّة: كلُّه نسبيٌّ إلى هذا القانون بعينه، في الوصل، داخل الكلمة.
-/

set_option autoImplicit false
set_option maxRecDepth 200000
set_option maxHeartbeats 400000000

namespace AwzanTawfiq

open AwzanQanun AwzanQanun.Data AwzanQaida AwzanTabaqat

theorem deadCls_lt : deadCls < 54 := by decide
theorem cls0_lt : cls 0 < 54 := by decide

/-! ## الجدولُ المرصوص وشاهدُه على القانون -/

/-- انتقالُ الأصناف: صنفُ ما بعد الخانة `a` من ممثّل الصنف `k`. -/
def qT (k a : Nat) : Nat :=
  if k < 54 ∧ a < 116 then (AwzanQT.rows.getD k 0 >>> (6 * a)) % 64 else deadCls

/-- **الجدولُ المرصوص هو القانون**: لكلّ صنفٍ ولكلّ خانة. -/
theorem qT_ok : ∀ k : Fin 54, ∀ a : Fin 116, qT k.val a.val = cls (step (rep k.val) a.val) := by
  decide +kernel

theorem qT_lt (k a : Nat) : qT k a < 54 := by
  by_cases h : k < 54 ∧ a < 116
  · have e : qT k a = cls (step (rep k) a) := qT_ok ⟨k, h.1⟩ ⟨a, h.2⟩
    rw [e]; exact qstep_lt ⟨k, h.1⟩ ⟨a, h.2⟩
  · unfold qT; rw [if_neg h]; exact deadCls_lt

def qrun (k : Nat) : List Nat → Nat
  | [] => k
  | a :: as => qrun (qT k a) as

theorem qrun_append (k : Nat) (u w : List Nat) : qrun k (u ++ w) = qrun (qrun k u) w := by
  induction u generalizing k with
  | nil => rfl
  | cons a u ih => exact ih _

theorem qrun_lt (k : Nat) (hk : k < 54) (u : List Nat) : qrun k u < 54 := by
  induction u generalizing k with
  | nil => exact hk
  | cons a u ih => exact ih _ (qT_lt k a)

theorem run_classN (q : Nat) (hq : q ∈ reach) (u : List Nat) (hu : ∀ a ∈ u, a < 116) :
    cls (runN q u) = cls (runN (rep (cls q)) u) := by
  induction u generalizing q with
  | nil =>
    show cls q = cls (rep (cls q))
    exact ((rep_ok ⟨cls q, cls_lt q hq⟩).2).symm
  | cons a u ih =>
    have ha : a < 116 := hu a (List.mem_cons.mpr (Or.inl rfl))
    have hu' : ∀ b ∈ u, b < 116 := fun b hb => hu b (List.mem_cons.mpr (Or.inr hb))
    have hr : rep (cls q) ∈ reach := (rep_ok ⟨cls q, cls_lt q hq⟩).1
    have h1 : step q a ∈ reach := reach_closed q hq ⟨a, ha⟩
    have h2 : step (rep (cls q)) a ∈ reach := reach_closed _ hr ⟨a, ha⟩
    have h3 : cls (step q a) = cls (step (rep (cls q)) a) := congr_step q hq ⟨a, ha⟩
    show cls (runN (step q a) u) = cls (runN (step (rep (cls q)) a) u)
    rw [ih _ h1 hu', ih _ h2 hu', h3]

/-- التشغيلُ على الأصناف = صنفُ التشغيل على القانون. -/
theorem qrun_eq (k : Nat) (hk : k < 54) (u : List Nat) (hu : ∀ a ∈ u, a < 116) :
    qrun k u = cls (runN (rep k) u) := by
  induction u generalizing k with
  | nil =>
    show k = cls (rep k)
    exact ((rep_ok ⟨k, hk⟩).2).symm
  | cons a u ih =>
    have ha : a < 116 := hu a (List.mem_cons.mpr (Or.inl rfl))
    have hu' : ∀ b ∈ u, b < 116 := fun b hb => hu b (List.mem_cons.mpr (Or.inr hb))
    have hr : rep k ∈ reach := (rep_ok ⟨k, hk⟩).1
    have h1 : step (rep k) a ∈ reach := reach_closed _ hr ⟨a, ha⟩
    have e : qT k a = cls (step (rep k) a) := qT_ok ⟨k, hk⟩ ⟨a, ha⟩
    show qrun (qT k a) u = cls (runN (step (rep k) a) u)
    rw [ih _ (qT_lt k a) hu', run_classN _ h1 u hu', e]

/-- فعلُ الوحدة على الأصناف (بالجدول المرصوص). -/
def actQ (u : List Nat) : List Nat := (List.range 54).map fun k => qrun k u

/-- **هو فعلُها على القانون** (`actV` في `AwzanTabaqat`). -/
theorem actQ_eq_actV (u : List Nat) (hu : ∀ a ∈ u, a < 116) : actQ u = actV u := by
  unfold actQ actV
  apply List.map_congr_left
  intro k hk
  exact qrun_eq k (List.mem_range.mp hk) u hu

/-- **التوفيقُ جبريّ**: فعلُ التركيب تركيبُ الفعلين. -/
theorem actQ_append (u w : List Nat) :
    actQ (u ++ w) = (actQ u).map fun x => (actQ w).getD x deadCls := by
  unfold actQ
  rw [List.map_map]
  apply List.map_congr_left
  intro k hk
  have hlt := qrun_lt k (List.mem_range.mp hk) u
  simp [qrun_append, List.getD_eq_getElem?_getD, List.getElem?_range hlt]

def licensedQ (u : List Nat) : Bool := (List.range 54).any fun k => k != deadCls && qrun k u != deadCls

theorem licensedQ_eq (u : List Nat) (hu : ∀ a ∈ u, a < 116) : licensedQ u = licensedUnit u := by
  unfold licensedQ licensedUnit
  apply Bool.eq_iff_iff.mpr
  simp only [List.any_eq_true, List.mem_range]
  constructor
  · rintro ⟨k, hk, h⟩
    exact ⟨k, hk, by rw [← qrun_eq k hk u hu]; exact h⟩
  · rintro ⟨k, hk, h⟩
    exact ⟨k, hk, by rw [qrun_eq k hk u hu]; exact h⟩

/-! ## صورةُ فعل المقطع وقانونُ الضرب -/

/-- تُقبل البدايةُ بحاملٍ `c` (بالفتحة) بعد الصنف `k`. -/
def domQ (c k : Nat) : Bool := k != deadCls && qT k (4 * c) != deadCls

/-- فعلُ مقطعٍ حاملُ بدايته `c` ونهايتُه `t`. -/
def mkQ (c t : Nat) : List Nat := (List.range 54).map fun k => if domQ c k then t else deadCls

def onset (u : List Nat) : Nat := u.headD 0 / 4
def tgtQ (u : List Nat) : Nat := qrun (cls 0) u
def sig (u : List Nat) : Nat × Nat := (onset u, tgtQ u)
def onsets : List Nat := (List.range 29).filter fun c => c != 0

theorem mkQ_get (c t k : Nat) (hk : k < 54) :
    (mkQ c t).getD k deadCls = if domQ c k then t else deadCls := by
  simp [mkQ, List.getD_eq_getElem?_getD, List.getElem?_range hk]

/-- **قانونُ الضرب**: ‎mkQ c₁ t₁ ثمّ mkQ c₂ t₂‎. -/
theorem mkQ_compose (c1 t1 c2 t2 : Nat) (ht1 : t1 < 54) :
    (mkQ c1 t1).map (fun x => (mkQ c2 t2).getD x deadCls) =
      if domQ c2 t1 then mkQ c1 t2 else mkQ c1 deadCls := by
  have g1 : ((List.range 54).map fun k => if domQ c2 k then t2 else deadCls).getD t1 deadCls =
      if domQ c2 t1 then t2 else deadCls := mkQ_get c2 t2 t1 ht1
  have g0 : ((List.range 54).map fun k => if domQ c2 k then t2 else deadCls).getD deadCls deadCls =
      deadCls := by
    have e : (mkQ c2 t2).getD deadCls deadCls = if domQ c2 deadCls then t2 else deadCls :=
      mkQ_get c2 t2 deadCls deadCls_lt
    have hd : domQ c2 deadCls = false := by simp [domQ]
    rw [hd] at e; exact e
  unfold mkQ
  rw [List.map_map]
  split
  · next h =>
    apply List.map_congr_left
    intro k _
    show ((List.range 54).map fun k => if domQ c2 k then t2 else deadCls).getD
        (if domQ c1 k then t1 else deadCls) deadCls = if domQ c1 k then t2 else deadCls
    cases domQ c1 k with
    | true => show ((List.range 54).map fun k => if domQ c2 k then t2 else deadCls).getD t1 deadCls = t2
              rw [g1, h]; rfl
    | false => exact g0
  · next h =>
    apply List.map_congr_left
    intro k _
    show ((List.range 54).map fun k => if domQ c2 k then t2 else deadCls).getD
        (if domQ c1 k then t1 else deadCls) deadCls = if domQ c1 k then deadCls else deadCls
    cases domQ c1 k with
    | true => show ((List.range 54).map fun k => if domQ c2 k then t2 else deadCls).getD t1 deadCls = deadCls
              rw [g1]; simp [h]
    | false => exact g0

/-- **التوفيق**: فعلُ تركيب مقطعين من فعليهما. -/
theorem tawfiq (u w : List Nat) (c1 t1 c2 t2 : Nat) (ht1 : t1 < 54)
    (hu : actQ u = mkQ c1 t1) (hw : actQ w = mkQ c2 t2) :
    actQ (u ++ w) = if domQ c2 t1 then mkQ c1 t2 else mkQ c1 deadCls := by
  rw [actQ_append, hu, hw, mkQ_compose c1 t1 c2 t2 ht1]

theorem domQ_start : onsets.all (fun c => domQ c (cls 0)) = true := by decide +kernel

theorem licensedQ_of_mk (x : List Nat) (c t : Nat) (hc : c ∈ onsets) (h : actQ x = mkQ c t) :
    licensedQ x = (t != deadCls) := by
  have hq : ∀ k, k < 54 → qrun k x = if domQ c k then t else deadCls := by
    intro k hk
    have e := congrArg (fun l => l.getD k deadCls) h
    simp only [mkQ_get c t k hk] at e
    rw [← e]; unfold actQ
    simp [List.getD_eq_getElem?_getD, List.getElem?_range hk]
  have hs : domQ c (cls 0) = true := (List.all_eq_true.mp domQ_start) c hc
  unfold licensedQ
  apply Bool.eq_iff_iff.mpr
  simp only [List.any_eq_true, List.mem_range]
  constructor
  · rintro ⟨k, hk, hh⟩
    rw [hq k hk] at hh
    by_cases hd : domQ c k <;> simp_all
  · intro ht
    refine ⟨cls 0, cls0_lt, ?_⟩
    rw [hq _ cls0_lt, hs]
    have h0 : cls 0 ≠ deadCls := by decide
    simp_all

/-- **حكمُ تركيب مقطعين خانةٌ في مصفوفة الالتقاء**: يُرخَّص ⟺ تُقبل بدايةُ الثاني بعد نهاية الأول. -/
theorem licensed_pair (u w : List Nat) (c1 t1 c2 t2 : Nat) (hc1 : c1 ∈ onsets) (ht1 : t1 < 54)
    (ht2 : t2 ≠ deadCls) (hu : actQ u = mkQ c1 t1) (hw : actQ w = mkQ c2 t2) :
    licensedQ (u ++ w) = domQ c2 t1 := by
  have e := tawfiq u w c1 t1 c2 t2 ht1 hu hw
  by_cases hd : domQ c2 t1
  · rw [if_pos hd] at e; rw [licensedQ_of_mk _ c1 t2 hc1 e, hd]; simp [ht2]
  · rw [if_neg hd] at e; rw [licensedQ_of_mk _ c1 deadCls hc1 e]; simp [hd]

/-! ## التمييزُ: الفعلُ يحدّد التوقيع -/

theorem domQ_inj : onsets.all (fun c => onsets.all fun c' =>
    (((List.range 54).map (domQ c)) == ((List.range 54).map (domQ c'))) == (c == c')) = true := by
  decide +kernel

theorem mkQ_inj (c c' t t' : Nat) (hc : c ∈ onsets) (hc' : c' ∈ onsets) (ht : t ≠ deadCls)
    (h : mkQ c t = mkQ c' t') : c = c' ∧ t = t' := by
  have hs : domQ c (cls 0) = true := (List.all_eq_true.mp domQ_start) c hc
  have hs' : domQ c' (cls 0) = true := (List.all_eq_true.mp domQ_start) c' hc'
  have h0 := congrArg (fun l => l.getD (cls 0) deadCls) h
  simp only [mkQ_get c t _ cls0_lt, mkQ_get c' t' _ cls0_lt, hs, hs', if_true] at h0
  subst h0
  refine ⟨?_, rfl⟩
  have hdom : ∀ k, k ∈ List.range 54 → domQ c k = domQ c' k := by
    intro k hk
    have hk' := congrArg (fun l => l.getD k deadCls) h
    simp only [mkQ_get c t k (List.mem_range.mp hk), mkQ_get c' t k (List.mem_range.mp hk)] at hk'
    by_cases e1 : domQ c k <;> by_cases e2 : domQ c' k <;> simp_all
  have hl : (List.range 54).map (domQ c) = (List.range 54).map (domQ c') := List.map_congr_left hdom
  have hall := (List.all_eq_true.mp ((List.all_eq_true.mp domQ_inj) c hc)) c' hc'
  rw [hl] at hall
  simpa using hall

/-- وحدتان من طبقةٍ صورةُ أفعالها `mkQ`: الفعلُ واحد ⟺ التوقيعُ واحد. -/
theorem same_action_iff (L : List (List Nat))
    (hA : L.all (fun u => actQ u == mkQ (onset u) (tgtQ u)) = true)
    (hS : L.all (fun u => onsets.contains (onset u) && tgtQ u != deadCls) = true)
    (u v : List Nat) (hu : u ∈ L) (hv : v ∈ L) : actQ u = actQ v ↔ sig u = sig v := by
  have aU : actQ u = mkQ (onset u) (tgtQ u) := by simpa using (List.all_eq_true.mp hA) u hu
  have aV : actQ v = mkQ (onset v) (tgtQ v) := by simpa using (List.all_eq_true.mp hA) v hv
  have sU := (List.all_eq_true.mp hS) u hu
  have sV := (List.all_eq_true.mp hS) v hv
  simp only [Bool.and_eq_true, bne_iff_ne, ne_eq] at sU sV
  have mU : onset u ∈ onsets := by simpa using sU.1
  have mV : onset v ∈ onsets := by simpa using sV.1
  constructor
  · intro h
    rw [aU, aV] at h
    obtain ⟨h1, h2⟩ := mkQ_inj _ _ _ _ mU mV sU.2 h
    simp [sig, h1, h2]
  · intro h
    simp only [sig, Prod.mk.injEq] at h
    rw [aU, aV, h.1, h.2]

/-- ممثّلو الأصناف: أوّلُ وحدةٍ من كلّ توقيع. -/
def repsBy (L : List (List Nat)) : List (List Nat) :=
  L.foldl (fun acc u => if acc.any (fun r => sig r == sig u) then acc else acc ++ [u]) []

/-- **عددُ الأصناف بالضبط**: `n` ممثّلًا أفعالُهم مختلفةٌ مثنى مثنى، وكلُّ وحدةٍ فعلُها فعلُ أحدهم. -/
theorem classes_count (L : List (List Nat)) (n : Nat)
    (hA : L.all (fun u => actQ u == mkQ (onset u) (tgtQ u)) = true)
    (hS : L.all (fun u => onsets.contains (onset u) && tgtQ u != deadCls) = true)
    (hR : (repsBy L).length = n ∧ ((repsBy L).map sig).Nodup ∧
      (repsBy L).all (fun r => L.contains r) = true ∧
      L.all (fun u => (repsBy L).any fun r => sig r == sig u) = true) :
    ∃ R : List (List Nat), R.length = n ∧ (R.map actQ).Nodup ∧ (∀ r ∈ R, r ∈ L) ∧
      ∀ u ∈ L, ∃ r ∈ R, actQ r = actQ u := by
  obtain ⟨hn, hnd, hsub, hcov⟩ := hR
  have sub : ∀ r ∈ repsBy L, r ∈ L := fun r hr => by
    simpa using (List.all_eq_true.mp hsub) r hr
  refine ⟨repsBy L, hn, ?_, sub, ?_⟩
  · unfold List.Nodup at hnd ⊢
    rw [List.pairwise_map] at hnd ⊢
    refine List.Pairwise.imp_of_mem ?_ hnd
    intro a b ha hb hab heq
    exact hab ((same_action_iff L hA hS a b (sub a ha) (sub b hb)).mp heq)
  · intro u hu
    obtain ⟨r, hr, e⟩ := List.any_eq_true.mp ((List.all_eq_true.mp hcov) u hu)
    exact ⟨r, hr, (same_action_iff L hA hS r u (sub r hr) hu).mpr (by simpa using e)⟩

end AwzanTawfiq
#print axioms AwzanTawfiq.qT_ok
#print axioms AwzanTawfiq.actQ_eq_actV
#print axioms AwzanTawfiq.actQ_append
#print axioms AwzanTawfiq.licensedQ_eq
#print axioms AwzanTawfiq.mkQ_compose
#print axioms AwzanTawfiq.tawfiq
#print axioms AwzanTawfiq.licensed_pair
#print axioms AwzanTawfiq.same_action_iff
#print axioms AwzanTawfiq.classes_count
