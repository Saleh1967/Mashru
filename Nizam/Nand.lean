import Nizam.Bitat

/-!
# اكتمالُ NAND: كلُّ دالّةٍ بوليانيّةٍ منتهية تعبيرٌ من NAND

**المصدر.** مواصفةٌ رفعها المالك في الجلسة (2026-12-10، 20:59 بتوقيت عمّان؛ `A116_FORMAL_VERIFICATION_AR.md`، الإصدار
`slge.a116-formal/1.0`)، وأمرُه في الرسالة نفسِها: «نفذ في mash»، وقراءتُه نفّذ في Mashru قراءةُ البنّاء. وفي §4 منها:
«تتكون لغة التعبيرات البوليانية من الثوابت، وإحالات المدخلات، وبوابة NAND»
وصحّةُ مترجمَي Shannon وDNF، واتّفاقُهما، والمخارجُ المتعدّدة،
وحجمُ شجرة Shannon ‎nandCount(compile(n,f)) + 4 = 4·2ⁿ‎. ملفُّ `BooleanCompleteness.lean` الذي تسمّيه لم يُرفع ولم يوجد في
مستودعات المالك التي بلغها البحث؛ فالبناءُ هنا على نصّ المواصفة، بأسماء Mashru.

**ما هنا.**
- `Ibara n`: ثابت، أو مدخلٌ من ‎n‎، أو NAND؛ و`qayyim` تقييمُها، و`adadNand` عددُ عُقَد NAND في الشجرة.
- `la`، `wa`، `aw`، `ikhtar`: النفي والعطف والفصل والاختيار معرَّفةً بـ NAND، وهويّاتُها.
- `shannon`: التفريعُ على البتّ الأوّل؛ `shannon_sahih` لكلّ ‎n‎ وكلّ دالّة، و`shannon_adad` حجمُ الشجرة.
- `dnf`: الحدودُ على التعيينات المعدودة (`kull`)؛ `dnf_sahih`، و`shannon_dnf` اتّفاقُ المترجمين في التقييم.
- `tarjim`: المخارجُ المتعدّدة، و`kamal`: لكلّ ‎n، m‎ ولكلّ ‎f : {0,1}ⁿ → {0,1}ᵐ‎ برنامجٌ يحسبها.
- `hirasaKhaliya`: الدالّةُ التي تقول أيُّ سبعة بتّاتٍ خليّة (`Nizam.Bitat.minBitat7`) تعبيرَ NAND، وعددُ عُقَدها 508 من
  `shannon_adad` — حجمُ هذه الشجرة، لا أصغرُ دائرة.

**حجمُ شجرة DNF.** النفيُ هنا نسخةٌ للعقدة في الشجرة (`la a = nand a a`)، فشجرةُ `dnf` تتضاعف مع كلّ حدٍّ وكلّ حرف
(`dnf_adad_shahid` على مدخلٍ واحد: 9 و13؛ وعدٌّ بأداة `bitat`: الزوجيّةُ على ثلاثة مداخل 787 عقدة، والجدولُ كلُّه 1 على أربعة 6,356,831). الصحّةُ
لكلّ ‎n‎، والحجمُ لا يُدّعى.

**ما ليس هنا.** حجمُ أصغر دائرة؛ ومترجمُ بايثون الذي يشترك في البوّابات (§4 من المواصفة: «وبرهانه الكلي مفتوح»)؛ وتمثيلُ عمليّات
التفكير بهذه المدخلات (§4: «التزام تغطية مستقل لم يغلقه هذا البرهان»).
-/

namespace Nizam.Nand

/-- تعبيرٌ بوليانيّ في ‎n‎ مدخلًا: ثابت، أو مدخل، أو NAND. -/
inductive Ibara (n : Nat) where
  | thabit (b : Bool)
  | madkhal (i : Fin n)
  | nand (a b : Ibara n)
  deriving Repr

namespace Ibara

variable {n : Nat}

