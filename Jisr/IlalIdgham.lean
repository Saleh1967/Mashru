import Jisr.AwzanJami

/-!
# من الأصل إلى الصورة: الإعلالُ والإدغامُ والإبدالُ تحويلاتٍ مسمّاةً على الخلايا

**الطلب.** قولُ المالك في الجلسة 2026-12-28 (01:40 بتوقيت عمّان): «ليجب ان تُبنَ تحويلاتُ الإعلال والإدغام واعتمد بتفويض مني …». واختيارُ الأحكام
وترتيبُها وتصميمُها قرارُ البنّاء، والقطعةُ على ضابطٍ مجمَّد (`tahaqquq/dawabit/ilal/`).

**ما هو.** الأصلُ خلايا الوزن على جذره ولاحقته، لكلّ خليّةٍ نسبُها (أصلٌ برقمه، أو لاحقة، أو زائد). والتحويلُ قائمةُ أحكامٍ مرتَّبة (`ahkam`)، لكلّ حكمٍ
اسمُه وسطرُه، يُخرج صورةً أو أكثر حيث يجيز المصدرُ وجهين، أو لا ينطبق. و`tahwil` يجريها مرّةً بترتيبها ويحمل أسماءَ ما جرى منها.

**ما يُبرهَن.** على كلّ أصل: لكلّ أصلٍ صورة (`tahwil_ghayr_khali`)، وما لم يجرِ عليه حكمٌ فصورتُه أصلُه (`athar_farigh`)، وما لا حكمَ ينطبق عليه لا يتغيّر
(`bila_hukm`)، وكلُّ اسمٍ في السجلّ اسمُ حكمٍ من القائمة (`sijill_min_ahkam`)؛ والاسترجاعُ سليم: كلُّ اشتقاقٍ يُخرجه يولّد اللفظَ بعينه (`istirjaS_sahih`).
وعلى الشاهد: أمثلةُ البنّاء من المصدرين ومن معرفته (`shawahid_amthila`).

**التعيين (البنّاء).** ترتيبُ الأحكام؛ وأنّ الاسمَ الثلاثيَّ من بنات الياء على «فُعْل» يُكسر كجمعه («بيض»، الكتاب س20172)؛ وأنّ ما لا يُعرف من الوزن (الصفةُ من الاسم في
«فُعْلَى» و«فَعْلَى»، والجمعُ من المفرد في «فُعُول») وجهان؛ وآخرُ المضعَّف المجزوم مفتوحٌ حيث أُدغم؛ والمستثنى بالمعنى («عَوِرَ»، «اجْتَوَرَ») جذورُه المسمّاة وحدها،
وما استُثني من الافتعال مصحَّحٌ وحده إلّا «جور» و«حوز»، والكتاب (س19985–19986) لا ينكر إعلالَ ما استثناه كلِّه؛ و«أَفْعِلْ» من ذي الواو فاءً وجهان.

**حدُّه.** الكلمةُ الواحدة، وثلاثيّةٌ أصولُها. ولا تخفيفَ للهمز («يَرَى»، «سَلْ») ولا إمالةَ ولا وقف. ومبرهناتُ «لكلّ» خواصُّ التصميم، لا مطابقتُه للمصدر:
تلك يقيسها الضابط. والاسترجاعُ `istirjaS` سليمٌ تامٌّ على مرشَّحيه وحدهم (`istirjaS_iff`)، والمرشَّحون يُعطَون: مولِّدُهم من اللفظ `Jisr/IstirjaIlal.lean`، ولم
يُبرهَن تمامُه.

**ما غُيّر بعد قراءة الحالات الخائبة** (التشغيلُ الأوّل 77 من 89؛ والتفصيلُ في `tahaqquq/dawabit/ilal/mulhaq_1.md`): قائمةُ ما يصحّ من الافتعال لمعنى
التفاعل، و«جور» بوجهين، و`sahihaFial`، و`hamzaTa`، ومُضَّجِع، وهمزةُ الوصل في مضارع التفاعل، و«عِدة»، و«مبيوع»، و«عِصِيّ»، و`hAful`. ثمّ بعد مراجعة `murajii` على نصّ الكتاب:
«طِوَال»، و«احتوز»، والهمزُ في «فعول»، و`hFual`، وكسرُ أوّل «ثُدِيّ»، و«أَعِدْ». وما بعد الأولى كلُّه على مادّةٍ مكشوفة.
-/

namespace Jisr.IlalIdgham

set_option autoImplicit false

open Jisr.TanahiMufrad (Khana)

