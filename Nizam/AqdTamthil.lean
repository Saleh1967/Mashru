import Dal.Tamthil
import A116.AmaliyyaHafiza

/-!
# عقدُ التمثيل على البرامج: التركيب، والفرع بحارس، والاسترداد، والفجوةُ باسمها

**المصدر.** مواصفةٌ رفعها المالك في الجلسة (2026-12-10، 20:59 بتوقيت عمّان؛ `A116_FORMAL_VERIFICATION_AR.md`، الإصدار
`slge.a116-formal/1.0`، §5 و§6 و§12)، وأمرُه في الرسالة نفسِها: «نفذ في mash»، وقراءتُه نفّذ في Mashru قراءةُ البنّاء.
ملفّاها اللذان تسمّيهما (`Composition.lean`، `RecursiveContracts.lean`) لم يُرفعا ولم يوجدا في مستودعات المالك التي بلغها
البحث؛ فالبناءُ على نصّ المواصفة، بأسماء Mashru.

**ما هنا.**
- `Yumaththil eA eB F Fh`: عقدُ §5: ‎F̂(e_A a) = map e_B (F a)‎، والمساواةُ تشمل `none` (لا مطابقةَ على النجاح وحده)؛ وهو
  `A116.AmaliyyaHafiza.Yahfaz` على مرمِّزٍ دالّةٍ مجرّدة (`yahfaz_iff`).
  `tarkib_yumaththil`: العقدُ للعمليّتين عقدٌ لتركيبهما (`A116.AmaliyyaHafiza.tarkib` على مرمِّزاتٍ مجرّدة).
- `Barnamaj S`: عمليّةٌ أوّليّة باسمها، وتتابع، وفرعٌ بحارس، و`takhatti` (‎skip‎) يحفظ الحالة، وفجوةٌ باسمها؛ و`takrar`
  تكرارٌ محدودُ العدد من `takhatti` والتتابع. `Mutabiq e P P'`: البرنامجُ المرمَّز يطابق الدلاليّ، وشرطُ الفرع فيه ظاهر:
  الحارسُ المرمَّز يعطي حارسَ الدلالة على الحالة المرمَّزة. `mutabiq_yumaththil`: المطابقُ يحقّق العقد، لكلّ برنامج.
  `haris_lazim`: بلا شرط الحارس يسقط العقد (شاهد).
- الاستردادُ (§5): `tamthil_yustaradd` — نظيرُ ما تسمّيه المواصفةُ `recoverable_representation` — بفكٍّ ‎d(e s) = some s‎؛
  و`tarmiz_yustaradd` من `Dal.Tamthil.Tarmiz`، و`murakhkhas_yustaradd` من `A116.JisrWazaif.Murakhkhas`؛ و`tams_la_yustaradd`:
  مرمِّزٌ يطمس الفروق يحقّق العقدَ ولا فكَّ له.
- الثوابتُ (§5): `thabit_yahfaz` حفظٌ مشروطٌ بحفظ الأوّليّات؛ و`lashay_yahfaz` و`lashay_la_jawab`: ما يعيد `none` دائمًا يحفظ
  كلَّ ثابتٍ ولا يجيب.
- الأسبابُ (§6): `shaghghilS` يعيد تامًّا، أو محجوبًا باسم العمليّة، أو ناقصًا باسم الفجوة؛ `isqat_sabab`: إسقاطُ السبب يعطي
  الدلالةَ الجزئيّة نفسَها؛ `fajwa_naqis`، و`tatabu_naqis`/`tatabu_mahjub`؛ و`fajawat` الساكنة، و`naqis_fi_fajawat`،
  و`fajwa_ghayr_mukhtara` (فجوةٌ في فرعٍ لم يُختر تبقى في `fajawat` ولا يمرّ بها التنفيذ)؛ و`mutabiq_asbab`: الأسبابُ وأسماؤها
  محفوظةٌ تحت التمثيل.
