import Dal.Khaliya
import Dal.Adad
import Aql.Mawsua

/-!
# البتّات: قيمتُها الأعلى أوّلًا، وطيُّ هورنر، وسبعةُ بتّاتٍ للخليّة، والعددُ التقابليّ على `Fin 116`

قولُ المالك في الجلسة (2026-12-10، 20:59 بتوقيت عمّان) على مرفقه (`slge.a116-formal/1.0`، غيرُ مودَع)، وعنوانُه:
«تحديث المواصفة: برهان A116 والبتات والتركيب، وحدود إثبات Python»
وقولُه: «نفذ في mash» — والرسالةُ مقطوعةٌ في آخرها، وقراءتُها نفّذ في Mashru قراءةُ البنّاء. والمرفقُ يسمّي ملفّاتِ Lean (A116Core.lean
وغيرَه) ولم تُرفع، ولم توجد في المستودعات التي يبلغها البنّاء (بحثُ الشيفرة في Saleh1967 وsonaiso)؛ فما هنا مبنيٌّ من نصّ المرفق، لا
منقولٌ من شيفرته.

## ما في Mashru قبل هذا الملفّ (لا يُعاد، إلّا الخليّةَ سبعةَ بتّات: أُعيد تعريفُها بالترتيب الأعلى أوّلًا)

* §2 من المرفق، التقابلُ ‎C = Fin 29، H = Fin 4، e(c,h) = 4c + h‎: `Dal.n` و`Dal.fakk` و`fakk_n` و`n_fakk` و`n_injective`
  (`Dal/Khaliya.lean`)؛ ونظيرُه عند المالك `SLGE.cellEnc`/`SLGE.cellDec` (`SLGE/Ladder.lean`، و`Dal.ramz_eq_cellEnc`).
* §3 من المرفق، العددُ بالأساس التقابليّ 116 (الخليّةُ ‎a‎ برقم ‎a + 1‎): `Dal.Adad.adad` و`fakk_adad` و`adad_fakk` و`adad_wasl`
  (`Dal/Adad.lean`)، على `List Nat` بحارس المجال (‎x < 116‎). وهنا تُنقل إلى `List (Fin 116)` فيصير التقابلُ بلا حارس
  (`adadF_fakkF`، `fakkF_adadF`)، وقانونُ المرفق ‎N(xs ++ [a]) = 116·N(xs) + a + 1‎ نتيجةٌ لـ `adad_wasl` (`adadF_snoc`).
* والخليّةُ سبعةَ بتّات: `Mawsua.tayyBits : Tayy (Fin 116) (List Bool)` (`Aql/Mawsua.lean`؛ `ilaBits` و`minBits` و`minBits_ilaBits`)،
  البتُّ الأدنى أوّلًا، يردّ ما قيمتُه 116 فما فوق؛ ويُركَّب مع `tayyKhaliya` في `tayySifrWahid` (`sifrWahid_la_yudi`)، ويسمّيه CLAUDE.md
  «قناة تشفير الدالّ وحده الثنائيّة». و`khaliya7` و`minBitat7` هنا تعريفٌ ثانٍ بالترتيب الأعلى أوّلًا، تحسب به الأداةُ `bitat` و`hirasaKhaliya`،
  مبرهنٌ أنّه قلبُه (`bitat_ilaBits`، `khaliya7_tayyBits`، `minBitat7_tayyBits`) لا مبنيٌّ عليه؛ والزائدُ هنا الترتيبُ الأعلى أوّلًا الذي تكتب به المواصفة، وطيُّ هورنر، و`bitat_qima` لكلّ قائمة، و`rafd_116_127` لكلّ رقم، و`sitta_la_takfi`. وفي `Nizam/Aqd.lean`
  حقلُ رمزٍ من سبعة بتّات في فهرس جدول القانون (‎[حالة:7][رمز:7]‎، `fahras`)، ورمزُه دون 117.
