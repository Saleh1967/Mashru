import Dal.QattaTamm
import Nizam.JabrTadriji
import Nizam.AsbabRadd
import Nizam.TarqimThunai

/-!
# المعرفةُ المحسوبةُ المرخَّصة في نطاق الدالّ: كلُّ ثنائيٍّ يُفسَّر ويولِّد ويُحسب، بحدودٍ دنيا، بلا فرض

**الطلب.** المالك في الجلسة (2026-12-28، 19:12 بتوقيت عمّان)، بعد مرفقٍ ألصقه ونقدُه في `Nizam/Taghtiya.lean`:
«احتاج ان تنتقد البرهان المرفق وتكتب البرهان الذي انجزته هنا وما يلزم حتى نعلن برهان المعرفة المحسوبة المرخصة رياضيا بالحد الأدنى المكتمل رياضيا وترخيصا no weaker وبحيث يكون كل binary قابل للتفسير والتوليد والحساب في نطاق البرهان»

**النطاق.** الجملةُ كلماتٌ من مقاطع (`Jumla`)، والترخيصُ `Rukhsa` حكمُ طبقة الجملة في سلّم البنّاء `JabrTadriji.slge` على قانون المالك
`SLGE/Law.lean`، وهو ما تقبله آلةُ المالك `Law.Msent` بعينه (`jumla_salima`، `jumla_tamma`): قانونُ الوقف على آخر السلسلة كما تُعطى، ولا يعالج همزةَ
الوصل. والكتابةُ سبعُ خاناتٍ لكلّ خليّةٍ وحدّ (`katabaJ`): القيمةُ بترميز المالك ‎`4 · الحامل + الحالة`‎ والحدُّ 116، والأعلى أوّلًا تعيينُ البنّاء. والثنائيُّ أيُّ
سلسلةٍ من الخانات، بأيّ طول.

**البرهان** `burhan_marifa : Burhan`، بلا فرض، وحقولُه الأربعةَ عشرَ قضايا على الترخيص نفسِه:
1. **التفسير** (`fassir`، دالّةٌ تامّة): مقبولٌ بجملته — ولا جملةَ مرخَّصةً تفشل، ولا كتابةَ لجملتين مرخَّصتين (`maqbul`)؛ أو ناقصٌ بأقصر إتمام
   (`naqis`)؛ أو مردودٌ عند أوّل خانةٍ لا يُتمّ منها، بأسبابه مستوفاةً (`mardud`).
2. **التوليد** (`tawlid`، `unwanJ`): كلُّ ثنائيٍّ يولّد جملةً مرخَّصةً ويُستردّ منها، وكلُّ جملةٍ مرخَّصةٍ يولّدها عنوانُها: تقابلٌ بين الثنائيّات كلّها والجمل
   المرخَّصة كلّها (`murakhkhas`، `istirdad`، `shamil`). وهو ترقيمٌ بترتيبٍ اختاره البنّاء (الطولُ ثمّ الأبجديّة)، ويصحّ مثلُه لكلّ قانونٍ يرخّص جملةً بكلّ
   عددٍ موجبٍ من الرموز (`TarqimThunai.tarqim`، وشرطُه هنا `mutadarrij`)؛ فالذي يخصّ هذا القانونَ أحكامُ الثنائيّات وأسبابُها وأعدادُها، والحدودُ 83 و574 و10 و7.
3. **الحساب:** آلةٌ بـ574 حالةً تحكم بالترخيص (`hisab`)، والميزانُ المحسوبُ هو عددُ نتائج التفسير الثلاث لكلّ طول، ومجموعُه ‎`2ⁿ`‎ (`mizan`).
4. **الحدودُ الدنيا، كلٌّ بشرطه:** أربعةٌ من جهتيها (يكفي العددُ ولا يكفي أقلُّ منه)، والخامسُ سعةٌ لا يزيد عليها ترميز:
   - على الرموز: 83 حالةً تكفي آلةً تقرأ رمزًا رمزًا، ولا تكفي أقلّ؛ ولا تنزل عنها آلةٌ على الخانات بأيّ ترميزٍ يكتب كلَّ رمزٍ وحده، بأيّ خاناتٍ وأيّ أطوال
     (`adna_tarmiz`). و«رمزًا رمزًا» شرط: ترميزُ السلسلة كلِّها دفعةً قد يحمل الحكمَ نفسَه، فتكفي ثلاث (`tarmiz_kulli`)؛
   - على الخانات **بالترميز المعلن**: 574 لا أقلّ (`adna_halat`). وهو تابعٌ للترميز: القيمُ نفسُها مكتوبةً الأدنى أوّلًا تعطي 864، وترتيبٌ آخرُ للحوامل والحدّ
     530، وإسنادٌ آخرُ للرموز 459 (مفحوص: `scripts/bina_ala_bitat.py --tarmiz`، `tahaqquq/test_marifa.py` ٧)؛
   - وذاكرةٌ ثابتةُ الطول، بالترميز المعلن: عشرُ خاناتٍ تكفي ولا تكفي تسع (`adna_dhakira`)؛ ولو تغيّر الطولُ لكفت تسعٌ فأقلّ (`dhakira_mutaghayyira`)،
     وبإسناد الـ459 تكفي تسعٌ ثابتة، ولا تنزل عن سبعٍ بأيّ ترميزٍ رمزًا رمزًا (`dhakira_tarmiz`)؛
   - وترميزٌ يكتب كلَّ رمزٍ وحده ولا يخلط بين جملتين مرخَّصتين: أطولُ رمزٍ فيه سبعُ خاناتٍ فأكثر، تساوت الأطوالُ أو تفاوتت، وسبعٌ تكفي (`adna_khanat`)؛
     وستٌّ فأقلّ تميّز الرموز مفردةً (`khanat_mutaghayyira`) ولا تكتب الجمل؛
   - ولا ترميزَ للجمل أوفرُ من العناوين (`adna_unwan`)؛ وهذا لكلّ توليدٍ لا يكرّر (`TarqimThunai.la_awfar`)، لا لهذا القانون وحده.
5. **والأسبابُ التسعةُ لا زائدَ فيها** (`asbab_lazima`): عدمُ استغناءٍ في قسمةٍ اختارها البنّاء، لا أقلُّ عدد (`sabab_wahid`: سببٌ واحدٌ جامعٌ يستوفيها).

و«no weaker» هنا ثلاثة: في **المدى** (المقبولُ هو المرخَّصُ بعينه، لا أوسعَ ولا أضيق)، وفي **الآلة** (الحدودُ الخمسة بشروطها)، وفي **البرهان** (لا فرضَ
ولا مسلّمةَ فوق الثلاث المعتادة). و`marifa : Taghtiya.Marifa` ساكنُ المواصفة العامّة، و`tarqimJ` ترقيمُه.

**حدُّه.** (أ) الترخيصُ قانونُ الدالّ المعلَن في `SLGE/Law.lean`؛ ولا يُبرهَن أنّه قانونُ العربيّة: ذلك نقلٌ يُقاس. (ب) الصورةُ وحدها: لا جذرَ ولا
وزنَ ولا إعرابَ ولا معنى، فالمولَّدُ جملةٌ مرخَّصةُ الصوت، ولا يلزم أن تكون مستعملة. (ج) الثنائيُّ خاناتُ الرموز لا بايتاتُ UTF-8؛ ووصلُ النصّ بالخلايا في
`Dal/Tahsil.lean` وله قواعدُ معلَّقة. (د) الأبجديّةُ والحالاتُ والقانونُ معطياتٌ، ومعها الترميزُ في 574 وعشر خانات الذاكرة، وثباتُ الطول في
الذاكرة، والكتابةُ رمزًا رمزًا في 83 وفي سبع خانات الرمز؛ والحدودُ نسبيّةٌ إليها. (هـ) أسماءُ الأسباب وقسمتُها، وترتيبُ العناوين بالطول ثمّ الأبجديّة، تعيينُ البنّاء.

المبرهنات 54 بالمعيار الموحَّد (`Nizam/Asas.lean`): بالاستنفاد 3 (`adad_mustamala`، `adad_zawjiyya`، `hayy_raqm`)؛ وقضيّةٌ على قائمةٍ بعينها
برهانُها غيرُ الاستنفاد 1 (`nodup_zawjiyya`، خارجَ حرف المعيار)؛ ووجودٌ بمثالٍ مبنيٍّ يصدق على كلّ سلسلة 3 (`tarmiz_kulli`، `dhakira_mutaghayyira`،
`khanat_mutaghayyira`)؛ والباقي 47 لكلّ ثنائيٍّ أو جملةٍ أو طولٍ أو آلة. والأداةُ
`marifa` (`Qari/Marifa.lean`) تشغّل الدوالَّ نفسَها، ويقابلها `tahaqquq/test_marifa.py` بصياغتين للقانون كتبهما البنّاء في بايثون.
-/

namespace Nizam.MarifaMahsuba

open SLGE Nizam.Hankel Nizam.Bitat Nizam.AlaBitat Nizam.AlaBitatJadwal Nizam.Taghtiya Nizam.Taghtiya.Marifa
  Nizam.AsbabRadd Nizam.TarqimThunai

/-! ## ١. الطبقة: جملُ الدالّ على قانون المالك -/

/-- الجملةُ كلماتٌ من مقاطع. -/
abbrev Jumla : Type := List (List Syl)

/-- الترخيص: حكمُ طبقة الجملة في سلّم SLGE بقانون المالك. -/
def Rukhsa (S : Jumla) : Prop := JabrTadriji.rukhsa JabrTadriji.slge 4 S = .P

/-- كتابةُ الجملة خاناتٍ: سبعٌ لكلّ خليّةٍ وحدّ. -/
def katabaJ (S : Jumla) : List Bool := kataba (Law.sentChain S)

