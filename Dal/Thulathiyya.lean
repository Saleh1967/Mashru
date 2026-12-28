import Nizam.Tamayuz
import Jisr.MarjaMutabaqa
import Dal.ThulathiyyaShuhud

/-!
# الثلاثيّة ⟨الحامل، الحالة، الموضع⟩ على قانون المالك: الحدُّ الأدنى لكلّ محور

**الطلب.** سؤالُ المالك 2026-12-26 (20:07، 20:14، 20:30) عن الثلاثيّة ⟨الحامل، الحالة، الموضع⟩ عند عتبة Unicode→116: هل يُختزل محورٌ
منها، وما الحدُّ الأدنى للموضع، وهل تُثبَّت أصنافُ نيرود الثلاثةُ والثمانون على `SLGE.Law.δ` فضاءً هدفًا لدالّة الربط الجزئيّة Φ
(ويبقى K/H/R/U طبقةَ حوكمةٍ خارج الآلة)، أم تُعاد الأصنافُ على الحكم الرباعيّ. والجوابُ هنا: الأصنافُ على قبول الآلة (الوقفُ من
الابتداء، وبه الوصلُ أيضًا)، 83 بالضبط، لا أقلّ لأيّ آلة؛ والحوامل 29 والحالات 4 لا يُختزل منها شيء؛ ومواضعُ Marja التسعة أخشنُ
وتغطّي ثلاثًا وثلاثين حالةً من ثلاثٍ وتسعين. والتصميمُ قرارُ البنّاء.

**الحكم.** `f u := Fwaqf (run 0 u)` قانونُ المالك على سلسلة خلايا من الابتداء موقوفًا عليها، وهو لغةُ جدول هانكل للجملة
(`f_lughaJ`: `Nizam.Hankel.jadwalJ.lughaJ = f`). والوصلُ `Fwasl` يتبع الصنفَ نفسَه (`wasl_ala_sinf`).

**§١ المحوران الأوّلان.** الحواملُ وحدها لا تكفي (`hawamil_la_takfi`: «بَ» و«بْ»)، والحالاتُ وحدها لا تكفي (`halat_la_takfi`: «بُا» و«بُو»)،
وآخرُ الخلايا وحده لا يكفي (`akhir_la_yakfi`: «نْ» و«مَنْ»)؛ والحواملُ مع الحالات بترتيبها هي الخلايا بعينها (`tarkib`، `hawamil_halat_takfi`).
ولا يُختزل حاملٌ في حامل (`hawamil_la_tukhtazal`: لكلّ زوجٍ من التسعة والعشرين كلمتان لا تتمايزان بدمجهما ويختلف حكمُهما)، ولا حالةٌ في
حالة (`halat_la_tukhtazal`: الأزواجُ الستّة). الشواهدُ في `Dal/ThulathiyyaShuhud.lean` مولَّدةٌ بـ`scripts/bina_thulathiyya.py` على جدول δ المطبوع
من Lean، وما يبرهنه Lean هنا أنّها شواهدُ بالفعل (`decide +kernel`)، لا أنّ المولِّدَ صادق.

**§٢ الموضع.** موضعُ البادئة صنفُ حالتها في جدول هانكل (`mawdiOf`)، وهو صفُّها في f بعينه (`mawdiOf_iff` على `Nizam.Hankel.saff_iff`)؛
والحالاتُ البالغةُ من الابتداء 93 بالضبط (`mablughHalat`: مغلقةٌ على δ فكلُّ بادئةٍ تبلغها `run_mablugh`، ولكلٍّ كلمةٌ تبلغها `mablugh_wusul`، والغائبةُ 5 و8 و40 و69 `ghaib`)، والوصلُ ثابتٌ على كلّ صنفٍ منها (`wasl_ala_sinf`)، فالصنفُ
يقرّر الوقفَ والوصلَ معًا على كلّ استمرار (`sinf_yuqarrir`)، وتكافؤُ الوقف والوصل معًا هو تكافؤُ الوقف وحده (`mawdi_iff_mushtarak`): فالمواضعُ
83 بالضبط (`adad_mawadi` على `Nizam.Hankel.adad_jumla`)، وآلةُ الأصناف `delta83`/`F83` تحسب f بثلاثٍ وثمانين حالةً (`ala83`)، ولا آلةَ
تحسبها بأقلّ (`la_aqall` على `Nizam.Hankel.hala_mukhtalifa`). وعند العتبة: الموضعُ بعد خليّةٍ دالّةٌ في الموضع قبلها وحاملِها وحالتِها
(`mawdi_khatwa`، `thulathiyya_takfi`)، والحكمُ دالّةٌ في الموضع (`mawdi_hukm`)، ولا يُسقَط من الثلاثة شيء (`la_hamil_la_hala_la_mawdi`).

