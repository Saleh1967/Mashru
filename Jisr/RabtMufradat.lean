import Jisr.NisabAsnaf
import Nizam.Phi

/-!
# ربطُ المفرد بالمفرد: الحدُّ الأدنى المكتمل للتركيب، والعواملُ معادلاتٍ على قيمة اللفظ

قولُ المالك (2026-12-23، 11:48 بتوقيت عمّان)، بعد بندين ألصقهما من جواب البنّاء:
«… هو الحد الأدنى المكتمل رياضيا لربط الأسم والاسم في أنماط الجملة الاسمية وربط الفعل والاسم في أنماط الجملة الاسمية وربط أداة الربط بالاسم وربط الأداة بالاسم في شبه الجملة بالترخيص الجبري المتدرج بالحد الأدنى وبناء slge للعوامل النحوية المئة كعلاقات لقيمة اللفظ المفرد مرتبط باللفظ المفرد بالتركيب ليكون معادلات حسابية بالجبر التدريجي المرخص للاسناد والنسب الاسنادية والتضمينية والتقيدية»
وقراءةُ «ربط الفعل والاسم في أنماط الجملة الاسمية» الجملةَ الفعليّة قراءةُ البنّاء. والتصميمُ وتعييناتُه قرارُ البنّاء.

## البنية

* **قيمةُ اللفظ المفرد** (`Qima`): قسمُه (اسم، فعل، أداة) وحالتُه برمز جدول العوامل (`Awamil.Irab.ramz`: نصب 0، رفع 1، جرّ 2، جزم 3).
  والقيمةُ مُدخَلة: لا تُقرأ هنا من الخانات (تقديرُ الحركة وقراءتُها في `Jisr/JisrDal.lean` و`Jisr/Tahlil.lean`).
* **الرابط** (`Rabit`) بين مفردين، أربعة: اسمٌ باسم (مبتدأٌ وخبر)، وفعلٌ باسم (فعلٌ وفاعل)، وفعلٌ بمفعول، وأداةٌ باسم (جارٌّ ومجرور).
  ونسبتُه (`nisba`): الأوّلان إسناديّان، والثالثُ تقييديّ، والرابعُ إضافيّ (= «التضمينيّ» بتسمية المالك، `Jisr/Nisab.lean`).
* **المعادلة** (`matlub`): ما يطلبه الرابطُ من حالتَي طرفيه، بعاملٍ من أصناف الجدول أو بلا عامل. بلا عامل: المبتدأُ والخبرُ مرفوعان،
  والفاعلُ مرفوع، والمفعولُ منصوب. وبعامل: **تُقرأ الحالتان من معادلات المالك** (`Awamil.muadalat`): كان (الصنف 1) ترفع وتنصب، وإنّ (2)
  تنصب وترفع، وظنّ (3) تنصبهما، والجارُّ (7، 9) يجرّ. فالعاملُ يغيّر المعادلةَ ولا يغيّر النسبة (النسبةُ دالّةٌ في الرابط وحده بالتعريف).
* **الحكم** ثلاثيّ (`Nizam.Phi.K3`). الرابطُ مرخَّصٌ إن وافق القسمان وطابقت الحالتان، وممتنعٌ إن وافق القسمان وخالفت حالة،
  و«لا حكم» فيما سوى ذلك (قسمٌ لا يطابق، أو موضعٌ خارج الكلمات، أو معادلةٌ ليست في الجدول). والتركيبُ ربطُ روابطه بـ`K3.wa`.
* **الجملة** (`hukmJumla`): تركيبٌ فيه رابطٌ إسناديٌّ واحد بالضبط؛ وما ليس كذلك «لا حكم» في الجمليّة (شبهُ الجملة، والجملةُ الكبرى).

## ما يُبرهَن

لكلّ قيمٍ وروابط:
* `kull_P_iff`، `jumla_P_iff`: التركيبُ مرخَّصٌ ⟺ كلُّ رابطٍ مرخَّص؛ والجملةُ مرخَّصةٌ ⟺ إسنادٌ واحد وكلُّ رابطٍ مرخَّص.
* **الحدُّ الأدنى:** `la_jumla_bila_isnad` (لا جملةَ بلا إسناد)، و`jumla_kalimatan` (ولا بأقلَّ من كلمتين)؛ ويبلغه الشاهدان
  `adna_ismiyya` و`adna_filiyya` (كلمتان ورابطٌ واحد).