/-- خليّةٌ بنسبها: `a` رقمُ الأصل 0–2، أو 8 لاحقة، أو 9 زائد؛ و`c` الحامل (`Dal.hawamil`)، و`h` الحالة. -/
structure Kh where
  a : Nat
  c : Nat
  h : Nat
deriving DecidableEq, Repr, Inhabited

abbrev Kalima := List Kh

/-! ## ١. الحروفُ والأدوات -/

abbrev hmz := 0
abbrev alif := 2
abbrev ya := 11
abbrev waw := 28
abbrev ta := 18
abbrev mim := 27

def illa (c : Nat) : Bool := c == waw || c == ya
/-- خليّةٌ لا تقع: ما خرج عن الكلمة. -/
def kharij : Kh := ⟨99, 99, 9⟩
def fi (w : Kalima) (i : Nat) : Kh := w.getD i kharij
/-- ما قبل الموضع. -/
def qabl (w : Kalima) (i : Nat) : Kh := if i = 0 then kharij else fi w (i - 1)
def mawdi (w : Kalima) (a : Nat) : Nat := w.findIdx (·.a == a)
def adad (w : Kalima) (a : Nat) : Nat := (w.filter (·.a == a)).length
def bihal (w : Kalima) (i h : Nat) : Kalima := w.modify i fun x => { x with h := h }
def biharf (w : Kalima) (i c : Nat) : Kalima := w.modify i fun x => { x with c := c }
def bila (w : Kalima) (i : Nat) : Kalima := w.eraseIdx i
def zaida (x : Kh) : Bool := x.a == 9
/-- حرفُ المدّ الموافقُ للحركة. -/
def madd (h : Nat) : Nat := match h with | 0 => alif | 1 => waw | _ => ya
/-- تاءُ التأنيث أو التاءُ المربوطة. -/
def taTanith (x : Kh) : Bool := x.a ≥ 8 && x.c == ta && x.h != 9

/-- ما يُعرف عن الأصل قبل التحويل: فعلٌ أم اسم، وأوّلُه همزةُ وصل، والماضي المجرّد، والجذر. -/
structure Sifa where
  fil : Bool
  wasl : Bool
  madi : Bool
  jidhr : List Nat
deriving DecidableEq, Repr

/-- همزةُ الوصل في الفعل: زائدةٌ مكسورة، أو مضمومةٌ وعينُ الفعل مضمومة، وبعدها ساكن. -/
def sifa (fil : Bool) (r : List Nat) (w : Kalima) : Sifa :=
  let x := fi w 0
  { fil := fil
    wasl := fil && zaida x && x.c == hmz && (fi w 1).h == 3 && (x.h == 2 || (x.h == 1 && (fi w (mawdi w 1)).h == 1))
    madi := fil && mawdi w 0 == 0 && mawdi w 1 == 1 && mawdi w 2 == 2
    jidhr := r }

/-- ما استثناه المصدرُ من إعلال العين لمعناه، بجذوره المسمّاة: عور، حول، صيد (الكتاب س19948–19950)، غيد (الألفيّة س1243). -/
def sahihaAyn : List (List Nat) := [[3, 28, 15], [4, 28, 13], [21, 11, 17], [5, 11, 17]]
/-- «اجتوروا واعتونوا وازدوجوا واعتوروا»، و«احتوشوا واهتوشوا»، بمعنى «تفاعلوا» (الكتاب س19992–19998). -/
def sahihaIftial : List (List Nat) := [[3, 28, 14], [19, 28, 9], [3, 28, 15], [4, 28, 10], [1, 28, 10]]
/-- «اجتاروا إلا أن يقول ابنه على معنى تفاعلوا فتقول اجتوروا وكذلك احتوزوا» (الكتاب س19984–19985): وجهان. -/
def iftialWajhan : List (List Nat) := [[9, 28, 15], [4, 28, 19]]
/-- «الجوار والحوار … عاونته عوانا»: على الأصل لصحّته في الفعل (الكتاب س20204–20207)؛ و«طوال» لصحّتها في «طويل» (س20221–20222). -/
def sahihaFial : List (List Nat) := [[9, 28, 15], [4, 28, 15], [3, 28, 14], [16, 28, 13]]
/-- «صلاءة وعباءة وعظاءة»، ومن قال «صلاية وعباية» (الكتاب س20561–20568). -/
def hamzaTa : List (List Nat) := [[21, 13, 11], [3, 26, 11], [3, 22, 11]]
/-- «خذ وكل ومر» (الكتاب س18368). -/
def khudhKulMur : List (List Nat) := [[0, 6, 23], [0, 8, 13], [0, 27, 15]]