/-- التقييمُ على تعيين. -/
def qayyim : Ibara n → (Fin n → Bool) → Bool
  | thabit b, _ => b
  | madkhal i, x => x i
  | nand a b, x => !(qayyim a x && qayyim b x)

/-- عددُ عُقَد NAND في الشجرة. -/
def adadNand : Ibara n → Nat
  | thabit _ => 0
  | madkhal _ => 0
  | nand a b => adadNand a + adadNand b + 1

/-- النفيُ: ‎¬a = NAND(a, a)‎. -/
def la (a : Ibara n) : Ibara n := nand a a
/-- العطفُ: ‎a ∧ b = ¬NAND(a, b)‎. -/
def wa (a b : Ibara n) : Ibara n := la (nand a b)
/-- الفصلُ: ‎a ∨ b = NAND(¬a, ¬b)‎. -/
def aw (a b : Ibara n) : Ibara n := nand (la a) (la b)
/-- الاختيارُ: إن ‎s‎ فـ‎a‎ وإلّا فـ‎b‎: ‎NAND(NAND(s, a), NAND(¬s, b))‎. -/
def ikhtar (s a b : Ibara n) : Ibara n := nand (nand s a) (nand (la s) b)

theorem qayyim_la (a : Ibara n) (x : Fin n → Bool) : (la a).qayyim x = !a.qayyim x := by
  cases h : a.qayyim x <;> simp [la, qayyim, h]

theorem qayyim_wa (a b : Ibara n) (x : Fin n → Bool) : (wa a b).qayyim x = (a.qayyim x && b.qayyim x) := by
  cases ha : a.qayyim x <;> cases hb : b.qayyim x <;> simp [wa, la, qayyim, ha, hb]

theorem qayyim_aw (a b : Ibara n) (x : Fin n → Bool) : (aw a b).qayyim x = (a.qayyim x || b.qayyim x) := by
  cases ha : a.qayyim x <;> cases hb : b.qayyim x <;> simp [aw, la, qayyim, ha, hb]

theorem qayyim_ikhtar (s a b : Ibara n) (x : Fin n → Bool) :
    (ikhtar s a b).qayyim x = if s.qayyim x then a.qayyim x else b.qayyim x := by
  cases hs : s.qayyim x <;> cases ha : a.qayyim x <;> cases hb : b.qayyim x <;>
    simp [ikhtar, la, qayyim, hs, ha, hb]

theorem adadNand_ikhtar (s a b : Ibara n) :
    (ikhtar s a b).adadNand = 3 * s.adadNand + a.adadNand + b.adadNand + 4 := by
  simp only [ikhtar, la, adadNand]; omega

/-- رفعُ تعبيرٍ إلى ‎n+1‎ مدخلًا: المدخلُ ‎i‎ يصير ‎i+1‎، والمدخلُ 0 جديد. -/
def rafa : Ibara n → Ibara (n + 1)
  | thabit b => thabit b
  | madkhal i => madkhal i.succ
  | nand a b => nand (rafa a) (rafa b)

theorem qayyim_rafa (e : Ibara n) (x : Fin (n + 1) → Bool) :
    (rafa e).qayyim x = e.qayyim (fun i => x i.succ) := by
  induction e with
  | thabit b => rfl
  | madkhal i => rfl
  | nand a b iha ihb => simp only [rafa, qayyim, iha, ihb]

theorem adadNand_rafa (e : Ibara n) : (rafa e).adadNand = e.adadNand := by
  induction e with
  | thabit b => rfl
  | madkhal i => rfl
  | nand a b iha ihb => simp only [rafa, adadNand, iha, ihb]

end Ibara

open Ibara

/-! ## ١. التعيينُ بإلحاق بتٍّ في أوّله -/

/-- ‎(b, x)‎ تعيينٌ في ‎n+1‎: البتُّ 0 هو ‎b‎، وما بعده ‎x‎. -/
def ilhaq {n : Nat} (b : Bool) (x : Fin n → Bool) : Fin (n + 1) → Bool :=
  fun i => Fin.cases b x i

