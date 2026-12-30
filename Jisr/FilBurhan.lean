import Jisr.FilMuwallad

/-!
# برهانُ الفعل المولَّد: لا قراءةَ إلّا مولَّدة، ولا مولَّدَ من المقترَح إلّا مقروء

على `Jisr/FilMuwallad.lean`، لكلّ لفظٍ (قائمةِ خلايا):
- **السلامة** (`afal_muwallad`): كلُّ قراءةٍ من `afal` لها جذر، وكلُّ جذرٍ من جذورها يولّد اللفظَ بعينه على صفٍّ من الجدول الجامع المختوم في زمنها وبنائها، بلاحقةٍ من لواحق
  زمنها تحمل سمتَها. ومعنى التوليد في `yuwallid_iff`: اللفظُ صورةٌ من صور الصفّ على الجذر بتحويلات الإعلال والإدغام، أو هي بفتح عينها الحلقيّة.
- **التمام بالنسبة إلى المقترَح** (`afal_tamm`): كلُّ جذرٍ مشهودٍ يقترحه الجدولُ على صفٍّ بلاحقةٍ ينتهي بها اللفظ ويولّده ويجيزه `mumkin`، تحمله قراءةٌ بزمنه وسمته وبنائه؛ إلّا ما
  اجتُنب للّبس (`yujtanab`).

**حدُّه:** التمامُ على ما تقترحه `muqtaraha` (بخانة أصلٍ واحدةٍ ساقطةٍ على الأكثر) ويجيزه `mumkin`، لا على كلّ جذرٍ قد يولّد اللفظ؛ ولا مبرهنةَ هنا أنّ الجدولَ يحصر أوزانَ العربيّة.

المبرهنات 12 بالمعيار الموحَّد: 11 لكلّ، و1 تعريفيّة (`yuwallid_iff`).
-/

namespace Jisr.FilMuwallad

set_option autoImplicit false

open Dal Jisr.Tahlil
open SLGE.Maqam (Feat)
open Jisr.TanahiMufrad (Khana)
open Jisr.AwzanJami (Saff jadwal biakhir)

/-! ## ١. السلامة -/

theorem mem_judhurSaff {lugha kull : Bool} {z : Nat} {s : Saff} {h : Fin 4} {t x r : List Nat} :
    r ∈ judhurSaff lugha kull z s h t x ↔
      awwalYuwafiq z s.wazn x = true ∧
      r ∈ muqtaraha s.usul (if biWasl z s.wazn then s.wazn.tail else s.wazn) (x.take (x.length - t.length)) ∧
      (mumkin z (if biWasl z s.wazn then s.wazn.tail else s.wazn) h t (x.take (x.length - t.length)) r = true ∧
        (kull = true ∨ jidhrMashhud r = true)) ∧ yuwallid lugha z s h t x r = true := by
  unfold judhurSaff
  by_cases h1 : awwalYuwafiq z s.wazn x = true
  · simp [h1, List.mem_filter]
  · simp [h1]

/-- الصورةُ المولَّدة هي اللفظُ بعينه، بالتحويلات أو بفتح عينه الحلقيّ. -/
theorem yuwallid_iff {z : Nat} {s : Saff} {h : Fin 4} {t x r : List Nat} :
    yuwallid false z s h t x r = true ↔ babAjwaf s r = true ∧ ∃ y ∈ suwarSaff z s h t r, y = x ∨ x ∈ fathHalqi z s r y := by
  simp [yuwallid]

/-- **الفعلُ مولَّد:** له جذر، وكلُّ جذرٍ من جذوره يولّد اللفظَ بعينه على صفٍّ من الجدول الجامع في زمنه وبنائه، بلاحقةٍ من لواحق زمنه تحمل سمتَه. -/
def Muwallad (damir : Bool) (x : List Nat) (f : Fil) : Prop :=
  f.judhur ≠ [] ∧ ∀ r ∈ f.judhur, ∃ s ∈ sufuf f.z, ∃ l ∈ lawahiqZ damir x f.z,
    f.ft ∈ l.ft ∧ babMajhul s = f.majhul ∧ yuwallid f.lugha f.z s l.h l.t x r = true