/-- حكم: اسمُه، وسندُه، وما يُخرجه (`none`: لا ينطبق). -/
structure Hukm where
  ism : String
  sanad : String
  f : Sifa → Kalima → Option (List Kalima)

/-! ## ٢. الأحكام بترتيبها -/

def hKhudh : Hukm := ⟨"حذف همزة خذ وكل ومر", "الكتاب س18368", fun s w =>
  if s.wasl && khudhKulMur.contains s.jidhr && (fi w 0).h == 1 && mawdi w 0 == 1 then some [w.drop 2] else none⟩

def hIftial : Hukm := ⟨"تاء الافتعال", "الألفيّة س1267–1270؛ الكتاب س19807–19814، س21646–21700", fun _ w =>
  let i := mawdi w 0
  let f := fi w i
  let t := fi w (i + 1)
  if f.h == 3 && zaida t && t.c == ta && (fi w (i + 2)).a == 1 then
    let b := fun (x : Nat × Nat) => biharf (biharf w i x.1) (i + 1) x.2
    match f.c with
    | 28 | 11 => some [b (ta, ta)]
    | 21 => some [b (21, 16)]
    | 12 => some [b (12, 16), b (12, 12)]
    | 16 => some [b (16, 16)]
    | 22 => some [b (22, 16), b (16, 16), b (22, 22)]
    | 17 => some [b (17, 17)]
    | 23 => some [b (17, 17), b (23, 23)]
    | 19 => some [b (19, 17)]
    | 24 => some [b (24, 24), b (24, ta), b (ta, ta)]
    | 20 => some [b (20, ta), b (20, 20)]
    | _ =>
      -- «واستتر»: عينُه تاء (الألفيّة س1281)
      if (fi w (i + 2)).c == ta && t.h != 3 && (fi w (i + 2)).h != 3 then some [w, bihal (bihal w i t.h) (i + 1) 3] else none
  else none⟩

/-- ما تُدغم فيه تاءُ التفاعل والتفعّل: ط د ت ص ز س ظ ذ ث ض ش. -/
def muqariba : List Nat := [16, 17, 18, 21, 19, 20, 22, 23, 24, 12, 10]

def hTafaul : Hukm := ⟨"تاء التفاعل والتفعّل", "الكتاب س21748–21773؛ الألفيّة س1281–1282", fun s w =>
  let j := mawdi w 0 - 1
  let t := fi w j
  let f := fi w (j + 1)
  let x := fi w (j + 2)
  if s.fil && mawdi w 0 ≥ 1 && zaida t && t.c == ta && t.h == 0 && f.a == 0 && f.h == 0 && x.h == 3 &&
      (x.a == 1 || (zaida x && x.c == alif)) && (fi w (j + 3)).a == 1 then
    let idgham := if muqariba.contains f.c then
        (if j == 0 then [⟨9, hmz, 2⟩ :: ⟨9, f.c, 3⟩ :: w.drop 1] else [w.set j ⟨9, f.c, 3⟩]) else []
    -- ولا تُسكَّن ويُلحق بها ألفُ الوصل (الكتاب س21770–21773)
    let taan := if j == 1 && (fi w 0).c == ta && (fi w 0).h == 0 then [bila w 0] else []
    if idgham.isEmpty && taan.isEmpty then none else some (w :: taan ++ idgham)
  else none⟩

def hIdgham : Hukm := ⟨"إدغام المثلين", "الألفيّة س1278–1285؛ الكتاب س21002–21055، س21729–21732", fun s w =>
  let i := mawdi w 1
  let a := fi w i
  let l := fi w (i + 1)
  let p := qabl w i
  if adad w 1 == 1 && l.a == 2 && a.c == l.c && a.h != 3 && i ≥ 1 && !(illa a.c) &&
      (s.fil || !(i == 1 && mawdi w 0 == 0) || (p.h == 0 && (a.h == 1 || a.h == 2))) then
    let m := if p.h == 3 && p.c != alif && !(p.c == waw && zaida p) then bihal (bihal w (i - 1) a.h) i 3 else bihal w i 3
    if l.h == 3 then
      if i + 2 == w.length && s.fil then some [w, bihal m (i + 1) 0] else none
    else some [m]
  -- «وحيي افكك وادغم» (الألفيّة س1281)
  else if s.madi && a.c == ya && l.c == ya && a.h == 2 && l.h != 3 && l.a == 2 && i + 2 == w.length then some [w, bihal w i 3]
  else none⟩