* وفي A116 المستورد: `A116.Numbering.atomNumber` ترقيمٌ للسلاسل متباينٌ وشامل (`atomNumber_injective`، `atomNumber_surjective`)، وقانونُ
  الوصل ‎F(u ++ v) = 116^|v|·F(u) + F(v)‎ (`A116.AmaliyyaHafiza.atomNumber_append`)؛ وترتيبُ الحوامل فيه ترتيبُ الجسر (الهمزةُ أوّلًا
  والألفُ آخرًا، `swapCarrier`) لا ترتيبُ `Dal` — فأعدادُه غيرُ أعداد `Dal.Adad` على السلسلة نفسِها، ولا مبرهنةَ هنا تصلهما.

## ما يُبنى هنا

١. `qima` قيمةُ قائمة البتّات الأعلى أوّلًا (MSB-first)، وهي طيُّ هورنر ‎v₀ = 0، v_{i+1} = 2vᵢ + bᵢ‎ (`qima_horner`)، وأقلُّ من ‎2^|b|‎
   (`qima_lt`).
٢. `bitat w n` العددُ ‎n‎ بعرض ‎w‎؛ والعكسان: ‎qima (bitat w n) = n‎ لكلّ ‎n < 2^w‎ (`qima_bitat`)، و‎bitat |b| (qima b) = b‎ لكلّ قائمة
   (`bitat_qima`).
٣. الخليّةُ سبعةُ بتّات: ‎2⁶ < 116 ≤ 2⁷‎ (`sitta_saba`)؛ `khaliya7` و`minBitat7` تقابلٌ بين `Fin 116` والقوائم السباعيّة التي قيمتُها
   دون 116 (`minBitat7_khaliya7`، `khaliya7_minBitat7`)؛ والأرقامُ 116–127 مرفوضةٌ خلايا، كلُّ رقمٍ منها لا مثالٌ واحد
   (`rafd_116_127`)؛ ولا ترميزَ متباينًا للخلايا بستّة بتّات (`sitta_la_takfi`، برهانُ الحمام).
٣أ. الصلةُ بـ`Mawsua.tayyBits`: ‎bitat w n = (ilaBits w n).reverse‎ لكلّ ‎w، n‎ (`bitat_ilaBits`)، فـ`khaliya7` قلبُ طيّه (`khaliya7_tayyBits`)،
   و`minBitat7` فكُّه على القائمة المقلوبة (`minBitat7_tayyBits`، وعمادُها ‎qima bs = minBits bs.reverse‎: `qima_minBits`).
٤. الجسرُ إلى خليّة Mashru: `khaliyaBitat` = ‎khaliya7 ∘ Dal.n‎، متباينةٌ (`khaliyaBitat_injective`) ويستردّ فكُّها الخليّةَ
   (`khaliyaBitat_yustaradd`).

## ما ليس هنا — باسمه

* ترتيبُ الحوامل والحالات: من `Dal.hawamil` و`Dal.Khaliya` كما هو؛ والتقابلُ الحسابيّ لا يعيّنه (كما ينبّه المرفق §2).
* «116 CV» اسمٌ لا يجعل خليّةَ السكون مقطعًا (المرفق §2)؛ والطبقاتُ فوق الحامل والحالة عقودُها في ملفّاتها.
* لا شيء هنا عن برنامج Python في المرفق (§8–§10): شيفرتُه لم تُرفع.

بلا sorry ولا axiom ولا native_decide.
-/

set_option autoImplicit false

namespace Nizam
namespace Bitat

/-! ## ١. القيمةُ الأعلى أوّلًا، وطيُّ هورنر -/

/-- قيمةُ قائمة البتّات، البتُّ الأعلى أوّلًا. -/
def qima : List Bool → Nat
  | [] => 0
  | b :: bs => b.toNat * 2 ^ bs.length + qima bs

/-- طيُّ هورنر: ‎v₀ = 0، v_{i+1} = 2vᵢ + bᵢ‎. -/
def horner (bs : List Bool) : Nat := bs.foldl (fun v b => 2 * v + b.toNat) 0

