import Jisr.NisabAsnaf
import Nizam.Phi

/-!
# ربطُ المفرد بالمفرد: خوارزميّةُ التركيب، والعواملُ المئة معادلاتٍ على قيمة اللفظ

قولُ المالك (2026-12-23، 11:48 بتوقيت عمّان)، بعد بندين ألصقهما من جواب البنّاء:
«… هو الحد الأدنى المكتمل رياضيا لربط الأسم والاسم في أنماط الجملة الاسمية وربط الفعل والاسم في أنماط الجملة الاسمية وربط أداة الربط بالاسم وربط الأداة بالاسم في شبه الجملة بالترخيص الجبري المتدرج بالحد الأدنى وبناء slge للعوامل النحوية المئة كعلاقات لقيمة اللفظ المفرد مرتبط باللفظ المفرد بالتركيب ليكون معادلات حسابية بالجبر التدريجي المرخص للاسناد والنسب الاسنادية والتضمينية والتقيدية»
ثمّ (12:22) أعاد الرسالةَ ومعها بنودُ «ما بقي» من جواب البنّاء معدَّلةً بلفظه: «53 عاملًا من المئة يجب بناء معادلة هنا»، و«يجب  يُبنَ منه شيء. القيمةُ هنا محسوبة  وتكون مقروءة بالحساب . ابني خوارميات التركيب».
وقراءةُ «ربط الفعل والاسم في أنماط الجملة الاسمية» الجملةَ الفعليّة قراءةُ البنّاء. والتصميمُ وتعييناتُه قرارُ البنّاء.

## البنية

* **قيمةُ اللفظ المفرد** (`Qima`): قسمُه (اسم، فعل، أداة)، وحالتُه إن عُرفت (نصب 0، رفع 1، جرّ 2، جزم 3: رموزُ `Awamil.Irab.ramz`) وإلّا `none`،
  وصنفُه في جدول العوامل إن كان عاملًا (`sinf`)، وهل هو ظاهرٌ في اللفظ (`zahir`؛ والمقدَّرُ كلمةٌ في التركيب لا في اللفظ). والقيمةُ تُحسب من
  الخانات في `Nizam/TarkibKhalaya.lean`.
* **الروابطُ أربعةَ عشر** (`Rabit`) بين مفردين، بنِسَبها (`nisba`):
  إسنادية — اسمٌ باسم (مبتدأٌ وخبر)، اسمٌ بشبه جملة (خبرُه أداةٌ جارّة، `khass`)، اسمٌ بفعل (خبرُه فعل)، فعلٌ بفاعل؛
  تقييدية — فعلٌ بمفعول، حال، تمييز، نداء؛ إضافية (= «التضمينية») — أداةُ جرٍّ باسم، مضافٌ ومضافٌ إليه؛
  بلا نسبة — تابعٌ ومتبوع (تساوٍ)، أداةٌ بفعلٍ مضارع، فعلُ شرطٍ وجوابُه، أداةٌ بلا معادلة (الاستفهام).
* **العاملُ لفظٌ مفرد:** في أربعة أنواعٍ هو طرفُ الرابط الأوّل (الجارّ، والناصبُ والجازم، وأداةُ النداء، وأداةُ الاستفهام)، وفي غيرها كلمةٌ
  ثالثةٌ بموضعها (`Rabt.amil`: كان وإنّ وظنّ وكاد، وأداةُ الشرط، وحرفُ العطف)، وصنفُه يُقرأ من قيمته (`sinfAmil`).
* **المعادلة** (`matlub`): ما يطلبه الرابطُ من حالتَي طرفيه بصنف العامل. **وكلُّ معادلةٍ بعاملٍ تُقرأ من جدول المالك** (`Awamil.muadalat`،
  بـ`halat`)؛ وبلا عامل تعيينٌ: المبتدأُ والخبرُ مرفوعان، والفاعلُ مرفوع، والمفعولُ والحالُ والتمييزُ منصوبة، والمضافُ إليه مجرور، والتابعُ
  كمتبوعه.
* **الترتيب** (`tartib`): الجارُّ ومجرورُه، والمضافُ والمضافُ إليه، والأداةُ ومضارعُها، وأداةُ النداء ومناداها متجاوران بهذا الترتيب؛ والفاعلُ
  بعد فعله، والتابعُ بعد متبوعه، والجوابُ بعد الشرط، وما بعد أداة الاستفهام بعدها؛ وما سواها بلا ترتيب. تعيينُ البنّاء.