def hMithal : Hukm := ⟨"حذف الواو فاءً", "الألفيّة س1273", fun s w =>
  let i := mawdi w 0
  let f := fi w i
  let n := fi w (i + 1)
  if f.c == waw then
    if s.fil && i == 1 && f.h == 3 && n.a == 1 && n.h == 2 && zaida (fi w 0) && ((fi w 0).h == 0 || s.wasl) then
      -- «أَفْعِلْ» أمرُ «أَفْعَلَ» («أَوْعِدْ») ومضارعُ المتكلّم مجزومًا («أَعِدْ») صورةٌ واحدة في الوزن: وجهان
      some (bila w 1 :: if (fi w 0).c == hmz && (fi w 0).h == 0 && (fi w (w.length - 1)).h == 3 then [w] else [])
    else if !s.fil && i == 0 && f.h == 2 && n.a == 1 && n.h == 3 && (fi w 2).a == 2 && taTanith (fi w 3) && w.length == 4 then
      -- «فإن بنيت اسما من وعد على فعلة قلت وعدة وإن بنيت مصدرا قلت عدة» (الكتاب س19854–19855)
      some [bihal (bila w 0) 0 2, w]
    else none
  else none⟩

def hAyn : Hukm := ⟨"إعلال العين", "الألفيّة س1240–1260؛ الكتاب س19877–20262", fun s w =>
  let i := mawdi w 1
  let a := fi w i
  let p := qabl w i
  let n := fi w (i + 1)
  let lam2 := n.a == 2 && n.h == 3
  let iftial := zaida p && i ≥ 2 && (p.c == ta || p.c == 16 || p.c == 17) && (fi w (i - 2)).a == 0
  let mim0 := zaida (fi w 0) && (fi w 0).c == mim && (fi w 0).h != 2
  if !(illa a.c) || adad w 1 != 1 || illa (fi w (mawdi w 2)).c || i == 0 then none
  else if s.fil && sahihaAyn.contains s.jidhr && ((s.madi && a.h == 2) || (!s.madi && a.h == 0 && p.a == 0 && i == 2)) then none
  else if s.fil && iftial && sahihaIftial.contains s.jidhr then none
  else if s.fil && iftial && iftialWajhan.contains s.jidhr && a.h == 0 && p.h == 0 then
    some [w, if lam2 then bila w i else w.set i ⟨1, alif, 3⟩]
  else if a.h != 3 && p.h == 0 && (p.a == 0 || iftial) then
    if s.fil && lam2 then
      if s.madi then some [bihal (bila w i) (i - 1) (if a.h == 0 then (if a.c == waw then 1 else 2) else a.h)]
      else some [bila w i]
    else if n.a != 2 then none
    else if s.fil || (i ≥ 2 && mim0) || (i == 1 && a.h != 1 && (w.length == 3 || (w.length == 4 && taTanith (fi w 3)))) then
      some [w.set i ⟨1, alif, 3⟩]
    else none
  else if a.h == 2 && p.h == 1 && s.fil && (p.a == 0 || iftial) then
    if lam2 then some [bila (bihal w (i - 1) 2) i] else some [(bihal w (i - 1) 2).set i ⟨1, ya, 3⟩]
  else if a.h == 0 && a.c == waw && p.h == 2 && !s.fil && (p.a == 0 || iftial) then
    if zaida n && n.c == alif then (if i == 1 && sahihaFial.contains s.jidhr then none else some [biharf w i ya])
    else if w.length == 3 && i == 1 then some [biharf w i ya, w] else none
  else if a.h != 3 && p.h == 3 && p.a == 0 then
    if n.a == 2 && (fi w (i + 2)).a == 2 then none
    else
      let ifal := !s.fil && zaida (fi w 0) && (fi w 0).c == hmz && (fi w 0).h == 2 && zaida n && n.c == alif
      let maful := !s.fil && mim0 && zaida n && n.c == waw && n.h == 3 && a.h == 1
      if ifal then some [bihal (bila (bihal w (i - 1) 0) i) (w.length - 2) 0 ++ [⟨9, ta, (fi w (w.length - 1)).h⟩]]
      else if !(s.fil || mim0) || !(n.a == 2 || maful) then none
      else
        let h := if !s.fil && a.c == ya && a.h == 1 then 2 else a.h
        let v := (bihal w (i - 1) h).set i ⟨1, madd h, 3⟩
        -- «وفي ذي اليا اشتهر» التصحيح (الألفيّة س1259)
        some ((if maful then bila v (i + 1) else if lam2 then bila v i else v) :: if maful && a.c == ya then [w] else [])
  else if a.h == 2 && zaida p && p.c == alif && !s.fil && (fi w 0).a == 0 && n.a == 2 then
    -- «عاور غدا» لصحّته في «عورت» (الكتاب س20130–20132)
    if sahihaAyn.contains s.jidhr then none else some [biharf w i hmz]
  else if a.h == 3 && p.a == 0 && p.h == 1 && a.c == ya && !s.fil then
    if n.a == 2 && zaida (fi w (i + 2)) && (fi w (i + 2)).c == alif then some [biharf w i waw, bihal w (i - 1) 2]
    else some [bihal w (i - 1) 2]
  else none⟩

