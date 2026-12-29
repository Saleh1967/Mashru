import Nizam.TaghyirMarifi
import Aql.WaqiShawahid
import Aql.NizamMarifi

/-!
# أثرُ التغيير على Mashru: ما يسقط بسحب كلّ برهان، وختمُ الواقع واقعةً

الطلبُ في `Nizam/TaghyirMarifi.lean`، وهذا «حساب الأثر» منه، بالتعريفين نفسَيهما (`taghyir`، `saqit`):

**١. جدولُ المبرهنات.** `jadawil/mubarhanat.tsv` يحمل لكلّ مبرهنةٍ عامّةٍ ما يستعمله برهانُها، وكلُّ مقدّمةٍ قبل صفّها (`Murattab`، ويفحصه مستهلكُه عند القراءة). فالقاعدةُ `qaidaJ`: الصفُّ مبرهنٌ
إن حضر برهانُه وبُرهنت مقدّماتُه؛ والواقعةُ سحبُ براهينَ بأرقامها. و`masha` مسحةٌ واحدةٌ على الجدول، وهي الترخيصُ بعد السحب بعينه لكلّ جدولٍ مرتَّبٍ وكلّ سحب (`masha_iff`)، فـ`saqitun`
الساقطُ بعينه (`mem_saqitun`). والأداةُ `taghyir --jadwal` (`Qari/Taghyir.lean`) تعيدها لكلّ مبرهنةٍ وكلّ وحدة.

**٢. الواقعُ المختوم.** حكمُ `Waqi.hukm` «مفهوم» (`Aql/Waqi.lean`) هو الترخيصُ في قاعدةٍ قوانينُها على هيئتين — قياسٌ مختوم، أو روايتان مختومتان من مصدرين — لكلّ سجلٍّ وكلّ مشاهدات (`waqi_jisr`).
فزيادةُ السجلّ واقعة، وتغييرُها ما صار «مفهومًا» ولم يكن (`khatm_waqia`)؛ وختمُ الدفعة الأولى، من كلّ سجلٍّ لا واقعَ مختومًا فيه، يزيد عشرين «مفهومًا» من سبعٍ وأربعين قضيّة، وختمُها ثانيةً
لا يزيد (`khatm_dafa_1`).

**٣. شبكةُ المدلول** (`Madlul/Shabaka.lean`): أصولُها قائمةٌ (`mem_usulSh`)، فترخيصُ كلّ شبكةٍ محسوبٌ بعينه (`shabaka_hisab`). وقاعدتُها مولَّدةٌ من صفوفها (`mem_qawaninSh`)، فقد يزيد الإيداعُ قوانينَ؛ لكنّ
القاعدةَ الجديدةَ على الصفوف القديمة ترخّص ما كانت القديمةُ ترخّصه بعينه (`shabaka_qaida_sawa`). فكلُّ إيداعِ صفوفٍ واقعةٌ على القاعدة الجديدة، وتغييرُها ما ترخّصه الشبكةُ بعد الإيداع ولم ترخّصه قبله
(`shabaka_idaa`)، محسوبًا (`mem_taghyirSh`). ومثالُه: إيداعُ قانون اللسان يزيد نفسَه و«السائل شراب»، وسحبُ أصلٍ يُسقط ما بُني عليه (`shabaka_waqia`).

**٤. العقدُ الناظم** (`Aql/NizamMarifi.lean`): لكلّ نظامٍ على العقد، يحكم العقدُ «مرخَّص» لسلسلةٍ ما إذا وفقط إذا رخّصت قاعدتُه القولَ على أصوله (`nizam_tamm`). وأصولُه ما رتبتُه صفرٌ وسندُه مودَعٌ في
سجلّه، فلا تكون كلُّ قضيّةٍ واقعةً فيه: الواقعةُ فيه زيادةٌ في السجلّ (`nizam_idaa`).

**حدُّه.** «الساقط» ما يفقد برهانَه القائمَ في الجدول، لا ما يصير كاذبًا: قد يُبرهَن بطريقٍ آخر. والصلاتُ مبرهنةٌ إلى مبرهنةٍ كما يخرجها `scripts/tartib_mubarhanat.py`، فتغييرُ تعريفٍ ليس منها.
وأنّ الجدولَ مرتَّبٌ يفحصه المنفّذُ وقت القراءة، لا مبرهنةٌ هنا (و`Nizam/TartibMubarhanat.lean` يبرهن ترخيصَ صفوفه على ترميزٍ آخر).

المبرهنات 20 بالمعيار الموحَّد: 17 لكلّ، و1 تعريفيّة (`mem_usulSh`)، و1 على الشاهد (`shabaka_waqia`)، و1 على جدول الدفعة الأولى لكلّ سجلّين (`khatm_dafa_1`، من `Waqi.Shawahid.ihsa`).
-/

namespace Nizam.AtharTaghyir

open _root_.Qaida Nizam.TaghyirMarifi

/-! ## ١. جدولُ المبرهنات: أثرُ سحب برهانٍ بمسحةٍ واحدة -/

/-- القضيّةُ في جدول المبرهنات: برهانُ الصفّ حاضر، أو الصفُّ مبرهن. -/
inductive Qawl where
  | burhan (i : Nat)
  | mubarhana (i : Nat)
  deriving DecidableEq, Repr