* **الحكم** ثلاثيّ (`Nizam.Phi.K3`): «لا حكم» إن خرج موضعٌ عن الكلمات أو لم يوافق القسمان أو لم يكن للعامل صنفٌ له معادلة أو طُلبت حالةٌ
  لم تُعرف؛ و«ممتنع» إن خالف الترتيبُ أو خالفت حالةٌ معروفة؛ وإلّا «مرخَّص». والتركيبُ ربطُ روابطه بـ`K3.wa`.
* **الجملة** (`hukmJumla`): تركيبٌ فيه رابطٌ إسناديٌّ واحد بالضبط؛ وما ليس كذلك «لا حكم» في الجمليّة (شبهُ الجملة، والشرطُ بجملتيه).
* **الخوارزميّة** (`rawabitMurakhkhasa`): كلُّ الروابط المرخَّصة على قيم الكلمات، بتعداد الأنواع والعوامل والمواضع.

## ما يُبرهَن

لكلّ قيمٍ وروابط (12، ومعها `mem_anwa`):
* `kull_P_iff`، `jumla_P_iff`، `wa_P_iff`: الترخيصُ ⟺ ترخيصُ كلّ رابط (وللجملة إسنادٌ واحد).
* `rabit_sharait`: الرابطُ المرخَّص طرفاه موضعان مختلفان في الكلمات، وعاملُه (إن سُمّي) فيها.
* **الخوارزميّةُ سليمةٌ تامّة:** `murakhkhasa_iff` — الرابطُ في مخرجها ⟺ هو مرخَّص.
* **الحدُّ الأدنى:** `la_jumla_bila_isnad`، `jumla_kalimatan`.
* **العمدةُ والفضلة:** `fadla_tuhdhaf`، `fadla_tuzad`، `umda_la_tuhdhaf`.
* `majhul_la_yamna`: رابطٌ طرفاه بلا حالةٍ معروفة لا يمتنع بالحالة (إن وافق الترتيب).

وعلى الشاهد (9): `adna_ismiyya`، `adna_filiyya`، `shawahid_awamil` (كان وإنّ وظنّ وكاد عواملَ بمواضعها، والناصبُ والجازم، والشرط، والعطف،
والنداء، والاستفهام)، `shawahid_fadalat` (المضافُ إليه، والنعت، والحال، والتمييز، والخبرُ شبهُ الجملة)، `shawahid_tartib`، `shibh_jumla`،
`hadhf_muqaddar` («قُمْ» بفاعلٍ مقدَّر: كلمةٌ ظاهرةٌ واحدة)، `matlub_min_jadwal` (المعادلاتُ بالعامل هي أسطرُ `muadalat`)، `taghtiya_mia`
(**لكلّ عاملٍ من المئة رابطٌ له معادلة**، وأعدادُها بالنوع).

## التعيين (البنّاء) والحدّ

* نسبةُ المضاف إليه «إضافية» تعيين (وهي فجوةٌ معلنة في `Jisr/NisabAsnaf.lean`)؛ والحالُ والتمييزُ «تقييدية» تعيين.
* أصنافُ الاستفهام (12) والشرط غير الجازم (11) بلا فرضٍ في جدول المالك، فمعادلتُها «أيُّ حالة»؛ والعطفُ تساوٍ (`Awamil.rawabit 8`).
* «ممتنع» مخالفةُ حالةٍ معروفة أو ترتيب؛ والمبنيُّ والمقدَّرُ حالتُهما `none` فلا يمتنعان بها.
* الحذف: المقدَّرُ كلمةٌ يُدخلها المحلِّل بقيمتها؛ وأيُّ حذفٍ يجوز لم يُبنَ. والتقديمُ والتأخيرُ الواجبان والجائزان لم يُبنيا إلّا ما في `tartib`.
* الجملةُ الكبرى (خبرُها جملة، والشرطُ بجملتيه) إسنادان: «لا حكم» في `hukmJumla`، ويحكم عليها `hukmKull`.
* كفايةُ الأربعةَ عشرَ لأنماط اللغة ليست مبرهنةً ولا مقيسة. والمطابقةُ في الجنس والعدد والتعريف ليست هنا.
* عدُّ القطعة خارج الضابط المجمَّد (2أ) قراءةُ البنّاء تنتظر إمضاءَ المالك.
-/