- التغطيةُ (§12): `taghtiya_kharijiyya`، نظيرُ ما تسمّيه `external_coverage_transfer`: تنتقل التغطيةُ إلى التنفيذ المرمَّز
  **إذا** قُدّمت مقدّمةُ التغطية وصحّةُ الترجمة؛ ولا تُنتج المبرهنةُ مقدّمةَ التغطية.

**أقربُ الموجود في Mashru.** عقدُ §5 نفسُه في A116 المستورد: `A116.AmaliyyaHafiza.Yahfaz J K f g` ونصُّه ‎g (J.enc a) = (f a).map K.enc‎،
وتركيبُه `A116.AmaliyyaHafiza.tarkib`، ومعه `majal` و`rafd` و`marjii`؛ والجسرُ فيه `A116.JisrWazaif.Murakhkhas` يحمل فكًّا بمقدّمة الاسترداد
(`radd : ∀ a, dec (enc a) = some a`). فـ`Yumaththil` هنا هو `Yahfaz` نفسُه حين يكون المرمِّزان جسرين (`yahfaz_iff`، بالتعريف)، والاسترداد
من `radd` (`murakhkhas_yustaradd`)؛ وأُبقي `Yumaththil` على مرمِّزٍ دالّةٍ مجرّدة لأنّ §5 تحتاج مرمِّزًا يطمس الفروق ولا فكَّ له
(`tams_la_yustaradd`)، ولا يكون جسرًا. وسواها: `Dal.Tamthil` (نقلُ آلةٍ بترميزٍ لا يفقد: `naql_yahfaz_tashghil`)، و`A116.Tayy`
(`comp_law`: تركيبُ طيّين طيّ) و`Mawsua.Tayy`، و`Nizam.Phi` (التركيبُ الثلاثيّ)، و`Nizam.Shahada` (عقدُ الشهادة على الانتقال).

**ما ليس هنا.** أنّ كلّ عمليّةٍ مطلوبةٍ موجودةٌ في المكتبة؛ ولا أنّ الحارسَ المرمَّز هو الفاصلُ الصحيحُ لمسألة المجال (§5:
«مجرد إمكان حساب Boolean لا يثبت أنه الفاصل الصحيح لمسألة المجال»)؛ ولا اختيارُ شاهدٍ بديلٍ للفجوة (§6).
-/

namespace Nizam.AqdTamthil

/-! ## ١. العقدُ وتركيبُه -/

/-- عقدُ التمثيل: ‎F̂(e_A a) = map e_B (F a)‎، لكلّ ‎a‎، ومنه `none`. -/
def Yumaththil {A B A' B' : Type} (eA : A → A') (eB : B → B') (F : A → Option B) (Fh : A' → Option B') : Prop :=
  ∀ a, Fh (eA a) = (F a).map eB

/-- العقدُ يتركّب: لكلّ عمليّتين يتحقّق لهما. -/
theorem tarkib_yumaththil {A B C A' B' C' : Type} {eA : A → A'} {eB : B → B'} {eC : C → C'}
    {F : A → Option B} {G : B → Option C} {Fh : A' → Option B'} {Gh : B' → Option C'}
    (hF : Yumaththil eA eB F Fh) (hG : Yumaththil eB eC G Gh) :
    Yumaththil eA eC (fun a => (F a).bind G) (fun a' => (Fh a').bind Gh) := by
  intro a
  show (Fh (eA a)).bind Gh = ((F a).bind G).map eC
  rw [hF a]
  cases F a with
  | none => rfl
  | some b => exact hG b

/-- عقدُ A116 (`A116.AmaliyyaHafiza.Yahfaz`) هو هذا العقدُ على مرمِّزَي جسرين، بالتعريف. -/
theorem yahfaz_iff {A B A' B' : Type} (J : A116.JisrWazaif.Murakhkhas A B) (K : A116.JisrWazaif.Murakhkhas A' B')
    (f : A → Option A') (g : B → Option B') :
    A116.AmaliyyaHafiza.Yahfaz J K f g ↔ Yumaththil J.enc K.enc f g := Iff.rfl

/-! ## ٢. البرامج -/