theorem ilhaq_zero {n : Nat} (b : Bool) (x : Fin n → Bool) : ilhaq b x 0 = b := rfl

theorem ilhaq_succ {n : Nat} (b : Bool) (x : Fin n → Bool) (i : Fin n) : ilhaq b x i.succ = x i := rfl

/-- كلُّ تعيينٍ في ‎n+1‎ بتُّه الأوّلُ ملحقٌ بباقيه. -/
theorem ilhaq_ras {n : Nat} (y : Fin (n + 1) → Bool) : ilhaq (y 0) (fun i => y i.succ) = y := by
  funext i
  refine Fin.cases ?_ ?_ i
  · rfl
  · intro j; rfl

/-! ## ٢. مترجمُ Shannon -/

/-- التفريعُ على البتّ الأوّل ثمّ التكرارُ على الباقي. -/
def shannon : (n : Nat) → ((Fin n → Bool) → Bool) → Ibara n
  | 0, f => thabit (f (fun i => i.elim0))
  | n + 1, f =>
    ikhtar (madkhal 0) (rafa (shannon n (fun x => f (ilhaq true x))))
      (rafa (shannon n (fun x => f (ilhaq false x))))

/-- صحّةُ Shannon: لكلّ ‎n‎ وكلّ دالّة وكلّ تعيين. -/
theorem shannon_sahih : ∀ (n : Nat) (f : (Fin n → Bool) → Bool) (x : Fin n → Bool),
    (shannon n f).qayyim x = f x
  | 0, f, x => by
    show f (fun i => i.elim0) = f x
    congr 1; funext i; exact i.elim0
  | n + 1, f, x => by
    rw [shannon, qayyim_ikhtar, qayyim_rafa, qayyim_rafa, shannon_sahih n, shannon_sahih n]
    show (if x 0 then f (ilhaq true (fun i => x i.succ)) else f (ilhaq false (fun i => x i.succ))) = f x
    cases h : x 0
    · simp only [Bool.false_eq_true, ↓reduceIte]; rw [← h, ilhaq_ras]
    · simp only [↓reduceIte]; rw [← h, ilhaq_ras]

/-- حجمُ شجرة Shannon: ‎adadNand(shannon n f) + 4 = 4·2ⁿ‎، لكلّ ‎n‎ وكلّ دالّة. حجمُ هذه الشجرة، لا أصغرُ دائرة. -/
theorem shannon_adad : ∀ (n : Nat) (f : (Fin n → Bool) → Bool), (shannon n f).adadNand + 4 = 4 * 2 ^ n
  | 0, _ => rfl
  | n + 1, f => by
    rw [shannon, adadNand_ikhtar, adadNand_rafa, adadNand_rafa, Nat.pow_succ]
    have h1 := shannon_adad n (fun x => f (ilhaq true x))
    have h2 := shannon_adad n (fun x => f (ilhaq false x))
    simp only [adadNand] at *
    omega

/-! ## ٣. مترجمُ DNF -/

/-- التعييناتُ كلُّها في ‎n‎ مدخلًا، معدودة. -/
def kull : (n : Nat) → List (Fin n → Bool)
  | 0 => [fun i => i.elim0]
  | n + 1 => (kull n).flatMap (fun x => [ilhaq false x, ilhaq true x])

/-- كلُّ تعيينٍ في `kull`. -/
theorem mem_kull : ∀ (n : Nat) (x : Fin n → Bool), x ∈ kull n
  | 0, x => by
    have : x = (fun i => i.elim0) := by funext i; exact i.elim0
    rw [this]; exact List.mem_singleton_self _
  | n + 1, x => by
    rw [kull, List.mem_flatMap]
    refine ⟨fun i => x i.succ, mem_kull n _, ?_⟩
    cases h : x 0
    · exact List.mem_cons.mpr (Or.inl (by rw [← h]; exact (ilhaq_ras x).symm))
    · exact List.mem_cons.mpr (Or.inr (List.mem_singleton.mpr (by rw [← h]; exact (ilhaq_ras x).symm)))

