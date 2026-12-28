import Aql.Qaida
import Nizam.MubarhanatJadwal

/-!
# ترتيبُ المبرهنات واحدةً واحدة بالترخيص المتدرّج

**الطلب** (رسالةُ المالك 2026-12-28، 01:40 بتوقيت عمّان): «ملفّاتُ Lean كلُّها مرتّبةٌ من قبلُ بالاستيراد المتدرّج، ويجب ان  تعيد تنظيم مبرهناتها واحدةً واحدة.»
وصدرُ الجملة من جواب البنّاء ألصقه المالك.

**قراءةُ البنّاء:** «تنظيمُ المبرهنات واحدةً واحدة» فهرسٌ مرتَّبٌ لكلّ مبرهنةٍ عامّةٍ في المشروع، لا نقلُ نصوصها بين الملفّات: ملفّاتُ `SLGE/` بنصّ المالك، وكثيرٌ
من غيرها في بصمات ضوابط مجمَّدة، ونقلُ النصّ لا يغيّر ما يستعمله البرهان.

**البناء.** لكلّ مبرهنةٍ مقدّماتُها: مبرهناتُ المشروع التي يستعملها برهانُها، مقروءةً من بيئة Lean (`tahaqquq/lif_mubarhanat.py`). والجدولُ
(`jadawil/mubarhanat.tsv`، ومنه `Nizam/MubarhanatJadwal.lean`) طبقاتٌ: الطبقةُ 0 ما لا يستعمل مبرهنةً من المشروع، والطبقةُ k ما مقدّماتُه كلُّها دونها وفيها
واحدةٌ من الطبقة k − 1؛ والرقمُ موضعُها في الترتيب.

**مبرهن، لكلّ جدولٍ على هذه الصيغة يقبله `fahsT`:** الرتبةُ درجةُ الاشتقاق (`rutba_daraja`)، ولا مقدّمةَ بعد مبرهنتها (`qabl_natija`)، وكلُّ مبرهنةٍ مرخَّصةٌ في
القاعدة على أصول الطبقة 0 (`kull_murakhkhas`). **وعلى هذا الجدول** (قرارُ النواة): `jadwal_maqbul`، ومنه `kull_mubarhana_murakhkhasa`.

**حدُّه.** الترخيصُ هنا صياغةُ ترتيب البراهين، وLean يمنع الدَّور، فليس شاهدًا على محتوى مبرهنة. ومطابقةُ الجدول للبيئة فحصٌ (`tahaqquq/test_tartib_mubarhanat.py`)
لا مبرهنة. وما في نواة Lean ومكتبتها ليس في الجدول. وشواهدُ المبرهنات في `jadawil/shawahid_mubarhanat.tsv`.
-/

namespace Nizam.TartibMubarhanat

open Qaida

/-- المقدّماتُ لمبرهنة، بأرقامها. -/
abbrev Saff := List Nat
/-- الجدولُ طبقاتٍ. -/
abbrev Jadwal := List (List Saff)

/-- فاحصُ الطبقات: `q` بدايةُ الطبقة قبلها و`b` بدايتُها؛ كلُّ مقدّمةٍ دون `b`، وفي غير الأولى مقدّمةٌ من الطبقة قبلها. -/
def fahsT : Nat → Nat → Jadwal → Bool
  | _, _, [] => true
  | q, b, T :: Ts => T.all (fun r => r.all (fun m => Nat.blt m b) && (Nat.beq b 0 || r.any (fun m => Nat.ble q m))) && fahsT b (b + T.length) Ts

/-- بدايةُ الطبقة k: عددُ ما قبلها. -/
def bidaya (J : Jadwal) (k : Nat) : Nat := ((J.take k).map List.length).sum

private theorem fahsT_mem : ∀ (J : Jadwal) (q b : Nat), fahsT q b J = true → ∀ k, (hk : k < J.length) → ∀ r ∈ J[k],
    (∀ m ∈ r, m < b + bidaya J k) ∧ (k = 0 → b ≠ 0 → ∃ m ∈ r, q ≤ m) ∧ (∀ j, k = j + 1 → b + bidaya J k ≠ 0 → ∃ m ∈ r, b + bidaya J j ≤ m) := by
  intro J
  induction J with
  | nil => intro q b _ k hk; exact absurd hk (Nat.not_lt_zero _)
  | cons T Ts ih =>
    intro q b h k hk r hr
    simp only [fahsT, Bool.and_eq_true] at h
    cases k with
    | zero =>
      have hT := List.all_eq_true.mp h.1 r hr
      simp only [Bool.and_eq_true, List.all_eq_true, Bool.or_eq_true, List.any_eq_true] at hT
      refine ⟨fun m hm => ?_, fun _ hb => ?_, fun j hj => absurd hj (by omega)⟩
      · have := Nat.blt_eq.mp (hT.1 m hm); simp [bidaya]; exact this
      · rcases hT.2 with h0 | ⟨m, hm, hq⟩
        · exact absurd (Nat.eq_of_beq_eq_true h0) hb
        · exact ⟨m, hm, Nat.le_of_ble_eq_true hq⟩
    | succ k =>
      have e : ∀ i, b + bidaya (T :: Ts) (i + 1) = b + T.length + bidaya Ts i := by intro i; simp [bidaya]; omega
      have H := ih b (b + T.length) h.2 k (by simpa using hk) r (by simpa using hr)
      refine ⟨fun m hm => by rw [e]; exact H.1 m hm, fun h0 => absurd h0 (by omega), fun j hj hb => ?_⟩
      have hj' : j = k := by omega
      subst hj'
      cases j with
      | zero =>
        by_cases hz : b + T.length = 0
        · rw [e] at hb; exact absurd (by rw [hz]; simp [bidaya]) hb
        · obtain ⟨m, hm, hq⟩ := H.2.1 rfl hz
          exact ⟨m, hm, by simpa [bidaya] using hq⟩
      | succ i =>
        obtain ⟨m, hm, hq⟩ := H.2.2 i rfl (by rw [e] at hb; exact hb)
        exact ⟨m, hm, by rw [e]; exact hq⟩

