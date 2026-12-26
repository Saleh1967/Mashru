import Awzan.AwzanAsl

/-! # الأوزانُ المتتبَّعة المحسوبة من البتّات (v22، بطلب المالك 2026-12-21 13:05)

**المتطابقةُ الواحدة:** الوزنُ قائمةُ شهوده — `wazn D e = (shuhud D e).length`، والشاهدُ موضعٌ في المودَع المختوم.
**التعريفات:** الرمزُ سبعُ بتّات (116 خانةً والفصلُ 116)؛ والمرشَّحُ ما يُبقيه قانونُ المالك حيًّا؛ والحدثُ دالّةٌ في البتّات.
**المشتقّات** كلٌّ بخطوةٍ أو خطوتين: التتبّع، الجمع، السحبُ الدقيق، الحفظ، لا خروجَ عن القانون، لا حذفَ لمرخَّص، والتفكيكُ
على عُقد الشجرة بمتطابقة `AwzanAsl.R` نفسها. -/

namespace AwzanBitat
open AwzanIsnad

/-! ## ١. البتّات -/

/-- الرمزُ سبعُ بتّات، الأدنى أوّلًا. -/
def bitat (a : Nat) : List Bool := (List.range 7).map a.testBit

def min_bitat (b : List Bool) : Nat := b.foldr (fun x n => (if x then 1 else 0) + 2 * n) 0

/-- كلُّ رمزٍ من الـ117 يُستردّ من بتّاته (خطوة: حسابٌ على الرموز كلّها). -/
theorem bitat_rajia : ∀ a, a < 117 → min_bitat (bitat a) = a := by decide +kernel

/-! ## ٢. المتطابقة الواحدة -/

/-- المودَعُ أحداثٌ بمواضعها. -/
abbrev Mawda (E : Type) := List (Nat × E)

/-- شهودُ الحدث: مواضعُ وقوعه. -/
def shuhud {E : Type} [DecidableEq E] (D : Mawda E) (e : E) : List Nat := (D.filter (fun x => x.2 == e)).map (·.1)

/-- **الوزنُ قائمةُ شهوده.** -/
def wazn {E : Type} [DecidableEq E] (D : Mawda E) (e : E) : Nat := (shuhud D e).length

variable {E : Type} [DecidableEq E]

/-! ## ٣. المشتقّات -/

/-- التتبّع: كلُّ شاهدٍ موضعٌ وقع فيه الحدثُ نفسُه (خطوتان). -/
theorem tatabbu (D : Mawda E) (e : E) (p : Nat) (h : p ∈ shuhud D e) : (p, e) ∈ D := by
  simp only [shuhud, List.mem_map, List.mem_filter, beq_iff_eq] at h
  obtain ⟨⟨q, e'⟩, ⟨hm, he⟩, hp⟩ := h
  simp only at he hp; subst he; subst hp; exact hm

/-- الجمع: وزنُ مودَعين وزنُ كلٍّ منهما مجموعًا (خطوة). -/
theorem jam (D₁ D₂ : Mawda E) (e : E) : wazn (D₁ ++ D₂) e = wazn D₁ e + wazn D₂ e := by
  simp [wazn, shuhud, List.filter_append]

/-- السحبُ الدقيق: سحبُ موضعٍ ينقص وزنَ حدثه واحدًا ولا يمسّ غيره — نسيانٌ تامٌّ بلا إعادة تدريب (خطوتان). -/
theorem sahb (D₁ D₂ : Mawda E) (x : Nat × E) (e : E) :
    wazn (D₁ ++ x :: D₂) e = wazn (D₁ ++ D₂) e + (if x.2 = e then 1 else 0) := by
  rw [jam, jam, show x :: D₂ = [x] ++ D₂ from rfl, jam]
  by_cases h : x.2 = e <;> simp [wazn, shuhud, h] <;> omega

theorem sum_map_sifr {α : Type} (f : α → Nat) : ∀ l : List α, (∀ y ∈ l, f y = 0) → (l.map f).sum = 0
  | [], _ => rfl
  | y :: l, h => by simp [h y (by simp), sum_map_sifr f l (fun z hz => h z (by simp [hz]))]

theorem sum_map_jam {α : Type} (f g : α → Nat) : ∀ l : List α, (l.map fun a => f a + g a).sum = (l.map f).sum + (l.map g).sum
  | [] => rfl
  | y :: l => by simp [sum_map_jam f g l]; omega

