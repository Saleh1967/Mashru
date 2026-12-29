import Nizam.Kifaya
import Madlul.Shabaka

/-!
# التغييرُ المعرفيُّ المرخَّص المحسوب: ما تزيده الواقعةُ وما يُسقطه السحب، على كلّ قاعدةٍ من `Aql/Qaida.lean`

**الطلب.** المالك (2026-12-29، 08:09 بتوقيت عمّان؛ لفظُه ووقتُه من ملخّص الجلسة بعد ضغطها)، ومعه مرفقٌ عنوانُه «نظام المحرف المحسوب: من الحدث إلى القابلية الأنطولوجية»:
«حدث وثيقة البرهان بعد تطوير المعرفة المحسوبة التطوير نتيجة تحليل المرفق بعمق وحساب الأثر على mashru»
والتصميمُ قرارُ البنّاء. والمرفقُ يسمّي مخرجَ النظام «التغيير المعرفي» ‎`ΔK(e,p)`‎ دالّةً في الحدث ونمطه وحدهما، ويشترط لكلّ إضافةٍ شهادةً مستقلّة، ولا مبرهنةَ فيه.
والقطعةُ تسبق مرحلتَها في خطّة المشروع: اكتمالُ الفاحص والإغلاقُ المحسوب والسحبُ إعادةَ حسابٍ مكتوبةٌ في المرحلة ج٨، والخطّةُ تقول: «ولا تبدأ مرحلةٌ قبل قبول ما قبلها، إلّا بقرارك.» (`hawkama/خطة_الجبر_يقود.md` §٤). وقدّمها البنّاءُ
بقراره على قراءته لهذا الطلب، والطلبُ لا يذكر الخطّة؛ فعُرض التقديمُ على المالك، ودُمجت القطعةُ بقرار المالك (2026-12-29، 22:15 بتوقيت عمّان: «موافق على الدمج»).
ونقدُ صيغه بأمثلتها في `Nizam/TaghyirBurhan.lean`، وحسابُ الأثر على جداول المشروع في `Nizam/AtharTaghyir.lean`، والوثيقةُ `hawkama/المعرفة_المحسوبة_المرخصة.md`.

**النطاق.** قاعدةٌ `q` بقوانينَ منتهية، وأصولٌ `A` أيًّا كانت، وواقعةٌ `W` شواهدُها قضايا تُضاف أصولًا. و«الحال» ما ترخّصه القاعدةُ من الأصول (`Qaida.Murakhkhas`):
- **الحالُ** أصغرُ مغلقٍ يحوي الأصول (`hal_asghar`، `hal_mughlaq`)، رتيبةٌ مستقرّة (`hal_ratib`، `hal_mustaqirr`)، ولكلّ مرخَّصٍ سندٌ منتهٍ (`sanad_muntahi`).
- **التغييرُ** `taghyir` ما رُخّص بعد الواقعة ولم يكن مرخَّصًا قبلها. فهو دالّةٌ في الحال والواقعة: تكفي الحالُ (`taghyir_min_alhal`)، ولا تكفي الواقعةُ وحدها إن كان فيها ما لا
  يُرخَّص بلا أصل (`la_dalla_min_alwaqia`)، ولا تزيد ثانيةً ما بقيت في الأصول (`tikrar`). ولا إضافةَ بلا شاهدٍ جديدٍ من الواقعة (`shahid_jadid`)، ولا تغييرَ إذا وفقط إذا كان كلُّ شاهدٍ مرخَّصًا من قبل
  (`la_taghyir_iff`)، ولكلّ إضافةٍ شهادةٌ منتهيةٌ فيها شاهدٌ جديد (`shahadat_idafa`). وإن رُخّصت مقدّماتُ قانونٍ كلُّها أو كانت في الواقعة، ولم تكن نتيجتُه مرخَّصةً، فهي منه (`sadd_alnaqs`)؛
  وما في مقدّمات كلّ قانونٍ يُنتجه قضيّةٌ بعينها لا تزيده واقعةٌ إلّا وهو فيها، أو تلك القضيّةُ مرخَّصةٌ بعدها (`bawwaba_lazima`). وتغييرُ واقعتين تغييرُ الأولى ثمّ تغييرُ الثانية
  في الحال بعد الأولى، بلا تكرار (`taaqub`، `taaqub_munfasil`)، ولا يتبع الترتيب (`tartib_sawa`).
- **وهو الحدُّ الأدنى المكتمل** (`adna_mukammil`): يُغلق ما كان على الواقعة، وكلُّ زيادةٍ تُغلقه عليها تحويه.
- **والسحبُ** لا يرخّص جديدًا (`sahb_la_yuhdith`)، ويبقى ما له سندٌ منتهٍ لا يمسّ المسحوب وحده (`baqi_iff`، `saqit_iff`). وسحبُ أقوال الواقعة يُسقط ما زادته على سائر الأصول بعينه إن لم يكن
  شيءٌ منها أصلًا بغيرها (`irtijaa`)، ويعيد الحالَ التي بغيرها إذا وفقط إذا كان كلُّ ما هو أصلٌ منها بغيرها مرخَّصًا ممّا بقي (`irtijaa_iff`)، وقد لا يكون (`irtijaa_shart`). **وسحبُها باسمها**
  لا يحتاج إلى شرطٍ على القول (`irtijaa_bihuwiyya`، عقبَ إيداعها)، وهو كأنّها لم تقع مهما أُودع أو سُحب أو طُرح بعدها، إن كان الاسمُ جديدًا ولم يُودَع به ثانيةً (`kaan_lam_taqa`). وسحبُ أيّ اسمٍ من أيّ سجلٍّ
  يُسقط بعينه ما كان يزيده ما بقي مودَعًا به لو أُودع آخرًا على سائر السجلّ (`saqit_ism`).
- **وأدنى ما يُحفظ** (بنظام `Nizam/Jada.lean` وكفاية `Nizam/Kifaya.lean`): للنموّ وحده الحالُ (`mutakafi_numuw`، `dhakira_numuw`)؛ وللنموّ والسحب بالقول الأصولُ أنفسُها في كلّ قاعدةٍ
  لا قانونَ فيها بلا مقدّمة (`mutakafi_numuwSahb`، `dhakira_sahb`)، ولا يصحّ في غيرها (`mutakafi_shart`)؛ وللنموّ والسحب بالأسماء لكلّ اسمٍ حالُ ما أُودع به وحده، في كلّ قاعدة
  (`mutakafi_bism`، `dhakira_bism`)؛ وللأعمال الثلاثة معًا، إيداعٍ باسمٍ وسحبِ أسماءٍ وطرحِ أقوال، الإيداعاتُ أنفسُها بأسمائها في كلّ قاعدةٍ لا قانونَ فيها بلا مقدّمة (`mutakafi_kull`، `dhakira_kull`).
- **والحسابُ** على أصولٍ منتهية: `hisab` هو الترخيصُ بعينه وسلسلتُه يقبلها الفاحص (`mem_hisab`، `hisab_shahada`)، ومنه التغييرُ والساقطُ قائمتين (`mem_taghyirL`، `mem_saqitL`)، ومن السجلّ
  بأسمائه الساقطُ بسحب اسم (`daftar_amal`، `mem_saqitIsm`)، وشهادةٌ مختصرةٌ لكلّ مرخَّص (`shahada_maqbula`). **والفاحصُ تامّ** (`fahis_tamm`): كلُّ مرخَّصٍ له سلسلةٌ يقبلها `Qaida.fahs`، وكان المبرهنُ
  في المشروع سلامتَه لا تمامَه (وأقربُه قبولُ سلسلةِ قانونٍ واحدٍ مقدّماتُه أصول: `Jisr.QawaidSitta.silsila_maqbula`، `Nizam.QawaidB.maqbul_silsila`). فلكلّ إضافةٍ أصولٌ منتهيةٌ فيها من الواقعة شاهدٌ جديد، وسلسلةٌ عليها وحدها يقبلها الفاحص (`shahadat_idafa_maqbula`).
- **وإيداعُ قانونٍ أو سحبُه تغييرٌ في الأصول** (`qanun_waqia`): بمفتاحٍ لكلّ قانون، فكلُّ ما سبق يصدق عليه.

**أقربُ الموجود في المشروع**، وليس في شيءٍ منه تغييرُ حالٍ بواقعةٍ على قاعدةٍ من `Aql/Qaida.lean`: `Aql.NizamMarifi` (العقدُ الناظم: القاعدةُ والفاحصُ نفسُهما، وأصولُه ما رتبتُه صفرٌ
وسندُه مودَعٌ في سجلّه لا أيُّ أصول؛ ووصلُه في `Nizam/AtharTaghyir.lean`)، و`Madlul.NaqsWiratha` (على سلسلة وراثةٍ: `badal` تبديلُ خواصّ عقدة، وأثرُه `taghyir_malik`، وسحبُها `sahb`، وردُّها
`radd_yuid`، و`la_tasarrub` فيه بمعنًى آخر: قيمةٌ مبتوتةٌ قيمةُ عقدةٍ في المسار؛ و«Δ» فيه نقصُ غايةٍ عن حالٍ لا ما تزيده واقعة؛ ولا مبرهنةَ تصل الملفّين)، و`Nabt.SemanticInference`
(رتابةٌ، ولا نتيجةَ بلا واقعة، وسحبُ شهادةٍ قديمة) و`Nabt.LexicalGraph.completed_exact` (إغلاقٌ محسوبٌ على لغتها)، و`Madlul.TasisDalala.iqfal_iff`، و`Madlul.Shabaka.murakhkhas_salim`
(بها `hal_asghar`)، و`Nizam.Iisal` و`Aql.TafkirMuharrik.sahb_*` (سحبٌ في نموذجين بأعيانهما)، و`Aql.Waqi.numuw_la_yunzil`.