/-- أوّلُ موضعٍ تلتقي فيه الواوُ والياءُ والأولى ساكنة. -/
def iltiqa (s : Sifa) (w : Kalima) : Option Nat :=
  (List.range w.length).find? fun i =>
    let x := fi w i
    let y := fi w (i + 1)
    illa x.c && illa y.c && x.c != y.c && x.h == 3 && x.a != 8 && y.a != 8 && !(s.fil && zaida x && y.a == 1 && (qabl w i).a == 0)

def hAful : Hukm := ⟨"الواو المضمومة عينًا همزةً", "الكتاب س20052–20054، س20060، س20208–20213، س19767–19770", fun s w =>
  let x := fi w 0
  let a := fi w 2
  let y := fi w 1
  -- «فعول»: «غوور»، «قوول»: «ويهمزون كما يهمزونه والوجهان مطردان»
  if !s.fil && x.a == 0 && y.a == 1 && y.c == waw && y.h == 1 && zaida a && a.c == waw && a.h == 3 && (fi w 3).a == 2 then some [w, biharf w 1 hmz]
  else if !s.fil && w.length == 4 && zaida x && x.c == hmz && x.h == 0 && (fi w 1).a == 0 && (fi w 1).h == 3 && a.a == 1 && a.c == waw &&
      a.h == 1 then some [w, biharf w 2 hmz] else none⟩

def hFual : Hukm := ⟨"قلب الواو ياءً في فُعَّل", "الكتاب س20215–20220؛ الألفيّة س1262", fun s w =>
  let v := biharf (biharf w 1 ya) 2 ya
  if !s.fil && w.length == 4 && (fi w 0).a == 0 && (fi w 0).h == 1 && (fi w 1).a == 1 && (fi w 1).h == 3 && (fi w 1).c == waw && (fi w 2).a == 1 && (fi w 2).h == 0 &&
      (fi w 3).a == 2 && !(illa (fi w 3).c) then some [w, v, bihal v 0 2] else none⟩

def hIltiqa : Hukm := ⟨"اجتماع الواو والياء", "الألفيّة س1238–1239؛ الكتاب س20249–20255", fun s w =>
  match iltiqa s w with
  | some i =>
    let v := biharf (biharf w i ya) (i + 1) ya
    -- «ثدي»: وقد يُكسر الأوّل في «فُعُول» (الكتاب س20528–20529)
    some ((if (qabl w i).h == 1 then bihal v (i - 1) 2 else v) ::
      if !s.fil && i == 2 && (fi w 0).a == 0 && (fi w 0).h == 1 && (fi w 1).a == 1 && zaida (fi w 2) && (fi w 2).c == waw && (fi w 3).a == 2 then
        [bihal (bihal v 1 2) 0 2] else [])
  | none => none⟩

