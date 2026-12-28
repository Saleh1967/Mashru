import Nizam.Rabt
import Nizam.Silsila
import Dal.WaqfJisr
import Dal.JumlaMawdi
import Dal.TahsilIktimal
import Jisr.NisabAsnaf
import Jisr.Khabar
import Aql.Isnad

/-!
# المبرهنةُ الجامعة بالتركيب (`Nizam/Jami.lean`)

**الطلب.** قولُ المالك في الجلسة (2026-12-26، 20:30 بتوقيت عمّان): «الموضع في فرعٍ واحد. موافق فرع واحد انت خبير اكمل برهان العوامل
النحوية وبرهان الجملة الاسمية والجملة الفعلية وشبه الجملة وبرهان النسب الاسنادية والنسب التضمينية والنسب التقييدية وبرهان العلامات
الإعرابية الأصلية والفرعية وباقي المبرهنات المثبتة بالتركيب». وقبله في الرسالة نفسِها سؤالاه: تثبيتُ أصناف نيرود الثلاثة والثمانين على
`SLGE.Law.δ` فضاءً هدفًا لـΦ، واللا-متغيّرُ الواحد بين `RawPacket` والحالات. وجوابُهما في `hawkama/البرهان_الجامع.md`، وهذا الملفُّ
شفرتُه: لا قاعدةَ لغويّةً جديدة فيه، بل **تركيبُ المبرهنات القائمة** في سلسلةٍ واحدة من النصّ الخامّ إلى الحكم، كلُّ حلقةٍ باسمها.

**السلسلة.**
1. النصُّ ← التحصيلُ ← القارئ: كلُّ كلمةٍ يسلّمها القارئ إلى الإطار (`Nizam.Silsila.kalimatDal`) من قراءةٍ ناجحة (`kalimat_qiraa`)، وكلُّ
   خليّةٍ فيها من مقطعٍ في تحصيل الكلمة بموضعه في النصّ ونصِّه (`khalaya_min_nass`، على `Dal.QiraaTahsil.qiraa_asl`) — وهو اللا-متغيّرُ
   الأوّل (`Dal.Tahsil.khalaya_muhadhat` في صورة القارئ)؛ وحكمُ كلّ مقطعٍ مغلقٌ على القائمتين (`maqati_mughlaqa`، على
   `Dal.TahsilIktimal.tasnif_mughlaq`).
2. الكلماتُ ← الإطارُ: إطاراتُ ل1 (`Jisr.NassItar.itarat`) كلماتُها كلماتُ الجملة بعينها، وكلُّ إطارٍ فعليٌّ نسبتُه إسنادية أو شبهُ جملةٍ
   نسبتُه إضافية (`itarat_kalimat`، `itarat_anwa`).
3. الإطارُ المرخَّص (`Jisr.QawaidSitta.hukmSitta`) يفكّ إلى أجزائه (`itar_ajza`): في الحدّ، والابتداءُ والوصلُ والوقفُ، وتركيبُ الوصل
   بلا خلل، وقراءةُ الأسماء الستّة مرخَّصة، ووصلُ المدلول مرخَّص.
4. التركيبُ ← الموضعُ: سلسلةُ وصل الإطار إطارُ دالٍّ مرخَّص (`dalOK`)، فوقفًا مقبولةٌ (`f`)، وحكمُها حكمُ موضعها من الثلاثة والثمانين
   (`F83 ∘ mawdiOf`)، وكلُّ رمزٍ فيها صادقُ الأصل (`Dal.JumlaMawdi.Sahih`) — وهو اللا-متغيّرُ الثاني (`itar_silsila`).
5. **الجامعةُ** (`jamia`): من ترخيص الجملة بشهادتها (`Nizam.Silsila.silsila_murakhkhas`) إلى 1–4 معًا على كلمات الجملة بعينها.
6. العواملُ (`awamil_jami`): القراءةُ بالعوامل (`Jisr.Tahlil.hukmJumla`) مرخَّصةٌ ⟹ مرشَّحٌ قانونُه (`murakhkhas_qanun`) وتركيبُ وصله
   بلا خلل، ورموزُه صادقةُ الأصل، وجدولُ إعرابه لا يُسقط وحدةً، وعاملُه الفعلُ فعلٌ في القراءة نفسِها، وتفسيرُه ممثَّلٌ في المقبولات المطويّة
   (`Nizam.Rabt.maqbulaT_tamm`).
7. النِّسَبُ الثلاث على الأدوار (`nisab_adwar`): الإسناديةُ للمبتدأ والخبر والفعل والفاعل حصرًا، والتقييديةُ للمفعول حصرًا، والإضافيةُ
   للمجرور والمضاف إليه حصرًا؛ والإسنادُ فعليًّا (`isnad_filiyya`) واسميًّا (`isnad_ismiyya`)؛ وعلى جدول العوامل المئة كلُّ معمولٍ له نسبة
   (`Jisr.NisabAsnaf.kull_mamul_nisba`).