* **العمدةُ والفضلة:** `fadla_tuhdhaf` و`fadla_tuzad` (الرابطُ غيرُ الإسناديّ يُحذف من الجملة المرخَّصة ويُزاد المرخَّصُ منه وتبقى مرخَّصة)،
  و`umda_la_tuhdhaf` (حذفُ الإسناد يُسقط الجمليّة).
* `rabit_qisman`: الرابطُ المرخَّص طرفاه موضعان مختلفان بقسمَي نوعه.

وعلى الشاهد: `shawahid_awamil` (زيدٌ قائمٌ؛ كان زيدٌ قائمًا؛ إنّ زيدًا قائمٌ؛ ظننتُ زيدًا قائمًا بمعادلتها؛ ذهب زيدٌ؛ ضرب زيدٌ عمرًا؛ ومخالفاتُها
ممتنعة)، و`shibh_jumla` («في الدارِ» تركيبٌ مرخَّص وليس جملة، وبالرفع ممتنع)، و`jadwal_rawabit` (من المئة: 13 + 6 + 10 = 29 ناسخًا تعدّل
معادلةَ الاسم بالاسم، و17 + 1 = 18 تُعطي معادلةَ الأداة بالاسم)، و`matlub_min_jadwal` (المعادلاتُ بالعامل هي أسطرُ `muadalat`).

## التعيين (البنّاء) والحدّ

* الروابطُ أربعةٌ لا غير: المضافُ والمضافُ إليه بلا رابط (نسبتُه فجوةٌ معلنة في `Jisr/NisabAsnaf.lean`)، وكذلك التوابعُ والحالُ والتمييز،
  والخبرُ شبهُ الجملة («زيدٌ في الدار»)، والنواصبُ والجوازمُ والشرط (روابطُها بالفعل المضارع لا بالاسم).
* «ممتنع» هنا مخالفةُ الحالة المُدخَلة للمعادلة؛ والحالةُ المقدَّرةُ والمبنيُّ شأنُ من يُدخل القيمة.
* الترتيبُ ليس في الرابط: الموضعان رقمان، ولا يُشترط تقدّمٌ ولا تأخّر.
* «الحدّ الأدنى المكتمل» هنا: كلمتان وإسنادٌ واحد لازمان (مبرهن)، وكافيان على الشاهدين. وأنّ الأربعةَ تكفي أنماطَ اللغة ليس مبرهنًا.
* عدُّ القطعة خارج الضابط المجمَّد (2أ) قراءةُ البنّاء تنتظر إمضاءَ المالك: المعادلاتُ معادلاتُ جدول المالك المختوم، وما زاد عليها (الروابطُ
  الأربعة ومعادلاتُها بلا عامل) تعيينٌ معلَن لا حكمٌ من مصدر.

المبرهنات بالمعيار الموحَّد: لكلّ 9 (`wa_P_iff`، `kull_P_iff`، `jumla_P_iff`، `rabit_qisman`، `la_jumla_bila_isnad`، `jumla_kalimatan`،
`fadla_tuhdhaf`، `fadla_tuzad`، `umda_la_tuhdhaf`)، وعلى الشاهد 6 (`adna_ismiyya`، `adna_filiyya`، `shawahid_awamil`، `shibh_jumla`،
`jadwal_rawabit`، `matlub_min_jadwal`).
-/

set_option autoImplicit false

namespace Jisr
namespace RabtMufradat

open Nizam.Phi Jisr.Nisab

inductive QismL | ism | fil | adat
deriving DecidableEq, Repr

/-- قيمةُ اللفظ المفرد في التركيب: قسمُه وحالتُه (نصب 0، رفع 1، جرّ 2، جزم 3). -/
structure Qima where
  qism : QismL
  hala : Nat
deriving DecidableEq, Repr

inductive Rabit | ismIsm | filIsm | filMaful | adatIsm
deriving DecidableEq, Repr

