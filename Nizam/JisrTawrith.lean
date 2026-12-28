import Nizam.JabrTadriji
import Madlul.NaqsWiratha
import Nizam.Bitat

/-!
# جسرا التوريث والترقيع، وإغلاقُ سلّم SLGE من البتّات إلى الجملة

**الطلب** (رسالةُ المالك 2026-12-27، 18:15 بتوقيت عمّان): صدرُها برنامجٌ ألصقه، أوّلُه
«اكمل ربط المبرهنات الـ١٤٤٧ المتبقية في شجرة Lean واحسب الليف لكل مبرهنة واكتشف المقدمات الناقصة وأثبت جسور الربط من الباينري إلى المخارج
والحروف والحركات و١١٦ ثم المقاطع الستة بجبر تدريجي يحفظ المعرفة السابقة ويمنع الدور …»،
وفيه مسوّدةُ البنّاء لمبرهنتَي `bridge_no_inheritance` و`bridge_no_patch` من جوابه قبلها (ألصقها بنصّها)، وآخرُها قولُه:
«المطلوب منك البرهان على الاكتمال والاغلاق الجبري التام وان تكتب البرهان وفق افضل الممارسات ليكون اساس ابحث بكل ما تم برهانه واكب البرهان الجامع».
والتصميمُ وتعييناتُه قرارُ البنّاء، والوثيقةُ `hawkama/الإغلاق_الجبري.md`.

## ما يُبنى هنا

كلُّ مبرهنةٍ هنا **تركيبٌ على ما بُرهن قبلها بأسمائه**، لا برهانٌ من الصفر — وليفُها (المبرهناتُ التي يستعملها برهانُها) يُستخرج من
النواة بـ `tahaqquq/lif_mubarhanat.py` ويفحصه `tahaqquq/test_jisr_tawrith.py`.

### ١. على السلّم العامّ (`Nizam.JabrTadriji.Sullam`، لكلّ سلّم)

- `wa_U`، `kull_U`، `inqita_yasad` (**الانقطاعُ يصعد انقطاعًا**): إن لم يمنع قانونُ الطبقة، ولم يمتنع جزء، وانقطع جزءٌ («لا حكم»)،
  فالوحدةُ «لا حكم» — لا تُرخَّص ولا تُمنع. هذا هو **مرورُ شهادة الانقطاع** إلى العقدة التالية بحالها.
- `inqita_la_yurakhkhas`: جزءٌ منقطعٌ يمنع ترخيصَ الكلّ (ولا يجعله ممتنعًا).
- `bridge_no_inheritance` — **منعُ التوريث** على طبقةٍ واحدة، أربعةُ أشطر: (أ) المنعُ يصعد (`rukhsa_N_iff`)؛ (ب) الانقطاعُ يصعد انقطاعًا
  (`inqita_yasad`)؛ (ج) **لا توريثَ نزولًا**: قانونُ الطبقة الأعلى وأجزاؤها لا يغيّران ترخيصَ ما تحتها (`rukhsa_mahalli`) — وهو **منعُ الدور**:
  ترخيصُ الطبقة n يُحسب ممّا في الطبقات ≤ n وحدها؛ (د) **لا قفز**: ترخيصُ الكلّ يستلزم أجزاءً غيرَ خاليةٍ كلُّها مرخَّصة (`rukhsa_P_iff`).
- `jisr_amud` — العمودُ على أيّ عمق k (`nazil`): لا قفزٌ (`nazil_murakhkhas`)، والمنعُ يصعد (`nazil_mani`)، والانقطاعُ في أيّ عمقٍ
  يمنع الترخيصَ فوقه.
- `iqfal_qubul` — **الإغلاق**: ما يقبله الجبرُ من المقترَح مغلقٌ تحت القبول (`qubul (qubul l) = qubul l`)، فلا يزيد المقترِحُ على
  ما رخّصه الجبرُ شيئًا بتكرار العرض (مع `mem_qubul`، `qubul_salim`، `qubul_juz` القائمة).

### ٢. على شجرة الوراثة (`Madlul.NaqsWiratha`)