/-- ما يقبله القانون رموزُه خلايا وحدود. -/
theorem f_abjad {l : List Nat} (h : Dal.Thulathiyya.f l = true) : ∀ a ∈ l, a < 117 := by
  intro a ha
  apply Decidable.byContradiction
  intro hn
  obtain ⟨u, v, e⟩ := List.append_of_mem ha
  have hr : Law.run 0 l = 96 := by
    rw [e, Law.run_append]
    show Law.run (Law.δ (Law.run 0 u) a) v = 96
    have : Law.δ (Law.run 0 u) a = 96 := by
      unfold Law.δ
      rw [ite_eq_left (Or.inr (by omega))]
    rw [this, Law.run_dead]
  unfold Dal.Thulathiyya.f at h
  rw [hr] at h
  exact absurd h (by decide)

theorem lic_iff (l : List Nat) : Law.Msent.Lic 0 l ↔ Dal.Thulathiyya.f l = true := by
  constructor
  · intro h
    have := h.2
    rw [Law.Msent, Law.mk_run] at this
    exact this
  · intro h
    exact ⟨f_abjad h, by rw [Law.Msent, Law.mk_run]; exact h⟩

theorem rukhsa_f {S : Jumla} (h : Rukhsa S) : Dal.Thulathiyya.f (Law.sentChain S) = true :=
  (lic_iff _).mp (JabrTadriji.jumla_salima S h)

/-- **الجسر:** الثنائيُّ مقبولٌ عند آلة الأصناف إذا وفقط إذا كان كتابةَ جملةٍ مرخَّصة. -/
theorem maqbul_jumla (bs : List Bool) : qabulC (sinf bs) = true ↔ ∃ S, Rukhsa S ∧ katabaJ S = bs := by
  rw [ala_tahsub, LB_iff]
  constructor
  · rintro ⟨h1, h2⟩
    obtain ⟨S, hS, e⟩ := JabrTadriji.jumla_tamma _ ((lic_iff _).mpr h2)
    refine ⟨S, hS, ?_⟩
    have := rumuz_radd bs
    rw [h1, List.append_nil, ← e] at this
    exact this
  · rintro ⟨S, hS, e⟩
    have hf := rukhsa_f hS
    have hr := rumuz_kataba (Law.sentChain S) [] (fun a ha => Nat.lt_trans (f_abjad hf a ha) (by decide)) (by decide)
    rw [List.append_nil] at hr
    rw [← e]
    unfold katabaJ
    rw [hr]
    exact ⟨rfl, hf⟩

/-- تفسيرُ الثنائيّ: جملتُه إن كان مقبولًا. -/
def qiraatJ (bs : List Bool) : List Jumla :=
  if qabulC (sinf bs) then (Dal.qattaJumla (rumuz bs).1).toList else []

theorem qiraatJ_iff (bs : List Bool) (S : Jumla) : S ∈ qiraatJ bs ↔ Rukhsa S ∧ katabaJ S = bs := by
  unfold qiraatJ
  constructor
  · intro h
    split at h
    · rename_i hq
      rw [ala_tahsub, LB_iff] at hq
      rw [Option.mem_toList] at h
      obtain ⟨hne, hv, e⟩ := (Dal.qattaJumla_iff _ _).mp h
      refine ⟨(JabrTadriji.rukhsa_jumla_ValidS S).mpr ⟨?_, hne, hv⟩, ?_⟩
      · show Dal.Thulathiyya.f (Law.sentChain S) = true
        rw [e]; exact hq.2
      · have := rumuz_radd bs
        rw [hq.1, List.append_nil, ← e] at this
        exact this
    · exact absurd h List.not_mem_nil
  · rintro ⟨hS, e⟩
    rw [ite_eq_left ((maqbul_jumla bs).mpr ⟨S, hS, e⟩), Option.mem_toList]
    have hf := rukhsa_f hS
    have hr := rumuz_kataba (Law.sentChain S) [] (fun a ha => Nat.lt_trans (f_abjad hf a ha) (by decide)) (by decide)
    rw [List.append_nil] at hr
    rw [← e]
    unfold katabaJ
    rw [hr]
    obtain ⟨_, hne, hv⟩ := (JabrTadriji.rukhsa_jumla_ValidS S).mp hS
    exact Dal.qattaJumla_tamm S hv hne

theorem qiraatJ_khali (bs : List Bool) : qiraatJ bs ≠ [] ↔ qabulC (sinf bs) = true := by
  rw [maqbul_jumla]
  constructor
  · intro h
    obtain ⟨S, hS⟩ := List.exists_mem_of_ne_nil _ h
    exact ⟨S, (qiraatJ_iff bs S).mp hS⟩
  · rintro ⟨S, hS⟩ e
    have := (qiraatJ_iff bs S).mpr hS
    rw [e] at this
    exact List.not_mem_nil this

/-- **قانونُ الدالّ معرفةٌ محسوبةٌ مرخَّصة:** كلُّ حقول المواصفة مستوفاة، بلا فرض. -/
def marifa : Marifa Jumla where
  rukhsa := Rukhsa
  kataba := katabaJ
  qiraat := qiraatJ
  qiraat_iff := qiraatJ_iff
  itmam bs := if sinf bs = mayyit then none else some (itmam (sinf bs))
  itmam_yuqra bs v h := by
    split at h
    · exact absurd h (by simp)
    · rename_i hm
      rw [qiraatJ_khali, sinf_append, ← Option.some.inj h]
      exact (itmam_sahih (sinf_lt bs) hm).1
  itmam_aqsar bs v h v' h' := by
    split at h
    · exact absurd h (by simp)
    · rename_i hm
      rw [qiraatJ_khali, sinf_append] at h'
      rw [← Option.some.inj h, (itmam_sahih (sinf_lt bs) hm).2]
      exact masafa_adna v' _ (sinf_lt bs) hm h'
  itmam_none bs h v := by
    split at h
    · rename_i hm
      apply Decidable.byContradiction
      intro hq
      have := (qiraatJ_khali _).mp hq
      rw [ala_tahsub, (mayyit_iff bs).mp hm v] at this
      exact Bool.noConfusion this
    · exact absurd h (by simp)

theorem maqbul_iffJ (bs : List Bool) : marifa.Maqbul bs ↔ qabulC (sinf bs) = true := qiraatJ_khali bs