/-- الجدول: لكلّ مبرهنةٍ أرقامُ ما يستعمله برهانُها. -/
abbrev Jadwal := List (List Nat)

/-- مرتَّب: كلُّ مقدّمةٍ قبل صفّها. -/
def Murattab (J : Jadwal) : Prop := ∀ (i : Nat) (h : i < J.length), ∀ m ∈ J[i], m < i

instance (J : Jadwal) : Decidable (Murattab J) := inferInstanceAs (Decidable (∀ (i : Nat) (h : i < J.length), ∀ m ∈ J[i], m < i))

/-- القانونُ لكلّ صفّ: مبرهنٌ إن حضر برهانُه وبُرهنت مقدّماتُه. -/
def qanunJ (J : Jadwal) (i : Nat) (h : i < J.length) : Qanun Qawl := ⟨"", .burhan i :: J[i].map .mubarhana, .mubarhana i⟩

def qaidaJ (J : Jadwal) : Qaida Qawl := ⟨"", List.ofFn fun i : Fin J.length => qanunJ J i.1 i.2⟩

/-- الأصول: براهينُ الصفوف كلِّها. -/
def usulJ (J : Jadwal) : Qawl → Prop
  | .burhan i => i < J.length
  | .mubarhana _ => False

/-- الواقعة: براهينُ تُسحب بأرقامها. -/
def mashub (s : Nat → Bool) : Qawl → Prop
  | .burhan i => s i = true
  | .mubarhana _ => False

/-- صفٌّ في المسحة: يبقى إن لم يُسحب برهانُه وبقيت مقدّماتُه. -/
def khutwaJ (s : Nat → Bool) (acc : Array Bool) (r : List Nat) : Array Bool :=
  acc.push (!s acc.size && r.all fun m => acc.getD m false)

/-- **مسحةٌ واحدة:** ما يبقى مبرهنًا بعد السحب. -/
def masha (s : Nat → Bool) (J : Jadwal) : Array Bool := J.foldl (khutwaJ s) #[]

theorem masha_min (s : Nat → Bool) : ∀ (J : Jadwal) (acc : Array Bool),
    (J.foldl (khutwaJ s) acc).size = acc.size + J.length ∧
    (∀ k, k < acc.size → (J.foldl (khutwaJ s) acc).getD k false = acc.getD k false) ∧
    ∀ (i : Nat) (h : i < J.length), (J.foldl (khutwaJ s) acc).getD (acc.size + i) false =
      (!s (acc.size + i) && J[i].all fun m => decide (m < acc.size + i) && (J.foldl (khutwaJ s) acc).getD m false) := by
  intro J
  induction J with
  | nil => intro acc; exact ⟨rfl, fun _ _ => rfl, fun _ h => absurd h (Nat.not_lt_zero _)⟩
  | cons r J ih =>
    intro acc
    simp only [List.foldl_cons]
    obtain ⟨h1, h2, h3⟩ := ih (khutwaJ s acc r)
    have hs : (khutwaJ s acc r).size = acc.size + 1 := by simp [khutwaJ]
    have hold : ∀ k, k < acc.size → (khutwaJ s acc r).getD k false = acc.getD k false := by
      intro k hk
      simp only [khutwaJ, Array.getD_eq_getD_getElem?, Array.getElem?_push, Nat.ne_of_lt hk, ite_false]
    have hnew : (khutwaJ s acc r).getD acc.size false = (!s acc.size && r.all fun m => acc.getD m false) := by
      simp [khutwaJ, Array.getD_eq_getD_getElem?]
    rw [hs] at h1 h2 h3
    refine ⟨by rw [h1, List.length_cons]; omega, fun k hk => (h2 k (by omega)).trans (hold k hk), fun i hi => ?_⟩
    cases i with
    | zero =>
      simp only [Nat.add_zero, List.getElem_cons_zero]
      rw [h2 acc.size (by omega), hnew]
      congr 1
      rw [Bool.eq_iff_iff, List.all_eq_true, List.all_eq_true]
      refine forall_congr' fun m => imp_congr_right fun _ => ?_
      rw [Bool.and_eq_true, decide_eq_true_eq]
      constructor
      · intro hm
        have hlt : m < acc.size := by
          refine Classical.byContradiction fun hn => ?_
          rw [Array.getD_eq_getD_getElem?, Array.getElem?_eq_none (by omega)] at hm
          cases hm
        exact ⟨hlt, by rw [h2 m (by omega), hold m hlt]; exact hm⟩
      · rintro ⟨hlt, hm⟩
        rw [h2 m (by omega), hold m hlt] at hm
        exact hm
    | succ i =>
      have := h3 i (by simpa using hi)
      rw [show acc.size + 1 + i = acc.size + (i + 1) by omega] at this
      simpa using this