**§٣ Marja.** مواضعُ `A116.Marja` التسعة بجسر `Jisr/MarjaMutabaqa.lean` (`halatMawdi`): تغطّي 33 حالةً بالغةً في 25 صنفًا، وتترك 60 حالةً
بالغةً في 59 صنفًا (`marja_adad`، `marja_asnaf`)؛ و«بعد سكون» 29 حالةً في 21 صنفًا، فنيرود يفصّل Marja على ما تغطّيه ولا عكس
(`nerode_yufassil_marja`، `marja_la_yakfi`: «بَبْ» و«بَفْ» موضعُهما في Marja واحد و«مَ» بعدهما يفرّق).

**الوسم.** «لكلّ»: `runJ_run`، `f_lughaJ`، `run_append`، `tarkib`، `hawamil_halat_takfi`، `laTamayuz_of`، `la_kafi_min_shahid`، `mem_azwaj`، `hawamil_la_tukhtazal`،
`halat_la_tukhtazal`، `mawdiOf_lt`، `mawdiOf_iff`، `fiMablugh_mem`، `mablugh_khatwa`، `run_mablugh`، `mablugh_wusul`، `wasl_ala_sinf`، `sinf_run`، `delta_lt`، `run_lt97`، `sinf_yuqarrir`،
`mawdi_iff_mushtarak`، `adad_mawadi`، `la_aqall`، `delta83_sinf`، `F83_sinf`، `run83`، `ala83`، `mawdi_khatwa`، `mawdi_hukm`، `thulathiyya_takfi`،
`nerode_yufassil_marja` — على هذا الجدول حيث الفرضُ `sahih_jumla` أو شاهدٌ بـ`decide`. و«على الشاهد» (`decide`/`decide +kernel`):
`hawamil_la_takfi`، `halat_la_takfi`، `akhir_la_yakfi`، `shuhud_hawamil_azwaj`، `shuhud_hawamil_salima`، `shuhud_halat_azwaj`، `shuhud_halat_salima`،
`mablugh_ibtida`، `fiMablugh_memB`، `mablugh_fiB`، `mablugh_khatwaB`، `wusul_salimB`، `wusul_halat`، `ghaib`، `wasl_mumB`، `mumaththil_sinfB`، `la_hamil_la_hala_la_mawdi`، `marja_adad`، `marja_asnaf`،
`nerode_yufassil_marjaB`، `marja_la_yakfi`. ومسلّماتُها كلُّها من الثلاث (`Audit.lean`).

**الحدّ.** الحكمُ هنا قبولُ آلة المالك على الخلايا لا على النصّ؛ وجسرُ النصّ إلى الخلايا بموضعه في `Dal/Tahsil.lean` (`khalaya_muhadhat`)؛
وحكمُ Marja الرباعيّ (مرخَّص/مشروط/يُسكَّن/مرفوض) حكمٌ آخر لم تُحسب أصنافُه هنا، وإنّما قيست مواضعُه حالاتٍ للآلة؛ والمولِّدُ مرآةٌ لإيجاد
الشواهد لا برهان.
-/

namespace Dal.Thulathiyya

open SLGE Nizam.Hankel Nizam.Tamayuz Nizam.HankelJadwal Dal.ThulathiyyaShuhud

/-! ## ٠. الحكم: قبولُ الوقف من الابتداء على آلة المالك -/

/-- حكمُ الوقف على سلسلة خلايا من الابتداء: قانونُ المالك `Fwaqf ∘ run 0`. -/
def f (u : List Nat) : Bool := Law.Fwaqf (Law.run 0 u)

/-- آلةُ جدول الجملة هي آلةُ المالك على كلّ سلسلة. -/
theorem runJ_run (q : Nat) (u : List Nat) : runA (khatwa 117) q u = Law.run q u := by
  induction u generalizing q with
  | nil => rfl
  | cons a u ih =>
    show runA (khatwa 117) (khatwa 117 q a) u = Law.run (Law.δ q a) u
    rw [khatwa_117]
    exact ih _

theorem runJ (q : Nat) (u : List Nat) : jadwalJ.run q u = Law.run q u := runJ_run q u

/-- حكمُ الوقف هو لغةُ جدول هانكل للجملة. -/
theorem f_lughaJ : jadwalJ.lughaJ = f := by
  funext u
  show Law.Fwaqf (runA (khatwa 117) 0 u) = Law.Fwaqf (Law.run 0 u)
  rw [runJ_run]

theorem run_append (q : Nat) (u v : List Nat) : Law.run q (u ++ v) = Law.run (Law.run q u) v := by
  induction u generalizing q with
  | nil => rfl
  | cons a u ih =>
    show Law.run (Law.δ q a) (u ++ v) = Law.run (Law.run (Law.δ q a) u) v
    exact ih _

/-! ## ١. المحوران الأوّلان: الحواملُ والحالات -/

/-- إسقاطُ الحوامل من `Nizam/Tamayuz.lean` (الاسمُ `hawamil` هنا للحوامل التسعة والعشرين `Dal.hawamil`). -/
abbrev hawamilU := Nizam.Tamayuz.hawamil