theorem toNat_le_one (b : Bool) : b.toNat ≤ 1 := by
  cases b <;> decide

theorem qima_snoc (bs : List Bool) (b : Bool) : qima (bs ++ [b]) = 2 * qima bs + b.toNat := by
  induction bs with
  | nil => simp [qima]
  | cons x xs ih =>
    show x.toNat * 2 ^ (xs ++ [b]).length + qima (xs ++ [b]) = 2 * (x.toNat * 2 ^ xs.length + qima xs) + b.toNat
    rw [ih, List.length_append, List.length_singleton, Nat.pow_succ, ← Nat.mul_assoc]
    generalize x.toNat * 2 ^ xs.length = t
    omega

/-- استقراءٌ من آخر القائمة (لا `List.reverseRecOn` في نواة Lean هنا). -/
theorem istiqra_akhir {α : Type} {P : List α → Prop} (h0 : P [])
    (hs : ∀ xs x, P xs → P (xs ++ [x])) : ∀ l, P l := by
  intro l
  rw [← List.reverse_reverse l]
  generalize l.reverse = r
  induction r with
  | nil => exact h0
  | cons x xs ih => rw [List.reverse_cons]; exact hs _ _ ih

theorem horner_snoc (bs : List Bool) (b : Bool) : horner (bs ++ [b]) = 2 * horner bs + b.toNat := by
  simp [horner, List.foldl_append]

/-- القيمةُ هي طيُّ هورنر، لكلّ قائمة. -/
theorem qima_horner (bs : List Bool) : qima bs = horner bs :=
  istiqra_akhir (P := fun l => qima l = horner l) rfl
    (fun xs x ih => by rw [qima_snoc, horner_snoc, ih]) bs

theorem qima_lt (bs : List Bool) : qima bs < 2 ^ bs.length := by
  induction bs with
  | nil => decide
  | cons x xs ih =>
    simp only [qima, List.length_cons, Nat.pow_succ]
    have h1 : x.toNat * 2 ^ xs.length ≤ 2 ^ xs.length := by
      have := toNat_le_one x
      calc x.toNat * 2 ^ xs.length ≤ 1 * 2 ^ xs.length := Nat.mul_le_mul_right _ this
        _ = 2 ^ xs.length := Nat.one_mul _
    omega

/-! ## ٢. العددُ بعرضٍ معلوم، والعكسان -/

/-- العددُ ‎n‎ بعرض ‎w‎، البتُّ الأعلى أوّلًا (يؤخذ ‎n mod 2^w‎). -/
def bitat : Nat → Nat → List Bool
  | 0, _ => []
  | w + 1, n => bitat w (n / 2) ++ [n % 2 == 1]

theorem length_bitat (w : Nat) : ∀ n, (bitat w n).length = w := by
  induction w with
  | zero => intro n; rfl
  | succ w ih => intro n; simp [bitat, ih]

theorem toNat_mod_two (n : Nat) : (n % 2 == 1).toNat = n % 2 := by
  have h : n % 2 = 0 ∨ n % 2 = 1 := by omega
  rcases h with h | h <;> simp [h]

theorem qima_bitat_mod (w : Nat) : ∀ n, qima (bitat w n) = n % 2 ^ w := by
  induction w with
  | zero => intro n; simp [bitat, qima, Nat.mod_one]
  | succ w ih =>
    intro n
    rw [bitat, qima_snoc, ih, toNat_mod_two, Nat.pow_succ, Nat.mul_comm (2 ^ w) 2, Nat.mod_mul]
    omega

/-- العكسُ الأوّل: لكلّ ‎n < 2^w‎. -/
theorem qima_bitat (w n : Nat) (h : n < 2 ^ w) : qima (bitat w n) = n := by
  rw [qima_bitat_mod, Nat.mod_eq_of_lt h]