- `bridge_no_patch` — **منعُ الترقيع**، ثلاثةُ أشطر: (أ) تغييرُ فصلِ عقدةٍ ليست على مسار التعلّق لا يغيّر قيمةَ الخاصّة (`hifz_kharij`)؛
  (ب) لا قيمةَ على المسار إلّا بصاحبٍ عليه يحملها بعينها (`la_tasarrub`)؛ (ج) مسارٌ كلُّه «لا حكم» يبقى «لا حكم» (`la_ikhtira`).
- `naqs_yasad` — **Δ يصعد**: ما في Δ على المسار الممدود بآبائه كان في Δ على المسار قبل المدّ؛ و`naqs_la_yusqat_illa_bi_malik`:
  لا يسقط شيءٌ من Δ بمدّ المسار إلّا بصاحبٍ له في الآباء. فشهادةُ الانقطاع تمرّ صعودًا بحالها، ولا يُغلقها إلّا شاهدٌ أصليّ (`naqs_qat`).

### ٣. على سلّم SLGE: من البتّات إلى الجملة

- `khaliya_bitat`: الخانةُ المرخَّصة حاملُها دون 29 وحالتُها دون 4، ومخرجُ حاملها مرخَّص (الطبقة 0)، ورقمُها دون 116 (`cell_range`)
  يفكّه `cellDec` إليها (`cell_dec_enc`)، ولرقمها سبعةُ بتّاتٍ يفكّها `minBitat7` إليه (`khaliya7_length`، `minBitat7_khaliya7`).
- `maqta_khalaya`: المقطعُ المرخَّص صحيحٌ بالترميز و`AlifOK`، ونوعُه من الستّة، ورقمُه يُفكّ إليه (`syl_dec_enc`)، وخاناتُه غيرُ
  خاليةٍ كلُّها مرخَّصة.
- `iqfal_slge` — **الجامعة**: لكلّ جملة: (١) ثنائيّةٌ (مرخَّصةٌ أو ممتنعة، `thunaiya`)؛ (٢) مرخَّصةٌ إذا وفقط إذا قبلها قانونُ الجملة ولم تخلُ
  وكلماتُها كلُّها مرخَّصة (`rukhsa_P_iff`)؛ (٣) وإن رُخِّصت فكلُّ كلمةٍ يقبلها قانونُ الوقف ولا تخلو، وكلُّ مقطعٍ فيها من الستّة ويُفكّ رقمُه،
  وكلُّ خانةٍ فيه حاملُها دون 29 وحالتُها دون 4 ومخرجُها مرخَّصٌ ورقمُها دون 116 يُفكّ إليها ولها سبعةُ بتّاتٍ تُفكّ إليه.

## الوسم

بالمعيار الموحَّد في `Nizam/Asas.lean`: 15 مبرهنة، مسلّماتُها من الثلاث (`#print axioms` في Audit.lean):
- لكلّ (12): `wa_U`، `kull_U`، `inqita_yasad`، `inqita_la_yurakhkhas`، `bridge_no_inheritance`، `jisr_amud`، `iqfal_qubul`،
  `bridge_no_patch`، `naqs_yasad`، `naqs_la_yusqat_illa_bi_malik`، `khaliya_bitat`، `maqta_khalaya`، `iqfal_slge` — وثلاثٌ منها
  (`bridge_no_inheritance`، `jisr_amud`، `bridge_no_patch`) جمعٌ مسمًّى لمبرهناتٍ قائمة، معلَن.
- ولا شيءَ على الشاهد في هذا الملفّ: شواهدُ الأداة (`jabr --iqfal`) يفحصها `tahaqquq/test_jisr_tawrith.py` بتوقّعاتٍ باليد.

والقطعةُ بنيةٌ على أحكامٍ قائمة لا حكمٌ من مصدر، فعدُّها خارج الضابط المجمَّد (البند 2أ) قراءةُ البنّاء تنتظر إمضاءَ المالك.

## حدُّه

- «الاكتمالُ والإغلاقُ» هنا اكتمالُ الجبر وإغلاقُه: ثنائيّةُ الحكم على طبقات الدالّ، وصعودُ المنع والانقطاع، ومحلّيّةُ الترخيص، وإغلاقُ
  القبول، والتقابلُ من البتّات إلى الخانة ومن الرقم إلى المقطع. **لا شيءَ هنا مبرهَنٌ على اللغة** (الدستور م17): المبرهناتُ على آلات
  المالك في `SLGE/` كما هي.