8. الجملةُ الاسميّة (`ismiyya_masdar`): ما حكم به القطرُ والألفيّةُ غيرَ «لا حكم» فمن أحدهما ولا يختلفان فيه؛ والكبرى كلامٌ بعائدٍ
   (`Aql.Isnad.kubra_kalam`، متداخلةً `kubra_kubra`).
9. العلاماتُ الأصليّةُ والفرعيّة (`alamat_jami`): الأصليّةُ تقابل المالك (`Jisr.JisrDal.asliyya_tuqabil`)، والفرعيّةُ صفوفُه العشرة
   (`farIya_kull`) وجدولُ الأسماء الستّة يوافق بابها (`Jisr.QawaidSitta.jadwal_jisrdal`).
10. الوقفُ (`waqf_mawdi`): سطحُ سيبويه (`Dal.WaqfJisr.salama`) مع موضع صورة الوقف طيًّا لخلاياها من موضع الجذر (`mawdi_append`).

**الوسم.** كلُّ مبرهنةٍ هنا «لكلّ» بالتركيب، إلّا `nisab_adwar` (استنفادٌ على الأدوار الثلاثة عشر بـ`decide`) و`shahid_*` (على الشاهد).
وما لم يُركَّب مسمًّى في الوثيقة §٦: المدلولُ في الإطار مفروض؛ والقراءةُ بالعوامل والإطارُ طريقان لا مبرهنةَ تصلهما؛ والعلاماتُ في
`Jisr.JisrDal` على الخلايا والقراءةُ بالعوامل على `Jisr.Tahlil.Wahda`؛ والجملةُ الاسميّةُ في `Jisr/Khabar.lean` على مُدخَلٍ محلَّل لا على
النصّ؛ وسطحُ الوقف على جذرٍ يُعطى.
-/

namespace Nizam.Jami

open SLGE SLGE.Law
open Dal.Thulathiyya (f F83 mawdiOf delta83 mawdi_hukm mawdi_khatwa)
open Dal.JumlaMawdi (rakkibT Sahih sahih_rakkibT silsila_rakkibT)
open Nizam.Silsila (KalimaM kalimatM kalimatDal kalimaDal qariOk jumla uqdaK)
open Jisr.Utur (Itar3 Hukm damm ofBool fiHadd ibtida3 waqf3 hukmTarkib waslMadlul waslBase waslMl jisrMadlul dalOK)
open Jisr.QawaidSitta (hukmSitta qiraaSitta shakl)

/-! ## ١. من النصّ إلى الكلمات -/

/-- **كلُّ كلمةٍ يسلّمها القارئ** من قراءةٍ ناجحةٍ لكلمةٍ من كلمات النصّ. -/
theorem kalimat_qiraa (t : List Char) :
    ∀ w ∈ kalimatDal t, ∃ k ∈ kalimatM t, ∃ q, Dal.QiraaTahsil.qiraa k.w false = .ok q ∧ w = kalimaDal q := by
  intro w hw
  unfold kalimatDal at hw
  rw [List.mem_filterMap] at hw
  obtain ⟨k, hk, hq⟩ := hw
  cases h : Dal.QiraaTahsil.qiraa k.w false with
  | ok q =>
    rw [h] at hq
    simp only [Option.some.injEq] at hq
    exact ⟨k, hk, q, h, hq.symm⟩
  | error e => rw [h] at hq; cases hq

/-- **القائمتان المغلقتان في السلسلة:** حكمُ كلّ مقطعٍ في تحصيل كلّ كلمةٍ من النصّ مغلقٌ على أسماء المعلَّق العشرة وأسباب الفاسد الثمانية
(`Dal.TahsilIktimal.Mughlaq`، على `Dal.Tahsil.tahsil_hukm` و`Dal.TahsilIktimal.tasnif_mughlaq`). -/
theorem maqati_mughlaqa (t : List Char) :
    ∀ k ∈ kalimatM t, ∀ m ∈ Dal.Tahsil.tahsil k.w, Dal.TahsilIktimal.Mughlaq m.hukm := by
  intro k _ m hm
  rw [Dal.Tahsil.tahsil_hukm k.w m hm]
  exact Dal.TahsilIktimal.tasnif_mughlaq _ _

/-- **اللا-متغيّرُ الأوّل في صورة القارئ:** كلُّ خليّةٍ في كلمةٍ يسلّمها القارئ من مقطعٍ في تحصيل كلمةٍ من النصّ، بموضعه فيها ونصِّه
(`Dal.QiraaTahsil.qiraa_asl`). -/
theorem khalaya_min_nass (t : List Char) :
    ∀ w ∈ kalimatDal t, ∃ k ∈ kalimatM t, ∀ a ∈ w.khalaya, ∃ (x : Dal.QiraaTahsil.KhaliyaQ) (m : Dal.Tahsil.Maqta), m ∈ Dal.Tahsil.tahsil k.w ∧ a = x.raqm ∧
      x.a = m.a ∧ x.b = m.b ∧ (k.w.drop m.a).take (m.b - m.a) = m.nass ∧
      (x ∈ Dal.QiraaTahsil.khalayaTahsil m ∨ ∃ qd, Dal.QiraaTahsil.qaidaWasit m = some qd ∧ x.asl = .wasit qd) := by
  intro w hw
  obtain ⟨k, hk, q, hq, rfl⟩ := kalimat_qiraa t w hw
  refine ⟨k, hk, fun a ha => ?_⟩
  have ha' : a ∈ q.khalaya.map (·.raqm) := ha
  rw [List.mem_map] at ha'
  obtain ⟨x, hx, rfl⟩ := ha'
  obtain ⟨m, hm, h1, h2, h3, h4⟩ := Dal.QiraaTahsil.qiraa_asl k.w false q hq x hx
  exact ⟨x, m, hm, rfl, h1, h2, h3, h4⟩