/-- **القراءةُ واحدة:** لا ثنائيَّ بجملتين مرخَّصتين. -/
theorem qiraa_wahida {S S' : Jumla} {bs : List Bool} (h : S ∈ marifa.qiraat bs) (h' : S' ∈ marifa.qiraat bs) : S = S' := by
  have h1 : S ∈ qiraatJ bs := h
  have h2 : S' ∈ qiraatJ bs := h'
  unfold qiraatJ at h1 h2
  split at h1
  · rename_i hq
    rw [ite_eq_left hq] at h2
    rw [Option.mem_toList] at h1 h2
    rw [h1] at h2
    exact Option.some.inj h2
  · exact absurd h1 List.not_mem_nil

/-! ## ٢. الخانةُ التي يسقط عندها المردود، وأسبابُه -/

/-- أوّلُ خانةٍ يموت عندها الصنف. -/
def saqtaF : Nat → List Bool → Nat
  | _, [] => 0
  | c, b :: bs => if c = mayyit then 0 else saqtaF (naql c b) bs + 1

theorem saqtaF_sahih : ∀ (bs : List Bool) (c : Nat), runC c bs = mayyit →
    saqtaF c bs ≤ bs.length ∧ runC c (bs.take (saqtaF c bs)) = mayyit ∧ ∀ j < saqtaF c bs, runC c (bs.take j) ≠ mayyit
  | [], c, h => ⟨Nat.le_refl _, h, fun j hj => absurd hj (by simp [saqtaF])⟩
  | b :: bs, c, h => by
    unfold saqtaF
    split
    · rename_i hc
      exact ⟨Nat.zero_le _, hc, fun j hj => absurd hj (Nat.not_lt_zero j)⟩
    · rename_i hc
      obtain ⟨a1, a2, a3⟩ := saqtaF_sahih bs (naql c b) h
      refine ⟨by rw [List.length_cons]; omega, a2, fun j hj => ?_⟩
      cases j with
      | zero => exact hc
      | succ j => exact a3 j (by omega)

/-- أسبابُ ردّ الثنائيّ عند خانةٍ: أسبابُ الرموز التي تبدأ بما قُرئ إلى تلك الخانة. -/
def asbabRadd (bs : List Bool) (i : Nat) : List Sabab :=
  let s := runA khatwaB (0, 1) (bs.take (i - 1))
  asbabM s.1 (2 * s.2 + (bs.getD (i - 1) false).toNat)

/-- الميّتُ من الرموز ميّتٌ من الخانات. -/
theorem runB_mayyit : ∀ (v : List Bool) (m : Nat), (runA khatwaB (96, m) v).1 = 96
  | [], _ => rfl
  | b :: v, m => by
    show (runA khatwaB (khatwaB (96, m) b) v).1 = 96
    unfold khatwaB
    split
    · exact runB_mayyit v _
    · rw [show Law.δ (96, m).1 (2 * (96, m).2 + b.toNat - 128) = 96 from Law.δ_big _ (Nat.le_refl 96)]
      exact runB_mayyit v _

/-- الرموزُ التامّةُ في بادئةٍ حيّةٍ لا يردّها القانون. -/
theorem rumuz_hayy {bs : List Bool} (h : sinf bs ≠ mayyit) : Law.run 0 (rumuz bs).1 < 96 := by
  apply Decidable.byContradiction
  intro hn
  have he : Law.run 0 (rumuz bs).1 = 96 := by
    have := Law.run_lt68 0 (rumuz bs).1 (by decide)
    omega
  refine h ((mayyit_iff bs).mpr fun v => ?_)
  unfold LB FB
  rw [runA_append, runB_rumuz bs 0, he, runB_mayyit]
  simp only [show Law.Fwaqf 96 = false by decide, Bool.and_false]

/-- **أسبابُ الردّ مستوفاة:** المردودُ إلى خانة سقوطه رموزٌ تامّةٌ ‎`u`‎ لا يردّها القانون، ثمّ بدايةُ رمزٍ ‎`p`‎؛ وكلُّ رمزٍ يبدأ بـ‎`p`‎ يمنعه بعد
‎`u`‎ سببٌ من القائمة، وكلُّ سببٍ في القائمة سببُ رمزٍ منها. -/
theorem asbabRadd_tamm {bs : List Bool} (h : sinf bs = mayyit) :
    ∃ u p, bs.take (saqtaF 0 bs) = AlaBitat.kataba u ++ p ∧ p ≠ [] ∧ p.length ≤ 7 ∧ Law.run 0 u < 96 ∧
      (∀ a < 128, p <+: bitat 7 a → ∃ r ∈ asbabRadd bs (saqtaF 0 bs), sabab (Law.run 0 u) a = some r) ∧
      ∀ r ∈ asbabRadd bs (saqtaF 0 bs), ∃ a < 128, p <+: bitat 7 a ∧ sabab (Law.run 0 u) a = some r := by
  obtain ⟨h1, h2, h3⟩ := saqtaF_sahih bs 0 h
  have h0 : saqtaF 0 bs ≠ 0 := fun e => by
    rw [e] at h2
    have h2' : runC 0 [] = mayyit := h2
    exact absurd h2' (by decide)
  obtain ⟨i, hi⟩ : ∃ i, saqtaF 0 bs = i + 1 := ⟨saqtaF 0 bs - 1, by omega⟩
  rw [hi] at h1 h2 ⊢
  have hlt : i < bs.length := by omega
  have ht : bs.take (i + 1) = bs.take i ++ [bs.getD i false] := by
    rw [List.take_succ_eq_append_getElem hlt, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hlt]
    rfl
  have hs := runC_phi (bs.take i) (0, 1) baligh_ibtida
  rw [phi_ibtida] at hs
  have hh : sinf (bs.take i) ≠ mayyit := h3 i (by omega)
  have hd : phi (runA khatwaB (0, 1) (bs.take i)) ≠ mayyit := by rw [← hs.1]; exact hh
  have hk : phi (khatwaB (runA khatwaB (0, 1) (bs.take i)) (bs.getD i false)) = mayyit := by
    have h2' := h2
    rw [ht, show runC 0 (bs.take i ++ [bs.getD i false]) = phi (runA khatwaB (0, 1) (bs.take i ++ [bs.getD i false])) by
      have := (runC_phi (bs.take i ++ [bs.getD i false]) (0, 1) baligh_ibtida).1
      rw [phi_ibtida] at this; exact this, runA_append] at h2'
    exact h2'
  have hl := (la_suqut_bila_sabab hs.2 hd _ hk).1
  have e : asbabRadd bs (i + 1) = asbabM (runA khatwaB (0, 1) (bs.take i)).1
      (2 * (runA khatwaB (0, 1) (bs.take i)).2 + (bs.getD i false).toNat) := rfl
  rw [e]
  rw [runB_rumuz (bs.take i) 0] at hl ⊢
  have hb := rumuz_baqi (bs.take i)
  have hq : 2 * (2 ^ (rumuz (bs.take i)).2.length + qima (rumuz (bs.take i)).2) + (bs.getD i false).toNat =
      2 ^ ((rumuz (bs.take i)).2 ++ [bs.getD i false]).length + qima ((rumuz (bs.take i)).2 ++ [bs.getD i false]) := by
    rw [qima_snoc, List.length_append, List.length_singleton, Nat.pow_succ]; omega
  have hp : ((rumuz (bs.take i)).2 ++ [bs.getD i false]).length ≤ 7 := by
    rw [List.length_append, List.length_singleton]; omega
  simp only at hl ⊢
  rw [hq] at hl ⊢
  refine ⟨(rumuz (bs.take i)).1, (rumuz (bs.take i)).2 ++ [bs.getD i false], ?_, by simp, hp, rumuz_hayy hh,
    fun a ha hpa => ?_, fun r hr => ?_⟩
  · rw [ht, ← List.append_assoc, rumuz_radd]
  · obtain ⟨r, hr⟩ := Option.isSome_iff_exists.mp (hl a ((mem_mumkina hp a).mpr ⟨ha, hpa⟩))
    exact ⟨r, mem_asbabM.mpr ⟨a, (mem_mumkina hp a).mpr ⟨ha, hpa⟩, hr⟩, hr⟩
  · obtain ⟨a, ha, hr'⟩ := mem_asbabM.mp hr
    obtain ⟨h1, h2⟩ := (mem_mumkina hp a).mp ha
    exact ⟨a, h1, h2, hr'⟩

/-! ## ٣. تفسيرُ كلّ ثنائيّ -/

/-- نتيجةُ التفسير. -/
inductive Natija
  /-- مقبولٌ بجملته. -/
  | maqbul (S : Jumla)
  /-- ناقصٌ بأقصر ما يُتمّه. -/
  | naqis (itmam : List Bool)
  /-- مردودٌ عند خانةٍ بأسبابها. -/
  | mardud (khana : Nat) (asbab : List Sabab)
  deriving DecidableEq, Repr

/-- **تفسيرُ الثنائيّ**: دالّةٌ تامّةٌ على الثنائيّات كلّها. -/
def fassir (bs : List Bool) : Natija :=
  let c := sinf bs
  if qabulC c then .maqbul ((Dal.qattaJumla (rumuz bs).1).getD [])
  else if c = mayyit then .mardud (saqtaF 0 bs) (asbabRadd bs (saqtaF 0 bs))
  else .naqis (itmam c)

/-- المقبول: جملتُه مرخَّصةٌ وهذه كتابتُها، والعكس. -/
theorem fassir_maqbul (bs : List Bool) (S : Jumla) : fassir bs = .maqbul S ↔ Rukhsa S ∧ katabaJ S = bs := by
  rw [← qiraatJ_iff]
  unfold fassir qiraatJ
  simp only
  by_cases hq : qabulC (sinf bs) = true
  · rw [ite_eq_left hq, ite_eq_left hq]
    obtain ⟨S', hS'⟩ := (maqbul_jumla bs).mp hq
    have hm := (qiraatJ_iff bs S').mpr hS'
    unfold qiraatJ at hm
    rw [ite_eq_left hq, Option.mem_toList] at hm
    rw [hm]
    simp only [Option.getD_some, Option.toList_some, List.mem_singleton]
    exact ⟨fun e => (Natija.maqbul.inj e).symm, fun e => by rw [e]⟩
  · rw [ite_eq_right hq, ite_eq_right hq]
    constructor
    · intro e; split at e <;> exact absurd e (by simp)
    · intro e; exact absurd e List.not_mem_nil

/-- الناقص: لا جملةَ مرخَّصةً له، وله أقصرُ إتمام. -/
theorem fassir_naqis (bs v : List Bool) (h : fassir bs = .naqis v) :
    (∀ S, Rukhsa S → katabaJ S ≠ bs) ∧ (∃ S, Rukhsa S ∧ katabaJ S = bs ++ v) ∧
      ∀ v' S, Rukhsa S → katabaJ S = bs ++ v' → v.length ≤ v'.length := by
  unfold fassir at h
  simp only at h
  split at h
  · exact absurd h (by simp)
  · rename_i hq
    split at h
    · exact absurd h (by simp)
    · rename_i hm
      have e : itmam (sinf bs) = v := Natija.naqis.inj h
      obtain ⟨h1, h2⟩ := itmam_sahih (sinf_lt bs) hm
      refine ⟨fun S hS e' => hq ((maqbul_jumla bs).mpr ⟨S, hS, e'⟩), ?_, fun v' S hS e' => ?_⟩
      · rw [e, ← sinf_append] at h1
        exact (maqbul_jumla _).mp h1
      · have := (maqbul_jumla _).mpr ⟨S, hS, e'⟩
        rw [sinf_append] at this
        rw [← e, h2]
        exact masafa_adna v' _ (sinf_lt bs) hm this

/-- المردود: لا يُتمّ من خانته، وكلُّ ما قبلها يُتمّ، وأسبابُه مستوفاة. -/
theorem fassir_mardud (bs : List Bool) (i : Nat) (L : List Sabab) (h : fassir bs = .mardud i L) :
    i ≤ bs.length ∧ (∀ v S, Rukhsa S → katabaJ S ≠ bs.take i ++ v) ∧
      (∀ j < i, ∃ v S, Rukhsa S ∧ katabaJ S = bs.take j ++ v) ∧
      ∃ u p, bs.take i = AlaBitat.kataba u ++ p ∧ p ≠ [] ∧ p.length ≤ 7 ∧ Law.run 0 u < 96 ∧
        (∀ a < 128, p <+: bitat 7 a → ∃ r ∈ L, sabab (Law.run 0 u) a = some r) ∧
        ∀ r ∈ L, ∃ a < 128, p <+: bitat 7 a ∧ sabab (Law.run 0 u) a = some r := by
  unfold fassir at h
  simp only at h
  split at h
  · exact absurd h (by simp)
  · split at h
    · rename_i hm
      obtain ⟨e1, e2⟩ := Natija.mardud.inj h
      obtain ⟨a1, a2, a3⟩ := saqtaF_sahih bs 0 hm
      rw [e1] at a1 a2 a3 e2
      have ht := asbabRadd_tamm hm
      rw [e1, e2] at ht
      refine ⟨a1, fun v S hS e => ?_, fun j hj => ?_, ht⟩
      · have := (maqbul_jumla _).mpr ⟨S, hS, e⟩
        rw [ala_tahsub, (mayyit_iff (bs.take i)).mp a2 v] at this
        exact Bool.noConfusion this
      · obtain ⟨h1, _⟩ := itmam_sahih (sinf_lt (bs.take j)) (a3 j hj)
        rw [← sinf_append] at h1
        exact ⟨_, (maqbul_jumla _).mp h1⟩
    · exact absurd h (by simp)

/-! ## ٤. التوليد -/

theorem mutadarrij : Mutadarrij naql qabulC 0 7 where
  mujab := by decide
  tul bs h := by
    have h' : qabulC (sinf bs) = true := h
    rw [ala_tahsub, LB_iff] at h'
    have hl := rumuz_radd bs
    rw [h'.1, List.append_nil] at hl
    have hn : (rumuz bs).1 ≠ [] := fun e => by
      rw [e] at h'
      exact absurd h'.2 (by decide)
    obtain ⟨m, hm⟩ : ∃ m, (rumuz bs).1.length = m + 1 :=
      ⟨(rumuz bs).1.length - 1, by have := List.length_pos_iff.mpr hn; omega⟩
    exact ⟨m, by rw [← hl, length_kataba, hm]⟩
  mawjud m := by
    unfold adad
    rw [List.countP_pos_iff]
    refine ⟨kataba (List.replicate (m + 1) 0), (mem_kullTul _ _).mpr (by rw [length_kataba, List.length_replicate]), ?_⟩
    have hr : ∀ (k q : Nat), (q = 0 ∨ q = 1) → Law.run q (List.replicate (k + 1) 0) = 1 := by
      intro k
      induction k with
      | zero => intro q hq; rcases hq with rfl | rfl <;> decide
      | succ k ih =>
        intro q hq
        show Law.run (Law.δ q 0) (List.replicate (k + 1) 0) = 1
        have : Law.δ q 0 = 1 := by rcases hq with rfl | rfl <;> decide
        rw [this]; exact ih 1 (Or.inr rfl)
    show qabulC (sinf (kataba (List.replicate (m + 1) 0))) = true
    rw [ala_tahsub, LB_kataba _ (fun a ha => by rw [(List.mem_replicate.mp ha).2]; decide)]
    unfold Dal.Thulathiyya.f
    rw [hr m 0 (Or.inl rfl)]; decide

theorem naql_dun : ∀ c < adadAsnaf, ∀ b, naql c b < adadAsnaf := fun _ hc b => naql_lt hc b

/-- انتقالاتُ الأصناف مصفوفةً، للحساب. -/
def naqlJadwal : Array (Nat × Nat) := Array.ofFn (n := adadAsnaf) fun c => (naql c.val false, naql c.val true)

/-- الانتقالُ من المصفوفة. -/
def naqlS (c : Nat) (b : Bool) : Nat := bif b then (naqlJadwal.getD c (0, 0)).2 else (naqlJadwal.getD c (0, 0)).1

/-- وهو الانتقالُ نفسُه، على الأعداد كلّها. -/
theorem naqlS_eq : naqlS = naql := by
  funext c b
  unfold naqlS naqlJadwal
  by_cases hc : c < adadAsnaf
  · have e : (Array.ofFn (n := adadAsnaf) fun c => (naql c.val false, naql c.val true)).getD c (0, 0) =
        (naql c false, naql c true) := by simp [Array.getD, hc]
    rw [e]; cases b <;> rfl
  · have e : (Array.ofFn (n := adadAsnaf) fun c => (naql c.val false, naql c.val true)).getD c (0, 0) = (0, 0) := by
      simp [Array.getD, hc]
    have hp : 2 ^ (10 * adadAsnaf) ≤ 2 ^ (10 * c) := Nat.pow_le_pow_right (by decide) (by omega)
    have h0 : ∀ n, n < 2 ^ (10 * adadAsnaf) → khana n 10 c = 0 := fun n hn => by
      show (n >>> (10 * c)) % 2 ^ 10 = 0
      rw [Nat.shiftRight_eq_div_pow, Nat.div_eq_of_lt (Nat.lt_of_lt_of_le hn hp)]
    rw [e]
    cases b
    · exact (h0 naql0 (by decide +kernel)).symm
    · exact (h0 naql1 (by decide +kernel)).symm

/-- الجملةُ (خاناتُها) من رقمها. -/
def jumlaRaqm (n : Nat) : List Bool := maqbulJ naqlS qabulC adadAsnaf 7 0 n

/-- رقمُ الجملة من خاناتها. -/
def raqmJumla (bs : List Bool) : Nat := raqmJ naqlS qabulC adadAsnaf 7 0 bs

theorem jumlaRaqm_raqm {bs : List Bool} (h : qabulC (sinf bs) = true) : jumlaRaqm (raqmJumla bs) = bs := by
  unfold jumlaRaqm raqmJumla
  rw [naqlS_eq, raqmJ_eq naql_dun (by decide) mutadarrij h, maqbulJ_eq naql_dun (by decide) (by decide)]
  exact (tarqim mutadarrij).1 bs h

theorem jumlaRaqm_maqbul (n : Nat) : qabulC (sinf (jumlaRaqm n)) = true ∧ raqmJumla (jumlaRaqm n) = n := by
  have e : jumlaRaqm n = maqbulRaqm naql qabulC 0 7 n := by
    unfold jumlaRaqm
    rw [naqlS_eq]
    exact maqbulJ_eq naql_dun (by decide) (by decide) n
  obtain ⟨h1, h2⟩ := (tarqim mutadarrij).2 n
  have h1' : qabulC (sinf (jumlaRaqm n)) = true := by rw [e]; exact h1
  refine ⟨h1', ?_⟩
  unfold raqmJumla
  rw [naqlS_eq, raqmJ_eq naql_dun (by decide) mutadarrij h1', e, h2]

/-- **التوليد:** الثنائيُّ رقم ‎`n`‎ بين الثنائيّات يولّد الجملةَ رقم ‎`n`‎ بين الجمل المرخَّصة. -/
def wallid (a : List Bool) : List Bool := jumlaRaqm (raqm a)

/-- **العنوان:** ثنائيُّ رقم الجملة. -/
def unwan (bs : List Bool) : List Bool := minRaqm (raqmJumla bs)

/-- العنوانُ يُستردّ من المولَّد. -/
theorem unwan_wallid (a : List Bool) : unwan (wallid a) = a :=
  (congrArg minRaqm (jumlaRaqm_maqbul (raqm a)).2).trans (minRaqm_raqm a)

/-- والمقبولُ يُستردّ من عنوانه. -/
theorem wallid_unwan {bs : List Bool} (h : qabulC (sinf bs) = true) : wallid (unwan bs) = bs :=
  (congrArg jumlaRaqm (raqm_minRaqm (raqmJumla bs))).trans (jumlaRaqm_raqm h)

/-- لا عنوانان لمولَّدٍ واحد. -/
theorem wallid_injective {a a' : List Bool} (e : wallid a = wallid a') : a = a' := by
  rw [← unwan_wallid a, e, unwan_wallid]

/-- **الجملةُ من ثنائيّها.** -/
def tawlid (a : List Bool) : Jumla := (Dal.qattaJumla (rumuz (wallid a)).1).getD []

/-- **الثنائيُّ من جملته.** -/
def unwanJ (S : Jumla) : List Bool := unwan (katabaJ S)

/-- كلُّ ثنائيٍّ يولّد جملةً مرخَّصة، كتابتُها هي المولَّدة. -/
theorem tawlid_murakhkhas (a : List Bool) : Rukhsa (tawlid a) ∧ katabaJ (tawlid a) = wallid a := by
  have hq : qabulC (sinf (wallid a)) = true := (jumlaRaqm_maqbul (raqm a)).1
  obtain ⟨S, hS⟩ := (maqbul_jumla _).mp hq
  have hm := (qiraatJ_iff (wallid a) S).mpr hS
  unfold qiraatJ at hm
  rw [ite_eq_left hq, Option.mem_toList] at hm
  unfold tawlid
  rw [hm]
  exact hS

theorem unwanJ_tawlid (a : List Bool) : unwanJ (tawlid a) = a := by
  unfold unwanJ
  rw [(tawlid_murakhkhas a).2, unwan_wallid]

/-- لا جملتان مرخَّصتان بكتابةٍ واحدة. -/
theorem katabaJ_injective {S S' : Jumla} (h : Rukhsa S) (h' : Rukhsa S') (e : katabaJ S = katabaJ S') : S = S' :=
  qiraa_wahida (bs := katabaJ S) ((qiraatJ_iff _ _).mpr ⟨h, rfl⟩) ((qiraatJ_iff _ _).mpr ⟨h', e.symm⟩)

theorem tawlid_unwanJ {S : Jumla} (h : Rukhsa S) : tawlid (unwanJ S) = S := by
  obtain ⟨h1, h2⟩ := tawlid_murakhkhas (unwanJ S)
  refine katabaJ_injective h1 h ?_
  rw [h2]
  exact wallid_unwan ((maqbul_jumla _).mpr ⟨S, h, rfl⟩)

/-- الترقيمُ مستوفٍ حقولَ المواصفة. -/
def tarqimJ : Tarqim marifa where
  wallid := wallid
  unwan := unwan
  maqbul a := (maqbul_iffJ (wallid a)).mpr (jumlaRaqm_maqbul (raqm a)).1
  unwan_wallid := unwan_wallid
  wallid_unwan bs h := wallid_unwan ((maqbul_iffJ bs).mp h)

/-! ## ٥. الميزانُ محسوبًا -/

/-- عددُ المقبول والناقص والمردود بين الثنائيّات بطول ‎`n`‎. -/
def mizanJ (n : Nat) : Nat × Nat × Nat :=
  let a := ((sufuf naqlS qabulC adadAsnaf n).headD #[]).getD 0 0
  let d := ((sufuf naqlS (· == mayyit) adadAsnaf n).headD #[]).getD 0 0
  (a, 2 ^ n - a - d, d)

theorem hukm_maqbul (bs : List Bool) : (decide (marifa.hukm bs = .maqbul)) = qabulC (runC 0 bs) := by
  have h := (marifa.thulathiyya bs).1
  rw [maqbul_iffJ bs] at h
  exact Bool.eq_iff_iff.mpr (by rw [decide_eq_true_iff]; exact h)

theorem hukm_mardud (bs : List Bool) : (decide (marifa.hukm bs = .mardud)) = (runC 0 bs == mayyit) := by
  have h : marifa.hukm bs = .mardud ↔ sinf bs = mayyit := by
    unfold hukm marifa
    simp only
    by_cases hm : sinf bs = mayyit
    · rw [ite_eq_left hm]; exact ⟨fun _ => hm, fun _ => rfl⟩
    · rw [ite_eq_right hm]
      constructor
      · intro e; split at e <;> simp_all
      · intro e; exact absurd e hm
  exact Bool.eq_iff_iff.mpr (by rw [decide_eq_true_iff, beq_iff_eq]; exact h)

/-- **الميزانُ المحسوبُ هو العدّ:** أعدادُ الأحكام الثلاثة على الثنائيّات كلّها بطول ‎`n`‎، ومجموعُها ‎`2ⁿ`‎. -/
theorem mizanJ_sahih (n : Nat) :
    mizanJ n = ((kullTul n).countP (marifa.hukm · = .maqbul), (kullTul n).countP (marifa.hukm · = .naqis),
      (kullTul n).countP (marifa.hukm · = .mardud)) ∧
    (mizanJ n).1 + (mizanJ n).2.1 + (mizanJ n).2.2 = 2 ^ n := by
  have hm := marifa.mizan n
  have ha : ((sufuf naql qabulC adadAsnaf n).headD #[]).getD 0 0 = (kullTul n).countP (marifa.hukm · = .maqbul) := by
    rw [sufuf_ras naql_dun n 0 (by decide)]
    unfold adad
    congr 1
    funext v
    exact (hukm_maqbul v).symm
  have hd : ((sufuf naql (· == mayyit) adadAsnaf n).headD #[]).getD 0 0 = (kullTul n).countP (marifa.hukm · = .mardud) := by
    rw [sufuf_ras naql_dun n 0 (by decide)]
    unfold adad
    congr 1
    funext v
    exact (hukm_mardud v).symm
  unfold mizanJ
  simp only
  rw [naqlS_eq, ha, hd]
  constructor
  · refine Prod.ext rfl (Prod.ext ?_ rfl)
    simp only; omega
  · omega

/-- نوعُ النتيجة. -/
def Natija.naw : Natija → Marifa.Hukm
  | .maqbul _ => .maqbul
  | .naqis _ => .naqis
  | .mardud _ _ => .mardud

theorem fassir_naw (bs : List Bool) : (fassir bs).naw = marifa.hukm bs := by
  have h1 := hukm_maqbul bs
  have h2 := hukm_mardud bs
  unfold fassir
  simp only
  split
  · rename_i hq
    have hq' : qabulC (runC 0 bs) = true := hq
    rw [hq', decide_eq_true_iff] at h1
    exact h1.symm
  · rename_i hq
    have hq' : qabulC (runC 0 bs) = false := Bool.eq_false_iff.mpr hq
    rw [hq', decide_eq_false_iff_not] at h1
    split
    · rename_i hm
      have hm' : (runC 0 bs == mayyit) = true := beq_iff_eq.mpr hm
      rw [hm', decide_eq_true_iff] at h2
      exact h2.symm
    · rename_i hm
      have hm' : (runC 0 bs == mayyit) = false := beq_eq_false_iff_ne.mpr hm
      rw [hm', decide_eq_false_iff_not] at h2
      show Marifa.Hukm.naqis = marifa.hukm bs
      cases e : marifa.hukm bs with
      | maqbul => exact absurd e h1
      | naqis => rfl
      | mardud => exact absurd e h2

/-! ## ٦. الحدودُ الدنيا -/

/-- سلسلةُ الرموز يقبلها القانون إذا وفقط إذا كانت سلسلةَ جملةٍ مرخَّصة. -/
theorem maqbul_silsila (l : List Nat) : Dal.Thulathiyya.f l = true ↔ ∃ S, Rukhsa S ∧ Law.sentChain S = l := by
  constructor
  · intro h
    obtain ⟨S, hS, e⟩ := JabrTadriji.jumla_tamma l ((lic_iff l).mpr h)
    exact ⟨S, hS, e⟩
  · rintro ⟨S, hS, e⟩
    rw [← e]
    exact rukhsa_f hS

/-- **على الرموز، بلا ترميز:** آلةٌ بثلاثٍ وثمانين حالةً تقرأ رمزًا رمزًا وتحكم حكمَ الترخيص. -/
theorem rumuz_83 (l : List Nat) :
    runA Dal.Thulathiyya.delta83 (jadwalJ.sinfOf 0) l < 83 ∧
      (Dal.Thulathiyya.F83 (runA Dal.Thulathiyya.delta83 (jadwalJ.sinfOf 0) l) = true ↔
        ∃ S, Rukhsa S ∧ Law.sentChain S = l) := by
  refine ⟨Dal.Thulathiyya.ala83.2 l, ?_⟩
  rw [← maqbul_silsila]
  exact Bool.eq_iff_iff.mp (Dal.Thulathiyya.ala83.1 l)

/-- بدلُ ما ليس خليّةً ولا حدًّا: ألفٌ بحركة، وكلاهما يردّه القانون من كلّ حالة. -/
def badal (a : Nat) : Nat := if a < 117 then a else 8

theorem badal_lt (a : Nat) : badal a < 117 := by
  unfold badal
  split <;> omega

theorem delta_badal (q a : Nat) : Law.δ q (badal a) = Law.δ q a := by
  unfold badal
  split
  · rfl
  · unfold Law.δ
    rw [ite_eq_left (show 96 ≤ q ∨ 117 ≤ a by omega)]
    split
    · rfl
    · simp

theorem f_badal (l : List Nat) : Dal.Thulathiyya.f (l.map badal) = Dal.Thulathiyya.f l := by
  have h : ∀ (l : List Nat) (q : Nat), Law.run q (l.map badal) = Law.run q l := by
    intro l
    induction l with
    | nil => intro q; rfl
    | cons a l ih =>
      intro q
      show Law.run (Law.δ q (badal a)) (l.map badal) = Law.run (Law.δ q a) l
      rw [delta_badal]
      exact ih _
  unfold Dal.Thulathiyya.f
  rw [h]

/-- **ولا آلةَ على الرموز بأقلّ:** كلُّ آلةٍ تقرأ رمزًا رمزًا وتحكم على سلاسل الرموز الـ117 حكمَ الترخيص لها 83 حالةً فأكثر. -/
theorem ramz_83 {σ : Type} (δ' : σ → Nat → σ) (F' : σ → Bool) (q0 : σ)
    (h : ∀ l : List Nat, (∀ a ∈ l, a < 117) → (F' (runA δ' q0 l) = true ↔ ∃ S, Rukhsa S ∧ Law.sentChain S = l))
    (L : List σ) (hL : ∀ l : List Nat, (∀ a ∈ l, a < 117) → runA δ' q0 l ∈ L) : 83 ≤ L.length := by
  have hb : ∀ l : List Nat, ∀ a ∈ l.map badal, a < 117 := by
    intro l a ha
    obtain ⟨b, _, rfl⟩ := List.mem_map.mp ha
    exact badal_lt b
  have hr : ∀ (l : List Nat) (q : σ), runA (fun s a => δ' s (badal a)) q l = runA δ' q (l.map badal) := by
    intro l
    induction l with
    | nil => intro q; rfl
    | cons a l ih => intro q; exact ih _
  have hf : ∀ u, F' (runA (fun s a => δ' s (badal a)) q0 u) = Dal.Thulathiyya.f u := fun u => by
    rw [hr u q0, ← f_badal u]
    exact Bool.eq_iff_iff.mpr ((h _ (hb u)).trans (maqbul_silsila _).symm)
  have hm := Dal.Thulathiyya.la_aqall _ F' q0 hf
  have h83 := Dal.Thulathiyya.adad_mawadi.1
  have hn : (HankelJadwal.kalimatJ.map fun w => runA δ' q0 (w.map badal)).Nodup := by
    unfold List.Nodup
    rw [List.pairwise_map, List.pairwise_iff_getElem]
    intro i j hi hj hij
    have := hm i j _ _ (List.getElem?_eq_getElem hi) (List.getElem?_eq_getElem hj) (by omega)
    rw [hr, hr] at this
    exact this
  have := Nizam.Kifaya.tul_le hn (m := L) (fun x hx => by
    obtain ⟨w, _, rfl⟩ := List.mem_map.mp hx
    exact hL _ (hb w))
  rw [List.length_map, h83] at this
  exact this

/-- **ولا ترميزَ رمزًا رمزًا ينزل عنها:** أيًّا كانت خاناتُ كلّ رمزٍ من الـ117 وأطوالُها، فكلُّ آلةٍ على الخانات تحكم على كتابة سلاسلها حكمَ الترخيص لها
عند حدود الرموز وحدها 83 حالةً فأكثر. -/
theorem tarmiz_83 (e : Nat → List Bool) {σ : Type} (δ' : σ → Bool → σ) (F' : σ → Bool) (q0 : σ)
    (h : ∀ l : List Nat, (∀ a ∈ l, a < 117) →
      (F' (runA δ' q0 (l.flatMap e)) = true ↔ ∃ S, Rukhsa S ∧ Law.sentChain S = l))
    (L : List σ) (hL : ∀ l : List Nat, (∀ a ∈ l, a < 117) → runA δ' q0 (l.flatMap e) ∈ L) : 83 ≤ L.length := by
  have hr : ∀ (l : List Nat) (q : σ), runA (fun s a => runA δ' s (e a)) q l = runA δ' q (l.flatMap e) := by
    intro l
    induction l with
    | nil => intro q; rfl
    | cons a l ih =>
      intro q
      rw [List.flatMap_cons, runA_append]
      exact ih _
  refine ramz_83 (fun s a => runA δ' s (e a)) F' q0 (fun l hl => ?_) L (fun l hl => ?_)
  · rw [hr]; exact h l hl
  · rw [hr]; exact hL l hl

/-- **و«رمزًا رمزًا» شرط:** لو جاز أن تُرمَّز السلسلةُ كلُّها دفعةً لكفت ثلاثُ حالات، بلا فقدٍ في الكتابة: خانةٌ أولى بالحكم، ثمّ الكتابةُ المعلنة. فالحكمُ
حينئذٍ في الترميز لا في الآلة (مثالُ المراجع المستقلّ). -/
theorem tarmiz_kulli : ∃ (g : List Nat → List Bool) (δ' : Nat → Bool → Nat) (F' : Nat → Bool),
    (∀ l l', (∀ a ∈ l, a < 117) → (∀ a ∈ l', a < 117) → g l = g l' → l = l') ∧
    ∀ l, runA δ' 0 (g l) < 3 ∧ (F' (runA δ' 0 (g l)) = true ↔ ∃ S, Rukhsa S ∧ Law.sentChain S = l) := by
  let d : Nat → Bool → Nat := fun s b => if s = 0 then (if b then 1 else 2) else s
  have hs : ∀ (bs : List Bool) (s : Nat), s ≠ 0 → runA d s bs = s := by
    intro bs
    induction bs with
    | nil => intro s _; rfl
    | cons b bs ih =>
      intro s h
      show runA d (d s b) bs = s
      have : d s b = s := by show (if s = 0 then _ else s) = s; rw [ite_eq_right h]
      rw [this]; exact ih s h
  refine ⟨fun l => Dal.Thulathiyya.f l :: AlaBitat.kataba l, d, fun s => s == 1, fun l l' hl hl' h => ?_, fun l => ?_⟩
  · exact kataba_injective (fun a ha => Nat.lt_trans (hl a ha) (by decide)) (fun a ha => Nat.lt_trans (hl' a ha) (by decide))
      (List.cons.inj h).2
  · rw [← maqbul_silsila]
    have key : ∀ b, runA d 0 (b :: AlaBitat.kataba l) = if b then 1 else 2 := by
      intro b
      cases b
      · exact hs _ 2 (by decide)
      · exact hs _ 1 (by decide)
    show runA d 0 (Dal.Thulathiyya.f l :: AlaBitat.kataba l) < 3 ∧
      ((runA d 0 (Dal.Thulathiyya.f l :: AlaBitat.kataba l) == 1) = true ↔ Dal.Thulathiyya.f l = true)
    rw [key]
    cases Dal.Thulathiyya.f l <;> decide

/-- **الذاكرة:** آلةٌ حالتُها ‎`k`‎ من الخانات تحكم حكمَ القانون على كلّ ثنائيٍّ إذا وفقط إذا كانت ‎`k ≥ 10`‎. -/
theorem dhakira (k : Nat) :
    (∃ (δ' : List Bool → Bool → List Bool) (F' : List Bool → Bool) (q0 : List Bool),
      ∀ bs, (runA δ' q0 bs).length = k ∧ F' (runA δ' q0 bs) = LB bs) ↔ 10 ≤ k := by
  constructor
  · rintro ⟨δ', F', q0, h⟩
    have := la_aqall δ' F' q0 (fun bs => (h bs).2) (kullTul k) (fun bs => (mem_kullTul k _).mpr (h bs).1)
    rw [length_kullTul] at this
    apply Decidable.byContradiction
    intro hk
    have h2 : 2 ^ k ≤ 2 ^ 9 := Nat.pow_le_pow_right (by decide) (by omega)
    have h3 : adadAsnaf = 574 := rfl
    omega
  · intro hk
    have hp : adadAsnaf ≤ 2 ^ k :=
      Nat.le_trans (by decide : adadAsnaf ≤ 2 ^ 10) (Nat.pow_le_pow_right (by decide) hk)
    have hr : ∀ (bs : List Bool) (c : Nat), c < adadAsnaf →
        runA (fun s b => bitat k (naql (qima s) b)) (bitat k c) bs = bitat k (runC c bs) := by
      intro bs
      induction bs with
      | nil => intro c _; rfl
      | cons b bs ih =>
        intro c hc
        show runA _ (bitat k (naql (qima (bitat k c)) b)) bs = _
        rw [qima_bitat k c (by omega)]
        exact ih _ (naql_lt hc b)
    refine ⟨fun s b => bitat k (naql (qima s) b), fun s => qabulC (qima s), bitat k 0, fun bs => ?_⟩
    rw [hr bs 0 (by decide)]
    refine ⟨length_bitat k _, ?_⟩
    show qabulC (qima (bitat k (sinf bs))) = LB bs
    rw [qima_bitat k _ (Nat.lt_of_lt_of_le (sinf_lt bs) hp)]
    exact ala_tahsub bs

/-- **والطولُ الثابتُ شرط:** لو جاز أن يتغيّر طولُ الذاكرة لكفت تسعُ خاناتٍ فأقلّ. -/
theorem dhakira_mutaghayyira : ∃ (δ' : List Bool → Bool → List Bool) (F' : List Bool → Bool) (q0 : List Bool),
    ∀ bs, (runA δ' q0 bs).length ≤ 9 ∧ (F' (runA δ' q0 bs) = true ↔ ∃ S, Rukhsa S ∧ katabaJ S = bs) := by
  have hr : ∀ (bs : List Bool) (c : Nat), runA (fun s b => minRaqm (naql (raqm s) b)) (minRaqm c) bs = minRaqm (runC c bs) := by
    intro bs
    induction bs with
    | nil => intro c; rfl
    | cons b bs ih =>
      intro c
      show runA _ (minRaqm (naql (raqm (minRaqm c)) b)) bs = _
      rw [raqm_minRaqm]
      exact ih _
  refine ⟨fun s b => minRaqm (naql (raqm s) b), fun s => qabulC (raqm s), minRaqm 0, fun bs => ?_⟩
  rw [hr bs 0]
  refine ⟨(mem_dunTul 9 _).mp (List.mem_map_of_mem (List.mem_range.mpr (Nat.lt_of_lt_of_le (sinf_lt bs) (by decide)))), ?_⟩
  show qabulC (raqm (minRaqm (runC 0 bs))) = true ↔ _
  rw [raqm_minRaqm]
  exact maqbul_jumla bs

/-- **وبأيّ ترميزٍ رمزًا رمزًا** لا تنزل ذاكرةٌ ثابتةُ الطول عن سبع خانات. -/
theorem dhakira_tarmiz (e : Nat → List Bool) (k : Nat) (δ' : List Bool → Bool → List Bool) (F' : List Bool → Bool) (q0 : List Bool)
    (h : ∀ l : List Nat, (∀ a ∈ l, a < 117) → (runA δ' q0 (l.flatMap e)).length = k ∧
      (F' (runA δ' q0 (l.flatMap e)) = true ↔ ∃ S, Rukhsa S ∧ Law.sentChain S = l)) : 7 ≤ k := by
  have := tarmiz_83 e δ' F' q0 (fun l hl => (h l hl).2) (kullTul k) (fun l hl => (mem_kullTul k _).mpr (h l hl).1)
  rw [length_kullTul] at this
  apply Decidable.byContradiction
  intro hk
  have h2 : 2 ^ k ≤ 2 ^ 6 := Nat.pow_le_pow_right (by decide) (by omega)
  omega

/-- الرموزُ المستعملة: كلُّ خليّةٍ غيرِ الألف المتحرّكة، والحدّ. -/
def mustamala : List Nat := (List.range 117).filter fun a => !(a == 8 || a == 9 || a == 10)

theorem adad_mustamala : mustamala.length = 114 := by decide

/-- وهي رموزُ الجمل المرخَّصة، لا زائدَ ولا ناقص. -/
theorem mustamala_iff (a : Nat) : a ∈ mustamala ↔ ∃ S, Rukhsa S ∧ a ∈ Law.sentChain S := by
  constructor
  · intro h
    have key : ∀ a ∈ mustamala, Dal.Thulathiyya.f (if a = 116 then [0, 116, 0] else if a % 4 < 3 then [a] else [0, a]) = true ∧
        a ∈ (if a = 116 then [0, 116, 0] else if a % 4 < 3 then [a] else [0, a]) := by decide +kernel
    obtain ⟨h1, h2⟩ := key a h
    obtain ⟨S, hS, e⟩ := JabrTadriji.jumla_tamma _ ((lic_iff _).mpr h1)
    exact ⟨S, hS, by rw [e]; exact h2⟩
  · rintro ⟨S, hS, ha⟩
    have h := rukhsa_f hS
    have h1 := f_abjad h a ha
    unfold mustamala
    rw [List.mem_filter]
    refine ⟨List.mem_range.mpr h1, ?_⟩
    apply Decidable.byContradiction
    intro hn
    have hc : a = 8 ∨ a = 9 ∨ a = 10 := by
      simp only [Bool.not_eq_true', Bool.not_eq_false, Bool.or_eq_true, beq_iff_eq] at hn
      omega
    obtain ⟨u, v, e⟩ := List.append_of_mem ha
    have hr : Law.run 0 (Law.sentChain S) = 96 := by
      rw [e, Law.run_append]
      show Law.run (Law.δ (Law.run 0 u) a) v = 96
      have hd : ∀ q, Law.δ q a = 96 := fun q => by
        unfold Law.δ
        split
        · rfl
        · rcases hc with rfl | rfl | rfl <;> simp
      rw [hd, Law.run_dead]
    unfold Dal.Thulathiyya.f at h
    rw [hr] at h
    exact absurd h (by decide)

/-- السلاسلُ المرخَّصةُ من رمزين. -/
def zawjiyya : List (List Nat) :=
  ((List.range 117).flatMap fun a => (List.range 117).map fun b => [a, b]).filter Dal.Thulathiyya.f

theorem adad_zawjiyya : zawjiyya.length = 9436 := by decide +kernel

theorem nodup_zawjiyya : zawjiyya.Nodup := by
  apply List.Pairwise.filter
  rw [List.pairwise_flatMap]
  refine ⟨fun a _ => ?_, ?_⟩
  · rw [List.pairwise_map]
    exact List.Pairwise.imp (fun h e => h (List.cons.inj (List.cons.inj e).2).1) (List.nodup_range (n := 117))
  · refine List.Pairwise.imp ?_ (List.nodup_range (n := 117))
    intro a a' hne x hx y hy e
    obtain ⟨b, _, rfl⟩ := List.mem_map.mp hx
    obtain ⟨b', _, rfl⟩ := List.mem_map.mp hy
    exact hne (List.cons.inj e).1

/-- **سبعُ خاناتٍ لأطولِ رمز، لا أقلّ، ولو تفاوتت الأطوال:** ترميزٌ يكتب كلَّ رمزٍ وحده بـ‎`k`‎ خاناتٍ فأقلّ ولا يكتب جملتين مرخَّصتين كتابةً واحدة موجودٌ
إذا وفقط إذا كانت ‎`k ≥ 7`‎. فبستٍّ فأقلّ تُكتب 9436 جملةً من رمزين في 8191 سلسلةً لا يزيد طولُها على اثنتي عشرة خانة. -/
theorem khanat_jumal (k : Nat) :
    (∃ e : Nat → List Bool, (∀ S, Rukhsa S → ∀ a ∈ Law.sentChain S, (e a).length ≤ k) ∧
      ∀ S S', Rukhsa S → Rukhsa S' → (Law.sentChain S).flatMap e = (Law.sentChain S').flatMap e → S = S') ↔ 7 ≤ k := by
  constructor
  · rintro ⟨e, hl, hi⟩
    apply Decidable.byContradiction
    intro hk
    have hW : ∀ w ∈ zawjiyya, ∃ S, Rukhsa S ∧ Law.sentChain S = w := fun w hw =>
      (maqbul_silsila w).mp (List.mem_filter.mp hw).2
    have hnd : (zawjiyya.map fun w => w.flatMap e).Nodup := by
      unfold List.Nodup
      rw [List.pairwise_map]
      refine List.Pairwise.imp_of_mem (fun {w w'} hw hw' hne he => ?_) nodup_zawjiyya
      obtain ⟨S, hS, rfl⟩ := hW w hw
      obtain ⟨S', hS', rfl⟩ := hW w' hw'
      exact hne (by rw [hi S S' hS hS' he])
    have hle := Nizam.Kifaya.tul_le hnd (m := dunTul 12) (fun y hy => by
      obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hy
      rw [mem_dunTul]
      obtain ⟨S, hS, hSw⟩ := hW w hw
      obtain ⟨a, _, hb⟩ := List.mem_flatMap.mp (List.mem_filter.mp hw).1
      obtain ⟨b, _, rfl⟩ := List.mem_map.mp hb
      have ha := hl S hS a (by rw [hSw]; simp)
      have hb := hl S hS b (by rw [hSw]; simp)
      simp only [List.flatMap_cons, List.flatMap_nil, List.length_append, List.length_nil]
      omega)
    rw [List.length_map, adad_zawjiyya, length_dunTul] at hle
    exact absurd hle (by decide)
  · intro hk
    exact ⟨bitat 7, fun _ _ a _ => by rw [length_bitat]; exact hk, fun _ _ hS hS' e => katabaJ_injective hS hS' e⟩

/-- ولتمييز الرموز مفردةً وحده، بعرضٍ ثابتٍ ‎`k`‎: موجودٌ إذا وفقط إذا كانت ‎`k ≥ 7`‎. -/
theorem khanat (k : Nat) :
    (∃ e : Nat → List Bool, (∀ a ∈ mustamala, (e a).length = k) ∧ ∀ a ∈ mustamala, ∀ b ∈ mustamala, e a = e b → a = b) ↔
      7 ≤ k := by
  constructor
  · rintro ⟨e, hl, hi⟩
    have hm : mustamala.Nodup := List.Pairwise.filter _ List.nodup_range
    have hn : (mustamala.map e).Nodup := by
      unfold List.Nodup
      rw [List.pairwise_map]
      exact List.Pairwise.imp_of_mem (fun ha hb hne h => hne (hi _ ha _ hb h)) hm
    have := Nizam.Kifaya.tul_le hn (m := kullTul k) (fun y hy => by
      obtain ⟨a, ha, h⟩ := List.mem_map.mp hy
      exact (mem_kullTul k y).mpr (by rw [← h]; exact hl a ha))
    rw [List.length_map, length_kullTul, adad_mustamala] at this
    apply Decidable.byContradiction
    intro hk
    have h2 : 2 ^ k ≤ 2 ^ 6 := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  · intro hk
    have hp : 117 ≤ 2 ^ k := Nat.le_trans (by decide : 117 ≤ 2 ^ 7) (Nat.pow_le_pow_right (by decide) hk)
    have hb : ∀ a ∈ mustamala, a < 2 ^ k := fun a ha =>
      Nat.lt_of_lt_of_le (List.mem_range.mp (List.mem_filter.mp ha).1) hp
    refine ⟨bitat k, fun a _ => length_bitat k a, fun a ha b hb' e => ?_⟩
    rw [← qima_bitat k a (hb a ha), e, qima_bitat k b (hb b hb')]

/-- **ولا يكفي تمييزُ الرموز مفردةً:** ستُّ خاناتٍ فأقلّ تميّزها إن تفاوتت الأطوال، ولا تكفي لكتابة الجمل (`khanat_jumal`): فالكتابةُ المتّصلةُ تخلط. -/
theorem khanat_mutaghayyira : ∃ e : Nat → List Bool, (∀ S, Rukhsa S → ∀ a ∈ Law.sentChain S, (e a).length ≤ 6) ∧
    ∀ S S', Rukhsa S → Rukhsa S' → ∀ a ∈ Law.sentChain S, ∀ b ∈ Law.sentChain S', e a = e b → a = b := by
  refine ⟨minRaqm, fun S hS a ha => ?_, fun _ _ _ _ a _ b _ h => ?_⟩
  · exact (mem_dunTul 6 _).mp (List.mem_map_of_mem (List.mem_range.mpr (Nat.lt_of_lt_of_le (f_abjad (rukhsa_f hS) a ha) (by decide))))
  · have := congrArg raqm h
    rwa [raqm_minRaqm, raqm_minRaqm] at this

theorem hayy_raqm : ∀ q ∈ Dal.ThulathiyyaShuhud.mablughHalat, q < 96 → phi (q, 1) ≠ mayyit := by decide +kernel

/-- رموزٌ يردّها القانون هي التي لا يُتمّها شيءٌ إلى كتابة جملةٍ مرخَّصة. -/
theorem radd_iff {l : List Nat} (hl : ∀ a ∈ l, a < 128) :
    Law.run 0 l = 96 ↔ ∀ v S, Rukhsa S → katabaJ S ≠ AlaBitat.kataba l ++ v := by
  have hr := rumuz_kataba l [] hl (by decide)
  rw [List.append_nil] at hr
  have hb := runB_rumuz (AlaBitat.kataba l) 0
  rw [hr] at hb
  constructor
  · intro h v S hS e
    have := (maqbul_jumla _).mpr ⟨S, hS, e⟩
    rw [ala_tahsub] at this
    unfold LB FB at this
    rw [runA_append, hb] at this
    simp only at this
    rw [h, runB_mayyit] at this
    simp only [show Law.Fwaqf 96 = false by decide, Bool.and_false] at this
    exact Bool.noConfusion this
  · intro h
    apply Decidable.byContradiction
    intro hn
    have hlt := Law.run_lt68 0 l (by decide)
    have hp : phi (runA khatwaB (0, 1) (AlaBitat.kataba l)) ≠ mayyit := by
      rw [hb]
      exact hayy_raqm (Law.run 0 l) (Dal.Thulathiyya.run_mablugh l) (by omega)
    have hs : sinf (AlaBitat.kataba l) ≠ mayyit := by rw [sinf_phi]; exact hp
    obtain ⟨h1, _⟩ := itmam_sahih (sinf_lt (AlaBitat.kataba l)) hs
    rw [← sinf_append] at h1
    obtain ⟨S, hS, e⟩ := (maqbul_jumla _).mp h1
    exact h _ S hS e

/-- **الأسبابُ التسعةُ بلا زائدٍ ولا ناقص:** مجموعةٌ من الأسباب تردّ من الرموز ما لا يُتمّ بعينه إذا وفقط إذا كانت التسعةَ كلَّها. -/
theorem asbab_lazima (R : Sabab → Bool) :
    (∀ l, (∀ a ∈ l, a < 128) → (yumna R 0 l = true ↔ ∀ v S, Rukhsa S → katabaJ S ≠ AlaBitat.kataba l ++ v)) ↔
      ∀ r, R r = true := by
  constructor
  · intro h
    exact mana_lazima R fun l hl => (h l hl).trans (radd_iff hl).symm
  · intro h l hl
    have e : R = fun _ => true := funext h
    rw [e, ← radd_iff hl]
    exact mana_tamm l 0 (by decide) hl

/-- **وعدمُ الاستغناء ليس أقلَّ عدد:** سببٌ واحدٌ جامعٌ يكفي ولا يُستغنى عنه. -/
theorem sabab_wahid (r : Bool) :
    (∀ l, (∀ a ∈ l, a < 128) → ((r && yumna (fun _ => true) 0 l) = true ↔ ∀ v S, Rukhsa S → katabaJ S ≠ AlaBitat.kataba l ++ v)) ↔
      r = true := by
  constructor
  · intro h
    have h1 := (h [3] (by decide)).mpr ((radd_iff (l := [3]) (by decide)).mp (by decide))
    cases r
    · exact Bool.noConfusion h1
    · rfl
  · rintro rfl l hl
    rw [Bool.true_and]
    exact ((asbab_lazima fun _ => true).mpr fun _ => rfl) l hl
/-! ## ٧. البرهانُ الواحد -/

/-- **ما يُعلَن في نطاق الدالّ.** كلُّ حقلٍ قضيّةٌ على الترخيص نفسِه (`Rukhsa`) وعلى الثنائيّات كلّها. -/
structure Burhan : Prop where
  /-- **التفسير ١:** المقبولُ كتابةُ جملةٍ مرخَّصةٍ وهذه هي، والعكس. فلا جملةَ مرخَّصةً تفشل، ولا كتابةَ لجملتين مرخَّصتين. -/
  maqbul : ∀ bs S, fassir bs = .maqbul S ↔ Rukhsa S ∧ katabaJ S = bs
  /-- **التفسير ٢:** الناقصُ ليس كتابةَ جملةٍ مرخَّصة، ويُتمّه المذكورُ إلى كتابة جملةٍ مرخَّصة، ولا إتمامَ أقصرُ منه. -/
  naqis : ∀ bs v, fassir bs = .naqis v →
    (∀ S, Rukhsa S → katabaJ S ≠ bs) ∧ (∃ S, Rukhsa S ∧ katabaJ S = bs ++ v) ∧
      ∀ v' S, Rukhsa S → katabaJ S = bs ++ v' → v.length ≤ v'.length
  /-- **التفسير ٣:** المردودُ لا يُتمّ من خانته، وكلُّ ما قبلها يُتمّ؛ وما قُرئ إليها رموزٌ تامّةٌ لا يردّها القانون ثمّ بدايةُ رمز، وكلُّ رمزٍ
  يبدأ بها يمنعه سببٌ من القائمة، وكلُّ سببٍ في القائمة سببُ رمزٍ منها. -/
  mardud : ∀ bs i L, fassir bs = .mardud i L →
    i ≤ bs.length ∧ (∀ v S, Rukhsa S → katabaJ S ≠ bs.take i ++ v) ∧
      (∀ j < i, ∃ v S, Rukhsa S ∧ katabaJ S = bs.take j ++ v) ∧
      ∃ u p, bs.take i = AlaBitat.kataba u ++ p ∧ p ≠ [] ∧ p.length ≤ 7 ∧ Law.run 0 u < 96 ∧
        (∀ a < 128, p <+: bitat 7 a → ∃ r ∈ L, sabab (Law.run 0 u) a = some r) ∧
        ∀ r ∈ L, ∃ a < 128, p <+: bitat 7 a ∧ sabab (Law.run 0 u) a = some r
  /-- **التوليد ١:** كلُّ ثنائيٍّ يولّد جملةً مرخَّصة. -/
  murakhkhas : ∀ a, Rukhsa (tawlid a)
  /-- **التوليد ٢:** ويُستردّ الثنائيُّ من جملته. -/
  istirdad : ∀ a, unwanJ (tawlid a) = a
  /-- **التوليد ٣:** وكلُّ جملةٍ مرخَّصةٍ يولّدها عنوانُها. -/
  shamil : ∀ S, Rukhsa S → tawlid (unwanJ S) = S
  /-- **الحساب ١:** آلةٌ بـ574 حالةً تقرأ خانةً خانةً وتحكم حكمَ الترخيص. -/
  hisab : ∀ bs, runC 0 bs < 574 ∧ (qabulC (runC 0 bs) = true ↔ ∃ S, Rukhsa S ∧ katabaJ S = bs)
  /-- **الحساب ٢:** الأعدادُ المحسوبةُ هي أعدادُ نتائج التفسير على الثنائيّات كلّها بكلّ طول، ومجموعُها ‎`2ⁿ`‎. -/
  mizan : ∀ n, mizanJ n = ((kullTul n).countP fun bs => (fassir bs).naw = .maqbul,
      (kullTul n).countP fun bs => (fassir bs).naw = .naqis, (kullTul n).countP fun bs => (fassir bs).naw = .mardud) ∧
    (mizanJ n).1 + (mizanJ n).2.1 + (mizanJ n).2.2 = 2 ^ n
  /-- **الأدنى ١، الحالاتُ على الرموز، وبأيّ ترميزٍ رمزًا رمزًا:** 83 حالةً تكفي آلةً تقرأ رمزًا رمزًا، ولا تكفي أقلّ؛ وأيًّا كانت خاناتُ كلّ رمزٍ من الـ117
  وأطوالُها، فلكلّ آلةٍ على الخانات تحكم على كتابة سلاسلها حكمَ الترخيص عند حدود الرموز وحدها 83 حالةً فأكثر. -/
  adna_tarmiz : (∃ (δ' : Nat → Nat → Nat) (F' : Nat → Bool) (q0 : Nat),
      ∀ l, runA δ' q0 l < 83 ∧ (F' (runA δ' q0 l) = true ↔ ∃ S, Rukhsa S ∧ Law.sentChain S = l)) ∧
    (∀ (σ : Type) (δ' : σ → Nat → σ) (F' : σ → Bool) (q0 : σ),
      (∀ l : List Nat, (∀ a ∈ l, a < 117) → (F' (runA δ' q0 l) = true ↔ ∃ S, Rukhsa S ∧ Law.sentChain S = l)) →
        ∀ L : List σ, (∀ l : List Nat, (∀ a ∈ l, a < 117) → runA δ' q0 l ∈ L) → 83 ≤ L.length) ∧
    ∀ (e : Nat → List Bool) (σ : Type) (δ' : σ → Bool → σ) (F' : σ → Bool) (q0 : σ),
      (∀ l : List Nat, (∀ a ∈ l, a < 117) →
        (F' (runA δ' q0 (l.flatMap e)) = true ↔ ∃ S, Rukhsa S ∧ Law.sentChain S = l)) →
        ∀ L : List σ, (∀ l : List Nat, (∀ a ∈ l, a < 117) → runA δ' q0 (l.flatMap e) ∈ L) → 83 ≤ L.length
  /-- **الأدنى ٢، الحالاتُ بالترميز المعلن:** كلُّ آلةٍ تحكم على الخانات حكمَ الترخيص بكتابة `katabaJ` لها 574 حالةً فأكثر. -/
  adna_halat : ∀ (σ : Type) (δ' : σ → Bool → σ) (F' : σ → Bool) (q0 : σ),
    (∀ bs, F' (runA δ' q0 bs) = true ↔ ∃ S, Rukhsa S ∧ katabaJ S = bs) →
      ∀ l : List σ, (∀ bs, runA δ' q0 bs ∈ l) → 574 ≤ l.length
  /-- **الأدنى ٣، الذاكرة:** ذاكرةٌ طولُها ‎`k`‎ أبدًا تكفي للحكم على كتابة `katabaJ` إذا وفقط إذا كانت ‎`k ≥ 10`‎. -/
  adna_dhakira : ∀ k, (∃ (δ' : List Bool → Bool → List Bool) (F' : List Bool → Bool) (q0 : List Bool),
    ∀ bs, (runA δ' q0 bs).length = k ∧ (F' (runA δ' q0 bs) = true ↔ ∃ S, Rukhsa S ∧ katabaJ S = bs)) ↔ 10 ≤ k
  /-- **الأدنى ٤، خاناتُ الرمز:** ترميزٌ يكتب كلَّ رمزٍ وحده بـ‎`k`‎ خاناتٍ فأقلّ، تساوت الأطوالُ أو تفاوتت، ولا يكتب جملتين مرخَّصتين كتابةً واحدة، موجودٌ إذا
  وفقط إذا كانت ‎`k ≥ 7`‎. -/
  adna_khanat : ∀ k, (∃ e : Nat → List Bool, (∀ S, Rukhsa S → ∀ a ∈ Law.sentChain S, (e a).length ≤ k) ∧
    ∀ S S', Rukhsa S → Rukhsa S' → (Law.sentChain S).flatMap e = (Law.sentChain S').flatMap e → S = S') ↔ 7 ≤ k
  /-- **الأدنى ٥، العنوان:** لكلّ ‎`k`‎ عناوينُنا التي لا تزيد على ‎`k`‎ خاناتٍ تسع ‎`2^(k+1) − 1`‎ جملة، ولا ترميزَ آخرَ يسع أكثر. -/
  adna_unwan : ∀ k, (∃ l : List Jumla, l.Nodup ∧ l.length = 2 ^ (k + 1) - 1 ∧ ∀ S ∈ l, Rukhsa S ∧ (unwanJ S).length ≤ k) ∧
    ∀ g : Jumla → List Bool, (∀ S S', Rukhsa S → Rukhsa S' → g S = g S' → S = S') →
      ∀ l : List Jumla, l.Nodup → (∀ S ∈ l, Rukhsa S ∧ (g S).length ≤ k) → l.length ≤ 2 ^ (k + 1) - 1
  /-- **الأسبابُ بلا زائد:** مجموعةٌ من أسباب المنع التسعة تردّ ما لا يُتمّ بعينه إذا وفقط إذا كانت التسعةَ كلَّها. عدمُ استغناءٍ في هذه القسمة، لا
  أقلُّ عدد (`sabab_wahid`). -/
  asbab_lazima : ∀ R : Sabab → Bool,
    (∀ l, (∀ a ∈ l, a < 128) → (yumna R 0 l = true ↔ ∀ v S, Rukhsa S → katabaJ S ≠ AlaBitat.kataba l ++ v)) ↔ ∀ r, R r = true

/-- **برهانُ المعرفة المحسوبة المرخَّصة في نطاق الدالّ**، بلا فرض. -/
theorem burhan_marifa : Burhan where
  maqbul := fassir_maqbul
  naqis := fassir_naqis
  mardud := fassir_mardud
  murakhkhas a := (tawlid_murakhkhas a).1
  istirdad := unwanJ_tawlid
  shamil _ h := tawlid_unwanJ h
  hisab bs := ⟨sinf_lt bs, maqbul_jumla bs⟩
  mizan n := by
    have h := mizanJ_sahih n
    simp only [fassir_naw]
    exact h
  adna_tarmiz := ⟨⟨_, _, _, rumuz_83⟩, fun _ δ' F' q0 h L hL => ramz_83 δ' F' q0 h L hL,
    fun e _ δ' F' q0 h L hL => tarmiz_83 e δ' F' q0 h L hL⟩
  adna_halat σ δ' F' q0 h l hl :=
    la_aqall δ' F' q0 (fun bs => Bool.eq_iff_iff.mpr ((h bs).trans (by rw [← ala_tahsub]; exact (maqbul_jumla bs).symm))) l hl
  adna_dhakira k := by
    have e : ∀ (b : Bool) (bs : List Bool), (b = true ↔ ∃ S, Rukhsa S ∧ katabaJ S = bs) ↔ b = LB bs := fun b bs => by
      rw [← maqbul_jumla, ala_tahsub]; exact Bool.eq_iff_iff.symm
    rw [← dhakira k]
    simp only [e]
  adna_khanat := khanat_jumal
  adna_unwan k := by
    have hj : ∀ a a', tawlid a = tawlid a' → a = a' := fun a a' e => by rw [← unwanJ_tawlid a, e, unwanJ_tawlid]
    obtain ⟨h1, h2⟩ := la_awfar tawlid hj k
    constructor
    · obtain ⟨l, hn, hl, hx⟩ := h1
      refine ⟨l, hn, hl, fun S hS => ?_⟩
      obtain ⟨a, ha, e⟩ := hx S hS
      rw [← e]
      exact ⟨(tawlid_murakhkhas a).1, by rw [unwanJ_tawlid]; exact ha⟩
    · intro g hg l hn hl
      exact h2 g l hn (fun x hx y hy => hg x y (hl x hx).1 (hl y hy).1) (fun x hx => (hl x hx).2)
  asbab_lazima := asbab_lazima

end Nizam.MarifaMahsuba