theorem mem_filSaff {kull : Bool} {z : Nat} {s : Saff} {l : Lahiqa} {lugha n : Bool} {rs : List (List Nat)} {f : Fil} :
    f ∈ filSaff kull z s l lugha n rs ↔ rs ≠ [] ∧ ∃ ft ∈ l.ft, f =
      { z := z, ft := ft, hs := l.hs, majhul := babMajhul s, naqis := n, lugha := lugha, judhur := rs, sufuf := [s.raqm], mashhud := !kull,
        nasikh := !babMajhul s && rs.any fun r => nasikhSigha.contains (sigha z s.wazn, r) } := by
  unfold filSaff
  cases rs with
  | nil => simp
  | cons a rs => simp only [List.isEmpty_cons, Bool.false_eq_true, ite_false, List.mem_map, ne_eq, reduceCtorEq, not_false_eq_true, true_and,
      eq_comm (b := f)]

theorem qiraatSaff_muwallad {damir kull : Bool} {z : Nat} {x : List Nat} {s : Saff} {l : Lahiqa}
    (hs : s ∈ sufuf z) (hl : l ∈ lawahiqZ damir x z) {f : Fil} (hf : f ∈ qiraatSaff kull z x l s) : Muwallad damir x f := by
  have key : ∀ (lugha n : Bool) (rs : List (List Nat)), (∀ r ∈ rs, r ∈ judhurSaff lugha kull z s l.h l.t x) →
      f ∈ filSaff kull z s l lugha n rs → Muwallad damir x f := by
    intro lugha n rs hrs h
    obtain ⟨he, ft, hft, rfl⟩ := mem_filSaff.1 h
    exact ⟨he, fun r hr => ⟨s, hs, l, hl, hft, rfl, (mem_judhurSaff.1 (hrs r hr)).2.2.2⟩⟩
  simp only [qiraatSaff, List.mem_append] at hf
  rcases hf with (hf | hf) | hf
  · exact key false false _ (fun r hr => (List.mem_filter.1 hr).1) hf
  · exact key false true _ (fun r hr => (List.mem_filter.1 hr).1) hf
  · split at hf
    · exact key true false _ (fun r hr => hr) hf
    · simp at hf

theorem damm_muwallad {damir : Bool} {x : List Nat} {q : Fil} (hq : Muwallad damir x q) :
    ∀ {l : List Fil}, (∀ f ∈ l, Muwallad damir x f) → ∀ f ∈ damm q l, Muwallad damir x f
  | [], _, f, hf => by simp [damm] at hf; exact hf ▸ hq
  | y :: l, h, f, hf => by
    unfold damm at hf
    split at hf
    · rename_i hc
      simp only [Bool.and_eq_true, beq_iff_eq] at hc
      obtain ⟨⟨⟨⟨hz, hft⟩, hm⟩, _⟩, hlg⟩ := hc
      rcases List.mem_cons.1 hf with rfl | hf
      · have hy := h y (List.mem_cons_self ..)
        refine ⟨by simp [hy.1], fun r hr => ?_⟩
        rcases List.mem_append.1 hr with hr | hr
        · exact hy.2 r hr
        · obtain ⟨s, hs, l', hl', h1, h2, h3⟩ := hq.2 r (List.mem_filter.1 hr).1
          exact ⟨s, hz ▸ hs, l', hz ▸ hl', hft ▸ h1, hm ▸ h2, by rw [hz, hlg]; exact h3⟩
      · exact h f (List.mem_cons_of_mem _ hf)
    · rcases List.mem_cons.1 hf with rfl | hf
      · exact h _ (List.mem_cons_self ..)
      · exact damm_muwallad hq (fun g hg => h g (List.mem_cons_of_mem _ hg)) f hf

theorem kullFil_muwallad {damir kull : Bool} {x : List Nat} : ∀ f ∈ kullFil damir kull x, Muwallad damir x f := by
  intro f hf
  simp only [kullFil, qiraatZ, List.mem_flatMap, List.mem_filter] at hf
  obtain ⟨z, _, l, ⟨hl, _⟩, s, hs, hf⟩ := hf
  exact qiraatSaff_muwallad hs hl hf