def hLam : Hukm := ⟨"إعلال اللام", "الألفيّة س1216–1226، س1232–1242، س1260–1261؛ الكتاب س20479–20584", fun s w =>
  let i := mawdi w 2
  let l := fi w i
  let p := qabl w i
  let n := fi w (i + 1)
  let akhir := i + 1 == w.length
  if adad w 2 != 1 || i == 0 then none
  -- «جاءٍ»: همزتان والثانيةُ لام (الألفيّة س1214–1215)
  else if l.c == hmz && p.c == hmz && p.h == 2 && !s.fil then some [w.set i ⟨2, ya, if akhir then 3 else l.h⟩]
  else if !(illa l.c) then none
  else if p.h == 3 then
    if p.c == alif && zaida p then
      if akhir then some [biharf w i hmz] else if taTanith n && l.h == 0 && hamzaTa.contains s.jidhr then some [biharf w i hmz, w] else none
    else if p.c == waw && zaida p && l.c == waw && !s.fil && akhir then
      let v := biharf (biharf (bihal w (i - 2) 2) (i - 1) ya) i ya
      -- «وقد يكسرون أول الحروف … وهي لغة جيدة» (الكتاب س20528–20529)
      some (w :: v :: if i == 3 && (fi w 0).a == 0 && (fi w 0).h == 1 then [bihal v 0 2] else [])
    else if zaida n && n.c == alif && i + 2 == w.length && !s.fil && mawdi w 0 == 0 then
      if (fi w 0).h == 0 && l.c == ya then some [biharf w i waw, w]
      else if (fi w 0).h == 1 && l.c == waw then some [biharf w i ya] else none
    else none
  else
    let v :=
      if p.h == 2 then biharf w i ya
      else if p.h == 1 then
        if s.fil then biharf w i waw else if akhir then bihal (biharf w i ya) (i - 1) 2 else biharf w i waw
      else if i ≥ 3 && s.fil then biharf w i ya else w
    let u :=
      if akhir then
        if l.h == 3 then bila v i
        else if p.h == 0 then v.set i ⟨2, alif, 3⟩
        else if l.h == 0 then v else bihal v i 3
      else if n.a == 8 && n.c == ta && n.h == 3 then (if p.h == 0 then bila v i else v)
      else if n.a == 8 && n.c == waw && n.h == 3 && l.h == 1 then (if p.h == 0 then bila v i else bihal (bila v i) (i - 1) 1)
      else if n.a == 8 && n.c == ya && n.h == 3 && l.h == 2 then (if p.h == 0 then bila v i else bihal (bila v i) (i - 1) 2)
      else if taTanith n && l.h == 0 && p.h == 0 then v.set i ⟨2, alif, 3⟩
      else v
    if u = w then none else some [u]⟩

/-- الواوُ الساكنة بعد كسرة ياء، والياءُ الساكنة بعد ضمّةٍ واو، إلّا المدغمة في مثلها. -/
def musahhah (w : Kalima) : Kalima :=
  w.mapIdx fun i x =>
    if x.h == 3 && x.c == waw && (qabl w i).h == 2 && (fi w (i + 1)).c != waw then { x with c := ya }
    else if x.h == 3 && x.c == ya && (qabl w i).h == 1 && (fi w (i + 1)).c != ya then { x with c := waw }
    else x

def hSakina : Hukm := ⟨"الواو بعد كسرة والياء بعد ضمّة", "الكتاب س19820–19821، س19864–19866؛ الألفيّة س1222", fun _ w =>
  if musahhah w = w then none else some [musahhah w]⟩

def hHamzatan : Hukm := ⟨"اجتماع الهمزتين", "الألفيّة س1212–1215", fun s w =>
  let x := fi w 0
  let y := fi w 1
  if x.c == hmz && y.c == hmz && x.h != 3 then
    if y.h == 3 then some [biharf w 1 (madd x.h)]
    else
      let c := if y.h == 2 || (y.h == 0 && x.h == 2) then ya else waw
      if s.fil && zaida x then some [biharf w 1 c, w] else some [biharf w 1 c]
  else none⟩

def hWawAwwal : Hukm := ⟨"الواو أوّل الكلمة همزةً", "الألفيّة س1211؛ الكتاب س19767–19793", fun _ w =>
  let x := fi w 0
  let y := fi w 1
  if x.c == waw && x.a != 8 then
    if y.c == waw && !(y.h == 3 && x.h == 1) then some [biharf w 0 hmz]
    else if x.h == 1 || x.h == 2 then some [w, biharf w 0 hmz] else none
  else none⟩

def hWasl : Hukm := ⟨"سقوط همزة الوصل قبل متحرّك", "الكتاب س21752–21758", fun s w =>
  if s.wasl && (fi w 0).c == hmz && zaida (fi w 0) && (fi w 1).h != 3 && w.length ≥ 2 then some [bila w 0] else none⟩

def ahkam : List Hukm :=
  [hKhudh, hIftial, hTafaul, hIdgham, hMithal, hAyn, hAful, hFual, hIltiqa, hLam, hSakina, hHamzatan, hWawAwwal, hWasl]

/-! ## ٣. التحويل -/

/-- صورةٌ وسجلُّ ما جرى عليها. -/
abbrev Sura := Kalima × List String

def khatwa (s : Sifa) (k : Hukm) (x : Sura) : List Sura :=
  match k.f s x.1 with
  | none => [x]
  | some [] => [x]
  | some l => l.map fun v => (v, x.2 ++ [k.ism])