/-! ## ٢. الإطاراتُ على كلمات الجملة -/

/-- **كلماتُ كلّ إطارٍ كلماتُ الجملة بعينها.** -/
theorem itarat_kalimat : ∀ (ws : List Dal.Kalima), ∀ x ∈ Jisr.NassItar.itarat ws, x.2.kalimat = ws
  | [], x, hx => by simp [Jisr.NassItar.itarat] at hx
  | w :: r, x, hx => by
    simp only [Jisr.NassItar.itarat] at hx
    split at hx
    · split at hx
      · simp only [List.mem_singleton] at hx; subst hx; rfl
      · split at hx
        · simp only [List.mem_singleton] at hx; subst hx; rfl
        · simp at hx
      · simp at hx
    · split at hx
      · simp at hx
      · split at hx
        · simp only [List.mem_singleton] at hx; subst hx; rfl
        · simp only [List.mem_append, List.mem_singleton] at hx
          rcases hx with hx | hx
          · split at hx
            · simp only [List.mem_singleton] at hx; subst hx; rfl
            · simp at hx
          · subst hx; rfl
        · split at hx
          · simp only [List.mem_singleton] at hx; subst hx; rfl
          · simp at hx
        · simp at hx

/-- **الجملةُ الفعليّة وشبهُ الجملة:** كلُّ إطارٍ في المجال صدرُه الفعلُ ونسبتُه الإسنادية، أو صدرُه حرفُ الجرّ ونسبتُه الإضافية. -/
theorem itarat_anwa : ∀ (ws : List Dal.Kalima), ∀ x ∈ Jisr.NassItar.itarat ws,
    (x.1.head? = some .fil ∧ x.2.isnad.nisba = .isnadiyya) ∨ (x.1.head? = some .harfJarr ∧ x.2.isnad.nisba = .idafiyya)
  | [], x, hx => by simp [Jisr.NassItar.itarat] at hx
  | w :: r, x, hx => by
    simp only [Jisr.NassItar.itarat] at hx
    split at hx
    · split at hx
      · simp only [List.mem_singleton] at hx; subst hx; exact Or.inr ⟨rfl, rfl⟩
      · split at hx
        · simp only [List.mem_singleton] at hx; subst hx; exact Or.inr ⟨rfl, rfl⟩
        · simp at hx
      · simp at hx
    · split at hx
      · simp at hx
      · split at hx
        · simp only [List.mem_singleton] at hx; subst hx; exact Or.inl ⟨rfl, rfl⟩
        · simp only [List.mem_append, List.mem_singleton] at hx
          rcases hx with hx | hx
          · split at hx
            · simp only [List.mem_singleton] at hx; subst hx; exact Or.inl ⟨rfl, rfl⟩
            · simp at hx
          · subst hx; exact Or.inl ⟨rfl, rfl⟩
        · split at hx
          · simp only [List.mem_singleton] at hx; subst hx; exact Or.inl ⟨rfl, rfl⟩
          · simp at hx
        · simp at hx

/-! ## ٣. الإطارُ المرخَّص يفكّ إلى أجزائه -/

/-- الشكلُ المرخَّص شروطُه البوليّةُ الثلاثة صادقة (تتمّةُ `Jisr.QawaidSitta.shakl_murakhkhas`). -/
theorem shakl_bool (a b c : Bool) (t q m : Hukm) (h : shakl a b c t q m = .murakhkhas) : a = true ∧ b = true ∧ c = true := by
  revert h
  cases a <;> cases b <;> cases c <;> cases t <;> cases q <;> cases m <;> simp [shakl, damm, ofBool]

/-- **أجزاءُ الإطار المرخَّص:** في الحدّ، والابتداءُ والوصلُ والوقفُ صادقة، وتركيبُ الوصل مرخَّص، وقراءةُ الستّة مرخَّصة، ووصلُ المدلول
مرخَّص. -/
theorem itar_ajza (u : Itar3) (h : hukmSitta u = .murakhkhas) :
    fiHadd u = true ∧ ibtida3 u = true ∧ (waslBase u && waslMl u && jisrMadlul u) = true ∧ waqf3 u = true ∧
    hukmTarkib (Dal.rakkib u.kalimat) = .murakhkhas ∧ qiraaSitta u = .murakhkhas ∧ waslMadlul u.isnad = .murakhkhas := by
  cases hf : fiHadd u with
  | false => rw [Jisr.QawaidSitta.hukmSitta_kharij u hf] at h; cases h
  | true =>
    rw [Jisr.QawaidSitta.hukmSitta_shakl u hf] at h
    obtain ⟨h1, h2, h3⟩ := shakl_bool _ _ _ _ _ _ h
    obtain ⟨h4, h5, h6⟩ := Jisr.QawaidSitta.shakl_murakhkhas _ _ _ _ _ _ h
    exact ⟨rfl, h1, h2, h3, h4, h5, h6⟩

