import Nizam.IdaaNass
import Jisr.FilBurhan

/-!
# برهانُ ما تودِعه الجملة: كلُّ مودَعٍ من كلمات النصّ، وكلُّ حدثٍ فعلٌ مولَّد، والمودَعُ ما يلزم اللفظَ بعينه

على `idaa` في `Nizam/IdaaNass.lean`؛ والطلبُ والنطاقُ والتعييناتُ هناك. ولكلّ نصٍّ (قائمةِ محارف):

1. **الأطرافُ من النصّ** (`idaa_arqam`): كلُّ رقمٍ في علاقةٍ مودَعةٍ رقمُ كلمةٍ من كلمات الجملة. فلا يُودَع مذكورٌ لم يُذكر، إلّا الضميرَ بشخصه.
2. **والحدثُ مولَّد** (`idaa_hadath`): كلُّ حدثٍ مودَعٍ كلمةٌ في النصّ، فيها مقطعٌ متّصلٌ من خلاياها هو فعلٌ يولّده الجدولُ المختومُ بعينه على جذره (`Jisr.FilMuwallad.afal_muwallad`).
3. **والدقّة** (`idaa_lazim`): ما تودِعه الجملةُ مثبتًا هو ما يلزم من صدقها بأيّ قراءةٍ من قراءاتها الباقية: لا علاقةَ زائدةٌ لا يحملها وجه، ولا علاقةَ تحملها الوجوهُ كلُّها متروكة. وما
   يلزم من قراءاتٍ اتّفق زمنُها تودِعه (`idaa_tamm`).
4. **والنفي** (`idaa_nafy`): صدقُ الجملة المنفيّة ألّا تجتمع علاقاتُها، فلا يلزم منه انتفاءُ واحدةٍ بعينها ولا ثبوتُها.
5. **ولا تابعَ لترتيب القراءات ولا تكرارها** (`jamia_tartib`)، وزيادةُ قراءةٍ لا تزيد مودَعًا (`jamia_tanqus`)، والمودَعُ لا يخلو (`idaa_la_yakhlu`).

**حدُّه.** اللزومُ في ٣ و٤ بالنسبة إلى **قراءات المحرّك الباقية** (`baqiya`)، لا إلى كلّ ما يحتمله اللفظُ في العربيّة: لا مبرهنةَ هنا أنّ المحرّك يجد كلَّ وجه، ولا أنّ قراءتَه صحيحةٌ في
اللغة؛ ذاك يقيسه الضابط (`Nizam/IdaaQiyas.lean`). ومضمونُ `idaa_yudi` فكُّ تعريف الدالّة.

المبرهنات 62 بالمعيار الموحَّد: 60 لكلّ، و1 تعريفيّة (`hukmM_tafsil`)، و1 على الشاهد (`hurufMufrada_naw`).
-/

namespace Nizam.IdaaNass

set_option autoImplicit false

open Dal Jisr.Tahlil
open SLGE.Tarkib SLGE.Simat SLGE.Maqam SLGE.Kull
open Jisr.FilMuwallad (Muwallad afal afal_muwallad)

/-! ## ١. أرقامُ الكلمات في المودَع كلماتٌ من النصّ -/

def arqamD : Dhikr → List Nat
  | .kalima k => [k]
  | .mudaf k x => [k, x]
  | .mudafDamir k _ => [k]
  | .damir _ => []

def arqam : Alaqa → List Nat
  | .hadath k => [k]
  | .minhu d | .naibuhu d | .mansubuhu d | .biharf _ d => arqamD d
  | .alayhi _ => []
  | .huwaHuwa m k => arqamD m ++ arqamD k
  | .kain _ m j => arqamD m ++ arqamD j

theorem badail_raqm {l : Lafz} {k : Nat} {w : Siyaq} {p : Nat × List Wahda} (h : p ∈ badail l k w) : ∀ v ∈ p.2, v.kalima = k := by
  unfold badail at h
  obtain ⟨p', _, rfl⟩ := List.mem_map.1 h
  intro v hv
  obtain ⟨v', _, rfl⟩ := List.mem_map.1 hv
  rfl

theorem jumal_raqm : ∀ (qabl : Option (List Nat)) (ws : List Lafz) (k : Nat), ∀ p ∈ jumal qabl ws k, ∀ v ∈ p.2, k ≤ v.kalima ∧ v.kalima < k + ws.length
  | _, [], k, p, hp, v, hv => by simp only [jumal, List.mem_singleton] at hp; subst hp; simp at hv
  | _, l :: r, k, p, hp, v, hv => by
    simp only [jumal, List.mem_flatMap, List.mem_map] at hp
    obtain ⟨⟨b, a⟩, ha, ⟨c, x⟩, hx, rfl⟩ := hp
    simp only [List.length_cons]
    rcases List.mem_append.1 hv with hv | hv
    · have := badail_raqm ha v hv
      omega
    · have := jumal_raqm _ r (k + 1) (c, x) hx v hv
      omega

/-- وحداتُ البنية التي تُذكر في العلاقات. -/
def ahad (b : Bunya) : List Wahda :=
  b.fil.toList ++ b.anasir.flatMap (fun u => u.1 :: u.2.toList) ++ b.shibh.flatMap fun s => s.1 :: s.2.1 :: s.2.2.toList

theorem bunyaAux_ahad : ∀ (b : Bunya) (ws : List Wahda) (b' : Bunya), bunyaAux b ws = some b' → ∀ v ∈ ahad b', v ∈ ahad b ∨ v ∈ ws := by
  intro b ws
  fun_induction bunyaAux b ws <;> intro b' h v hv
  all_goals first
    | (simp only [Option.some.injEq] at h; subst h; exact .inl hv)
    | exact absurd h (by simp)
    | (rename_i ih; have := ih b' h v hv
       simp only [ahad, List.mem_append, List.mem_flatMap, List.mem_cons, List.flatMap_append, List.flatMap_cons, List.flatMap_nil, List.append_nil,
         Option.toList_some, Option.toList_none, List.not_mem_nil, or_false] at this ⊢
       grind)

theorem bunya_ahad {ws : List Wahda} {b : Bunya} (h : bunya ws = some b) : ∀ v ∈ ahad b, v ∈ ws := by
  intro v hv
  have key : ∀ (rb sd : Option Wahda) (n : List (Wahda × Mawdi)) (r : List Wahda), (∀ x ∈ r, x ∈ ws) →
      bunyaAux { rabit := rb, sadr := sd, nutq := n } r = some b → v ∈ ws := by
    intro rb sd n r hr hb
    rcases bunyaAux_ahad _ _ _ hb v hv with h | h
    · simp [ahad] at h
    · exact hr v h
  unfold bunya at h
  cases ws with
  | nil => exact key _ _ _ _ (by simp) h
  | cons w r =>
    cases h1 : w.naw == Naw.rabit with
    | true =>
      simp only [h1, ite_true] at h
      cases r with
      | nil => exact key _ _ _ _ (by simp) h
      | cons x r =>
        cases h2 : x.naw == Naw.adat || x.naw == Naw.nafiya with
        | true =>
          simp only [h2, ite_true] at h
          exact key _ _ _ _ (fun y hy => List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hy)) h
        | false =>
          simp only [h2, Bool.false_eq_true, ite_false] at h
          exact key _ _ _ _ (fun y hy => List.mem_cons_of_mem _ hy) h
    | false =>
      simp only [h1, Bool.false_eq_true, ite_false] at h
      cases h2 : w.naw == Naw.adat || w.naw == Naw.nafiya with
      | true =>
        simp only [h2, ite_true] at h
        exact key _ _ _ _ (fun y hy => List.mem_cons_of_mem _ hy) h
      | false =>
        simp only [h2, Bool.false_eq_true, ite_false] at h
        exact key _ _ _ _ (fun y hy => hy) h