def tahwilBi (s : Sifa) : List Hukm → List Sura → List Sura
  | [], l => l
  | k :: ks, l => tahwilBi s ks (l.flatMap (khatwa s k))

def tahwil (fil : Bool) (r : List Nat) (w : Kalima) : List Sura := tahwilBi (sifa fil r w) ahkam [(w, [])]

theorem khatwa_ghayr_khali (s : Sifa) (k : Hukm) (x : Sura) : khatwa s k x ≠ [] := by
  unfold khatwa
  split <;> simp_all

theorem tahwilBi_ghayr_khali (s : Sifa) : ∀ (ks : List Hukm) (l : List Sura), l ≠ [] → tahwilBi s ks l ≠ []
  | [], _, h => h
  | k :: ks, l, h => by
    refine tahwilBi_ghayr_khali s ks _ fun e => ?_
    cases l with
    | nil => exact h rfl
    | cons x l =>
      simp only [List.flatMap_cons, List.append_eq_nil_iff] at e
      exact khatwa_ghayr_khali s k x e.1

/-- **لكلّ أصلٍ صورة.** -/
theorem tahwil_ghayr_khali (fil : Bool) (r : List Nat) (w : Kalima) : tahwil fil r w ≠ [] :=
  tahwilBi_ghayr_khali _ _ _ (by simp)

theorem tahwilBi_thabit (s : Sifa) (P : Sura → Prop) (ks : List Hukm)
    (hk : ∀ k ∈ ks, ∀ x, P x → ∀ y ∈ khatwa s k x, P y) : ∀ l : List Sura, (∀ x ∈ l, P x) → ∀ y ∈ tahwilBi s ks l, P y := by
  induction ks with
  | nil => intro l h; exact h
  | cons k ks ih =>
    intro l h
    refine ih (fun k' h' => hk k' (List.mem_cons_of_mem _ h')) _ fun y hy => ?_
    obtain ⟨x, hx, hy⟩ := List.mem_flatMap.1 hy
    exact hk k (List.mem_cons_self ..) x (h x hx) y hy

/-- **ما لم يجرِ عليه حكمٌ فصورتُه أصلُه:** السجلُّ الفارغ أصلٌ بعينه. -/
theorem athar_farigh (fil : Bool) (r : List Nat) (w : Kalima) : ∀ x ∈ tahwil fil r w, x.2 = [] → x.1 = w := by
  refine tahwilBi_thabit _ (fun x => x.2 = [] → x.1 = w) ahkam ?_ _ (by simp)
  intro k _ x hx y hy
  unfold khatwa at hy
  split at hy
  · simp only [List.mem_singleton] at hy; subst hy; exact hx
  · simp only [List.mem_singleton] at hy; subst hy; exact hx
  · obtain ⟨v, _, rfl⟩ := List.mem_map.1 hy
    intro h; simp at h

/-- **وما لا ينطبق عليه حكمٌ لا يتغيّر.** -/
theorem bila_hukm (fil : Bool) (r : List Nat) (w : Kalima) (h : ∀ k ∈ ahkam, k.f (sifa fil r w) w = none) :
    tahwil fil r w = [(w, [])] := by
  have : ∀ ks : List Hukm, (∀ k ∈ ks, k.f (sifa fil r w) w = none) →
      tahwilBi (sifa fil r w) ks [(w, [])] = [(w, [])] := by
    intro ks
    induction ks with
    | nil => intro _; rfl
    | cons k ks ih =>
      intro h
      have e : khatwa (sifa fil r w) k (w, []) = [(w, [])] := by
        unfold khatwa; rw [h k (List.mem_cons_self ..)]
      simp only [tahwilBi, List.flatMap_cons, List.flatMap_nil, List.append_nil, e]
      exact ih fun k' h' => h k' (List.mem_cons_of_mem _ h')
  exact this ahkam h

/-- **السجلُّ من القائمة:** كلُّ اسمٍ فيه اسمُ حكمٍ من `ahkam`، ولكلّ حكمٍ سندُه. -/
theorem sijill_min_ahkam (fil : Bool) (r : List Nat) (w : Kalima) :
    ∀ x ∈ tahwil fil r w, ∀ n ∈ x.2, ∃ k ∈ ahkam, k.ism = n := by
  refine tahwilBi_thabit _ (fun x => ∀ n ∈ x.2, ∃ k ∈ ahkam, k.ism = n) ahkam ?_ _ (by simp)
  intro k hk x hx y hy
  unfold khatwa at hy
  split at hy
  · simp only [List.mem_singleton] at hy; subst hy; exact hx
  · simp only [List.mem_singleton] at hy; subst hy; exact hx
  · obtain ⟨v, _, rfl⟩ := List.mem_map.1 hy
    intro n hn
    rcases List.mem_append.1 hn with hn | hn
    · exact hx n hn
    · exact ⟨k, hk, (List.mem_singleton.1 hn).symm⟩