set_option autoImplicit false

namespace Jisr
namespace RabtMufradat

open Nizam.Phi Jisr.Nisab

inductive QismL | ism | fil | adat
deriving DecidableEq, Repr

/-- قيمةُ اللفظ المفرد في التركيب. -/
structure Qima where
  qism : QismL
  hala : Option Nat
  sinf : Option Nat := none
  zahir : Bool := true
deriving DecidableEq, Repr

inductive Rabit
  | ismIsm | ismShibh | ismFil | filIsm
  | filMaful | hal | tamyiz | nida
  | adatIsm | mudaf
  | tabi | adatFil | filFil | adatMutlaq
deriving DecidableEq, Repr

def anwa : List Rabit :=
  [.ismIsm, .ismShibh, .ismFil, .filIsm, .filMaful, .hal, .tamyiz, .nida, .adatIsm, .mudaf, .tabi, .adatFil, .filFil, .adatMutlaq]

theorem mem_anwa (r : Rabit) : r ∈ anwa := by cases r <;> decide

def nisba : Rabit → Option Nisba
  | .ismIsm | .ismShibh | .ismFil | .filIsm => some .isnadiyya
  | .filMaful | .hal | .tamyiz | .nida => some .taqyidiyya
  | .adatIsm | .mudaf => some .idafiyya
  | .tabi | .adatFil | .filFil | .adatMutlaq => none

/-- موافقةُ قسمَي الطرفين لنوع الرابط. -/
def qismOK : Rabit → QismL → QismL → Bool
  | .ismIsm, .ism, .ism | .mudaf, .ism, .ism => true
  | .ismShibh, .ism, .adat => true
  | .ismFil, .ism, .fil => true
  | .filIsm, .fil, .ism | .filMaful, .fil, .ism | .hal, .fil, .ism => true
  | .tamyiz, .ism, .ism | .tamyiz, .fil, .ism => true
  | .tabi, .ism, .ism | .tabi, .fil, .fil => true
  | .adatIsm, .adat, .ism | .nida, .adat, .ism => true
  | .adatFil, .adat, .fil => true
  | .filFil, .fil, .fil => true
  | .adatMutlaq, .adat, _ => true
  | _, _, _ => false

/-- شرطٌ خاصٌّ على الطرف الثاني: شبهُ الجملة خبرًا أداتُه جارّة (الصنفان 7 و9). -/
def khass : Rabit → Qima → Bool
  | .ismShibh, b => b.sinf == some 7 || b.sinf == some 9
  | _, _ => true

/-- الأنواعُ التي عاملُها طرفُها الأوّل. -/
def awwalAmil : Rabit → Bool
  | .adatIsm | .adatFil | .nida | .adatMutlaq => true
  | _ => false

/-- طلبُ حالةٍ من طرف: أيُّ حالة، أو واحدةٌ من قائمة. -/
inductive Talab | ayy | min (l : List Nat)
deriving DecidableEq, Repr

def Talab.hukm : Talab → Option Nat → K3
  | .ayy, _ => .P
  | .min _, none => .U
  | .min l, some h => if l.contains h then .P else .N

/-- معادلةُ الرابط: طلبان للطرفين، أو تساوي حالتيهما. -/
inductive Shart | zawj (a b : Talab) | tasawi
deriving DecidableEq, Repr

def Shart.hukm : Shart → Option Nat → Option Nat → K3
  | .zawj a b, x, y => K3.wa (a.hukm x) (b.hukm y)
  | .tasawi, some x, some y => if x = y then .P else .N
  | .tasawi, _, _ => .U

/-- حالاتُ الدور `r` في معادلات الصنف `c` من جدول المالك (ببدائلها). -/
def halat (c r : Nat) : Talab :=
  .min ((((Awamil.muadalat c).flatten.filter (·.1 == r)).map (·.2)).eraseDups)