/-- العكسُ الثاني: لكلّ قائمة بتّات. -/
theorem bitat_qima (bs : List Bool) : bitat bs.length (qima bs) = bs := by
  refine istiqra_akhir (P := fun l => bitat l.length (qima l) = l) rfl ?_ bs
  intro xs x ih
  · rw [List.length_append, List.length_singleton, bitat, qima_snoc]
    have hd : (2 * qima xs + x.toNat) / 2 = qima xs := by
      have := toNat_le_one x; omega
    have hm : ((2 * qima xs + x.toNat) % 2 == 1) = x := by
      cases x <;> simp <;> omega
    rw [hd, hm, ih]

theorem bitat_injective (w a b : Nat) (ha : a < 2 ^ w) (hb : b < 2 ^ w) (h : bitat w a = bitat w b) : a = b := by
  rw [← qima_bitat w a ha, ← qima_bitat w b hb, h]

/-! ## ٣. الخليّةُ سبعةُ بتّات -/

/-- ‎2⁶ < 116 ≤ 2⁷‎. -/
theorem sitta_saba : 2 ^ 6 < 116 ∧ 116 ≤ 2 ^ 7 := by decide

/-- الخليّةُ سبعةَ بتّات. -/
def khaliya7 (k : Fin 116) : List Bool := bitat 7 k.val

/-- من سبعة بتّاتٍ إلى خليّة، أو الرفض. -/
def minBitat7 (bs : List Bool) : Option (Fin 116) :=
  if h : bs.length = 7 ∧ qima bs < 116 then some ⟨qima bs, h.2⟩ else none

theorem khaliya7_length (k : Fin 116) : (khaliya7 k).length = 7 := length_bitat 7 _

theorem qima_khaliya7 (k : Fin 116) : qima (khaliya7 k) = k.val :=
  qima_bitat 7 k.val (Nat.lt_of_lt_of_le k.isLt sitta_saba.2)

theorem minBitat7_khaliya7 (k : Fin 116) : minBitat7 (khaliya7 k) = some k := by
  have h : (khaliya7 k).length = 7 ∧ qima (khaliya7 k) < 116 := by
    rw [khaliya7_length, qima_khaliya7]; exact ⟨rfl, k.isLt⟩
  rw [minBitat7, dite_eq_left h]
  congr 1; exact Fin.ext (qima_khaliya7 k)

theorem khaliya7_minBitat7 (bs : List Bool) (k : Fin 116) (h : minBitat7 bs = some k) : khaliya7 k = bs := by
  unfold minBitat7 at h
  split at h
  · rename_i hb
    cases h
    have := bitat_qima bs
    rw [hb.1] at this
    exact this
  · cases h

/-- كلُّ رقمٍ من 116 إلى 127 مرفوضٌ خليّة، لا مثالٌ واحد. -/
theorem rafd_116_127 (n : Nat) (h1 : 116 ≤ n) (h2 : n < 128) : minBitat7 (bitat 7 n) = none := by
  have hq : qima (bitat 7 n) = n := qima_bitat 7 n (by simpa using h2)
  unfold minBitat7
  rw [dite_eq_right]
  intro h; rw [hq] at h; omega

theorem khaliya7_injective (a b : Fin 116) (h : khaliya7 a = khaliya7 b) : a = b := by
  have := congrArg minBitat7 h
  rw [minBitat7_khaliya7, minBitat7_khaliya7] at this
  exact Option.some.inj this

/-- القائمةُ المرسومةُ بدالّةٍ متباينةٍ على عناصرها بلا تكرار. -/
theorem nodup_map_of_injective {α β : Type} (f : α → β) (hf : ∀ a b, f a = f b → a = b) :
    ∀ (l : List α), l.Nodup → (l.map f).Nodup := by
  intro l hl
  induction l with
  | nil => exact List.nodup_nil
  | cons x xs ih =>
    rw [List.nodup_cons] at hl
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih hl.2⟩
    intro hm
    rw [List.mem_map] at hm
    obtain ⟨y, hy, hyx⟩ := hm
    exact hl.1 (hf y x hyx ▸ hy)