/-- **اللا-متغيّرُ الثاني:** سلسلةُ وصل الإطار المرخَّص بلا خلل، وهي إطارُ دالٍّ مرخَّص (`dalOK`)، فوقفًا مقبولةٌ وحكمُها حكمُ موضعها من
الثلاثة والثمانين، وكلُّ رمزٍ في صورتها الموسومة صادقُ الأصل. -/
theorem itar_silsila (u : Itar3) (h : hukmSitta u = .murakhkhas) :
    (Dal.rakkib u.kalimat).khalal = none ∧ dalOK (Dal.rakkib u.kalimat).silsila = true ∧
    f (Dal.rakkib u.kalimat).silsila = true ∧ F83 (mawdiOf (Dal.rakkib u.kalimat).silsila) = true ∧
    (rakkibT u.kalimat).silsila.map (·.1) = (Dal.rakkib u.kalimat).silsila ∧
    ∀ r ∈ (rakkibT u.kalimat).silsila, Sahih u.kalimat r := by
  obtain ⟨_, _, _, hw, ht, _, _⟩ := itar_ajza u h
  have hk : (Dal.rakkib u.kalimat).khalal = none := by
    have := (Jisr.Utur.hukmTarkib_murakhkhas _).1 ht
    exact Option.isNone_iff_eq_none.1 this
  have hd : dalOK (Dal.rakkib u.kalimat).silsila = true := by
    unfold waqf3 at hw
    simp only [Bool.and_eq_true] at hw
    exact hw.1
  have hF : f (Dal.rakkib u.kalimat).silsila = true := by
    unfold f
    exact Jisr.Utur.dal_waqf_kama_yuqra _ hd
  refine ⟨hk, hd, hF, ?_, silsila_rakkibT _, sahih_rakkibT _⟩
  rw [← mawdi_hukm]
  exact hF

/-! ## ٤. الجامعة: من النصّ إلى الحكم على كلمات الجملة بعينها -/

/-- **المبرهنةُ الجامعة.** بفرض ربط الجملة وكلماتها (`Nizam.Silsila`): إذا رُخّصت الجملةُ بشهادتها فـ(١) لها كلمات، (٢) كلُّ مقطعٍ من
تحصيل كلّ كلمةٍ مرخَّص وكلُّ كلمةٍ مقروءة، (٣) كلُّ خليّةٍ في كلماتها كما يسلّمها القارئ من مقطعٍ بموضعه في النصّ، (٤) لها إطارٌ مرخَّص في
المجال كلماتُه كلماتُها، فعليٌّ إسناديٌّ أو شبهُ جملةٍ إضافيّ، (٥) في الحدّ وقراءةُ الستّة فيه ووصلُ مدلوله مرخَّصان، (٦) تركيبُ وصل كلماتها
بلا خلل وسلسلتُه إطارُ دالٍّ مرخَّص وقفًا، حكمُها حكمُ موضعها من الثلاثة والثمانين، وكلُّ رمزٍ فيها صادقُ الأصل. -/
theorem jamia (t : List Char) (hb : (jumla t).marbut = true) (hbk : ∀ k ∈ kalimatM t, (uqdaK t k).marbut = true)
    (h : Nizam.Shahada.hukm (jumla t) = .murakhkhas) :
    kalimatM t ≠ [] ∧
    (∀ k ∈ kalimatM t, Dal.Tahsil.tahsil k.w ≠ [] ∧ (∀ m ∈ Dal.Tahsil.tahsil k.w, ∃ s ks, m.hukm = .L s ks) ∧
      qariOk (Dal.QiraaTahsil.qiraa k.w false) = true) ∧
    (∀ w ∈ kalimatDal t, ∃ k ∈ kalimatM t, ∀ a ∈ w.khalaya, ∃ (x : Dal.QiraaTahsil.KhaliyaQ) (m : Dal.Tahsil.Maqta), m ∈ Dal.Tahsil.tahsil k.w ∧ a = x.raqm ∧
      x.a = m.a ∧ x.b = m.b ∧ (k.w.drop m.a).take (m.b - m.a) = m.nass) ∧
    (∃ x ∈ Jisr.NassItar.itarat (kalimatDal t), hukmSitta x.2 = .murakhkhas ∧ x.2.kalimat = kalimatDal t ∧
      ((x.1.head? = some .fil ∧ x.2.isnad.nisba = .isnadiyya) ∨ (x.1.head? = some .harfJarr ∧ x.2.isnad.nisba = .idafiyya)) ∧
      fiHadd x.2 = true ∧ qiraaSitta x.2 = .murakhkhas ∧ waslMadlul x.2.isnad = .murakhkhas) ∧
    (Dal.rakkib (kalimatDal t)).khalal = none ∧ dalOK (Dal.rakkib (kalimatDal t)).silsila = true ∧
    f (Dal.rakkib (kalimatDal t)).silsila = true ∧ F83 (mawdiOf (Dal.rakkib (kalimatDal t)).silsila) = true ∧
    ∀ r ∈ (rakkibT (kalimatDal t)).silsila, Sahih (kalimatDal t) r := by
  obtain ⟨h1, h2, h3⟩ := (Nizam.Silsila.silsila_murakhkhas t hb hbk).1 h
  unfold Jisr.NassItar.hukmNass at h3
  rw [Jisr.NassItar.jamaa_murakhkhas, List.mem_map] at h3
  obtain ⟨x, hx, hxs⟩ := h3
  have hkal := itarat_kalimat _ x hx
  obtain ⟨hk, hd, hF, h83, _, hs⟩ := itar_silsila x.2 hxs
  obtain ⟨hf, _, _, _, _, hq, hm⟩ := itar_ajza x.2 hxs
  rw [hkal] at hk hd hF h83 hs
  refine ⟨h1, h2, fun w hw => ?_, ⟨x, hx, hxs, hkal, itarat_anwa _ x hx, hf, hq, hm⟩, hk, hd, hF, h83, hs⟩
  obtain ⟨k, hk', hall⟩ := khalaya_min_nass t w hw
  exact ⟨k, hk', fun a ha => by
    obtain ⟨y, m, hm', e1, e2, e3, e4, _⟩ := hall a ha
    exact ⟨y, m, hm', e1, e2, e3, e4⟩⟩