/-- حرفُ التعيين ‎a‎ في المدخل ‎i‎: المدخلُ أو نفيُه. -/
def harf {n : Nat} (a : Fin n → Bool) (i : Fin n) : Ibara n :=
  if a i then madkhal i else la (madkhal i)

theorem qayyim_harf {n : Nat} (a : Fin n → Bool) (i : Fin n) (x : Fin n → Bool) :
    (harf a i).qayyim x = (x i == a i) := by
  unfold harf
  cases ha : a i <;> cases hx : x i <;> simp [qayyim_la, qayyim, hx]

/-- عطفُ حروفٍ على قائمةِ مداخل. -/
def haddQaima {n : Nat} (a : Fin n → Bool) (l : List (Fin n)) : Ibara n :=
  l.foldr (fun i acc => wa (harf a i) acc) (thabit true)

theorem qayyim_haddQaima {n : Nat} (a : Fin n → Bool) (x : Fin n → Bool) :
    ∀ l : List (Fin n), (haddQaima a l).qayyim x = l.all (fun i => x i == a i)
  | [] => rfl
  | i :: is => by
    simp only [haddQaima, List.foldr_cons] at *
    rw [qayyim_wa, qayyim_harf, List.all_cons]
    have := qayyim_haddQaima a x is
    simp only [haddQaima] at this
    rw [this]

/-- الحدُّ الذي يصدق عند التعيين ‎a‎ وحده. -/
def hadd {n : Nat} (a : Fin n → Bool) : Ibara n := haddQaima a (List.finRange n)

theorem hadd_iff {n : Nat} (a x : Fin n → Bool) : (hadd a).qayyim x = true ↔ x = a := by
  rw [hadd, qayyim_haddQaima, List.all_eq_true]
  constructor
  · intro h; funext i; have := h i (List.mem_finRange i); simpa using this
  · intro h i _; rw [h]; simp

/-- فصلُ حدودٍ على قائمة تعيينات. -/
def fasl {n : Nat} (L : List (Fin n → Bool)) : Ibara n :=
  L.foldr (fun a acc => aw (hadd a) acc) (thabit false)

theorem qayyim_fasl {n : Nat} (x : Fin n → Bool) :
    ∀ L : List (Fin n → Bool), (fasl L).qayyim x = L.any (fun a => (hadd a).qayyim x)
  | [] => rfl
  | a :: as => by
    simp only [fasl, List.foldr_cons] at *
    rw [qayyim_aw, List.any_cons]
    have := qayyim_fasl x as
    simp only [fasl] at this
    rw [this]

/-- DNF: فصلُ حدود التعيينات التي تصدق فيها الدالّة. -/
def dnf (n : Nat) (f : (Fin n → Bool) → Bool) : Ibara n := fasl ((kull n).filter f)

/-- صحّةُ DNF: لكلّ ‎n‎ وكلّ دالّة وكلّ تعيين. -/
theorem dnf_sahih (n : Nat) (f : (Fin n → Bool) → Bool) (x : Fin n → Bool) : (dnf n f).qayyim x = f x := by
  rw [Bool.eq_iff_iff, dnf, qayyim_fasl, List.any_eq_true]
  constructor
  · rintro ⟨a, ha, hx⟩
    rw [hadd_iff] at hx
    rw [List.mem_filter] at ha
    rw [hx]; exact ha.2
  · intro h
    exact ⟨x, List.mem_filter.mpr ⟨mem_kull n x, h⟩, (hadd_iff x x).mpr rfl⟩

/-- حجمُ شجرة DNF على مدخلٍ واحد: المدخلُ 9 عقد، ونفيُه 13 (شاهد؛ الحسابُ باليد من التعريف في `tahaqquq/test_bitat.py`). -/
theorem dnf_adad_shahid : (dnf 1 fun x => x 0).adadNand = 9 ∧ (dnf 1 fun x => !x 0).adadNand = 13 := by decide

