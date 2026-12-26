import Nizam.Phi
import Dal.Qanun

/-!
# الجبرُ التدريجيُّ المرخَّص على طبقات SLGE

**الطلب** (رسالةُ المالك 2026-12-22، 05:15 بتوقيت عمّان؛ لفظُها ووقتُها من ملخّص الجلسة بعد ضغطها):
«… ونحتاج ابتكارات لتطوير المسار تنفيذي يجمع الشبكة العصبية الكاملة والجبر وشجرة المعرفة ومراجعة الحكم. وابتكر جبر تدريجيا مرخصا في كل طبقات  slge».
والتصميمُ قرارُ البنّاء، والتحليلُ في `hawkama/الجبر_التدريجي.md`.

## البنية

السلّمُ (`Sullam`) طبقاتٌ مرقّمةٌ من الصفر: لكلّ طبقةٍ قانونُها الثلاثيّ (`Nizam.Phi.K3`: مرخَّص/ممتنع/لا حكم)، ولكلّ وحدةٍ
فوق الأولى أجزاؤها من الطبقة التي تحتها **مباشرةً**. والترخيصُ (`rukhsa`): في الأولى قانونُها، وفيما فوقها قانونُها مربوطًا
(`K3.wa`) بترخيص أجزائها كلِّها (`kull`)؛ والأجزاءُ الخالية «لا حكم».

## ما يُبرهَن لكلّ سلّم

- `rukhsa_P_iff`: الوحدةُ مرخَّصةٌ إذا وفقط إذا رخّصها قانونُ طبقتها، ولها أجزاء، وكلُّها مرخَّصةٌ في الطبقة التي تحتها.
- `rukhsa_N_iff`: ممتنعةٌ إذا وفقط إذا منعها قانونُها أو امتنع جزء.
- `bila_ajza`: لا ترخيصَ بلا أجزاء، وما لا يمنعه قانونُه منها «لا حكم».
- `nazil_murakhkhas` (**لا قفز**): المرخَّصةُ في الطبقة n + k لها في الطبقة n أجزاءٌ غيرُ خالية، كلُّها مرخَّصة.
- `nazil_mani` (**المنعُ يصعد**): جزءٌ ممتنعٌ في أيّ طبقةٍ تحتها يمنعها.
- `rukhsa_mahalli`: لا أثرَ لقانونٍ فوق الطبقة ولا لأجزاءٍ فوقها في ترخيصها.
- `mem_qubul`، `qubul_salim`، `qubul_tartib`، `qubul_juz` (**المقترِحُ لا يرخّص**): ما يُقبل من قائمةٍ يقترحها أيُّ مقترِح
  (شبكةٌ أو غيرُها) هو ما فيها من المرخَّص، لا يزيد عليه، وترتيبُ المقترَح لا يغيّر المقبول إلّا ترتيبًا.
- **ولكلّ حدودٍ** (`H : Nat → Bool` وطولٍ L، لا على سلّمٍ بعينه)، `lasq_galois`، `lasq_lasq`، `lasq_akhshan` (**حدودُ الشاهد**): لصقُ
  مقطعٍ مقترَحٍ بأقرب الحدود إغلاقٌ (صلةُ غالوا: المقطعُ المحدودُ بحدّين، وأيمنُهما لا يجاوز L، يحوي الشاهدَ إذا وفقط إذا حوى لصقَه)،
  واللصقُ ثابتٌ إذا أُعيد، والحدودُ التي لا تقطع إلّا حيث تقطع الدنيا لصقُها يحوي لصقَ الدنيا (وفي الأخيرين فرضُ b ≤ L).

## على سلّم SLGE (`slge`: الدرجاتُ الخمس في `SLGE.Ladder`)

0 المخرجُ ورتبةُ الحامل فيه، 1 الخانة (الحاملُ والحالة)، 2 المقطع، 3 الكلمة، 4 الجملة. **وقوانينُ الطبقات كلُّها من SLGE:**
المخرجُ صحيحٌ في جدول المخارج (`SLGE.makharijSizes`)؛ والخانةُ حاملُها دون 29 وحالتُها دون 4؛ والمقطعُ صحيحٌ بالترميز (`SLGE.Valid`)
والألفُ فيه لا فاتحٌ ولا مُغلِق (`SLGE.Law.AlifOK`)؛ والكلمةُ يقبلها قانونُ الوقف عند المالك على سلسلة خلاياها (`Fwaqf` على حال
`run` من الصفر: حقلا آلته `Mword`)؛ والجملةُ يقبلها قانونُه على سلسلتها والحدُّ بين كلماتها 116 (حقلا آلته `Msent`). والأجزاء:
الخانةُ ← مخرجُ حاملها (`SLGE.carrierDec`)، والمقطعُ ← خاناتُه (`SLGE.cellsOf`)، والكلمةُ ← مقاطعُها، والجملةُ ← كلماتُها.

- `rukhsa_khaliya`، `rukhsa_maqta`، `rukhsa_kalima`، `rukhsa_jumla`: الترخيصُ في كلّ درجةٍ بشرطها.
- `kalimat_min_jumla` (**القانونُ الأعلى يستلزم قوانينَ أجزائه**): إن لم تخلُ كلمةٌ من الجملة وصحّ كلُّ مقطعٍ فيها بالترميز
  و`AlifOK`، فما يقبله قانونُ الجملة منها (من أيّ حالٍ بدأ) يقبل قانونُ الكلمة كلَّ كلمةٍ فيها؛ ومنه `rukhsa_jumla_ValidS`: الجملةُ مرخَّصةٌ إذا وفقط إذا قبلها قانونُ الجملة ولم تخلُ وصحّت بـ `SLGE.Law.ValidS`.
- **بإزاء آلتَي المالك:** `kalima_salima`/`jumla_salima` (المرخَّصُ تقبله الآلة: `Mword.Lic`، `Msent.Lic`)، و`kalima_tamma`/`jumla_tamma`
  (كلُّ سلسلةٍ تقبلها الآلةُ سلسلةُ وحدةٍ مرخَّصة)، و`muqtarah_kalima`/`muqtarah_jumla` (والوحدةُ المرخَّصةُ بسلسلتها واحدة).
- `qatta_rukhsa`: ما يقطّعه القارئ (`Dal.qatta`) مرخَّصٌ إذا وفقط إذا قبل قانونُ الوقف سلسلتَه؛ و`muqtarah_huwa_qatta`: تقطيعٌ مقترَحٌ
  مرخَّصٌ يطابق السلسلةَ هو تقطيعُ القارئ بعينه.
- `thunaiya`: **طبقاتُ الدالّ ثنائيّة** — لا «لا حكم» في سلّم SLGE: كلُّ وحدةٍ فيه مرخَّصةٌ أو ممتنعة.

## الوسم

67 مبرهنة، مسلّماتُها من الثلاث (`#print axioms` في Audit.lean)، بالمعيار الموحَّد في `Nizam/Asas.lean`:
- 46 لكلّ.
- 13 تعريفيّة: `wa_ne_U`، `wujud`، `ghayr_khali`، `bila_ajza`، `mem_qubul`، `sylOK_iff`، `qanun_makhraj`، `qanun_khaliya`، `qanun_maqta`،
  `qanun_kalima`، `qanun_jumla`، `ite_P`، `cellsOf_ras`.
