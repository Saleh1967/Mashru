import Awzan.AwzanIrab

/-!
# دوالُّ الجملة ورأسُ الإسناد، والمنطوقُ والمفهوم، والمقامُ والزمنُ والأسلوب، والحكمُ الثلاثيّ

* **النِّسَب** الثلاث بلفظ ج3 (السطر 363)، بقرار المالك بلا تغيير: الإسنادية، التقييدية، الإضافية (`Nisba`).
* **الجملة** (`Jumla`) خمسةُ أنماط:
  * اسميّةٌ خبرُها مفرد.
  * اسميّةٌ خبرُها جملة: جملةٌ برأسها في محلّ مفرد.
  * اسميّةٌ خبرُها شبهُ جملة.
  * فعليّة.
  * جملةٌ مقيَّدة.

  وشبهُ الجملة لا رأسَ له.
* **وحدةُ رأس الإسناد** (`ras_wahid`): الإسنادُ المقرَّرُ واحدٌ هو الرأس، وما سواه في محلّ، مهما تداخلت الجمل.
* **الإسنادُ أوّلُ النِّسَب** في كلّ جملة (`isnad_awwalan`). وكلُّ إسناديّةٍ رأسُ جملةٍ ما (`isnad_ras`).
* **المنطوقُ والمفهوم** (ج3، السطران 516 و518): المنطوقُ ما دلّ عليه اللفظ، والمفهومُ ما دلّ عليه معناه. والمفهومُ لازمُ
  المنطوق ذهنًا (السطر 530: «مفهوم الموافقة من الدلالة الالتزامية»). وكلُّ مستفادٍ إمّا منطوقٌ وإمّا مفهوم،
  ولا يجتمعان (`la_thalith`).
* **المقام**: أحرفُ المضارعة «أنيت» تعطي المتكلّمَ والمخاطبَ والغائبَ ليفًا. لا تلتبس إلّا التاء، والثلاثةُ مستوفاة
  (`maqam_ihata`، `ta_wahdaha`).
* **الزمن**: الهيئةُ تعطي الزمن، والأداةُ تضيّقه: لم ولمّا إلى الماضي، ولن إلى المستقبل (جدولُ العوامل). فلا زمنَ فارغ
  (`zaman_ghayr_farigh`).
* **الأسلوب**: الخبرُ أو الإنشاءُ بأنواعه الخمسة في جدول العوامل، ولا ثالث (`khabar_aw_insha`).
* **الحكم** على الفاعلية فوق الترخيص (المادّة ١٠): حقيقةٌ إن شُهدت قابليّةُ الجنس للحدث، أو مجازٌ برخصةٍ مسمّاة، أو لا
  حكم. والغيابُ ليس امتناعًا (`hukm_thulathi`، `ghiyab_laysa_imtina`).
-/

set_option autoImplicit false

namespace AwzanJumla

open AwzanDalala AwzanIrab

/-- النِّسَبُ الثلاث بلفظ ج3 (السطر 363 من المودَع). -/
inductive Nisba | isnadiyya | taqyidiyya | idafiyya
deriving DecidableEq, Repr

/-- الحدّ: لفظٌ مفردٌ بموضعه ومسمّاه (مطابقته). -/
structure Hadd where
  mawdi : Nat
  musamma : List Nat
deriving DecidableEq, Repr

/-- القيد: تقييديّةٌ أو إضافيّة على موضع. -/
structure Qayd where
  ala : Nat
  nisba : Nisba
  musamma : List Nat
deriving DecidableEq, Repr

/-- أنماطُ الجملة. -/
inductive Jumla where
  | ismiyya (mubtada khabar : Hadd)
  | ismiyyaJ (mubtada : Hadd) (khabar : Jumla)
  | ismiyyaS (mubtada : Hadd) (harf : Nat) (majrur : Hadd)
  | filiyya (fil facil : Hadd)
  | muqayyada (j : Jumla) (q : Qayd)

