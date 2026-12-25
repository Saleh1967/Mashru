import Nizam.Hankel

/-!
# عدمُ التمايز والكفاية ومبرهنةُ التعارض: شرطُ الإغلاق قبل أيّ تركيب

رسالةُ المالك في الجلسة (2026-12-23، 10:40 بتوقيت عمّان): نصٌّ في إغلاق طبقات SLGE آخرُه سؤالان —
«كيف ستُعرّف في Lean علاقة التكافؤ (أو عدم التمييز) بين شريطين قبل أن تطلب إثبات إغلاق أي عملية تركيب عليهما؟»
و«أبني LaTamayuz وKafi ومبرهنة التعارض في Lean على فرع #154، بحكم القبول أوّلًا ثمّ بحكم الصيغة على «كَتَبَ» و«كُتِبَ»؟» —
ثمّ قولُه «جوابي نفذ». وصيغةُ النصّ صيغةُ جوابٍ أُلصق، ومُعِدُّه غيرُ معلوم؛ والتصميمُ وتعييناتُه قرارُ البنّاء.

**الجواب في Lean.** عدمُ التمايز ليس علاقةً واحدة على الشريط؛ هو علاقةٌ **بإسقاط**: `LaTamayuz π x y := π x = π y`. والإغلاقُ يُطلب
بعد ثلاثة أسئلة، كلٌّ بمبرهنته:
* §١ **الكفاية** (`Kafi π J`): الإسقاطُ كافٍ للحكم `J` إذا لم يفرّق `J` بين ما لا يتمايز. و**مبرهنةُ التعارض** (`taarud`): شريطان لا
  يتمايزان وحكمُهما مختلف ⟹ الإسقاطُ غيرُ كافٍ. والعلاجُ توسيعُ الإسقاط بالحكم (`tawsi`): كافٍ (`tawsi_kafi`)، ولا يفصل إلّا ما
  يلزم (`tawsi_adna`: كلُّ إسقاطٍ أدقَّ من `π` كافٍ لـ`J` أدقُّ منه)، ولا يُسقط تمايزًا قائمًا (`tawsi_adaqq`).
* §٢ **توافقُ العمليّة** (`Mutawafiq π op`): العمليّةُ تحفظ عدمَ التمايز في طرفيها؛ وهو شرطُ أن تنزل إلى حاصل القسمة
  (`mutawafiq_yanzil`). فالإغلاقُ «داخل الحامل» وحده لا يكفي: السؤالُ أتنزل العمليّةُ إلى القسمة.
* §٣ **على الأشرطة وحكمِ القبول.** صفُّ هانكل (`saff f`) إسقاطٌ كافٍ للقبول (`saff_kafi`)، والوصلُ يوافقه **من اليمين** لكلّ دالّة
  (`saff_yamin`). ولا يوافقه من اليسار على قانون Mashru: «0» و«4» (حاملان مفتوحان من المخرج الأوّل) لا يتمايزان، وبعد «0 ساكنًا» يتمايزان
  بقيد التجاور (`yasar_la_yutawafiq`). فالتركيبُ من الجهتين يحتاج علاقةً أدقّ: **عدمَ التمايز في كلّ سياق** (`LaTamayuzS`)، وهي تكافؤٌ
  (`siyaq_inikas`، `siyaq_tanazur`، `siyaq_taaddi`) يوافقه الوصلُ من الجهتين (`siyaq_tarkib`)، وأدقُّ من الصفّ (`siyaq_saff`)، وكافيةٌ
  للقبول (`siyaq_kafi`).
* §٤ **حكمُ الصيغة.** «كَتَبَ» و«كُتِبَ» لا يتمايزان بصفّ القانون (`kataba_kutiba_saff`) ولا بالحوامل (`kataba_kutiba_hawamil`)، وحكمُ
  الصيغة يفرّق بينهما (`kataba_kutiba_sigha`)؛ فلا صفُّ القانون ولا الحواملُ كافٍ للصيغة (`saff_la_yakfi_sigha`،
  `hawamil_la_takfi_sigha`)، والتوسيعُ بالصيغة كافٍ (من `tawsi_kafi`). و«أَخْرَجَ» و«يَخْرُجُ» يتمايزان بصفّ القانون وبالحوامل
  (`akhraja_yakhruju`) وكلاهما مقبول: فالتمايزُ بالصفّ ليس تمايزًا في القبول.

