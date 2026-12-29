import Jisr.IlalIdgham
import Jisr.AwzanJami

/-!
# استرجاعُ الوزن والجذر من اللفظ المُعلّ والمدغم

**الطلب** (رسالةُ المالك 2026-12-28، 01:40 بتوقيت عمّان): «ليجب ان تُبنَ تحويلاتُ الإعلال والإدغام واعتمد بتفويض مني» و«ويجب  وصلُ كل جدول بالقارئ».
والتصميمُ قرارُ البنّاء.

## الطريقة

`Jisr/IlalIdgham.lean` يولّد من الوزن والجذر واللاحقة صورَ اللفظ؛ وهنا العكس، على خطوتين:

1. **الاقتراح** (`murashshahun`): لكلّ وزنٍ في الجدول الجامع ولكلّ **صنف جذر** (`sunuf`: كلُّ أصلٍ صحيحٌ مجهول أو واوٌ أو ياءٌ أو همزة، والمضاعف، والفاءُ
   من الحروف التي تُدغم فيها تاءُ الافتعال والتفاعل أو تُبدل لها، والجذورُ المسمّاة باستثناءٍ في الأحكام) تُحسب الصورةُ على ممثّل الصنف، ثمّ يُقابل بها اللفظُ
   خليّةً خليّة فيُقرأ منه ما جُهل من الأصول (`hall`).
2. **الحكم** (`istirja`): الجذرُ المقترح يُعاد توليدُه بعينه (`istirjaS`)، فلا يخرج إلّا ما يولّد اللفظَ. فالاقتراحُ لا يحكم.

**مبرهن:** كلُّ ما يخرج يولّد اللفظَ بسجلّه (`istirjaMin_sahih` لأيّ مرشَّحين، و`istirja_sahih`)، من الأوزان واللواحق **المعطاة** (`istirja_min_jadwal`). والقارئ `jami`
يستدعي `istirjaMin` على فهرسه، فلا يشمله من الثلاث إلّا الأولى.
**لم يُبرهَن:** أنّه يُخرج كلَّ اشتقاق (التمام)؛ وعلى أمثلة البنّاء (`tahaqquq/ilal_amthila.txt`) عدُّ أداةٍ في `tahaqquq/test_qari_jami.py`. والرباعيُّ والخماسيُّ بلا إعلالٍ ولا إدغام
(`Jisr.AwzanJami`).
-/

namespace Jisr.IstirjaIlal

open Jisr.TanahiMufrad (Khana)
open Jisr.IlalIdgham

/-- أصلٌ في صنف: حرفٌ معيَّن، أو مجهولٌ (`none`) يُقرأ من اللفظ. -/
abbrev Sinf := List (Option Nat)

/-- ممثّلُ المجهول في كلّ موضع: ك، ب، ل — ليست من الحروف التي تخصّها الأحكام. -/
def mumaththil : List Nat := [8, 26, 13]

/-- الصنفُ وهل هو مضاعف (الثالثُ هو الثاني). -/
structure Fia where
  s : Sinf
  mudaaf : Bool
deriving DecidableEq, Repr

def tamthil (f : Fia) : List Nat :=
  if f.mudaaf then [(f.s.getD 0 none).getD 8, 26, 26]
  else (f.s.zip mumaththil).map fun p => p.1.getD p.2

/-- الجذورُ المسمّاة في الأحكام: تُجرَّب بأعيانها. -/
def musammat : List (List Nat) :=
  (sahihaAyn ++ sahihaIftial ++ iftialWajhan ++ sahihaFial ++ hamzaTa ++ khudhKulMur).eraseDups

def sunuf : List Fia :=
  let i : List (Option Nat) := [none, some 28, some 11, some 0]
  (i.flatMap fun a => i.flatMap fun b => i.map fun c => ⟨[a, b, c], false⟩) ++
  (i.map fun a => ⟨[a, none, none], true⟩) ++
  ((muqariba ++ [18]).flatMap fun a =>
    ⟨[some a, none, none], true⟩ ::
      ([none, some 28, some 11].flatMap fun b => [none, some 28, some 11].map fun c => ⟨[some a, b, c], false⟩)) ++
  musammat.map fun r => ⟨r.map some, false⟩

/-- يضع قيمةَ أصلٍ مجهول؛ `none` إن خالفت قيمةً قبلها. -/
def daa (r : List (Option Nat)) (i v : Nat) : Option (List (Option Nat)) :=
  match r.getD i none with
  | none => some (r.set i (some v))
  | some u => if u == v then some r else none

/-- مقابلةُ صورة الممثّل باللفظ: ما بقي من المجهول على ممثّله يُقرأ، وما سواه يُطابَق. -/
def hallMin (f : Fia) (m : List Nat) : Kalima → List Nat → List (Option Nat) → Option (List (Option Nat))
  | [], [], r => some r
  | k :: ks, x :: xs, r =>
    if k.h != x % 4 then none
    else
      let i := if f.mudaaf && k.a == 2 then 1 else k.a
      if i < 3 && (f.s.getD i none).isNone && k.c == m.getD i 99 then
        match daa r i (x / 4) with
        | some r => hallMin f m ks xs r
        | none => none
      else if k.c == x / 4 then hallMin f m ks xs r
      else none
  | _, _, _ => none

