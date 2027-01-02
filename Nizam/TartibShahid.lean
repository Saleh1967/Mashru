import Nizam.NaqisIkhtiar

/-!
# ترتيبُ قوى الشاهد: الصلاحية، والسدُّ الأدنى، وسقفُ الرتبة، والمرتبة، وإشارةُ التفضيل

**الطلب.** المالك في الجلسة (2027-01-02، 08:26 بتوقيت عمّان)، وصدرُ رسالته سؤالُ البنّاء معدَّلًا: «هل أبني الثلاثة (حقلَ المقترِح في الشاهد،
والترتيبَ المعجميّ للسدّ، ومولِّدَ أزواج التفضيل) في Mashru في main …»، وفيها «اعمل كمدير ل mashru معك خبراء FDE ينفذون التحديث الشامل».
وقبلها (08:19) نصٌّ ملصقٌ يصف ملفًّا «جبر المفهوم الناقص والشاهد الخارجي» بأربع بوّابات (`Valid`، `sadd_aqall`، `Ceil`، `CanAdopt`)؛ **والملفُّ
لم يُقرأ** (أسماؤه ليست في Mashru، بحثٌ بالأداة)، فالتصميمُ هنا تعيينُ البنّاء على وصف النصّ، لا نقلٌ عنه.

**أقربُ الموجود:** سقفُ السلسلة `Mawsua.quwwatSilsila` (أضعفُ ما فيها)؛ واختيارُ الشاهد التالي `Nizam.NaqisIkhtiar.ikhtar` (أدنى الأسوأ)؛
والبطاقاتُ الدنيا بالاحتواء `Nizam.Baqi.baqi`؛ والاستقلالُ على شجرة النقل `NTP.Silsila`؛ و«لا يشهد النموذجُ لنفسه» في `Nizam.Muqtarih`
(الطلب #183، ليس في main عند كتابة هذا الملفّ).

**ما يُبرهَن** (بلا `sorry` ولا مسلّمةٍ جديدة):

١. **الصلاحية** (`salih`): شاهدٌ أصلُه المقترِحُ أو مشتقٌّ من الوقوع لا يدخل حلًّا (`hulul_salih`)، وزيادةُ حلولٍ فيها شاهدٌ ذاتيّ لا تغيّر
   السدّ (`sadd_la_yatbau_dhati`).
٢. **السدُّ الأدنى** (`sadd`): بالمفتاح المعجميّ (عددُ الشواهد، الكلفة، العمق). لا سدَّ ⟺ لا حلَّ صالحًا (`sadd_laSadd_iff`)؛ والواحدُ صالحٌ
   من المرشَّحين لا يسبقه حلٌّ صالحٌ ولا يساويه غيرُه (`sadd_wahid`)؛ والتعادلُ تعليقٌ بحلّين فأكثر مفتاحُهم واحد (`sadd_muallaq`).
٣. **سقفُ الرتبة** (`saqf`، صيغةُ `quwwatSilsila` على قائمة شواهد): لا يعلو شاهدًا فيه (`saqf_le`)، والجمعُ لا يرفعه (`saqf_jam`).
٤. **المرتبة** (`martaba`): يقينٌ ⟺ سدٌّ واحدٌ وسقفٌ بالغٌ العتبةَ واعتماد (`yaqin_iff`)؛ ورأيٌ ⟺ لا حلَّ صالحًا (`ray_iff`)؛ وزيادةُ شاهدٍ
   على الحلّ لا تجعل الراجحَ يقينًا إن لم يبلغه قبلها (`jam_la_yarfa`).
٥. **إشارةُ التفضيل** (`afdal`، `azwaj`): المقبولُ قبل المردود، ثمّ الأقلُّ أسوأَ باقٍ، ثمّ الأقلُّ كلفة. ترتيبٌ صارم (`afdal_la_inikas`،
   `afdal_la_tanazur`، `afdal_taaddi`)، والمردودُ لا يُفضَّل (`mardud_la_yufaddal`)، والأزواجُ ما صحّ فيه التفضيلُ من أزواج القائمة
   (`mem_azwaj`)، ودرجةُ النموذج لنفسه لا تُقرأ (`ishara_la_tatbau_daraja`)، وما يختاره `NaqisIkhtiar.ikhtar` لا يفضله مرشَّحٌ بأسوأَ أقلّ
   (`mukhtar_la_yufdal`).

**العدّ:** 26 مبرهنة: 21 لكلّ (منها أربعُ خواصّ للترتيب المعجميّ `le3_*`، و`adna_none_iff` و`adna_adna`)، 2 تعريفيّة (`ishara_la_tatbau_daraja`، `mardud_la_yufaddal`)، 3 على الشاهد (`shahid_sadd`، `shahid_martaba`،
`shahid_azwaj`).

**حدُّه.** الأصلُ والاشتقاقُ والسقفُ والكلفةُ والعمقُ حقولٌ تُعطى، لا تُحسب من مودَع؛ والاعتمادُ قيمةٌ تُعطى (إذنُ المالك لا يُحسب)؛ والعتبةُ
معامل؛ والتفضيلُ لخطوةٍ واحدة لا لتسلسل؛ ولا نموذجَ ولا تدريبَ هنا؛ وعدُّ القطعة بنيةً خارج الضابط المجمَّد قراءةُ البنّاء تنتظر إمضاءَ المالك.
-/

namespace Nizam
namespace TartibShahid

set_option autoImplicit false

/-! ## ١. الشاهدُ وصلاحيتُه -/

/-- شاهد: أصلُه (رقمُ مصدره)، أمشتقٌّ من الوقوع نفسِه، سقفُ رتبته (قوّةُ وسمه)، كلفتُه، عمقُه. -/
structure Shahid where
  asl : Nat
  mushtaqq : Bool
  saqf : Nat
  kulfa : Nat
  umq : Nat
  deriving DecidableEq, Repr

/-- الصلاحية: ليس أصلُه المقترِحَ، ولا مشتقًّا من الوقوع. -/
def salih (muqtarih : Nat) (w : Shahid) : Bool := w.asl != muqtarih && !w.mushtaqq

/-- الحلولُ الصالحة: ما كلُّ شواهده صالح. -/
def hulul (muqtarih : Nat) (cands : List (List Shahid)) : List (List Shahid) :=
  cands.filter fun W => W.all (salih muqtarih)

theorem hulul_salih (m : Nat) (cands : List (List Shahid)) (W : List Shahid) (h : W ∈ hulul m cands) :
    W ∈ cands ∧ ∀ w ∈ W, w.asl ≠ m ∧ w.mushtaqq = false := by
  simp only [hulul, List.mem_filter, List.all_eq_true] at h
  refine ⟨h.1, fun w hw => ?_⟩
  have := h.2 w hw
  simpa [salih] using this

/-! ## ٢. السدُّ الأدنى -/

/-- مفتاحُ الحلّ: (عددُ الشواهد، مجموعُ الكلفة، أقصى العمق). -/
def miftah (W : List Shahid) : Nat × Nat × Nat :=
  (W.length, (W.map (·.kulfa)).sum, (W.map (·.umq)).foldr max 0)

/-- الترتيبُ المعجميّ غيرُ الصارم على المفاتيح. -/
def le3 (a b : Nat × Nat × Nat) : Prop :=
  a.1 < b.1 ∨ (a.1 = b.1 ∧ (a.2.1 < b.2.1 ∨ (a.2.1 = b.2.1 ∧ a.2.2 ≤ b.2.2)))

instance (a b : Nat × Nat × Nat) : Decidable (le3 a b) := by unfold le3; infer_instance

theorem le3_refl (a : Nat × Nat × Nat) : le3 a a := by unfold le3; omega
theorem le3_total (a b : Nat × Nat × Nat) : le3 a b ∨ le3 b a := by unfold le3; omega
theorem le3_trans {a b c : Nat × Nat × Nat} (h1 : le3 a b) (h2 : le3 b c) : le3 a c := by unfold le3 at *; omega
theorem le3_antisymm {a b : Nat × Nat × Nat} (h1 : le3 a b) (h2 : le3 b a) : a = b := by
  unfold le3 at *
  obtain ⟨a1, a2, a3⟩ := a; obtain ⟨b1, b2, b3⟩ := b
  simp only [Prod.mk.injEq] at *
  omega

/-- أدنى الحلول مفتاحًا (وعند التعادل الأسبق). -/
def adna : List (List Shahid) → Option (List Shahid)
  | [] => none
  | W :: r => match adna r with
    | none => some W
    | some V => if le3 (miftah W) (miftah V) then some W else some V

theorem adna_none_iff : ∀ l : List (List Shahid), adna l = none ↔ l = []
  | [] => by simp [adna]
  | W :: r => by
    simp only [adna, reduceCtorEq, iff_false]
    split
    · simp
    · split <;> simp

theorem adna_adna : ∀ (l : List (List Shahid)) (W : List Shahid), adna l = some W →
    W ∈ l ∧ ∀ V ∈ l, le3 (miftah W) (miftah V)
  | [], W, h => by simp [adna] at h
  | X :: r, W, h => by
    simp only [adna] at h
    split at h
    · rename_i hr
      simp only [Option.some.injEq] at h; subst h
      have : r = [] := (adna_none_iff r).1 hr
      subst this
      exact ⟨by simp, fun V hV => by simp at hV; subst hV; exact le3_refl _⟩
    · rename_i V0 hr
      obtain ⟨hm, hmin⟩ := adna_adna r V0 hr
      split at h
      · rename_i hle
        simp only [Option.some.injEq] at h; subst h
        refine ⟨by simp, fun V hV => ?_⟩
        rcases List.mem_cons.1 hV with rfl | hV
        · exact le3_refl _
        · exact le3_trans hle (hmin V hV)
      · rename_i hnle
        simp only [Option.some.injEq] at h; subst h
        refine ⟨List.mem_cons_of_mem _ hm, fun V hV => ?_⟩
        rcases List.mem_cons.1 hV with rfl | hV
        · exact (le3_total _ _).resolve_right hnle
        · exact hmin V hV

/-- نتيجةُ السدّ: حلٌّ واحد، أو تعليقٌ بالمتعادلين، أو لا سدّ. -/
inductive Sadd
  | wahid (W : List Shahid)
  | muallaq (ws : List (List Shahid))
  | laSadd
  deriving DecidableEq, Repr

/-- السدُّ الأدنى: أدنى الحلول الصالحة إن انفرد بمفتاحه، وإلّا تعليقٌ بمن يساويه. -/
def sadd (muqtarih : Nat) (cands : List (List Shahid)) : Sadd :=
  match adna (hulul muqtarih cands) with
  | none => .laSadd
  | some W =>
    match (hulul muqtarih cands).filter (fun V => miftah V == miftah W) with
    | [V] => .wahid V
    | ws => .muallaq ws

theorem sadd_laSadd_iff (m : Nat) (cands : List (List Shahid)) : sadd m cands = .laSadd ↔ hulul m cands = [] := by
  unfold sadd
  split
  · rename_i h; simp [(adna_none_iff _).1 h]
  · rename_i W h
    have hne : hulul m cands ≠ [] := fun he => by simp [he, adna] at h
    split <;> simp [hne]

/-- **الواحد:** صالحٌ من المرشَّحين، لا يسبقه حلٌّ صالح، ولا يساويه في المفتاح حلٌّ صالحٌ غيرُه. -/
theorem sadd_wahid (m : Nat) (cands : List (List Shahid)) (W : List Shahid) (h : sadd m cands = .wahid W) :
    W ∈ hulul m cands ∧ (∀ V ∈ hulul m cands, le3 (miftah W) (miftah V)) ∧
    (hulul m cands).filter (fun V => miftah V == miftah W) = [W] := by
  unfold sadd at h
  split at h
  · cases h
  · rename_i W0 h0
    obtain ⟨hm, hmin⟩ := adna_adna _ _ h0
    split at h
    · rename_i V hf
      simp only [Sadd.wahid.injEq] at h; subst h
      have hV : V ∈ (hulul m cands).filter (fun X => miftah X == miftah W0) := by rw [hf]; simp
      simp only [List.mem_filter, beq_iff_eq] at hV
      refine ⟨hV.1, fun X hX => by rw [hV.2]; exact hmin X hX, by rw [hV.2]; exact hf⟩
    · cases h

/-- **التعليق:** المتعادلون حلولٌ صالحةٌ مفتاحُها واحدٌ لا يسبقه حلّ، وهم اثنان فأكثر. -/
theorem sadd_muallaq (m : Nat) (cands : List (List Shahid)) (ws : List (List Shahid)) (h : sadd m cands = .muallaq ws) :
    2 ≤ ws.length ∧ ∀ V ∈ ws, V ∈ hulul m cands ∧ ∀ X ∈ hulul m cands, le3 (miftah V) (miftah X) := by
  unfold sadd at h
  split at h
  · cases h
  · rename_i W0 h0
    obtain ⟨hm, hmin⟩ := adna_adna _ _ h0
    have hW0 : W0 ∈ (hulul m cands).filter (fun V => miftah V == miftah W0) := by simp [hm]
    split at h
    · cases h
    · rename_i hne
      simp only [Sadd.muallaq.injEq] at h; subst h
      refine ⟨?_, fun V hV => ?_⟩
      · match hl : (hulul m cands).filter (fun V => miftah V == miftah W0) with
        | [] => rw [hl] at hW0; cases hW0
        | [V] => exact absurd hl (hne V)
        | _ :: _ :: _ => simp
      · simp only [List.mem_filter, beq_iff_eq] at hV
        exact ⟨hV.1, fun X hX => by rw [hV.2]; exact hmin X hX⟩

/-- **الشاهدُ الذاتيّ لا يغيّر السدّ:** زيادةُ حلولٍ في كلٍّ منها شاهدٌ غيرُ صالح. -/
theorem sadd_la_yatbau_dhati (m : Nat) (cands ziyada : List (List Shahid))
    (h : ∀ W ∈ ziyada, ∃ w ∈ W, salih m w = false) : sadd m (cands ++ ziyada) = sadd m cands := by
  have : hulul m (cands ++ ziyada) = hulul m cands := by
    unfold hulul
    rw [List.filter_append]
    have : ziyada.filter (fun W => W.all (salih m)) = [] := by
      rw [List.filter_eq_nil_iff]
      intro W hW
      obtain ⟨w, hw, hs⟩ := h W hW
      simp only [List.all_eq_true]
      intro hall
      rw [hall w hw] at hs; cases hs
    rw [this, List.append_nil]
  unfold sadd
  rw [this]

/-! ## ٣. سقفُ الرتبة -/

/-- سقفُ الحلّ: أضعفُ شواهده، وسقفُ الفارغ أعلى القوى (6، كـ`Mawsua.quwwatSilsila`). -/
def saqf : List Shahid → Nat
  | [] => 6
  | w :: r => min w.saqf (saqf r)

theorem saqf_le : ∀ (W : List Shahid) (w : Shahid), w ∈ W → saqf W ≤ w.saqf
  | x :: r, w, h => by
    simp only [saqf]
    rcases List.mem_cons.1 h with rfl | h
    · exact Nat.min_le_left _ _
    · exact Nat.le_trans (Nat.min_le_right _ _) (saqf_le r w h)

/-- **الجمعُ لا يرفع:** سقفُ المجموع لا يعلو سقفَ أحد الجزأين. -/
theorem saqf_jam : ∀ (W V : List Shahid), saqf (W ++ V) ≤ saqf W ∧ saqf (W ++ V) ≤ saqf V
  | [], V => by simp only [List.nil_append, saqf]; exact ⟨by
      induction V with
      | nil => exact Nat.le_refl _
      | cons w r ih => simp only [saqf]; exact Nat.le_trans (Nat.min_le_right _ _) ih, Nat.le_refl _⟩
  | w :: r, V => by
    have := saqf_jam r V
    simp only [List.cons_append, saqf]
    omega

/-! ## ٤. المرتبة -/

/-- مراتبُ المخرج: يقين، راجحٌ عن دليل، رأيٌ (لا دليلَ صالحًا)، ومعلَّق (تعادل). -/
inductive Martaba
  | yaqin | rajih | ray | muallaq
  deriving DecidableEq, Repr

/-- المرتبة من السدّ، وعتبةِ القطع، والاعتماد. -/
def martaba (ataba : Nat) (itimad : Bool) : Sadd → Martaba
  | .wahid W => if ataba ≤ saqf W ∧ itimad = true then .yaqin else .rajih
  | .muallaq _ => .muallaq
  | .laSadd => .ray

theorem yaqin_iff (ataba : Nat) (itimad : Bool) (s : Sadd) :
    martaba ataba itimad s = .yaqin ↔ ∃ W, s = .wahid W ∧ ataba ≤ saqf W ∧ itimad = true := by
  cases s with
  | wahid W => simp only [martaba]; split <;> simp_all
  | muallaq ws => simp [martaba]
  | laSadd => simp [martaba]

theorem ray_iff (ataba : Nat) (itimad : Bool) (m : Nat) (cands : List (List Shahid)) :
    martaba ataba itimad (sadd m cands) = .ray ↔ hulul m cands = [] := by
  rw [← sadd_laSadd_iff]
  cases sadd m cands with
  | wahid W => simp only [martaba]; split <;> simp
  | muallaq ws => simp [martaba]
  | laSadd => simp [martaba]

/-- **الجمعُ لا يجعل الراجحَ يقينًا:** إن لم يبلغ الحلُّ العتبةَ لم يبلغها بزيادة شواهد. -/
theorem jam_la_yarfa (ataba : Nat) (itimad : Bool) (W V : List Shahid) (h : martaba ataba itimad (.wahid W) ≠ .yaqin) (hi : itimad = true) :
    martaba ataba itimad (.wahid (W ++ V)) ≠ .yaqin := by
  simp only [martaba] at h ⊢
  have := (saqf_jam W V).1
  split at h
  · exact absurd rfl h
  · rename_i hn
    split
    · rename_i hy; exact absurd ⟨Nat.le_trans hy.1 this, hi⟩ hn
    · simp

/-! ## ٥. إشارةُ التفضيل -/

/-- اقتراحُ سؤالٍ تالٍ بنتيجته: أقبلته البوّابة، وأسوأُ ما يبقى بعده، وكلفتُه، ودرجةُ النموذج له (لا تُقرأ). -/
structure Iqtirah where
  maqbul : Bool
  aswa : Nat
  kulfa : Nat
  daraja : Int
  deriving DecidableEq, Repr

/-- `a` أفضلُ من `b`: مقبولٌ، و(`b` مردود، أو أسوؤُه أقلّ، أو يتساويان وكلفتُه أقلّ). -/
def afdal (a b : Iqtirah) : Prop :=
  a.maqbul = true ∧ (b.maqbul = false ∨ a.aswa < b.aswa ∨ (a.aswa = b.aswa ∧ a.kulfa < b.kulfa))

instance (a b : Iqtirah) : Decidable (afdal a b) := by unfold afdal; infer_instance

theorem afdal_la_inikas (a : Iqtirah) : ¬ afdal a a := by
  unfold afdal; rintro ⟨h1, h2 | h2 | h2⟩
  · rw [h1] at h2; cases h2
  · omega
  · omega

theorem afdal_la_tanazur (a b : Iqtirah) (h : afdal a b) : ¬ afdal b a := by
  unfold afdal at *
  obtain ⟨ha, h⟩ := h
  rintro ⟨hb, h'⟩
  rcases h with h | h | h
  · rw [hb] at h; cases h
  · rcases h' with h' | h' | h'
    · rw [ha] at h'; cases h'
    · omega
    · omega
  · rcases h' with h' | h' | h'
    · rw [ha] at h'; cases h'
    · omega
    · omega

theorem afdal_taaddi (a b c : Iqtirah) (h1 : afdal a b) (h2 : afdal b c) : afdal a c := by
  unfold afdal at *
  obtain ⟨ha, h1⟩ := h1
  obtain ⟨hb, h2⟩ := h2
  refine ⟨ha, ?_⟩
  rcases h1 with h1 | h1 | h1
  · rw [hb] at h1; cases h1
  · rcases h2 with h2 | h2 | h2
    · exact .inl h2
    · exact .inr (.inl (by omega))
    · exact .inr (.inl (by omega))
  · rcases h2 with h2 | h2 | h2
    · exact .inl h2
    · exact .inr (.inl (by omega))
    · exact .inr (.inr (by omega))

/-- **المردودُ لا يُفضَّل.** -/
theorem mardud_la_yufaddal (a b : Iqtirah) (h : a.maqbul = false) : ¬ afdal a b := by
  unfold afdal; rintro ⟨h1, _⟩; rw [h] at h1; cases h1

/-- أزواجُ التفضيل: (الأفضل، المفضول) من القائمة. -/
def azwaj (l : List Iqtirah) : List (Iqtirah × Iqtirah) :=
  (l.flatMap fun a => l.map fun b => (a, b)).filter fun p => decide (afdal p.1 p.2)

theorem mem_azwaj (l : List Iqtirah) (a b : Iqtirah) : (a, b) ∈ azwaj l ↔ a ∈ l ∧ b ∈ l ∧ afdal a b := by
  simp only [azwaj, List.mem_filter, List.mem_flatMap, List.mem_map, Prod.mk.injEq, decide_eq_true_eq]
  constructor
  · rintro ⟨⟨x, hx, y, hy, rfl, rfl⟩, h⟩; exact ⟨hx, hy, h⟩
  · rintro ⟨ha, hb, h⟩; exact ⟨⟨a, ha, b, hb, rfl, rfl⟩, h⟩

/-- **درجةُ النموذج لا تُقرأ:** تبديلُها لا يغيّر التفضيل. -/
theorem ishara_la_tatbau_daraja (a b : Iqtirah) (d e : Int) :
    afdal { a with daraja := d } { b with daraja := e } ↔ afdal a b := Iff.rfl

/-- اقتراحٌ مقبولٌ لسؤال العالم `W` على فضاء الفرضيّات `fs`، بأسوئه المحسوب. -/
def minAlam (fs : List Nizam.Baqi.Sigha) (W : Nat) : Iqtirah := ⟨true, NaqisIkhtiar.aswa fs W, 0, 0⟩

/-- **المختارُ لا يفضله مرشَّح:** ما يختاره `NaqisIkhtiar.ikhtar` لا يفضله عالمٌ من المرشَّحين. -/
theorem mukhtar_la_yufdal (fs : List Nizam.Baqi.Sigha) (ws : List Nat) (W : Nat)
    (h : NaqisIkhtiar.ikhtar fs ws = some W) (V : Nat) (hV : V ∈ ws) : ¬ afdal (minAlam fs V) (minAlam fs W) := by
  have := NaqisIkhtiar.ikhtar_adna h V hV
  unfold afdal minAlam
  rintro ⟨_, h' | h' | h'⟩
  · cases h'
  · simp only at h'; omega
  · simp only at h'; omega

/-! ## ٦. شواهد -/

def sA : Shahid := ⟨1, false, 5, 2, 1⟩
def sB : Shahid := ⟨2, false, 3, 1, 1⟩
def sDhati : Shahid := ⟨9, false, 6, 0, 0⟩
def sMushtaqq : Shahid := ⟨3, true, 6, 0, 0⟩

/-- المقترِحُ 9: حلُّه الذاتيّ والمشتقُّ مردودان؛ و`[sB]` أقلُّ كلفةً من `[sA]` فهو السدّ؛ وحلّان متعادلان تعليق؛ ولا حلَّ صالحًا لا سدّ. -/
theorem shahid_sadd :
    sadd 9 [[sDhati], [sA], [sMushtaqq], [sB], [sA, sB]] = .wahid [sB] ∧
    sadd 9 [[sA], [sA]] = .muallaq [[sA], [sA]] ∧
    sadd 9 [[sDhati], [sMushtaqq]] = .laSadd := by decide

/-- بعتبة 5: `[sA]` باعتمادٍ يقين وبلا اعتمادٍ راجح؛ و`[sA, sB]` راجحٌ ولو اعتُمد (أضعفُه 3)؛ والتعادلُ معلَّق؛ ولا حلَّ رأي. -/
theorem shahid_martaba :
    martaba 5 true (.wahid [sA]) = .yaqin ∧ martaba 5 false (.wahid [sA]) = .rajih ∧
    martaba 5 true (.wahid [sA, sB]) = .rajih ∧
    martaba 5 true (sadd 9 [[sA], [sA]]) = .muallaq ∧ martaba 5 true (sadd 9 [[sDhati]]) = .ray := by decide

/-- ثلاثةُ اقتراحات (مقبولٌ بأسوأ 2، مقبولٌ بأسوأ 3، مردودٌ بدرجةٍ عالية): ثلاثةُ أزواج، والمردودُ مفضولٌ فيها ولا يفضل. -/
theorem shahid_azwaj :
    azwaj [⟨true, 2, 1, 0⟩, ⟨true, 3, 1, 5⟩, ⟨false, 0, 0, 99⟩] =
      [(⟨true, 2, 1, 0⟩, ⟨true, 3, 1, 5⟩), (⟨true, 2, 1, 0⟩, ⟨false, 0, 0, 99⟩), (⟨true, 3, 1, 5⟩, ⟨false, 0, 0, 99⟩)] := by decide

end TartibShahid
end Nizam