/-- **بُنى القراءة من وحداتها:** والبنيةُ الثانيةُ (`buna`) تبادلُ عنصرين. -/
theorem buna_min {ws : List Wahda} {b : Bunya} (h : b ∈ buna ws) :
    ∃ b', bunya ws = some b' ∧ b.fil = b'.fil ∧ b.shibh = b'.shibh ∧ ∀ v, v ∈ ahad b ↔ v ∈ ahad b' := by
  unfold buna at h
  split at h
  · simp at h
  · rename_i b' hb
    refine ⟨b', hb, ?_⟩
    rcases List.mem_cons.1 h with rfl | h
    · exact ⟨rfl, rfl, fun _ => Iff.rfl⟩
    · split at h
      · rename_i d x y e
        split at h
        · simp only [List.mem_singleton] at h
          subst h
          refine ⟨rfl, rfl, fun v => ?_⟩
          simp only [ahad, e, List.mem_append, List.mem_flatMap, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
          grind
        · simp at h
      · simp at h

theorem buna_ahad {ws : List Wahda} {b : Bunya} (h : b ∈ buna ws) : ∀ v ∈ ahad b, v ∈ ws := by
  obtain ⟨b', hb, _, _, e⟩ := buna_min h
  exact fun v hv => bunya_ahad hb v ((e v).1 hv)

theorem arqam_dhikrU {iz : Nat} {u : Unsur} {n : Nat} (h : n ∈ arqamD (dhikrU iz u)) : ∃ v ∈ u.1 :: u.2.toList, n = raqm iz v := by
  unfold dhikrU at h
  split at h
  · rename_i x hx
    split at h
    · simp only [arqamD, List.mem_singleton] at h
      exact ⟨u.1, by simp, h⟩
    · simp only [arqamD, List.mem_cons, List.not_mem_nil, or_false] at h
      rcases h with h | h
      · exact ⟨u.1, by simp, h⟩
      · exact ⟨x, by simp [hx], h⟩
  · split at h
    · simp [arqamD] at h
    · simp only [arqamD, List.mem_singleton] at h
      exact ⟨u.1, by simp, h⟩

theorem arqam_shibh {iz : Nat} {b : Bunya} {a : Alaqa} (h : a ∈ alaqatShibh iz b) : ∀ n ∈ arqam a, ∃ v ∈ ahad b, n = raqm iz v := by
  obtain ⟨s, hs, rfl⟩ := List.mem_map.1 h
  intro n hn
  obtain ⟨v, hv, e⟩ := arqam_dhikrU (u := (s.2.1, s.2.2)) hn
  refine ⟨v, ?_, e⟩
  simp only [ahad, List.mem_append, List.mem_flatMap]
  exact .inr ⟨s, hs, List.mem_cons_of_mem _ hv⟩

theorem mem_ahad_anasir {b : Bunya} {u : Unsur} (hu : u ∈ b.anasir) {v : Wahda} (hv : v ∈ u.1 :: u.2.toList) : v ∈ ahad b := by
  simp only [ahad, List.mem_append, List.mem_flatMap]
  exact .inl (.inr ⟨u, hu, hv⟩)

theorem arqam_fil {iz : Nat} {b : Bunya} {v : Wahda} {fl : Option Wahda} (hv : b.fil = some v) {a : Alaqa} (h : a ∈ alaqatFil iz b v fl) :
    ∀ n ∈ arqam a, ∃ v ∈ ahad b, n = raqm iz v := by
  intro n hn
  have damir : ∀ p, n ∈ arqamD (.damir p) → False := by intro p h; simp [arqamD] at h
  have unsur : ∀ u ∈ b.anasir, n ∈ arqamD (dhikrU iz u) → ∃ v ∈ ahad b, n = raqm iz v := by
    intro u hu h
    obtain ⟨w, hw, e⟩ := arqam_dhikrU h
    exact ⟨w, mem_ahad_anasir hu hw, e⟩
  simp only [alaqatFil, List.mem_cons, List.mem_append] at h
  rcases h with rfl | (h | h) | h
  · simp only [arqam, List.mem_singleton] at hn
    exact ⟨v, by simp [ahad, hv], hn⟩
  · split at h
    · rename_i u hu
      have hu := List.mem_of_find?_eq_some hu
      split at h <;> (simp only [List.mem_singleton] at h; subst h; exact unsur u hu hn)
    · split at h
      · split at h
        · simp at h
        · simp only [List.mem_singleton] at h; subst h; exact (damir (shakhsOf v) hn).elim
      · simp only [List.mem_singleton] at h; subst h; exact (damir (shakhsOf v) hn).elim
  · obtain ⟨u, hu, rfl⟩ := List.mem_map.1 h
    split at hn
    · simp [arqam] at hn
    · exact unsur u (List.mem_filter.1 hu).1 hn
  · exact arqam_shibh h n hn

theorem arqam_ism {iz : Nat} {b : Bunya} {m : Unsur} (hm : m ∈ b.anasir) {o : Option Unsur} (ho : ∀ k, o = some k → k ∈ b.anasir) {a : Alaqa}
    (h : a ∈ alaqatIsm iz b m o) : ∀ n ∈ arqam a, ∃ v ∈ ahad b, n = raqm iz v := by
  intro n hn
  have unsur : ∀ u ∈ b.anasir, n ∈ arqamD (dhikrU iz u) → ∃ v ∈ ahad b, n = raqm iz v := by
    intro u hu h
    obtain ⟨w, hw, e⟩ := arqam_dhikrU h
    exact ⟨w, mem_ahad_anasir hu hw, e⟩
  cases o with
  | some k =>
    simp only [alaqatIsm, List.mem_cons] at h
    rcases h with rfl | h
    · simp only [arqam, List.mem_append] at hn
      rcases hn with hn | hn
      · exact unsur m hm hn
      · exact unsur k (ho k rfl) hn
    · exact arqam_shibh h n hn
  | none =>
    simp only [alaqatIsm] at h
    obtain ⟨s, hs, rfl⟩ := List.mem_map.1 h
    simp only [arqam, List.mem_append] at hn
    rcases hn with hn | hn
    · exact unsur m hm hn
    · obtain ⟨v, hv, e⟩ := arqam_dhikrU (u := (s.2.1, s.2.2)) hn
      refine ⟨v, ?_, e⟩
      simp only [ahad, List.mem_append, List.mem_flatMap]
      exact .inr ⟨s, hs, List.mem_cons_of_mem _ hv⟩

/-! ## ٢. سندُ كلّ قراءة -/

theorem nazarMurashshah_khabar {n : Nuskha} {b : Bunya} {m : Murashshah} {q : Quwwa} {z : Zaman} {l : List Alaqa}
    (h : nazarMurashshah n b m = .tahmil (.khabar q z l)) :
    hukmIrab m ≠ .mumtani ∧
    ((∃ v, b.fil = some v ∧ irabFil b.sadr v = true ∧ halFil n.sigha b.sadr v = .khabar q z ∧ anasirKharij b (failZahir m) = false ∧
        l = alaqatFil n.izaha b v (failZahir m)) ∨
     (b.fil = none ∧ n.sigha = .asl ∧ q = .muthbat ∧ z = .laDhikr ∧
        ((∃ u, b.anasir = [u] ∧ l = alaqatIsm n.izaha b u none) ∨ ∃ u k, b.anasir = [u, k] ∧ l = alaqatIsm n.izaha b u (some k)))) := by
  unfold nazarMurashshah at h
  cases hf : b.fil with
  | some v =>
    simp only [hf] at h
    split at h
    · split at h <;> simp at h
    · simp at h
    · split at h
      · simp at h
      · rename_i hi
        split at h
        · simp at h
        · split at h
          · simp at h
          · rename_i hm
            split at h
            · simp at h
            · split at h
              · simp at h
              · rename_i hk
                split at h
                · simp at h
                · rename_i q' z' hh
                  simp only [Nazra.tahmil.injEq, Qiraa.khabar.injEq] at h
                  obtain ⟨rfl, rfl, rfl⟩ := h
                  exact ⟨by simpa using hm, .inl ⟨v, rfl, by simpa using hi, hh, by simpa using hk, rfl⟩⟩
                · simp at h
  | none =>
    simp only [hf] at h
    split at h
    · simp at h
    · rename_i hs
      split at h
      · simp at h
      · rename_i hm
        have hs : n.sigha = .asl := by simpa using hs
        have hm : hukmIrab m ≠ .mumtani := by simpa using hm
        split at h
        · rename_i u hu
          split at h
          · simp at h
          · simp only [Nazra.tahmil.injEq, Qiraa.khabar.injEq] at h
            obtain ⟨rfl, rfl, rfl⟩ := h
            exact ⟨hm, .inr ⟨rfl, hs, rfl, rfl, .inl ⟨u, hu, rfl⟩⟩⟩
        · rename_i u k hu
          split at h
          · simp at h
          · simp only [Nazra.tahmil.injEq, Qiraa.khabar.injEq] at h
            obtain ⟨rfl, rfl, rfl⟩ := h
            exact ⟨hm, .inr ⟨rfl, hs, rfl, rfl, .inr ⟨u, k, hu, rfl⟩⟩⟩
        · simp at h

theorem nazarTarkib_tahmil {n : Nuskha} {a : List Wahda} {r : Qiraa} (h : .tahmil r ∈ nazarTarkib n a) :
    ∃ b ∈ buna a, ∃ m ∈ murashshahunBunya b, nazarMurashshah n b m = .tahmil r := by
  unfold nazarTarkib at h
  split at h
  · split at h <;> simp at h
  · simp only at h
    split at h
    · obtain ⟨b, hb, h⟩ := List.mem_flatMap.1 (List.mem_filter.1 h).1
      obtain ⟨m, hm, e⟩ := List.mem_map.1 h
      exact ⟨b, hb, m, hm, e⟩
    · split at h <;> simp at h

/-- الخبرُ من القراءة كلِّها: ما بقي بعد حذف تابعٍ لا يحمل إلّا «خارج المجال». -/
theorem nazarBunya_khabar {n : Nuskha} {a : List Wahda} {q : Quwwa} {z : Zaman} {l : List Alaqa} (h : .tahmil (.khabar q z l) ∈ nazarBunya n a) :
    .tahmil (.khabar q z l) ∈ nazarTarkib n a := by
  unfold nazarBunya at h
  extract_lets a' at h
  split at h
  · simp at h
  split at h
  · exact h
  · rcases List.mem_append.1 h with h | h
    · exact h
    · obtain ⟨x, _, e⟩ := List.mem_map.1 h
      cases x <;> simp at e

theorem nazar_khabar {n : Nuskha} {a : List Wahda} {q : Quwwa} {z : Zaman} {l : List Alaqa} (h : .tahmil (.khabar q z l) ∈ nazar n a) :
    ∃ b ∈ buna a, ∃ m ∈ murashshahunBunya b, nazarMurashshah n b m = .tahmil (.khabar q z l) := by
  unfold nazar at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · split at h
        · simp at h
        · extract_lets r at h
          split at h
          · simp at h
          · rename_i hr
            exact absurd (List.any_eq_true.2 ⟨_, h, rfl⟩) hr
      · exact nazarTarkib_tahmil (nazarBunya_khabar h)

theorem baqiya_nazar {ws : List Lafz} {r : Qiraa} (h : r ∈ baqiya ws) :
    ∃ n ∈ nusakh ws, ∃ p ∈ jumal none (kalimatNuskha n) 0, .tahmil r ∈ nazar n p.2 ∧ p.1 + n.bud = adna (manzur ws) := by
  unfold baqiya tahmilat at h
  obtain ⟨x, hx, hr⟩ := List.mem_filterMap.1 h
  have hx' : x = .tahmil r := by
    cases x with
    | tahmil q => simp only [Option.some.injEq] at hr; rw [hr]
    | mardud => simp at hr
    | kharijTarkib => simp at hr
  subst hx'
  unfold fiBud at hx
  obtain ⟨⟨c, y⟩, hy, rfl⟩ := List.mem_map.1 hx
  obtain ⟨hy, hc⟩ := List.mem_filter.1 hy
  have hc : c = adna (manzur ws) := by simpa using hc
  obtain ⟨n, hn, h1⟩ := List.mem_flatMap.1 hy
  obtain ⟨p, hp, h2⟩ := List.mem_flatMap.1 h1
  obtain ⟨y', hy', e⟩ := List.mem_map.1 h2
  simp only [Prod.mk.injEq] at e
  exact ⟨n, hn, p, hp, e.2 ▸ hy', e.1.trans hc⟩

theorem nusakh_tul {ws : List Lafz} {n : Nuskha} (h : n ∈ nusakh ws) : n.izaha + n.kalimat.length = ws.length := by
  unfold nusakh at h
  cases ws with
  | nil => simp at h
  | cons l r =>
    simp only at h
    split at h
    · simp only [List.mem_singleton] at h; subst h; simp; omega
    · split at h
      · simp only [List.mem_singleton] at h; subst h; simp; omega
      · split at h
        · simp only [List.mem_singleton] at h; subst h; simp
        · simp only [List.mem_cons, List.mem_append] at h
          rcases h with rfl | h | h
          · simp
          · obtain ⟨y, _, rfl⟩ := List.mem_map.1 h; simp
          · split at h
            · simp at h
            · obtain ⟨y, _, rfl⟩ := List.mem_map.1 h; simp

theorem arqam_baqiya {ws : List Lafz} {r : Qiraa} (h : r ∈ baqiya ws) : ∀ a ∈ alaqatQ r, ∀ k ∈ arqam a, 1 ≤ k ∧ k ≤ ws.length := by
  intro a ha k hk
  cases r with
  | talab s => simp [alaqatQ] at ha
  | kharij => simp [alaqatQ] at ha
  | khabar q z l =>
    simp only [alaqatQ] at ha
    obtain ⟨n, hn, p, hp, h1, _⟩ := baqiya_nazar h
    obtain ⟨b, hb, m, _, h2⟩ := nazar_khabar h1
    have hv : ∃ v ∈ ahad b, k = raqm n.izaha v := by
      rcases (nazarMurashshah_khabar h2).2 with ⟨v, hv, _, _, _, rfl⟩ | ⟨_, _, _, _, ⟨u, hu, rfl⟩ | ⟨u, x, hu, rfl⟩⟩
      · exact arqam_fil hv ha k hk
      · exact arqam_ism (by simp [hu]) (by simp) ha k hk
      · exact arqam_ism (by simp [hu]) (by simp [hu]) ha k hk
    obtain ⟨v, hv, rfl⟩ := hv
    have h3 := jumal_raqm _ _ _ _ hp v (buna_ahad hb v hv)
    have h4 : (kalimatNuskha n).length ≤ n.kalimat.length := by simp [kalimatNuskha]; omega
    have h5 := nusakh_tul hn
    unfold raqm
    omega

/-! ## ٣. الجمع: ما يحمله اللفظُ في كلّ وجهٍ بعينه -/

/-- **صدقُ القراءة في تفسيرٍ للعلاقات:** المثبتُ تصدق علاقاتُه كلُّها، والمنفيُّ لا تجتمع؛ وما ليس خبرًا لا يقتضي شيئًا. -/
def Sidq (I : Alaqa → Prop) : Qiraa → Prop
  | .khabar .muthbat _ l => ∀ a ∈ l, I a
  | .khabar .manfi _ l => ¬ ∀ a ∈ l, I a
  | _ => True

theorem mithl_iff {l l' : List Alaqa} : mithl l l' = true ↔ ∀ a, a ∈ l ↔ a ∈ l' := by
  simp only [mithl, Bool.and_eq_true, List.all_eq_true, List.contains_iff_mem]
  exact ⟨fun h a => ⟨h.1 a, h.2 a⟩, fun h => ⟨fun a => (h a).1, fun a => (h a).2⟩⟩

/-- الطلب: سببٌ واحدٌ في القراءات كلِّها. -/
theorem jamia_talab {rs : List Qiraa} {s : Sabab} : jamia rs = .laYudi s ↔ rs ≠ [] ∧ ∀ r ∈ rs, r = .talab s := by
  cases rs with
  | nil => simp [jamia]
  | cons r rs =>
    cases r with
    | kharij => simp [jamia]
    | talab s' =>
      simp only [jamia]
      split
      · rename_i h
        simp only [List.all_eq_true, beq_iff_eq] at h
        simp only [Hukm.laYudi.injEq, ne_eq, reduceCtorEq, not_false_eq_true, List.mem_cons, forall_eq_or_imp, Qiraa.talab.injEq, true_and]
        exact ⟨fun e => ⟨e, fun r hr => e ▸ h r hr⟩, fun e => e.1⟩
      · rename_i h
        simp only [List.all_eq_true, beq_iff_eq] at h
        simp only [reduceCtorEq, false_iff, ne_eq, not_false_eq_true, List.mem_cons, forall_eq_or_imp, Qiraa.talab.injEq, true_and, not_and]
        intro e; subst e; exact h
    | khabar q z l =>
      cases q <;> simp only [jamia] <;> split <;> try split
      all_goals simp

/-- **المثبت:** أوّلُ القراءات منقوصًا منه ما ليس في سائرها. -/
theorem jamia_muthbat {rs : List Qiraa} {z : Zaman} {c : List Alaqa} : jamia rs = .yudi .muthbat z c ↔
    ∃ l rs', rs = .khabar .muthbat z l :: rs' ∧ (∀ r ∈ rs', ∃ l', r = .khabar .muthbat z l') ∧
      c = (l.filter fun a => rs'.all fun x => (alaqatQ x).contains a) ∧ c ≠ [] := by
  cases rs with
  | nil => simp [jamia]
  | cons r rs =>
    cases r with
    | kharij => simp [jamia]
    | talab s' => simp only [jamia]; split <;> simp
    | khabar q z' l =>
      cases q with
      | manfi => simp only [jamia]; split <;> simp
      | muthbat =>
        simp only [jamia]
        split
        · rename_i h
          have h : ∀ r ∈ rs, ∃ l', r = .khabar .muthbat z' l' := by
            intro r hr
            have := List.all_eq_true.1 h r hr
            split at this
            · rename_i z'' l' ; exact ⟨l', by simp only [beq_iff_eq] at this; rw [this]⟩
            · simp at this
          split
          · rename_i hc
            simp only [reduceCtorEq, false_iff, not_exists, not_and]
            rintro l1 rs1 e _ rfl
            simp only [List.cons.injEq, Qiraa.khabar.injEq, true_and] at e
            obtain ⟨⟨_, rfl⟩, rfl⟩ := e
            exact fun h => h hc
          · rename_i hc
            simp only [Hukm.yudi.injEq, true_and]
            constructor
            · rintro ⟨rfl, rfl⟩
              exact ⟨l, rs, rfl, h, rfl, hc⟩
            · rintro ⟨l1, rs1, e, _, rfl, _⟩
              simp only [List.cons.injEq, Qiraa.khabar.injEq, true_and] at e
              obtain ⟨⟨rfl, rfl⟩, rfl⟩ := e
              exact ⟨rfl, rfl⟩
        · rename_i h
          simp only [reduceCtorEq, false_iff, not_exists, not_and]
          rintro l1 rs1 e h1 _
          simp only [List.cons.injEq, Qiraa.khabar.injEq, true_and] at e
          obtain ⟨⟨rfl, rfl⟩, rfl⟩ := e
          exact absurd (List.all_eq_true.2 fun r hr => by obtain ⟨l', rfl⟩ := h1 r hr; simp) h

/-- **ما في المودَع المثبت هو ما في كلّ قراءة، لا أزيدَ ولا أقلّ.** -/
theorem mem_jamia {rs : List Qiraa} {z : Zaman} {c : List Alaqa} (h : jamia rs = .yudi .muthbat z c) (a : Alaqa) :
    a ∈ c ↔ ∀ r ∈ rs, a ∈ alaqatQ r := by
  obtain ⟨l, rs', rfl, _, rfl, _⟩ := jamia_muthbat.1 h
  simp only [List.mem_filter, List.all_eq_true, List.contains_iff_mem, List.mem_cons, forall_eq_or_imp, alaqatQ]

/-- **المنفيّ:** تركيبٌ واحدٌ في القراءات كلِّها. -/
theorem jamia_manfi {rs : List Qiraa} {z : Zaman} {l : List Alaqa} : jamia rs = .yudi .manfi z l ↔
    ∃ rs', rs = .khabar .manfi z l :: rs' ∧ ∀ r ∈ rs', ∃ l', r = .khabar .manfi z l' ∧ ∀ a, a ∈ l ↔ a ∈ l' := by
  cases rs with
  | nil => simp [jamia]
  | cons r rs =>
    cases r with
    | kharij => simp [jamia]
    | talab s' => simp only [jamia]; split <;> simp
    | khabar q z' l1 =>
      cases q with
      | muthbat => simp only [jamia]; split <;> try split
                   all_goals simp
      | manfi =>
        simp only [jamia]
        split
        · rename_i h
          simp only [Hukm.yudi.injEq, true_and]
          constructor
          · rintro ⟨rfl, rfl⟩
            refine ⟨rs, rfl, fun r hr => ?_⟩
            have := List.all_eq_true.1 h r hr
            split at this
            · rename_i z'' l'
              simp only [Bool.and_eq_true, beq_iff_eq] at this
              exact ⟨l', by rw [this.1], mithl_iff.1 this.2⟩
            · simp at this
          · rintro ⟨rs1, e, _⟩
            simp only [List.cons.injEq, Qiraa.khabar.injEq, true_and] at e
            exact e.1
        · rename_i h
          simp only [reduceCtorEq, false_iff, not_exists, not_and]
          rintro rs1 e h1
          simp only [List.cons.injEq, Qiraa.khabar.injEq, true_and] at e
          obtain ⟨⟨rfl, rfl⟩, rfl⟩ := e
          exact absurd (List.all_eq_true.2 fun r hr => by obtain ⟨l', rfl, e⟩ := h1 r hr; simp [mithl_iff.2 e]) h

/-- **الدقّة: المودَعُ المثبتُ لازمُ اللفظ بعينه.** تُودَع العلاقةُ إذا وفقط إذا لزمت من صدق الجملة بأيّ قراءةٍ من قراءاتها، في كلّ تفسير. -/
theorem jamia_lazim {rs : List Qiraa} {z : Zaman} {c : List Alaqa} (h : jamia rs = .yudi .muthbat z c) (a : Alaqa) :
    a ∈ c ↔ ∀ I : Alaqa → Prop, (∃ r ∈ rs, Sidq I r) → I a := by
  rw [mem_jamia h]
  obtain ⟨l, rs', rfl, hrs, _, _⟩ := jamia_muthbat.1 h
  have kh : ∀ r ∈ Qiraa.khabar .muthbat z l :: rs', ∃ l', r = .khabar .muthbat z l' := by
    intro r hr
    rcases List.mem_cons.1 hr with rfl | hr
    · exact ⟨l, rfl⟩
    · exact hrs r hr
  constructor
  · rintro ha I ⟨r, hr, hs⟩
    obtain ⟨l', rfl⟩ := kh r hr
    exact hs a (ha _ hr)
  · intro ha r hr
    obtain ⟨l', rfl⟩ := kh r hr
    exact ha (· ∈ l') ⟨_, hr, fun b hb => hb⟩

/-- **والمنفيُّ نفيُ الاجتماع بعينه:** صدقُ الجملة بأيّ قراءةٍ هو ألّا تجتمع علاقاتُ التركيب. -/
theorem jamia_nafy {rs : List Qiraa} {z : Zaman} {l : List Alaqa} (h : jamia rs = .yudi .manfi z l) (I : Alaqa → Prop) :
    (∃ r ∈ rs, Sidq I r) ↔ ¬ ∀ a ∈ l, I a := by
  obtain ⟨rs', rfl, hrs⟩ := jamia_manfi.1 h
  constructor
  · rintro ⟨r, hr, hs⟩
    rcases List.mem_cons.1 hr with rfl | hr
    · exact hs
    · obtain ⟨l', rfl, e⟩ := hrs r hr
      exact fun ha => hs fun a ha' => ha a ((e a).2 ha')
  · exact fun hs => ⟨_, List.mem_cons_self, hs⟩

/-- **ولا ينفي المنفيُّ علاقةً بعينها:** إن كان في التركيب علاقتان مختلفتان فلا يلزم من صدقه انتفاءُ أيٍّ منهما. -/
theorem nafy_la_yuayyin {rs : List Qiraa} {z : Zaman} {l : List Alaqa} (h : jamia rs = .yudi .manfi z l) {a b : Alaqa} (hb : b ∈ l) (hab : a ≠ b) :
    ¬ ∀ I : Alaqa → Prop, (∃ r ∈ rs, Sidq I r) → ¬ I a := by
  intro hi
  refine hi (· = a) ((jamia_nafy h _).2 fun hl => hab (hl b hb).symm) rfl

/-- **ولا يفوت لازمٌ إلّا باختلاف الزمن:** ما يلزم من كلّ قراءةٍ فالقراءاتُ كلُّها مثبتةٌ وهو فيها؛ فإن اتّفق زمنُها أُودع. (وليس في القراءات نفيٌ لتركيبٍ
خالٍ: `baqiya_manfi`.) -/
theorem lazim_yudaa {rs : List Qiraa} (hne : rs ≠ []) (hm : ∀ z, .khabar .manfi z [] ∉ rs) {a : Alaqa}
    (h : ∀ I : Alaqa → Prop, (∃ r ∈ rs, Sidq I r) → I a) :
    (∀ r ∈ rs, ∃ z l, r = .khabar .muthbat z l ∧ a ∈ l) ∧
    ∀ z, (∀ r ∈ rs, ∃ l, r = .khabar .muthbat z l) → ∃ c, jamia rs = .yudi .muthbat z c ∧ a ∈ c := by
  have kull : ∀ r ∈ rs, ∃ z l, r = .khabar .muthbat z l ∧ a ∈ l := by
    intro r hr
    match r, hr with
    | .khabar .muthbat z l, hr => exact ⟨z, l, rfl, h (· ∈ l) ⟨_, hr, fun b hb => hb⟩⟩
    | .khabar .manfi z l, hr =>
      by_cases hl : l = []
      · subst hl
        exact absurd hr (hm z)
      · obtain ⟨b, hb⟩ := List.exists_mem_of_ne_nil l hl
        exact False.elim (h (fun _ => False) ⟨_, hr, fun ha => ha b hb⟩)
    | .talab s, hr => exact False.elim (h (fun _ => False) ⟨_, hr, trivial⟩)
    | .kharij, hr => exact False.elim (h (fun _ => False) ⟨_, hr, trivial⟩)
  refine ⟨kull, fun z hz => ?_⟩
  cases rs with
  | nil => exact absurd rfl hne
  | cons r rs =>
    obtain ⟨l, rfl⟩ := hz r List.mem_cons_self
    have ha : a ∈ l.filter fun a => rs.all fun x => (alaqatQ x).contains a := by
      simp only [List.mem_filter, List.all_eq_true, List.contains_iff_mem]
      refine ⟨?_, fun x hx => ?_⟩
      · obtain ⟨z', l', e, ha⟩ := kull _ List.mem_cons_self
        cases e; exact ha
      · obtain ⟨z', l', rfl, ha⟩ := kull x (List.mem_cons_of_mem _ hx)
        exact ha
    exact ⟨_, jamia_muthbat.2 ⟨l, rs, rfl, fun x hx => hz x (List.mem_cons_of_mem _ hx), rfl, List.ne_nil_of_mem ha⟩, ha⟩

/-! ## ٤. الترتيبُ والتكرارُ والزيادة -/

/-- الحكمان سواءٌ: بقوّةٍ وزمنٍ وعلاقاتٍ بأعيانها، أيًّا كان ترتيبُها وتكرارُها. -/
def Sawa : Hukm → Hukm → Prop
  | .yudi q z l, .yudi q' z' l' => q = q' ∧ z = z' ∧ ∀ a, a ∈ l ↔ a ∈ l'
  | .laYudi s, .laYudi s' => s = s'
  | .laHukm, .laHukm => True
  | _, _ => False

/-- **والحكمُ لا يتبع ترتيبَ القراءات ولا تكرارَها.** -/
theorem jamia_tartib {rs rs' : List Qiraa} (h : ∀ r, r ∈ rs ↔ r ∈ rs') : Sawa (jamia rs) (jamia rs') := by
  -- كلُّ حكمٍ غيرِ «لا حكم» لأحد المجموعتين له مثلُه للأخرى
  have naql : ∀ {rs rs' : List Qiraa}, (∀ r, r ∈ rs ↔ r ∈ rs') → jamia rs ≠ .laHukm → Sawa (jamia rs) (jamia rs') := by
    intro rs rs' h hn
    cases hj : jamia rs with
    | laHukm => exact absurd hj hn
    | laYudi s =>
      obtain ⟨hne, hs⟩ := jamia_talab.1 hj
      have : jamia rs' = .laYudi s := jamia_talab.2 ⟨by
        rintro rfl
        cases rs with
        | nil => exact hne rfl
        | cons r rs => exact absurd ((h r).1 List.mem_cons_self) List.not_mem_nil, fun r hr => hs r ((h r).2 hr)⟩
      rw [this]; rfl
    | yudi q z c =>
      cases q with
      | muthbat =>
        have hne : c ≠ [] := by obtain ⟨_, _, _, _, _, hc⟩ := jamia_muthbat.1 hj; exact hc
        obtain ⟨a, ha⟩ := List.exists_mem_of_ne_nil c hne
        have kh : ∀ r ∈ rs, ∃ l, r = .khabar .muthbat z l := by
          obtain ⟨l, rs1, rfl, hrs, _, _⟩ := jamia_muthbat.1 hj
          intro r hr
          rcases List.mem_cons.1 hr with rfl | hr
          · exact ⟨l, rfl⟩
          · exact hrs r hr
        have hne' : rs' ≠ [] := by
          rintro rfl
          cases rs with
          | nil => simp [jamia] at hj
          | cons r rs => exact absurd ((h r).1 List.mem_cons_self) List.not_mem_nil
        obtain ⟨c', hc', _⟩ := (lazim_yudaa hne' (fun z' hz' => by
            obtain ⟨l, e⟩ := kh _ ((h _).2 hz'); cases e) (a := a) (fun I ⟨r, hr, hs⟩ => (jamia_lazim hj a).1 ha I ⟨r, (h r).2 hr, hs⟩)).2 z
          (fun r hr => kh r ((h r).2 hr))
        rw [hc']
        refine ⟨rfl, rfl, fun b => ?_⟩
        rw [mem_jamia hj, mem_jamia hc']
        exact ⟨fun hb r hr => hb r ((h r).2 hr), fun hb r hr => hb r ((h r).1 hr)⟩
      | manfi =>
        obtain ⟨rs1, rfl, hrs⟩ := jamia_manfi.1 hj
        have kh : ∀ r ∈ rs', ∃ l', r = .khabar .manfi z l' ∧ ∀ a, a ∈ c ↔ a ∈ l' := by
          intro r hr
          rcases List.mem_cons.1 ((h r).2 hr) with rfl | hr
          · exact ⟨c, rfl, fun _ => Iff.rfl⟩
          · exact hrs r hr
        cases rs' with
        | nil => exact absurd ((h _).1 List.mem_cons_self) List.not_mem_nil
        | cons r' rs' =>
          obtain ⟨l', rfl, e⟩ := kh r' List.mem_cons_self
          have : jamia (.khabar .manfi z l' :: rs') = .yudi .manfi z l' := jamia_manfi.2 ⟨rs', rfl, fun r hr => by
            obtain ⟨l'', e1, e2⟩ := kh r (List.mem_cons_of_mem _ hr)
            exact ⟨l'', e1, fun a => (e a).symm.trans (e2 a)⟩⟩
          rw [this]
          exact ⟨rfl, rfl, e⟩
  by_cases h1 : jamia rs = .laHukm
  · by_cases h2 : jamia rs' = .laHukm
    · rw [h1, h2]; trivial
    · have := naql (fun r => (h r).symm) h2
      rw [h1] at this ⊢
      cases hj : jamia rs' <;> rw [hj] at this
      · exact this.elim
      · exact this.elim
      · trivial
  · exact naql h h1

/-- **وزيادةُ قراءةٍ لا تزيد المودَع:** ما أُودع على قراءاتٍ أودعه بعضُها إن خلت من غيره، وزيادة. -/
theorem jamia_tanqus {rs rs' : List Qiraa} (hne : rs ≠ []) (h : ∀ r ∈ rs, r ∈ rs') {z : Zaman} {c : List Alaqa}
    (hc : jamia rs' = .yudi .muthbat z c) : ∃ c', jamia rs = .yudi .muthbat z c' ∧ ∀ a ∈ c, a ∈ c' := by
  obtain ⟨l, rs1, e, hrs, _, hcn⟩ := jamia_muthbat.1 hc
  have kh : ∀ r ∈ rs, ∃ l, r = .khabar .muthbat z l := by
    intro r hr
    have := h r hr
    rw [e] at this
    rcases List.mem_cons.1 this with rfl | hr
    · exact ⟨l, rfl⟩
    · exact hrs r hr
  have tamm : ∀ a ∈ c, ∃ c', jamia rs = .yudi .muthbat z c' ∧ a ∈ c' := fun a ha =>
    (lazim_yudaa hne (fun z' hz' => by obtain ⟨l, e⟩ := kh _ hz'; cases e)
      (fun I ⟨r, hr, hs⟩ => (jamia_lazim hc a).1 ha I ⟨r, h r hr, hs⟩)).2 z kh
  obtain ⟨a, ha⟩ := List.exists_mem_of_ne_nil c hcn
  obtain ⟨c', hc', _⟩ := tamm a ha
  refine ⟨c', hc', fun b hb => ?_⟩
  obtain ⟨c'', hc'', hb'⟩ := tamm b hb
  rw [hc'] at hc''
  cases hc''
  exact hb'

/-! ## ٥. الحدثُ المودَع فعلٌ مولَّد -/

/-- وحدةُ فعلٍ مقروءةٌ من خلايا: مقطعٌ متّصلٌ منها، وهي فعلٌ من قراءات المولِّد لذلك المقطع. -/
def FilMin (s : List Nat) (k : Nat) (v : Wahda) : Prop :=
  v.khalaya <:+: s ∧ ∃ damir, ∃ f ∈ afal damir v.khalaya, v = filWahda v.khalaya k f

theorem filKalima_fil {d : Bool} {x : List Nat} {k : Nat} {p : Nat × Wahda} (h : p ∈ filKalima d x k) (hn : p.2.naw = .fil) :
    p.2.khalaya = x ∧ ∃ f ∈ afal d x, p.2 = filWahda x k f := by
  unfold filKalima at h
  split at h
  · simp only [List.mem_singleton] at h; subst h; cases hn
  · obtain ⟨f, hf, h⟩ := List.mem_flatMap.1 h
    replace hf := (List.mem_filter.1 hf).1
    split at h
    · simp only [List.mem_singleton] at h; subst h; cases hn
    · rcases List.mem_cons.1 h with rfl | h
      · exact ⟨rfl, f, hf, rfl⟩
      · split at h
        · simp only [List.mem_singleton] at h; subst h; cases hn
        · simp at h

theorem biDamir_infix {s : List Nat} {q : List Nat × List Nat × Feat} (h : q ∈ biDamir s) : q.1 <:+: s := by
  unfold biDamir at h
  obtain ⟨⟨p, ft⟩, _, h⟩ := List.mem_filterMap.1 h
  simp only at h
  split at h
  · simp only [Option.some.injEq] at h
    subst h
    exact (List.take_prefix _ _).isInfix
  · simp at h

theorem filDamir_fil {s : List Nat} {k : Nat} {p : Nat × List Wahda} (h : p ∈ filDamir s k) {v : Wahda} (hv : v ∈ p.2) (hn : v.naw = .fil) :
    FilMin s k v := by
  unfold filDamir at h
  rcases List.mem_append.1 h with h | h
  · obtain ⟨q, hq, rfl⟩ := List.mem_map.1 h
    simp only [List.mem_singleton] at hv
    subst hv
    obtain ⟨e, f, hf, h⟩ := filKalima_fil hq hn
    exact ⟨by rw [e]; exact List.infix_refl _, false, f, e.symm ▸ hf, e.symm ▸ h⟩
  · obtain ⟨⟨j, x, ft⟩, hj, h⟩ := List.mem_flatMap.1 h
    simp only at h
    split at h
    · simp at h
    · obtain ⟨q, hq, rfl⟩ := List.mem_map.1 h
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
      rcases hv with rfl | rfl
      · obtain ⟨e, f, hf, h⟩ := filKalima_fil hq hn
        exact ⟨by rw [e]; exact biDamir_infix hj, true, f, e.symm ▸ hf, e.symm ▸ h⟩
      · cases hn

theorem lamFil_fil {s : List Nat} {k : Nat} {p : Nat × List Wahda} (h : p ∈ lamFil s k) {v : Wahda} (hv : v ∈ p.2) (hn : v.naw = .fil) :
    FilMin s k v := by
  unfold lamFil at h
  split at h
  · rename_i c r
    split at h
    · obtain ⟨q, hq, rfl⟩ := List.mem_map.1 h
      rcases List.mem_cons.1 hv with rfl | hv
      · cases hn
      · obtain ⟨h1, h2⟩ := filDamir_fil (List.mem_filter.1 hq).1 hv hn
        exact ⟨h1.trans (List.suffix_cons _ _).isInfix, h2⟩
    · simp at h
  · simp at h

theorem ismDamir_naw {s : List Nat} {al : Bool} {k : Nat} {a : List Wahda} (h : a ∈ ismDamir s al k) {v : Wahda} (hv : v ∈ a) : v.naw ≠ .fil := by
  unfold ismDamir at h
  rcases List.mem_append.1 h with h | h
  · obtain ⟨q, _, rfl⟩ := List.mem_map.1 h
    simp only [List.mem_singleton] at hv; subst hv; simp [ismWahda]
  · obtain ⟨⟨j, p, ft⟩, _, h⟩ := List.mem_flatMap.1 h
    simp only at h
    split at h
    · split at h
      · obtain ⟨q, _, h⟩ := List.mem_flatMap.1 h
        obtain ⟨hs, _, rfl⟩ := List.mem_map.1 h
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
        rcases hv with rfl | rfl <;> simp [ismWahda, damir]
      · simp at h
    · rcases List.mem_append.1 h with h | h <;> obtain ⟨q, _, rfl⟩ := List.mem_map.1 h <;>
        (simp only [List.mem_cons, List.not_mem_nil, or_false] at hv; rcases hv with rfl | rfl <;> simp [ismWahda, damir])

theorem ismAlts_naw {s : List Nat} {al : Bool} {k : Nat} {a : List Wahda} (h : a ∈ ismAlts s al k) {v : Wahda} (hv : v ∈ a) : v.naw ≠ .fil := by
  unfold ismAlts at h
  rcases List.mem_append.1 h with h | h
  · exact ismDamir_naw h hv
  · split at h
    · exact ismDamir_naw h hv
    · simp at h

theorem jarrQiraat_naw {s : List Nat} {k : Nat} {a : List Wahda} (h : a ∈ jarrQiraat s k) {v : Wahda} (hv : v ∈ a) : v.naw ≠ .fil := by
  unfold jarrQiraat at h
  simp only [List.mem_append, List.mem_flatMap, List.mem_map] at h
  rcases h with h | ⟨⟨j, i⟩, _, ⟨p, ft⟩, _, rfl⟩
  · split at h
    · split at h
      · obtain ⟨q, hq, rfl⟩ := List.mem_map.1 h
        rcases List.mem_cons.1 hv with rfl | hv
        · simp
        · exact ismAlts_naw hq hv
      · simp at h
    · simp at h
  · simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
    rcases hv with rfl | rfl <;> simp [damir]

theorem hurufMufrada_naw : ∀ x ∈ hurufMufrada, x.2.1 ≠ .fil := by decide

theorem bilaRabitAlts_fil {s : List Nat} {al : Bool} {k : Nat} {lam : Bool} {p : Nat × List Wahda} (h : p ∈ bilaRabitAlts s al k lam)
    {v : Wahda} (hv : v ∈ p.2) (hn : v.naw = .fil) : FilMin s k v := by
  unfold bilaRabitAlts at h
  split at h
  · split at h
    · obtain ⟨a, ha, rfl⟩ := List.mem_map.1 h
      exact absurd hn (jarrQiraat_naw ha hv)
    · split at h
      · simp only [List.mem_singleton] at h; subst h
        simp only [List.mem_singleton] at hv; subst hv; cases hn
      · rcases List.mem_append.1 h with h | h
        · split at h
          · simp at h
          · rcases List.mem_append.1 h with h | h
            · exact filDamir_fil h hv hn
            · split at h
              · exact lamFil_fil h hv hn
              · simp at h
        · obtain ⟨a, ha, rfl⟩ := List.mem_map.1 h
          rcases List.mem_append.1 ha with ha | ha
          · exact absurd hn (jarrQiraat_naw ha hv)
          · exact absurd hn (ismAlts_naw ha hv)
  · obtain ⟨x, hx, rfl⟩ := List.mem_map.1 h
    simp only [List.mem_singleton] at hv; subst hv
    exact absurd hn (hurufMufrada_naw x (List.mem_filter.1 hx).1)

theorem kamila_fil {l : Lafz} {k : Nat} {s : List Nat} {p : Nat × List Wahda} (h : p ∈ kamila l k s)
    {v : Wahda} (hv : v ∈ p.2) (hn : v.naw = .fil) : FilMin s k v := by
  unfold kamila at h
  split at h
  · obtain ⟨a, ha, rfl⟩ := List.mem_map.1 h
    exact absurd hn (jarrQiraat_naw ha hv)
  · exact bilaRabitAlts_fil h hv hn

theorem bilaWasl_suffix (r : List Nat) : bilaWasl r <:+ r := by
  unfold bilaWasl
  split
  · split
    · exact List.suffix_cons _ _
    · exact List.suffix_refl _
  · exact List.suffix_refl _

theorem alaKitaba_fil {fiha : Bool} {l : Lafz} {k : Nat} {s : List Nat} {p : Nat × List Wahda} (h : p ∈ alaKitaba fiha l k s)
    {v : Wahda} (hv : v ∈ p.2) (hn : v.naw = .fil) : FilMin s k v := by
  unfold alaKitaba at h
  replace h := (List.mem_filter.1 h).1
  split at h
  · rename_i c r
    split at h
    · split at h
      · rcases List.mem_append.1 h with h | h
        · split at h
          · simp at h
          · exact kamila_fil h hv hn
        · obtain ⟨q, hq, rfl⟩ := List.mem_map.1 h
          rcases List.mem_cons.1 hv with rfl | hv
          · cases hn
          · obtain ⟨h1, h2⟩ := bilaRabitAlts_fil hq hv hn
            exact ⟨h1.trans ((bilaWasl_suffix r).trans (List.suffix_cons _ _)).isInfix, h2⟩
      · exact kamila_fil h hv hn
    · exact kamila_fil h hv hn
  · exact kamila_fil h hv hn

/-- الخلايا التي تُقرأ عليها الكلمة: خلاياها، أو بآخرها قبل أن يُحرَّك لالتقاء الساكنين. -/
def suwarKalima (l : Lafz) : List (List Nat) := l.w.khalaya :: (qablTahrik l.w.khalaya).map (·.2)

theorem qiraatKalima_fil {l : Lafz} {k : Nat} {w : Siyaq} {p : Nat × List Wahda} (h : p ∈ qiraatKalima l k w)
    {v : Wahda} (hv : v ∈ p.2) (hn : v.naw = .fil) : ∃ s ∈ suwarKalima l, FilMin s k v := by
  unfold qiraatKalima at h
  rcases List.mem_append.1 (List.mem_filter.1 h).1 with h | h
  · exact ⟨_, List.mem_cons_self, alaKitaba_fil h hv hn⟩
  · obtain ⟨q, hq, h⟩ := List.mem_flatMap.1 h
    split at hq
    · exact ⟨q.2, List.mem_cons_of_mem _ (List.mem_map.2 ⟨q, hq, rfl⟩), alaKitaba_fil (List.mem_filter.1 h).1 hv hn⟩
    · simp at hq

/-- كلُّ ما في `z'` من `j` بوحداته. -/
def MinHu (j z : List (Nat × List Wahda)) : Prop := ∀ p ∈ z, ∃ q ∈ j, p.2 = q.2

theorem MinHu.tasfiya {j z : List (Nat × List Wahda)} (h : MinHu j z) (f : Nat × List Wahda → Bool) : MinHu j (z.filter f) :=
  fun p hp => h p (List.mem_filter.1 hp).1

theorem MinHu.zid {j z : List (Nat × List Wahda)} (h : MinHu j z) (c : List (Nat × List Wahda) → Bool) (f : Nat × List Wahda → Bool) :
    MinHu j (zid c f z) := by
  intro p hp
  unfold IdaaNass.zid at hp
  split at hp
  · obtain ⟨q, hq, rfl⟩ := List.mem_map.1 hp
    exact h q hq
  · exact h p hp

theorem muwazana_min {fi : Bool} {j : List (Nat × List Wahda)} {p : Nat × List Wahda} (h : p ∈ muwazana fi j) : ∃ q ∈ j, p.2 = q.2 := by
  revert p
  change MinHu j (muwazana fi j)
  unfold muwazana
  extract_lets mashhud mudari z1 z2 z3 z4 z5 z6 z7 z8 z9 z10 z11 z12 z13 z14 z15 sifr
  have h1 : MinHu j z1 := by
    refine MinHu.tasfiya (fun p hp => ?_) _
    obtain ⟨q, hq, rfl⟩ := List.mem_map.1 (List.mem_eraseDups.1 hp)
    exact ⟨q, hq, rfl⟩
  have h4 : MinHu j z4 := ((h1.zid _ _).zid _ _).zid _ _
  have h5 : MinHu j z5 := by
    change MinHu j (if _ then _ else _)
    split
    · exact h4.tasfiya _
    · exact h4
  have h13 : MinHu j z13 := (((((((h5.zid _ _).zid _ _).zid _ _).zid _ _).zid _ _).zid _ _).zid _ _).zid _ _
  have h15 : MinHu j z15 := (h13.zid _ _).zid _ _
  split
  · exact h15
  · exact h15.tasfiya _

theorem badail_fil {l : Lafz} {k : Nat} {w : Siyaq} {p : Nat × List Wahda} (h : p ∈ badail l k w)
    {v : Wahda} (hv : v ∈ p.2) (hn : v.naw = .fil) : ∃ s ∈ suwarKalima l, FilMin s k v := by
  revert h
  unfold badail
  extract_lets j z1 z2 ism z3
  intro h
  obtain ⟨p', hp', rfl⟩ := List.mem_map.1 h
  obtain ⟨v', hv', rfl⟩ := List.mem_map.1 hv
  have asl : ∀ p ∈ z1, ∀ v ∈ p.2, v.naw = .fil → ∃ s ∈ suwarKalima l, FilMin s k v := by
    intro p hp v hv hn
    obtain ⟨q, hq, e⟩ := muwazana_min hp
    exact qiraatKalima_fil hq (e ▸ hv) hn
  have h2 : ∀ p ∈ z2, ∀ v ∈ p.2, v.naw = .fil → ∃ s ∈ suwarKalima l, FilMin s k v := by
    intro p hp v hv hn
    change p ∈ (if _ then _ else _) at hp
    split at hp
    · rcases List.mem_append.1 hp with hp | hp
      · exact asl p hp v hv hn
      · simp only [List.mem_singleton] at hp; subst hp
        simp only [List.mem_singleton] at hv; subst hv; cases hn
    · split at hp
      · rcases List.mem_append.1 hp with hp | hp
        · exact asl p hp v hv hn
        · simp only [List.mem_singleton] at hp; subst hp
          simp only [majhula, List.mem_singleton] at hv; subst hv; cases hn
      · exact asl p hp v hv hn
  have h3 : ∀ p ∈ z3, ∀ v ∈ p.2, v.naw = .fil → ∃ s ∈ suwarKalima l, FilMin s k v := by
    intro p hp v hv hn
    change p ∈ (if _ then _ else _) at hp
    split at hp
    · exact h2 p hp v hv hn
    · split at hp
      · rcases List.mem_append.1 hp with hp | hp
        · exact h2 p hp v hv hn
        · simp only [List.mem_singleton] at hp; subst hp
          simp only [majhula, List.mem_singleton] at hv; subst hv; cases hn
      · exact h2 p hp v hv hn
  obtain ⟨s, hs, h1, d, f, hf, e⟩ := h3 p' hp' v' hv' hn
  exact ⟨s, hs, h1, d, f, hf, by rw [e]; rfl⟩

theorem jumal_mawdi : ∀ (qabl : Option (List Nat)) (ws : List Lafz) (k : Nat), ∀ p ∈ jumal qabl ws k, ∀ v ∈ p.2, k ≤ v.kalima ∧
    ∃ l, ws[v.kalima - k]? = some l ∧ ∃ w, ∃ q ∈ badail l v.kalima w, v ∈ q.2
  | _, [], k, p, hp, v, hv => by simp only [jumal, List.mem_singleton] at hp; subst hp; simp at hv
  | _, l :: r, k, p, hp, v, hv => by
    simp only [jumal, List.mem_flatMap, List.mem_map] at hp
    obtain ⟨⟨b, a⟩, ha, ⟨c, x⟩, hx, rfl⟩ := hp
    rcases List.mem_append.1 hv with hv | hv
    · have e := badail_raqm ha v hv
      exact ⟨by omega, l, by simp [e], _, _, e.symm ▸ ha, hv⟩
    · obtain ⟨h1, l', h2, h3⟩ := jumal_mawdi _ r (k + 1) (c, x) hx v hv
      refine ⟨by omega, l', ?_, h3⟩
      have : v.kalima - k = (v.kalima - (k + 1)) + 1 := by omega
      rw [this, List.getElem?_cons_succ]
      exact h2

theorem bunyaAux_fil : ∀ (b : Bunya) (ws : List Wahda) (b' : Bunya), bunyaAux b ws = some b' →
    ∀ v, b'.fil = some v → b.fil = some v ∨ v.naw = .fil := by
  intro b ws
  fun_induction bunyaAux b ws <;> intro b' h v hv
  all_goals first
    | (simp only [Option.some.injEq] at h; subst h; exact .inl hv)
    | exact absurd h (by simp)
    | (rename_i ih; have := ih b' h v hv; simp_all; done)
    | (rename_i ih; have := ih b' h v hv; grind)

theorem bunya_fil {ws : List Wahda} {b : Bunya} (h : bunya ws = some b) {v : Wahda} (hv : b.fil = some v) : v ∈ ws ∧ v.naw = .fil := by
  refine ⟨bunya_ahad h v (by simp [ahad, hv]), ?_⟩
  unfold bunya at h
  rcases bunyaAux_fil _ _ _ h v hv with h | h
  · simp at h
  · exact h

theorem buna_fil {ws : List Wahda} {b : Bunya} (h : b ∈ buna ws) {v : Wahda} (hv : b.fil = some v) : v ∈ ws ∧ v.naw = .fil := by
  obtain ⟨b', hb, e, _⟩ := buna_min h
  exact bunya_fil hb (e ▸ hv)

/-! ## ٦. السندُ من الكلمات إلى الحكم -/

/-- **كلُّ حدثٍ في قراءةٍ باقيةٍ فعلٌ مولَّد:** الكلمةُ برقمه في النسخة المقروءة، ومقطعٌ متّصلٌ من خلاياها، وفعلٌ يولّد الجدولُ المختومُ ذلك المقطعَ بكلّ جذرٍ من جذوره. -/
theorem hadath_muwallad {ws : List Lafz} {r : Qiraa} (h : r ∈ baqiya ws) {k : Nat} (hk : .hadath k ∈ alaqatQ r) :
    ∃ n ∈ nusakh ws, ∃ l, (kalimatNuskha n)[k - (n.izaha + 1)]? = some l ∧ ∃ s ∈ suwarKalima l, ∃ x, x <:+: s ∧
      ∃ damir, ∃ f ∈ afal damir x, Muwallad damir x f := by
  match r, hk with
  | .khabar q z l, hk =>
    obtain ⟨n, hn, p, hp, h1, _⟩ := baqiya_nazar h
    obtain ⟨b, hb, m, _, h2⟩ := nazar_khabar h1
    rcases (nazarMurashshah_khabar h2).2 with ⟨v, hv, _, _, _, rfl⟩ | ⟨_, _, _, _, ⟨u, _, rfl⟩ | ⟨u, x, _, rfl⟩⟩
    · have hkv : k = raqm n.izaha v := by
        simp only [alaqatQ, alaqatFil, List.mem_cons, List.mem_append, Alaqa.hadath.injEq] at hk
        rcases hk with rfl | (hk | hk) | hk
        · rfl
        · split at hk
          · split at hk <;> simp at hk
          · split at hk
            · split at hk <;> simp at hk
            · simp at hk
        · obtain ⟨u, _, e⟩ := List.mem_map.1 hk
          split at e <;> cases e
        · obtain ⟨s, _, e⟩ := List.mem_map.1 hk
          cases e
      obtain ⟨hv1, hv2⟩ := buna_fil hb hv
      obtain ⟨_, l, hl, w, q, hq, hvq⟩ := jumal_mawdi _ _ _ _ hp v hv1
      obtain ⟨s, hs, h3, d, f, hf, _⟩ := badail_fil hq hvq hv2
      refine ⟨n, hn, l, ?_, s, hs, _, h3, d, f, hf, afal_muwallad hf⟩
      rw [hkv]
      simpa [raqm] using hl
    · obtain ⟨s, _, e⟩ := List.mem_map.1 hk
      cases e
    · simp only [alaqatQ, alaqatIsm, List.mem_cons, reduceCtorEq, false_or] at hk
      obtain ⟨s, _, e⟩ := List.mem_map.1 hk
      cases e

/-- علاقاتُ الجملة الفعليّة فيها غيرُ الحدث: فاعلٌ أو نائبٌ، أو مجرورٌ حيث يُحتمل أنّه هو النائب. -/
theorem alaqatFil_ghayr (iz : Nat) (b : Bunya) (v : Wahda) (fl : Option Wahda) :
    ∃ x ∈ alaqatFil iz b v fl, x ≠ .hadath (raqm iz v) := by
  unfold alaqatFil
  cases b.anasir.find? fun u => some u.1 == fl with
  | some u =>
    refine ⟨if majhulFil v then .naibuhu (dhikrU iz u) else .minhu (dhikrU iz u), by simp, ?_⟩
    split <;> simp
  | none =>
    by_cases hm : majhulFil v = true
    · by_cases hs : (v.sima.2.2.1 == (3, 0, 0) && !b.shibh.isEmpty) = true
      · cases hsh : b.shibh with
        | nil => simp [hsh] at hs
        | cons s ss => exact ⟨.biharf (s.1.saff.getD 0) (dhikrU iz (s.2.1, s.2.2)), by simp [alaqatShibh, hsh], by simp⟩
      · exact ⟨.naibuhu (.damir (shakhsOf v)), by simp [hm, hs], by simp⟩
    · exact ⟨.minhu (.damir (shakhsOf v)), by simp [hm], by simp⟩

/-- **والمنفيُّ في القراءات الباقية تركيبٌ من علاقتين مختلفتين على الأقلّ.** -/
theorem baqiya_manfi {ws : List Lafz} {z : Zaman} {l : List Alaqa} (h : .khabar .manfi z l ∈ baqiya ws) : ∃ a ∈ l, ∃ b ∈ l, a ≠ b := by
  obtain ⟨n, _, p, _, h1, _⟩ := baqiya_nazar h
  obtain ⟨b, _, m, _, h2⟩ := nazar_khabar h1
  rcases (nazarMurashshah_khabar h2).2 with ⟨v, _, _, _, _, rfl⟩ | ⟨_, _, h, _⟩
  · obtain ⟨x, hx, hne⟩ := alaqatFil_ghayr n.izaha b v (failZahir m)
    exact ⟨x, hx, .hadath (raqm n.izaha v), by simp [alaqatFil], hne⟩
  · cases h

/-! ## ٧. من نصّ الجملة -/

/-- الجملةُ تودِع إذا وفقط إذا لم يُخرجها أوّلُها من الخبر، وقُرئت كلماتُها كلُّها، وكان جمعُ قراءاتها الباقية إيداعًا. -/
theorem idaa_yudi {t : List Char} {q : Quwwa} {z : Zaman} {l : List Alaqa} : idaa t = .yudi q z l ↔
    sababAwwal (awwalKhalaya t) = none ∧ maqrua t = true ∧ jamia (baqiya (alfaz t)) = .yudi q z l := by
  unfold idaa
  cases sababAwwal (awwalKhalaya t) with
  | some s => simp
  | none =>
    cases maqrua t with
    | false => simp
    | true =>
      simp only [ite_true, true_and, idaaKalimat]
      cases hb : baqiya (alfaz t) with
      | nil => simp only [jamia, reduceCtorEq, iff_false]; split <;> simp
      | cons r rs => rfl

/-- كلماتُ الجملة المقروءة كلُّها بعدد كلمات نصّها. -/
theorem alfaz_tul {t : List Char} (h : maqrua t = true) : (alfaz t).length = (Nizam.Silsila.kalimatM t).length := by
  have key : ∀ ks : List Nizam.Silsila.KalimaM, (∀ k ∈ ks, Nizam.Silsila.qariOk (qiraaKalima k.w) = true) →
      (ks.filterMap fun k => match qiraaKalima k.w with
        | .ok q => some (⟨Nizam.Silsila.kalimaDal q, fihiTanwin k.w, (fihiAl k.w).1, (fihiAl k.w).2, k.w.getLast? == some 'ى', k.w.contains 'ة'⟩ : Lafz)
        | .error _ => none).length = ks.length := by
    intro ks
    induction ks with
    | nil => intro _; rfl
    | cons k ks ih =>
      intro hk
      have h1 := hk k List.mem_cons_self
      have h2 := ih fun x hx => hk x (List.mem_cons_of_mem _ hx)
      cases hq : qiraaKalima k.w with
      | error e => rw [hq] at h1; simp [Nizam.Silsila.qariOk] at h1
      | ok q => simp only [List.filterMap_cons, hq, List.length_cons, h2]
  exact key _ (List.all_eq_true.1 h)

/-- **كلُّ رقمٍ في المودَع رقمُ كلمةٍ من نصّ الجملة.** -/
theorem idaa_arqam {t : List Char} {q : Quwwa} {z : Zaman} {l : List Alaqa} (h : idaa t = .yudi q z l) :
    ∀ a ∈ l, ∀ k ∈ arqam a, 1 ≤ k ∧ k ≤ (Nizam.Silsila.kalimatM t).length := by
  obtain ⟨_, hm, hj⟩ := idaa_yudi.1 h
  intro a ha k hk
  rw [← alfaz_tul hm]
  have : ∃ r ∈ baqiya (alfaz t), a ∈ alaqatQ r := by
    cases q with
    | muthbat =>
      obtain ⟨l', rs, e, _, _, _⟩ := jamia_muthbat.1 hj
      exact ⟨_, e ▸ List.mem_cons_self, (mem_jamia hj a).1 ha _ (e ▸ List.mem_cons_self)⟩
    | manfi =>
      obtain ⟨rs, e, _⟩ := jamia_manfi.1 hj
      exact ⟨.khabar .manfi z l, e ▸ List.mem_cons_self, ha⟩
  obtain ⟨r, hr, ha⟩ := this
  exact arqam_baqiya hr a ha k hk

/-- **صدقُ الجملة في تفسيرٍ للعلاقات:** أن تصدق قراءةٌ من قراءاتها الباقية. -/
def SidqNass (I : Alaqa → Prop) (t : List Char) : Prop := ∃ r ∈ baqiya (alfaz t), Sidq I r

/-- **الدقّة:** ما تودِعه الجملةُ مثبتًا هو ما يلزم من صدقها بأيّ قراءة، لا أزيدَ ولا أقلّ. -/
theorem idaa_lazim {t : List Char} {z : Zaman} {l : List Alaqa} (h : idaa t = .yudi .muthbat z l) (a : Alaqa) :
    a ∈ l ↔ ∀ I : Alaqa → Prop, SidqNass I t → I a := jamia_lazim (idaa_yudi.1 h).2.2 a

/-- **ولا يفوت لازم:** ما يلزم من صدق الجملة بأيّ قراءةٍ تودِعه، إن اتّفق زمنُ قراءاتها الباقية. -/
theorem idaa_tamm {t : List Char} (h1 : sababAwwal (awwalKhalaya t) = none) (h2 : maqrua t = true)
    (hne : baqiya (alfaz t) ≠ []) {a : Alaqa} (h : ∀ I : Alaqa → Prop, SidqNass I t → I a) {z : Zaman}
    (hz : ∀ r ∈ baqiya (alfaz t), ∃ l, r = .khabar .muthbat z l) : ∃ l, idaa t = .yudi .muthbat z l ∧ a ∈ l := by
  obtain ⟨c, hc, ha⟩ := (lazim_yudaa hne (fun z' hz' => by
    obtain ⟨_, hx, _⟩ := baqiya_manfi hz'
    cases hx) h).2 z hz
  exact ⟨c, idaa_yudi.2 ⟨h1, h2, hc⟩, ha⟩

/-- **والمنفيُّ:** صدقُ الجملة ألّا تجتمع العلاقات، ولا يلزم منه انتفاءُ علاقةٍ بعينها، ولا ثبوتُها. -/
theorem idaa_nafy {t : List Char} {z : Zaman} {l : List Alaqa} (h : idaa t = .yudi .manfi z l) :
    (∀ I : Alaqa → Prop, SidqNass I t ↔ ¬ ∀ a ∈ l, I a) ∧
    ∀ a, (¬ ∀ I : Alaqa → Prop, SidqNass I t → ¬ I a) ∧ ¬ ∀ I : Alaqa → Prop, SidqNass I t → I a := by
  have hj := (idaa_yudi.1 h).2.2
  have hs : ∀ I : Alaqa → Prop, SidqNass I t ↔ ¬ ∀ a ∈ l, I a := jamia_nafy hj
  obtain ⟨rs, e, _⟩ := jamia_manfi.1 hj
  obtain ⟨x, hx, y, hy, hxy⟩ := baqiya_manfi (e ▸ List.mem_cons_self : .khabar .manfi z l ∈ baqiya (alfaz t))
  refine ⟨hs, fun a => ⟨fun hi => ?_, fun hi => ?_⟩⟩
  · refine hi (· = a) ((hs _).2 fun hl => hxy ((hl x hx).trans (hl y hy).symm)) rfl
  · exact hi (fun _ => False) ((hs _).2 fun hl => hl x hx)

/-- **وكلُّ حدثٍ مودَعٍ فعلٌ مولَّد من نصّ الجملة.** -/
theorem idaa_hadath {t : List Char} {q : Quwwa} {z : Zaman} {l : List Alaqa} (h : idaa t = .yudi q z l) {k : Nat} (hk : .hadath k ∈ l) :
    ∃ n ∈ nusakh (alfaz t), ∃ w, (kalimatNuskha n)[k - (n.izaha + 1)]? = some w ∧ ∃ s ∈ suwarKalima w, ∃ x, x <:+: s ∧
      ∃ damir, ∃ f ∈ afal damir x, Muwallad damir x f := by
  have hj := (idaa_yudi.1 h).2.2
  cases q with
  | muthbat =>
    obtain ⟨l', rs, e, _, _, _⟩ := jamia_muthbat.1 hj
    have hr : Qiraa.khabar .muthbat z l' ∈ baqiya (alfaz t) := e ▸ List.mem_cons_self
    exact hadath_muwallad hr ((mem_jamia hj _).1 hk _ hr)
  | manfi =>
    obtain ⟨rs, e, _⟩ := jamia_manfi.1 hj
    exact hadath_muwallad (e ▸ List.mem_cons_self : Qiraa.khabar .manfi z l ∈ baqiya (alfaz t)) hk

/-- المودَعُ لا يخلو. -/
theorem idaa_la_yakhlu {t : List Char} {q : Quwwa} {z : Zaman} {l : List Alaqa} (h : idaa t = .yudi q z l) : l ≠ [] := by
  have hj := (idaa_yudi.1 h).2.2
  cases q with
  | muthbat => obtain ⟨_, _, _, _, _, hc⟩ := jamia_muthbat.1 hj; exact hc
  | manfi =>
    obtain ⟨rs, e, _⟩ := jamia_manfi.1 hj
    obtain ⟨a, ha, _⟩ := baqiya_manfi (e ▸ List.mem_cons_self : .khabar .manfi z l ∈ baqiya (alfaz t))
    exact List.ne_nil_of_mem ha

/-! ## ٨. ما تركه حكمُ الإعراب من حكم المحرّك -/

/-- **حكمُ المحرّك على المرشَّح حكمُ التركيب الصوتيّ في الوصل مضمومًا إلى حكم الإعراب.** -/
theorem hukmM_tafsil (ws : List Kalima) (m : Murashshah) :
    hukmM ws m = Jisr.Utur.damm (Jisr.Utur.hukmTarkib (rakkib (idgham ws))) (hukmIrab m) := rfl

end Nizam.IdaaNass