/-- رأسُ الإسناد: (موضعُ المسند إليه، موضعُ المسند). -/
def ras : Jumla → Nat × Nat
  | .ismiyya m k => (m.mawdi, k.mawdi)
  | .ismiyyaJ m j => (m.mawdi, (ras j).2)
  | .ismiyyaS m _ x => (m.mawdi, x.mawdi)
  | .filiyya f a => (a.mawdi, f.mawdi)
  | .muqayyada j _ => ras j

/-- كلُّ إسنادٍ في الجملة بعمقه: صفرٌ للمقرَّر، وما فوقه في محلّ. -/
def isnadat : Jumla → List ((Nat × Nat) × Nat)
  | .ismiyya m k => [((m.mawdi, k.mawdi), 0)]
  | .ismiyyaJ m j => ((m.mawdi, (ras j).2), 0) :: (isnadat j).map (fun e => (e.1, e.2 + 1))
  | .ismiyyaS m _ x => [((m.mawdi, x.mawdi), 0)]
  | .filiyya f a => [((a.mawdi, f.mawdi), 0)]
  | .muqayyada j _ => isnadat j

theorem filter_succ_nil (l : List ((Nat × Nat) × Nat)) :
    (l.map (fun e => (e.1, e.2 + 1))).filter (fun e => e.2 == 0) = [] := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [List.map_cons, List.filter_cons, ih]

/-- **وحدةُ رأس الإسناد**. -/
theorem ras_wahid : ∀ j : Jumla, (isnadat j).filter (fun e => e.2 == 0) = [(ras j, 0)] := by
  intro j
  induction j with
  | ismiyya m k => rfl
  | ismiyyaJ m j _ =>
    show (((m.mawdi, (ras j).2), 0) :: (isnadat j).map (fun e => (e.1, e.2 + 1))).filter (fun e => e.2 == 0) = _
    rw [List.filter_cons]
    simp only [beq_self_eq_true, if_true, filter_succ_nil]
    rfl
  | ismiyyaS m h x => rfl
  | filiyya f a => rfl
  | muqayyada j q ih => exact ih

/-- النِّسَبُ في الجملة. -/
def nisabOf : Jumla → List Nisba
  | .ismiyya .. => [.isnadiyya]
  | .ismiyyaJ _ j => .isnadiyya :: nisabOf j
  | .ismiyyaS .. => [.isnadiyya, .idafiyya]
  | .filiyya .. => [.isnadiyya]
  | .muqayyada j q => nisabOf j ++ [q.nisba]

/-- **مركزُ الجملة الإسناد**: أوّلُ نِسَبها إسناديّة. -/
theorem isnad_awwalan : ∀ j : Jumla, (nisabOf j).head? = some .isnadiyya := by
  intro j
  induction j with
  | ismiyya => rfl
  | ismiyyaJ => rfl
  | ismiyyaS => rfl
  | filiyya => rfl
  | muqayyada j q ih =>
    show (nisabOf j ++ [q.nisba]).head? = _
    cases h : nisabOf j with
    | nil => rw [h] at ih; simp at ih
    | cons a t => rw [h] at ih; simpa using ih

/-- القيودُ غيرُ إسناديّة. -/
def quyudOk : Jumla → Bool
  | .ismiyyaJ _ j => quyudOk j
  | .muqayyada j q => quyudOk j && q.nisba != .isnadiyya
  | _ => true

/-- **كلُّ إسناديّةٍ رأسُ جملةٍ ما**: عددُ الإسناديّات عددُ الإسنادات، مقرَّرِها وما في محلّ. -/
theorem isnad_ras : ∀ j : Jumla, quyudOk j = true →
    (nisabOf j).count .isnadiyya = (isnadat j).length := by
  intro j
  induction j with
  | ismiyya => intro _; rfl
  | ismiyyaJ m j ih =>
    intro h
    show (Nisba.isnadiyya :: nisabOf j).count .isnadiyya = (((m.mawdi, (ras j).2), 0) :: (isnadat j).map _).length
    rw [List.count_cons_self, List.length_cons, List.length_map, ih h]
  | ismiyyaS => intro _; rfl
  | filiyya => intro _; rfl
  | muqayyada j q ih =>
    intro h
    simp only [quyudOk, Bool.and_eq_true, bne_iff_ne, ne_eq] at h
    show (nisabOf j ++ [q.nisba]).count .isnadiyya = (isnadat j).length
    rw [List.count_append, ih h.1]
    have : ([q.nisba] : List Nisba).count .isnadiyya = 0 := by
      cases hq : q.nisba with
      | isnadiyya => exact absurd hq h.2
      | taqyidiyya => rfl
      | idafiyya => rfl
    omega