/-- **معادلةُ الرابط بصنف عامله** (أو بلا عامل). -/
def matlub : Rabit → Option Nat → Option Shart
  | .ismIsm, none => some (.zawj (.min [1]) (.min [1]))
  | .ismIsm, some c => if c = 1 ∨ c = 2 ∨ c = 3 then some (.zawj (halat c 0) (halat c 1)) else none
  | .ismShibh, none => some (.zawj (.min [1]) .ayy)
  | .ismShibh, some c => if c = 1 ∨ c = 2 ∨ c = 3 then some (.zawj (halat c 0) .ayy) else none
  | .ismFil, none => some (.zawj (.min [1]) .ayy)
  | .ismFil, some c =>
    if c = 1 ∨ c = 2 ∨ c = 3 then some (.zawj (halat c 0) .ayy)
    else if c = 6 then some (.zawj (halat 6 0) (halat 6 2)) else none
  | .filIsm, none => some (.zawj .ayy (.min [1]))
  | .filMaful, none => some (.zawj .ayy (.min [0]))
  | .hal, none => some (.zawj .ayy (.min [0]))
  | .tamyiz, none => some (.zawj .ayy (.min [0]))
  | .mudaf, none => some (.zawj .ayy (.min [2]))
  | .tabi, none => some .tasawi
  | .tabi, some c => if c = 8 then some .tasawi else none
  | .adatIsm, some c => if c = 7 ∨ c = 9 then some (.zawj .ayy (halat c 6)) else none
  | .adatFil, some c => if c = 4 ∨ c = 5 ∨ c = 9 then some (.zawj .ayy (halat c 2)) else none
  | .filFil, some c =>
    if c = 10 then some (.zawj (halat 10 11) (halat 10 12))
    else if c = 11 then some (.zawj .ayy .ayy) else none
  | .nida, some c => if c = 13 then some (.zawj .ayy (halat 13 13)) else none
  | .adatMutlaq, some c => if c = 12 then some (.zawj .ayy .ayy) else none
  | _, _ => none

/-- الترتيبُ المطلوب بين موضعَي الطرفين. -/
def tartib : Rabit → Nat → Nat → Bool
  | .adatIsm, i, j | .mudaf, i, j | .adatFil, i, j | .nida, i, j => i + 1 == j
  | .filIsm, i, j | .tabi, i, j | .filFil, i, j | .adatMutlaq, i, j => i < j
  | _, _, _ => true

structure Rabt where
  naw : Rabit
  amil : Option Nat
  i : Nat
  j : Nat
deriving DecidableEq, Repr

/-- العاملُ المسمّى بموضعه في الكلمات. -/
def amilFi (ws : List Qima) (l : Rabt) : Bool :=
  match l.amil with
  | none => true
  | some k => k < ws.length

/-- صنفُ عامل الرابط من قيم الكلمات: `none` إن لم يصلح، و`some none` بلا عامل. -/
def sinfAmil (ws : List Qima) (l : Rabt) : Option (Option Nat) :=
  if awwalAmil l.naw then
    (if l.amil = none then (ws[l.i]?.bind (·.sinf)).map some else none)
  else
    match l.amil with
    | none => some none
    | some k => if k = l.i ∨ k = l.j then none else (ws[k]?.bind (·.sinf)).map some

def hukmR (ws : List Qima) (l : Rabt) : K3 :=
  match ws[l.i]?, ws[l.j]? with
  | some a, some b =>
    if l.i ≠ l.j ∧ qismOK l.naw a.qism b.qism = true ∧ khass l.naw b = true ∧ amilFi ws l = true then
      match (sinfAmil ws l).bind (matlub l.naw) with
      | none => .U
      | some s => if tartib l.naw l.i l.j = true then s.hukm a.hala b.hala else .N
    else .U
  | _, _ => .U

def hukmKull (ws : List Qima) : List Rabt → K3
  | [] => .P
  | l :: ls => K3.wa (hukmR ws l) (hukmKull ws ls)

def isnadi (l : Rabt) : Bool := nisba l.naw == some .isnadiyya

def hukmJumla (ws : List Qima) (ls : List Rabt) : K3 :=
  if (ls.filter isnadi).length = 1 then hukmKull ws ls else .U