/-! ## ٤. من الوزن والجذر واللاحقة إلى اللفظ -/

def khanaKh (r : List Nat) : Khana → Kh
  | .asl i h => ⟨i, r.getD i 0, h.val⟩
  | .zaid c h => ⟨9, c.val, h.val⟩

def lahiqaKh (t : List Nat) : Kalima := t.map fun x => ⟨8, x / 4, x % 4⟩

/-- الأصل: الوزنُ على جذره ثمّ اللاحقة. -/
def asl (w : List Khana) (r t : List Nat) : Kalima := w.map (khanaKh r) ++ lahiqaKh t

def raqm (w : Kalima) : List Nat := w.map fun x => 4 * x.c + x.h

/-- صورُ اللفظ خلايا، بسجلّ كلٍّ. -/
def suwar (fil : Bool) (w : List Khana) (r t : List Nat) : List (List Nat × List String) :=
  (tahwil fil r (asl w r t)).map fun x => (raqm x.1, x.2)

/-- الأصلُ بلا تحويلٍ هو `kalima` في `TanahiMufrad` بعينها. -/
theorem raqm_asl (w : List Khana) (r t : List Nat) : raqm (asl w r t) = Jisr.TanahiMufrad.kalima [] w r t := by
  simp only [raqm, asl, lahiqaKh, List.map_append, List.map_map, Jisr.TanahiMufrad.kalima, List.nil_append]
  congr 1
  · apply List.map_congr_left; intro x _
    cases x <;> simp [khanaKh, Jisr.TanahiMufrad.imla]
  · conv => rhs; rw [← List.map_id t]
    apply List.map_congr_left; intro x _
    simp only [Function.comp, id]; omega

/-- اشتقاق: وزنٌ وجذرٌ ولاحقة، وسجلُّ ما جرى من الأحكام. -/
structure Ishtiqaq where
  wazn : List Khana
  jidhr : List Nat
  lahiqa : List Nat
  sijill : List String
deriving Repr

/-- الاسترجاعُ من مرشَّحين (أوزانٍ وجذورٍ ولواحق) يُعطَون: يُبقي ما يولّد اللفظَ بعينه. -/
def istirjaS (fil : Bool) (M : List (List Khana × List Nat × List Nat)) (x : List Nat) : List Ishtiqaq :=
  M.flatMap fun m => (suwar fil m.1 m.2.1 m.2.2).filterMap fun y =>
    if y.1 = x then some ⟨m.1, m.2.1, m.2.2, y.2⟩ else none

/-- **الاسترجاعُ سليمٌ تامٌّ على مرشَّحيه:** يُخرج الاشتقاقَ إذا وفقط إذا كان من المرشَّحين وولّد اللفظَ بذلك السجلّ. -/
theorem istirjaS_iff (fil : Bool) (M : List (List Khana × List Nat × List Nat)) (x : List Nat) (d : Ishtiqaq) :
    d ∈ istirjaS fil M x ↔ (d.wazn, d.jidhr, d.lahiqa) ∈ M ∧ (x, d.sijill) ∈ suwar fil d.wazn d.jidhr d.lahiqa := by
  simp only [istirjaS, List.mem_flatMap, List.mem_filterMap]
  constructor
  · rintro ⟨⟨w, r, t⟩, hm, ⟨y, g⟩, hy, h⟩
    split at h
    · next e => simp only [Option.some.injEq] at h; subst h; subst e; exact ⟨hm, hy⟩
    · cases h
  · rintro ⟨hm, hy⟩
    exact ⟨_, hm, _, hy, by simp⟩

/-- **الاسترجاعُ سليم:** كلُّ اشتقاقٍ يُخرجه يولّد اللفظَ. -/
theorem istirjaS_sahih (fil : Bool) (M : List (List Khana × List Nat × List Nat)) (x : List Nat) :
    ∀ d ∈ istirjaS fil M x, ∃ y ∈ suwar fil d.wazn d.jidhr d.lahiqa, y.1 = x :=
  fun d h => ⟨_, ((istirjaS_iff fil M x d).1 h).2, rfl⟩

end Jisr.IlalIdgham