- الانقطاعُ يصعد انقطاعًا على طبقةٍ واحدة (`inqita_yasad`)؛ وعلى عمقٍ k لم يُبرهَن إلّا أنّه يمنع الترخيص (`jisr_amud` الشطر الثالث)،
  لأنّ صعودَه انقطاعًا يحتاج شرطَي القانون والإخوة في كلّ طبقةٍ بين الموضعين.
- `bridge_no_patch` على `qimaMasar` (قيمةُ خاصّةٍ واحدة)، و`naqs_yasad` على `naqsMasar` (Δ لقسم)؛ ولم يُوصل سلّمُ `Sullam` بشجرة
  الوراثة في مبرهنةٍ واحدة: الأوّلُ على `Phi.K3` والثانيةُ على `Tayin.Qima`، والجسرُ بينهما تعيينٌ لم يُبنَ.
- ليس هنا استنفادُ 1C و2C و3C و4C ولا أدوارُ الحوامل ولا جبرُ الزوائد ولا الاشتقاقُ والميزانُ والتركيب — وما في المستودع منها بأسمائه
  في الوثيقة (`kamil3`، `wilada`، `root3`–`root5`، `HisabJadhr`، `Awzan/`).
- و«المبرهناتُ الـ١٤٤٧ المتبقية» في صدر الرسالة لا مصدرَ لها في المستودع ولا في جلسة البنّاء (بُحث عنها بالأداة)؛ وما عُدّ بالأداة
  في الوثيقة: مبرهناتُ الوحدات غيرِ الموظَّفة.

بلا sorry ولا axiom ولا native_decide.
-/

set_option autoImplicit false

namespace Nizam.JisrTawrith

open Nizam.Phi.K3
open Nizam.JabrTadriji

variable {W : Nat → Type}

/-! ## ١. الانقطاعُ يصعد انقطاعًا -/

/-- ربطُ ما ليس ممتنعًا بـ«لا حكم» «لا حكم». -/
theorem wa_U (x : Phi.K3) (hx : x ≠ N) : wa x U = U := by
  cases x with
  | P => rfl
  | N => exact absurd rfl hx
  | U => rfl

/-- ربطُ قائمةٍ لا ممتنعَ فيها وفيها «لا حكم» «لا حكم». -/
theorem kull_U (l : List Phi.K3) (hN : ∀ x ∈ l, x ≠ N) (hU : ∃ x ∈ l, x = U) : kull l = U := by
  have h1 : kull l ≠ P := fun h => by
    obtain ⟨x, hx, hxU⟩ := hU
    have := ((kull_P l).1 h).2 x hx
    rw [hxU] at this
    cases this
  have h2 : kull l ≠ N := fun h => by
    obtain ⟨x, hx, hxN⟩ := (kull_N l).1 h
    exact hN x hx hxN
  cases h : kull l with
  | P => exact absurd h h1
  | N => exact absurd h h2
  | U => rfl

/-- **الانقطاعُ يصعد انقطاعًا:** إن لم يمنع قانونُ الطبقة، ولم يمتنع جزء، وانقطع جزء، فالوحدةُ «لا حكم». -/
theorem inqita_yasad (S : Sullam W) (n : Nat) (u : W (n + 1))
    (hq : S.qanun (n + 1) u ≠ N) (hN : ∀ v ∈ S.ajza n u, rukhsa S n v ≠ N)
    (hU : ∃ v ∈ S.ajza n u, rukhsa S n v = U) : rukhsa S (n + 1) u = U := by
  show wa (S.qanun (n + 1) u) (kull ((S.ajza n u).map (rukhsa S n))) = U
  have hk : kull ((S.ajza n u).map (rukhsa S n)) = U := by
    apply kull_U
    · intro x hx
      obtain ⟨v, hv, rfl⟩ := List.mem_map.1 hx
      exact hN v hv
    · obtain ⟨v, hv, h⟩ := hU
      exact ⟨rukhsa S n v, List.mem_map.2 ⟨v, hv, rfl⟩, h⟩
  rw [hk]
  exact wa_U _ hq