/-- برنامجٌ على حالةٍ ‎S‎. -/
inductive Barnamaj (S : Type) where
  | awwali (ism : String) (f : S → Option S)
  | tatabu (p q : Barnamaj S)
  | far (g : S → Bool) (p q : Barnamaj S)
  | takhatti
  | fajwa (ism : String)

namespace Barnamaj

variable {S : Type}

/-- الدلالةُ الجزئيّة: `none` لا نتيجة. -/
def shaghghil : Barnamaj S → S → Option S
  | awwali _ f, s => f s
  | tatabu p q, s => (shaghghil p s).bind (shaghghil q)
  | far g p q, s => if g s then shaghghil p s else shaghghil q s
  | takhatti, s => some s
  | fajwa _, _ => none

/-- ‎skip‎ يحفظ الحالة فعلًا. -/
theorem takhatti_yahfaz (s : S) : shaghghil takhatti s = some s := rfl

/-- التكرارُ ‎k‎ مرّاتٍ من `takhatti` والتتابع. -/
def takrar : Nat → Barnamaj S → Barnamaj S
  | 0, _ => takhatti
  | k + 1, p => tatabu p (takrar k p)

theorem takrar_sifr (p : Barnamaj S) (s : S) : shaghghil (takrar 0 p) s = some s := rfl

theorem takrar_succ (k : Nat) (p : Barnamaj S) (s : S) :
    shaghghil (takrar (k + 1) p) s = (shaghghil p s).bind (shaghghil (takrar k p)) := rfl

end Barnamaj

open Barnamaj