/-- إسقاطُ الحالات: يُسقط الحاملَ من كلّ خانة (قرينُ `Nizam.Tamayuz.hawamil`). -/
def halat (u : List Nat) : List Nat := u.map (· % 4)

/-- إسقاطُ آخر الخلايا وحده. -/
def akhir (u : List Nat) : Option Nat := u.getLast?

/-- الحواملُ وحدها لا تكفي: «بَ» ‎[104]‎ و«بْ» ‎[107]‎ حاملُهما واحد، والأولى مقبولةٌ والثانية ممتنعة. -/
theorem hawamil_la_takfi : ¬ Kafi hawamilU f :=
  taarud (show hawamilU [104] = hawamilU [107] by decide) (show f [104] ≠ f [107] by decide +kernel)

/-- الحالاتُ وحدها لا تكفي: «بُا» ‎[105, 11]‎ و«بُو» ‎[105, 115]‎ حالاتُهما ‎[1, 3]‎، والأولى ممتنعةٌ (ألفٌ بعد ضمّة) والثانية مقبولة. -/
theorem halat_la_takfi : ¬ Kafi halat f :=
  taarud (show halat [105, 11] = halat [105, 115] by decide) (show f [105, 11] ≠ f [105, 115] by decide +kernel)

/-- آخرُ الخلايا وحده لا يكفي: «نْ» ‎[59]‎ و«مَنْ» ‎[108, 59]‎ آخرُهما واحد، والأولى ممتنعةٌ (ساكنٌ في الابتداء) والثانية مقبولة. -/
theorem akhir_la_yakfi : ¬ Kafi akhir f :=
  taarud (show akhir [59] = akhir [108, 59] by decide) (show f [59] ≠ f [108, 59] by decide +kernel)