def hall (f : Fia) (y : Kalima) (x : List Nat) : Option (List Nat) :=
  match hallMin f (tamthil f) y x f.s with
  | some r => (if f.mudaaf then r.set 2 (r.getD 1 none) else r).mapM id
  | none => none

/-- أوزانُ الثلاثيّ في الجدول الجامع بأحوال أواخرها، ومع كلٍّ أفعلٌ هو في بابه. -/
def awzanThulathi : List (Bool × List Khana) :=
  ((Jisr.AwzanJami.jadwal.filter fun s => s.usul == 3).flatMap fun s =>
    (Jisr.AwzanJami.wujuh s.wazn).map fun w => ((Jisr.AwzanJami.abwab.getD s.bab "").startsWith "فعل", w))

/-- قالبٌ محسوب: الوزنُ والصنفُ والصورةُ على ممثّله. -/
structure Qalib where
  fil : Bool
  w : List Khana
  f : Fia
  y : Kalima

def qawalib (aw : List (Bool × List Khana)) (t : List Nat) : List Qalib :=
  aw.flatMap fun p => sunuf.flatMap fun f =>
    (tahwil p.1 (tamthil f) (asl p.2 (tamthil f) t)).map fun y => ⟨p.1, p.2, f, y.1⟩

/-- المرشَّحون من قوالبَ لاحقةٍ بعينها. -/
def murashshahun (qs : List Qalib) (t x : List Nat) : List (Bool × List Khana × List Nat × List Nat) :=
  qs.filterMap fun q => if q.y.length == x.length then (hall q.f q.y x).map fun r => (q.fil, q.w, r, t) else none

/-- **الحكم:** لا يخرج إلّا ما يعيد التوليدُ به اللفظَ بعينه. -/
def istirjaMin (M : List (Bool × List Khana × List Nat × List Nat)) (x : List Nat) : List (Bool × Ishtiqaq) :=
  M.flatMap fun m => (istirjaS m.1 [m.2] x).map fun d => (m.1, d)

def istirja (aw : List (Bool × List Khana)) (ts : List (List Nat)) (x : List Nat) : List (Bool × Ishtiqaq) :=
  istirjaMin (ts.flatMap fun t => murashshahun (qawalib aw t) t x) x

/-- **السلامة:** كلُّ ما يخرج من أيّ مرشَّحين يولّد اللفظَ بسجلّه. -/
theorem istirjaMin_sahih (M : List (Bool × List Khana × List Nat × List Nat)) (x : List Nat) :
    ∀ d ∈ istirjaMin M x, (d.1, d.2.wazn, d.2.jidhr, d.2.lahiqa) ∈ M ∧
      (x, d.2.sijill) ∈ suwar d.1 d.2.wazn d.2.jidhr d.2.lahiqa := by
  intro d hd
  simp only [istirjaMin, List.mem_flatMap, List.mem_map] at hd
  obtain ⟨⟨b, m⟩, hm, e, he, rfl⟩ := hd
  have h := (istirjaS_iff b [m] x e).1 he
  have hm' : (e.wazn, e.jidhr, e.lahiqa) = m := by simpa using h.1
  exact ⟨by rw [hm']; exact hm, h.2⟩

theorem istirja_sahih (aw : List (Bool × List Khana)) (ts : List (List Nat)) (x : List Nat) :
    ∀ d ∈ istirja aw ts x, (x, d.2.sijill) ∈ suwar d.1 d.2.wazn d.2.jidhr d.2.lahiqa :=
  fun d hd => (istirjaMin_sahih _ x d hd).2

/-- ولا يخرج إلّا وزنٌ من الأوزان المعطاة ولاحقةٌ من اللواحق المعطاة. -/
theorem istirja_min_jadwal (aw : List (Bool × List Khana)) (ts : List (List Nat)) (x : List Nat) :
    ∀ d ∈ istirja aw ts x, (d.1, d.2.wazn) ∈ aw ∧ d.2.lahiqa ∈ ts := by
  intro d hd
  have h := (istirjaMin_sahih _ x d hd).1
  simp only [List.mem_flatMap, murashshahun, List.mem_filterMap] at h
  obtain ⟨t, ht, q, hq, he⟩ := h
  split at he
  · simp only [Option.map_eq_some_iff] at he
    obtain ⟨r, _, e⟩ := he
    simp only [Prod.mk.injEq] at e
    obtain ⟨e1, e2, _, e4⟩ := e
    simp only [qawalib, List.mem_flatMap, List.mem_map] at hq
    obtain ⟨p, hp, f, _, y, _, rfl⟩ := hq
    exact ⟨by rw [← e1, ← e2]; exact hp, by rw [← e4]; exact ht⟩
  · cases he

end Jisr.IstirjaIlal