- 6 على الشاهد (decide): `shahid_lasq`، `kalimaOK_nil`، `jumlaOK_nil`، `shahid_slge`، `shahid_kalima`، `shahid_jumla`.
- 2 بالاستنفاد على مجالٍ منتهٍ (`decide +kernel` على كلّ خليّةٍ دون 116 وكلّ حالٍ دون 97)، خارجَ حرف المعيار: `delta_sifr`، `hadd_waqf`.

والقطعةُ بنيةٌ تحكم بقوانين المالك القائمة لا من مصدرٍ جديد، فعدُّها خارج الضابط المجمَّد (البند 2أ) قراءةُ البنّاء تنتظر إمضاءَ المالك.

**وحدُّه:**
- السلّمُ يحكم على ما يُعطى من الوحدات وأجزائها.
- قانونا الكلمة والجملة قانونا الوقف (لا الوصل) على السلسلة كما تُعطى، ولا يُنقص منها همزةُ وصلٍ ولا يُعرب آخر.
- الكلمةُ الخالية والجملةُ الخالية ممتنعتان بقانون المالك (حالُ البدء 0 لا يقبلها الوقف: `kalimaOK_nil`، `jumlaOK_nil`)؛ وفي السلّم العامّ
  ما لا أجزاءَ له «لا حكم» (`bila_ajza`)، فالثنائيّةُ (`thunaiya`) من قوانين SLGE لا من السلّم.
- طبقةُ المخرج لا تغيّر حكمًا: قانونُ الخانة يستلزمها (`rukhsa_khaliya`: حكمُ الخانة شرطُها وحده). وطبقةُ الخانة لا تغيّر حكمَ مقطع:
  قانونُ المقطع يستلزمها (`rukhsa_maqta`). وفي الأداة يخرج عمودا الخانات والمقاطع «مرخَّص» لكلّ كلمةٍ قطّعها القارئ، لأنّ `Dal.qatta` لا
  يُخرج إلّا مقاطعَ صحيحةً بـ`AlifOK` (`Dal/Qanun.lean`، تعريفُ `qatta`).
- حدودُ الطبقة في اللصق معطاةٌ لا تُقرأ من النصّ.
- المقترِحُ لا يُبنى هنا (الشبكةُ خارج Lean)، ولا سلسلةَ `Aql.Qaida.Iddia` لكلّ ترخيص.
- الجملةُ التي فيها كلمةٌ لا يقطّعها القارئ لا تُبنى وحدةً، فلا حكمَ عليها في الأداة (`jabr`).
- طبقاتُ الدالّ الخمس وحدها: طبقاتُ المدلول والتركيب والمقام في `SLGE/` (`Madlul`، `Category`، `Tarkib`، `Maqam`، وغيرُها) لم تُوصل بهذا السلّم.
-/

namespace Nizam.JabrTadriji

open Nizam.Phi.K3

/-! ## ١. ربطُ أحكام الأجزاء -/

/-- ربطُ أحكام الأجزاء: الخاليةُ «لا حكم»، وإلّا ربطُها بـ `K3.wa`. -/
def kull : List Phi.K3 → Phi.K3
  | [] => U
  | [x] => x
  | x :: y :: r => wa x (kull (y :: r))

theorem kull_P : ∀ l : List Phi.K3, kull l = P ↔ l ≠ [] ∧ ∀ x ∈ l, x = P
  | [] => by simp [kull]
  | [x] => by simp [kull]
  | x :: y :: r => by
      show wa x (kull (y :: r)) = P ↔ _
      rw [Phi.wa_P, kull_P (y :: r)]
      simp

theorem kull_N : ∀ l : List Phi.K3, kull l = N ↔ ∃ x ∈ l, x = N
  | [] => by simp [kull]
  | [x] => by simp [kull]
  | x :: y :: r => by
      show wa x (kull (y :: r)) = N ↔ _
      rw [Phi.wa_N, kull_N (y :: r)]
      constructor
      · rintro (h | ⟨z, hz, h⟩)
        · exact ⟨x, by simp, h⟩
        · exact ⟨z, by simp [hz], h⟩
      · rintro ⟨z, hz, h⟩
        rcases List.mem_cons.1 hz with rfl | hz
        · exact Or.inl h
        · exact Or.inr ⟨z, hz, h⟩

theorem wa_ne_U (x y : Phi.K3) (hx : x ≠ U) (hy : y ≠ U) : wa x y ≠ U := by
  cases x <;> cases y <;> simp [wa] at *

theorem kull_ne_U : ∀ l : List Phi.K3, l ≠ [] → (∀ x ∈ l, x ≠ U) → kull l ≠ U
  | [], h, _ => absurd rfl h
  | [x], _, h => h x (by simp)
  | x :: y :: r, _, h => by
      show wa x (kull (y :: r)) ≠ U
      exact wa_ne_U x _ (h x (by simp)) (kull_ne_U (y :: r) (by simp) (fun z hz => h z (by simp [hz])))

theorem wujud {α : Type} : ∀ {l : List α}, l ≠ [] → ∃ x, x ∈ l
  | [], h => absurd rfl h
  | a :: _, _ => ⟨a, by simp⟩

theorem ghayr_khali {α : Type} {a : α} {l : List α} (h : a ∈ l) : l ≠ [] := by
  rintro rfl; simp at h

/-! ## ٢. السلّم والترخيص -/

/-- **السلّم:** لكلّ طبقةٍ قانونُها، ولكلّ وحدةٍ فوق الأولى أجزاؤها من الطبقة التي تحتها مباشرةً. -/
structure Sullam (W : Nat → Type) where
  qanun : (n : Nat) → W n → Phi.K3
  ajza : (n : Nat) → W (n + 1) → List (W n)

variable {W : Nat → Type}

/-- **الترخيصُ المتدرّج:** في الأولى قانونُها، وفيما فوقها قانونُها مربوطًا بترخيص أجزائها كلِّها. -/
def rukhsa (S : Sullam W) : (n : Nat) → W n → Phi.K3
  | 0, u => S.qanun 0 u
  | n + 1, u => wa (S.qanun (n + 1) u) (kull ((S.ajza n u).map (rukhsa S n)))

theorem rukhsa_P_iff (S : Sullam W) (n : Nat) (u : W (n + 1)) :
    rukhsa S (n + 1) u = P ↔
      S.qanun (n + 1) u = P ∧ S.ajza n u ≠ [] ∧ ∀ v ∈ S.ajza n u, rukhsa S n v = P := by
  show wa _ _ = P ↔ _
  rw [Phi.wa_P, kull_P]
  simp

theorem rukhsa_N_iff (S : Sullam W) (n : Nat) (u : W (n + 1)) :
    rukhsa S (n + 1) u = N ↔ S.qanun (n + 1) u = N ∨ ∃ v ∈ S.ajza n u, rukhsa S n v = N := by
  show wa _ _ = N ↔ _
  rw [Phi.wa_N, kull_N]
  simp

