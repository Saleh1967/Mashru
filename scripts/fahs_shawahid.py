#!/usr/bin/env python3
"""فاحصُ شواهد المبرهنات: يقرأ برهانَ كلّ شاهدٍ من نصّه المودَع، وتقبله نواةُ Lean أو يُردّ بسببه.

python3 -I scripts/fahs_shawahid.py [<i>/<n>]      يعرض المودَع كلَّه (أو ما رتبتُه k وk % n = i) على النواة، ويسمّي ما رُدّ وما لا سطرَ له من جدول المبرهنات (خروج 1)
python3 -I scripts/fahs_shawahid.py --milaf <ملفّ>   يعرض ملفًّا آخر بالصيغة نفسِها على المشروع كما هو الآن: كاللقطة المختومة shawahid_burhan_20261229.tsv، فيُعرف ما بقي منها قائمًا

المودَع: jadawil/shawahid_burhan.tsv (الاسم، والنوع، والبرهان) لكلّ مبرهنةٍ عامّةٍ في jadawil/mubarhanat.tsv بترتيبه. ولا يعتمد الفاحصُ على أداة البحث ولا على ما
كُتب باليد (scripts/shawahid_mubarhanat.py): يقرأ النصَّ وحده.

الأنواعُ أربعة:
- «تطبيق»: المبرهنةُ على معطياتها وفروضها كلِّها، والعبارةُ عبارتُها على تلك المعطيات.
- «نفي» (نتيجتُها `False`): على ما عدا آخرَ فروضها، فعبارتُه نفيُ ذلك الفرض مع اجتماع ما قبله.
- «مغلقة»: لا معطى لها ولا فرضَ في صدرها، فهي شاهدُ نفسها ولا برهانَ يُودَع («-»).
- «فارغة»: لا تجتمع فروضُها: برهانُها أنّ معطياتِها وفروضَها تُنتج `False`. وليست شاهدًا.

صيغةُ البرهان: عقدٌ يفصلها فراغ، كلٌّ منها حدٌّ من حدود Lean على أرقام عقدٍ قبلها، وآخرُها الحدُّ كلُّه:
`bN` متغيّرٌ مربوط، `sN` نوعٌ بمستواه، `nN` عدد، `tنصّ` نصّ، `cاسم|مستويات` ثابت، `aI,J` تطبيق، `lI,J` دالّة، `pI,J` جداءٌ تابع، `eI,J,K` تعيينٌ موضعيّ، `jاسم|I,K` إسقاط.
وما لا يُكتب في النصّ بلفظه (الفراغُ والفاصلُ ونحوُهما) رمزُه `%عدد;`.

حدُّه: يفحص ما في بيئة Lean المبنيّة (`lake build` قبله)؛ وقبولُه أنّ الفروضَ التي في صدر العبارة تجتمع على المعطى المسمّى، لا الفروضَ الداخلةَ في نتيجتها، ولا أنّ المبرهنةَ مفيدةٌ ولا أنّها مطابقةٌ للّغة.
"""
import importlib.util
import os
import subprocess
import sys
import tempfile

JADHR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BURHAN = os.path.join(JADHR, "jadawil/shawahid_burhan.tsv")
MUBARHANAT = os.path.join(JADHR, "jadawil/mubarhanat.tsv")
UMUD = ["ism", "naw", "burhan"]