theorem masha_size (s : Nat → Bool) (J : Jadwal) : (masha s J).size = J.length := by
  have := (masha_min s J #[]).1
  simpa [masha] using this

/-- معادلةُ المسحة: يبقى الصفُّ إذا وفقط إذا لم يُسحب برهانُه وبقيت مقدّماتُه. -/
theorem masha_sawa (s : Nat → Bool) {J : Jadwal} (hJ : Murattab J) (i : Nat) (h : i < J.length) :
    (masha s J).getD i false = (!s i && J[i].all fun m => (masha s J).getD m false) := by
  have := (masha_min s J #[]).2.2 i h
  simp only [List.size_toArray, List.length_nil, Nat.zero_add] at this
  unfold masha
  rw [this]
  congr 1
  rw [Bool.eq_iff_iff, List.all_eq_true, List.all_eq_true]
  refine forall_congr' fun m => ⟨fun g hm => ?_, fun g hm => ?_⟩
  · exact (Bool.and_eq_true _ _ ▸ g hm).2
  · rw [Bool.and_eq_true]; exact ⟨decide_eq_true (hJ i h m hm), g hm⟩

/-- **المسحةُ هي الترخيصُ بعد السحب بعينه.** -/
theorem masha_iff (s : Nat → Bool) {J : Jadwal} (hJ : Murattab J) (i : Nat) (h : i < J.length) :
    (masha s J).getD i false = true ↔ Murakhkhas (qaidaJ J) (tarh (usulJ J) (mashub s)) (.mubarhana i) := by
  constructor
  · induction i using Nat.strongRecOn with
    | ind i ih =>
      intro hm
      rw [masha_sawa s hJ i h, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true] at hm
      refine .qanun (qanunJ J i h) (List.mem_ofFn.2 ⟨⟨i, h⟩, rfl⟩) fun m hm' => ?_
      rcases List.mem_cons.1 hm' with rfl | hm'
      · exact .asl ⟨h, by simp [mashub, hm.1]⟩
      · obtain ⟨k, hk, rfl⟩ := List.mem_map.1 hm'
        have hlt := hJ i h k hk
        exact ih k hlt (Nat.lt_trans hlt h) (hm.2 k hk)
  · intro hp
    have key := hal_asghar (q := qaidaJ J) (A := tarh (usulJ J) (mashub s)) (S := fun x => match x with
      | .burhan k => k < J.length ∧ s k = false
      | .mubarhana k => (masha s J).getD k false = true) ?_ ?_ _ hp
    · exact key
    · intro x hx
      match x with
      | .burhan k => exact ⟨hx.1, by simpa [mashub] using hx.2⟩
      | .mubarhana k => exact hx.1.elim
    · intro r hr hm
      obtain ⟨⟨k, hk⟩, rfl⟩ := List.mem_ofFn.1 hr
      have h1 := hm (.burhan k) (by simp [qanunJ])
      show (masha s J).getD k false = true
      rw [masha_sawa s hJ k hk, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true]
      refine ⟨h1.2, fun m hm' => hm (.mubarhana m) ?_⟩
      simp only [qanunJ, List.mem_cons, List.mem_map]
      exact Or.inr ⟨m, hm', rfl⟩

/-- وبلا سحبٍ كلُّ صفٍّ مبرهن. -/
theorem kull_mubarhan {J : Jadwal} (hJ : Murattab J) (i : Nat) (h : i < J.length) :
    Murakhkhas (qaidaJ J) (usulJ J) (.mubarhana i) := by
  induction i using Nat.strongRecOn with
  | ind i ih =>
    refine .qanun (qanunJ J i h) (List.mem_ofFn.2 ⟨⟨i, h⟩, rfl⟩) fun m hm => ?_
    rcases List.mem_cons.1 hm with rfl | hm
    · exact .asl h
    · obtain ⟨k, hk, rfl⟩ := List.mem_map.1 hm
      exact ih k (hJ i h k hk) (Nat.lt_trans (hJ i h k hk) h)

/-- الساقطُ من المبرهنات بسحب براهين. -/
def saqitun (s : Nat → Bool) (J : Jadwal) : List Nat :=
  let R := masha s J
  (List.range J.length).filter fun i => !R.getD i false

/-- **والمحسوبُ هو الساقطُ بعينه** (`TaghyirMarifi.saqit`): ما كان مبرهنًا ولم يبقَ. -/
theorem mem_saqitun (s : Nat → Bool) {J : Jadwal} (hJ : Murattab J) (i : Nat) :
    i ∈ saqitun s J ↔ i < J.length ∧ saqit (qaidaJ J) (usulJ J) (mashub s) (.mubarhana i) := by
  unfold saqitun saqit
  rw [List.mem_filter, List.mem_range]
  refine and_congr_right fun h => ?_
  rw [← masha_iff s hJ i h]
  simp only [Bool.not_eq_true', Bool.not_eq_true]
  exact ⟨fun hf => ⟨kull_mubarhan hJ i h, hf⟩, And.right⟩

/-! ## ٢. الواقعُ المختوم: ختمُ دفعةٍ واقعةٌ، وتغييرُها المفاهيم -/

/-- القضيّةُ في مراتب المخرج: الدفعةُ مختومة، أو القضيّةُ «مفهوم». -/
inductive QawlW where
  | makhtuma (dafa : Nat)
  | mafhum (mawdu sifa qima : String)
  deriving DecidableEq, Repr

/-- هيئتا قوانين «مفهوم»: لكلّ صفِّ قياسٍ قانونٌ مقدّمتُه ختمُ دفعته، ولكلّ روايتين من مصدرين قانونٌ مقدّمتاه ختمُ دفعتيهما. -/
def qanunQiyas (a : Waqi.Mushahada) : Qanun QawlW := ⟨"qiyas", [.makhtuma a.dafa], .mafhum a.mawdu a.sifa a.qima⟩

def qanunRiwaya (a b : Waqi.Mushahada) : Qanun QawlW :=
  ⟨"riwayatan", [.makhtuma a.dafa, .makhtuma b.dafa], .mafhum a.mawdu a.sifa a.qima⟩

/-- القاعدة على جدول مشاهدات. -/
def qaidaW (T : List Waqi.Mushahada) : Qaida QawlW :=
  ⟨"", ((T.filter fun r => r.wajh == .qiyas).map qanunQiyas) ++
    T.flatMap fun a => (T.filter fun b => a.wajh == .riwaya && b.wajh == .riwaya && a.masdar != b.masdar &&
      (b.mawdu == a.mawdu && b.sifa == a.sifa && b.qima == a.qima)).map (qanunRiwaya a)⟩

/-- الأصول: الدفعاتُ المختومةُ في السجلّ. -/
def usulW (sijill : List (String × Idaa.Naw)) (basmaOf : Nat → String) : QawlW → Prop
  | .makhtuma d => Waqi.makhtum sijill (basmaOf d) = true
  | .mafhum _ _ _ => False

theorem hukm_mafhum_iff (sijill : List (String × Idaa.Naw)) (basmaOf : Nat → String) (T : List Waqi.Mushahada) (m s q : String) :
    Waqi.hukm sijill basmaOf T m s q = .mafhum ↔
      Waqi.fiihiQiyas (Waqi.makhtuma sijill basmaOf (Waqi.mutabiq T m s q)) = true ∨
      Waqi.tawatur (Waqi.makhtuma sijill basmaOf (Waqi.mutabiq T m s q)) = true := by
  unfold Waqi.hukm
  simp only
  rw [← Bool.or_eq_true]
  split
  · rename_i h; exact ⟨fun _ => h, fun _ => rfl⟩
  · rename_i h
    refine ⟨fun h' => ?_, fun h' => absurd h' h⟩
    split at h' <;> cases h'

/-- **حكمُ `Waqi.hukm` «مفهوم» هو الترخيصُ في هذه القاعدة بعينه**، لكلّ سجلٍّ وكلّ مشاهدات. -/
theorem waqi_jisr (sijill : List (String × Idaa.Naw)) (basmaOf : Nat → String) (T : List Waqi.Mushahada) (m s q : String) :
    Murakhkhas (qaidaW T) (usulW sijill basmaOf) (.mafhum m s q) ↔ Waqi.hukm sijill basmaOf T m s q = .mafhum := by
  constructor
  · intro h
    refine hal_asghar (S := fun x => match x with
      | .makhtuma d => Waqi.makhtum sijill (basmaOf d) = true
      | .mafhum m s q => Waqi.hukm sijill basmaOf T m s q = .mafhum) ?_ ?_ _ h
    · intro x hx
      match x with
      | .makhtuma _ => exact hx
      | .mafhum _ _ _ => exact hx.elim
    · intro r hr hm
      rcases List.mem_append.1 hr with hr | hr
      · obtain ⟨a, ha, rfl⟩ := List.mem_map.1 hr
        obtain ⟨haT, haw⟩ := List.mem_filter.1 ha
        have h1 := hm (.makhtuma a.dafa) (by simp [qanunQiyas])
        refine (hukm_mafhum_iff sijill basmaOf T _ _ _).2 (Or.inl ?_)
        refine List.any_eq_true.2 ⟨a, List.mem_filter.2 ⟨List.mem_filter.2 ⟨haT, by simp⟩, h1⟩, haw⟩
      · obtain ⟨a, haT, hr⟩ := List.mem_flatMap.1 hr
        obtain ⟨b, hb, rfl⟩ := List.mem_map.1 hr
        obtain ⟨hbT, hbw⟩ := List.mem_filter.1 hb
        have h1 := hm (.makhtuma a.dafa) (by simp [qanunRiwaya])
        have h2 := hm (.makhtuma b.dafa) (by simp [qanunRiwaya])
        rw [Bool.and_eq_true] at hbw
        refine (hukm_mafhum_iff sijill basmaOf T _ _ _).2 (Or.inr ?_)
        refine List.any_eq_true.2 ⟨a, List.mem_filter.2 ⟨List.mem_filter.2 ⟨haT, by simp⟩, h1⟩, ?_⟩
        exact List.any_eq_true.2 ⟨b, List.mem_filter.2 ⟨List.mem_filter.2 ⟨hbT, hbw.2⟩, h2⟩, hbw.1⟩
  · intro h
    rcases (hukm_mafhum_iff sijill basmaOf T m s q).1 h with h | h
    · obtain ⟨a, ha, haw⟩ := List.any_eq_true.1 h
      obtain ⟨ha, h1⟩ := List.mem_filter.1 ha
      obtain ⟨haT, hq⟩ := List.mem_filter.1 ha
      simp only [Bool.and_eq_true, beq_iff_eq] at hq
      obtain ⟨⟨rfl, rfl⟩, rfl⟩ := hq
      refine .qanun (qanunQiyas a)
        (List.mem_append.2 (Or.inl (List.mem_map.2 ⟨a, List.mem_filter.2 ⟨haT, haw⟩, rfl⟩))) fun x hx => ?_
      rw [qanunQiyas, List.mem_singleton] at hx
      subst hx
      exact .asl h1
    · obtain ⟨a, ha, haw⟩ := List.any_eq_true.1 h
      obtain ⟨b, hb, hw⟩ := List.any_eq_true.1 haw
      obtain ⟨ha, h1⟩ := List.mem_filter.1 ha
      obtain ⟨haT, hq⟩ := List.mem_filter.1 ha
      obtain ⟨hb, h2⟩ := List.mem_filter.1 hb
      obtain ⟨hbT, hq'⟩ := List.mem_filter.1 hb
      simp only [Bool.and_eq_true, beq_iff_eq] at hq hq'
      obtain ⟨⟨rfl, rfl⟩, rfl⟩ := hq
      refine .qanun (qanunRiwaya a b)
        (List.mem_append.2 (Or.inr (List.mem_flatMap.2 ⟨a, haT, List.mem_map.2 ⟨b, List.mem_filter.2 ⟨hbT, ?_⟩, rfl⟩⟩))) fun x hx => ?_
      · rw [Bool.and_eq_true]
        exact ⟨hw, by simp [hq'.1.1, hq'.1.2, hq'.2]⟩
      · simp only [qanunRiwaya, List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl
        · exact .asl h1
        · exact .asl h2


/-- وزيادةُ السجلّ لا تفتح ختمًا. -/
theorem usulW_ziyada {sijill sijill' : List (String × Idaa.Naw)} (h : ∀ e ∈ sijill, e ∈ sijill') (basmaOf : Nat → String) (x : QawlW)
    (hx : usulW sijill basmaOf x) : usulW sijill' basmaOf x := by
  match x with
  | .makhtuma d =>
    obtain ⟨e, he, he'⟩ := List.any_eq_true.1 hx
    exact List.any_eq_true.2 ⟨e, h e he, he'⟩
  | .mafhum _ _ _ => exact hx.elim

/-- **زيادةُ السجلّ واقعة:** تغييرُها ما صار «مفهومًا» ولم يكن، بعينه. -/
theorem khatm_waqia {sijill sijill' : List (String × Idaa.Naw)} (h : ∀ e ∈ sijill, e ∈ sijill') (basmaOf : Nat → String)
    (T : List Waqi.Mushahada) (m s q : String) :
    taghyir (qaidaW T) (usulW sijill basmaOf) (usulW sijill' basmaOf) (.mafhum m s q) ↔
      Waqi.hukm sijill' basmaOf T m s q = .mafhum ∧ Waqi.hukm sijill basmaOf T m s q ≠ .mafhum := by
  rw [taghyir_ziyada _ (usulW_ziyada h basmaOf), waqi_jisr, waqi_jisr]

open Waqi.Shawahid Waqi.Jadwal in
/-- **ختمُ الدفعة الأولى من الواقع واقعةً.** من كلّ سجلٍّ لا واقعَ مختومًا فيه إلى كلّ سجلٍّ يزيد عليه ويحوي قيدَها: التغييرُ عشرون مفهومًا من
سبعٍ وأربعين قضيّة، وهي ما حكمُه بعد الختم «مفهوم» بعينه؛ والختمُ ثانيةً لا يزيد شيئًا. -/
theorem khatm_dafa_1 {R₀ R : List (String × Idaa.Naw)} (h : ∀ e ∈ R₀, e ∈ R) (h₀ : ∀ e ∈ R₀, e.2 ≠ .waqiMakhtum)
    (hR : (basma, Idaa.Naw.waqiMakhtum) ∈ R) :
    (∀ m s q, taghyir (qaidaW jadwal) (usulW R₀ B) (usulW R B) (.mafhum m s q) ↔ Waqi.hukm R B jadwal m s q = .mafhum) ∧
    (qadaya.map (hukmQ R)).count .mafhum = 20 ∧ qadaya.length = 47 ∧
    ∀ p, ¬ taghyir (qaidaW jadwal) (jam (usulW R₀ B) (usulW R B)) (usulW R B) p :=
  ⟨fun m s q => (khatm_waqia h B jadwal m s q).trans ⟨And.left, fun g => ⟨g, Waqi.la_mafhum_bila_khatm R₀ h₀ B jadwal m s q⟩⟩,
    (ihsa_ala_kull_sijill R hR).1, ihsa.1, tikrar _ _ _⟩

/-! ## ٣. شبكةُ المدلول: إيداعُ قانونٍ معجميٍّ واقعة -/

open Madlul.Shabaka in
/-- أصولُ الشبكة قائمةً. -/
def usulSh (sh : Shabaka) : List Madlul.Shabaka.Qawl :=
  sh.qabiliyyat.map (fun x => .qabiliyya x.1 x.2) ++ sh.mafooliyyat.map (fun x => .mafooliyya x.1 x.2) ++
  sh.sababiyyat.map (fun x => .sababiyya x.1 x.2) ++ sh.halat.map (fun x => .hala x.1 x.2) ++
  sh.tasmiyat.map (fun x => .tasmiya x.1 x.2) ++ sh.qawaninMujam.map (fun x => .qanunMujam x.1 x.2)

open Madlul.Shabaka in
theorem mem_usulSh (sh : Shabaka) (p : Madlul.Shabaka.Qawl) : p ∈ usulSh sh ↔ sh.aslB p = true := by
  cases p <;> simp [usulSh, Shabaka.aslB]

open Madlul.Shabaka in
/-- **فترخيصُ كلّ شبكةٍ محسوبٌ بعينه.** -/
theorem shabaka_hisab (sh : Shabaka) (p : Madlul.Shabaka.Qawl) :
    p ∈ (hisab (qaidaOf sh) (usulSh sh)).1 ↔ Murakhkhas (qaidaOf sh) (fun y => sh.aslB y = true) p := by
  have e : (· ∈ usulSh sh) = fun y => sh.aslB y = true := funext fun y => propext (mem_usulSh sh y)
  rw [mem_hisab, e]

open Madlul.Shabaka in
/-- قوانينُ الشبكة من صفوفها: الهيئاتُ الخمس. -/
theorem mem_qawaninSh (sh : Shabaka) (r : Qanun Madlul.Shabaka.Qawl) : r ∈ (qaidaOf sh).qawanin ↔
    (∃ j f m, (j, f) ∈ sh.qabiliyyat ∧ (f, m) ∈ sh.mafooliyyat ∧ r = ⟨"ش1", [.qabiliyya j f, .mafooliyya f m], .nisba j f m⟩) ∨
    (∃ f m x, (f, m) ∈ sh.mafooliyyat ∧ (x, f) ∈ sh.tasmiyat ∧ r = ⟨"ش2", [.mafooliyya f m, .tasmiya x f], .sifa m x⟩) ∨
    (∃ x f, (x, f) ∈ sh.tasmiyat ∧ r = ⟨"ش3", [.tasmiya x f], .yufal x f⟩) ∨
    (∃ j f m b, (j, f) ∈ sh.qabiliyyat ∧ (f, m) ∈ sh.mafooliyyat ∧ (m, b) ∈ sh.sababiyyat ∧
      r = ⟨"ش4", [.nisba j f m, .sababiyya m b], .natija j b⟩) ∨
    (∃ h f x, (h, f) ∈ sh.qawaninMujam ∧ (x, f) ∈ sh.tasmiyat ∧ r = ⟨"ش5", [.qanunMujam h f, .tasmiya x f], .jinsSifa h x⟩) := by
  simp only [qaidaOf, List.mem_append, List.mem_flatMap, List.mem_filterMap, List.mem_map]
  constructor
  · rintro ((((⟨⟨j, f⟩, hj, ⟨f', m⟩, hf, hr⟩ | ⟨⟨f, m⟩, hf, ⟨x, f'⟩, hs, hr⟩) | ⟨⟨x, f⟩, hs, rfl⟩) |
      ⟨⟨j, f⟩, hj, ⟨f', m⟩, hf, ⟨m', b⟩, hb, hr⟩) | ⟨⟨h, f⟩, hh, ⟨x, f'⟩, hs, hr⟩)
    · obtain ⟨e, hr⟩ := Option.ite_none_right_eq_some.1 hr
      cases beq_iff_eq.1 e
      exact .inl ⟨_, _, _, hj, hf, (Option.some.inj hr).symm⟩
    · obtain ⟨e, hr⟩ := Option.ite_none_right_eq_some.1 hr
      cases beq_iff_eq.1 e
      exact .inr (.inl ⟨_, _, _, hf, hs, (Option.some.inj hr).symm⟩)
    · exact .inr (.inr (.inl ⟨_, _, hs, rfl⟩))
    · obtain ⟨e, hr⟩ := Option.ite_none_right_eq_some.1 hr
      obtain ⟨e₁, e₂⟩ := Bool.and_eq_true_iff.1 e
      cases beq_iff_eq.1 e₁
      cases beq_iff_eq.1 e₂
      exact .inr (.inr (.inr (.inl ⟨_, _, _, _, hj, hf, hb, (Option.some.inj hr).symm⟩)))
    · obtain ⟨e, hr⟩ := Option.ite_none_right_eq_some.1 hr
      cases beq_iff_eq.1 e
      exact .inr (.inr (.inr (.inr ⟨_, _, _, hh, hs, (Option.some.inj hr).symm⟩)))
  · rintro (⟨j, f, m, hj, hf, rfl⟩ | ⟨f, m, x, hf, hs, rfl⟩ | ⟨x, f, hs, rfl⟩ | ⟨j, f, m, b, hj, hf, hb, rfl⟩ | ⟨h, f, x, hh, hs, rfl⟩)
    · exact .inl (.inl (.inl (.inl ⟨(j, f), hj, (f, m), hf, by simp⟩)))
    · exact .inl (.inl (.inl (.inr ⟨(f, m), hf, (x, f), hs, by simp⟩)))
    · exact .inl (.inl (.inr ⟨(x, f), hs, rfl⟩))
    · exact .inl (.inr ⟨(j, f), hj, (f, m), hf, (m, b), hb, by simp⟩)
    · exact .inr ⟨(h, f), hh, (x, f), hs, by simp⟩

open Madlul.Shabaka in
/-- **والقاعدةُ بعد الإيداع على الصفوف القديمة هي القديمةُ في ما ترخّصه:** كلُّ صفٍّ في الأولى صفٌّ في الثانية، فما تزيده الثانيةُ من قوانينَ في مقدّمات كلٍّ منها صفٌّ جديد. -/
theorem shabaka_qaida_sawa {sh sh' : Shabaka} (h : ∀ p, sh.aslB p = true → sh'.aslB p = true) (p : Madlul.Shabaka.Qawl) :
    Murakhkhas (qaidaOf sh') (fun y => sh.aslB y = true) p ↔ Murakhkhas (qaidaOf sh) (fun y => sh.aslB y = true) p := by
  have fi : ∀ (l : List (String × String)) (x : String × String), l.contains x = true ↔ x ∈ l := fun l x => by simp
  constructor
  · refine hal_asghar (fun _ hx => .asl hx) (fun r hr hm => ?_) p
    have sem : ∀ m ∈ r.muqaddimat, sh.semB m = true := fun m hm' => shabaka_salima sh m (hm m hm')
    refine .qanun r ((mem_qawaninSh sh r).2 ?_) hm
    rcases (mem_qawaninSh sh' r).1 hr with ⟨j, f, m, _, _, rfl⟩ | ⟨f, m, x, _, _, rfl⟩ | ⟨x, f, _, rfl⟩ | ⟨j, f, m, b, _, _, _, rfl⟩ |
      ⟨g, f, x, _, _, rfl⟩ <;> simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at sem
    · exact .inl ⟨_, _, _, (fi _ _).1 sem.1, (fi _ _).1 sem.2, rfl⟩
    · exact .inr (.inl ⟨_, _, _, (fi _ _).1 sem.1, (fi _ _).1 sem.2, rfl⟩)
    · exact .inr (.inr (.inl ⟨_, _, (fi _ _).1 sem, rfl⟩))
    · have hn := Bool.and_eq_true_iff.1 sem.1
      exact .inr (.inr (.inr (.inl ⟨_, _, _, _, (fi _ _).1 hn.1, (fi _ _).1 hn.2, (fi _ _).1 sem.2, rfl⟩)))
    · exact .inr (.inr (.inr (.inr ⟨_, _, _, (fi _ _).1 sem.1, (fi _ _).1 sem.2, rfl⟩)))
  · refine hal_asghar (fun _ hx => .asl hx) (fun r hr hm => .qanun r ((mem_qawaninSh sh' r).2 ?_) hm) p
    have q1 : ∀ x ∈ sh.qabiliyyat, x ∈ sh'.qabiliyyat := fun x hx => (fi _ _).1 (h (.qabiliyya x.1 x.2) ((fi _ _).2 hx))
    have q2 : ∀ x ∈ sh.mafooliyyat, x ∈ sh'.mafooliyyat := fun x hx => (fi _ _).1 (h (.mafooliyya x.1 x.2) ((fi _ _).2 hx))
    have q3 : ∀ x ∈ sh.sababiyyat, x ∈ sh'.sababiyyat := fun x hx => (fi _ _).1 (h (.sababiyya x.1 x.2) ((fi _ _).2 hx))
    have q4 : ∀ x ∈ sh.tasmiyat, x ∈ sh'.tasmiyat := fun x hx => (fi _ _).1 (h (.tasmiya x.1 x.2) ((fi _ _).2 hx))
    have q5 : ∀ x ∈ sh.qawaninMujam, x ∈ sh'.qawaninMujam := fun x hx => (fi _ _).1 (h (.qanunMujam x.1 x.2) ((fi _ _).2 hx))
    rcases (mem_qawaninSh sh r).1 hr with ⟨j, f, m, a, b, e⟩ | ⟨f, m, x, a, b, e⟩ | ⟨x, f, a, e⟩ | ⟨j, f, m, b, a, c, d, e⟩ | ⟨g, f, x, a, b, e⟩
    · exact .inl ⟨_, _, _, q1 _ a, q2 _ b, e⟩
    · exact .inr (.inl ⟨_, _, _, q2 _ a, q4 _ b, e⟩)
    · exact .inr (.inr (.inl ⟨_, _, q4 _ a, e⟩))
    · exact .inr (.inr (.inr (.inl ⟨_, _, _, _, q1 _ a, q2 _ c, q3 _ d, e⟩)))
    · exact .inr (.inr (.inr (.inr ⟨_, _, _, q5 _ a, q4 _ b, e⟩)))

open Madlul.Shabaka in
/-- **فكلُّ إيداعِ صفوفٍ واقعة:** تغييرُها على القاعدة بعد الإيداع هو ما ترخّصه الشبكةُ بعده ولم ترخّصه قبله، كلٌّ بقاعدتها. -/
theorem shabaka_idaa {sh sh' : Shabaka} (h : ∀ p, sh.aslB p = true → sh'.aslB p = true) (p : Madlul.Shabaka.Qawl) :
    taghyir (qaidaOf sh') (fun y => sh.aslB y = true) (fun y => sh'.aslB y = true) p ↔
      Murakhkhas (qaidaOf sh') (fun y => sh'.aslB y = true) p ∧ ¬ Murakhkhas (qaidaOf sh) (fun y => sh.aslB y = true) p := by
  rw [taghyir_ziyada _ h, shabaka_qaida_sawa h]

open Madlul.Shabaka in
/-- تغييرُ الشبكة بالإيداع قائمةً. -/
def taghyirSh (sh sh' : Shabaka) : List Madlul.Shabaka.Qawl := taghyirL (qaidaOf sh') (usulSh sh) (usulSh sh')

open Madlul.Shabaka in
theorem mem_taghyirSh {sh sh' : Shabaka} (h : ∀ p, sh.aslB p = true → sh'.aslB p = true) (p : Madlul.Shabaka.Qawl) :
    p ∈ taghyirSh sh sh' ↔
      Murakhkhas (qaidaOf sh') (fun y => sh'.aslB y = true) p ∧ ¬ Murakhkhas (qaidaOf sh) (fun y => sh.aslB y = true) p := by
  have e : ∀ sh, (· ∈ usulSh sh) = fun y => sh.aslB y = true := fun sh => funext fun y => propext (mem_usulSh sh y)
  unfold taghyirSh
  rw [mem_taghyirL, e, e, shabaka_idaa h]

open Madlul.Shabaka in
/-- **على شبكة المالك المودَعة أمثلتُها:** إيداعُ قانون اللسان (س16599) يزيد نفسَه و«السائل شراب» وحدهما؛ وسحبُه من القاعدة نفسِها يُسقطهما وحدهما؛ وسحبُ «الماء مفعولُ الشرب» يُسقط معه خمسًا. -/
theorem shabaka_waqia :
    taghyirSh shabaka shabaka' = [.qanunMujam "سائل" "شرب", .jinsSifa "سائل" "شراب"] ∧
    saqitL qaida' (usulSh shabaka') [.qanunMujam "سائل" "شرب"] = [.qanunMujam "سائل" "شرب", .jinsSifa "سائل" "شراب"] ∧
    saqitL qaida' (usulSh shabaka') [.mafooliyya "شرب" "الماء"] =
      [.mafooliyya "شرب" "الماء", .nisba "الحيوان" "شرب" "الماء", .nisba "الإنسان" "شرب" "الماء", .sifa "الماء" "شراب",
        .natija "الحيوان" "الريّ", .natija "الإنسان" "الريّ"] := by decide +kernel

/-! ## ٤. العقدُ الناظم -/

section Aqd
variable {P : Type} [DecidableEq P]

/-- **والعقدُ يحكم «مرخَّص» لسلسلةٍ ما إذا وفقط إذا رخّصت قاعدتُه القولَ على أصوله.** -/
theorem nizam_tamm (n : NizamMarifi.NizamMarifi P) (p : P) :
    (∃ ks, n.hukm ⟨p, ks⟩ = .P) ↔ Murakhkhas n.qaida (fun x => n.aslB x = true) p := by
  rw [fahis_tamm]
  exact ⟨fun ⟨ks, h⟩ => ⟨ks, (n.hukm_P_iff _).1 h⟩, fun ⟨ks, h⟩ => ⟨ks, (n.hukm_P_iff _).2 h⟩⟩

/-- نظامٌ زيد في سجلّه. -/
def ziyadatSijill (n : NizamMarifi.NizamMarifi P) (z : List (String × Idaa.Naw)) : NizamMarifi.NizamMarifi P :=
  { n with sijill := n.sijill ++ z }

/-- **والواقعةُ فيه زيادةٌ في السجلّ:** تغييرُها ما يحكم العقدُ بعدها «مرخَّص» لسلسلةٍ له، ولم يكن يحكم به لسلسلةٍ قبلها. -/
theorem nizam_idaa (n : NizamMarifi.NizamMarifi P) (z : List (String × Idaa.Naw)) (p : P) :
    taghyir n.qaida (fun x => n.aslB x = true) (fun x => (ziyadatSijill n z).aslB x = true) p ↔
      (∃ ks, (ziyadatSijill n z).hukm ⟨p, ks⟩ = .P) ∧ ¬ ∃ ks, n.hukm ⟨p, ks⟩ = .P := by
  rw [taghyir_ziyada, nizam_tamm, nizam_tamm]
  · exact Iff.rfl
  · intro x hx
    unfold NizamMarifi.NizamMarifi.aslB at hx ⊢
    rw [Bool.and_eq_true] at hx ⊢
    refine ⟨hx.1, ?_⟩
    have hb := hx.2
    unfold Idaa.aslMusajjal at hb ⊢
    show (match n.sanad? x with
      | some s => ((n.sijill ++ z).map Prod.fst).any fun b => !b.isEmpty && s.startsWith b
      | none => false) = true
    split at hb
    · rename_i e
      rw [e]
      simp only [List.map_append, List.any_append, hb, Bool.true_or]
    · exact absurd hb Bool.false_ne_true

end Aqd

end Nizam.AtharTaghyir