theorem majmua_muwallad {damir kull : Bool} {x : List Nat} : ∀ f ∈ majmua damir kull x, Muwallad damir x f := by
  have : ∀ (L acc : List Fil), (∀ g ∈ L, Muwallad damir x g) → (∀ g ∈ acc, Muwallad damir x g) →
      ∀ g ∈ L.foldl (fun l q => damm q l) acc, Muwallad damir x g := by
    intro L
    induction L with
    | nil => intro acc _ h; exact h
    | cons a L ih =>
      intro acc hL hacc
      exact ih _ (fun g hg => hL g (List.mem_cons_of_mem _ hg)) (damm_muwallad (hL a (List.mem_cons_self ..)) hacc)
  exact this _ _ kullFil_muwallad (by simp)

/-- **لا قراءةَ فعلٍ إلّا ما يولّده الجدولُ المختوم بعينه.** -/
theorem afal_muwallad {damir : Bool} {x : List Nat} {f : Fil} (hf : f ∈ afal damir x) : Muwallad damir x f := by
  have key : ∀ (b : Nat) (l : List Fil), (∀ g ∈ l, Muwallad damir x g) →
      f ∈ (l.filter fun f => !yujtanab l f).map (fun f => { f with bud := b + (if f.naqis && (l.filter fun f => !yujtanab l f).any (!·.naqis) then 1 else 0) +
        (if yahtajBab (l.filter fun f => !yujtanab l f) f then 1 else 0) + if f.lugha then 1 else 0 }) → Muwallad damir x f := by
    intro b l hl h
    obtain ⟨g, hg, rfl⟩ := List.mem_map.1 h
    exact hl g (List.mem_filter.1 hg).1
  unfold afal at hf
  cases h : majmua damir false x with
  | nil => rw [h] at hf; exact key 1 _ majmua_muwallad hf
  | cons a l => rw [h] at hf; exact key 0 _ (h ▸ majmua_muwallad) hf

/-! ## ٢. التمام -/

/-- القراءةُ تحمل ما يحمله الجذرُ على الصفّ: زمنَه وسمتَه وبناءَه وناقصَ لامه. -/
def Yahmil (g : Fil) (z : Nat) (ft : Feat) (m n lugha : Bool) (r : List Nat) : Prop :=
  g.z = z ∧ g.ft = ft ∧ g.majhul = m ∧ g.naqis = n ∧ g.lugha = lugha ∧ r ∈ g.judhur

theorem damm_yahmil_q {q : Fil} {r : List Nat} (hr : r ∈ q.judhur) :
    ∀ l : List Fil, ∃ g ∈ damm q l, Yahmil g q.z q.ft q.majhul q.naqis q.lugha r
  | [] => ⟨q, by simp [damm], rfl, rfl, rfl, rfl, rfl, hr⟩
  | y :: l => by
    unfold damm
    split
    · rename_i hc
      simp only [Bool.and_eq_true, beq_iff_eq] at hc
      obtain ⟨⟨⟨⟨hz, hft⟩, hm⟩, hn⟩, hlg⟩ := hc
      refine ⟨_, List.mem_cons_self, hz, hft, hm, hn, hlg, ?_⟩
      by_cases h : r ∈ y.judhur
      · exact List.mem_append_left _ h
      · exact List.mem_append_right _ (List.mem_filter.2 ⟨hr, by simpa using h⟩)
    · obtain ⟨g, hg, h⟩ := damm_yahmil_q hr l
      exact ⟨g, List.mem_cons_of_mem _ hg, h⟩

theorem damm_yahmil {q : Fil} {z : Nat} {ft : Feat} {m n lugha : Bool} {r : List Nat} :
    ∀ {l : List Fil}, (∃ g ∈ l, Yahmil g z ft m n lugha r) → ∃ g ∈ damm q l, Yahmil g z ft m n lugha r
  | [], ⟨g, hg, _⟩ => absurd hg List.not_mem_nil
  | y :: l, ⟨g, hg, h⟩ => by
    unfold damm
    rcases List.mem_cons.1 hg with rfl | hg
    · split
      · obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h
        exact ⟨_, List.mem_cons_self, h1, h2, h3, h4, h5, List.mem_append_left _ h6⟩
      · exact ⟨_, List.mem_cons_self, h⟩
    · split
      · exact ⟨g, List.mem_cons_of_mem _ hg, h⟩
      · obtain ⟨g', hg', h'⟩ := damm_yahmil ⟨g, hg, h⟩
        exact ⟨g', List.mem_cons_of_mem _ hg', h'⟩