LEAN = r'''
open Lean Meta
namespace FahsShawahid

def fakkNass (s : String) : Except String String := do
  match s.splitOn "%" with
  | [] => return ""
  | a :: r =>
    let mut out := a
    for x in r do
      match x.splitOn ";" with
      | k :: t@(_ :: _) =>
        let some k := k.toNat? | throw "رمزُ محرفٍ فاسد"
        out := out.push (Char.ofNat k) ++ ";".intercalate t
      | _ => throw "رمزُ محرفٍ ناقص"
    return out

def fakkIsm (s : String) : Except String Name := do
  let mut n : Name := .anonymous
  for x in s.splitOn "." do
    if x.startsWith "#" then
      let some k := (x.drop 1).toString.toNat? | throw "عددٌ فاسدٌ في اسم"
      n := .num n k
    else n := .str n (← fakkNass x)
  return n

def istirad (s : String) : Except String Expr := do
  let mut a : Array Expr := #[]
  let raqm (x : String) : Except String Nat := match x.toNat? with | some k => pure k | none => throw s!"عددٌ فاسد «{x}»"
  for t in s.splitOn " " do
    let b := (t.drop 1).toString
    let u (x : String) : Except String Expr := do match a[← raqm x]? with | some e => pure e | none => throw s!"عقدةٌ لاحقة «{t}»"
    let e : Expr ← match t.front, b.splitOn "|" with
      | 'b', _ => pure (.bvar (← raqm b))
      | 's', _ => pure (.sort (Level.ofNat (← raqm b)))
      | 'n', _ => pure (.lit (.natVal (← raqm b)))
      | 't', _ => pure (.lit (.strVal (← fakkNass b)))
      | 'c', [n, ls] => pure (.const (← fakkIsm n) (← ((ls.splitOn ",").filter (· != "")).mapM fun x => do pure (Level.ofNat (← raqm x))))
      | 'j', [n, r] => match r.splitOn "," with
        | [i, k] => pure (.proj (← fakkIsm n) (← raqm i) (← u k))
        | _ => throw s!"عقدةٌ فاسدة «{t}»"
      | c, _ => match c, b.splitOn "," with
        | 'a', [i, j] => pure (.app (← u i) (← u j))
        | 'l', [i, j] => pure (.lam `x (← u i) (← u j) .default)
        | 'p', [i, j] => pure (.forallE `x (← u i) (← u j) .default)
        | 'e', [i, j, k] => pure (.letE `x (← u i) (← u j) (← u k) false)
        | _, _ => throw s!"عقدةٌ فاسدة «{t}»"
    a := a.push e
  match a.back? with
  | some e => return e
  | none => throw "فارغ"

/-- عبارةُ المبرهنة على معطياتها. -/
def alaMutayat (t : Expr) (a : Array Expr) : Option Expr := Id.run do
  let mut t := t
  for _ in a do
    match t.consumeMData with
    | .forallE _ _ b _ => t := b
    | _ => return none
  return some (t.instantiateRev a)

def nassUbara (e : Expr) : MetaM String := do
  return toString (← withOptions (fun o => ((o.set `pp.proofs false).set `format.width (100000 : Nat)).set `pp.maxSteps (3000 : Nat)) (ppExpr e))

def masmuh : List Name := [``propext, ``Classical.choice, ``Quot.sound]

/-- ما يبلغه الحدُّ من مسلّماتٍ غير المسموحة. وما زير من الثوابت بلا مسلّمةٍ زائدة لا يُزار ثانيةً لشاهدٍ بعده؛ وما فيه زائدةٌ يُزار لكلّ شاهدٍ يبلغه. -/
def musallamat (env : Environment) (zur : IO.Ref (Std.HashSet Name)) (saff0 : Array Name) : IO (Array Name) := do
  let mut saff := saff0
  let mut out := #[]
  let mut jadid : Std.HashSet Name := {}
  while !saff.isEmpty do
    let n := saff.back!
    saff := saff.pop
    if jadid.contains n || (← zur.get).contains n then continue
    jadid := jadid.insert n
    match env.find? n with
    | none => out := out.push n
    | some (.axiomInfo _) => unless masmuh.contains n do out := out.push n
    | some c =>
      saff := saff ++ c.type.getUsedConstants
      if let some v := c.value? (allowOpaque := true) then saff := saff ++ v.getUsedConstants
      if let .inductInfo i := c then saff := saff ++ i.ctors.toArray
  if out.isEmpty then zur.modify fun z => jadid.fold (·.insert ·) z
  return out

/-- حدُّ كلفة ما يُعرض على النواة، بعدّاد نبضاتها هي: ما جاوزه يُردّ باسمه ولا يُنتظر. وأثقلُ شاهدٍ مودَعٍ وحدَه دون ستّة ملايين (قيس 2026-12-29). -/
def haddNabad : Nat := 10000000

/-- حكمُ النواة على حدٍّ برهانًا لعبارة، في موضعه لا في مهمّةٍ مؤجَّلة: `addDecl` في ملفٍّ يشغّله `lean` يعود قبل أن تحكم النواة (`Elab.async`)، ورفضُها رسالةٌ بعده لا استثناء.
وفي خيطٍ وحدَه: عدّادُ النواة لكلّ خيطٍ يتراكم من أوّله، وهو غيرُ `IO.getNumHeartbeats`، فلا يَحدّ الحدُّ شاهدًا بعينه إلّا إذا بدأ خيطُه من صفر. -/
def raddNawat (p t : Expr) (hadd : Nat := haddNabad) : MetaM (Option String) := do
  let env ← getEnv
  let r := Task.spawn (prio := .dedicated) fun _ =>
    env.addDeclCore (.ofNat hadd) 0 (.thmDecl { name := `ShahidMuaqqat, levelParams := [], type := t, value := p }) none
  match r.get with
  | .ok _ => return none
  | .error e => return some (((← (e.toMessageData (← getOptions)).toString).take 160).toString)

/-- ما يُحسب في `tajriba`: لا يبلغه الحدُّ 100 ويبلغه حدُّ الشاهد. -/
def mahsub : Nat := (List.range 50).foldl (· + ·) 0

/-- **تجربةُ النواة قبل أيّ شاهد، في كلّ تشغيل:** برهانٌ كاذبٌ تردّه، وصادقٌ تقبله دون حدّه وتردّه إذا جاوزه. وإلّا وقف الفحصُ ولم يُكتب حكم. -/
def tajriba : MetaM Unit := do
  let t := mkApp3 (mkConst ``Eq [1]) (mkConst ``Nat) (mkConst ``mahsub) (mkRawNatLit 1225)
  let p := mkApp2 (mkConst ``Eq.refl [1]) (mkConst ``Nat) (mkRawNatLit 1225)
  unless (← raddNawat (mkConst ``True.intro) (mkConst ``False)).isSome do throwError "النواةُ لم تردّ برهانًا كاذبًا"
  unless (← raddNawat p t).isNone do throwError "النواةُ ردّت برهانًا صادقًا"
  unless (← raddNawat p t 100).isSome do throwError "حدُّ النبضات لا يَحدّ"

/-- برهانٌ واحدٌ لوصل العبارات كلِّها، شجرةً متوازنة. -/
partial def wasl (a : Array (Expr × Expr)) (i j : Nat) : Expr × Expr :=
  if i + 1 ≥ j then a[i]! else
    let k := (i + j) / 2
    let (p, s) := wasl a i k
    let (q, t) := wasl a k j
    (mkApp4 (mkConst ``And.intro) s t p q, mkApp2 (mkConst ``And) s t)

/-- ما يُعرض على النواة: البرهانُ وعبارتُه، بعد أن طابق سطرُه مبرهنتَه ونوعَه. -/
structure Mard where
  burhan : Expr
  ibara : Expr

/-- شاهدٌ مطابقٌ لمبرهنته: حدٌّ مغلقٌ رأسُه المبرهنةُ نفسُها على معطياتها وفروضها كلِّها؛ والعبارةُ عبارتُها على تلك المعطيات. -/
def mardShahid (ism naw : String) (e : Expr) : MetaM (Except String Mard) := do
  let .const n ls := e.getAppFn | return .error "رأسُه ليس مبرهنة"
  unless n.toString == ism do return .error s!"رأسُه {n}"
  let some (.thmInfo d) := (← getEnv).find? n | return .error "لا مبرهنةَ بهذا الاسم"
  if e.hasLooseBVars || e.hasFVar || e.hasMVar || e.hasLevelParam then return .error "ليس مغلقًا"
  unless ls.length == d.levelParams.length do return .error "مستوياتُه"
  let arq := d.type.getForallBinderNames.length
  let adad := e.getAppNumArgs
  let some t := alaMutayat (d.type.instantiateLevelParams d.levelParams ls) e.getAppArgs | return .error "معطياتٌ زائدة"
  if naw == "نفي" then
    unless adad + 1 == arq do return .error s!"معطياتُه {adad} من {arq}"
    let .forallE _ _ b _ := t | return .error "لا فرضَ أخير"
    unless b.isConstOf ``False do return .error "نتيجتُه ليست False"
  else
    unless naw == "تطبيق" do return .error s!"نوعُه «{naw}»"
    unless adad == arq && arq != 0 do return .error s!"معطياتُه {adad} من {arq}"
  return .ok ⟨e, t⟩

/-- مبرهنةُ المشروع باسمها المكتوب. -/
def mubarhanaBi (ism : String) : MetaM (Option TheoremVal) := do
  match (← getEnv).find? ism.toName with
  | some (.thmInfo d) => return if d.name.toString == ism then some d else none
  | _ => return none

def mardMughlaqa (ism burhan : String) : MetaM (Except String Mard) := do
  let some d ← mubarhanaBi ism | return .error "لا مبرهنةَ بهذا الاسم"
  if burhan != "-" then return .error "لا برهانَ يُودَع لمغلقة"
  if d.type.consumeMData.isForall || !d.levelParams.isEmpty then return .error "ليست مغلقة"
  return .ok ⟨mkConst d.name, d.type⟩

def mardFarigha (ism : String) (e : Expr) : MetaM (Except String Mard) := do
  let some d ← mubarhanaBi ism | return .error "لا مبرهنةَ بهذا الاسم"
  if e.hasLooseBVars || e.hasFVar || e.hasMVar || e.hasLevelParam then return .error "ليس مغلقًا"
  unless d.type.consumeMData.isForall && d.levelParams.isEmpty do return .error "لا فروضَ لها"
  return .ok ⟨e, ← forallTelescope d.type fun xs _ => mkForallFVars xs (mkConst ``False)⟩

def mard (ism naw u : String) : MetaM (Except String Mard) := do
  if naw == "مغلقة" then return ← mardMughlaqa ism u
  match istirad u with
  | .error x => return .error x
  | .ok e => if naw == "فارغة" then mardFarigha ism e else mardShahid ism naw e

/-- كم شاهدًا يُعرض على النواة في عبارةٍ واحدة. -/
def haddJamaa : Nat := 256

/-- تُعرض الشواهدُ جماعاتٍ بترتيب أسمائها: وصلُ عباراتها عبارةٌ واحدة، فما حسبته النواةُ لشاهدٍ لا تعيده لجاره؛ وقبولُ الوصل قبولُ كلِّ طرف. وإن رُدّت جماعةٌ عُرض شواهدُها واحدًا واحدًا ليُسمّى المردود.
ثمّ المسلّماتُ لكلّ شاهدٍ وحده. -/
def fahsKull (a : Array (String × Except String Mard)) : MetaM (Array (Except String Mard)) := do
  let env ← getEnv
  let zur ← IO.mkRef {}
  let mut out := a.map (·.2)
  let t := (Array.range a.size).filter (fun i => a[i]!.2.isOk) |>.qsort (fun i j => a[i]!.1 < a[j]!.1)
  let hadd (i : Nat) : Expr × Expr := match a[i]!.2 with | .ok m => (m.burhan, m.ibara) | .error _ => (mkConst ``True.intro, mkConst ``True)
  for k in [0:(t.size + haddJamaa - 1) / haddJamaa] do
    let j := t.extract (k * haddJamaa) ((k + 1) * haddJamaa)
    let (p, s) := wasl (j.map hadd) 0 j.size
    if (← raddNawat p s).isSome then
      for i in j do
        let (p, s) := hadd i
        if let some x ← raddNawat p s then out := out.set! i (.error ("ردّته النواة: " ++ x))
  for i in t do
    if out[i]!.isOk then
      let m ← musallamat env zur (hadd i).1.getUsedConstants
      unless m.isEmpty do out := out.set! i (.error s!"مسلّماتٌ {m}")
  return out

set_option maxHeartbeats 0 in
#eval show MetaM Unit from do
  tajriba
  let o ← IO.FS.Handle.mk ((← IO.getEnv "SHAHID_MAKHRAJ").getD "") .write
  let satr (s : String) : String := (s.replace "\n" " ").replace "\t" " "
  let mut a := #[]
  for l in ← IO.FS.lines ((← IO.getEnv "SHAHID_BURHAN").getD "") do
    let r : Except String Mard ← match l.splitOn "\t" with
      | [n, naw, u] => tryCatchRuntimeEx (mard n naw u) fun x => do return .error (((← x.toMessageData.toString).take 160).toString)
      | _ => pure (.error "سطرٌ فاسد")
    a := a.push ((l.splitOn "\t").headD "", r)
  for ((ism, _), r) in a.zip (← fahsKull a) do
    match r with
    | .error x => o.putStrLn s!"رُدّ\t{ism}\t{satr x}"
    | .ok m => o.putStrLn s!"قُبل\t{ism}\t{satr (← tryCatchRuntimeEx (nassUbara m.ibara) (fun _ => pure "؟"))}"
  o.putStrLn s!"تمّ\t{a.size}"

end FahsShawahid
'''


