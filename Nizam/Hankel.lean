import SLGE.Law
import Nizam.HankelJadwal

/-!
# مصفوفةُ هانكل المرخَّصة: صفوفُ اللغة وأصنافُ الآلة، والشاهدُ على كلّ خلاف

قولُ المالك في الجلسة (2026-12-23، 01:43 بتوقيت عمّان):
«المطلوب من ايجاد ابتكار رياضي من المنهجية يستطيع كشف نمط رياضي في اوزان علام لكشف استقراء انماط lean واستنتج المنطق الرياضي والدوال ويمكنك اختبار الهندسة العكسية للوصول للمنطق الرياضي انت خبير ادرس الاحتمالات»
ثمّ (07:19) أعاد من جواب البنّاء «تجربة مصفوفة هانكل على علّام ما زال ينتظر جوابك.» وزاد «موافق»؛ وسؤالُ البنّاء قبله: أن يبدأ ببرهان
هانكل في Lean وبتجربة الأداة على شبكةٍ صغيرة في فرعٍ جديد. والتصميمُ وتعييناتُه قرارُ البنّاء.

**الفكرة.** دالّةُ قبولٍ `f` على السلاسل (قانونٌ في Lean، أو حكمُ شبكةٍ عصبيّة على السلسلة) لها مصفوفةُ هانكل: صفُّ البادئة `u`
الدالّةُ `v ↦ f (u ++ v)` (`saff`). وبادئتان بصفٍّ واحد لا تفرّق بينهما لاحقة، فهما حالةٌ واحدة في أصغر آلةٍ تحسب `f`
(Myhill–Nerode). فمن مخرج الصندوق الأسود وحده تُستخرج حالاتُه، وتُقابَل بأصناف آلة Lean.

**ما يُبرهَن هنا.**
* §١ عامّ، لكلّ آلةٍ ودالّة: بادئتان إلى حالةٍ واحدة صفُّهما واحد (`saff_min_hala`)، فصفّان مختلفان حالتان مختلفتان
  (`hala_mukhtalifa`): كلُّ آلةٍ تحسب `f` فيها من الحالات بعدد الصفوف المتمايزة على الأقلّ.
* §٢ عامّ، لكلّ دالّتين `f` و`g` (النموذجُ والقانون): الفصلُ على لواحق الاختبار يستلزم اختلافَ الصفّين (`yufarriq_saff`)؛ وإن وافق
  `f` `g` على خانات المصفوفة فقسمتاهما واحدة (`ittifaq`)؛ **وكلُّ اختلافٍ في القسمة شاهدُه كلمةٌ بعينها يخالف فيها `f` `g`**
  (`khilaf_shahid`: فصلٌ زائد؛ `damj_shahid`: دمجٌ ناقص؛ `farq_shahid`). فلا «نمطَ جديدًا» في حكم القبول الثنائيّ بلا كلمةٍ مسمّاة
  يُسأل عنها؛ والأنماطُ التي لا تغيّر القبول (مقاديرُ الاحتمال) خارج هذا الملفّ.
* §٣ شهادةُ الجدول، لكلّ جدولٍ (`Jadwal`) تمرّ فحوصُه الأربعة (`Sahih`): الصنفُ تكافؤٌ يحفظه الانتقالُ والقبول (`takafu`)،
  واللواحقُ تفرّق بين كلّ صنفين (`fasl`)، فـ**صفّا بادئتين سواءٌ إذا وفقط إذا كان صنفا حالتيهما واحدًا** (`saff_iff`)؛ وكلُّ بادئةٍ
  صنفُها من المبلوغ (`mablugh_lt`)، فصفُّها صفُّ كلمةٍ من كلمات الجدول (`saff_kalimat`) وصفوفُ كلمات الجدول متمايزة
  (`kalimat_mutamayiza`): عددُ صفوف هانكل المتمايزة عددُ الأصناف المبلوغة بالضبط.