/-- **الانقطاعُ لا يُرخِّص:** جزءٌ «لا حكم» يمنع ترخيصَ الكلّ. -/
theorem inqita_la_yurakhkhas (S : Sullam W) (n : Nat) (u : W (n + 1))
    (hU : ∃ v ∈ S.ajza n u, rukhsa S n v = U) : rukhsa S (n + 1) u ≠ P := fun h => by
  obtain ⟨v, hv, hvU⟩ := hU
  have := ((rukhsa_P_iff S n u).1 h).2.2 v hv
  rw [hvU] at this
  cases this

/-! ## ٢. جسرُ منع التوريث -/

/-- **منعُ التوريث** على طبقةٍ واحدة:
(أ) المنعُ يصعد؛ (ب) الانقطاعُ يصعد انقطاعًا؛ (ج) لا توريثَ نزولًا — سلّمٌ آخر يوافق هذا في قوانين الطبقات ≤ n وأجزاءِ ما تحتها
يوافقه في ترخيص الطبقة n كلِّها، فلا يقرأ قانونُ الطبقة الأعلى في ترخيص ما تحته (وهو منعُ الدور)؛ (د) لا قفز — الكلُّ المرخَّص أجزاؤه
غيرُ خاليةٍ وكلُّها مرخَّصة. -/
theorem bridge_no_inheritance (S : Sullam W) (n : Nat) (u : W (n + 1)) :
    ((∃ v ∈ S.ajza n u, rukhsa S n v = N) → rukhsa S (n + 1) u = N) ∧
    (S.qanun (n + 1) u ≠ N → (∀ v ∈ S.ajza n u, rukhsa S n v ≠ N) →
      (∃ v ∈ S.ajza n u, rukhsa S n v = U) → rukhsa S (n + 1) u = U) ∧
    (∀ T : Sullam W, (∀ m ≤ n, S.qanun m = T.qanun m) → (∀ m < n, S.ajza m = T.ajza m) →
      ∀ v : W n, rukhsa S n v = rukhsa T n v) ∧
    (rukhsa S (n + 1) u = P → S.ajza n u ≠ [] ∧ ∀ v ∈ S.ajza n u, rukhsa S n v = P) :=
  ⟨fun h => (rukhsa_N_iff S n u).2 (Or.inr h),
   inqita_yasad S n u,
   fun T hq ha v => congrFun (rukhsa_mahalli S T n hq ha) v,
   fun h => ((rukhsa_P_iff S n u).1 h).2⟩

/-- **العمود على أيّ عمق:** لا قفز، والمنعُ يصعد، والانقطاعُ في أيّ عمقٍ يمنع الترخيصَ فوقه. -/
theorem jisr_amud (S : Sullam W) (n k : Nat) (u : W (n + k)) :
    (rukhsa S (n + k) u = P → nazil S n k u ≠ [] ∧ ∀ v ∈ nazil S n k u, rukhsa S n v = P) ∧
    ((∃ v ∈ nazil S n k u, rukhsa S n v = N) → rukhsa S (n + k) u = N) ∧
    ((∃ v ∈ nazil S n k u, rukhsa S n v = U) → rukhsa S (n + k) u ≠ P) :=
  ⟨nazil_murakhkhas S n k u, nazil_mani S n k u, fun ⟨v, hv, hvU⟩ h => by
    have := (nazil_murakhkhas S n k u h).2 v hv
    rw [hvU] at this
    cases this⟩

/-- **الإغلاق:** القبولُ من المقترَح مغلقٌ تحت نفسه. -/
theorem iqfal_qubul (S : Sullam W) (n : Nat) (l : List (W n)) : qubul S n (qubul S n l) = qubul S n l := by
  have h : ∀ u ∈ qubul S n l, decide (rukhsa S n u = P) = true :=
    fun u hu => decide_eq_true ((mem_qubul S n l u).1 hu).2
  unfold qubul at h ⊢
  exact List.filter_eq_self.2 h

/-! ## ٣. جسرُ منع الترقيع على شجرة الوراثة -/

section Shajara

open Madlul.Tayin Madlul.Wiratha Madlul.NaqsWiratha

variable {V : Type}