def wahdat():
    """وحداتُ المشروع كلُّها إلّا جذورَ التنفيذيّات: قائمةُ tahaqquq/lif_mubarhanat.py."""
    s = importlib.util.spec_from_file_location("lif_mubarhanat", os.path.join(JADHR, "tahaqquq/lif_mubarhanat.py"))
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m.wahdat()


def satr(p):
    if not os.path.exists(p):
        return []
    with open(p, encoding="utf-8") as f:
        return [l.split("\t") for l in f.read().split("\n") if l]


def maudaa(p=BURHAN):
    """[[اسم، نوع، برهان]] بترتيبها."""
    r = satr(p)
    if r and r[0] != UMUD:
        raise ValueError(f"أعمدةُ {p}: {r[0]}")
    return r[1:]


def fahs(rows, timeout=None):
    """يعرض [[اسم، نوع، برهان]] على النواة في عمليّةٍ واحدة، ويعيد لكلّ سطرٍ بترتيبه (قُبل؟، العبارةُ أو سببُ الردّ)."""
    with tempfile.TemporaryDirectory() as d:
        p, b, o = (os.path.join(d, x) for x in ("Fahs.lean", "burhan", "makhraj"))
        with open(p, "w", encoding="utf-8") as f:
            f.write("".join(f"import {m}\n" for m in wahdat()) + "import Lean\n" + LEAN)
        with open(b, "w", encoding="utf-8") as f:
            f.write("".join("\t".join(r) + "\n" for r in rows))
        r = subprocess.run(["lake", "env", "lean", p], cwd=JADHR, env=dict(os.environ, SHAHID_BURHAN=b, SHAHID_MAKHRAJ=o), capture_output=True, text=True, timeout=timeout)
        return qiraa([x[0] for x in rows], r.returncode, satr(o), r.stdout + r.stderr)