/-- **الرتبةُ درجةُ الاشتقاق:** في جدولٍ يقبله الفاحص، مقدّماتُ مبرهنة الطبقة k كلُّها قبل بدايتها، وفي ما فوق الأولى، إن لم يخلُ ما قبلها من المبرهنات، مقدّمةٌ من
الطبقة قبلها. -/
theorem rutba_daraja (J : Jadwal) (h : fahsT 0 0 J = true) (k : Nat) (hk : k < J.length) (r : Saff) (hr : r ∈ J[k]) :
    (∀ m ∈ r, m < bidaya J k) ∧ (∀ j, k = j + 1 → bidaya J k ≠ 0 → ∃ m ∈ r, bidaya J j ≤ m) := by
  have H := fahsT_mem J 0 0 h k hk r hr
  simp only [Nat.zero_add] at H
  exact ⟨H.1, H.2.2⟩

/-- مقدّماتُ المبرهنة i. -/
def saff (J : Jadwal) (i : Nat) : Saff := J.flatten.getD i []

private theorem fahsT_flatten : ∀ (J : Jadwal) (q b : Nat), fahsT q b J = true → ∀ i, ∀ m ∈ J.flatten.getD i [], m < b + i := by
  intro J
  induction J with
  | nil => intro q b _ i m hm; simp at hm
  | cons T Ts ih =>
    intro q b h i m hm
    simp only [fahsT, Bool.and_eq_true] at h
    by_cases hi : i < T.length
    · have e : (T :: Ts).flatten.getD i [] = T[i] := by simp [List.getD, List.getElem?_append_left hi, hi]
      rw [e] at hm
      have hT := List.all_eq_true.mp h.1 _ (List.getElem_mem hi)
      simp only [Bool.and_eq_true, List.all_eq_true] at hT
      have := Nat.blt_eq.mp (hT.1 m hm); omega
    · have e : (T :: Ts).flatten.getD i [] = Ts.flatten.getD (i - T.length) [] := by
        simp [List.getD, List.getElem?_append_right (Nat.le_of_not_lt hi)]
      rw [e] at hm
      have := ih b (b + T.length) h.2 _ m hm; omega

/-- **لا مقدّمةَ بعد مبرهنتها:** في جدولٍ يقبله الفاحص، كلُّ مقدّمةٍ رقمُها دون رقم ما تُستعمل فيه. -/
theorem qabl_natija (J : Jadwal) (h : fahsT 0 0 J = true) (i m : Nat) (hm : m ∈ saff J i) : m < i := by
  have := fahsT_flatten J 0 0 h i m hm; omega

/-- قاعدةُ المبرهنات: لكلّ مبرهنةٍ لها مقدّماتٌ قانونٌ هي نتيجتُه. -/
def qaida (J : Jadwal) : Qaida Nat :=
  ⟨"mubarhanat", ((List.range J.flatten.length).filter fun i => saff J i ≠ []).map fun i => ⟨toString i, saff J i, i⟩⟩

/-- الأصلُ: ما لا يستعمل برهانُه مبرهنةً من المشروع. -/
def asl (J : Jadwal) (i : Nat) : Prop := i < J.flatten.length ∧ saff J i = []

/-- **كلُّ مبرهنةٍ مرخَّصة** في قاعدة الترتيب على أصولها، لكلّ جدولٍ يقبله الفاحص. -/
theorem kull_murakhkhas (J : Jadwal) (h : fahsT 0 0 J = true) : ∀ i < J.flatten.length, Murakhkhas (qaida J) (asl J) i := by
  intro i
  induction i using Nat.strongRecOn with
  | _ i ih =>
    intro hi
    by_cases h0 : saff J i = []
    · exact .asl ⟨hi, h0⟩
    · refine Murakhkhas.qanun (q := qaida J) (A := asl J) ⟨toString i, saff J i, i⟩ ?_ fun m hm => ?_
      · exact List.mem_map.mpr ⟨i, List.mem_filter.mpr ⟨List.mem_range.mpr hi, by simpa using h0⟩, rfl⟩
      · have hl := qabl_natija J h i m hm
        exact ih m hl (Nat.lt_trans hl hi)

/-! ## على هذا الجدول -/

/-- **الجدولُ مقبول:** كلُّ مبرهنةٍ في طبقتها، بقرار النواة. -/
theorem jadwal_maqbul : fahsT 0 0 jadwal = true := by decide +kernel

/-- **كلُّ مبرهنةٍ عامّةٍ في المشروع مرخَّصةٌ على أصولها** — على هذا الجدول. -/
theorem kull_mubarhana_murakhkhasa : ∀ i < jadwal.flatten.length, Murakhkhas (qaida jadwal) (asl jadwal) i :=
  kull_murakhkhas jadwal jadwal_maqbul

end Nizam.TartibMubarhanat