**التعيين (البنّاء):** حكمُ الصيغة هنا `sighaAwwal`: حركةُ أوّل خانة (ضمّةٌ أو غيرُها) — بديلٌ على الخلايا عن «مبنيٌّ للمجهول»،
يكفي للفرق بين الكلمتين ولا يدّعي أنّه حكمُ الصيغة في اللغة (المضارعُ المبنيّ للمعلوم «يُكْرِمُ» مضمومُ الأوّل). وخلايا الكلمات الأربع
باليد من جدول المخارج (`Dal/Makharij.lean`: ء 0، خ 6، ك 8، ج 9، ي 11، ر 15، ت 18، ب 26؛ والخانةُ أربعةُ أضعاف الحامل والحالة).
وعدُّ القطعة خارج الضابط المجمَّد (2أ) قراءةُ البنّاء تنتظر إمضاءَ المالك.

**حدُّه.** `LaTamayuzS` غيرُ محسوبة هنا (كمٌّ على كلّ سياق): لا جدولَ لأصنافها على القانون ولا عددَ لها (المونويد النحويّ للقانون لم يُبنَ).
و«الطبقة» في نصّ الرسالة (`SLGE_k`، `π_k`) معاملٌ هنا: الإسقاطُ `π` أيُّ دالّة، ولم يُعيَّن لكلّ طبقةٍ من السلّم إسقاطُها.

المبرهنات بالمعيار الموحَّد: لكلّ 13 (`taarud`، `tawsi_adna`، `mutawafiq_yanzil`، `saff_kafi`، `saff_yamin`، `siyaq_taaddi`، `siyaq_tarkib`،
`siyaq_saff`، `siyaq_kafi`، `laTamayuzB_iff`، `saff_la_yakfi_sigha`، `hawamil_la_takfi_sigha`، `yasar_la_yutawafiq`)، وتعريفيّة 7
(`la_tamayuz_inikas`، `la_tamayuz_tanazur`، `la_tamayuz_taaddi`، `tawsi_kafi`، `tawsi_adaqq`، `siyaq_inikas`، `siyaq_tanazur`)، وعلى
الشاهد 4 (`kataba_kutiba_hawamil`، `kataba_kutiba_sigha`، و`kataba_kutiba_saff`، `akhraja_yakhruju` بـ decide ثمّ نقلٍ بـ`laTamayuzB_iff` —
خارجَ حرف المعيار، معلَن).
-/

namespace Nizam.Tamayuz

open Nizam.Hankel

/-! ## ١. عدمُ التمايز، والكفاية، والتعارض -/

section Amm
variable {α β γ : Type}

/-- لا يتمايز `x` و`y` بالإسقاط `π`. -/
def LaTamayuz (π : α → β) (x y : α) : Prop := π x = π y