/-- **منعُ الترقيع:** (أ) تغييرُ فصلٍ خارج المسار لا يغيّر شيئًا؛ (ب) لا قيمةَ على المسار بلا صاحبٍ عليه يحملها بعينها؛
(ج) مسارٌ كلُّه «لا حكم» يبقى «لا حكم». -/
theorem bridge_no_patch [DecidableEq V] (fasl : V → Khawass) (x : Khassa) (l : List V) (o : V) (f : Khawass) :
    (o ∉ l → qimaMasar (badal fasl o f) x l = qimaMasar fasl x l) ∧
    (qimaMasar fasl x l ≠ .laHukm → ∃ m ∈ l, qimaOf (fasl m) x = qimaMasar fasl x l) ∧
    ((∀ m ∈ l, qimaOf (fasl m) x = .laHukm) → qimaMasar fasl x l = .laHukm) :=
  ⟨fun ho => hifz_kharij fasl x l o f ho, la_tasarrub fasl x l, la_ikhtira fasl x l⟩

/-- **Δ يصعد:** ما في Δ على المسار الممدود بآبائه `l₂` كان في Δ قبل المدّ. -/
theorem naqs_yasad (fasl : V → Khawass) (q : Qism) (l₁ l₂ : List V) (x : Khassa)
    (h : x ∈ naqsMasar fasl q (l₁ ++ l₂)) : x ∈ naqsMasar fasl q l₁ :=
  (naqs_qat fasl q l₁ l₂ x).2 (Or.inl h)

/-- **لا يسقط من Δ إلّا بصاحب:** ما كان في Δ على المسار وخرج منه بمدّه بآبائه، فله صاحبٌ في الآباء. -/
theorem naqs_la_yusqat_illa_bi_malik (fasl : V → Khawass) (q : Qism) (l₁ l₂ : List V) (x : Khassa)
    (h1 : x ∈ naqsMasar fasl q l₁) (h2 : x ∉ naqsMasar fasl q (l₁ ++ l₂)) : ∃ m, malik fasl x l₂ = some m := by
  rcases (naqs_qat fasl q l₁ l₂ x).1 h1 with h | ⟨_, _, hm⟩
  · exact absurd h h2
  · exact hm

end Shajara

/-! ## ٤. سلّم SLGE: من البتّات إلى الجملة -/

/-- **الخانة:** المرخَّصةُ حاملُها دون 29 وحالتُها دون 4، ومخرجُها مرخَّص، ورقمُها دون 116 يُفكّ إليها، ولرقمها سبعةُ بتّاتٍ تُفكّ إليه. -/
theorem khaliya_bitat (y : Nat × Nat) (h : rukhsa slge 1 y = P) :
    y.1 < 29 ∧ y.2 < 4 ∧ rukhsa slge 0 (SLGE.carrierDec y.1) = P ∧
    SLGE.cellEnc y.1 y.2 < 116 ∧ SLGE.cellDec (SLGE.cellEnc y.1 y.2) = y ∧
    ∃ k : Fin 116, k.val = SLGE.cellEnc y.1 y.2 ∧ (Bitat.khaliya7 k).length = 7 ∧
      Bitat.minBitat7 (Bitat.khaliya7 k) = some k := by
  obtain ⟨c, s⟩ := y
  have hb : c < 29 ∧ s < 4 := by
    by_cases hc : c < 29 ∧ s < 4
    · exact hc
    · have e : rukhsa slge 1 (c, s) = if c < 29 ∧ s < 4 then P else N := rukhsa_khaliya (c, s)
      rw [h, ite_eq_right hc] at e
      cases e
  have h0 : rukhsa slge 0 (SLGE.carrierDec c) = P :=
    ((rukhsa_P_iff slge 0 (c, s)).1 h).2.2 (SLGE.carrierDec c)
      (by show SLGE.carrierDec c ∈ [SLGE.carrierDec c]; exact List.mem_singleton.2 rfl)
  exact ⟨hb.1, hb.2, h0, SLGE.cell_range c s hb.1 hb.2, SLGE.cell_dec_enc c s hb.2,
    ⟨SLGE.cellEnc c s, SLGE.cell_range c s hb.1 hb.2⟩, rfl, Bitat.khaliya7_length _, Bitat.minBitat7_khaliya7 _⟩