/-! ## ٥. العواملُ النحويّة: القراءةُ المرخَّصة بالعوامل -/

/-- **برهانُ العوامل بالتركيب:** الجملةُ المرخَّصة بقراءة العوامل لها مرشَّحٌ مرخَّص: تركيبُ وصل كلماتها (بعد الإدغام) بلا خلل ورموزُه صادقةُ
الأصل، وإطارُه مرخَّصٌ بقانون المالك وكلُّ شبهِ جملةٍ فيه، وكلُّ خانةٍ حالتُها مرخَّصة، ولا وحدةَ خارجَ المجال ولا فرض؛ وجدولُ إعرابه يحفظ الوحدات
وأدوارَها، وكلُّ عاملٍ فعلٍ في جدوله فعلٌ في القراءة نفسِها؛ وتفسيرُه ممثَّلٌ في المقبولات المطويّة. -/
theorem awamil_jami (ws : List Dal.Kalima) (h : Jisr.Tahlil.hukmJumla ws = .murakhkhas) :
    ∃ m ∈ Jisr.Tahlil.murashshahun ws, Jisr.Tahlil.hukmM ws m = .murakhkhas ∧
      (Dal.rakkib (Jisr.Tahlil.idgham ws)).khalal = none ∧
      (∀ r ∈ (rakkibT (Jisr.Tahlil.idgham ws)).silsila, Sahih (Jisr.Tahlil.idgham ws) r) ∧
      Jisr.Mulhaqat.itarOK m.itar = true ∧ (∀ s ∈ m.shibh, Jisr.Mulhaqat.itarOK s = true) ∧
      (∀ x ∈ m.khanat, Jisr.Tahlil.hukmHala m x = .murakhkhas) ∧ m.kharij = [] ∧ m.fard = false ∧
      (Nizam.Rabt.irab m).map (fun e => (e.wahda, e.dawr)) = m.adwar ∧
      (∀ e ∈ Nizam.Rabt.irab m, ∀ k, e.amil = .fil k → ∃ v, (v, Jisr.Tahlil.Dawr.fil) ∈ m.adwar ∧ v.kalima = k) ∧
      ∃ y ∈ Nizam.Rabt.maqbulaT ws, Nizam.Rabt.tafsirOf y.1 = Nizam.Rabt.tafsirOf m := by
  obtain ⟨m, hm, hM⟩ := (Jisr.Tahlil.hukmJumla_murakhkhas ws).1 h
  obtain ⟨ht, hi, hsh, hkh, hkr, hfd⟩ := Jisr.Tahlil.murakhkhas_qanun ws m hM
  have hk : (Dal.rakkib (Jisr.Tahlil.idgham ws)).khalal = none :=
    Option.isNone_iff_eq_none.1 ((Jisr.Utur.hukmTarkib_murakhkhas _).1 ht)
  have hmur : m ∈ Nizam.Rabt.murakhkhasa ws := by
    unfold Nizam.Rabt.murakhkhasa
    rw [List.mem_filter]
    exact ⟨hm, by simp [hM]⟩
  exact ⟨m, hm, hM, hk, sahih_rakkibT _, hi, hsh, hkh, hkr, hfd, Nizam.Rabt.irab_tamm m,
    fun e he k ha => Nizam.Rabt.amil_fil_fi_jumla m he ha, Nizam.Rabt.maqbulaT_tamm ws m hmur⟩