/-- شبهُ الجملة وحدَه: حرفُ إضافةٍ ومجرور، نسبتُه إضافيّة، ولا رأسَ له. -/
structure Shibh where
  harf : Nat
  majrur : Hadd

def shibhNisab (_ : Shibh) : List Nisba := [.idafiyya]

theorem shibh_la_isnad (s : Shibh) : Nisba.isnadiyya ∉ shibhNisab s := by simp [shibhNisab]

/-! ## المنطوقُ والمفهوم -/

/-- المنطوق: مسمّياتُ الحدود في محلّ النطق. -/
def mantuq : Jumla → List Nat
  | .ismiyya m k => m.musamma ++ k.musamma
  | .ismiyyaJ m j => m.musamma ++ mantuq j
  | .ismiyyaS m _ x => m.musamma ++ x.musamma
  | .filiyya f a => f.musamma ++ a.musamma
  | .muqayyada j q => mantuq j ++ q.musamma

/-- المفهوم: لازمُ المنطوق ذهنًا خطوةً على لوازم L. -/
def mafhum (L : List (Nat × Nat)) (j : Jumla) : List Nat := iltizam L (mantuq j)

/-- المستفادُ من الجملة: منطوقُها ثمّ مفهومُها. -/
def mustafad (L : List (Nat × Nat)) (j : Jumla) : List Nat := mantuq j ++ mafhum L j

/-- **لا ثالثَ لهما ولا يجتمعان**: كلُّ مستفادٍ منطوقٌ لا مفهوم، أو مفهومٌ لا منطوق. -/
theorem la_thalith (L : List (Nat × Nat)) (j : Jumla) :
    ∀ x ∈ mustafad L j, (x ∈ mantuq j ∧ x ∉ mafhum L j) ∨ (x ∈ mafhum L j ∧ x ∉ mantuq j) := by
  intro x hx
  unfold mustafad at hx
  rcases List.mem_append.1 hx with h | h
  · left
    exact ⟨h, fun hm => iltizam_kharij L (mantuq j) x hm h⟩
  · right
    exact ⟨h, iltizam_kharij L (mantuq j) x h⟩

/-! ## المقامُ والزمنُ والأسلوب -/

inductive Shakhs | mutakallim | mukhatab | ghaib
deriving DecidableEq, Repr

/-- حرفُ المضارعة (بحامله في NABT: ء 28، ن 24، ت 2، ي 27) ← المقام. -/
def maqamOf : Nat → List Shakhs
  | 28 => [.mutakallim]
  | 24 => [.mutakallim]
  | 2 => [.mukhatab, .ghaib]
  | 27 => [.ghaib]
  | _ => []

def unayt : List Nat := [28, 24, 2, 27]

theorem maqam_ihata : [Shakhs.mutakallim, .mukhatab, .ghaib].all (fun s => (unayt.flatMap maqamOf).contains s) = true := by
  decide

theorem ta_wahdaha : unayt.filter (fun c => 1 < (maqamOf c).length) = [2] := by decide

inductive Zaman | madi | hal | mustaqbal
deriving DecidableEq, Repr

inductive Hayaa | madi | mudari | amr
deriving DecidableEq, Repr

def zamanHayaa : Hayaa → List Zaman
  | .madi => [.madi]
  | .mudari => [.hal, .mustaqbal]
  | .amr => [.mustaqbal]

/-- أداةُ الزمن في المضارع (جدولُ العوامل: «لم … تنفيه للماضي»، «لما … حتى زمن الكلام»، و«لن … للنفي» في المستقبل). -/
def adatZaman : String → Option (List Zaman)
  | "لم" => some [.madi]
  | "لما" => some [.madi]
  | "لن" => some [.mustaqbal]
  | "س" => some [.mustaqbal]
  | "سوف" => some [.mustaqbal]
  | _ => none