/-- **خوارزميّةُ التركيب:** كلُّ الروابط المرخَّصة على قيم الكلمات. -/
def rawabitMurakhkhasa (ws : List Qima) : List Rabt :=
  (anwa.flatMap fun r => (none :: (List.range ws.length).map some).flatMap fun a =>
    (List.range ws.length).flatMap fun i => (List.range ws.length).map fun j => (⟨r, a, i, j⟩ : Rabt)).filter
    fun l => hukmR ws l == .P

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

/-- الرابطُ المرخَّص: طرفاه موضعان مختلفان في الكلمات، وعاملُه المسمّى فيها. -/
theorem rabit_sharait {ws : List Qima} {l : Rabt} (h : hukmR ws l = .P) :
    l.i < ws.length ∧ l.j < ws.length ∧ l.i ≠ l.j ∧ amilFi ws l = true := by
  unfold hukmR at h
  split at h
  · rename_i a b e1 e2
    by_cases c : l.i ≠ l.j ∧ qismOK l.naw a.qism b.qism = true ∧ khass l.naw b = true ∧ amilFi ws l = true
    · obtain ⟨h1, _⟩ := List.getElem?_eq_some_iff.mp e1
      obtain ⟨h2, _⟩ := List.getElem?_eq_some_iff.mp e2
      exact ⟨h1, h2, c.1, c.2.2.2⟩
    · rw [if_neg c] at h; cases h
  · cases h

/-- **الخوارزميّةُ سليمةٌ تامّة:** الرابطُ في مخرجها إذا وفقط إذا كان مرخَّصًا. -/
theorem murakhkhasa_iff (ws : List Qima) (l : Rabt) : l ∈ rawabitMurakhkhasa ws ↔ hukmR ws l = .P := by
  constructor
  · intro h; simpa using (List.mem_filter.mp h).2
  · intro h
    obtain ⟨hi, hj, _, ha⟩ := rabit_sharait h
    refine List.mem_filter.mpr ⟨?_, by simp [h]⟩
    simp only [List.mem_flatMap, List.mem_map, List.mem_range, List.mem_cons]
    refine ⟨l.naw, mem_anwa _, l.amil, ?_, l.i, hi, l.j, hj, rfl⟩
    unfold amilFi at ha
    cases e : l.amil with
    | none => exact Or.inl rfl
    | some k => rw [e] at ha; exact Or.inr ⟨k, by simpa using ha, rfl⟩

/-- **لا جملةَ بلا إسناد.** -/
theorem la_jumla_bila_isnad {ws : List Qima} {ls : List Rabt} (h : hukmJumla ws ls = .P) :
    ∃ l ∈ ls, nisba l.naw = some .isnadiyya ∧ hukmR ws l = .P := by
  obtain ⟨h1, h2⟩ := (jumla_P_iff ws ls).mp h
  have : ls.filter isnadi ≠ [] := by intro e; rw [e] at h1; cases h1
  obtain ⟨l, hl⟩ := List.exists_mem_of_ne_nil _ this
  have m := List.mem_filter.mp hl
  exact ⟨l, m.1, by simpa [isnadi] using m.2, h2 l m.1⟩

/-- **ولا جملةَ بأقلَّ من كلمتين** (ظاهرتين أو مقدَّرتين). -/
theorem jumla_kalimatan {ws : List Qima} {ls : List Rabt} (h : hukmJumla ws ls = .P) : 2 ≤ ws.length := by
  obtain ⟨l, _, _, hp⟩ := la_jumla_bila_isnad h
  obtain ⟨h1, h2, hne, _⟩ := rabit_sharait hp
  omega

/-- **الفضلةُ تُحذف.** -/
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

/-- **العمدةُ لا تُحذف.** -/
theorem umda_la_tuhdhaf {ws : List Qima} {l : Rabt} {ls : List Rabt} (h : hukmJumla ws (l :: ls) = .P)
    (hl : isnadi l = true) : hukmJumla ws ls = .U := by
  have h1 := ((jumla_P_iff ws _).mp h).1
  simp only [List.filter_cons, hl, ite_true, List.length_cons] at h1
  unfold hukmJumla
  exact if_neg (by omega)

/-- الحالةُ غيرُ المعروفة لا تمنع: المعادلةُ على طرفين بلا حالةٍ ليست «ممتنع». -/
theorem majhul_la_yamna (s : Shart) : s.hukm none none ≠ .N := by
  cases s with
  | tasawi => simp [Shart.hukm]
  | zawj a b => cases a <;> cases b <;> simp [Shart.hukm, Talab.hukm, K3.wa]