/-- **الغيابُ ليس امتناعًا:** وحدةٌ بلا أجزاءٍ لا تُرخَّص، وإن لم يمنعها قانونُها فهي «لا حكم». -/
theorem bila_ajza (S : Sullam W) (n : Nat) (u : W (n + 1)) (h : S.ajza n u = []) :
    rukhsa S (n + 1) u ≠ P ∧ (S.qanun (n + 1) u ≠ N → rukhsa S (n + 1) u = U) := by
  have e : rukhsa S (n + 1) u = wa (S.qanun (n + 1) u) U := by
    show wa _ (kull ((S.ajza n u).map (rukhsa S n))) = _
    rw [h]; rfl
  rw [e]
  cases S.qanun (n + 1) u <;> simp [wa]

/-- **لا أثرَ لما فوق الطبقة:** سلّمان يتّفقان في القوانين إلى الطبقة n وفي الأجزاء تحتها يتّفقان في ترخيصها. -/
theorem rukhsa_mahalli (S T : Sullam W) :
    ∀ n, (∀ m ≤ n, S.qanun m = T.qanun m) → (∀ m < n, S.ajza m = T.ajza m) → rukhsa S n = rukhsa T n
  | 0, hq, _ => by
      funext u
      exact congrFun (hq 0 (Nat.le_refl 0)) u
  | n + 1, hq, ha => by
      funext u
      have ih := rukhsa_mahalli S T n (fun m hm => hq m (Nat.le_succ_of_le hm))
        (fun m hm => ha m (Nat.lt_succ_of_lt hm))
      show wa (S.qanun (n + 1) u) (kull ((S.ajza n u).map (rukhsa S n))) =
        wa (T.qanun (n + 1) u) (kull ((T.ajza n u).map (rukhsa T n)))
      rw [ih, hq (n + 1) (Nat.le_refl _), ha n (Nat.lt_succ_self n)]

/-! ## ٣. النزول: لا قفز، والترخيصُ يُورَّث نزولًا، والمنعُ يصعد -/

/-- أجزاءُ الوحدة في الطبقة n، والوحدةُ في الطبقة n + k. -/
def nazil (S : Sullam W) (n : Nat) : (k : Nat) → W (n + k) → List (W n)
  | 0, u => [u]
  | k + 1, u => (S.ajza (n + k) u).flatMap (nazil S n k)

/-- **لا قفز:** الوحدةُ المرخَّصةُ في الطبقة n + k لها في الطبقة n أجزاءٌ غيرُ خالية، كلُّها مرخَّصة. -/
theorem nazil_murakhkhas (S : Sullam W) (n : Nat) :
    ∀ (k : Nat) (u : W (n + k)), rukhsa S (n + k) u = P →
      nazil S n k u ≠ [] ∧ ∀ v ∈ nazil S n k u, rukhsa S n v = P
  | 0, u, h => ⟨by simp [nazil], fun v hv => by
      simp only [nazil, List.mem_singleton] at hv
      subst hv
      exact h⟩
  | k + 1, u, h => by
      obtain ⟨_, hne, hall⟩ := (rukhsa_P_iff S (n + k) u).1 h
      refine ⟨?_, fun w hw => ?_⟩
      · obtain ⟨v, hv⟩ := wujud hne
        obtain ⟨w, hw⟩ := wujud (nazil_murakhkhas S n k v (hall v hv)).1
        exact ghayr_khali (show w ∈ nazil S n (k + 1) u from List.mem_flatMap.2 ⟨v, hv, hw⟩)
      · obtain ⟨v, hv, hw⟩ := List.mem_flatMap.1 (show w ∈ (S.ajza (n + k) u).flatMap (nazil S n k) from hw)
        exact (nazil_murakhkhas S n k v (hall v hv)).2 w hw

/-- **المنعُ يصعد:** إن امتنع جزءٌ في الطبقة n امتنعت الوحدةُ في الطبقة n + k. -/
theorem nazil_mani (S : Sullam W) (n : Nat) :
    ∀ (k : Nat) (u : W (n + k)), (∃ v ∈ nazil S n k u, rukhsa S n v = N) → rukhsa S (n + k) u = N
  | 0, u, ⟨v, hv, h⟩ => by
      simp only [nazil, List.mem_singleton] at hv
      subst hv
      exact h
  | k + 1, u, ⟨w, hw, h⟩ => by
      obtain ⟨v, hv, hw⟩ := List.mem_flatMap.1 (show w ∈ (S.ajza (n + k) u).flatMap (nazil S n k) from hw)
      exact (rukhsa_N_iff S (n + k) u).2 (Or.inr ⟨v, hv, nazil_mani S n k v ⟨w, hw, h⟩⟩)

/-! ## ٤. المقترِحُ لا يرخّص -/

/-- **ما يُقبل من المقترَح:** المقترِحُ (شبكةٌ أو غيرُها) يُخرج قائمةَ وحدات، والجبرُ يقبل منها المرخَّص وحده. -/
def qubul (S : Sullam W) (n : Nat) (l : List (W n)) : List (W n) :=
  l.filter (fun u => decide (rukhsa S n u = P))

theorem mem_qubul (S : Sullam W) (n : Nat) (l : List (W n)) (u : W n) :
    u ∈ qubul S n l ↔ u ∈ l ∧ rukhsa S n u = P := by
  simp [qubul]

theorem qubul_salim (S : Sullam W) (n : Nat) (l : List (W n)) : ∀ u ∈ qubul S n l, rukhsa S n u = P :=
  fun u hu => ((mem_qubul S n l u).1 hu).2