def zaman (h : Hayaa) (a : Option String) : List Zaman :=
  if h = .mudari then (match a.bind adatZaman with
    | some z => z
    | none => zamanHayaa h) else zamanHayaa h

theorem adat_ne : ∀ (s : String) (z : List Zaman), adatZaman s = some z → z ≠ [] := by
  intro s z h
  unfold adatZaman at h
  split at h <;> first | (injection h with h'; subst h'; simp) | exact absurd h (by simp)

theorem zaman_ghayr_farigh : ∀ h a, zaman h a ≠ [] := by
  intro h a
  unfold zaman
  by_cases hm : h = .mudari
  · rw [if_pos hm]
    cases hb : a.bind adatZaman with
    | none => subst hm; simp [zamanHayaa]
    | some z =>
      show z ≠ []
      cases a with
      | none => simp at hb
      | some s => exact adat_ne s z (by simpa using hb)
  · rw [if_neg hm]
    cases h <;> simp [zamanHayaa]

theorem lam_madi : zaman .mudari (some "لم") = [.madi] := by decide
theorem lan_mustaqbal : zaman .mudari (some "لن") = [.mustaqbal] := by decide

/-- الأسلوب: الخبرُ أو الإنشاء، كما في عمود «الأسلوب» من جدول العوامل. -/
def inshaB (u : String) : Bool := u != "الخبر"

theorem khabar_aw_insha : awamil.all (fun a => (a.2.1 == "الخبر") != inshaB a.2.1) = true ∧
    (awamil.filter (fun a => inshaB a.2.1)).length = 18 := by decide

/-! ## الحكمُ على الفاعلية فوق الترخيص (المادّة ١٠) -/

inductive Hukm | haqiqa | majaz (rukhsa : String) | laHukm
deriving DecidableEq, Repr

/-- Q: قابليّاتٌ مشهودة (جنس، حدث)؛ R: رخصُ مجازٍ مسمّاة (جنس، حدث، اسمُ العلاقة). -/
def hukmFacil (Q : List (Nat × Nat)) (R : List (Nat × Nat × String)) (jins hadath : Nat) : Hukm :=
  if (jins, hadath) ∈ Q then .haqiqa
  else match R.find? (fun m => m.1 == jins && m.2.1 == hadath) with
    | some m => .majaz m.2.2
    | none => .laHukm

theorem hukm_thulathi (Q : List (Nat × Nat)) (R : List (Nat × Nat × String)) (j h : Nat) :
    hukmFacil Q R j h = .haqiqa ∨ (∃ r, hukmFacil Q R j h = .majaz r) ∨ hukmFacil Q R j h = .laHukm := by
  unfold hukmFacil
  split
  · left; rfl
  · split
    · right; left; exact ⟨_, rfl⟩
    · right; right; rfl

/-- **الغيابُ ليس امتناعًا**: ما لا شاهدَ له ولا رخصة فحكمُه «لا حكم»، لا «ممتنع». -/
theorem ghiyab_laysa_imtina (Q : List (Nat × Nat)) (R : List (Nat × Nat × String)) (j h : Nat)
    (hq : (j, h) ∉ Q) (hr : R.find? (fun m => m.1 == j && m.2.1 == h) = none) : hukmFacil Q R j h = .laHukm := by
  unfold hukmFacil
  rw [if_neg hq, hr]

end AwzanJumla

#print axioms AwzanJumla.ras_wahid
#print axioms AwzanJumla.isnad_awwalan
#print axioms AwzanJumla.isnad_ras
#print axioms AwzanJumla.shibh_la_isnad
#print axioms AwzanJumla.la_thalith
#print axioms AwzanJumla.maqam_ihata
#print axioms AwzanJumla.ta_wahdaha
#print axioms AwzanJumla.adat_ne
#print axioms AwzanJumla.zaman_ghayr_farigh
#print axioms AwzanJumla.lam_madi
#print axioms AwzanJumla.lan_mustaqbal
#print axioms AwzanJumla.khabar_aw_insha
#print axioms AwzanJumla.hukm_thulathi
#print axioms AwzanJumla.ghiyab_laysa_imtina