theorem majmua_yahmil {damir kull : Bool} {x : List Nat} {q : Fil} (hq : q ∈ kullFil damir kull x) {r : List Nat} (hr : r ∈ q.judhur) :
    ∃ g ∈ majmua damir kull x, Yahmil g q.z q.ft q.majhul q.naqis q.lugha r := by
  have key : ∀ (L acc : List Fil), (q ∈ L ∨ ∃ g ∈ acc, Yahmil g q.z q.ft q.majhul q.naqis q.lugha r) →
      ∃ g ∈ L.foldl (fun l q => damm q l) acc, Yahmil g q.z q.ft q.majhul q.naqis q.lugha r := by
    intro L
    induction L with
    | nil => intro acc h; exact h.elim (fun h => absurd h List.not_mem_nil) id
    | cons a L ih =>
      intro acc h
      refine ih _ ?_
      rcases h with h | h
      · rcases List.mem_cons.1 h with rfl | h
        · exact .inr (damm_yahmil_q hr acc)
        · exact .inl h
      · exact .inr (damm_yahmil h)
  exact key _ _ (.inl hq)

/-- **ولا يفوت مولَّدٌ من المقترَح:** كلُّ جذرٍ يقترحه الجدولُ مشهودٌ يولّد اللفظَ على صفٍّ في زمنٍ بلاحقةٍ من لواحقه ينتهي بها اللفظ ويجيزه `mumkin`، فله قراءةٌ
بزمنه وسمته وبنائه، إلّا ما اجتُنب للّبس (`yujtanab`). -/
theorem afal_tamm {damir : Bool} {x r : List Nat} {z : Nat} (hz : z ∈ [0, 1, 2]) {s : Saff} (hs : s ∈ sufuf z) {l : Lahiqa}
    (hl : l ∈ lawahiqZ damir x z) (hx : (l.t.length + 2 ≤ x.length && endsWith x l.t) = true)
    (hr : r ∈ judhurSaff false false z s l.h l.t x) {ft : Feat} (hft : ft ∈ l.ft) :
    ∃ g ∈ majmua damir false x, Yahmil g z ft (babMajhul s) (naqis r) false r ∧
      (yujtanab (majmua damir false x) g = false → ∃ f ∈ afal damir x, Yahmil f z ft (babMajhul s) (naqis r) false r) := by
  have hq : ∃ q ∈ kullFil damir false x, Yahmil q z ft (babMajhul s) (naqis r) false r := by
    have mem : ∀ q ∈ qiraatSaff false z x l s, q ∈ kullFil damir false x := by
      intro q hq
      simp only [kullFil, qiraatZ, List.mem_flatMap, List.mem_filter]
      exact ⟨z, hz, l, ⟨hl, hx⟩, s, hs, hq⟩
    have saff : ∀ (n : Bool) (rs : List (List Nat)), r ∈ rs → (∀ q ∈ filSaff false z s l false n rs, q ∈ qiraatSaff false z x l s) →
        ∃ q ∈ kullFil damir false x, Yahmil q z ft (babMajhul s) n false r := by
      intro n rs hrs hin
      exact ⟨_, mem _ (hin _ (mem_filSaff.2 ⟨List.ne_nil_of_mem hrs, ft, hft, rfl⟩)), rfl, rfl, rfl, rfl, rfl, hrs⟩
    cases hn : naqis r with
    | false => exact saff false _ (List.mem_filter.2 ⟨hr, by simp [hn]⟩) fun q hq => List.mem_append_left _ (List.mem_append_left _ hq)
    | true => exact saff true _ (List.mem_filter.2 ⟨hr, by simp [hn]⟩) fun q hq => List.mem_append_left _ (List.mem_append_right _ hq)
  obtain ⟨q, hq, rfl, rfl, h3, h4, h5, h6⟩ := hq
  obtain ⟨g, hg, h⟩ := majmua_yahmil hq h6
  rw [h3, h4, h5] at h
  refine ⟨g, hg, h, fun hy => ?_⟩
  unfold afal
  cases hm : majmua damir false x with
  | nil => rw [hm] at hg; exact absurd hg List.not_mem_nil
  | cons a L =>
    rw [hm] at hg hy
    exact ⟨_, List.mem_map.2 ⟨g, List.mem_filter.2 ⟨hg, by simp [hy]⟩, rfl⟩, h⟩
end Jisr.FilMuwallad