theorem la_tamayuz_inikas (π : α → β) (x : α) : LaTamayuz π x x := rfl
theorem la_tamayuz_tanazur {π : α → β} {x y : α} (h : LaTamayuz π x y) : LaTamayuz π y x := h.symm
theorem la_tamayuz_taaddi {π : α → β} {x y z : α} (h : LaTamayuz π x y) (h' : LaTamayuz π y z) : LaTamayuz π x z :=
  h.trans h'

/-- الإسقاطُ `π` كافٍ للحكم `J`: ما لا يتمايز به حكمُه واحد. -/
def Kafi (π : α → β) (J : α → γ) : Prop := ∀ x y, LaTamayuz π x y → J x = J y

/-- **مبرهنةُ التعارض:** شريطان لا يتمايزان بالإسقاط وحكمُهما مختلف ⟹ الإسقاطُ غيرُ كافٍ للحكم. -/
theorem taarud {π : α → β} {J : α → γ} {x y : α} (h : LaTamayuz π x y) (hJ : J x ≠ J y) : ¬ Kafi π J :=
  fun k => hJ (k x y h)

/-- توسيعُ الإسقاط بالحكم. -/
def tawsi (π : α → β) (J : α → γ) : α → β × γ := fun x => (π x, J x)

theorem tawsi_kafi (π : α → β) (J : α → γ) : Kafi (tawsi π J) J :=
  fun _ _ h => congrArg Prod.snd h

/-- التوسيعُ لا يُسقط تمايزًا قائمًا. -/
theorem tawsi_adaqq (π : α → β) (J : α → γ) {x y : α} (h : LaTamayuz (tawsi π J) x y) : LaTamayuz π x y :=
  congrArg Prod.fst h

/-- **التوسيعُ أدنى:** كلُّ إسقاطٍ أدقَّ من `π` وكافٍ لـ`J` أدقُّ من التوسيع. -/
theorem tawsi_adna {δ : Type} {π : α → β} {J : α → γ} {ρ : α → δ}
    (hπ : ∀ x y, LaTamayuz ρ x y → LaTamayuz π x y) (hJ : Kafi ρ J) :
    ∀ x y, LaTamayuz ρ x y → LaTamayuz (tawsi π J) x y := by
  intro x y h
  show (π x, J x) = (π y, J y)
  rw [hπ x y h, hJ x y h]

/-! ## ٢. توافقُ العمليّة -/

/-- العمليّةُ توافق الإسقاط: تحفظ عدمَ التمايز في طرفيها. -/
def Mutawafiq (π : α → β) (op : α → α → α) : Prop :=
  ∀ x x' y y', LaTamayuz π x x' → LaTamayuz π y y' → LaTamayuz π (op x y) (op x' y')

/-- العمليّةُ الموافقة تنزل إلى صور الإسقاط: لها عمليّةٌ على الصور يبدّلها الإسقاط. -/
theorem mutawafiq_yanzil {π : α → β} {op : α → α → α} (h : Mutawafiq π op) :
    ∃ op' : {b : β // ∃ x, π x = b} → {b : β // ∃ x, π x = b} → β,
      ∀ x y, op' ⟨π x, x, rfl⟩ ⟨π y, y, rfl⟩ = π (op x y) := by
  refine ⟨fun a b => π (op (Classical.choose a.2) (Classical.choose b.2)), fun x y => ?_⟩
  exact h _ _ _ _ (Classical.choose_spec (⟨x, rfl⟩ : ∃ z, π z = π x))
    (Classical.choose_spec (⟨y, rfl⟩ : ∃ z, π z = π y))

/-! ## ٣. الأشرطةُ وحكمُ القبول -/

/-- صفُّ هانكل كافٍ للقبول. -/
theorem saff_kafi (f : List α → Bool) : Kafi (saff f) f := by
  intro u u' h
  have := congrFun h []
  simpa only [saff, List.append_nil] using this

/-- الوصلُ يوافق الصفَّ من اليمين. -/
theorem saff_yamin (f : List α → Bool) {u u' : List α} (h : LaTamayuz (saff f) u u') (w : List α) :
    LaTamayuz (saff f) (u ++ w) (u' ++ w) := by
  funext v
  rw [saff_append, saff_append]
  exact congrFun h (w ++ v)

/-- لا يتمايز الشريطان في كلّ سياق: عن يسارهما وعن يمينهما. -/
def LaTamayuzS (f : List α → Bool) (u u' : List α) : Prop := ∀ l r, f (l ++ u ++ r) = f (l ++ u' ++ r)

theorem siyaq_inikas (f : List α → Bool) (u : List α) : LaTamayuzS f u u := fun _ _ => rfl
theorem siyaq_tanazur {f : List α → Bool} {u u' : List α} (h : LaTamayuzS f u u') : LaTamayuzS f u' u :=
  fun l r => (h l r).symm
theorem siyaq_taaddi {f : List α → Bool} {u u' u'' : List α} (h : LaTamayuzS f u u') (h' : LaTamayuzS f u' u'') :
    LaTamayuzS f u u'' := fun l r => (h l r).trans (h' l r)

/-- **الوصلُ يوافق عدمَ التمايز في كلّ سياق من الجهتين.** -/
theorem siyaq_tarkib {f : List α → Bool} {u u' v v' : List α} (h : LaTamayuzS f u u') (h' : LaTamayuzS f v v') :
    LaTamayuzS f (u ++ v) (u' ++ v') := by
  intro l r
  have a := h l (v ++ r)
  have b := h' (l ++ u') r
  simp only [List.append_assoc] at a b ⊢
  rw [a, b]

/-- عدمُ التمايز في كلّ سياق أدقُّ من الصفّ. -/
theorem siyaq_saff {f : List α → Bool} {u u' : List α} (h : LaTamayuzS f u u') : LaTamayuz (saff f) u u' := by
  funext v
  have := h [] v
  simpa only [saff, List.nil_append] using this

theorem siyaq_kafi {f : List α → Bool} {u u' : List α} (h : LaTamayuzS f u u') : f u = f u' :=
  saff_kafi f u u' (siyaq_saff h)

end Amm

/-! ## ٤. قانونُ Mashru وحكمُ الصيغة -/

/-- عدمُ التمايز بصفّ القانون، محسوبًا من أصناف الجدول. -/
def laTamayuzB (J : Jadwal) (u u' : List Nat) : Bool := J.sinfOf (J.run 0 u) == J.sinfOf (J.run 0 u')

theorem laTamayuzB_iff {J : Jadwal} (h : J.Sahih) (u u' : List Nat) :
    laTamayuzB J u u' = true ↔ LaTamayuz (saff J.lughaJ) u u' := by
  unfold laTamayuzB LaTamayuz
  rw [beq_iff_eq]
  exact (Jadwal.saff_iff h u u').symm

def kataba : List Nat := [32, 72, 104]
def kutiba : List Nat := [33, 74, 104]
def akhraja : List Nat := [0, 27, 60, 36]
def yakhruju : List Nat := [44, 27, 61, 37]

/-- إسقاطُ الحوامل: يُسقط الحالة من كلّ خانة. -/
def hawamil (u : List Nat) : List Nat := u.map (· / 4)

/-- بديلُ حكم الصيغة على الخلايا: أوّلُ خانةٍ مضمومة. -/
def sighaAwwal : List Nat → Bool
  | [] => false
  | a :: _ => a % 4 == 1

theorem kataba_kutiba_saff : LaTamayuz (saff jadwalW.lughaJ) kataba kutiba :=
  (laTamayuzB_iff sahih_waqf _ _).mp (by decide +kernel)

theorem kataba_kutiba_hawamil : LaTamayuz hawamil kataba kutiba := by
  show hawamil kataba = hawamil kutiba
  decide

theorem kataba_kutiba_sigha : sighaAwwal kataba ≠ sighaAwwal kutiba := by decide

/-- صفُّ القانون غيرُ كافٍ لحكم الصيغة. -/
theorem saff_la_yakfi_sigha : ¬ Kafi (saff jadwalW.lughaJ) sighaAwwal :=
  taarud kataba_kutiba_saff kataba_kutiba_sigha

/-- الحواملُ غيرُ كافيةٍ لحكم الصيغة. -/
theorem hawamil_la_takfi_sigha : ¬ Kafi hawamil sighaAwwal :=
  taarud kataba_kutiba_hawamil kataba_kutiba_sigha

/-- «أَخْرَجَ» و«يَخْرُجُ» مقبولتان، ويتمايزان بصفّ القانون وبالحوامل. -/
theorem akhraja_yakhruju :
    jadwalW.lughaJ akhraja = true ∧ jadwalW.lughaJ yakhruju = true ∧
    ¬ LaTamayuz (saff jadwalW.lughaJ) akhraja yakhruju ∧ ¬ LaTamayuz hawamil akhraja yakhruju := by
  refine ⟨by decide +kernel, by decide +kernel, ?_, (by decide : hawamil akhraja ≠ hawamil yakhruju)⟩
  intro h
  have := (laTamayuzB_iff sahih_waqf _ _).mpr h
  revert this
  decide +kernel

/-- **الوصلُ لا يوافق صفَّ القانون من اليسار:** «0» و«4» لا يتمايزان، و«0، 3» قبلهما يفرّق بينهما (قيدُ التجاور). -/
theorem yasar_la_yutawafiq :
    LaTamayuz (saff jadwalW.lughaJ) [0] [4] ∧ ¬ LaTamayuz (saff jadwalW.lughaJ) ([0, 3] ++ [0]) ([0, 3] ++ [4]) ∧
    ¬ Mutawafiq (saff jadwalW.lughaJ) (· ++ ·) := by
  have a : LaTamayuz (saff jadwalW.lughaJ) [0] [4] := (laTamayuzB_iff sahih_waqf _ _).mp (by decide +kernel)
  have b : ¬ LaTamayuz (saff jadwalW.lughaJ) ([0, 3] ++ [0]) ([0, 3] ++ [4]) := by
    intro h
    have := (laTamayuzB_iff sahih_waqf _ _).mpr h
    revert this
    decide +kernel
  exact ⟨a, b, fun m => b (m [0, 3] [0, 3] [0] [4] rfl a)⟩

end Nizam.Tamayuz