def nisba : Rabit → Nisba
  | .ismIsm | .filIsm => .isnadiyya
  | .filMaful => .taqyidiyya
  | .adatIsm => .idafiyya

/-- قسما طرفَي الرابط. -/
def qisman : Rabit → QismL × QismL
  | .ismIsm => (.ism, .ism)
  | .filIsm | .filMaful => (.fil, .ism)
  | .adatIsm => (.adat, .ism)

/-- حالةُ الدور في معادلات الصنف (أوّلُ بديلٍ يذكره). -/
def halaDawr (c r : Nat) : Option Nat := ((Awamil.muadalat c).flatten.find? (·.1 == r)).map (·.2)

/-- **معادلةُ الرابط:** الحالةُ المطلوبة للطرف الأوّل (إن طُلبت) وللثاني، بعاملٍ من صنف `c` أو بلا عامل. -/
def matlub : Rabit → Option Nat → Option (Option Nat × Nat)
  | .ismIsm, none => some (some 1, 1)
  | .ismIsm, some c =>
    if c = 1 ∨ c = 2 ∨ c = 3 then
      match halaDawr c 0, halaDawr c 1 with
      | some a, some b => some (some a, b)
      | _, _ => none
    else none
  | .filIsm, none => some (none, 1)
  | .filMaful, none => some (none, 0)
  | .adatIsm, some c => (halaDawr c 6).map fun h => (none, h)
  | _, _ => none

structure Rabt where
  naw : Rabit
  amil : Option Nat
  i : Nat
  j : Nat
deriving DecidableEq, Repr

def hukmR (ws : List Qima) (l : Rabt) : K3 :=
  match ws[l.i]?, ws[l.j]?, matlub l.naw l.amil with
  | some a, some b, some (ha, hb) =>
    if l.i ≠ l.j ∧ a.qism = (qisman l.naw).1 ∧ b.qism = (qisman l.naw).2 then
      (if (ha = none ∨ ha = some a.hala) ∧ b.hala = hb then .P else .N)
    else .U
  | _, _, _ => .U

def hukmKull (ws : List Qima) : List Rabt → K3
  | [] => .P
  | l :: ls => K3.wa (hukmR ws l) (hukmKull ws ls)

def isnadi (l : Rabt) : Bool := nisba l.naw == .isnadiyya

def hukmJumla (ws : List Qima) (ls : List Rabt) : K3 :=
  if (ls.filter isnadi).length = 1 then hukmKull ws ls else .U

theorem wa_P_iff (a b : K3) : K3.wa a b = .P ↔ a = .P ∧ b = .P := by
  cases a <;> cases b <;> simp [K3.wa]

theorem kull_P_iff (ws : List Qima) : ∀ ls : List Rabt, hukmKull ws ls = .P ↔ ∀ l ∈ ls, hukmR ws l = .P
  | [] => by simp [hukmKull]
  | l :: ls => by simp [hukmKull, wa_P_iff, kull_P_iff ws ls]

theorem jumla_P_iff (ws : List Qima) (ls : List Rabt) :
    hukmJumla ws ls = .P ↔ (ls.filter isnadi).length = 1 ∧ ∀ l ∈ ls, hukmR ws l = .P := by
  unfold hukmJumla
  split
  · rename_i h; simp [h, kull_P_iff]
  · rename_i h; simp [h]

/-- الرابطُ المرخَّص: طرفاه موضعان مختلفان في الكلمات، بقسمَي نوعه. -/
theorem rabit_qisman {ws : List Qima} {l : Rabt} (h : hukmR ws l = .P) :
    l.i ≠ l.j ∧ ∃ a b, ws[l.i]? = some a ∧ ws[l.j]? = some b ∧
      a.qism = (qisman l.naw).1 ∧ b.qism = (qisman l.naw).2 := by
  unfold hukmR at h
  split at h
  · rename_i a b ha hb e1 e2 _
    split at h
    · rename_i c; exact ⟨c.1, a, b, e1, e2, c.2.1, c.2.2⟩
    · cases h
  · cases h