/-! ## الشواهد -/

def ism (h : Nat) : Qima := ⟨.ism, some h, none, true⟩
def fil : Qima := ⟨.fil, none, none, true⟩
def mud (h : Nat) : Qima := ⟨.fil, some h, none, true⟩
def adat (c : Nat) : Qima := ⟨.adat, none, some c, true⟩
def filA (c : Nat) : Qima := ⟨.fil, none, some c, true⟩

/-- «زيدٌ قائمٌ»: كلمتان ورابطٌ واحد. -/
theorem adna_ismiyya : hukmJumla [ism 1, ism 1] [⟨.ismIsm, none, 0, 1⟩] = .P := by decide

/-- «ذهب زيدٌ». -/
theorem adna_filiyya : hukmJumla [fil, ism 1] [⟨.filIsm, none, 0, 1⟩] = .P := by decide

/-- العواملُ ألفاظٌ في التركيب: كان زيدٌ قائمًا؛ إنّ زيدًا قائمٌ؛ ظنّ … زيدًا قائمًا؛ كاد زيدٌ يذهبُ؛ لن يذهبَ زيدٌ؛ لم يذهبْ زيدٌ؛
إنْ يذهبْ زيدٌ يذهبْ عمرٌو (تركيبٌ مرخَّص بإسنادين)؛ جاء زيدٌ وعمرٌو؛ يا زيدُ؛ هل ذهب زيدٌ؛ ومخالفاتُها. -/
theorem shawahid_awamil :
    hukmJumla [filA 1, ism 1, ism 0] [⟨.ismIsm, some 0, 1, 2⟩] = .P ∧
    hukmJumla [filA 1, ism 1, ism 1] [⟨.ismIsm, some 0, 1, 2⟩] = .N ∧
    hukmJumla [adat 2, ism 0, ism 1] [⟨.ismIsm, some 0, 1, 2⟩] = .P ∧
    hukmJumla [adat 2, ism 1, ism 1] [⟨.ismIsm, some 0, 1, 2⟩] = .N ∧
    hukmJumla [filA 3, ism 0, ism 0] [⟨.ismIsm, some 0, 1, 2⟩] = .P ∧
    hukmJumla [filA 6, ism 1, mud 1] [⟨.ismFil, some 0, 1, 2⟩] = .P ∧
    hukmJumla [filA 6, ism 1, mud 0] [⟨.ismFil, some 0, 1, 2⟩] = .N ∧
    hukmJumla [adat 4, mud 0, ism 1] [⟨.adatFil, none, 0, 1⟩, ⟨.filIsm, none, 1, 2⟩] = .P ∧
    hukmJumla [adat 4, mud 1, ism 1] [⟨.adatFil, none, 0, 1⟩, ⟨.filIsm, none, 1, 2⟩] = .N ∧
    hukmJumla [adat 5, mud 3, ism 1] [⟨.adatFil, none, 0, 1⟩, ⟨.filIsm, none, 1, 2⟩] = .P ∧
    hukmJumla [adat 5, mud 1, ism 1] [⟨.adatFil, none, 0, 1⟩, ⟨.filIsm, none, 1, 2⟩] = .N ∧
    hukmKull [adat 10, mud 3, ism 1, mud 3, ism 1]
      [⟨.filFil, some 0, 1, 3⟩, ⟨.filIsm, none, 1, 2⟩, ⟨.filIsm, none, 3, 4⟩] = .P ∧
    hukmKull [adat 10, mud 3, ism 1, mud 1, ism 1]
      [⟨.filFil, some 0, 1, 3⟩, ⟨.filIsm, none, 1, 2⟩, ⟨.filIsm, none, 3, 4⟩] = .N ∧
    hukmJumla [adat 10, mud 3, ism 1, mud 3, ism 1]
      [⟨.filFil, some 0, 1, 3⟩, ⟨.filIsm, none, 1, 2⟩, ⟨.filIsm, none, 3, 4⟩] = .U ∧
    hukmJumla [fil, ism 1, adat 8, ism 1] [⟨.filIsm, none, 0, 1⟩, ⟨.tabi, some 2, 1, 3⟩] = .P ∧
    hukmJumla [fil, ism 1, adat 8, ism 0] [⟨.filIsm, none, 0, 1⟩, ⟨.tabi, some 2, 1, 3⟩] = .N ∧
    hukmKull [adat 13, ism 1] [⟨.nida, none, 0, 1⟩] = .P ∧
    hukmKull [adat 13, ism 0] [⟨.nida, none, 0, 1⟩] = .P ∧
    hukmKull [adat 13, ism 2] [⟨.nida, none, 0, 1⟩] = .N ∧
    hukmJumla [adat 12, fil, ism 1] [⟨.adatMutlaq, none, 0, 1⟩, ⟨.filIsm, none, 1, 2⟩] = .P ∧
    hukmJumla [adat 7, ism 1, ism 1] [⟨.ismIsm, some 0, 1, 2⟩] = .U ∧
    hukmJumla [ism 1, ism 1, ism 1] [⟨.ismIsm, some 0, 1, 2⟩] = .U ∧
    hukmJumla [filA 1, ism 1, ism 0] [⟨.ismIsm, some 1, 1, 2⟩] = .U ∧
    hukmJumla [filA 1, ism 1] [⟨.ismFil, some 0, 1, 0⟩] = .U := by decide