/-- الحواملُ مع الحالات بترتيبها هي الخلايا بعينها. -/
theorem tarkib (u u' : List Nat) (h1 : hawamilU u = hawamilU u') (h2 : halat u = halat u') : u = u' := by
  induction u generalizing u' with
  | nil =>
    cases u' with
    | nil => rfl
    | cons b u' => simp [hawamilU, Nizam.Tamayuz.hawamil] at h1
  | cons a u ih =>
    cases u' with
    | nil => simp [hawamilU, Nizam.Tamayuz.hawamil] at h1
    | cons b u' =>
      simp only [hawamilU, Nizam.Tamayuz.hawamil, halat, List.map_cons, List.cons.injEq] at h1 h2
      have e : a = b := by
        have ha := Nat.div_add_mod a 4
        have hb := Nat.div_add_mod b 4
        omega
      rw [e, ih u' h1.2 h2.2]

/-- الحواملُ والحالاتُ معًا تكفيان لكلّ حكمٍ على الخلايا. -/
theorem hawamil_halat_takfi {γ : Type} (J : List Nat → γ) : Kafi (fun u => (hawamilU u, halat u)) J := by
  intro u u' h
  have e := Prod.mk.inj h
  rw [tarkib u u' e.1 e.2]

/-- دمجُ الحامل `c'` في `c`: كلُّ خليّةٍ حاملُها `c'` تُعاد على `c` بحالتها. -/
def damjHamil (c c' : Nat) (u : List Nat) : List Nat :=
  u.map fun a => if a < 116 ∧ a / 4 = c' then 4 * c + a % 4 else a

/-- دمجُ الحالة `s'` في `s`: كلُّ خليّةٍ حالتُها `s'` تُعاد على `s` بحاملها. -/
def damjHala (s s' : Nat) (u : List Nat) : List Nat :=
  u.map fun a => if a < 116 ∧ a % 4 = s' then 4 * (a / 4) + s else a

/-- شاهدُ تعارضٍ بوليّ: كلمتان لا تتمايزان بالإسقاط ويختلف حكمُهما. -/
def shahidB (π : List Nat → List Nat) (p : List Nat × List Nat) : Bool :=
  π p.1 == π p.2 && f p.1 != f p.2

/-- عدمُ التمايز من مساواة الإسقاطين. -/
theorem laTamayuz_of {α β : Type} {π : α → β} {x y : α} (h : π x = π y) : LaTamayuz π x y := h

theorem la_kafi_min_shahid {π : List Nat → List Nat} {p : List Nat × List Nat} (h : shahidB π p = true) :
    ¬ Kafi π f := by
  simp only [shahidB, Bool.and_eq_true, beq_iff_eq, bne_iff_ne, ne_eq] at h
  exact taarud h.1 h.2

/-- أزواجُ الحوامل ‎c < c' < 29‎ بترتيب المولِّد. -/
def azwajHawamil : List (Nat × Nat) :=
  (List.range 29).flatMap fun c => ((List.range 29).filter (c < ·)).map fun c' => (c, c')

/-- أزواجُ الحالات ‎s < s' < 4‎ بترتيب المولِّد. -/
def azwajHalat : List (Nat × Nat) :=
  (List.range 4).flatMap fun s => ((List.range 4).filter (s < ·)).map fun s' => (s, s')

theorem shuhud_hawamil_azwaj : shuhudHawamil.map (fun e => (e.1, e.2.1)) = azwajHawamil := by decide +kernel

theorem shuhud_halat_azwaj : shuhudHalat.map (fun e => (e.1, e.2.1)) = azwajHalat := by decide

/-- كلُّ شاهدٍ في جدول الحوامل شاهدٌ لدمج `c'` في `c` ولدمج `c` في `c'` معًا. -/
theorem shuhud_hawamil_salima :
    shuhudHawamil.all (fun e => shahidB (damjHamil e.1 e.2.1) e.2.2 && shahidB (damjHamil e.2.1 e.1) e.2.2) = true := by
  decide +kernel

theorem shuhud_halat_salima :
    shuhudHalat.all (fun e => shahidB (damjHala e.1 e.2.1) e.2.2 && shahidB (damjHala e.2.1 e.1) e.2.2) = true := by
  decide +kernel

theorem mem_azwaj {n c c' : Nat} (hc : c < c') (hc' : c' < n) :
    (c, c') ∈ (List.range n).flatMap fun c => ((List.range n).filter (c < ·)).map fun c' => (c, c') := by
  simp only [List.mem_flatMap, List.mem_map, List.mem_filter, List.mem_range, decide_eq_true_eq]
  exact ⟨c, by omega, c', ⟨hc', hc⟩, rfl⟩

private theorem la_tukhtazal_amm {n : Nat} (sh : List (Nat × Nat × List Nat × List Nat)) (damj : Nat → Nat → List Nat → List Nat)
    (hz : sh.map (fun e => (e.1, e.2.1)) = (List.range n).flatMap fun c => ((List.range n).filter (c < ·)).map fun c' => (c, c'))
    (hs : sh.all (fun e => shahidB (damj e.1 e.2.1) e.2.2 && shahidB (damj e.2.1 e.1) e.2.2) = true)
    {c c' : Nat} (hc : c < n) (hc' : c' < n) (ne : c ≠ c') : ¬ Kafi (damj c c') f := by
  have key : ∀ x y, x < y → y < n → ¬ Kafi (damj x y) f ∧ ¬ Kafi (damj y x) f := by
    intro x y hxy hy
    have m : (x, y) ∈ sh.map (fun e => (e.1, e.2.1)) := by rw [hz]; exact mem_azwaj hxy hy
    obtain ⟨e, he, hxy'⟩ := List.mem_map.mp m
    have h := List.all_eq_true.mp hs e he
    simp only [Bool.and_eq_true] at h
    have ex : e.1 = x := (Prod.mk.inj hxy').1
    have ey : e.2.1 = y := (Prod.mk.inj hxy').2
    rw [ex, ey] at h
    exact ⟨la_kafi_min_shahid h.1, la_kafi_min_shahid h.2⟩
  rcases Nat.lt_or_gt_of_ne ne with h | h
  · exact (key c c' h hc').1
  · exact (key c' c h hc).2

/-- **لا يُختزل حاملٌ في حامل**: لكلّ حاملين مختلفين كلمتان لا تتمايزان بدمج أحدهما في الآخر ويختلف حكمُهما. -/
theorem hawamil_la_tukhtazal {c c' : Nat} (hc : c < 29) (hc' : c' < 29) (ne : c ≠ c') : ¬ Kafi (damjHamil c c') f :=
  la_tukhtazal_amm shuhudHawamil damjHamil shuhud_hawamil_azwaj shuhud_hawamil_salima hc hc' ne

/-- **لا تُختزل حالةٌ في حالة**: الأزواجُ الستّة بشواهدها. -/
theorem halat_la_tukhtazal {s s' : Nat} (hs : s < 4) (hs' : s' < 4) (ne : s ≠ s') : ¬ Kafi (damjHala s s') f :=
  la_tukhtazal_amm shuhudHalat damjHala shuhud_halat_azwaj shuhud_halat_salima hs hs' ne

/-! ## ٢. الموضع: صنفُ نيرود على δ، الفضاءُ الهدف لـΦ -/

/-- موضعُ البادئة: صنفُ حالة الآلة بعدها في جدول هانكل للجملة (أبجديّةُ 117 وقبولُ الوقف). -/
def mawdiOf (u : List Nat) : Nat := jadwalJ.sinfOf (Law.run 0 u)

theorem run_lt97 (u : List Nat) : Law.run 0 u < 97 := by
  have := Jadwal.run_lt sahih_jumla (show (0 : Nat) < 97 by omega) u
  rwa [runJ] at this

theorem delta_lt {q : Nat} (hq : q < 97) (a : Nat) : Law.δ q a < 97 := by
  have := Jadwal.khatwa_lt sahih_jumla hq a
  rwa [show jadwalJ.δ q a = Law.δ q a from khatwa_117 q a] at this

/-- المواضعُ دون 83. -/
theorem mawdiOf_lt (u : List Nat) : mawdiOf u < 83 := by
  have h := Jadwal.mablugh_lt sahih_jumla u
  rw [runJ] at h
  exact h

/-- **الموضعُ هو صفُّ هانكل**: موضعان سواءٌ إذا وفقط إذا كان صفّا البادئتين في f سواء. -/
theorem mawdiOf_iff (u u' : List Nat) : mawdiOf u = mawdiOf u' ↔ saff f u = saff f u' := by
  rw [← f_lughaJ]
  have := Jadwal.saff_iff sahih_jumla u u'
  rw [runJ, runJ] at this
  exact this.symm

theorem mablugh_ibtida : 0 ∈ mablughHalat := by decide

/-- عضويّةُ الثلاث والتسعين بالحساب: دون 97 وليست من الغائبة الأربع. -/
def fiMablugh (r : Nat) : Bool := r < 97 && r != 5 && r != 8 && r != 40 && r != 69

theorem fiMablugh_memB : (List.range 97).all (fun q => !fiMablugh q || mablughHalat.contains q) = true := by decide +kernel

theorem mablugh_fiB : mablughHalat.all fiMablugh = true := by decide

theorem fiMablugh_mem {q : Nat} (h : fiMablugh q = true) : q ∈ mablughHalat := by
  have hq : q < 97 := by
    have := h
    simp only [fiMablugh, Bool.and_eq_true, decide_eq_true_eq] at this
    exact this.1.1.1.1
  have := List.all_eq_true.mp fiMablugh_memB q (List.mem_range.mpr hq)
  simp only [Bool.or_eq_true, Bool.not_true, h, Bool.false_eq_true, false_or] at this
  exact List.contains_iff_mem.mp this

theorem mablugh_khatwaB :
    mablughHalat.all (fun q => (List.range 117).all fun a => fiMablugh (Law.δ q a)) = true := by
  decide +kernel

/-- الحالاتُ البالغة مغلقةٌ على δ بكلّ رمز. -/
theorem mablugh_khatwa {q : Nat} (hq : q ∈ mablughHalat) (a : Nat) : Law.δ q a ∈ mablughHalat := by
  by_cases ha : a < 117
  · exact fiMablugh_mem (List.all_eq_true.mp (List.all_eq_true.mp mablugh_khatwaB q hq) a (List.mem_range.mpr ha))
  · have e : Law.δ q a = 96 := by
      unfold Law.δ
      split
      · rfl
      · rename_i hn
        exact absurd (Or.inr (by omega)) hn
    rw [e]
    decide

/-- كلُّ بادئةٍ تبلغ حالةً من الثلاث والتسعين. -/
theorem run_mablugh (u : List Nat) : Law.run 0 u ∈ mablughHalat := by
  have gen : ∀ (w : List Nat) (q : Nat), q ∈ mablughHalat → Law.run q w ∈ mablughHalat := by
    intro w
    induction w with
    | nil => intro q h; exact h
    | cons a w ih => intro q h; exact ih _ (mablugh_khatwa h a)
  exact gen u 0 mablugh_ibtida

theorem wusul_salimB : wusulHalat.all (fun e => Law.run 0 e.2 == e.1) = true := by decide +kernel

theorem wusul_halat : wusulHalat.map (·.1) = mablughHalat := by decide

/-- **وكلُّ حالةٍ من الثلاث والتسعين تُبلغ**: لها كلمةٌ من الابتداء تبلغها. -/
theorem mablugh_wusul {q : Nat} (hq : q ∈ mablughHalat) : ∃ u, Law.run 0 u = q := by
  rw [← wusul_halat] at hq
  obtain ⟨e, he, hqe⟩ := List.mem_map.mp hq
  have := List.all_eq_true.mp wusul_salimB e he
  simp only [beq_iff_eq] at this
  exact ⟨e.2, by rw [this, hqe]⟩

/-- **والغائبةُ أربع**: من حالات الآلة السبع والتسعين لا تُبلغ 5 و8 و40 و69 وحدها. -/
theorem ghaib : (List.range 97).filter (fun q => !mablughHalat.contains q) = [5, 8, 40, 69] := by decide

theorem wasl_mumB : mablughHalat.all (fun q => Law.Fwasl q == Law.Fwasl (jadwalJ.mumOf (jadwalJ.sinfOf q))) = true := by
  decide +kernel

/-- **الوصلُ ثابتٌ على الصنف**: حالتان بالغتان من صنفٍ واحد قبولُ الوصل فيهما واحد. -/
theorem wasl_ala_sinf {q q' : Nat} (hq : q ∈ mablughHalat) (hq' : q' ∈ mablughHalat)
    (e : jadwalJ.sinfOf q = jadwalJ.sinfOf q') : Law.Fwasl q = Law.Fwasl q' := by
  have h1 := List.all_eq_true.mp wasl_mumB q hq
  have h2 := List.all_eq_true.mp wasl_mumB q' hq'
  simp only [beq_iff_eq] at h1 h2
  rw [h1, h2, e]

/-- الصنفُ بعد أيّ سلسلةٍ من حالتين من صنفٍ واحد واحد. -/
theorem sinf_run {q q' : Nat} (hq : q < 97) (hq' : q' < 97) (e : jadwalJ.sinfOf q = jadwalJ.sinfOf q') (w : List Nat) :
    jadwalJ.sinfOf (jadwalJ.run q w) = jadwalJ.sinfOf (jadwalJ.run q' w) := by
  induction w generalizing q q' with
  | nil => exact e
  | cons a w ih =>
    exact ih (Jadwal.khatwa_lt sahih_jumla hq a) (Jadwal.khatwa_lt sahih_jumla hq' a)
      ((Jadwal.takafu_khatwa sahih_jumla hq hq' e).2 a)

/-- **الصنفُ يقرّر الوقفَ والوصلَ معًا على كلّ استمرار.** -/
theorem sinf_yuqarrir {u u' : List Nat} (e : mawdiOf u = mawdiOf u') (v : List Nat) :
    Law.Fwaqf (Law.run 0 (u ++ v)) = Law.Fwaqf (Law.run 0 (u' ++ v)) ∧
    Law.Fwasl (Law.run 0 (u ++ v)) = Law.Fwasl (Law.run 0 (u' ++ v)) := by
  have hq := run_lt97 u
  have hq' := run_lt97 u'
  have e' : jadwalJ.sinfOf (Law.run 0 u) = jadwalJ.sinfOf (Law.run 0 u') := e
  constructor
  · have t := Jadwal.takafu sahih_jumla hq hq' e' v
    rw [runJ, runJ] at t
    rw [run_append, run_append]
    exact t
  · have s := sinf_run hq hq' e' v
    rw [runJ, runJ] at s
    rw [run_append, run_append]
    exact wasl_ala_sinf (by rw [← run_append]; exact run_mablugh _) (by rw [← run_append]; exact run_mablugh _) s

/-- **تكافؤُ الوقف والوصل معًا هو تكافؤُ الوقف وحده**: الموضعُ واحدٌ إذا وفقط إذا اتّفق الحكمان على كلّ استمرار. -/
theorem mawdi_iff_mushtarak (u u' : List Nat) :
    mawdiOf u = mawdiOf u' ↔
      ∀ v, Law.Fwaqf (Law.run 0 (u ++ v)) = Law.Fwaqf (Law.run 0 (u' ++ v)) ∧
        Law.Fwasl (Law.run 0 (u ++ v)) = Law.Fwasl (Law.run 0 (u' ++ v)) := by
  constructor
  · exact fun e v => sinf_yuqarrir e v
  · intro h
    rw [mawdiOf_iff]
    funext v
    exact (h v).1

/-- **المواضعُ 83 بالضبط**: لكلّ بادئةٍ كلمةٌ من كلمات الجدول الثلاث والثمانين موضعُها موضعُها، وكلماتُ الجدول متمايزةُ المواضع. -/
theorem adad_mawadi :
    kalimatJ.length = 83 ∧
    (∀ u, ∃ (i : Nat) (w : List Nat), i < 83 ∧ kalimatJ[i]? = some w ∧ mawdiOf u = mawdiOf w) ∧
    (∀ (i j : Nat) (w w' : List Nat), kalimatJ[i]? = some w → kalimatJ[j]? = some w' → i ≠ j →
      mawdiOf w ≠ mawdiOf w') := by
  obtain ⟨n, c, d⟩ := adad_jumla
  refine ⟨n, fun u => ?_, fun i j w w' hw hw' ne e => ?_⟩
  · obtain ⟨i, w, hi, hw, e⟩ := c u
    rw [f_lughaJ] at e
    exact ⟨i, w, hi, hw, (mawdiOf_iff u w).mpr e⟩
  · apply d i j w w' hw hw' ne
    rw [f_lughaJ]
    exact (mawdiOf_iff w w').mp e

/-- **لا آلةَ بأقلّ من 83 حالةً تحسب حكمَ الوقف**: كلُّ آلةٍ لغتُها f تبلغ من كلمات الجدول 83 حالةً متمايزةً مثنى مثنى. -/
theorem la_aqall {σ : Type} (δ' : σ → Nat → σ) (F' : σ → Bool) (q0 : σ) (hf : ∀ u, F' (runA δ' q0 u) = f u) :
    ∀ (i j : Nat) (w w' : List Nat), kalimatJ[i]? = some w → kalimatJ[j]? = some w' → i ≠ j →
      runA δ' q0 w ≠ runA δ' q0 w' := by
  intro i j w w' hw hw' ne
  have hl : lugha δ' F' q0 = f := funext hf
  apply hala_mukhtalifa δ' F' q0
  rw [hl, ← f_lughaJ]
  exact adad_jumla.2.2 i j w w' hw hw' ne

/-- آلةُ الأصناف: الانتقالُ على ممثِّل الصنف ثمّ أخذُ الصنف. -/
def delta83 (c a : Nat) : Nat := jadwalJ.sinfOf (Law.δ (jadwalJ.mumOf c) a)

/-- قبولُ آلة الأصناف: قبولُ الممثِّل وقفًا. -/
def F83 (c : Nat) : Bool := Law.Fwaqf (jadwalJ.mumOf c)

theorem mumaththil_sinfB :
    (List.range 97).all (fun q => jadwalJ.mumOf (jadwalJ.sinfOf q) < 97 &&
      jadwalJ.sinfOf (jadwalJ.mumOf (jadwalJ.sinfOf q)) == jadwalJ.sinfOf q) = true := by
  decide +kernel

private theorem mumaththil_sinf {q : Nat} (hq : q < 97) :
    jadwalJ.mumOf (jadwalJ.sinfOf q) < 97 ∧ jadwalJ.sinfOf (jadwalJ.mumOf (jadwalJ.sinfOf q)) = jadwalJ.sinfOf q := by
  have m := List.all_eq_true.mp mumaththil_sinfB q (List.mem_range.mpr hq)
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at m
  exact m

/-- خطوةُ آلة الأصناف خطوةُ الآلة على الصنف. -/
theorem delta83_sinf {q : Nat} (hq : q < 97) (a : Nat) : delta83 (jadwalJ.sinfOf q) a = jadwalJ.sinfOf (Law.δ q a) := by
  obtain ⟨m1, m2⟩ := mumaththil_sinf hq
  have t := (Jadwal.takafu_khatwa sahih_jumla m1 hq m2).2 a
  unfold delta83
  rw [← khatwa_117 (jadwalJ.mumOf (jadwalJ.sinfOf q)) a, ← khatwa_117 q a]
  exact t

theorem F83_sinf {q : Nat} (hq : q < 97) : F83 (jadwalJ.sinfOf q) = Law.Fwaqf q := by
  obtain ⟨m1, m2⟩ := mumaththil_sinf hq
  exact (Jadwal.takafu_khatwa sahih_jumla m1 hq m2).1

theorem run83 (u : List Nat) : ∀ q, q < 97 → runA delta83 (jadwalJ.sinfOf q) u = jadwalJ.sinfOf (Law.run q u) := by
  induction u with
  | nil => intro q _; rfl
  | cons a u ih =>
    intro q hq
    show runA delta83 (delta83 (jadwalJ.sinfOf q) a) u = jadwalJ.sinfOf (Law.run (Law.δ q a) u)
    rw [delta83_sinf hq a]
    exact ih _ (delta_lt hq a)

/-- **آلةُ الأصناف تحسب حكمَ الوقف بثلاثٍ وثمانين حالة**: لغتُها من صنف الابتداء هي f، وحالاتُها البالغة دون 83. -/
theorem ala83 : (∀ u, lugha delta83 F83 (jadwalJ.sinfOf 0) u = f u) ∧ ∀ u, runA delta83 (jadwalJ.sinfOf 0) u < 83 := by
  constructor
  · intro u
    show F83 (runA delta83 (jadwalJ.sinfOf 0) u) = Law.Fwaqf (Law.run 0 u)
    rw [run83 u 0 (by omega)]
    exact F83_sinf (run_lt97 u)
  · intro u
    rw [run83 u 0 (by omega)]
    exact mawdiOf_lt u

/-- **عند العتبة:** الموضعُ بعد خليّةٍ دالّةٌ في الموضع قبلها والخليّة. -/
theorem mawdi_khatwa (u : List Nat) (a : Nat) : mawdiOf (u ++ [a]) = delta83 (mawdiOf u) a := by
  unfold mawdiOf
  rw [run_append, delta83_sinf (run_lt97 u) a]
  rfl

/-- الحكمُ دالّةٌ في الموضع. -/
theorem mawdi_hukm (u : List Nat) : f u = F83 (mawdiOf u) := (F83_sinf (run_lt97 u)).symm

/-- **الثلاثيّةُ تكفي**: موضعُ ما قبل الخليّة وحاملُها وحالتُها تقرّر الموضعَ بعدها. -/
theorem thulathiyya_takfi :
    Kafi (fun p : List Nat × Nat => (mawdiOf p.1, p.2 / 4, p.2 % 4)) (fun p => mawdiOf (p.1 ++ [p.2])) := by
  intro p p' h
  have e := Prod.mk.inj h
  have e2 := Prod.mk.inj e.2
  have ha : p.2 = p'.2 := by
    have h1 := Nat.div_add_mod p.2 4
    have h2 := Nat.div_add_mod p'.2 4
    omega
  show mawdiOf (p.1 ++ [p.2]) = mawdiOf (p'.1 ++ [p'.2])
  rw [mawdi_khatwa, mawdi_khatwa, e.1, ha]

/-- **ولا يُسقَط من الثلاثة شيء**: بلا الحامل («بُا»/«بُو» بعد «بُ»)، وبلا الحالة («بَ»/«بْ» في الابتداء)، وبلا الموضع («نْ» في
الابتداء وبعد «مَ») يختلف الموضعُ بعد الخليّة. -/
theorem la_hamil_la_hala_la_mawdi :
    ¬ Kafi (fun p : List Nat × Nat => (mawdiOf p.1, p.2 % 4)) (fun p => mawdiOf (p.1 ++ [p.2])) ∧
    ¬ Kafi (fun p : List Nat × Nat => (mawdiOf p.1, p.2 / 4)) (fun p => mawdiOf (p.1 ++ [p.2])) ∧
    ¬ Kafi (fun p : List Nat × Nat => (p.2 / 4, p.2 % 4)) (fun p => mawdiOf (p.1 ++ [p.2])) :=
  ⟨taarud (x := ([105], 11)) (y := ([105], 115)) (laTamayuz_of (by decide +kernel)) (by decide +kernel),
   taarud (x := ([], 104)) (y := ([], 107)) (laTamayuz_of (by decide +kernel)) (by decide +kernel),
   taarud (x := ([], 59)) (y := ([108], 59)) (laTamayuz_of (by decide)) (by decide +kernel)⟩

/-! ## ٣. مواضعُ Marja التسعة أخشنُ من الأصناف -/

/-- حالاتُ الآلة التي يسمّيها موضعٌ من مواضع Marja (جسرُ `Jisr/MarjaMutabaqa.lean`: `qablM`، `halatK`). -/
def halatMawdi : A116.Marja.Mawdi → List Nat
  | .ibtida => [0]
  | m => (Jisr.MarjaMutabaqa.qablM m).2.flatMap fun k => Jisr.MarjaMutabaqa.halatK k (Jisr.MarjaMutabaqa.qablM m).1

/-- الحالاتُ التي تغطّيها المواضعُ التسعة. -/
def mughatta : List Nat := (A116.Marja.mawadi.flatMap halatMawdi).eraseDups

/-- الحالاتُ البالغة خارج المواضع التسعة. -/
def kharijMarja : List Nat := mablughHalat.filter fun q => !mughatta.contains q

/-- أصنافُ قائمةٍ من الحالات. -/
def asnaf (l : List Nat) : List Nat := (l.map jadwalJ.sinfOf).eraseDups

/-- نوعُ موضع Marja للحالة: رقمُ أوّل موضعٍ يسمّيها (`mIdx`؛ الوصلُ قبل الوقف في `mawadi`). -/
def nawMarja (q : Nat) : Option Nat :=
  (A116.Marja.mawadi.find? fun m => (halatMawdi m).contains q).map A116.Marja.mIdx

/-- المواضعُ التسعة تغطّي 33 حالةً كلُّها بالغة، وتترك 60 حالةً بالغة. -/
theorem marja_adad : mughatta.length = 33 ∧ mughatta.all mablughHalat.contains = true ∧ kharijMarja.length = 60 := by
  decide +kernel

/-- المغطّى 25 صنفًا والمتروك 59، و«بعد سكون» 29 حالةً في 21 صنفًا. -/
theorem marja_asnaf :
    (asnaf mughatta).length = 25 ∧ (asnaf kharijMarja).length = 59 ∧
    (halatMawdi (.wasl .sukun)).length = 29 ∧ (asnaf (halatMawdi (.wasl .sukun))).length = 21 := by
  decide +kernel

/-- أوّلُ حالةٍ مغطّاةٍ من الصنف `c` (و97 إن لم تكن). -/
def ramzMughatta (c : Nat) : Nat := (mughatta.find? fun q => jadwalJ.sinfOf q == c).getD 97

theorem nerode_yufassil_marjaB :
    mughatta.all (fun q => nawMarja q == nawMarja (ramzMughatta (jadwalJ.sinfOf q))) = true := by
  decide +kernel

/-- **نيرود يفصّل Marja على ما تغطّيه**: حالتان مغطّاتان من صنفٍ واحد موضعُهما في Marja واحد. -/
theorem nerode_yufassil_marja {q q' : Nat} (hq : q ∈ mughatta) (hq' : q' ∈ mughatta)
    (e : jadwalJ.sinfOf q = jadwalJ.sinfOf q') : nawMarja q = nawMarja q' := by
  have h1 := List.all_eq_true.mp nerode_yufassil_marjaB q hq
  have h2 := List.all_eq_true.mp nerode_yufassil_marjaB q' hq'
  simp only [beq_iff_eq] at h1 h2
  rw [h1, h2, e]

/-- **ولا عكس**: «بَبْ» ‎[104, 107]‎ و«بَفْ» ‎[104, 103]‎ موضعُهما في Marja واحد (بعد سكون)، و«مَ» ‎[108]‎ بعدهما يفرّق (تجاورُ ب م). -/
theorem marja_la_yakfi : ¬ Kafi (fun u => nawMarja (Law.run 0 u)) (saff f) :=
  taarud (x := [104, 107]) (y := [104, 103]) (laTamayuz_of (by decide +kernel))
    (fun e => absurd (congrFun e [108]) (by decide +kernel))

end Dal.Thulathiyya