/-- **لا جملةَ بلا إسناد.** -/
theorem la_jumla_bila_isnad {ws : List Qima} {ls : List Rabt} (h : hukmJumla ws ls = .P) :
    ∃ l ∈ ls, nisba l.naw = .isnadiyya ∧ hukmR ws l = .P := by
  obtain ⟨h1, h2⟩ := (jumla_P_iff ws ls).mp h
  have : ls.filter isnadi ≠ [] := by intro e; rw [e] at h1; cases h1
  obtain ⟨l, hl⟩ := List.exists_mem_of_ne_nil _ this
  have m := List.mem_filter.mp hl
  exact ⟨l, m.1, by simpa [isnadi] using m.2, h2 l m.1⟩

/-- **ولا جملةَ بأقلَّ من كلمتين.** -/
theorem jumla_kalimatan {ws : List Qima} {ls : List Rabt} (h : hukmJumla ws ls = .P) : 2 ≤ ws.length := by
  obtain ⟨l, _, _, hp⟩ := la_jumla_bila_isnad h
  obtain ⟨hne, a, b, ea, eb, _⟩ := rabit_qisman hp
  have h1 : l.i < ws.length := by
    cases Nat.lt_or_ge l.i ws.length with
    | inl x => exact x
    | inr x => rw [List.getElem?_eq_none x] at ea; cases ea
  have h2 : l.j < ws.length := by
    cases Nat.lt_or_ge l.j ws.length with
    | inl x => exact x
    | inr x => rw [List.getElem?_eq_none x] at eb; cases eb
  omega

/-- **الفضلةُ تُحذف:** حذفُ رابطٍ غيرِ إسناديّ من جملةٍ مرخَّصة يُبقيها مرخَّصة. -/
theorem fadla_tuhdhaf {ws : List Qima} {l : Rabt} {ls : List Rabt} (h : hukmJumla ws (l :: ls) = .P)
    (hl : isnadi l = false) : hukmJumla ws ls = .P := by
  rw [jumla_P_iff] at h ⊢
  obtain ⟨h1, h2⟩ := h
  simp only [List.filter_cons, hl] at h1
  exact ⟨by simpa using h1, fun x hx => h2 x (List.mem_cons_of_mem _ hx)⟩

/-- **والفضلةُ المرخَّصةُ تُزاد.** -/
theorem fadla_tuzad {ws : List Qima} {l : Rabt} {ls : List Rabt} (h : hukmJumla ws ls = .P)
    (hl : isnadi l = false) (hp : hukmR ws l = .P) : hukmJumla ws (l :: ls) = .P := by
  rw [jumla_P_iff] at h ⊢
  obtain ⟨h1, h2⟩ := h
  refine ⟨by simp only [List.filter_cons, hl]; simpa using h1, fun x hx => ?_⟩
  cases List.mem_cons.mp hx with
  | inl e => rw [e]; exact hp
  | inr m => exact h2 x m

/-- **العمدةُ لا تُحذف:** حذفُ الرابط الإسناديّ يُسقط الجمليّة. -/
theorem umda_la_tuhdhaf {ws : List Qima} {l : Rabt} {ls : List Rabt} (h : hukmJumla ws (l :: ls) = .P)
    (hl : isnadi l = true) : hukmJumla ws ls = .U := by
  have h1 := ((jumla_P_iff ws _).mp h).1
  simp only [List.filter_cons, hl, ite_true, List.length_cons] at h1
  unfold hukmJumla
  exact if_neg (by omega)

/-! ## الشواهد -/

def ism (h : Nat) : Qima := ⟨.ism, h⟩
def fil : Qima := ⟨.fil, 0⟩
def adat : Qima := ⟨.adat, 3⟩

/-- «زيدٌ قائمٌ»: كلمتان ورابطٌ واحد. -/
theorem adna_ismiyya : hukmJumla [ism 1, ism 1] [⟨.ismIsm, none, 0, 1⟩] = .P := by decide

/-- «ذهب زيدٌ». -/
theorem adna_filiyya : hukmJumla [fil, ism 1] [⟨.filIsm, none, 0, 1⟩] = .P := by decide