/-- البرنامجُ المرمَّز ‎P'‎ يطابق الدلاليّ ‎P‎ تحت المرمِّز ‎e‎: كلُّ أوّليٍّ بعقده وباسمه، والفرعُ بشرط الحارس. -/
inductive Mutabiq {S S' : Type} (e : S → S') : Barnamaj S → Barnamaj S' → Prop
  | awwali (ism : String) {f : S → Option S} {f' : S' → Option S'} :
      Yumaththil e e f f' → Mutabiq e (awwali ism f) (awwali ism f')
  | tatabu {p q : Barnamaj S} {p' q' : Barnamaj S'} :
      Mutabiq e p p' → Mutabiq e q q' → Mutabiq e (tatabu p q) (tatabu p' q')
  | far {g : S → Bool} {g' : S' → Bool} {p q : Barnamaj S} {p' q' : Barnamaj S'} :
      (∀ s, g' (e s) = g s) → Mutabiq e p p' → Mutabiq e q q' → Mutabiq e (far g p q) (far g' p' q')
  | takhatti : Mutabiq e takhatti takhatti
  | fajwa (ism : String) : Mutabiq e (fajwa ism) (fajwa ism)

/-- المطابقُ يحقّق العقد، لكلّ برنامج. -/
theorem mutabiq_yumaththil {S S' : Type} {e : S → S'} {P : Barnamaj S} {P' : Barnamaj S'}
    (h : Mutabiq e P P') : Yumaththil e e (shaghghil P) (shaghghil P') := by
  induction h with
  | awwali ism hf => exact hf
  | tatabu _ _ ihp ihq => exact tarkib_yumaththil ihp ihq
  | far hg _ _ ihp ihq =>
    intro s
    simp only [shaghghil]
    rw [hg s]
    split
    · exact ihp s
    · exact ihq s
  | takhatti => intro s; rfl
  | fajwa ism => intro s; rfl

/-- شرطُ الحارس لازم: حارسٌ مرمَّزٌ يخالف الدلاليَّ يُسقط العقد (شاهد). -/
theorem haris_lazim :
    ¬ Yumaththil (id : Bool → Bool) id
      (shaghghil (far id (awwali "a" fun _ => some true) (awwali "b" fun _ => some false)))
      (shaghghil (far not (awwali "a" fun _ => some true) (awwali "b" fun _ => some false))) := by
  intro h
  have := h true
  simp [shaghghil] at this

/-! ## ٣. الاسترداد -/

/-- الاستردادُ بفكٍّ ‎d(e s) = some s‎: نتيجةُ الحساب المرمَّز تُفكّ إلى نتيجة الدلالة، لكلّ حالة. -/
theorem tamthil_yustaradd {S S' : Type} (e : S → S') (d : S' → Option S) (hd : ∀ s, d (e s) = some s)
    {F : S → Option S} {Fh : S' → Option S'} (h : Yumaththil e e F Fh) (s : S) :
    (Fh (e s)).bind d = F s := by
  rw [h s]
  cases F s with
  | none => rfl
  | some t => exact hd t

/-- الاستردادُ بترميزٍ من `Dal.Tamthil.Tarmiz`. -/
theorem tarmiz_yustaradd {S S' : Type} (E : Dal.Tamthil.Tarmiz S S')
    {F : S → Option S} {Fh : S' → Option S'} (h : Yumaththil E.tayy E.tayy F Fh) (s : S) :
    (Fh (E.tayy s)).map E.fakk = F s := by
  rw [h s]
  cases F s with
  | none => rfl
  | some t => exact congrArg some (E.fakk_tayy t)

/-- الاستردادُ بجسرٍ من A116: مقدّمتُه `radd`. -/
theorem murakhkhas_yustaradd {S S' : Type} (J : A116.JisrWazaif.Murakhkhas S S')
    {F : S → Option S} {Fh : S' → Option S'} (h : A116.AmaliyyaHafiza.Yahfaz J J F Fh) (s : S) :
    (Fh (J.enc s)).bind J.dec = F s :=
  tamthil_yustaradd J.enc J.dec J.radd h s

/-- مرمِّزٌ يطمس الفروق يحقّق العقدَ ولا فكَّ له: فالعقدُ وحده ليس حفظًا للهويّة. -/
theorem tams_la_yustaradd :
    Yumaththil (fun _ : Bool => ()) (fun _ : Bool => ()) (fun s => some (!s)) (fun _ => some ()) ∧
      ¬ ∃ d : Unit → Option Bool, ∀ s, d ((fun _ : Bool => ()) s) = some s := by
  refine ⟨fun _ => rfl, ?_⟩
  rintro ⟨d, hd⟩
  have h1 := hd true
  have h2 := hd false
  simp only at h1 h2
  rw [h1] at h2
  cases h2

/-! ## ٤. الثوابت -/

/-- ‎f‎ تحفظ ‎I‎: إن صدق على المدخل وأخرجت ‎t‎ صدق على ‎t‎ (صحّةٌ جزئيّة). -/
def Yahfaz {S : Type} (I : S → Prop) (f : S → Option S) : Prop := ∀ s t, I s → f s = some t → I t

/-- كلُّ أوّليٍّ في البرنامج يحفظ ‎I‎. -/
def AwwaliYahfaz {S : Type} (I : S → Prop) : Barnamaj S → Prop
  | awwali _ f => Yahfaz I f
  | tatabu p q => AwwaliYahfaz I p ∧ AwwaliYahfaz I q
  | far _ p q => AwwaliYahfaz I p ∧ AwwaliYahfaz I q
  | takhatti => True
  | fajwa _ => True

/-- المركّبُ يحفظ ‎I‎ إن حفظته أوّليّاتُه، في الفرعين كليهما: سلامةُ تركيبٍ مشروطة. -/
theorem thabit_yahfaz {S : Type} (I : S → Prop) : ∀ P : Barnamaj S, AwwaliYahfaz I P → Yahfaz I (shaghghil P)
  | awwali _ f, h => h
  | tatabu p q, ⟨hp, hq⟩ => by
    intro s t hs ht
    simp only [shaghghil] at ht
    cases hps : shaghghil p s with
    | none => rw [hps] at ht; cases ht
    | some u =>
      rw [hps] at ht
      exact thabit_yahfaz I q hq u t (thabit_yahfaz I p hp s u hs hps) ht
  | far g p q, ⟨hp, hq⟩ => by
    intro s t hs ht
    simp only [shaghghil] at ht
    split at ht
    · exact thabit_yahfaz I p hp s t hs ht
    · exact thabit_yahfaz I q hq s t hs ht
  | takhatti, _ => by intro s t hs ht; cases ht; exact hs
  | fajwa _, _ => by intro s t _ ht; cases ht

/-- ما يعيد `none` دائمًا. -/
def lashay {S : Type} : S → Option S := fun _ => none

/-- يحفظ كلَّ ثابت. -/
theorem lashay_yahfaz {S : Type} (I : S → Prop) : Yahfaz I (lashay (S := S)) := by
  intro s t _ h; cases h

/-- ولا يجيب. فحفظُ الثوابت لا يقيس الجواب. -/
theorem lashay_la_jawab {S : Type} (s : S) : lashay s = none := rfl

/-! ## ٥. الأسباب -/

/-- نتيجةٌ بسببها: تامّ، أو محجوبٌ باسم العمليّة، أو ناقصٌ باسم الفجوة. -/
inductive Natija (S : Type) where
  | tamm (s : S)
  | mahjub (ism : String)
  | naqis (ism : String)
  deriving Repr

namespace Natija

def toOption {S : Type} : Natija S → Option S
  | tamm s => some s
  | mahjub _ => none
  | naqis _ => none

def map {S S' : Type} (e : S → S') : Natija S → Natija S'
  | tamm s => tamm (e s)
  | mahjub i => mahjub i
  | naqis i => naqis i

end Natija

open Natija

/-- الدلالةُ بالأسباب. -/
def shaghghilS {S : Type} : Barnamaj S → S → Natija S
  | awwali i f, s => match f s with
    | some t => tamm t
    | none => mahjub i
  | tatabu p q, s => match shaghghilS p s with
    | tamm t => shaghghilS q t
    | mahjub i => mahjub i
    | naqis i => naqis i
  | far g p q, s => if g s then shaghghilS p s else shaghghilS q s
  | takhatti, s => tamm s
  | fajwa i, _ => naqis i

/-- إسقاطُ السبب يعطي الدلالةَ الجزئيّة نفسَها، لكلّ برنامجٍ وحالة. -/
theorem isqat_sabab {S : Type} : ∀ (P : Barnamaj S) (s : S), (shaghghilS P s).toOption = shaghghil P s
  | awwali i f, s => by
    simp only [shaghghilS, shaghghil]
    cases f s <;> rfl
  | tatabu p q, s => by
    simp only [shaghghilS, shaghghil]
    rw [← isqat_sabab p s]
    cases shaghghilS p s with
    | tamm t => exact isqat_sabab q t
    | mahjub i => rfl
    | naqis i => rfl
  | far g p q, s => by
    simp only [shaghghilS, shaghghil]
    split
    · exact isqat_sabab p s
    · exact isqat_sabab q s
  | takhatti, s => rfl
  | fajwa i, s => rfl

/-- الفجوةُ تُرجع ناقصًا باسمها. -/
theorem fajwa_naqis {S : Type} (i : String) (s : S) : shaghghilS (fajwa i) s = naqis i := rfl

/-- التتابعُ يحفظ اسمَ أوّل فجوةٍ منفَّذة، ولا ينشئ نتيجةً بعدها. -/
theorem tatabu_naqis {S : Type} (p q : Barnamaj S) (s : S) (i : String) (h : shaghghilS p s = naqis i) :
    shaghghilS (tatabu p q) s = naqis i := by
  simp only [shaghghilS, h]

/-- وكذلك الحجبُ باسم العمليّة. -/
theorem tatabu_mahjub {S : Type} (p q : Barnamaj S) (s : S) (i : String) (h : shaghghilS p s = mahjub i) :
    shaghghilS (tatabu p q) s = mahjub i := by
  simp only [shaghghilS, h]

/-- أسماءُ الفجوات في بنية البرنامج (ساكنة). -/
def fajawat {S : Type} : Barnamaj S → List String
  | awwali _ _ => []
  | tatabu p q => fajawat p ++ fajawat q
  | far _ p q => fajawat p ++ fajawat q
  | takhatti => []
  | fajwa i => [i]

/-- الفجوةُ المنفَّذةُ من فجوات البنية، لكلّ برنامجٍ وحالة. -/
theorem naqis_fi_fajawat {S : Type} : ∀ (P : Barnamaj S) (s : S) (i : String),
    shaghghilS P s = naqis i → i ∈ fajawat P
  | awwali _ f, s, i, h => by
    simp only [shaghghilS] at h
    split at h <;> cases h
  | tatabu p q, s, i, h => by
    simp only [shaghghilS] at h
    simp only [fajawat, List.mem_append]
    cases hp : shaghghilS p s with
    | tamm t => rw [hp] at h; exact Or.inr (naqis_fi_fajawat q t i h)
    | mahjub j => rw [hp] at h; cases h
    | naqis j => rw [hp] at h; cases h; exact Or.inl (naqis_fi_fajawat p s _ hp)
  | far g p q, s, i, h => by
    simp only [shaghghilS] at h
    simp only [fajawat, List.mem_append]
    split at h
    · exact Or.inl (naqis_fi_fajawat p s i h)
    · exact Or.inr (naqis_fi_fajawat q s i h)
  | takhatti, s, i, h => by cases h
  | fajwa j, s, i, h => by cases h; exact List.mem_singleton_self _

/-- فجوةٌ في فرعٍ لم يُختر: في `fajawat`، والتنفيذُ تامّ (شاهد). -/
theorem fajwa_ghayr_mukhtara :
    "x" ∈ fajawat (far (fun _ : Unit => true) takhatti (fajwa "x")) ∧
      shaghghilS (far (fun _ : Unit => true) takhatti (fajwa "x")) () = tamm () := by
  exact ⟨List.mem_singleton_self _, rfl⟩

/-- الأسبابُ وأسماؤها محفوظةٌ تحت التمثيل، لكلّ برنامجٍ مطابق. -/
theorem mutabiq_asbab {S S' : Type} {e : S → S'} {P : Barnamaj S} {P' : Barnamaj S'}
    (h : Mutabiq e P P') : ∀ s, shaghghilS P' (e s) = (shaghghilS P s).map e := by
  induction h with
  | @awwali ism f f' hf =>
    intro s
    simp only [shaghghilS]
    rw [hf s]
    cases f s <;> rfl
  | @tatabu p q p' q' _ _ ihp ihq =>
    intro s
    simp only [shaghghilS]
    rw [ihp s]
    cases shaghghilS p s with
    | tamm t => exact ihq t
    | mahjub i => rfl
    | naqis i => rfl
  | @far g g' p q p' q' hg _ _ ihp ihq =>
    intro s
    simp only [shaghghilS]
    rw [hg s]
    split
    · exact ihp s
    · exact ihq s
  | takhatti => intro s; rfl
  | fajwa ism => intro s; rfl

/-! ## ٦. نقلُ التغطية -/

/-- نقلُ التغطية: إن كان لكلّ مهمّةٍ برنامجٌ يحقّقها (مقدّمةٌ تُقدَّم، لا تُنتج هنا)، ولكلّ برنامجٍ ترجمةٌ مطابقة، فلكلّ
مهمّةٍ برنامجٌ يحقّقها وترجمتُه تحقّق العقد. -/
theorem taghtiya_kharijiyya {H S S' : Type} (e : S → S') (Yuhaqqiq : H → Barnamaj S → Prop)
    (tarjama : Barnamaj S → Barnamaj S') (htarjama : ∀ P, Mutabiq e P (tarjama P))
    (htaghtiya : ∀ h, ∃ P, Yuhaqqiq h P) :
    ∀ h, ∃ P, Yuhaqqiq h P ∧ Yumaththil e e (shaghghil P) (shaghghil (tarjama P)) := by
  intro h
  obtain ⟨P, hP⟩ := htaghtiya h
  exact ⟨P, hP, mutabiq_yumaththil (htarjama P)⟩

end Nizam.AqdTamthil