/-- ترتيبُ المقترَح (أيُّ ترتيبٍ تُخرجه درجاتُ الشبكة) لا يغيّر المقبول إلّا ترتيبًا. -/
theorem qubul_tartib (S : Sullam W) (n : Nat) {l l' : List (W n)} (h : l.Perm l') :
    (qubul S n l).Perm (qubul S n l') :=
  h.filter _

theorem qubul_juz (S : Sullam W) (n : Nat) (l : List (W n)) : (qubul S n l).Sublist l := by
  unfold qubul
  apply List.filter_sublist

/-! ## ٥. حدودُ الشاهد: اللصقُ بحدود الطبقة -/

/-- **أقربُ حدٍّ عن اليسار:** أكبرُ موضعٍ لا يزيد على a تقطع عنده الطبقة؛ والصفرُ حدٌّ أبدًا. -/
def yasar (H : Nat → Bool) : Nat → Nat
  | 0 => 0
  | a + 1 => if H (a + 1) then a + 1 else yasar H a

theorem yasar_le (H : Nat → Bool) : ∀ a, yasar H a ≤ a
  | 0 => Nat.le_refl 0
  | a + 1 => by
      unfold yasar
      split
      · exact Nat.le_refl _
      · exact Nat.le_succ_of_le (yasar_le H a)

theorem yasar_hadd (H : Nat → Bool) : ∀ a, yasar H a = 0 ∨ H (yasar H a) = true
  | 0 => Or.inl rfl
  | a + 1 => by
      unfold yasar
      split
      · exact Or.inr ‹_›
      · exact yasar_hadd H a

/-- كلُّ حدٍّ لا يزيد على a لا يزيد على `yasar H a`. -/
theorem yasar_akbar (H : Nat → Bool) (h : Nat) (hh : h = 0 ∨ H h = true) : ∀ a, h ≤ a → h ≤ yasar H a
  | 0, ha => ha
  | a + 1, ha => by
      unfold yasar
      split
      · exact ha
      · rename_i hn
        rcases Nat.lt_or_eq_of_le ha with hlt | heq
        · exact yasar_akbar H h hh a (Nat.le_of_lt_succ hlt)
        · subst heq
          rcases hh with h0 | h1
          · exact absurd h0 (Nat.succ_ne_zero a)
          · exact absurd h1 hn

def yaminAux (H : Nat → Bool) : Nat → Nat → Nat
  | b, 0 => b
  | b, f + 1 => if H b then b else yaminAux H (b + 1) f

/-- **أقربُ حدٍّ عن اليمين:** أصغرُ موضعٍ لا يقلّ عن b تقطع عنده الطبقة؛ ونهايةُ النصّ L حدٌّ أبدًا. -/
def yamin (H : Nat → Bool) (L b : Nat) : Nat := yaminAux H b (L - b)

theorem yaminAux_ge (H : Nat → Bool) : ∀ b f, b ≤ yaminAux H b f
  | b, 0 => Nat.le_refl b
  | b, f + 1 => by
      unfold yaminAux
      split
      · exact Nat.le_refl b
      · exact Nat.le_of_succ_le (yaminAux_ge H (b + 1) f)

theorem yaminAux_le (H : Nat → Bool) : ∀ b f, yaminAux H b f ≤ b + f
  | b, 0 => Nat.le_refl b
  | b, f + 1 => by
      unfold yaminAux
      split
      · omega
      · have := yaminAux_le H (b + 1) f
        omega

theorem yaminAux_hadd (H : Nat → Bool) : ∀ b f, yaminAux H b f = b + f ∨ H (yaminAux H b f) = true
  | b, 0 => Or.inl rfl
  | b, f + 1 => by
      unfold yaminAux
      split
      · exact Or.inr ‹_›
      · rcases yaminAux_hadd H (b + 1) f with e | e
        · exact Or.inl (by omega)
        · exact Or.inr e

theorem yaminAux_asghar (H : Nat → Bool) (h : Nat) :
    ∀ b f, (H h = true ∨ h = b + f) → b ≤ h → h ≤ b + f → yaminAux H b f ≤ h
  | b, 0, _, hb, _ => hb
  | b, f + 1, hh, hb, hf => by
      unfold yaminAux
      split
      · exact hb
      · rename_i hn
        have hne : h ≠ b := by
          intro e
          subst e
          rcases hh with h1 | h1
          · exact hn h1
          · omega
        exact yaminAux_asghar H h (b + 1) f (Or.imp id (fun e => by omega) hh) (by omega) (by omega)

theorem yamin_ge (H : Nat → Bool) (L b : Nat) : b ≤ yamin H L b := yaminAux_ge H b (L - b)

theorem yamin_le (H : Nat → Bool) (L b : Nat) (hb : b ≤ L) : yamin H L b ≤ L := by
  have := yaminAux_le H b (L - b)
  unfold yamin
  omega

theorem yamin_hadd (H : Nat → Bool) (L b : Nat) (hb : b ≤ L) :
    yamin H L b = L ∨ H (yamin H L b) = true := by
  rcases yaminAux_hadd H b (L - b) with e | e
  · exact Or.inl (by unfold yamin; omega)
  · exact Or.inr e

theorem yamin_asghar (H : Nat → Bool) (L b h : Nat) (hh : H h = true ∨ h = L) (hbh : b ≤ h) (hL : h ≤ L) :
    yamin H L b ≤ h :=
  yaminAux_asghar H h b (L - b) (Or.imp id (fun e => by omega) hh) hbh (by omega)

/-- **صلةُ غالوا:** المقطعُ المحدودُ ‎(c، d)‎ يحوي الشاهدَ ‎(a، b)‎ إذا وفقط إذا حوى لصقَه ‎(`yasar` a، `yamin` b)‎. -/
theorem lasq_galois (H : Nat → Bool) (L a b c d : Nat) (hc : c = 0 ∨ H c = true)
    (hd : H d = true ∨ d = L) (hdL : d ≤ L) :
    (c ≤ a ∧ b ≤ d) ↔ (c ≤ yasar H a ∧ yamin H L b ≤ d) :=
  ⟨fun ⟨h1, h2⟩ => ⟨yasar_akbar H c hc a h1, yamin_asghar H L b d hd h2 hdL⟩,
   fun ⟨h1, h2⟩ => ⟨Nat.le_trans h1 (yasar_le H a), Nat.le_trans (yamin_ge H L b) h2⟩⟩

/-- **اللصقُ ثابتٌ إذا أُعيد.** -/
theorem lasq_lasq (H : Nat → Bool) (L a b : Nat) (hbL : b ≤ L) :
    yasar H (yasar H a) = yasar H a ∧ yamin H L (yamin H L b) = yamin H L b := by
  refine ⟨?_, ?_⟩
  · have := yasar_akbar H (yasar H a) (yasar_hadd H a) (yasar H a) (Nat.le_refl _)
    have := yasar_le H (yasar H a)
    omega
  · exact Nat.le_antisymm
      (yamin_asghar H L _ _ (yamin_hadd H L b hbL).symm (Nat.le_refl _) (yamin_le H L b hbL))
      (yamin_ge H L _)

/-- **الطبقةُ الأخشن:** إن لم تقطع H' إلّا حيث تقطع H فلصقُها يحوي لصقَ H. -/
theorem lasq_akhshan (H H' : Nat → Bool) (hH : ∀ h, H' h = true → H h = true) (L a b : Nat) (hbL : b ≤ L) :
    yasar H' a ≤ yasar H a ∧ yamin H L b ≤ yamin H' L b :=
  ⟨yasar_akbar H _ ((yasar_hadd H' a).imp id (hH _)) a (yasar_le H' a),
   yamin_asghar H L b _ ((yamin_hadd H' L b hbL).symm.imp (hH _) id) (yamin_ge H' L b) (yamin_le H' L b hbL)⟩

/-- **على الشاهد** («ملجأ آمن»: الكلمتان في ‎[0، 4)‎ و‎[5، 8)‎، والحدّان الداخليّان 4 و5): الشاهدُ ‎[6، 8)‎ يُلصق بـ«آمن»
‎[5، 8)‎، والشاهدُ ‎[2، 7)‎ بالمركّب كلِّه ‎[0، 8)‎. -/
theorem shahid_lasq :
    (yasar (fun h => h == 4 || h == 5) 6, yamin (fun h => h == 4 || h == 5) 8 8) = (5, 8) ∧
    (yasar (fun h => h == 4 || h == 5) 2, yamin (fun h => h == 4 || h == 5) 8 7) = (0, 8) := by
  decide

/-! ## ٦. سلّم SLGE -/

/-- **وحداتُ سلّم SLGE:** 0 المخرجُ ورتبةُ الحامل فيه، 1 الخانة، 2 المقطع، 3 الكلمة، 4 الجملة؛ ولا وحدةَ فوقها. -/
def wahdaSLGE : Nat → Type
  | 0 => Nat × Nat
  | 1 => Nat × Nat
  | 2 => SLGE.Syl
  | 3 => List SLGE.Syl
  | 4 => List (List SLGE.Syl)
  | _ => Empty

/-- قانونُ المقطع: صحيحٌ بالترميز (`SLGE.Valid`)، والألفُ فيه لا فاتحٌ ولا مُغلِق (`SLGE.Law.AlifOK`). -/
def sylOK (x : SLGE.Syl) : Bool := decide (SLGE.Valid x ∧ SLGE.Law.AlifOK x)

/-- قانونُ الكلمة: الوقفُ (`Fwaqf`) على حال `run` من الصفر على سلسلة خلاياها — حقلا آلة المالك `Mword`. -/
def kalimaOK (w : List SLGE.Syl) : Bool := SLGE.Law.Fwaqf (SLGE.Law.run 0 (SLGE.Law.wordChain w))

/-- قانونُ الجملة: الوقفُ على حال `run` من الصفر على سلسلتها، والحدُّ بين كلماتها 116 — حقلا آلة المالك `Msent`. -/
def jumlaOK (s : List (List SLGE.Syl)) : Bool := SLGE.Law.Fwaqf (SLGE.Law.run 0 (SLGE.Law.sentChain s))

theorem sylOK_iff (x : SLGE.Syl) : sylOK x = true ↔ SLGE.Valid x ∧ SLGE.Law.AlifOK x := by
  simp [sylOK]

theorem kalimaOK_nil : kalimaOK [] = false := by decide

theorem jumlaOK_nil : jumlaOK [] = false := by decide

def qanunSLGE : (n : Nat) → wahdaSLGE n → Phi.K3
  | 0, p => let q : Nat × Nat := p; if q.1 < 15 ∧ q.2 < SLGE.makharijSizes.getD q.1 0 then P else N
  | 1, p => let q : Nat × Nat := p; if q.1 < 29 ∧ q.2 < 4 then P else N
  | 2, x => if sylOK x then P else N
  | 3, w => if kalimaOK w then P else N
  | 4, s => if jumlaOK s then P else N
  | _, _ => U

def ajzaSLGE : (n : Nat) → wahdaSLGE (n + 1) → List (wahdaSLGE n)
  | 0, p => let q : Nat × Nat := p; [SLGE.carrierDec q.1]
  | 1, x => SLGE.cellsOf x
  | 2, w => w
  | 3, s => s
  | _, _ => []

/-- **سلّم SLGE.** -/
def slge : Sullam wahdaSLGE := ⟨qanunSLGE, ajzaSLGE⟩

theorem qanun_makhraj (p : Nat × Nat) :
    qanunSLGE 0 p = if p.1 < 15 ∧ p.2 < SLGE.makharijSizes.getD p.1 0 then P else N := rfl

theorem qanun_khaliya (p : Nat × Nat) : qanunSLGE 1 p = if p.1 < 29 ∧ p.2 < 4 then P else N := rfl

theorem qanun_maqta (x : SLGE.Syl) : qanunSLGE 2 x = if sylOK x then P else N := rfl

theorem qanun_kalima (w : List SLGE.Syl) : qanunSLGE 3 w = if kalimaOK w then P else N := rfl

theorem qanun_jumla (s : List (List SLGE.Syl)) : qanunSLGE 4 s = if jumlaOK s then P else N := rfl

theorem ite_P (b : Bool) : (if b then P else N) = P ↔ b = true := by
  cases b <;> simp

/-- **الخانة:** حاملُها دون 29 وحالتُها دون 4 فمرخَّصة (ومخرجُ حاملها مرخَّصٌ بـ `SLGE.blockEnc_dec`)، وإلّا ممتنعة. -/
theorem rukhsa_khaliya (p : Nat × Nat) : rukhsa slge 1 p = if p.1 < 29 ∧ p.2 < 4 then P else N := by
  show wa (qanunSLGE 1 p) (kull [rukhsa slge 0 (SLGE.carrierDec p.1)]) = _
  rw [qanun_khaliya]
  by_cases h : p.1 < 29 ∧ p.2 < 4
  · have h29 := h.1
    have hb := SLGE.blockEnc_dec SLGE.makharijSizes p.1
      (by simp only [SLGE.makharijSizes, List.sum_cons, List.sum_nil]; omega)
    have h0 : rukhsa slge 0 (SLGE.carrierDec p.1) = P :=
      (qanun_makhraj _).trans (ite_eq_left ⟨hb.1, hb.2.1⟩)
    rw [h0, ite_eq_left h]
    rfl
  · rw [ite_eq_right h]
    rfl

/-- **المقطع:** مرخَّصٌ إذا صحّ بالترميز ولم تكن الألفُ فيه فاتحًا ولا مُغلِقًا، وإلّا ممتنع. -/
theorem rukhsa_maqta (x : SLGE.Syl) : rukhsa slge 2 x = if sylOK x then P else N := by
  by_cases h : sylOK x = true
  · have hv := ((sylOK_iff x).1 h).1
    have hne : SLGE.cellsOf x ≠ [] := by
      simp only [SLGE.cellsOf]
      split <;> simp
    have hP : rukhsa slge 2 x = P :=
      (rukhsa_P_iff slge 1 x).2
        ⟨(qanun_maqta x).trans (ite_eq_left h), hne,
         fun y hy => (rukhsa_khaliya y).trans (ite_eq_left (SLGE.Law.cellsOf_bounds x hv y hy))⟩
    rw [hP, ite_eq_left h]
  · have hN : rukhsa slge 2 x = N :=
      (rukhsa_N_iff slge 1 x).2 (Or.inl ((qanun_maqta x).trans (ite_eq_right h)))
    rw [hN, ite_eq_right h]

theorem rukhsa_maqta_P (x : SLGE.Syl) : rukhsa slge 2 x = P ↔ SLGE.Valid x ∧ SLGE.Law.AlifOK x := by
  rw [rukhsa_maqta, ← sylOK_iff]
  cases sylOK x <;> simp

/-- **الكلمة:** مرخَّصةٌ إذا وفقط إذا قبلها قانونُ الوقف ولم تخلُ ومقاطعُها كلُّها مرخَّصة. -/
theorem rukhsa_kalima (w : List SLGE.Syl) :
    rukhsa slge 3 w = P ↔ kalimaOK w = true ∧ w ≠ [] ∧ ∀ x ∈ w, SLGE.Valid x ∧ SLGE.Law.AlifOK x :=
  (rukhsa_P_iff slge 2 w).trans
    ⟨fun ⟨hq, h1, h2⟩ => ⟨(ite_P (kalimaOK w)).1 hq, h1, fun x hx => (rukhsa_maqta_P x).1 (h2 x hx)⟩,
     fun ⟨hk, h1, h2⟩ => ⟨(ite_P (kalimaOK w)).2 hk, h1, fun x hx => (rukhsa_maqta_P x).2 (h2 x hx)⟩⟩

/-- **الجملة:** مرخَّصةٌ إذا وفقط إذا قبلها قانونُ الجملة ولم تخلُ وكلماتُها كلُّها مرخَّصة. -/
theorem rukhsa_jumla (s : List (List SLGE.Syl)) :
    rukhsa slge 4 s = P ↔ jumlaOK s = true ∧ s ≠ [] ∧
      ∀ v ∈ s, kalimaOK v = true ∧ v ≠ [] ∧ ∀ x ∈ v, SLGE.Valid x ∧ SLGE.Law.AlifOK x :=
  (rukhsa_P_iff slge 3 s).trans
    ⟨fun ⟨hq, h1, h2⟩ => ⟨(ite_P (jumlaOK s)).1 hq, h1, fun v hv => (rukhsa_kalima v).1 (h2 v hv)⟩,
     fun ⟨hj, h1, h2⟩ => ⟨(ite_P (jumlaOK s)).2 hj, h1, fun v hv => (rukhsa_kalima v).2 (h2 v hv)⟩⟩

/-! ## ٧. بإزاء آلتَي المالك: القانونُ الأعلى يستلزم قوانينَ أجزائه -/

theorem delta_sifr : ∀ a < 116, a % 4 < 3 → a / 4 ≠ 2 → SLGE.Law.δ 0 a = 1 + a % 4 := by
  decide +kernel

/-- حالٌ يعبر منها الحدُّ 116 حيًّا يقبلها الوقف. -/
theorem hadd_waqf : ∀ r < 97, SLGE.Law.δ r 116 ≠ 96 → SLGE.Law.Fwaqf r = true := by
  decide +kernel

/-- أوّلُ خانات المقطع فاتحُه: حاملُه ‎o/3‎ وحالتُه ‎o%3‎. -/
theorem cellsOf_ras (x : SLGE.Syl) : ∃ t, SLGE.cellsOf x = (x.2.1 / 3, x.2.1 % 3) :: t := by
  obtain ⟨n, o, k₁, k₂⟩ := x
  unfold SLGE.cellsOf
  split <;> exact ⟨_, rfl⟩

/-- **الكلمةُ تبدأ بمتحرّك:** أيًّا كانت الحالُ قبلها، حالُ الآلة بعد كلمةٍ صحيحةِ المقاطع حالُها من الصفر، أو الموت. -/
theorem run_kalima (q : Nat) (v : List SLGE.Syl) (hv : v ≠ [])
    (hva : ∀ x ∈ v, SLGE.Valid x ∧ SLGE.Law.AlifOK x) :
    SLGE.Law.run q (SLGE.Law.wordChain v) = SLGE.Law.run 0 (SLGE.Law.wordChain v) ∨
    SLGE.Law.run q (SLGE.Law.wordChain v) = 96 := by
  cases v with
  | nil => exact absurd rfl hv
  | cons x v' =>
    obtain ⟨t, ht⟩ := cellsOf_ras x
    obtain ⟨⟨_, ho, _, _⟩, hA, _⟩ := hva x (by simp)
    have e : SLGE.Law.wordChain (x :: v') =
        SLGE.Law.sym (x.2.1 / 3, x.2.1 % 3) :: (t.map SLGE.Law.sym ++ SLGE.Law.wordChain v') := by
      simp only [SLGE.Law.wordChain, List.flatMap_cons, SLGE.Law.chainOf, ht, List.map_cons, List.cons_append]
    have ha : SLGE.Law.sym (x.2.1 / 3, x.2.1 % 3) < 116 := by simp only [SLGE.Law.sym]; omega
    have hm : SLGE.Law.sym (x.2.1 / 3, x.2.1 % 3) % 4 < 3 := by simp only [SLGE.Law.sym]; omega
    have h2 : SLGE.Law.sym (x.2.1 / 3, x.2.1 % 3) / 4 ≠ 2 := by simp only [SLGE.Law.sym]; omega
    rw [e]
    simp only [SLGE.Law.run]
    rw [delta_sifr _ ha hm h2]
    by_cases hd : SLGE.Law.δ q (SLGE.Law.sym (x.2.1 / 3, x.2.1 % 3)) = 96
    · right; rw [hd]; exact SLGE.Law.run_dead _
    · left; rw [SLGE.Law.mover_step q _ ha hm hd]

/-- **القانونُ الأعلى يستلزم قوانينَ أجزائه:** إن قبل قانونُ الجملة (من أيّ حال) جملةً صحيحةَ المقاطع، قبل قانونُ الكلمة كلَّ
كلمةٍ فيها. -/
theorem kalimat_min_jumla : ∀ (s : List (List SLGE.Syl)) (q : Nat),
    (∀ v ∈ s, v ≠ [] ∧ ∀ x ∈ v, SLGE.Valid x ∧ SLGE.Law.AlifOK x) →
    SLGE.Law.Fwaqf (SLGE.Law.run q (SLGE.Law.sentChain s)) = true →
    ∀ v ∈ s, kalimaOK v = true
  | [], _, _, _, v, hv => by simp at hv
  | [w], q, hs, h, v, hv => by
      rw [List.mem_singleton.1 hv]
      have hw := hs w (by simp)
      have h' : SLGE.Law.Fwaqf (SLGE.Law.run q (SLGE.Law.wordChain w)) = true := h
      rcases run_kalima q w hw.1 hw.2 with e | e
      · rw [e] at h'; exact h'
      · rw [e] at h'; exact absurd h' (by decide)
  | w :: u :: S, q, hs, h, v, hv => by
      have hw := hs w (by simp)
      have e : SLGE.Law.sentChain (w :: u :: S) =
          SLGE.Law.wordChain w ++ 116 :: SLGE.Law.sentChain (u :: S) := rfl
      rw [e, SLGE.Law.run_append] at h
      have h' : SLGE.Law.Fwaqf (SLGE.Law.run (SLGE.Law.δ (SLGE.Law.run q (SLGE.Law.wordChain w)) 116)
          (SLGE.Law.sentChain (u :: S))) = true := h
      have hd : SLGE.Law.δ (SLGE.Law.run q (SLGE.Law.wordChain w)) 116 ≠ 96 := by
        intro hd
        rw [hd, SLGE.Law.run_dead] at h'
        exact absurd h' (by decide)
      rcases List.mem_cons.1 hv with hvw | hv'
      · rw [hvw]
        rcases run_kalima q w hw.1 hw.2 with e | e
        · rw [e] at hd
          exact hadd_waqf _ (SLGE.Law.run_lt68 0 _ (by decide)) hd
        · rw [e] at hd
          exact absurd (SLGE.Law.δ_big 116 (Nat.le_refl 96)) hd
      · exact kalimat_min_jumla (u :: S) _ (fun z hz => hs z (List.mem_cons_of_mem _ hz)) h' v hv'

/-- **الجملةُ بصحّة المالك:** مرخَّصةٌ إذا وفقط إذا قبلها قانونُ الجملة ولم تخلُ وصحّت بـ `SLGE.Law.ValidS`. -/
theorem rukhsa_jumla_ValidS (s : List (List SLGE.Syl)) :
    rukhsa slge 4 s = P ↔ jumlaOK s = true ∧ s ≠ [] ∧ SLGE.Law.ValidS s :=
  (rukhsa_jumla s).trans
    ⟨fun ⟨hj, hne, hall⟩ => ⟨hj, hne, fun v hv => ⟨(hall v hv).2.1, (hall v hv).2.2⟩⟩,
     fun ⟨hj, hne, hv⟩ => ⟨hj, hne, fun v hvs =>
       ⟨kalimat_min_jumla s 0 hv hj v hvs, (hv v hvs).1, (hv v hvs).2⟩⟩⟩

theorem sentChain_lt : ∀ (s : List (List SLGE.Syl)), (∀ v ∈ s, ∀ x ∈ v, SLGE.Valid x) →
    ∀ a ∈ SLGE.Law.sentChain s, a < 117
  | [], _, a, ha => by simp [SLGE.Law.sentChain] at ha
  | [w], hv, a, ha => Nat.lt_succ_of_lt (SLGE.Law.wordChain_lt w (hv w (by simp)) a ha)
  | w :: v :: S, hv, a, ha => by
      have ha' : a ∈ SLGE.Law.wordChain w ++ 116 :: SLGE.Law.sentChain (v :: S) := ha
      rcases List.mem_append.1 ha' with h1 | h2
      · exact Nat.lt_succ_of_lt (SLGE.Law.wordChain_lt w (hv w (by simp)) a h1)
      · rcases List.mem_cons.1 h2 with rfl | h3
        · decide
        · exact sentChain_lt (v :: S) (fun u hu => hv u (List.mem_cons_of_mem _ hu)) a h3

/-- **السلامةُ (الكلمة):** سلسلةُ الكلمة المرخَّصة تقبلها آلةُ المالك `Mword`. -/
theorem kalima_salima (w : List SLGE.Syl) (h : rukhsa slge 3 w = P) :
    SLGE.Law.Mword.Lic 0 (SLGE.Law.wordChain w) := by
  obtain ⟨hk, _, hv⟩ := (rukhsa_kalima w).1 h
  refine ⟨SLGE.Law.wordChain_lt w (fun x hx => (hv x hx).1), ?_⟩
  rw [SLGE.Law.Mword, SLGE.Law.mk_run]
  exact hk

/-- **السلامةُ (الجملة):** سلسلةُ الجملة المرخَّصة تقبلها آلةُ المالك `Msent`. -/
theorem jumla_salima (s : List (List SLGE.Syl)) (h : rukhsa slge 4 s = P) :
    SLGE.Law.Msent.Lic 0 (SLGE.Law.sentChain s) := by
  obtain ⟨hj, _, hv⟩ := (rukhsa_jumla s).1 h
  refine ⟨sentChain_lt s (fun v hv' x hx => ((hv v hv').2.2 x hx).1), ?_⟩
  rw [SLGE.Law.Msent, SLGE.Law.mk_run]
  exact hj

/-- **التمامُ (الجملة):** كلُّ سلسلةٍ تقبلها آلةُ المالك `Msent` سلسلةُ جملةٍ مرخَّصة. -/
theorem jumla_tamma (l : List Nat) (h : SLGE.Law.Msent.Lic 0 l) :
    ∃ s, rukhsa slge 4 s = P ∧ SLGE.Law.sentChain s = l := by
  obtain ⟨S, hv, hS⟩ := SLGE.Law.sent_structure l h
  have hF : SLGE.Law.Fwaqf (SLGE.Law.run 0 l) = true := by
    have := h.2
    rw [SLGE.Law.Msent, SLGE.Law.mk_run] at this
    exact this
  refine ⟨S, (rukhsa_jumla_ValidS S).2 ⟨?_, ?_, hv⟩, hS⟩
  · show SLGE.Law.Fwaqf (SLGE.Law.run 0 (SLGE.Law.sentChain S)) = true
    rw [hS]; exact hF
  · rintro rfl
    have e : l = [] := hS.symm
    subst e
    exact absurd hF (by decide)

/-- **التمامُ (الكلمة):** كلُّ سلسلةٍ تقبلها آلةُ المالك `Mword` سلسلةُ كلمةٍ مرخَّصة. -/
theorem kalima_tamma (l : List Nat) (h : SLGE.Law.Mword.Lic 0 l) :
    ∃ w, rukhsa slge 3 w = P ∧ SLGE.Law.wordChain w = l := by
  have hF : SLGE.Law.Fwaqf (SLGE.Law.run 0 l) = true := by
    have := h.2
    rw [SLGE.Law.Mword, SLGE.Law.mk_run] at this
    exact this
  have h116 : ∀ a ∈ l, a < 116 := h.1
  have hs : SLGE.Law.Msent.Lic 0 l :=
    ⟨fun a ha => Nat.lt_succ_of_lt (h116 a ha), by rw [SLGE.Law.Msent, SLGE.Law.mk_run]; exact hF⟩
  obtain ⟨s, hr, hc⟩ := jumla_tamma l hs
  obtain ⟨_, hne, hall⟩ := (rukhsa_jumla s).1 hr
  cases s with
  | nil => exact absurd rfl hne
  | cons w t =>
    cases t with
    | nil => exact ⟨w, (rukhsa_kalima w).2 (hall w (by simp)), hc⟩
    | cons v S =>
      have h1 : 116 ∈ l := by rw [← hc]; exact SLGE.Law.mem_sentChain_116 w v S
      exact absurd (h116 116 h1) (Nat.lt_irrefl 116)

/-- **الوحدانيّة (الكلمة):** كلمتان مرخَّصتان سلسلتاهما واحدةٌ هما واحدة. -/
theorem muqtarah_kalima (w w' : List SLGE.Syl) (h : rukhsa slge 3 w = P) (h' : rukhsa slge 3 w' = P)
    (hc : SLGE.Law.wordChain w = SLGE.Law.wordChain w') : w = w' :=
  SLGE.Law.wordChain_inj w w' (fun x hx => (((rukhsa_kalima w).1 h).2.2 x hx).1)
    (fun x hx => (((rukhsa_kalima w').1 h').2.2 x hx).1) hc

/-- **الوحدانيّة (الجملة):** جملتان مرخَّصتان سلسلتاهما واحدةٌ هما واحدة. -/
theorem muqtarah_jumla (s s' : List (List SLGE.Syl)) (hr : rukhsa slge 4 s = P) (hr' : rukhsa slge 4 s' = P)
    (hc : SLGE.Law.sentChain s = SLGE.Law.sentChain s') : s = s' := by
  obtain ⟨_, hne, hv⟩ := (rukhsa_jumla_ValidS s).1 hr
  obtain ⟨_, hne', hv'⟩ := (rukhsa_jumla_ValidS s').1 hr'
  exact SLGE.Law.sentChain_inj s s' hv hv' hne hne' hc

/-- **ما يقطّعه القارئ:** كلمةٌ قطّعها `Dal.qatta` مرخَّصةٌ إذا وفقط إذا قبل قانونُ الوقف سلسلتَها. -/
theorem qatta_rukhsa (l : List Nat) (w : List SLGE.Syl) (h : Dal.qatta l = some w) :
    rukhsa slge 3 w = P ↔ SLGE.Law.Fwaqf (SLGE.Law.run 0 l) = true := by
  obtain ⟨hc, hv⟩ := Dal.qatta_sahih l w h
  constructor
  · intro hr
    have hk := ((rukhsa_kalima w).1 hr).1
    rw [← hc]; exact hk
  · intro hF
    refine (rukhsa_kalima w).2 ⟨?_, ?_, hv⟩
    · show SLGE.Law.Fwaqf (SLGE.Law.run 0 (SLGE.Law.wordChain w)) = true
      rw [hc]; exact hF
    · rintro rfl
      have e : l = [] := hc.symm
      subst e
      exact absurd hF (by decide)

/-- **المقترِحُ لا يغيّر الجواب:** إن قطّع `Dal.qatta` السلسلةَ فكلُّ تقطيعٍ مقترَحٍ يرخّصه الجبرُ ويطابق السلسلةَ تقطيعُه بعينه. -/
theorem muqtarah_huwa_qatta (l : List Nat) (w w' : List SLGE.Syl) (h : Dal.qatta l = some w)
    (hr : rukhsa slge 3 w' = P) (hc : SLGE.Law.wordChain w' = l) : w' = w :=
  Dal.qatta_wahid l w w' h (fun x hx => (((rukhsa_kalima w').1 hr).2.2 x hx).1) hc

/-! ## ٨. طبقاتُ الدالّ ثنائيّة -/

theorem thunaiya_maqta (x : SLGE.Syl) : rukhsa slge 2 x ≠ U := by
  rw [rukhsa_maqta]
  cases sylOK x <;> decide

theorem thunaiya_kalima (w : List SLGE.Syl) : rukhsa slge 3 w ≠ U := by
  show wa (qanunSLGE 3 w) (kull (w.map (rukhsa slge 2))) ≠ U
  rw [qanun_kalima]
  by_cases hk : kalimaOK w = true
  · rw [ite_eq_left hk]
    have hne : w ≠ [] := by
      rintro rfl
      rw [kalimaOK_nil] at hk
      exact absurd hk (by decide)
    exact wa_ne_U P _ (by decide)
      (kull_ne_U _ (fun h => hne (List.map_eq_nil_iff.1 h)) (fun y hy => by
        obtain ⟨x, _, rfl⟩ := List.mem_map.1 hy
        exact thunaiya_maqta x))
  · rw [ite_eq_right hk]
    cases kull (w.map (rukhsa slge 2)) <;> decide

theorem thunaiya_jumla (s : List (List SLGE.Syl)) : rukhsa slge 4 s ≠ U := by
  show wa (qanunSLGE 4 s) (kull (s.map (rukhsa slge 3))) ≠ U
  rw [qanun_jumla]
  by_cases hj : jumlaOK s = true
  · rw [ite_eq_left hj]
    have hne : s ≠ [] := by
      rintro rfl
      rw [jumlaOK_nil] at hj
      exact absurd hj (by decide)
    exact wa_ne_U P _ (by decide)
      (kull_ne_U _ (fun h => hne (List.map_eq_nil_iff.1 h)) (fun y hy => by
        obtain ⟨v, _, rfl⟩ := List.mem_map.1 hy
        exact thunaiya_kalima v))
  · rw [ite_eq_right hj]
    cases kull (s.map (rukhsa slge 3)) <;> decide

/-- **طبقاتُ الدالّ ثنائيّة:** كلُّ وحدةٍ في سلّم SLGE مرخَّصةٌ أو ممتنعة؛ فـ«لا حكم» لا تكون في طبقات الدالّ. -/
theorem thunaiya : ∀ n ≤ 4, ∀ u : wahdaSLGE n, rukhsa slge n u ≠ U
  | 0, _, p => by
      show qanunSLGE 0 p ≠ U
      rw [qanun_makhraj p]
      split <;> decide
  | 1, _, p => by
      rw [rukhsa_khaliya p]
      split <;> decide
  | 2, _, x => thunaiya_maqta x
  | 3, _, w => thunaiya_kalima w
  | 4, _, s => thunaiya_jumla s
  | _ + 5, h, _ => absurd h (by omega)

/-- **على الشاهد:** الخانةُ ‎(8، 0)‎ مرخَّصةٌ و‎(29، 0)‎ ممتنعة؛ والمقطعُ ‎(0، 24، 0، 0)‎ (فاتحُه الحاملُ 8 بفتحة) مرخَّصٌ و‎(0، 6، 0، 0)‎
(فاتحُه الألف) ممتنع؛ والكلمةُ فيها الممتنعُ ممتنعة؛ والكلمةُ الخالية والجملةُ الخالية ممتنعتان بقانونَي الوقف. -/
theorem shahid_slge :
    rukhsa slge 1 (8, 0) = P ∧ rukhsa slge 1 (29, 0) = N ∧
    rukhsa slge 2 (0, 24, 0, 0) = P ∧ rukhsa slge 2 (0, 6, 0, 0) = N ∧
    rukhsa slge 3 [(0, 24, 0, 0), (0, 6, 0, 0)] = N ∧ rukhsa slge 3 [] = N ∧ rukhsa slge 4 [] = N := by
  decide +kernel

/-- **على الشاهد — الكلمة:** خلايا «كَتَبَ» ‎[32، 72، 104]‎ ثلاثةُ مقاطع، والكلمةُ مرخَّصة؛ وخلايا «قَالْتُ» ‎[28، 11، 55، 73]‎ مقطعان
مرخَّصان، والكلمةُ ممتنعةٌ بقانون الوقف (التقاءُ ساكنين بعد المدّ في الحشو). -/
theorem shahid_kalima :
    Dal.qatta [32, 72, 104] = some [(0, 24, 0, 0), (0, 54, 0, 0), (0, 78, 0, 0)] ∧
    rukhsa slge 3 [(0, 24, 0, 0), (0, 54, 0, 0), (0, 78, 0, 0)] = P ∧
    Dal.qatta [28, 11, 55, 73] = some [(3, 21, 13, 0), (0, 55, 0, 0)] ∧
    [(3, 21, 13, 0), (0, 55, 0, 0)].map (rukhsa slge 2) = [P, P] ∧
    rukhsa slge 3 [(3, 21, 13, 0), (0, 55, 0, 0)] = N := by
  decide +kernel

/-- **على الشاهد — الجملة:** «بِنْتْ» ‎[106، 59، 75]‎ كلمةٌ مرخَّصة (CVCC)؛ و«كَتَبَ بِنْتْ» جملةٌ مرخَّصة، و«بِنْتْ كَتَبَ» ممتنعةٌ بقانون
الجملة (الساكنان آخرَ كلمةٍ قبل الحدّ) وكلمتاها مرخَّصتان. -/
theorem shahid_jumla :
    Dal.qatta [106, 59, 75] = some [(4, 80, 13, 18)] ∧ rukhsa slge 3 [(4, 80, 13, 18)] = P ∧
    rukhsa slge 4 [[(0, 24, 0, 0), (0, 54, 0, 0), (0, 78, 0, 0)], [(4, 80, 13, 18)]] = P ∧
    rukhsa slge 4 [[(4, 80, 13, 18)], [(0, 24, 0, 0), (0, 54, 0, 0), (0, 78, 0, 0)]] = N := by
  decide +kernel

end Nizam.JabrTadriji