**حدُّه.** (أ) الأصولُ يقرّرها مُدخِلُها: المبرهناتُ تقول ما يلزم عنها، لا أنّها صادقة. (ب) القوانينُ موجبةٌ كلُّها: لا قانونَ يُثبت من غياب، فالزيادةُ لا تُسقط شيئًا، وما يُنقض بخبرٍ
جديدٍ يُسحب باسمه. (ج) لا زمنَ في الواقعة غيرُ ترتيب ورودها. (د) الوقودُ في `hisab` عددُ القوانين، والحسابُ على القوائم؛ وزمنُه في `hawkama/المعرفة_المحسوبة_المرخصة.md` §٧؛ ومسحةُ الجدول المرتَّب في
`Nizam/AtharTaghyir.lean`. (هـ) الذاكرةُ الدنيا على أصولٍ وسجلّاتٍ أيًّا كانت؛ ولم تُحسب سعةٌ بالخانات.

المبرهنات 59 بالمعيار الموحَّد (`Nizam/Asas.lean`): 55 لكلّ، و3 تعريفيّة (`hal_mughlaq`، `taaqub_munfasil`، `khutwa_halat`)، و1 وجودٌ بمثالٍ مبنيّ (`irtijaa_shart`).
وعدُّها خارج الضابط المجمَّد (بنيةٌ لا حكمٌ على تركيبٍ من مصدر) قراءةُ البنّاء تنتظر إمضاءَ المالك.
-/

namespace Nizam.TaghyirMarifi

open _root_.Qaida

variable {P : Type}

/-! ## ٠. الأصولُ والوقائع -/

/-- أصولٌ زيدت عليها واقعة. -/
def jam (A W : P → Prop) (p : P) : Prop := A p ∨ W p

/-- أصولٌ سُحبت منها واقعة. -/
def tarh (A W : P → Prop) (p : P) : Prop := A p ∧ ¬ W p

/-- لا أصلَ. -/
def khali (_ : P) : Prop := False

/-- قولٌ مغلقٌ تحت القاعدة: ما ثبتت فيه مقدّماتُ قانونٍ ثبتت نتيجتُه. -/
def Mughlaq (q : Qaida P) (S : P → Prop) : Prop := ∀ r ∈ q.qawanin, (∀ m ∈ r.muqaddimat, S m) → S r.natija

/-! ## ١. الحال: المرخَّصُ من الأصول، وهو أصغرُ مغلقٍ يحويها -/

/-- **رتيبة:** أصولٌ أكثر لا ترخّص أقلّ. -/
theorem hal_ratib {q : Qaida P} {A B : P → Prop} (h : ∀ p, A p → B p) {p : P} (hp : Murakhkhas q A p) :
    Murakhkhas q B p := by
  induction hp with
  | asl ha => exact .asl (h _ ha)
  | qanun r hr _ ih => exact .qanun r hr ih

theorem hal_mughlaq (q : Qaida P) (A : P → Prop) : Mughlaq q (Murakhkhas q A) := fun r hr h => .qanun r hr h

/-- **أصغرُ مغلقٍ يحوي الأصول** (هي `murakhkhas_salim` في الشبكة، مقروءةً على كلّ مغلق). -/
theorem hal_asghar {q : Qaida P} {A S : P → Prop} (hA : ∀ p, A p → S p) (hS : Mughlaq q S) :
    ∀ p, Murakhkhas q A p → S p := Madlul.Shabaka.murakhkhas_salim q A S hA hS

/-- **مستقرّة:** ما رُخّص من المرخَّص مرخَّصٌ من الأصول. -/
theorem hal_mustaqirr (q : Qaida P) (A : P → Prop) (p : P) : Murakhkhas q (Murakhkhas q A) p ↔ Murakhkhas q A p :=
  ⟨hal_asghar (fun _ h => h) (hal_mughlaq q A) p, .asl⟩

/-- **والحالُ تكفي للنموّ:** ما يُرخَّص بعد الواقعة من الحال هو ما يُرخَّص بعدها من الأصول. -/
theorem hal_takfi (q : Qaida P) (A W : P → Prop) (p : P) :
    Murakhkhas q (jam (Murakhkhas q A) W) p ↔ Murakhkhas q (jam A W) p := by
  constructor
  · refine hal_asghar (fun x hx => ?_) (hal_mughlaq q _) p
    rcases hx with hx | hx
    · exact hal_ratib (fun _ => Or.inl) hx
    · exact .asl (Or.inr hx)
  · exact hal_ratib fun x hx => hx.elim (fun h => Or.inl (.asl h)) Or.inr