/-- العواملُ تعدّل المعادلة: كان (1)، إنّ (2)، ظنّ (3)؛ ومخالفةُ الحالة ممتنعة؛ والمفعولُ فضلة. -/
theorem shawahid_awamil :
    hukmJumla [ism 1, ism 0] [⟨.ismIsm, some 1, 0, 1⟩] = .P ∧
    hukmJumla [ism 0, ism 1] [⟨.ismIsm, some 2, 0, 1⟩] = .P ∧
    hukmJumla [ism 0, ism 0] [⟨.ismIsm, some 3, 0, 1⟩] = .P ∧
    hukmJumla [ism 1, ism 1] [⟨.ismIsm, some 1, 0, 1⟩] = .N ∧
    hukmJumla [ism 1, ism 1] [⟨.ismIsm, some 2, 0, 1⟩] = .N ∧
    hukmJumla [ism 1, ism 0] [⟨.ismIsm, none, 0, 1⟩] = .N ∧
    hukmJumla [fil, ism 0] [⟨.filIsm, none, 0, 1⟩] = .N ∧
    hukmJumla [fil, ism 1, ism 0] [⟨.filIsm, none, 0, 1⟩, ⟨.filMaful, none, 0, 2⟩] = .P ∧
    hukmJumla [fil, ism 1, ism 1] [⟨.filIsm, none, 0, 1⟩, ⟨.filMaful, none, 0, 2⟩] = .N ∧
    hukmJumla [fil, ism 1, adat, ism 2]
      [⟨.filIsm, none, 0, 1⟩, ⟨.adatIsm, some 7, 2, 3⟩] = .P ∧
    hukmJumla [ism 1, fil] [⟨.ismIsm, none, 0, 1⟩] = .U ∧
    hukmJumla [ism 1, ism 1] [⟨.ismIsm, some 7, 0, 1⟩] = .U := by decide

/-- «في الدارِ»: تركيبٌ مرخَّص وليس جملة؛ وبالرفع ممتنع؛ والأداةُ بلا صنفٍ جارٍّ لا معادلةَ لها. -/
theorem shibh_jumla :
    hukmKull [adat, ism 2] [⟨.adatIsm, some 7, 0, 1⟩] = .P ∧
    hukmJumla [adat, ism 2] [⟨.adatIsm, some 7, 0, 1⟩] = .U ∧
    hukmKull [adat, ism 1] [⟨.adatIsm, some 7, 0, 1⟩] = .N ∧
    hukmKull [adat, ism 2] [⟨.adatIsm, none, 0, 1⟩] = .U ∧
    hukmKull [adat, ism 2] [⟨.adatIsm, some 4, 0, 1⟩] = .U := by decide

/-- المعادلاتُ بالعامل هي أسطرُ جدول المالك: كان (رفع، نصب)، إنّ (نصب، رفع)، ظنّ (نصب، نصب)، والجارُّ ولامُ التعليل (جرّ). -/
theorem matlub_min_jadwal :
    matlub .ismIsm (some 1) = some (some 1, 0) ∧ matlub .ismIsm (some 2) = some (some 0, 1) ∧
    matlub .ismIsm (some 3) = some (some 0, 0) ∧ matlub .adatIsm (some 7) = some (none, 2) ∧
    matlub .adatIsm (some 9) = some (none, 2) ∧
    ((List.range 14).filter fun c => (matlub .ismIsm (some c)).isSome) = [1, 2, 3] ∧
    ((List.range 14).filter fun c => (matlub .adatIsm (some c)).isSome) = [7, 9] := by decide

/-- من المئة: النواسخُ التي تعدّل معادلةَ الاسم بالاسم، والعواملُ التي تُعطي معادلةَ الأداة بالاسم. -/
def awamilBi (r : Rabit) : List String :=
  (Awamil.table.filter fun t => (matlub r (some t.2.1)).isSome).map (·.1)

theorem jadwal_rawabit :
    (awamilBi .ismIsm).length = 29 ∧ (awamilBi .adatIsm).length = 18 ∧
    (Awamil.table.filter fun t => t.2.1 == 1).length = 13 ∧ (Awamil.table.filter fun t => t.2.1 == 2).length = 6 ∧
    (Awamil.table.filter fun t => t.2.1 == 7).length = 17 ∧ (Awamil.table.filter fun t => t.2.1 == 9).length = 1 ∧
    (Awamil.table.filter fun t => t.2.1 == 3).length = 10 := by decide

end RabtMufradat
end Jisr