* §٤ على قانون Mashru (`SLGE.Law.δ`)، والجدولُ مولَّدٌ (`Nizam/HankelJadwal.lean`، `scripts/bina_hankel.py`) والفحوصُ بـ decide في
  النواة: الكلمةُ موقوفًا عليها **55** صفًّا (`adad_waqf`)، والكلمةُ في الوصل **54** (`adad_wasl`)، والجملةُ بالحدّ **83** (`adad_jumla`).
  ولغةُ الكلمة هنا على الرموز كلِّها، وما ليس خانةً (≥ 116) إلى الممتنع (`khatwa`)؛ وهي لغةُ `SLGE.Law.run` على سلاسل الخانات
  (`runK_run`)، والجملةُ `SLGE.Law.δ` بعينها (`khatwa_117`).
* §٥ النموذجُ أمام القانون: كلُّ فصلٍ يفصله نموذجٌ بين بادئتين من صنفٍ واحد في القانون، أو دمجٍ بين صنفين، كلمةٌ يخالف فيها
  القانون (`fasl_zaid_khilaf`، `damj_naqis_khilaf`).

**حدُّه.** الأصنافُ هنا أصنافُ لغة القبول (نيرود)، وهي غيرُ أصناف الحساب الصنفيّ في `SLGE.Law.HisabKalima` (ثلاثةَ عشرَ، للعدّ
بالوزن): تلك تكافؤُ عدٍّ وهذه تكافؤُ لغة. ولا شيء هنا عن شبكةٍ بعينها: الدالّةُ `f` معامل. و«الصفّ» دالّةٌ على اللواحق كلِّها، والأداةُ
تقيس على لواحق الجدول وحدها (وهي تكفي للقانون بـ`fasl`، ولا تكفي لنموذجٍ مجهول).

**التعيين (البنّاء):** تسميةُ القطعة «مصفوفة هانكل المرخَّصة»؛ وعدُّها خارج الضابط المجمَّد (2أ) لأنّها بنيةٌ على آلة القانون القائمة
لا حكمٌ على تركيبٍ من مصدر — قراءةٌ تنتظر إمضاءَ المالك.

المبرهنات بالمعيار الموحَّد (`Nizam/Asas.lean`): لكلّ 21 (`saff_append`، `runA_append`، `saff_min_hala`، `hala_mukhtalifa`، `yufarriq_saff`،
`ittifaq`، `farq_shahid`، `khatwa_lt`، `run_lt`، `takafu_khatwa`، `takafu`، `tawqi_mum`، `fasl`، `saff_iff`، `mablugh_lt`، `saff_kalimat`،
`kalimat_mutamayiza`، `runK_run`، `khatwa_117`، `fasl_zaid_khilaf`، `damj_naqis_khilaf`)، وتعريفيّة 2 (`khilaf_shahid`، `damj_shahid`)،
وعلى الشاهد 6 (`sahih_waqf`، `sahih_wasl`، `sahih_jumla` بـ decide في النواة؛ و`adad_waqf`، `adad_wasl`، `adad_jumla` بها ثمّ نقلٍ
بمبرهنات §٣ — خارجَ حرف المعيار، معلَن).
-/

namespace Nizam.Hankel

/-! ## ١. الصفُّ والآلة -/

section Amm
variable {α σ : Type}

/-- صفُّ البادئة `u` في مصفوفة هانكل للدالّة `f`. -/
def saff (f : List α → Bool) (u : List α) : List α → Bool := fun v => f (u ++ v)

theorem saff_append (f : List α → Bool) (u w v : List α) : saff f (u ++ w) v = saff f u (w ++ v) := by
  simp only [saff, List.append_assoc]

/-- تشغيلُ آلةٍ بانتقالها على سلسلة. -/
def runA (δ : σ → α → σ) : σ → List α → σ
  | q, [] => q
  | q, a :: w => runA δ (δ q a) w

theorem runA_append (δ : σ → α → σ) (q : σ) (u v : List α) : runA δ q (u ++ v) = runA δ (runA δ q u) v := by
  induction u generalizing q with
  | nil => rfl
  | cons a u ih => simp only [List.cons_append, runA, ih]