/-- **المقطع:** المرخَّصُ صحيحٌ بالترميز و`AlifOK`، ونوعُه من الستّة، ورقمُه يُفكّ إليه، وخاناتُه غيرُ خاليةٍ كلُّها مرخَّصة. -/
theorem maqta_khalaya (x : SLGE.Syl) (h : rukhsa slge 2 x = P) :
    SLGE.Valid x ∧ SLGE.Law.AlifOK x ∧ x.1 < 6 ∧ SLGE.sylDec (SLGE.sylEnc x) = x ∧
    SLGE.cellsOf x ≠ [] ∧ ∀ y ∈ SLGE.cellsOf x, rukhsa slge 1 y = P := by
  have hv := (rukhsa_maqta_P x).1 h
  obtain ⟨_, hne, hall⟩ := (rukhsa_P_iff slge 1 x).1 h
  have h6 : x.1 < 6 := hv.1.1
  exact ⟨hv.1, hv.2, h6, SLGE.syl_dec_enc x hv.1, hne, hall⟩

/-- **الجامعة على سلّم SLGE:** الجملةُ ثنائيّةُ الحكم؛ ومرخَّصةٌ إذا وفقط إذا قبلها قانونُها ولم تخلُ وكلماتُها مرخَّصة؛ وإن رُخِّصت
فكلُّ كلمةٍ فيها يقبلها قانونُ الوقف ولا تخلو، وكلُّ مقطعٍ فيها من الستّة ويُفكّ رقمُه، وكلُّ خانةٍ فيه حاملُها دون 29 وحالتُها دون 4
ومخرجُها مرخَّصٌ ورقمُها دون 116 يُفكّ إليها ولها سبعةُ بتّاتٍ تُفكّ إليه. -/
theorem iqfal_slge (s : List (List SLGE.Syl)) :
    (rukhsa slge 4 s = P ∨ rukhsa slge 4 s = N) ∧
    (rukhsa slge 4 s = P ↔ jumlaOK s = true ∧ s ≠ [] ∧ ∀ w ∈ s, rukhsa slge 3 w = P) ∧
    (rukhsa slge 4 s = P → ∀ w ∈ s, kalimaOK w = true ∧ w ≠ [] ∧
      ∀ x ∈ w, SLGE.Valid x ∧ SLGE.Law.AlifOK x ∧ x.1 < 6 ∧ SLGE.sylDec (SLGE.sylEnc x) = x ∧
        SLGE.cellsOf x ≠ [] ∧ ∀ y ∈ SLGE.cellsOf x,
          y.1 < 29 ∧ y.2 < 4 ∧ rukhsa slge 0 (SLGE.carrierDec y.1) = P ∧
          SLGE.cellEnc y.1 y.2 < 116 ∧ SLGE.cellDec (SLGE.cellEnc y.1 y.2) = y ∧
          ∃ k : Fin 116, k.val = SLGE.cellEnc y.1 y.2 ∧ (Bitat.khaliya7 k).length = 7 ∧
            Bitat.minBitat7 (Bitat.khaliya7 k) = some k) := by
  have e : rukhsa slge 4 s = P ↔
      (if jumlaOK s then P else N) = P ∧ s ≠ [] ∧ ∀ w ∈ s, rukhsa slge 3 w = P :=
    rukhsa_P_iff slge 3 s
  rw [ite_P] at e
  refine ⟨?_, e, fun h w hw => ?_⟩
  · have hU := thunaiya 4 (by decide) s
    cases hr : rukhsa slge 4 s with
    | P => exact Or.inl rfl
    | N => exact Or.inr rfl
    | U => exact absurd hr hU
  · have hw3 := (e.1 h).2.2 w hw
    obtain ⟨hk, hne, _⟩ := (rukhsa_kalima w).1 hw3
    have hx2 := ((rukhsa_P_iff slge 2 w).1 hw3).2.2
    refine ⟨hk, hne, fun x hx => ?_⟩
    obtain ⟨hv, ha, h6, hdec, hcne, hcells⟩ := maqta_khalaya x (hx2 x hx)
    exact ⟨hv, ha, h6, hdec, hcne, fun y hy => khaliya_bitat y (hcells y hy)⟩

end Nizam.JisrTawrith