/-- **لا قراءةَ بلا مرشَّحٍ مرخَّص:** حكمُ التفسير «لا قراءة» إذا وفقط إذا لم تُرخَّص الجملةُ بالعوامل (`Nizam.Rabt.hukmTafsir_laQiraa`)، فإن
لم يكن «لا قراءة» فالمرشَّحُ المرخَّص وأجزاؤه (`awamil_jami`). -/
theorem tafsir_jami (ws : List Dal.Kalima) (h : Nizam.Rabt.hukmTafsir ws ≠ .laQiraa) :
    ∃ m ∈ Jisr.Tahlil.murashshahun ws, Jisr.Tahlil.hukmM ws m = .murakhkhas ∧
      (Dal.rakkib (Jisr.Tahlil.idgham ws)).khalal = none ∧ Jisr.Mulhaqat.itarOK m.itar = true := by
  have hj : Jisr.Tahlil.hukmJumla ws = .murakhkhas :=
    Decidable.byContradiction fun hne => h ((Nizam.Rabt.hukmTafsir_laQiraa ws).2 hne)
  obtain ⟨m, hm, hM, hk, _, hi, _⟩ := awamil_jami ws hj
  exact ⟨m, hm, hM, hk, hi⟩

/-! ## ٦. النِّسَبُ الثلاث: الإسنادية والتقييدية والإضافية -/

/-- **النِّسَبُ على أدوار القراءة حصرًا** (تعيينُ `Nizam.Rabt.nisba` على علاقات المالك): الإسناديةُ للمبتدأ والخبر والفعل والفاعل، والتقييديةُ
للمفعول، والإضافيةُ للمجرور والمضاف إليه؛ وما سواها بلا نسبة. -/
theorem nisab_adwar (d : Jisr.Tahlil.Dawr) :
    (Nizam.Rabt.nisba d = some .isnadiyya ↔ d = .mubtada ∨ d = .khabar ∨ d = .fil ∨ d = .fail) ∧
    (Nizam.Rabt.nisba d = some .taqyidiyya ↔ d = .maful) ∧
    (Nizam.Rabt.nisba d = some .idafiyya ↔ d = .majrur ∨ d = .mudafIlayh) ∧
    (Nizam.Rabt.nisba d = none ↔ d = .harfJarr ∨ d = .rabit ∨ d = .jazim ∨ d = .nasib ∨ d = .nafiya ∨ d = .kharij) := by
  cases d <;> decide

/-- **الإسنادُ في الجملة الفعليّة:** المسندُ الفعلُ، والمسندُ إليه الظاهرُ الفاعلُ إن وُجد (`Nizam.Rabt.isnad_fil`)، ونسبتاهما إسناديّتان. -/
theorem isnad_filiyya (m : Jisr.Tahlil.Murashshah) (v : Jisr.Tahlil.Wahda) (hv : Nizam.Rabt.wahdaFi m .fil = some v)
    {i : Nizam.Rabt.Isnad} (hi : Nizam.Rabt.isnadOf m = some i) :
    i.musnad = some v ∧ i.ilayh = Nizam.Rabt.wahdaFi m .fail ∧ (v, Jisr.Tahlil.Dawr.fil) ∈ m.adwar ∧
    Nizam.Rabt.nisba .fil = some .isnadiyya ∧ Nizam.Rabt.nisba .fail = some .isnadiyya := by
  obtain ⟨h1, h2⟩ := Nizam.Rabt.isnad_fil m v hv hi
  exact ⟨h1, h2, Nizam.Rabt.wahdaFi_mem m .fil hv, rfl, rfl⟩

/-- **الإسنادُ في الجملة الاسميّة:** بلا فعلٍ وبمبتدإٍ، المسندُ إليه المبتدأُ ظاهرًا والمسندُ الخبرُ إن وُجد، ونسبتاهما إسناديّتان. -/
theorem isnad_ismiyya (m : Jisr.Tahlil.Murashshah) (hf : Nizam.Rabt.wahdaFi m .fil = none) (mb : Jisr.Tahlil.Wahda)
    (hm : Nizam.Rabt.wahdaFi m .mubtada = some mb) :
    Nizam.Rabt.isnadOf m = some ⟨Nizam.Rabt.wahdaFi m .khabar, some mb, .zahir, mb.sima.2.2.1, none⟩ ∧
    (mb, Jisr.Tahlil.Dawr.mubtada) ∈ m.adwar ∧
    Nizam.Rabt.nisba .mubtada = some .isnadiyya ∧ Nizam.Rabt.nisba .khabar = some .isnadiyya := by
  refine ⟨?_, Nizam.Rabt.wahdaFi_mem m .mubtada hm, rfl, rfl⟩
  unfold Nizam.Rabt.isnadOf
  rw [hf, hm]