/-- اللغةُ التي تحسبها الآلةُ من ابتدائها بدالّة قبولها. -/
def lugha (δ : σ → α → σ) (F : σ → Bool) (q0 : σ) : List α → Bool := fun u => F (runA δ q0 u)

/-- بادئتان إلى حالةٍ واحدة صفُّهما واحد. -/
theorem saff_min_hala (δ : σ → α → σ) (F : σ → Bool) (q0 : σ) {u u' : List α}
    (h : runA δ q0 u = runA δ q0 u') : saff (lugha δ F q0) u = saff (lugha δ F q0) u' := by
  funext v
  simp only [saff, lugha, runA_append, h]

/-- صفّان مختلفان حالتان مختلفتان: الآلةُ التي تحسب اللغة لا تقلّ حالاتُها عن الصفوف المتمايزة. -/
theorem hala_mukhtalifa (δ : σ → α → σ) (F : σ → Bool) (q0 : σ) {u u' : List α}
    (h : saff (lugha δ F q0) u ≠ saff (lugha δ F q0) u') : runA δ q0 u ≠ runA δ q0 u' :=
  fun e => h (saff_min_hala δ F q0 e)

/-! ## ٢. الفصلُ على لواحق الاختبار، والشاهدُ على الخلاف -/

/-- تفرّق لاحقةٌ من `S` بين البادئتين عند `f`. -/
def yufarriq (f : List α → Bool) (S : List (List α)) (u u' : List α) : Bool :=
  S.any fun v => f (u ++ v) != f (u' ++ v)

theorem yufarriq_saff {f : List α → Bool} {S : List (List α)} {u u' : List α}
    (h : yufarriq f S u u' = true) : saff f u ≠ saff f u' := by
  obtain ⟨v, _, hv⟩ := List.any_eq_true.mp h
  intro e
  have := congrFun e v
  simp only [saff] at this
  simp [this] at hv

/-- إن وافق النموذجُ القانونَ على خانات البادئتين فقسمتاهما عليهما واحدة. -/
theorem ittifaq {f g : List α → Bool} {S : List (List α)} {u u' : List α}
    (h : ∀ v ∈ S, f (u ++ v) = g (u ++ v)) (h' : ∀ v ∈ S, f (u' ++ v) = g (u' ++ v)) :
    yufarriq f S u u' = yufarriq g S u u' := by
  unfold yufarriq
  induction S with
  | nil => rfl
  | cons v S ih =>
    simp only [List.any_cons]
    rw [h v (List.mem_cons_self ..), h' v (List.mem_cons_self ..),
      ih (fun x hx => h x (List.mem_cons_of_mem _ hx)) (fun x hx => h' x (List.mem_cons_of_mem _ hx))]

/-- **فصلٌ زائد:** `f` يفرّق باللاحقة `v` و`g` لا يفرّق؛ فإحدى الكلمتين يخالف فيها `f` `g`. -/
theorem khilaf_shahid {f g : List α → Bool} {u u' v : List α}
    (hf : f (u ++ v) ≠ f (u' ++ v)) (hg : g (u ++ v) = g (u' ++ v)) :
    f (u ++ v) ≠ g (u ++ v) ∨ f (u' ++ v) ≠ g (u' ++ v) := by
  by_cases h : f (u ++ v) = g (u ++ v)
  · exact Or.inr (fun h' => hf (by rw [h, hg, h']))
  · exact Or.inl h

/-- **دمجٌ ناقص:** `f` لا يفرّق باللاحقة `v` و`g` يفرّق؛ فإحدى الكلمتين يخالف فيها `f` `g`. -/
theorem damj_shahid {f g : List α → Bool} {u u' v : List α}
    (hf : f (u ++ v) = f (u' ++ v)) (hg : g (u ++ v) ≠ g (u' ++ v)) :
    f (u ++ v) ≠ g (u ++ v) ∨ f (u' ++ v) ≠ g (u' ++ v) := by
  by_cases h : f (u ++ v) = g (u ++ v)
  · exact Or.inr (fun h' => hg (by rw [← h, hf, h']))
  · exact Or.inl h

/-- كلُّ اختلافٍ بين القسمتين على `S` شاهدُه لاحقةٌ من `S` وكلمةٌ يخالف فيها `f` `g`. -/
theorem farq_shahid {f g : List α → Bool} {S : List (List α)} {u u' : List α}
    (h : yufarriq f S u u' ≠ yufarriq g S u u') :
    ∃ v ∈ S, f (u ++ v) ≠ g (u ++ v) ∨ f (u' ++ v) ≠ g (u' ++ v) := by
  apply Classical.byContradiction
  intro hn
  apply h
  apply ittifaq
  · intro v hv
    apply Classical.byContradiction
    intro hne
    exact hn ⟨v, hv, Or.inl hne⟩
  · intro v hv
    apply Classical.byContradiction
    intro hne
    exact hn ⟨v, hv, Or.inr hne⟩

end Amm

/-! ## ٣. شهادةُ الجدول -/

/-- جدولُ هانكل لآلةٍ حالاتُها أعدادٌ دون 97 ورموزُها أعداد: الانتقالُ والقبول، وصنفُ كلّ حالة، وممثِّلُ كلّ صنف، وعددُ المبلوغ،
وكلماتُ المبلوغ، ولواحقُ الفصل. -/
structure Jadwal where
  δ : Nat → Nat → Nat
  F : Nat → Bool
  sinf : List Nat
  mum : List Nat
  mablugh : Nat
  kalimat : List (List Nat)
  lawahiq : List (List Nat)

namespace Jadwal
variable (J : Jadwal)

def sinfOf (q : Nat) : Nat := J.sinf.getD q 0
def mumOf (c : Nat) : Nat := J.mum.getD c 0
def K : Nat := J.mum.length
abbrev run : Nat → List Nat → Nat := runA J.δ
/-- توقيعُ الحالة على لواحق الفصل. -/
def tawqi (q : Nat) : List Bool := J.lawahiq.map fun v => J.F (J.run q v)

/-- فحصُ الحالة `q`: صنفُها دون العدد، وممثِّلُه حالةٌ من صنفها بقبولها، والانتقالُ من الاثنين على كلّ رمزٍ دون 117 إلى صنفٍ واحد
وإلى حالةٍ دون 97. -/
def shartHala (q : Nat) : Bool :=
  J.sinfOf q < J.K && J.mumOf (J.sinfOf q) < 97 && J.sinfOf (J.mumOf (J.sinfOf q)) == J.sinfOf q &&
  J.F q == J.F (J.mumOf (J.sinfOf q)) &&
  (List.range 117).all fun a => J.δ q a < 97 && J.sinfOf (J.δ q a) == J.sinfOf (J.δ (J.mumOf (J.sinfOf q)) a)

/-- فحصُ الصنف `c`: توقيعُ ممثِّله يخالف توقيعَ ممثِّل كلّ صنفٍ غيرِه. -/
def shartFasl (c : Nat) : Bool :=
  (List.range J.K).all fun c' => c == c' || J.tawqi (J.mumOf c) != J.tawqi (J.mumOf c')

/-- فحصُ الصنف المبلوغ `c`: الانتقالُ من ممثِّله على كلّ رمزٍ دون 117 إلى صنفٍ مبلوغ. -/
def shartMablugh (c : Nat) : Bool :=
  (List.range 117).all fun a => J.sinfOf (J.δ (J.mumOf c) a) < J.mablugh

/-- **صحّةُ الجدول:** فحوصُه الأربعة، وشرطا الآلة خارج الأبجديّة. -/
structure Sahih : Prop where
  halat : (List.range 97).all J.shartHala = true
  fasl : (List.range J.K).all J.shartFasl = true
  mablugh : (J.sinfOf 0 < J.mablugh && J.sinfOf 96 < J.mablugh && (List.range J.mablugh).all J.shartMablugh) = true
  kalimat : (J.kalimat.map fun u => J.sinfOf (J.run 0 u)) = List.range J.mablugh
  kharij : ∀ q a, 117 ≤ a → J.δ q a = 96

variable {J}

private theorem hala_fields (h : J.Sahih) {q : Nat} (hq : q < 97) :
    J.sinfOf q < J.K ∧ J.mumOf (J.sinfOf q) < 97 ∧ J.sinfOf (J.mumOf (J.sinfOf q)) = J.sinfOf q ∧
    J.F q = J.F (J.mumOf (J.sinfOf q)) ∧
    ∀ a, a < 117 → J.δ q a < 97 ∧ J.sinfOf (J.δ q a) = J.sinfOf (J.δ (J.mumOf (J.sinfOf q)) a) := by
  have := List.all_eq_true.mp h.halat q (List.mem_range.mpr hq)
  simp only [shartHala, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, List.all_eq_true, List.mem_range] at this
  obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := this
  exact ⟨h1, h2, h3, h4, h5⟩

theorem khatwa_lt (h : J.Sahih) {q : Nat} (hq : q < 97) (a : Nat) : J.δ q a < 97 := by
  by_cases ha : a < 117
  · exact ((hala_fields h hq).2.2.2.2 a ha).1
  · rw [h.kharij q a (by omega)]; omega

theorem run_lt (h : J.Sahih) {q : Nat} (hq : q < 97) (w : List Nat) : J.run q w < 97 := by
  induction w generalizing q with
  | nil => exact hq
  | cons a w ih => exact ih (khatwa_lt h hq a)

/-- حالتان من صنفٍ واحد قبولُهما واحد، والانتقالُ منهما على كلّ رمزٍ إلى صنفٍ واحد. -/
theorem takafu_khatwa (h : J.Sahih) {q q' : Nat} (hq : q < 97) (hq' : q' < 97) (e : J.sinfOf q = J.sinfOf q') :
    J.F q = J.F q' ∧ ∀ a, J.sinfOf (J.δ q a) = J.sinfOf (J.δ q' a) := by
  obtain ⟨_, _, _, f1, t1⟩ := hala_fields h hq
  obtain ⟨_, _, _, f2, t2⟩ := hala_fields h hq'
  refine ⟨by rw [f1, f2, e], fun a => ?_⟩
  by_cases ha : a < 117
  · rw [(t1 a ha).2, (t2 a ha).2, e]
  · rw [h.kharij q a (by omega), h.kharij q' a (by omega)]

/-- **التكافؤ:** حالتان من صنفٍ واحد لا تفرّق بينهما سلسلة. -/
theorem takafu (h : J.Sahih) {q q' : Nat} (hq : q < 97) (hq' : q' < 97) (e : J.sinfOf q = J.sinfOf q') (w : List Nat) :
    J.F (J.run q w) = J.F (J.run q' w) := by
  induction w generalizing q q' with
  | nil => exact (takafu_khatwa h hq hq' e).1
  | cons a w ih => exact ih (khatwa_lt h hq a) (khatwa_lt h hq' a) ((takafu_khatwa h hq hq' e).2 a)

/-- توقيعُ الحالة توقيعُ ممثِّل صنفها. -/
theorem tawqi_mum (h : J.Sahih) {q : Nat} (hq : q < 97) : J.tawqi (J.mumOf (J.sinfOf q)) = J.tawqi q := by
  obtain ⟨_, m, s, _, _⟩ := hala_fields h hq
  unfold tawqi
  exact List.map_eq_map_iff.mpr fun v _ => takafu h m hq s v

/-- **الفصل:** حالتان لا تفرّق بينهما سلسلةٌ صنفُهما واحد. -/
theorem fasl (h : J.Sahih) {q q' : Nat} (hq : q < 97) (hq' : q' < 97)
    (e : ∀ w, J.F (J.run q w) = J.F (J.run q' w)) : J.sinfOf q = J.sinfOf q' := by
  have k1 := (hala_fields h hq).1
  have k2 := (hala_fields h hq').1
  have t : J.tawqi (J.mumOf (J.sinfOf q)) = J.tawqi (J.mumOf (J.sinfOf q')) := by
    rw [tawqi_mum h hq, tawqi_mum h hq']
    unfold tawqi
    exact List.map_eq_map_iff.mpr fun v _ => e v
  have := List.all_eq_true.mp (List.all_eq_true.mp h.fasl _ (List.mem_range.mpr k1)) _ (List.mem_range.mpr k2)
  simp only [Bool.or_eq_true, beq_iff_eq, bne_iff_ne, ne_eq] at this
  rcases this with e' | ne
  · exact e'
  · exact absurd t ne

/-- لغةُ الجدول من الابتداء. -/
def lughaJ (J : Jadwal) : List Nat → Bool := lugha J.δ J.F 0

/-- **صفّا بادئتين سواءٌ إذا وفقط إذا كان صنفا حالتيهما واحدًا.** -/
theorem saff_iff (h : J.Sahih) (u u' : List Nat) :
    saff J.lughaJ u = saff J.lughaJ u' ↔ J.sinfOf (J.run 0 u) = J.sinfOf (J.run 0 u') := by
  have l0 : (0 : Nat) < 97 := by omega
  constructor
  · intro e
    apply fasl h (run_lt h l0 u) (run_lt h l0 u')
    intro w
    have := congrFun e w
    simpa only [saff, lughaJ, lugha, runA_append] using this
  · intro e
    funext w
    simp only [saff, lughaJ, lugha, runA_append]
    exact takafu h (run_lt h l0 u) (run_lt h l0 u') e w

private theorem mablugh_fields (h : J.Sahih) :
    J.sinfOf 0 < J.mablugh ∧ J.sinfOf 96 < J.mablugh ∧
    ∀ c, c < J.mablugh → ∀ a, a < 117 → J.sinfOf (J.δ (J.mumOf c) a) < J.mablugh := by
  have := h.mablugh
  simp only [shartMablugh, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, List.mem_range] at this
  exact ⟨this.1.1, this.1.2, this.2⟩

/-- صنفُ كلّ بادئةٍ من المبلوغ. -/
theorem mablugh_lt (h : J.Sahih) (u : List Nat) : J.sinfOf (J.run 0 u) < J.mablugh := by
  obtain ⟨m0, m96, mc⟩ := mablugh_fields h
  have gen : ∀ (w : List Nat) (q : Nat), q < 97 → J.sinfOf q < J.mablugh → J.sinfOf (J.run q w) < J.mablugh := by
    intro w
    induction w with
    | nil => intro q _ hs; exact hs
    | cons a w ih =>
      intro q hq hs
      apply ih _ (khatwa_lt h hq a)
      by_cases ha : a < 117
      · rw [((hala_fields h hq).2.2.2.2 a ha).2]
        exact mc _ hs a ha
      · rw [h.kharij q a (by omega)]; exact m96
  exact gen u 0 (by omega) m0

private theorem kalimat_sinf (h : J.Sahih) {i : Nat} {w : List Nat} (hw : J.kalimat[i]? = some w) :
    J.sinfOf (J.run 0 w) = i ∧ i < J.mablugh := by
  have e := congrArg (fun l => l[i]?) h.kalimat
  simp only [List.getElem?_map, hw, Option.map_some] at e
  have hi : i < J.mablugh := by
    apply Classical.byContradiction
    intro hn
    rw [List.getElem?_eq_none (by simp only [List.length_range]; omega)] at e
    cases e
  rw [List.getElem?_range hi] at e
  exact ⟨Option.some.inj e, hi⟩

/-- صفُّ كلّ بادئةٍ صفُّ كلمةٍ من كلمات الجدول. -/
theorem saff_kalimat (h : J.Sahih) (u : List Nat) :
    ∃ i w, i < J.mablugh ∧ J.kalimat[i]? = some w ∧ saff J.lughaJ u = saff J.lughaJ w := by
  have hi := mablugh_lt h u
  have hl : J.kalimat.length = J.mablugh := by
    have := congrArg List.length h.kalimat
    simpa only [List.length_map, List.length_range] using this
  have hlt : J.sinfOf (J.run 0 u) < J.kalimat.length := by omega
  refine ⟨_, J.kalimat[J.sinfOf (J.run 0 u)], hi, List.getElem?_eq_getElem hlt, ?_⟩
  rw [saff_iff h]
  exact (kalimat_sinf h (List.getElem?_eq_getElem hlt)).1.symm

/-- صفوفُ كلمات الجدول متمايزة. -/
theorem kalimat_mutamayiza (h : J.Sahih) {i j : Nat} {w w' : List Nat} (hw : J.kalimat[i]? = some w)
    (hw' : J.kalimat[j]? = some w') (ne : i ≠ j) : saff J.lughaJ w ≠ saff J.lughaJ w' := by
  intro e
  rw [saff_iff h, (kalimat_sinf h hw).1, (kalimat_sinf h hw').1] at e
  exact ne e

end Jadwal

/-! ## ٤. قانونُ Mashru -/

open SLGE

/-- انتقالُ القانون على أبجديّةٍ من `A` رمزًا: ما ليس منها إلى الممتنع. -/
def khatwa (A : Nat) (q a : Nat) : Nat := if a < A then Law.δ q a else 96

theorem khatwa_117 (q a : Nat) : khatwa 117 q a = Law.δ q a := by
  unfold khatwa
  split
  · rfl
  · unfold Law.δ
    rw [if_pos (Or.inr (by omega))]

/-- على سلاسل الخانات، آلةُ الكلمة هنا هي `SLGE.Law.run`. -/
theorem runK_run (q : Nat) (u : List Nat) (h : ∀ a ∈ u, a < 116) : runA (khatwa 116) q u = Law.run q u := by
  induction u generalizing q with
  | nil => rfl
  | cons a u ih =>
    have ha : a < 116 := h a (List.mem_cons_self ..)
    simp only [runA, Law.run, khatwa, if_pos ha]
    exact ih _ fun x hx => h x (List.mem_cons_of_mem _ hx)

open HankelJadwal

/-- الكلمةُ موقوفًا عليها. -/
def jadwalW : Jadwal := ⟨khatwa 116, Law.Fwaqf, sinfW, mumaththilW, mablughW, kalimatW, lawahiqW⟩
/-- الكلمةُ في الوصل. -/
def jadwalL : Jadwal := ⟨khatwa 116, Law.Fwasl, sinfL, mumaththilL, mablughL, kalimatL, lawahiqL⟩
/-- الجملةُ بالحدّ. -/
def jadwalJ : Jadwal := ⟨khatwa 117, Law.Fwaqf, sinfJ, mumaththilJ, mablughJ, kalimatJ, lawahiqJ⟩

private theorem kharij_khatwa (A : Nat) (hA : A ≤ 117) (q a : Nat) (h : 117 ≤ a) : khatwa A q a = 96 := by
  unfold khatwa
  rw [if_neg (by omega)]

theorem sahih_waqf : jadwalW.Sahih :=
  ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, kharij_khatwa 116 (by omega)⟩

theorem sahih_wasl : jadwalL.Sahih :=
  ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, kharij_khatwa 116 (by omega)⟩

theorem sahih_jumla : jadwalJ.Sahih :=
  ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, kharij_khatwa 117 (by omega)⟩

/-- **صفوفُ هانكل للكلمة موقوفًا عليها 55 بالضبط:** كلُّ بادئةٍ صفُّها صفُّ إحدى الكلمات الخمس والخمسين، وصفوفُها متمايزة. -/
theorem adad_waqf :
    kalimatW.length = 55 ∧
    (∀ u, ∃ (i : Nat) (w : List Nat), i < 55 ∧ kalimatW[i]? = some w ∧ saff jadwalW.lughaJ u = saff jadwalW.lughaJ w) ∧
    (∀ (i j : Nat) (w w' : List Nat), kalimatW[i]? = some w → kalimatW[j]? = some w' → i ≠ j →
      saff jadwalW.lughaJ w ≠ saff jadwalW.lughaJ w') :=
  ⟨by decide +kernel, fun u => Jadwal.saff_kalimat sahih_waqf u,
    fun _ _ _ _ hw hw' ne => Jadwal.kalimat_mutamayiza sahih_waqf hw hw' ne⟩

/-- **صفوفُ هانكل للكلمة في الوصل 54 بالضبط.** -/
theorem adad_wasl :
    kalimatL.length = 54 ∧
    (∀ u, ∃ (i : Nat) (w : List Nat), i < 54 ∧ kalimatL[i]? = some w ∧ saff jadwalL.lughaJ u = saff jadwalL.lughaJ w) ∧
    (∀ (i j : Nat) (w w' : List Nat), kalimatL[i]? = some w → kalimatL[j]? = some w' → i ≠ j →
      saff jadwalL.lughaJ w ≠ saff jadwalL.lughaJ w') :=
  ⟨by decide +kernel, fun u => Jadwal.saff_kalimat sahih_wasl u,
    fun _ _ _ _ hw hw' ne => Jadwal.kalimat_mutamayiza sahih_wasl hw hw' ne⟩

/-- **صفوفُ هانكل للجملة بالحدّ 83 بالضبط.** -/
theorem adad_jumla :
    kalimatJ.length = 83 ∧
    (∀ u, ∃ (i : Nat) (w : List Nat), i < 83 ∧ kalimatJ[i]? = some w ∧ saff jadwalJ.lughaJ u = saff jadwalJ.lughaJ w) ∧
    (∀ (i j : Nat) (w w' : List Nat), kalimatJ[i]? = some w → kalimatJ[j]? = some w' → i ≠ j →
      saff jadwalJ.lughaJ w ≠ saff jadwalJ.lughaJ w') :=
  ⟨by decide +kernel, fun u => Jadwal.saff_kalimat sahih_jumla u,
    fun _ _ _ _ hw hw' ne => Jadwal.kalimat_mutamayiza sahih_jumla hw hw' ne⟩

/-! ## ٥. النموذجُ أمام القانون -/

/-- **فصلٌ زائد خلافٌ مسمّى:** نموذجٌ `f` يفرّق باللاحقة `v` بين بادئتين صنفُ حالتيهما في القانون واحد؛ فإحدى الكلمتين يخالف
فيها `f` القانون. -/
theorem fasl_zaid_khilaf {J : Jadwal} (h : J.Sahih) (f : List Nat → Bool) {u u' v : List Nat}
    (e : J.sinfOf (J.run 0 u) = J.sinfOf (J.run 0 u')) (hf : f (u ++ v) ≠ f (u' ++ v)) :
    f (u ++ v) ≠ J.lughaJ (u ++ v) ∨ f (u' ++ v) ≠ J.lughaJ (u' ++ v) :=
  khilaf_shahid hf (congrFun ((Jadwal.saff_iff h u u').mpr e) v)

/-- **دمجٌ ناقص خلافٌ مسمّى:** نموذجٌ `f` لا تفرّق لاحقةٌ عنده بين بادئتين صنفا حالتيهما في القانون مختلفان؛ فللقانون لاحقةٌ
تفرّق، وإحدى كلمتيها يخالف فيها `f` القانون. -/
theorem damj_naqis_khilaf {J : Jadwal} (h : J.Sahih) (f : List Nat → Bool) {u u' : List Nat}
    (ne : J.sinfOf (J.run 0 u) ≠ J.sinfOf (J.run 0 u')) (hf : saff f u = saff f u') :
    ∃ v, f (u ++ v) ≠ J.lughaJ (u ++ v) ∨ f (u' ++ v) ≠ J.lughaJ (u' ++ v) := by
  have hs : saff J.lughaJ u ≠ saff J.lughaJ u' := fun e => ne ((Jadwal.saff_iff h u u').mp e)
  apply Classical.byContradiction
  intro hn
  apply hs
  funext v
  have a1 : f (u ++ v) = J.lughaJ (u ++ v) := Classical.byContradiction fun x => hn ⟨v, Or.inl x⟩
  have a2 : f (u' ++ v) = J.lughaJ (u' ++ v) := Classical.byContradiction fun x => hn ⟨v, Or.inr x⟩
  have := congrFun hf v
  simp only [saff] at this ⊢
  rw [← a1, ← a2, this]

end Nizam.Hankel