/-- الفضلاتُ والخبرُ شبهُ الجملة: كتابُ زيدٍ جديدٌ؛ جاء رجلٌ كريمٌ؛ جاء زيدٌ راكبًا؛ طاب زيدٌ نفسًا؛ زيدٌ في الدارِ؛ إنّ زيدًا في الدارِ. -/
theorem shawahid_fadalat :
    hukmJumla [ism 1, ism 2, ism 1] [⟨.ismIsm, none, 0, 2⟩, ⟨.mudaf, none, 0, 1⟩] = .P ∧
    hukmJumla [ism 1, ism 1, ism 1] [⟨.ismIsm, none, 0, 2⟩, ⟨.mudaf, none, 0, 1⟩] = .N ∧
    hukmJumla [fil, ism 1, ism 1] [⟨.filIsm, none, 0, 1⟩, ⟨.tabi, none, 1, 2⟩] = .P ∧
    hukmJumla [fil, ism 1, ism 2] [⟨.filIsm, none, 0, 1⟩, ⟨.tabi, none, 1, 2⟩] = .N ∧
    hukmJumla [fil, ism 1, ism 0] [⟨.filIsm, none, 0, 1⟩, ⟨.hal, none, 0, 2⟩] = .P ∧
    hukmJumla [fil, ism 1, ism 1] [⟨.filIsm, none, 0, 1⟩, ⟨.hal, none, 0, 2⟩] = .N ∧
    hukmJumla [fil, ism 1, ism 0] [⟨.filIsm, none, 0, 1⟩, ⟨.tamyiz, none, 0, 2⟩] = .P ∧
    hukmJumla [ism 1, adat 7, ism 2] [⟨.ismShibh, none, 0, 1⟩, ⟨.adatIsm, none, 1, 2⟩] = .P ∧
    hukmJumla [ism 0, adat 7, ism 2] [⟨.ismShibh, none, 0, 1⟩, ⟨.adatIsm, none, 1, 2⟩] = .N ∧
    hukmJumla [adat 2, ism 0, adat 7, ism 2] [⟨.ismShibh, some 0, 1, 2⟩, ⟨.adatIsm, none, 2, 3⟩] = .P ∧
    hukmJumla [ism 1, adat 5, ism 2] [⟨.ismShibh, none, 0, 1⟩] = .U ∧
    hukmJumla [fil, ⟨.ism, none, none, true⟩] [⟨.filIsm, none, 0, 1⟩] = .U := by decide

/-- الترتيب: المجرورُ قبل جارّه، والمضافُ إليه قبل المضاف، والفاعلُ قبل فعله، والفصلُ بين الجارّ ومجروره: ممتنعة. -/
theorem shawahid_tartib :
    hukmKull [ism 2, adat 7] [⟨.adatIsm, none, 1, 0⟩] = .N ∧
    hukmKull [ism 2, ism 1] [⟨.mudaf, none, 1, 0⟩] = .N ∧
    hukmKull [ism 1, fil] [⟨.filIsm, none, 1, 0⟩] = .N ∧
    hukmJumla [ism 1, fil] [⟨.ismFil, none, 0, 1⟩] = .P ∧
    hukmKull [adat 7, ism 1, ism 2] [⟨.adatIsm, none, 0, 2⟩] = .N ∧
    hukmJumla [ism 1, ism 1] [⟨.ismIsm, none, 1, 0⟩] = .P := by decide