/-- **النِّسَبُ على جدول العوامل المئة** (`Jisr.NisabAsnaf`): كلُّ معمولٍ له نسبة، والمجرورُ وحده إضافيّ، والنداءُ وحده تقييديّ، والإسناديةُ
في ثمانية أصناف، وأعدادُها 57 و18 و4 — مركَّبةً في قضيّةٍ واحدة. -/
theorem nisab_awamil :
    ((List.range 14).all fun c => (Jisr.NisabAsnaf.adwar c).all fun r => (Jisr.NisabAsnaf.nisbaDawr r).isSome) = true ∧
    ((List.range 14).all fun c => (Jisr.NisabAsnaf.adwar c).all fun r =>
      (Jisr.NisabAsnaf.nisbaDawr r == some .idafiyya) == (r == 6)) = true ∧
    ((List.range 14).filter fun c => (Jisr.NisabAsnaf.nisabSinf c).any fun x => x.2 == some .taqyidiyya) = [13] ∧
    ((List.range 14).filter fun c => (Jisr.NisabAsnaf.nisabSinf c).any fun x => x.2 == some .isnadiyya) = [1, 2, 3, 4, 5, 6, 9, 10] ∧
    (Jisr.NisabAsnaf.awamilBi .isnadiyya).length = 57 ∧ (Jisr.NisabAsnaf.awamilBi .idafiyya).length = 18 ∧
    (Jisr.NisabAsnaf.awamilBi .taqyidiyya).length = 4 :=
  ⟨Jisr.NisabAsnaf.kull_mamul_nisba.1, Jisr.NisabAsnaf.idafiyya_jarr.1, Jisr.NisabAsnaf.taqyidiyya_nida.1,
   Jisr.NisabAsnaf.isnadiyya_asnaf, Jisr.NisabAsnaf.ihsa_awamil.1, Jisr.NisabAsnaf.ihsa_awamil.2.1,
   Jisr.NisabAsnaf.ihsa_awamil.2.2.1⟩

/-! ## ٧. الجملةُ الاسميّة: الخبرُ والكبرى -/

/-- **حكمُ الخبر من مصدرٍ بلا خلاف:** ما حكم به `jawab` غيرَ «لا حكم» فالمدخلُ متّسق، وهو حكمُ القطر أو الألفيّة، وإن حكم المصدران معًا
فحكمُهما واحد (`Jisr.Khabar.hukm_min_masdar`، `ikhtilaf_la_hukm`، `bawwaba_la_hukm`). -/
theorem ismiyya_masdar (d : Jisr.Khabar.Dakhil) (h : (Jisr.Khabar.jawab d).hukm ≠ .laHukm) :
    Jisr.Khabar.muttasiq d = true ∧
    ((∃ j, Jisr.Khabar.qatr d = some j ∧ j.hukm = (Jisr.Khabar.jawab d).hukm) ∨
     (∃ j, Jisr.Khabar.alfiyya d = some j ∧ j.hukm = (Jisr.Khabar.jawab d).hukm)) ∧
    ∀ a b, Jisr.Khabar.qatr d = some a → Jisr.Khabar.alfiyya d = some b → a.hukm = b.hukm := by
  have hm : Jisr.Khabar.muttasiq d = true := by
    cases hc : Jisr.Khabar.muttasiq d with
    | false => exact absurd (by rw [Jisr.Khabar.bawwaba_la_hukm d hc]; rfl) h
    | true => rfl
  refine ⟨hm, Jisr.Khabar.hukm_min_masdar d h, fun a b ha hb => ?_⟩
  exact Decidable.byContradiction fun hne => h (by rw [Jisr.Khabar.ikhtilaf_la_hukm d a b hm ha hb hne]; rfl)