/-- لا ترميزَ متباينًا للخلايا الـ116 بستّة بتّات (برهانُ الحمام: ‎2⁶ = 64 < 116‎). -/
theorem sitta_la_takfi (f : Fin 116 → List Bool) (hl : ∀ k, (f k).length = 6)
    (hf : ∀ a b, f a = f b → a = b) : False := by
  let g : Fin 116 → Nat := fun k => qima (f k)
  have hg : ∀ a b, g a = g b → a = b := by
    intro a b h
    apply hf
    have ha := bitat_qima (f a)
    have hb := bitat_qima (f b)
    rw [hl a] at ha; rw [hl b] at hb
    simp only [g] at h
    rw [← ha, ← hb, h]
  have hn := nodup_map_of_injective g hg (List.finRange 116) (List.nodup_finRange 116)
  have hs : (List.finRange 116).map g ⊆ List.range 64 := by
    intro x hx
    rw [List.mem_map] at hx
    obtain ⟨k, _, rfl⟩ := hx
    rw [List.mem_range]
    have := qima_lt (f k); rw [hl k] at this; simpa [g] using this
  have := hn.length_le_of_subset hs
  simp at this

/-! ## ٣أ. الصلةُ بالترميز القائم `Mawsua.tayyBits` (البتُّ الأدنى أوّلًا) -/

/-- `bitat` (الأعلى أوّلًا) قلبُ `Mawsua.ilaBits` (الأدنى أوّلًا)، لكلّ عرضٍ وكلّ عدد. -/
theorem bitat_ilaBits (w : Nat) : ∀ n, bitat w n = (Mawsua.ilaBits w n).reverse := by
  induction w with
  | zero => intro n; rfl
  | succ w ih => intro n; simp only [bitat, Mawsua.ilaBits, List.reverse_cons, ih]

/-- قيمةُ `minBits` حين يُضاف بتٌّ في آخر القائمة (الأعلى). -/
theorem minBits_snoc (xs : List Bool) (b : Bool) :
    Mawsua.minBits (xs ++ [b]) = Mawsua.minBits xs + 2 ^ xs.length * b.toNat := by
  induction xs with
  | nil => cases b <;> simp [Mawsua.minBits]
  | cons a as ih =>
    simp only [List.cons_append, Mawsua.minBits, ih, List.length_cons, Nat.pow_succ]
    generalize Mawsua.minBits as = m
    generalize 2 ^ as.length = p
    rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm 2 p]
    omega

/-- قيمةُ القائمة الأعلى أوّلًا هي `minBits` قلبِها. -/
theorem qima_minBits (bs : List Bool) : qima bs = Mawsua.minBits bs.reverse := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    rw [List.reverse_cons, minBits_snoc, ← ih, List.length_reverse, Nat.mul_comm (2 ^ bs.length) b.toNat]
    simp only [qima]; omega

/-- `khaliya7` قلبُ طيّ `Mawsua.tayyBits`. -/
theorem khaliya7_tayyBits (k : Fin 116) : khaliya7 k = (Mawsua.tayyBits.tawi k).reverse :=
  bitat_ilaBits 7 k.val

/-- `minBitat7` هو فكُّ `Mawsua.tayyBits` على القائمة المقلوبة. -/
theorem minBitat7_tayyBits (bs : List Bool) : minBitat7 bs = Mawsua.tayyBits.fakk bs.reverse := by
  simp only [minBitat7, Mawsua.tayyBits, List.length_reverse, ← qima_minBits]
  by_cases hl : bs.length = 7
  · by_cases hq : qima bs < 116
    · simp [hl, hq]
    · simp [hl, hq]
  · simp [hl]

/-! ## ٤. الجسرُ إلى خليّة Mashru -/