/-- «في الدارِ»: تركيبٌ مرخَّص وليس جملة؛ وبالرفع ممتنع؛ والأداةُ بلا صنفٍ جارٍّ لا معادلةَ لها. -/
theorem shibh_jumla :
    hukmKull [adat 7, ism 2] [⟨.adatIsm, none, 0, 1⟩] = .P ∧
    hukmJumla [adat 7, ism 2] [⟨.adatIsm, none, 0, 1⟩] = .U ∧
    hukmKull [adat 7, ism 1] [⟨.adatIsm, none, 0, 1⟩] = .N ∧
    hukmKull [adat 4, ism 2] [⟨.adatIsm, none, 0, 1⟩] = .U ∧
    hukmKull [⟨.adat, none, none, true⟩, ism 2] [⟨.adatIsm, none, 0, 1⟩] = .U := by decide

/-- الحذف: «قُمْ» فعلٌ ظاهرٌ وفاعلٌ مقدَّر — جملةٌ مرخَّصة بكلمةٍ ظاهرةٍ واحدة. -/
theorem hadhf_muqaddar :
    hukmJumla [fil, ⟨.ism, some 1, none, false⟩] [⟨.filIsm, none, 0, 1⟩] = .P ∧
    ([fil, ⟨.ism, some 1, none, false⟩].filter (·.zahir)).length = 1 := by decide

/-- المعادلاتُ بالعامل هي أسطرُ جدول المالك. -/
theorem matlub_min_jadwal :
    matlub .ismIsm (some 1) = some (.zawj (.min [1]) (.min [0])) ∧
    matlub .ismIsm (some 2) = some (.zawj (.min [0]) (.min [1])) ∧
    matlub .ismIsm (some 3) = some (.zawj (.min [0]) (.min [0])) ∧
    matlub .ismFil (some 6) = some (.zawj (.min [1]) (.min [1])) ∧
    matlub .adatFil (some 4) = some (.zawj .ayy (.min [0])) ∧
    matlub .adatFil (some 5) = some (.zawj .ayy (.min [3])) ∧
    matlub .adatFil (some 9) = some (.zawj .ayy (.min [0])) ∧
    matlub .adatIsm (some 7) = some (.zawj .ayy (.min [2])) ∧
    matlub .adatIsm (some 9) = some (.zawj .ayy (.min [2])) ∧
    matlub .filFil (some 10) = some (.zawj (.min [3]) (.min [3])) ∧
    matlub .nida (some 13) = some (.zawj .ayy (.min [0, 1])) := by decide

/-- عواملُ الجدول التي لها معادلةٌ في رابطٍ من نوع `r`. -/
def awamilBi (r : Rabit) : List String :=
  (Awamil.table.filter fun t => (matlub r (some t.2.1)).isSome).map (·.1)

/-- **لكلّ عاملٍ من المئة رابطٌ له معادلة**، وأعدادُها بالنوع: 29 ناسخًا في الاسم بالاسم (13 + 6 + 10)، و6 كاد، و12 في الأداة بالمضارع
(7 + 4 + 1)، و18 جارًّا (17 + 1)، و14 شرطًا (10 + 4)، و8 عطفًا، و4 نداءً، و10 استفهامًا. -/
theorem taghtiya_mia :
    (Awamil.table.all fun t => anwa.any fun r => (matlub r (some t.2.1)).isSome) = true ∧
    Awamil.table.length = 100 ∧
    (awamilBi .ismIsm).length = 29 ∧ (awamilBi .ismFil).length = 35 ∧ (awamilBi .adatFil).length = 12 ∧
    (awamilBi .adatIsm).length = 18 ∧ (awamilBi .filFil).length = 14 ∧ (awamilBi .tabi).length = 8 ∧
    (awamilBi .nida).length = 4 ∧ (awamilBi .adatMutlaq).length = 10 := by decide

end RabtMufradat
end Jisr