/-- **الكبرى المتداخلة كلامٌ بعائدَين:** كبرى خبرُها كبرى كلامٌ إذا وفقط إذا كانت الصغرى كلامًا وعاد على كلٍّ من المسند إليهما إضمارٌ في خبره
(`Aql.Isnad.kubra_kalam` مرّتين). -/
theorem kubra_kubra (d d' : Aql.Isnad.Dhat) (j : Aql.Isnad.Jumla) :
    Aql.Isnad.yastaghni (.kubra d (.kubra d' j)) = true ↔
      Aql.Isnad.yastaghni j = true ∧ (Aql.Isnad.sabab j).contains d'.ramz = true ∧
      (Aql.Isnad.sabab (.kubra d' j)).contains d.ramz = true := by
  rw [Aql.Isnad.kubra_kalam, Aql.Isnad.kubra_kalam]
  constructor
  · intro ⟨⟨h1, h2⟩, h3⟩; exact ⟨h1, h2, h3⟩
  · intro ⟨h1, h2, h3⟩; exact ⟨⟨h1, h2⟩, h3⟩

/-! ## ٨. العلاماتُ الإعرابيّة الأصليّة والفرعيّة -/

/-- **العلاماتُ بالتركيب:** الأصليّةُ على المفرد وصحيح الفعل تقابل حالات المالك `Bridge.irabState` (`Jisr.JisrDal.asliyya_tuqabil`)، والفرعيّةُ
صفوفُ المالك العشرة كلُّها يحتملها الجسرُ على كلّ كلمة (`farIya_kull`) وهي صفوفُه بعينها (`farIyaBab_malik`)، وجدولُ الأسماء الستّة المختوم
يوافق بابها في الجسر (`Jisr.QawaidSitta.jadwal_jisrdal`). -/
theorem alamat_jami (l : List Nat) (h : Nat) (hh : h < 29) (sn : Nat) (hsn : sn < 4) :
    (∀ i : Wad.Irab, i ≠ .jazm → Jisr.JisrDal.hukm .mufrad (l ++ [Jisr.JisrDal.kh h (Bridge.irabState i)]) = .muayyan i) ∧
    (∀ i : Wad.Irab, i ≠ .jarr → Jisr.JisrDal.hukm .filSahih (l ++ [Jisr.JisrDal.kh h (Bridge.irabState i)]) = .muayyan i) ∧
    (Jisr.JisrDal.farIyaBab.all fun x =>
      Jisr.JisrDal.yahtamil (Jisr.JisrDal.hukm x.1 (l ++ Jisr.JisrDal.lahiqa x.1 x.2.2 sn)) x.2.1) = true ∧
    Jisr.JisrDal.farIyaBab.map (fun x => (Jisr.JisrDal.ismBab x.1, x.2)) = Bridge.farIya ∧
    Jisr.QawaidJadwal.sitta.all (fun s =>
      Jisr.JisrDal.hukm .sitta s.raf == .muayyan .raf && Jisr.JisrDal.hukm .sitta s.nasb == .muayyan .nasb &&
      Jisr.JisrDal.hukm .sitta s.jarr == .muayyan .jarr &&
      (!s.qasr || Jisr.JisrDal.hukm .maqsur s.nasb == .muhtamal [.raf, .nasb, .jarr])) = true :=
  ⟨(Jisr.JisrDal.asliyya_tuqabil l h hh).1, (Jisr.JisrDal.asliyya_tuqabil l h hh).2, Jisr.JisrDal.farIya_kull l sn hsn,
   Jisr.JisrDal.farIyaBab_malik, Jisr.QawaidSitta.jadwal_jisrdal⟩

/-! ## ٩. الوقف: سطحُ سيبويه على الموضع -/

/-- **موضعُ الإلحاق طيٌّ للخطوات:** موضعُ `u ++ v` هو طيُّ `delta83` على `v` من موضع `u` (`Dal.Thulathiyya.mawdi_khatwa` بالاستقراء). -/
theorem mawdi_append (u v : List Nat) : mawdiOf (u ++ v) = v.foldl delta83 (mawdiOf u) := by
  induction v generalizing u with
  | nil => simp
  | cons a v ih =>
    rw [show u ++ a :: v = (u ++ [a]) ++ v by simp, ih, mawdi_khatwa]
    rfl

/-- **الوقفُ بالتركيب:** على جذرٍ موصولٍ وصورةِ وصلٍ مقبولة، ما قبله سيبويه من أوجه الوقف يقبله قانونُ الوقف على الخلايا
(`Dal.WaqfJisr.salama`)، وموضعُ صورة الوقف طيُّ خلاياها من موضع الجذر، وحكمُه موجَب. -/
theorem waqf_mawdi (u : List Nat) (k : Nat) (hk : k < 29) (ak : Dal.WaqfSibawayhi.Akhir) (m : Bool)
    (h : Dal.WaqfSibawayhi.Haraka) (w : Dal.WaqfSibawayhi.Wajh)
    (hs : Dal.WaqfJisr.jidhrSalih (run 0 u) ak m h k = true)
    (hd : Dal.WaqfJisr.maqbulS (Dal.WaqfSibawayhi.kalam (Dal.WaqfJisr.kalimaOf (run 0 u) ak m h w)) = true)
    {v : List Nat} (hv : Dal.WaqfJisr.suraWaqf ak h w k = some v) :
    f (u ++ v) = true ∧ F83 (v.foldl delta83 (mawdiOf u)) = true := by
  obtain ⟨h1, h2⟩ := Dal.WaqfJisr.salama u k hk ak m h w hs hd hv
  rw [mawdi_append] at h2
  exact ⟨h1, h2⟩

/-! ## ١٠. على الشاهد -/

/-- «ذَهَبَ الْوَلَدُ» بخلايا القارئ: إطارٌ واحدٌ فعلٌ وفاعل، وحكمُ الجملة بصفّ الستّة مقبول، وتركيبُها بلا خلل، وكلُّ رمزٍ صادقُ الأصل. -/
theorem shahid_filiyya :
    (Jisr.NassItar.itarat [Dal.JumlaMawdi.dhahaba, Dal.JumlaMawdi.alwaladu]).map (·.1) = [[.fil, .fail]] ∧
    Jisr.NassItar.hukmNass [Dal.JumlaMawdi.dhahaba, Dal.JumlaMawdi.alwaladu] = .murakhkhas := by decide +kernel

/-- «فِي الدَّارِ» بخلايا القارئ (`102,47;0;0|71,68,11,62;1;1`): شبهُ جملةٍ حرفُ جرٍّ ومجرور، وحكمُها مقبول. -/
def fi : Dal.Kalima := ⟨[102, 47], false, false⟩
def addari : Dal.Kalima := ⟨[71, 68, 11, 62], true, true⟩

theorem shahid_shibh :
    (Jisr.NassItar.itarat [fi, addari]).map (·.1) = [[.harfJarr, .majrur]] ∧
    Jisr.NassItar.hukmNass [fi, addari] = .murakhkhas := by decide +kernel

end Nizam.Jami