def qiraa(asma, ramz, out, risala=""):
    """حكمُ كلّ اسمٍ من مخرج Lean. ولا يُقرأ حكمٌ من عمليّةٍ خرجت بخطإٍ (قُتلت، أو ردّت النواةُ شيئًا بعد موضعه)، ولا من مخرجٍ مقطوعٍ بلا سطر التمام بعدده، ولا على غير الأسماء بترتيبها."""
    if ramz or not out or out[-1] != ["تمّ", str(len(asma))] or [x[1] for x in out[:-1]] != asma:
        raise RuntimeError(f"لم يتمّ الفحص (خروج {ramz}، {len(out)} سطرًا): " + risala[-1500:])
    return [(x[0] == "قُبل", x[2]) for x in out[:-1]]


def main():
    a = sys.argv[1:]
    milaf = a[1] if len(a) == 2 and a[0] == "--milaf" else None
    if milaf:
        a = []
    x = a[0].split("/") if a else ["0", "1"]
    if len(a) > 1 or len(x) != 2 or not all(k.isdigit() for k in x) or int(x[0]) >= int(x[1]):
        print(__doc__)
        return 2
    kull = maudaa(milaf or BURHAN)
    lahu = {r[0] for r in kull}
    naqis = [r[2] for r in satr(MUBARHANAT)[1:] if r[2] not in lahu]
    rows = kull[int(x[0])::int(x[1])]
    rudd = [(r[0], t) for r, (ok, t) in zip(rows, fahs(rows)) if not ok]
    for r, t in rudd:
        print(f"رُدّ\t{r}\t{t}")
    for r in naqis:
        print(f"بلا سطر\t{r}")
    print(f"قُبل {len(rows) - len(rudd)} من {len(rows)}، وبلا سطرٍ {len(naqis)}")
    return 1 if rudd or naqis or not rows else 0


if __name__ == "__main__":
    sys.exit(main())