/-- **سندٌ منتهٍ:** كلُّ مرخَّصٍ ترخّصه أصولٌ منتهيةُ العدد. -/
theorem sanad_muntahi {q : Qaida P} {A : P → Prop} {p : P} (h : Murakhkhas q A p) :
    ∃ L : List P, (∀ x ∈ L, A x) ∧ Murakhkhas q (· ∈ L) p := by
  induction h with
  | asl ha => rename_i x; exact ⟨[x], by simpa using ha, .asl (by simp)⟩
  | qanun r hr _ ih =>
    have key : ∀ M : List P, (∀ m ∈ M, m ∈ r.muqaddimat) →
        ∃ L : List P, (∀ x ∈ L, A x) ∧ ∀ m ∈ M, Murakhkhas q (· ∈ L) m := by
      intro M
      induction M with
      | nil => intro _; exact ⟨[], by simp, by simp⟩
      | cons a M ihM =>
        intro hM
        obtain ⟨L₁, h₁, h₁'⟩ := ih a (hM a (by simp))
        obtain ⟨L₂, h₂, h₂'⟩ := ihM fun m hm => hM m (by simp [hm])
        refine ⟨L₁ ++ L₂, fun x hx => (List.mem_append.1 hx).elim (h₁ x) (h₂ x), fun m hm => ?_⟩
        rcases List.mem_cons.1 hm with rfl | hm
        · exact hal_ratib (fun x hx => List.mem_append.2 (Or.inl hx)) h₁'
        · exact hal_ratib (fun x hx => List.mem_append.2 (Or.inr hx)) (h₂' m hm)
    obtain ⟨L, hL, hL'⟩ := key r.muqaddimat fun _ h => h
    exact ⟨L, hL, .qanun r hr hL'⟩

/-- بلا أصلٍ ولا قانونٍ بلا مقدّمةٍ لا يُرخَّص شيء. -/
theorem khali_la_yurakhkhis {q : Qaida P} (h : ∀ r ∈ q.qawanin, r.muqaddimat ≠ []) (p : P) : ¬ Murakhkhas q khali p := by
  refine hal_asghar (S := fun _ => False) (fun _ h => h) (fun r hr hm => ?_) p
  obtain ⟨m, hm'⟩ := List.exists_mem_of_ne_nil _ (h r hr)
  exact hm m hm'

/-! ## ٢. التغييرُ المعرفيّ -/

/-- **التغييرُ بواقعةٍ في حال:** ما رُخّص بعدها ولم يكن مرخَّصًا قبلها. -/
def taghyir (q : Qaida P) (A W : P → Prop) (p : P) : Prop := Murakhkhas q (jam A W) p ∧ ¬ Murakhkhas q A p

/-- **الساقطُ بسحب:** ما كان مرخَّصًا ولم يبقَ. -/
def saqit (q : Qaida P) (A W : P → Prop) (p : P) : Prop := Murakhkhas q A p ∧ ¬ Murakhkhas q (tarh A W) p

/-- ما يُرخَّص بعد الواقعة هو ما كان، ومعه التغيير. -/
theorem baad_iff (q : Qaida P) (A W : P → Prop) (p : P) :
    Murakhkhas q (jam A W) p ↔ Murakhkhas q A p ∨ taghyir q A W p := by
  constructor
  · intro h
    exact (Classical.em (Murakhkhas q A p)).elim Or.inl fun hn => Or.inr ⟨h, hn⟩
  · exact fun h => h.elim (hal_ratib fun _ => Or.inl) (·.1)

/-- وإذا زيدت الأصولُ `A` حتّى صارت `B` فتغييرُها ما ترخّصه `B` ولم ترخّصه `A`. -/
theorem taghyir_ziyada (q : Qaida P) {A B : P → Prop} (h : ∀ p, A p → B p) (p : P) :
    taghyir q A B p ↔ Murakhkhas q B p ∧ ¬ Murakhkhas q A p := by
  have e : jam A B = B := funext fun x => propext ⟨fun hx => hx.elim (h x) id, Or.inr⟩
  unfold taghyir
  rw [e]

/-- **لا إضافةَ بلا شاهدٍ جديد:** كلُّ تغييرٍ في الواقعة نفسِها منه شاهدٌ لم يكن مرخَّصًا قبلها. -/
theorem shahid_jadid {q : Qaida P} {A W : P → Prop} {p : P} (h : taghyir q A W p) : ∃ w, W w ∧ taghyir q A W w := by
  refine Classical.byContradiction fun hn => h.2 ?_
  refine (hal_mustaqirr q A p).1 (hal_ratib (fun x hx => ?_) h.1)
  refine hx.elim .asl fun hw => Classical.byContradiction fun hx' => hn ⟨x, hw, .asl (Or.inr hw), hx'⟩

/-- **ولا تغييرَ إذا وفقط إذا كان كلُّ شاهدٍ مرخَّصًا من قبل.** -/
theorem la_taghyir_iff (q : Qaida P) (A W : P → Prop) :
    (∀ p, ¬ taghyir q A W p) ↔ ∀ w, W w → Murakhkhas q A w := by
  constructor
  · exact fun h w hw => Classical.byContradiction fun hn => h w ⟨.asl (Or.inr hw), hn⟩
  · intro h p hp
    obtain ⟨w, hw, hw'⟩ := shahid_jadid hp
    exact hw'.2 (h w hw)

/-- **وشهادةُ كلّ إضافةٍ منتهية:** أصولٌ منتهيةٌ ترخّصها، وفيها من الواقعة شاهدٌ لم يكن مرخَّصًا قبلها. -/
theorem shahadat_idafa {q : Qaida P} {A W : P → Prop} {p : P} (h : taghyir q A W p) :
    ∃ L : List P, (∀ x ∈ L, A x ∨ W x) ∧ Murakhkhas q (· ∈ L) p ∧ ∃ w ∈ L, W w ∧ ¬ Murakhkhas q A w := by
  obtain ⟨L, hL, hp⟩ := sanad_muntahi h.1
  refine ⟨L, hL, hp, Classical.byContradiction fun hn => h.2 ?_⟩
  refine (hal_mustaqirr q A p).1 (hal_ratib (fun x hx => ?_) hp)
  exact (hL x hx).elim .asl fun hw => Classical.byContradiction fun hx' => hn ⟨x, hx, hw, hx'⟩

/-- **والتغييرُ يسدّ النقص:** إن كانت كلُّ مقدّمةٍ لقانونٍ مرخَّصةً من قبل أو في الواقعة، ولم تكن النتيجةُ مرخَّصة، فهي من التغيير. -/
theorem sadd_alnaqs {q : Qaida P} {A W : P → Prop} {r : Qanun P} (hr : r ∈ q.qawanin)
    (h : ∀ m ∈ r.muqaddimat, Murakhkhas q A m ∨ W m) (hn : ¬ Murakhkhas q A r.natija) : taghyir q A W r.natija :=
  ⟨.qanun r hr fun m hm => (h m hm).elim (hal_ratib fun _ => Or.inl) fun w => .asl (Or.inr w), hn⟩

/-- **البوّابةُ مقدّمةٌ لازمة:** إن كان في مقدّمات كلّ قانونٍ نتيجتُه `c` قضيّةٌ `n`، فلا تصير `c` من تغيير واقعةٍ إلّا وهي نفسُها في الواقعة، أو `n` مرخَّصةٌ بعدها. -/
theorem bawwaba_lazima {q : Qaida P} {A W : P → Prop} {c n : P} (hq : ∀ r ∈ q.qawanin, r.natija = c → n ∈ r.muqaddimat)
    (h : taghyir q A W c) : W c ∨ Murakhkhas q (jam A W) n := by
  obtain ⟨h1, h2⟩ := h
  generalize hx : c = x at h1
  cases h1 with
  | asl ha => subst hx; exact Or.inl (ha.resolve_left fun ha => h2 (.asl ha))
  | qanun r hr hm => exact Or.inr (hm n (hq r hr hx.symm))

/-- **والتكرارُ لا يزيد ما بقيت الواقعةُ في الأصول.** وإن سُحب منها شيءٌ بينهما فالحكمُ لـ`la_taghyir_iff`: لا تزيد إذا وفقط إذا كان كلُّ شاهدٍ فيها مرخَّصًا ممّا بقي. -/
theorem tikrar (q : Qaida P) (A W : P → Prop) (p : P) : ¬ taghyir q (jam A W) W p :=
  (la_taghyir_iff q (jam A W) W).2 (fun _ hw => .asl (Or.inr hw)) p

/-- **التغييرُ دالّةٌ في الحال والواقعة لا في الواقعة وحدها:** لا دالّةَ في الواقعة تعطيه في كلّ حال، إن كان فيها ما لا يُرخَّص بلا أصل. -/
theorem la_dalla_min_alwaqia {q : Qaida P} {W : P → Prop} (h : ∃ w, W w ∧ ¬ Murakhkhas q khali w) :
    ¬ ∃ f : P → Prop, ∀ (A : P → Prop) (p : P), taghyir q A W p ↔ f p := by
  rintro ⟨f, hf⟩
  obtain ⟨w, hw, hn⟩ := h
  have h1 : f w := (hf khali w).1 ⟨.asl (Or.inr hw), hn⟩
  exact ((hf W w).2 h1).2 (.asl hw)

/-- **والحالُ تكفي للتغيير:** أصولٌ مختلفةٌ بحالٍ واحدة يغيّرها كلُّ واقعةٍ تغييرًا واحدًا. -/
theorem taghyir_min_alhal {q : Qaida P} {A B : P → Prop} (h : ∀ p, Murakhkhas q A p ↔ Murakhkhas q B p) (W : P → Prop) (p : P) :
    taghyir q A W p ↔ taghyir q B W p := by
  have e : Murakhkhas q A = Murakhkhas q B := funext fun p => propext (h p)
  unfold taghyir
  rw [← hal_takfi q A W p, ← hal_takfi q B W p, e]

/-- **التتابع:** تغييرُ واقعتين تغييرُ الأولى ثمّ تغييرُ الثانية في الحال بعد الأولى. -/
theorem taaqub (q : Qaida P) (A W₁ W₂ : P → Prop) (p : P) :
    taghyir q A (jam W₁ W₂) p ↔ taghyir q A W₁ p ∨ taghyir q (jam A W₁) W₂ p := by
  have e : jam (jam A W₁) W₂ = jam A (jam W₁ W₂) := funext fun x => propext or_assoc
  constructor
  · intro h
    refine (Classical.em (Murakhkhas q (jam A W₁) p)).elim (fun h1 => Or.inl ⟨h1, h.2⟩) fun h1 => Or.inr ⟨?_, h1⟩
    rw [e]; exact h.1
  · rintro (h | h)
    · exact ⟨hal_ratib (fun x hx => hx.elim Or.inl fun w => Or.inr (Or.inl w)) h.1, h.2⟩
    · refine ⟨?_, fun hn => h.2 (hal_ratib (fun _ => Or.inl) hn)⟩
      rw [← e]; exact h.1

/-- ولا يُعدّ شيءٌ مرّتين. -/
theorem taaqub_munfasil (q : Qaida P) (A W₁ W₂ : P → Prop) (p : P) :
    ¬ (taghyir q A W₁ p ∧ taghyir q (jam A W₁) W₂ p) := fun h => h.2.2 h.1.1

/-- **والمجموعُ لا يتبع الترتيب.** -/
theorem tartib_sawa (q : Qaida P) (A W₁ W₂ : P → Prop) (p : P) :
    taghyir q A (jam W₁ W₂) p ↔ taghyir q A (jam W₂ W₁) p := by
  have e : jam W₁ W₂ = jam W₂ W₁ := funext fun _ => propext or_comm
  rw [e]

/-- **الحدُّ الأدنى المكتمل:** ما كان ومعه التغييرُ مغلقٌ يحوي الواقعة؛ وكلُّ زيادةٍ تجعل ما كان مغلقًا يحوي الواقعةَ تحوي التغييرَ كلَّه. -/
theorem adna_mukammil (q : Qaida P) (A W : P → Prop) :
    (Mughlaq q (jam (Murakhkhas q A) (taghyir q A W)) ∧ ∀ w, W w → jam (Murakhkhas q A) (taghyir q A W) w) ∧
    ∀ D : P → Prop, Mughlaq q (jam (Murakhkhas q A) D) → (∀ w, W w → jam (Murakhkhas q A) D w) →
      ∀ p, taghyir q A W p → D p := by
  have e : jam (Murakhkhas q A) (taghyir q A W) = Murakhkhas q (jam A W) :=
    funext fun p => propext (baad_iff q A W p).symm
  refine ⟨?_, fun D hD hW p hp => ?_⟩
  · rw [e]; exact ⟨hal_mughlaq q _, fun w hw => .asl (Or.inr hw)⟩
  · have := hal_asghar (S := jam (Murakhkhas q A) D) (fun x hx => hx.elim (fun h => Or.inl (.asl h)) (hW x)) hD p hp.1
    exact this.resolve_left hp.2

/-! ## ٣. السحبُ والردّ -/

/-- **السحبُ لا يرخّص جديدًا.** -/
theorem sahb_la_yuhdith (q : Qaida P) (A W : P → Prop) {p : P} (h : Murakhkhas q (tarh A W) p) : Murakhkhas q A p :=
  hal_ratib (fun _ => And.left) h

/-- **والباقي بعد السحب ما له سندٌ منتهٍ لا يمسّ المسحوب.** -/
theorem baqi_iff (q : Qaida P) (A W : P → Prop) (p : P) :
    Murakhkhas q (tarh A W) p ↔ ∃ L : List P, (∀ x ∈ L, A x ∧ ¬ W x) ∧ Murakhkhas q (· ∈ L) p :=
  ⟨sanad_muntahi, fun ⟨_, hL, h⟩ => hal_ratib hL h⟩

/-- **والساقطُ ما يمسّ المسحوبُ كلَّ سندٍ له.** -/
theorem saqit_iff (q : Qaida P) (A W : P → Prop) (p : P) :
    saqit q A W p ↔ Murakhkhas q A p ∧ ∀ L : List P, (∀ x ∈ L, A x) → Murakhkhas q (· ∈ L) p → ∃ x ∈ L, W x := by
  unfold saqit
  refine and_congr_right fun _ => ?_
  constructor
  · intro h L hL hp
    refine Classical.byContradiction fun hn => h ((baqi_iff q A W p).2 ⟨L, fun x hx => ⟨hL x hx, fun hw => hn ⟨x, hx, hw⟩⟩, hp⟩)
  · intro h hb
    obtain ⟨L, hL, hp⟩ := (baqi_iff q A W p).1 hb
    obtain ⟨x, hx, hw⟩ := h L (fun x hx => (hL x hx).1) hp
    exact (hL x hx).2 hw

/-- **السحبُ بالقول:** إن لم يكن شيءٌ من الواقعة `W` أصلًا بغيرها، فسحبُ أقوالها يعيد الحالَ إلى ما ترخّصه سائرُ الأصول `A`، ويُسقط ما زادته عليها بعينه. -/
theorem irtijaa (q : Qaida P) (A W : P → Prop) (h : ∀ p, A p → ¬ W p) (p : P) :
    (Murakhkhas q (tarh (jam A W) W) p ↔ Murakhkhas q A p) ∧ (saqit q (jam A W) W p ↔ taghyir q A W p) := by
  have e : tarh (jam A W) W = A := funext fun x => propext
    ⟨fun hx => hx.1.resolve_right hx.2, fun hx => ⟨Or.inl hx, h x hx⟩⟩
  unfold saqit taghyir
  rw [e]
  exact ⟨Iff.rfl, Iff.rfl⟩

/-- **ومتى يتمّ الردُّ بالقول:** سحبُ أقوال الواقعة يعيد الحالَ إلى ما ترخّصه سائرُ الأصول إذا وفقط إذا كان كلُّ ما هو أصلٌ منها بغيرها مرخَّصًا ممّا بقي. -/
theorem irtijaa_iff (q : Qaida P) (A W : P → Prop) :
    (∀ p, Murakhkhas q (tarh (jam A W) W) p ↔ Murakhkhas q A p) ↔ ∀ p, A p → W p → Murakhkhas q (tarh A W) p := by
  have e : tarh (jam A W) W = tarh A W := funext fun x => propext
    ⟨fun hx => ⟨hx.1.resolve_right hx.2, hx.2⟩, fun hx => ⟨Or.inl hx.1, hx.2⟩⟩
  rw [e]
  constructor
  · exact fun h p ha _ => (h p).2 (.asl ha)
  · refine fun h p => ⟨sahb_la_yuhdith q A W, hal_asghar (fun x hx => ?_) (hal_mughlaq q _) p⟩
    exact (Classical.em (W x)).elim (h x hx) fun hn => .asl ⟨hx, hn⟩

/-- فقد لا يتمّ: قولٌ أصلٌ قبل الواقعة، لا سندَ له غيرُ نفسه، لا تزيد به شيئًا، ويسقط بسحب أقوالها. -/
theorem irtijaa_shart : ∃ (q : Qaida (Fin 1)) (A W : Fin 1 → Prop),
    (∀ p, ¬ taghyir q A W p) ∧ ∃ p, saqit q (jam A W) W p := by
  refine ⟨⟨"", []⟩, fun _ => True, fun _ => True, fun p h => h.2 (.asl trivial), 0, .asl (Or.inl trivial), ?_⟩
  exact hal_asghar (S := fun _ => False) (fun _ h => h.2 trivial) (fun r hr _ => absurd hr List.not_mem_nil) 0

/-- أصولٌ بهويّات: كلُّ إيداعٍ باسمه، وما فيه من قضايا. والأصولُ ما في إيداعٍ منها. -/
def fi {H : Type} (D : H → P → Prop) : P → Prop := fun p => ∃ h, D h p

/-- إيداعُ واقعةٍ باسمها. -/
def idaa {H : Type} (D : H → P → Prop) (h₀ : H) (W : P → Prop) : H → P → Prop := fun h p => D h p ∨ (h = h₀ ∧ W p)

/-- سحبُ إيداعاتٍ بأسمائها: لا يبقى ممّا أُودع باسمٍ منها شيء. -/
def radd {H : Type} (D : H → P → Prop) (S : H → Prop) : H → P → Prop := fun h p => D h p ∧ ¬ S h

/-- **وسحبُ اسمٍ من أيّ سجلٍّ يُسقط بعينه ما كان يزيده ما بقي مودَعًا به، لو أُودع آخرًا على سائر السجلّ.** بلا شرطٍ على السجلّ ولا على الاسم. -/
theorem saqit_ism {H : Type} (q : Qaida P) (E : H → P → Prop) (h : H) (p : P) :
    (Murakhkhas q (fi E) p ∧ ¬ Murakhkhas q (fi (radd E (· = h))) p) ↔ taghyir q (fi (radd E (· = h))) (E h) p := by
  have e : fi E = jam (fi (radd E (· = h))) (E h) := funext fun x => propext
    ⟨fun ⟨g, hx⟩ => (Classical.em (g = h)).elim (fun e => .inr (e ▸ hx)) fun hn => .inl ⟨g, hx, hn⟩,
      fun hx => hx.elim (fun ⟨g, hx⟩ => ⟨g, hx.1⟩) fun hx => ⟨h, hx⟩⟩
  unfold taghyir
  rw [← e]

/-- **وبالاسم يتمّ الردّ بلا شرطٍ على القول:** واقعةٌ أُودعت باسمٍ جديد، فسحبُ اسمها عقبَ إيداعها، بلا عملٍ بينهما، يردّ الحالَ، ويُسقط ما زادته بعينه، ولو سبق بعضُها في إيداعٍ آخر. -/
theorem irtijaa_bihuwiyya {H : Type} (q : Qaida P) (D : H → P → Prop) (h₀ : H) (hj : ∀ p, ¬ D h₀ p) (W : P → Prop) (p : P) :
    (Murakhkhas q (fi (radd (idaa D h₀ W) (· = h₀))) p ↔ Murakhkhas q (fi D) p) ∧
    (Murakhkhas q (fi (idaa D h₀ W)) p ∧ ¬ Murakhkhas q (fi (radd (idaa D h₀ W) (· = h₀))) p ↔ taghyir q (fi D) W p) := by
  have e₁ : fi (radd (idaa D h₀ W) (· = h₀)) = fi D := funext fun x => propext
    ⟨fun ⟨h, hx, hn⟩ => ⟨h, hx.resolve_right fun hw => hn hw.1⟩, fun ⟨h, hx⟩ => ⟨h, Or.inl hx, fun e => hj x (e ▸ hx)⟩⟩
  have e₂ : fi (idaa D h₀ W) = jam (fi D) W := funext fun x => propext
    ⟨fun ⟨h, hx⟩ => hx.elim (fun hx => Or.inl ⟨h, hx⟩) fun hw => Or.inr hw.2,
      fun hx => hx.elim (fun ⟨h, hx⟩ => ⟨h, Or.inl hx⟩) fun hw => ⟨h₀, Or.inr ⟨rfl, hw⟩⟩⟩
  unfold taghyir
  rw [e₁, e₂]
  exact ⟨Iff.rfl, Iff.rfl⟩

/-- عملٌ على السجلّ: إيداعٌ باسم، أو سحبُ أسماء. -/
abbrev Amal (H P : Type) : Type := (H × (P → Prop)) ⊕ (H → Prop)

/-- السجلُّ بعد عملٍ واحد. -/
def amal {H : Type} : Amal H P → (H → P → Prop) → H → P → Prop
  | .inl x, D => idaa D x.1 x.2
  | .inr S, D => radd D S

/-- وطرحُ أقوالٍ من كلّ إيداعٍ في السجلّ، بأيّ اسمٍ أُودعت. -/
def tarhD {H : Type} (D : H → P → Prop) (V : P → Prop) : H → P → Prop := fun h => tarh (D h) V

/-- السجلُّ بعد أعمالٍ بترتيبها: إيداعٍ باسم، أو سحبِ أسماء، أو طرحِ أقوال. -/
def baad {H : Type} : List (Amal H P ⊕ (P → Prop)) → (H → P → Prop) → H → P → Prop
  | [], D => D
  | .inl a :: w, D => baad w (amal a D)
  | .inr V :: w, D => baad w (tarhD D V)

/-- **وسحبُ الواقعة باسمها كأنّها لم تقع، مهما أُودع أو سُحب أو طُرح بعدها:** إن كان الاسمُ جديدًا ولم يُودَع به ثانيةً، فالسجلُّ بعد أعمالٍ ثمّ سحبِه هو السجلُّ بعد الأعمال نفسِها بلا تلك الواقعة. -/
theorem kaan_lam_taqa {H : Type} (h₀ : H) (W : P → Prop) (w : List (Amal H P ⊕ (P → Prop))) (D : H → P → Prop) (hj : ∀ p, ¬ D h₀ p)
    (hw : ∀ a ∈ w, ∀ V, a ≠ .inl (.inl (h₀, V))) : radd (baad w (idaa D h₀ W)) (· = h₀) = baad w D := by
  have key : ∀ (w : List (Amal H P ⊕ (P → Prop))) (D E : H → P → Prop), (∀ a ∈ w, ∀ V, a ≠ .inl (.inl (h₀, V))) → (∀ p, ¬ E h₀ p) →
      (∀ h, h ≠ h₀ → ∀ p, D h p ↔ E h p) → radd (baad w D) (· = h₀) = baad w E := by
    intro w
    induction w with
    | nil =>
      intro D E _ hE hs
      exact funext fun h => funext fun p => propext
        ⟨fun hx => (hs h hx.2 p).1 hx.1, fun hx => have hn : h ≠ h₀ := fun e => hE p (e ▸ hx); ⟨(hs h hn p).2 hx, hn⟩⟩
    | cons a w ih =>
      intro D E hw hE hs
      have hw' := fun b hb => hw b (List.mem_cons_of_mem a hb)
      rcases a with (x | S) | V
      · exact ih _ _ hw' (fun p hx => hx.elim (hE p) fun hx => hw _ List.mem_cons_self x.2 (by rw [hx.1])) fun h hn p => or_congr_left (hs h hn p)
      · exact ih _ _ hw' (fun p hx => hE p hx.1) fun h hn p => and_congr_left fun _ => hs h hn p
      · exact ih _ _ hw' (fun p hx => hE p hx.1) fun h hn p => and_congr_left fun _ => hs h hn p
  exact key w _ D hw hj fun h hn p => ⟨fun hx => hx.resolve_right fun hx => hn hx.1, Or.inl⟩

/-! ## ٤. ما يجب أن يُحفظ: الذاكرةُ الدنيا للنموّ، وللنموّ والسحب -/

/-- نظامُ النموّ: الحالةُ الأصول، والتحديثُ واقعةٌ تُضاف، والسؤالُ «أمرخَّصٌ هو؟». -/
@[reducible] def numuw (q : Qaida P) : Jada.Nizam where
  S := P → Prop
  Q := P
  O := Prop
  A := P → Prop
  sual p A := Murakhkhas q A p
  tahdith W A := jam A W

/-- ونظامُ النموّ والسحب. -/
@[reducible] def numuwSahb (q : Qaida P) : Jada.Nizam where
  S := P → Prop
  Q := P
  O := Prop
  A := (P → Prop) ⊕ (P → Prop)
  sual p A := Murakhkhas q A p
  tahdith
    | .inl W, A => jam A W
    | .inr W, A => tarh A W

/-- **في النموّ وحده الذاكرةُ الدنيا هي الحال:** أصلان متكافئان إذا وفقط إذا رخّصا الشيءَ نفسَه. -/
theorem mutakafi_numuw (q : Qaida P) (A B : P → Prop) :
    Jada.Mutakafi (numuw q) A B ↔ ∀ p, Murakhkhas q A p ↔ Murakhkhas q B p := by
  constructor
  · exact fun h p => Eq.to_iff (h [] p)
  · intro h w
    induction w generalizing A B with
    | nil => exact fun p => propext (h p)
    | cons W w ih =>
      refine ih (jam A W) (jam B W) fun p => ?_
      have e : Murakhkhas q A = Murakhkhas q B := funext fun p => propext (h p)
      rw [← hal_takfi q A W p, ← hal_takfi q B W p, e]

/-- **ومع السحب لا يكفي أقلُّ من الأصول أنفسِها:** أصلان متكافئان إذا وفقط إذا كانا أصلًا واحدًا، في كلّ قاعدةٍ لا قانونَ فيها بلا مقدّمة. -/
theorem mutakafi_numuwSahb {q : Qaida P} (hq : ∀ r ∈ q.qawanin, r.muqaddimat ≠ []) (A B : P → Prop) :
    Jada.Mutakafi (numuwSahb q) A B ↔ ∀ p, A p ↔ B p := by
  have key : ∀ A B : P → Prop, Jada.Mutakafi (numuwSahb q) A B → ∀ p, A p → B p := by
    intro A B h p hp
    have e : Murakhkhas q (tarh A (· ≠ p)) p = Murakhkhas q (tarh B (· ≠ p)) p := h [.inr (· ≠ p)] p
    have h1 : Murakhkhas q (tarh B (· ≠ p)) p := e ▸ .asl ⟨hp, fun hn => hn rfl⟩
    refine Classical.byContradiction fun hB => khali_la_yurakhkhis hq p (hal_ratib (fun x hx => ?_) h1)
    exact hx.2 fun hxp => hB (hxp ▸ hx.1)
  constructor
  · exact fun h p => ⟨key A B h p, key B A (fun w q => (h w q).symm) p⟩
  · intro h
    have e : A = B := funext fun p => propext (h p)
    subst e
    exact fun _ _ => rfl

/-- **وشرطُ «لا قانونَ بلا مقدّمة» لازمٌ في كلّ قاعدة:** لا تفترق فيها كلُّ أصولٍ مختلفةٍ إلّا وهي خاليةٌ من قانونٍ بلا مقدّمة. -/
theorem mutakafi_shart (q : Qaida P) :
    (∀ A B : P → Prop, Jada.Mutakafi (numuwSahb q) A B → ∀ p, A p ↔ B p) ↔ ∀ r ∈ q.qawanin, r.muqaddimat ≠ [] := by
  refine ⟨fun h r hr e => ?_, fun hq A B h => (mutakafi_numuwSahb hq A B).1 h⟩
  have hr' : ∀ X, Murakhkhas q X r.natija := fun X => .qanun r hr fun m hm => absurd (e ▸ hm) List.not_mem_nil
  have hal : ∀ X Y : P → Prop, (∀ p, p ≠ r.natija → (X p ↔ Y p)) → ∀ p, Murakhkhas q X p → Murakhkhas q Y p := fun X Y hs =>
    hal_asghar (fun x hx => (Classical.em (x = r.natija)).elim (fun e => e ▸ hr' Y) fun hn => .asl ((hs x hn).1 hx)) (hal_mughlaq q Y)
  have key : ∀ (w : List (numuwSahb q).A) (X Y : P → Prop), (∀ p, p ≠ r.natija → (X p ↔ Y p)) →
      ∀ p, Murakhkhas q (Jada.run (numuwSahb q) w X) p = Murakhkhas q (Jada.run (numuwSahb q) w Y) p := by
    intro w
    induction w with
    | nil => exact fun X Y hs p => propext ⟨hal X Y hs p, hal Y X (fun p hp => (hs p hp).symm) p⟩
    | cons a w ih =>
      intro X Y hs
      cases a with
      | inl W => exact ih _ _ fun p hp => or_congr_left (hs p hp)
      | inr W => exact ih _ _ fun p hp => and_congr_left fun _ => hs p hp
  exact (h khali (· = r.natija) (key · _ _ fun p hp => ⟨False.elim, hp⟩) r.natija).2 rfl

/-- **فكلُّ ذاكرةٍ تكفي للنموّ والسحب تفرّق بين كلّ أصلين مختلفين، حيث لا قانونَ بلا مقدّمة:** لا أضعفَ من حفظ الأصول. -/
theorem dhakira_sahb {q : Qaida P} (hq : ∀ r ∈ q.qawanin, r.muqaddimat ≠ []) {C : Type} {ramz : (P → Prop) → C}
    {fakk : C → List (numuwSahb q).A → P → Prop} (h : Kifaya.Kafi (numuwSahb q) ramz fakk) {A B : P → Prop}
    (e : ramz A = ramz B) : ∀ p, A p ↔ B p :=
  (mutakafi_numuwSahb hq A B).1 (Kifaya.akhshan h e)

/-- **وكلُّ ذاكرةٍ تكفي للنموّ تفرّق بين كلّ حالين مختلفتين**، والحالُ نفسُها تكفي. -/
theorem dhakira_numuw (q : Qaida P) :
    (∃ fakk, Kifaya.Kafi (numuw q) (fun A => Murakhkhas q A) fakk) ∧
    ∀ {C : Type} {ramz : (P → Prop) → C} {fakk : C → List (numuw q).A → P → Prop}, Kifaya.Kafi (numuw q) ramz fakk →
      ∀ {A B : P → Prop}, ramz A = ramz B → ∀ p, Murakhkhas q A p ↔ Murakhkhas q B p := by
  refine ⟨⟨fun H w p => Murakhkhas q (Jada.run (numuw q) w H) p, fun A w p => ?_⟩,
    fun h _ _ e => (mutakafi_numuw q _ _).1 (Kifaya.akhshan h e)⟩
  exact (mutakafi_numuw q (Murakhkhas q A) A).2 (hal_mustaqirr q A) w p

/-- ونظامُ النموّ والسحب بالأسماء: الحالةُ السجلُّ، والتحديثُ إيداعٌ باسمٍ أو سحبُ مجموعةِ أسماءٍ دفعةً. -/
@[reducible] def numuwBism (H : Type) (q : Qaida P) : Jada.Nizam where
  S := H → P → Prop
  Q := P
  O := Prop
  A := Amal H P
  sual p D := Murakhkhas q (fi D) p
  tahdith := amal

/-- **ومع السحب بالأسماء يُحفظ لكلّ اسمٍ حالُ ما أُودع به وحده، لا أقلّ:** سجلّان متكافئان إذا وفقط إذا رخّص ما أُودع بكلّ اسمٍ في الأوّل ما يرخّصه ما أُودع به في الثاني. ولا شرطَ على القاعدة. -/
theorem mutakafi_bism {H : Type} (q : Qaida P) (D E : H → P → Prop) :
    Jada.Mutakafi (numuwBism H q) D E ↔ ∀ h p, Murakhkhas q (D h) p ↔ Murakhkhas q (E h) p := by
  have wahdah : ∀ (D : H → P → Prop) (h : H), fi (radd D (· ≠ h)) = D h := fun D h => funext fun p => propext
    ⟨fun ⟨_, hx, hn⟩ => Classical.byContradiction fun hp => hn fun e => hp (e ▸ hx), fun hx => ⟨h, hx, fun hn => hn rfl⟩⟩
  constructor
  · intro k h p
    have e : Murakhkhas q (fi (radd D (· ≠ h))) p = Murakhkhas q (fi (radd E (· ≠ h))) p := k [.inr (· ≠ h)] p
    rw [wahdah, wahdah] at e
    exact Eq.to_iff e
  · intro k w
    induction w generalizing D E with
    | nil =>
      have key : ∀ D E : H → P → Prop, (∀ h p, Murakhkhas q (D h) p ↔ Murakhkhas q (E h) p) →
          ∀ p, Murakhkhas q (fi D) p → Murakhkhas q (fi E) p := fun D E k =>
        hal_asghar (fun x ⟨h, hx⟩ => hal_ratib (fun _ hy => ⟨h, hy⟩) ((k h x).1 (.asl hx))) (hal_mughlaq q _)
      exact fun p => propext ⟨key D E k p, key E D (fun h p => (k h p).symm) p⟩
    | cons a w ih =>
      refine ih (amal a D) (amal a E) fun h p => ?_
      cases a with
      | inl x =>
        have e : Murakhkhas q (D h) = Murakhkhas q (E h) := funext fun p => propext (k h p)
        show Murakhkhas q (jam (D h) fun p => h = x.1 ∧ x.2 p) p ↔ Murakhkhas q (jam (E h) fun p => h = x.1 ∧ x.2 p) p
        rw [← hal_takfi q (D h), ← hal_takfi q (E h), e]
      | inr S =>
        refine (Classical.em (S h)).elim (fun hS => ?_) fun hS => ?_
        · have e : ∀ D : H → P → Prop, radd D S h = khali := fun D => funext fun p => propext ⟨fun hx => hx.2 hS, False.elim⟩
          show Murakhkhas q (radd D S h) p ↔ Murakhkhas q (radd E S h) p
          rw [e, e]
        · have e : ∀ D : H → P → Prop, radd D S h = D h := fun D => funext fun p => propext ⟨And.left, fun hx => ⟨hx, hS⟩⟩
          show Murakhkhas q (radd D S h) p ↔ Murakhkhas q (radd E S h) p
          rw [e, e]
          exact k h p

/-- **فكلُّ ذاكرةٍ تكفي لهما تفرّق بين سجلّين اختلف فيهما حالُ اسم**، وحالُ كلّ اسمٍ تكفي. -/
theorem dhakira_bism {H : Type} (q : Qaida P) :
    (∃ fakk, Kifaya.Kafi (numuwBism H q) (fun D h => Murakhkhas q (D h)) fakk) ∧
    ∀ {C : Type} {ramz : (H → P → Prop) → C} {fakk : C → List (numuwBism H q).A → P → Prop}, Kifaya.Kafi (numuwBism H q) ramz fakk →
      ∀ {D E : H → P → Prop}, ramz D = ramz E → ∀ h p, Murakhkhas q (D h) p ↔ Murakhkhas q (E h) p := by
  refine ⟨⟨fun M w p => Murakhkhas q (fi (Jada.run (numuwBism H q) w M)) p, fun D w p => ?_⟩,
    fun k _ _ e => (mutakafi_bism q _ _).1 (Kifaya.akhshan k e)⟩
  exact (mutakafi_bism q (fun h => Murakhkhas q (D h)) D).2 (fun h => hal_mustaqirr q (D h)) w p

/-- ونظامُ الأعمال الثلاثة معًا: إيداعٌ باسم، وسحبُ أسماء، وطرحُ أقوالٍ من كلّ إيداع. -/
@[reducible] def numuwKull (H : Type) (q : Qaida P) : Jada.Nizam where
  S := H → P → Prop
  Q := P
  O := Prop
  A := Amal H P ⊕ (P → Prop)
  sual p D := Murakhkhas q (fi D) p
  tahdith
    | .inl a, D => amal a D
    | .inr V, D => tarhD D V

/-- **ومع الأعمال الثلاثة معًا لا يكفي أقلُّ من الإيداعات أنفسِها:** سجلّان متكافئان إذا وفقط إذا أُودع بكلّ اسمٍ فيهما الأقوالُ نفسُها، في كلّ قاعدةٍ لا قانونَ فيها بلا مقدّمة. -/
theorem mutakafi_kull {H : Type} {q : Qaida P} (hq : ∀ r ∈ q.qawanin, r.muqaddimat ≠ []) (D E : H → P → Prop) :
    Jada.Mutakafi (numuwKull H q) D E ↔ ∀ h p, D h p ↔ E h p := by
  have key : ∀ D E : H → P → Prop, Jada.Mutakafi (numuwKull H q) D E → ∀ h p, D h p → E h p := by
    intro D E k h p hp
    have e : Murakhkhas q (fi (tarhD (radd D (· ≠ h)) (· ≠ p))) p = Murakhkhas q (fi (tarhD (radd E (· ≠ h)) (· ≠ p))) p :=
      k [.inl (.inr (· ≠ h)), .inr (· ≠ p)] p
    have h1 : Murakhkhas q (fi (tarhD (radd E (· ≠ h)) (· ≠ p))) p := e ▸ .asl ⟨h, ⟨hp, fun hn => hn rfl⟩, fun hn => hn rfl⟩
    refine Classical.byContradiction fun hE => khali_la_yurakhkhis hq p (hal_ratib (fun x hx => ?_) h1)
    obtain ⟨g, ⟨hx, hg⟩, hxp⟩ := hx
    exact hxp fun e1 => hg fun e2 => hE (e1 ▸ e2 ▸ hx)
  constructor
  · exact fun k h p => ⟨key D E k h p, key E D (fun w x => (k w x).symm) h p⟩
  · intro h
    have e : D = E := funext fun g => funext fun p => propext (h g p)
    subst e
    exact fun _ _ => rfl

/-- **فكلُّ ذاكرةٍ تكفي للثلاثة تفرّق بين كلّ سجلّين اختلف فيهما ما أُودع باسم، حيث لا قانونَ بلا مقدّمة:** لا أضعفَ من حفظ الإيداعات. -/
theorem dhakira_kull {H : Type} {q : Qaida P} (hq : ∀ r ∈ q.qawanin, r.muqaddimat ≠ []) {C : Type} {ramz : (H → P → Prop) → C}
    {fakk : C → List (numuwKull H q).A → P → Prop} (k : Kifaya.Kafi (numuwKull H q) ramz fakk) {D E : H → P → Prop}
    (e : ramz D = ramz E) : ∀ h p, D h p ↔ E h p :=
  (mutakafi_kull hq D E).1 (Kifaya.akhshan k e)

/-! ## ٥. الحساب: الحالُ والتغييرُ والساقطُ بشهاداتها، على قاعدةٍ منتهيةٍ وأصولٍ منتهية -/

section Hisab
variable [DecidableEq P]

/-- قانونٌ ينطبق الآن: اجتمعت مقدّماتُه وغابت نتيجتُه. -/
def yantabiq (t : List P) (r : Qanun P) : Bool := decide (r.natija ∉ t) && r.muqaddimat.all fun m => decide (m ∈ t)

/-- خطوةُ المسح: القانونُ في موضعه يُضاف إن انطبق. والسجلُّ ما ثبت ومعه سلسلتُه. -/
def khutwa (q : Qaida P) (s : List P × List (Khatwa P)) (i : Nat) : List P × List (Khatwa P) :=
  match q.qawanin[i]? with
  | none => s
  | some r => if yantabiq s.1 r then (s.1 ++ [r.natija], s.2 ++ [.qanun i]) else s

/-- جولةٌ على القوانين كلِّها بترتيبها. -/
def jawla (q : Qaida P) (s : List P × List (Khatwa P)) : List P × List (Khatwa P) :=
  (List.range q.qawanin.length).foldl (khutwa q) s

/-- جولاتٌ حتى يثبت السجلّ، أو ينفد الوقود. -/
def jawlat (q : Qaida P) : Nat → List P × List (Khatwa P) → List P × List (Khatwa P)
  | 0, s => s
  | n + 1, s => if (jawla q s).1.length = s.1.length then s else jawlat q n (jawla q s)

/-- **حسابُ الحال** من أصولٍ منتهية: ما يُرخَّص، وسلسلتُه. والوقودُ عددُ القوانين. -/
def hisab (q : Qaida P) (l : List P) : List P × List (Khatwa P) := jawlat q q.qawanin.length (l, l.map .asl)

theorem khutwa_halat (q : Qaida P) (s : List P × List (Khatwa P)) (i : Nat) :
    (khutwa q s i = s ∧ ∀ r, q.qawanin[i]? = some r → yantabiq s.1 r = false) ∨
    ∃ r, q.qawanin[i]? = some r ∧ yantabiq s.1 r = true ∧ khutwa q s i = (s.1 ++ [r.natija], s.2 ++ [.qanun i]) := by
  unfold khutwa
  cases h : q.qawanin[i]? with
  | none => exact Or.inl ⟨rfl, by simp⟩
  | some r =>
    cases hr : yantabiq s.1 r with
    | false => exact Or.inl ⟨by simp [hr], by rintro _ ⟨⟩; exact hr⟩
    | true => exact Or.inr ⟨r, rfl, hr, by simp [hr]⟩

theorem fahs_akhir (q : Qaida P) (a : P → Bool) (k : Khatwa P) : ∀ (ks : List (Khatwa P)) (t : List P),
    fahs q a t (ks ++ [k]) = (fahs q a t ks).bind fun t' => tatbiq q a t' k := by
  intro ks
  induction ks with
  | nil => intro t; simp only [List.nil_append, fahs, Option.bind_some]; cases tatbiq q a t k <;> rfl
  | cons x ks ih =>
    intro t
    simp only [List.cons_append, fahs]
    cases tatbiq q a t x with
    | none => rfl
    | some t' => exact ih t'

theorem fahs_usul (q : Qaida P) (a : P → Bool) : ∀ (l t : List P), (∀ x ∈ l, a x = true) →
    fahs q a t (l.map .asl) = some (t ++ l) := by
  intro l
  induction l with
  | nil => intro t _; simp [fahs]
  | cons x l ih =>
    intro t h
    simp only [List.map_cons, fahs, tatbiq, h x (by simp), ite_true]
    rw [ih (t ++ [x]) fun y hy => h y (by simp [hy])]
    simp

/-- ما تفعله جولةٌ على أيّ مواضع: تحفظ ما ثبت؛ والسلسلةُ يقبلها الفاحص؛ وإن لم يزد شيءٌ فلا قانونَ ينطبق؛ وإن زاد ففيه نتيجةُ قانونٍ لم تكن. -/
theorem jawla_sahiha (q : Qaida P) (a : P → Bool) : ∀ (L : List Nat) (s : List P × List (Khatwa P)),
    fahs q a [] s.2 = some s.1 →
    (∀ x ∈ s.1, x ∈ (L.foldl (khutwa q) s).1) ∧ fahs q a [] (L.foldl (khutwa q) s).2 = some (L.foldl (khutwa q) s).1 ∧
    s.1.length ≤ (L.foldl (khutwa q) s).1.length ∧
    ((L.foldl (khutwa q) s).1.length = s.1.length → ∀ i ∈ L, ∀ r, q.qawanin[i]? = some r → yantabiq s.1 r = false) ∧
    (s.1.length < (L.foldl (khutwa q) s).1.length → ∃ r ∈ q.qawanin, r.natija ∉ s.1 ∧ r.natija ∈ (L.foldl (khutwa q) s).1) := by
  intro L
  induction L with
  | nil => intro s h; exact ⟨fun _ h => h, h, Nat.le_refl _, by simp, fun h => absurd h (Nat.lt_irrefl _)⟩
  | cons i L ih =>
    intro s h
    simp only [List.foldl_cons]
    rcases khutwa_halat q s i with ⟨e, hr⟩ | ⟨r, hr, hy, e⟩
    · rw [e]
      obtain ⟨h1, h2, h3, h4, h5⟩ := ih s h
      refine ⟨h1, h2, h3, fun hl j hj => ?_, h5⟩
      rcases List.mem_cons.1 hj with rfl | hj
      · exact hr
      · exact h4 hl j hj
    · rw [e]
      unfold yantabiq at hy
      rw [Bool.and_eq_true] at hy
      have hf : fahs q a [] (s.2 ++ [.qanun i]) = some (s.1 ++ [r.natija]) := by
        rw [fahs_akhir, h]
        simp only [Option.bind_some, tatbiq, hr, hy.2, ite_true]
      obtain ⟨h1, h2, h3, _, _⟩ := ih (s.1 ++ [r.natija], s.2 ++ [.qanun i]) hf
      simp only [List.length_append, List.length_singleton] at h3
      refine ⟨fun x hx => h1 x (by simp [hx]), h2, by omega, fun hl => by omega, fun _ => ?_⟩
      exact ⟨r, List.mem_of_getElem? hr, of_decide_eq_true hy.1, h1 _ (by simp)⟩

theorem ghaib_yanqus : ∀ (L : List (Qanun P)) (t t' : List P), (∀ x ∈ t, x ∈ t') →
    (L.filter fun r => decide (r.natija ∉ t')).length ≤ (L.filter fun r => decide (r.natija ∉ t)).length ∧
    ((∃ r ∈ L, r.natija ∉ t ∧ r.natija ∈ t') →
      (L.filter fun r => decide (r.natija ∉ t')).length < (L.filter fun r => decide (r.natija ∉ t)).length) := by
  intro L t t' h
  induction L with
  | nil => simp
  | cons r L ih =>
    simp only [List.filter_cons, decide_eq_true_eq]
    by_cases h1 : r.natija ∈ t
    · have h2 := h _ h1
      simp only [h1, h2, not_true_eq_false, ite_false]
      refine ⟨ih.1, fun ⟨r', hr', hn, hm⟩ => ih.2 ?_⟩
      rcases List.mem_cons.1 hr' with rfl | hr'
      · exact absurd h1 hn
      · exact ⟨r', hr', hn, hm⟩
    · by_cases h2 : r.natija ∈ t'
      · simp only [h1, h2, not_true_eq_false, not_false_eq_true, ite_false, ite_true, List.length_cons]
        exact ⟨by omega, fun _ => by omega⟩
      · simp only [h1, h2, not_false_eq_true, ite_true, List.length_cons]
        refine ⟨by omega, fun ⟨r', hr', hn, hm⟩ => ?_⟩
        rcases List.mem_cons.1 hr' with rfl | hr'
        · exact absurd hm h2
        · have := ih.2 ⟨r', hr', hn, hm⟩; omega

/-- الجولاتُ تحفظ ما ثبت، ويقبل الفاحصُ سلسلتَها، وتُغلق إذا كفى الوقود. -/
theorem jawlat_sahiha (q : Qaida P) (a : P → Bool) : ∀ (n : Nat) (s : List P × List (Khatwa P)),
    fahs q a [] s.2 = some s.1 →
    (∀ x ∈ s.1, x ∈ (jawlat q n s).1) ∧ fahs q a [] (jawlat q n s).2 = some (jawlat q n s).1 ∧
    ((q.qawanin.filter fun r => decide (r.natija ∉ s.1)).length ≤ n → Mughlaq q (· ∈ (jawlat q n s).1)) := by
  intro n
  induction n with
  | zero =>
    intro s h
    refine ⟨fun _ h => h, h, fun hz r hr _ => ?_⟩
    have h0 : (q.qawanin.filter fun r => decide (r.natija ∉ s.1)) = [] := List.eq_nil_of_length_eq_zero (Nat.le_zero.1 hz)
    refine Classical.byContradiction fun hn => ?_
    have : r ∈ (q.qawanin.filter fun r => decide (r.natija ∉ s.1)) := List.mem_filter.2 ⟨hr, decide_eq_true hn⟩
    rw [h0] at this
    exact List.not_mem_nil this
  | succ n ih =>
    intro s h
    obtain ⟨h1, h2, h3, h4, h5⟩ := jawla_sahiha q a (List.range q.qawanin.length) s h
    simp only [jawlat]
    by_cases hl : (jawla q s).1.length = s.1.length
    · rw [ite_eq_left hl]
      refine ⟨fun _ h => h, h, fun _ r hr hm => ?_⟩
      obtain ⟨i, hi, e⟩ := List.mem_iff_getElem.1 hr
      have hy := h4 hl i (List.mem_range.2 hi) r (by rw [List.getElem?_eq_getElem hi, e])
      refine Classical.byContradiction fun hn => ?_
      have : yantabiq s.1 r = true := by
        unfold yantabiq
        rw [Bool.and_eq_true]
        exact ⟨decide_eq_true hn, List.all_eq_true.2 fun m hm' => decide_eq_true (hm m hm')⟩
      rw [this] at hy
      cases hy
    · rw [ite_eq_right hl]
      obtain ⟨g1, g2, g3⟩ := ih (jawla q s) h2
      refine ⟨fun x hx => g1 x (h1 x hx), g2, fun hn => g3 ?_⟩
      have hlt : s.1.length < (jawla q s).1.length := Nat.lt_of_le_of_ne h3 (Ne.symm hl)
      have := (ghaib_yanqus q.qawanin s.1 (jawla q s).1 h1).2 (h5 hlt)
      omega

/-- **الشهادةُ مقبولة:** كلُّ ما حُسب له سلسلةٌ واحدةٌ يقبلها الفاحص، بأيّ أصولٍ فيها ما بُدئ به. -/
theorem hisab_shahada (q : Qaida P) (a : P → Bool) (l : List P) (h : ∀ x ∈ l, a x = true) :
    fahs q a [] (hisab q l).2 = some (hisab q l).1 :=
  (jawlat_sahiha q a q.qawanin.length (l, l.map .asl) (by simpa using fahs_usul q a l [] h)).2.1

theorem hisab_maqbul (q : Qaida P) (a : P → Bool) (l : List P) (h : ∀ x ∈ l, a x = true) {p : P} (hp : p ∈ (hisab q l).1) :
    maqbul q a ⟨p, (hisab q l).2⟩ = true := by
  unfold maqbul
  simp only [hisab_shahada q a l h, decide_eq_true_eq]
  exact hp

/-- **الحسابُ هو الترخيصُ بعينه:** لا يُخرج ما لم يُرخَّص، ولا يفوته مرخَّص. -/
theorem mem_hisab (q : Qaida P) (l : List P) (p : P) : p ∈ (hisab q l).1 ↔ Murakhkhas q (· ∈ l) p := by
  constructor
  · intro hp
    refine hal_ratib (fun x hx => of_decide_eq_true hx) (maqbul_murakhkhas q (fun x => decide (x ∈ l)) ⟨p, (hisab q l).2⟩ ?_)
    exact hisab_maqbul q _ l (fun x hx => decide_eq_true hx) hp
  · obtain ⟨h1, _, h3⟩ := jawlat_sahiha q (fun x => decide (x ∈ l)) q.qawanin.length (l, l.map .asl)
      (by simpa using fahs_usul q (fun x => decide (x ∈ l)) l [] fun x hx => decide_eq_true hx)
    exact hal_asghar (S := (· ∈ (hisab q l).1)) h1 (h3 (List.length_filter_le _ _)) p

/-- فالترخيصُ على أصولٍ منتهيةٍ مقرَّر. -/
instance (q : Qaida P) (l : List P) (p : P) : Decidable (Murakhkhas q (· ∈ l) p) := decidable_of_iff _ (mem_hisab q l p)

/-- **الفاحصُ تامّ:** لكلّ قاعدةٍ وكلّ أصولٍ مقرَّرة (`P → Bool`، والأقوالُ يُقرَّر تساويها)، المرخَّصُ هو ما له سلسلةٌ يقبلها الفاحص. (كان مبرهنًا في اتّجاه السلامة وحده: `maqbul_murakhkhas`.) -/
theorem fahis_tamm (q : Qaida P) (a : P → Bool) (p : P) :
    Murakhkhas q (fun x => a x = true) p ↔ ∃ ks, maqbul q a ⟨p, ks⟩ = true := by
  constructor
  · intro h
    obtain ⟨L, hL, hp⟩ := sanad_muntahi h
    exact ⟨(hisab q L).2, hisab_maqbul q a L hL ((mem_hisab q L p).2 hp)⟩
  · exact fun ⟨ks, h⟩ => maqbul_murakhkhas q a ⟨p, ks⟩ h

/-- ما في الأولى وليس في الثانية. -/
def farq (l m : List P) : List P := l.filter fun p => decide (p ∉ m)

/-- **حسابُ التغيير:** ما في الحال بعد الواقعة وليس فيها قبلها. -/
def taghyirL (q : Qaida P) (l w : List P) : List P := farq (hisab q (l ++ w)).1 (hisab q l).1

/-- **حسابُ الساقط.** -/
def saqitL (q : Qaida P) (l w : List P) : List P := farq (hisab q l).1 (hisab q (farq l w)).1

theorem mem_taghyirL (q : Qaida P) (l w : List P) (p : P) : p ∈ taghyirL q l w ↔ taghyir q (· ∈ l) (· ∈ w) p := by
  have e : (fun x => x ∈ l ++ w) = jam (· ∈ l) (· ∈ w) := funext fun x => propext List.mem_append
  unfold taghyirL farq taghyir
  rw [List.mem_filter, decide_eq_true_eq, mem_hisab, mem_hisab, e]

theorem mem_saqitL (q : Qaida P) (l w : List P) (p : P) : p ∈ saqitL q l w ↔ saqit q (· ∈ l) (· ∈ w) p := by
  have e : (fun x => x ∈ farq l w) = tarh (· ∈ l) (· ∈ w) :=
    funext fun x => propext (by unfold farq; rw [List.mem_filter, decide_eq_true_eq]; exact Iff.rfl)
  unfold saqitL saqit
  rw [farq, List.mem_filter, decide_eq_true_eq, mem_hisab, mem_hisab, e]

/-- **وكلُّ إضافةٍ محسوبةٍ تحمل سلسلتَها:** يقبلها الفاحصُ على الأصول والواقعة معًا. -/
theorem taghyirL_shahada (q : Qaida P) (l w : List P) {p : P} (hp : p ∈ taghyirL q l w) :
    maqbul q (fun x => decide (x ∈ l ++ w)) ⟨p, (hisab q (l ++ w)).2⟩ = true :=
  hisab_maqbul q _ _ (fun _ hx => decide_eq_true hx) (List.mem_filter.1 hp).1

/-- اختصارُ سلسلة: من آخرها إلى أوّلها، لا يبقى إلّا ما يلزم القول. -/
def qassir (q : Qaida P) (p : P) (ks : List (Khatwa P)) : List (Khatwa P) :=
  (ks.foldr (fun k (s : List P × List (Khatwa P)) =>
    match k with
    | .asl x => if x ∈ s.1 then (s.1.filter (· ≠ x), k :: s.2) else s
    | .qanun i =>
      match q.qawanin[i]? with
      | none => s
      | some r => if r.natija ∈ s.1 then (s.1.filter (· ≠ r.natija) ++ r.muqaddimat, k :: s.2) else s) ([p], [])).2

/-- من سلسلةٍ محسوبةٍ إلى شهادة قولٍ منها: مختصرةً إن قبلها الفاحص، وإلّا فتامّة. -/
def shahadaMin (q : Qaida P) (l : List P) (ks : List (Khatwa P)) (p : P) : List (Khatwa P) :=
  if maqbul q (fun x => decide (x ∈ l)) ⟨p, qassir q p ks⟩ then qassir q p ks else ks

/-- **شهادةُ قولٍ من أصول.** -/
def shahada (q : Qaida P) (l : List P) (p : P) : List (Khatwa P) := shahadaMin q l (hisab q l).2 p

/-- فهي مقبولةٌ بأيّ الوجهين. -/
theorem shahada_maqbula (q : Qaida P) (l : List P) {p : P} (hp : Murakhkhas q (· ∈ l) p) :
    maqbul q (fun x => decide (x ∈ l)) ⟨p, shahada q l p⟩ = true := by
  unfold shahada shahadaMin
  split
  · assumption
  · exact hisab_maqbul q _ l (fun _ hx => decide_eq_true hx) ((mem_hisab q l p).2 hp)

/-- **ولكلّ إضافةٍ شهادةٌ منتهيةٌ يقبلها الفاحص، وفيها من الواقعة شاهدٌ جديد:** أصولٌ منتهيةٌ كلُّها ممّا كان أو من الواقعة، وسلسلةٌ عليها وحدها. -/
theorem shahadat_idafa_maqbula {q : Qaida P} {A W : P → Prop} {p : P} (h : taghyir q A W p) :
    ∃ (L : List P) (ks : List (Khatwa P)), (∀ x ∈ L, A x ∨ W x) ∧ (∃ w ∈ L, W w ∧ ¬ Murakhkhas q A w) ∧
      maqbul q (fun x => decide (x ∈ L)) ⟨p, ks⟩ = true := by
  obtain ⟨L, hL, hp, hw⟩ := shahadat_idafa h
  exact ⟨L, shahada q L p, hL, hw, shahada_maqbula q L hp⟩

end Hisab

/-! ### السجلُّ بأسمائه محسوبًا -/

section Sijill
variable {H : Type}

/-- السجلُّ قائمةَ إيداعاتٍ بأسمائها، مقروءًا: ما أُودع بكلّ اسم. -/
def daftar (s : List (H × List P)) : H → P → Prop := fun h p => ∃ e ∈ s, e.1 = h ∧ p ∈ e.2

/-- أصولُه قائمةً. -/
def usulS (s : List (H × List P)) : List P := s.flatMap (·.2)

theorem mem_usulS (s : List (H × List P)) (p : P) : p ∈ usulS s ↔ fi (daftar s) p := by
  unfold usulS
  rw [List.mem_flatMap]
  exact ⟨fun ⟨e, he, hp⟩ => ⟨e.1, e, he, rfl, hp⟩, fun ⟨_, e, he, _, hp⟩ => ⟨e, he, hp⟩⟩

/-- سحبُ اسمٍ من السجلّ. -/
def raddS [DecidableEq H] (s : List (H × List P)) (h : H) : List (H × List P) := s.filter fun e => decide (e.1 ≠ h)

/-- سحبُ أقوالٍ من كلّ إيداعٍ فيه. -/
def tarhS [DecidableEq P] (s : List (H × List P)) (w : List P) : List (H × List P) := s.map fun e => (e.1, farq e.2 w)

/-- الإيداعُ في آخر السجلّ، وسحبُ اسمٍ منه، وطرحُ أقوالٍ منه هي `idaa` و`radd` و`tarhD` بأعيانها. -/
theorem daftar_amal [DecidableEq H] [DecidableEq P] (s : List (H × List P)) (h : H) (l : List P) :
    daftar (s ++ [(h, l)]) = idaa (daftar s) h (· ∈ l) ∧ daftar (raddS s h) = radd (daftar s) (· = h) ∧
    daftar (tarhS s l) = tarhD (daftar s) (· ∈ l) := by
  refine ⟨?_, ?_, ?_⟩
  · refine funext fun g => funext fun p => propext ⟨fun ⟨e, he, hg, hp⟩ => ?_, fun hx => ?_⟩
    · rcases List.mem_append.1 he with he | he
      · exact Or.inl ⟨e, he, hg, hp⟩
      · cases List.mem_singleton.1 he
        exact Or.inr ⟨hg.symm, hp⟩
    · rcases hx with ⟨e, he, hg, hp⟩ | ⟨rfl, hp⟩
      · exact ⟨e, List.mem_append.2 (Or.inl he), hg, hp⟩
      · exact ⟨_, List.mem_append.2 (Or.inr (List.mem_singleton.2 rfl)), rfl, hp⟩
  · refine funext fun g => funext fun p => propext ⟨fun ⟨e, he, hg, hp⟩ => ?_, fun ⟨⟨e, he, hg, hp⟩, hn⟩ => ?_⟩
    · obtain ⟨he, hn⟩ := List.mem_filter.1 he
      exact ⟨⟨e, he, hg, hp⟩, hg ▸ of_decide_eq_true hn⟩
    · exact ⟨e, List.mem_filter.2 ⟨he, decide_eq_true (hg ▸ hn)⟩, hg, hp⟩
  · refine funext fun g => funext fun p => propext ⟨fun ⟨e, he, hg, hp⟩ => ?_, fun ⟨⟨e, he, hg, hp⟩, hn⟩ => ?_⟩
    · obtain ⟨e', he', rfl⟩ := List.mem_map.1 he
      exact ⟨⟨e', he', hg, (List.mem_filter.1 hp).1⟩, of_decide_eq_true (List.mem_filter.1 hp).2⟩
    · exact ⟨_, List.mem_map.2 ⟨e, he, rfl⟩, hg, List.mem_filter.2 ⟨hp, decide_eq_true hn⟩⟩

/-- وسحبُ أقوالٍ منه سحبُها من أصوله. -/
theorem usulS_tarhS [DecidableEq P] (s : List (H × List P)) (w : List P) :
    usulS (tarhS s w) = farq (usulS s) w := by
  unfold usulS tarhS farq
  rw [List.flatMap_map, List.filter_flatMap]

/-- **حسابُ الساقط بسحب اسم.** -/
def saqitIsm [DecidableEq H] [DecidableEq P] (q : Qaida P) (s : List (H × List P)) (h : H) : List P :=
  farq (hisab q (usulS s)).1 (hisab q (usulS (raddS s h))).1

/-- **وهو الساقطُ بعينه:** ما رخّصه السجلُّ ولا يرخّصه سائرُ الإيداعات. -/
theorem mem_saqitIsm [DecidableEq H] [DecidableEq P] (q : Qaida P) (s : List (H × List P)) (h : H) (p : P) :
    p ∈ saqitIsm q s h ↔ Murakhkhas q (fi (daftar s)) p ∧ ¬ Murakhkhas q (fi (radd (daftar s) (· = h))) p := by
  have e : ∀ s : List (H × List P), (· ∈ usulS s) = fi (daftar s) := fun s => funext fun p => propext (mem_usulS s p)
  unfold saqitIsm farq
  rw [List.mem_filter, decide_eq_true_eq, mem_hisab, mem_hisab, e, e, (daftar_amal s h []).2.1]

end Sijill

/-! ## ٦. والقانونُ واقعةٌ أيضًا -/

/-- القانونُ بمفتاحه: مقدّمةٌ زائدةٌ هي رقمُه. -/
def bimiftah (r : Qanun P × Nat) : Qanun (P ⊕ Nat) := ⟨r.1.ism, .inr r.2 :: r.1.muqaddimat.map .inl, .inl r.1.natija⟩

/-- القاعدةُ بمفاتيح قوانينها. -/
def mufattah (q : Qaida P) : Qaida (P ⊕ Nat) := ⟨q.isdar, q.qawanin.zipIdx.map bimiftah⟩

/-- القاعدةُ مقصورةً على قوانينَ بأرقامها. -/
def maqsura (q : Qaida P) (I : Nat → Bool) : Qaida P := ⟨q.isdar, (q.qawanin.zipIdx.filter fun r => I r.2).map (·.1)⟩

/-- أصولٌ ومفاتيح. -/
def maaMafatih (A : P → Prop) (I : Nat → Bool) : P ⊕ Nat → Prop
  | .inl p => A p
  | .inr i => I i = true

/-- **إيداعُ قانونٍ أو سحبُه تغييرٌ في الأصول:** ما ترخّصه القاعدةُ بقوانينَ مختارةٍ هو ما ترخّصه القاعدةُ ذاتُ المفاتيح من مفاتيحها. فكلُّ ما سبق يصدق عليه. -/
theorem qanun_waqia (q : Qaida P) (I : Nat → Bool) (A : P → Prop) (p : P) :
    Murakhkhas (maqsura q I) A p ↔ Murakhkhas (mufattah q) (maaMafatih A I) (.inl p) := by
  constructor
  · refine hal_asghar (S := fun p => Murakhkhas (mufattah q) (maaMafatih A I) (.inl p)) (fun x hx => .asl hx) (fun r hr hm => ?_) p
    obtain ⟨⟨r', i⟩, hri, rfl⟩ := List.mem_map.1 hr
    obtain ⟨hri, hi⟩ := List.mem_filter.1 hri
    refine .qanun (bimiftah (r', i)) (List.mem_map.2 ⟨(r', i), hri, rfl⟩) fun m hm' => ?_
    rcases List.mem_cons.1 hm' with rfl | hm'
    · exact .asl hi
    · obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hm'
      exact hm x hx
  · intro h
    refine hal_asghar (S := fun x => match x with
      | .inl p => Murakhkhas (maqsura q I) A p
      | .inr i => I i = true) ?_ ?_ _ h
    · intro x hx
      match x with
      | .inl _ => exact .asl hx
      | .inr _ => exact hx
    · intro r hr hm
      obtain ⟨⟨r', i⟩, hri, rfl⟩ := List.mem_map.1 hr
      refine .qanun r' (List.mem_map.2 ⟨(r', i), List.mem_filter.2 ⟨hri, hm (.inr i) (by simp [bimiftah])⟩, rfl⟩) fun m hm' => ?_
      exact hm (.inl m) (by simp [bimiftah, hm'])

end Nizam.TaghyirMarifi