/-- خليّةُ Mashru (`Dal.Khaliya`) سبعةَ بتّات: ‎khaliya7 (4·حامل + حالة)‎. -/
def khaliyaBitat (k : Dal.Khaliya) : List Bool := khaliya7 (Dal.n k)

theorem khaliyaBitat_injective (a b : Dal.Khaliya) (h : khaliyaBitat a = khaliyaBitat b) : a = b :=
  Dal.n_injective (khaliya7_injective _ _ h)

/-- الفكُّ يستردّ الخليّة. -/
theorem khaliyaBitat_yustaradd (k : Dal.Khaliya) : (minBitat7 (khaliyaBitat k)).map Dal.fakk = some k := by
  rw [khaliyaBitat, minBitat7_khaliya7]
  simp [Dal.fakk_n]

/-! ## ٥. العددُ التقابليّ على `Fin 116` (من `Dal.Adad`) -/

/-- عددُ سلسلة الخلايا: `Dal.Adad.adad` على أرقامها. -/
def adadF (w : List (Fin 116)) : Nat := Dal.Adad.adad (w.map (·.val))

/-- فكُّ العدد إلى خلايا: `Dal.Adad.fakk`، وكلُّ رقمٍ فيه دون 116 (`fakk_majal`). -/
def fakkF (n : Nat) : List (Fin 116) :=
  (Dal.Adad.fakk n).map fun x => ⟨x % 116, Nat.mod_lt _ (by decide)⟩

theorem fakkF_val (n : Nat) : (fakkF n).map (·.val) = Dal.Adad.fakk n := by
  unfold fakkF
  rw [List.map_map]
  conv => rhs; rw [← List.map_id (Dal.Adad.fakk n)]
  apply List.map_congr_left
  intro x hx
  exact Nat.mod_eq_of_lt (Dal.Adad.fakk_majal n x hx)

/-- ‎N(decodeNumber n) = n‎، لكلّ عدد. -/
theorem adadF_fakkF (n : Nat) : adadF (fakkF n) = n := by
  rw [adadF, fakkF_val, Dal.Adad.adad_fakk]

/-- رسمُ القيم متباينٌ على قوائم `Fin 116`. -/
theorem map_val_inj : ∀ {a b : List (Fin 116)}, a.map (·.val) = b.map (·.val) → a = b
  | [], [], _ => rfl
  | [], _ :: _, h => by simp at h
  | _ :: _, [], h => by simp at h
  | x :: xs, y :: ys, h => by
    simp only [List.map_cons, List.cons.injEq] at h
    rw [Fin.ext h.1, map_val_inj h.2]

/-- ‎decodeNumber(N xs) = xs‎، لكلّ سلسلة خلايا، بلا حارس. -/
theorem fakkF_adadF (w : List (Fin 116)) : fakkF (adadF w) = w := by
  have hm : ∀ x ∈ w.map (·.val), x < 116 := by
    intro x hx; rw [List.mem_map] at hx; obtain ⟨k, _, rfl⟩ := hx; exact k.isLt
  have h := Dal.Adad.fakk_adad (w.map (·.val)) hm
  apply map_val_inj
  rw [fakkF_val, adadF, h]

/-- قانونُ المرفق §3: ‎N(xs ++ [a]) = 116·N(xs) + a + 1‎. -/
theorem adadF_snoc (w : List (Fin 116)) (a : Fin 116) : adadF (w ++ [a]) = 116 * adadF w + a.val + 1 := by
  rw [adadF, List.map_append, Dal.Adad.adad_wasl]
  simp [adadF, Dal.Adad.adad, Dal.Adad.adadR]
  omega

/-- أمثلةُ المرفق: ‎[] ↦ 0، [0] ↦ 1، [0, 0] ↦ 117‎ — الصفرُ الأوّلُ والطولُ محفوظان. -/
theorem amthila_adadF : adadF [] = 0 ∧ adadF [0] = 1 ∧ adadF [0, 0] = 117 := by decide

end Bitat
end Nizam