/-- عدُّ القائمة المميَّزة لعنصرٍ فيها واحد. -/
theorem wahid_marra (x : E) : ∀ Es : List E, Es.Nodup → x ∈ Es → (Es.map fun e => if x = e then 1 else 0).sum = 1
  | [], _, h => by simp at h
  | e :: Es, hn, h => by
    rw [List.nodup_cons] at hn
    by_cases hx : x = e
    · have h0 : (Es.map fun e' => if x = e' then 1 else 0).sum = 0 :=
        sum_map_sifr _ Es (fun y hy => by
          show (if x = y then 1 else 0) = 0
          rw [if_neg]; intro h'; apply hn.1; rw [← hx, h']; exact hy)
      simp only [List.map_cons, List.sum_cons, if_pos hx, h0]
    · simp only [List.mem_cons] at h
      rcases h with h | h
      · exact absurd h hx
      · simp [hx, wahid_marra x Es hn.2 h]

/-- الحفظ: مجموعُ الأوزان على أحداثٍ تستوفي المودَعَ عددُ مواضعه — لا وزنَ بلا موضع ولا موضعَ بلا وزن (استقراء). -/
theorem hifz (Es : List E) (hn : Es.Nodup) : ∀ D : Mawda E, (∀ x ∈ D, x.2 ∈ Es) → (Es.map (wazn D)).sum = D.length
  | [], _ => sum_map_sifr _ Es (fun _ _ => rfl)
  | x :: D, h => by
    have hm : Es.map (wazn (x :: D)) = Es.map (fun e => wazn D e + (if x.2 = e then 1 else 0)) :=
      List.map_congr_left (fun e _ => by have := sahb [] D x e; simpa using this)
    rw [hm, sum_map_jam, hifz Es hn D (fun y hy => h y (by simp [hy])), wahid_marra x.2 Es hn (h x (by simp))]
    rfl

/-! ## ٤. التنبّؤ بأوزانٍ عدديّة: البسطُ والمقام -/

/-- بسطُ المرشَّح: وزنُه وتمهيدٌ α إن رخّصه القانون، وصفرٌ إن لم يرخّصه. -/
def bast (A : List Nat) (w : Nat → Nat) (α a : Nat) : Nat := if a ∈ A then w a + α else 0

def maqam (A : List Nat) (w : Nat → Nat) (α : Nat) : Nat := (A.map fun a => w a + α).sum

/-- لا خروج: ما لم يرخّصه القانون لا وزنَ له مهما كثر في النصّ (خطوة). -/
theorem la_khuruj (A : List Nat) (w : Nat → Nat) (α a : Nat) (h : a ∉ A) : bast A w α a = 0 := by simp [bast, h]

/-- لا حذف: كلُّ مرخَّصٍ له وزنٌ موجب ولو لم يُشهد (خطوة) — الغيابُ ليس امتناعًا (م16). -/
theorem la_hadhf (A : List Nat) (w : Nat → Nat) (α a : Nat) (hα : 0 < α) (h : a ∈ A) : 0 < bast A w α a := by
  simp [bast, h]; omega

/-- المقامُ مجموعُ البسوط على المرخَّص (خطوة). -/
theorem majmu (A : List Nat) (w : Nat → Nat) (α : Nat) : (A.map (bast A w α)).sum = maqam A w α := by
  unfold maqam; congr 1; apply List.map_congr_left; intro a ha; simp [bast, ha]

/-! ## ٥. الشجرة: الوزنُ على العُقد بالمتطابقة نفسها -/

def naqat (s : Nisba → Shajara → Shajara → Nat) : Shajara → Nat
  | .waraqa _ _ => 0
  | .damm n a b _ _ => s n a b + naqat s a + naqat s b

def uqad : Shajara → List (Nisba × Shajara × Shajara)
  | .waraqa _ _ => []
  | .damm n a b _ _ => (n, a, b) :: (uqad a ++ uqad b)

/-- التفكيك: درجةُ الشجرة مجموعُ درجات عُقدها، فكلُّ درجةٍ تُتتبَّع إلى عقدةٍ وشهودها (استقراء). -/
theorem naqat_tafkik (s : Nisba → Shajara → Shajara → Nat) :
    ∀ t, naqat s t = ((uqad t).map fun x => s x.1 x.2.1 x.2.2).sum
  | .waraqa _ _ => rfl
  | .damm n a b _ _ => by
    simp only [naqat, uqad, List.map_cons, List.sum_cons, List.map_append, List.sum_append,
      naqat_tafkik s a, naqat_tafkik s b]; omega

/-- الترتيبُ بالوزن لا يحذف مرخَّصًا ولا يزيد (خطوة: `mem_rank`). -/
theorem rattib_wazn (D : Mawda Nat) (L : List Nat) (x : Nat) :
    (x ∈ rattib (wazn D) L ↔ x ∈ L) ∧ (rattib (wazn D) L).length = L.length := mem_rank _ L x

end AwzanBitat