/-- المترجمان متّفقان في التقييم، لكلّ دالّةٍ وتعيين. -/
theorem shannon_dnf (n : Nat) (f : (Fin n → Bool) → Bool) (x : Fin n → Bool) :
    (shannon n f).qayyim x = (dnf n f).qayyim x := by
  rw [shannon_sahih, dnf_sahih]

/-! ## ٤. المخارجُ المتعدّدة -/

/-- برنامجٌ: تعبيرٌ لكلّ مخرج. -/
abbrev Barnamaj (n m : Nat) := Fin m → Ibara n

/-- تقييمُ البرنامج: متّجهُ المخارج. -/
def qayyimB {n m : Nat} (p : Barnamaj n m) (x : Fin n → Bool) : Fin m → Bool := fun j => (p j).qayyim x

/-- ترجمةُ دالّةٍ متعدّدةِ المخارج بـ Shannon لكلّ مخرج. -/
def tarjim {n m : Nat} (f : (Fin n → Bool) → (Fin m → Bool)) : Barnamaj n m :=
  fun j => shannon n (fun x => f x j)

theorem tarjim_sahih {n m : Nat} (f : (Fin n → Bool) → (Fin m → Bool)) (x : Fin n → Bool) :
    qayyimB (tarjim f) x = f x := by
  funext j; exact shannon_sahih n _ x

/-- الاكتمال: لكلّ ‎n، m‎ (ومنه الصفر) ولكلّ ‎f : {0,1}ⁿ → {0,1}ᵐ‎ برنامجٌ يحسبها. -/
theorem kamal (n m : Nat) (f : (Fin n → Bool) → (Fin m → Bool)) : ∃ p : Barnamaj n m, ∀ x, qayyimB p x = f x :=
  ⟨tarjim f, tarjim_sahih f⟩

/-! ## ٥. حارسُ الخليّة شجرةَ NAND -/

/-- البتّاتُ السبعةُ قائمةً بترتيب مداخلها. -/
def qaimaBitat (x : Fin 7 → Bool) : List Bool := (List.finRange 7).map x

/-- الدالّةُ: أهذه البتّاتُ السبعةُ خليّة؟ -/
def hirasaF (x : Fin 7 → Bool) : Bool := decide (Nizam.Bitat.qima (qaimaBitat x) < 116)

/-- حارسُ الخليّة تعبيرَ NAND. -/
def hirasaKhaliya : Ibara 7 := shannon 7 hirasaF

/-- الحارسُ يقبل البتّاتِ إذا وفقط إذا قبلها فكُّ الخليّة `minBitat7`، لكلّ تعيين. -/
theorem hirasaKhaliya_sahih (x : Fin 7 → Bool) :
    hirasaKhaliya.qayyim x = (Nizam.Bitat.minBitat7 (qaimaBitat x)).isSome := by
  rw [hirasaKhaliya, shannon_sahih, hirasaF, Nizam.Bitat.minBitat7]
  have hl : (qaimaBitat x).length = 7 := by simp [qaimaBitat]
  by_cases h : Nizam.Bitat.qima (qaimaBitat x) < 116
  · rw [dite_eq_left (show (qaimaBitat x).length = 7 ∧ Nizam.Bitat.qima (qaimaBitat x) < 116 from ⟨hl, h⟩)]
    simp [h]
  · rw [dite_eq_right (fun hh : (qaimaBitat x).length = 7 ∧ Nizam.Bitat.qima (qaimaBitat x) < 116 => h hh.2)]
    simp [h]

/-- عددُ عُقَد شجرة الحارس 508، من `shannon_adad` (‎4·2⁷ − 4‎). -/
theorem hirasaKhaliya_adad : hirasaKhaliya.adadNand = 508 := by
  have := shannon_adad 7 hirasaF
  rw [hirasaKhaliya]; omega

end Nizam.Nand
