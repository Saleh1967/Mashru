#!/usr/bin/env python3
"""ليفُ كلّ مبرهنة من بيئة Lean نفسِها (لا من نصّ الملفّات).

الليفُ هنا: المبرهناتُ العامّةُ في وحدات المشروع التي يستعملها برهانُ المبرهنة (ثوابتُ قيمتها بـ`Expr.getUsedConstants`)، بعد
فكّ المساعدات التي يولّدها Lean (`_proof_n`، `match_n`، `eq_n`، وكلُّ اسمٍ داخليّ) إلى ما تستعمله هي. والمقدّماتُ: عددُ
الفروض (المتغيّراتِ التي نوعُها قضيّة) في عبارة المبرهنة.

الاستعمال:
  python3 -I tahaqquq/lif_mubarhanat.py [--wahdat <وحدة>...] [--out <tsv>] [--ism <مبرهنة>...] [--tawzif tahaqquq/tawzif.json]
  - بلا `--wahdat`: تُستورد وحداتُ المشروع كلُّها (مجلّداتُ `DIRS`) إلّا جذورَ التنفيذيّات في lakefile.toml (في كلٍّ منها `main`).
  - المخرج TSV: الاسم، الوحدة، عددُ الفروض، الليفُ المباشر (عددًا)، الليفُ الكامل (عددًا، بالتعدّي)، الليفُ المباشر بأسمائه.
  - `--ism`: يطبع الليفَ الكامل للمبرهنات المسمّاة.
  - `--tawzif`: يعدّ المبرهناتِ في وحداتٍ غيرِ موظَّفة (خريطةُ التوظيف ٥خ٤)، وهي «غيرُ الموصولة» بتنفيذيٍّ.

حدُّه (معلَن): يقرأ بيئةَ Lean المبنيّة (`lake env lean`)، فلا يرى ما لم يُبنَ؛ والمبرهنةُ العامّة ما كان `theorem`/`lemma` بلا اسمٍ
داخليّ ولا مولَّدٍ (`musaid`)، وما يولّده Lean للبنى والتعدادات يُستثنى بآخر اسمه؛ والليفُ على مبرهنات المشروع وحدها (ما في Init/Std/Lean خارجه)؛ وفكُّ المساعدات إلى عمق 64؛ والأعدادُ عدُّ أداةٍ بلا وسم.
"""
import argparse
import json
import os
import re
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DIRS = ["A116", "Nabt", "SLGE", "Dal", "Madlul", "Jisr", "Aql", "Nizam", "Faahis", "Qari", "Awzan"]

LEAN = r'''
open Lean Meta

def bawadi : List String := BAWADI

def modOf (env : Environment) (n : Name) : Option Name :=
  (env.getModuleIdxFor? n).map fun i => env.header.moduleNames[i.toNat]!

def minMashru (env : Environment) (n : Name) : Bool :=
  match modOf env n with
  | some m => match m with
    | .str _ _ => bawadi.contains (m.getRoot.toString)
    | _ => false
  | none => false

/-- مساعدٌ يولّده Lean: اسمٌ داخليّ، أو آخرُه proof_/match_/eq_، أو ما يولّده للبنى والتعدادات (sizeOf_spec، inj، injEq،
ofNat_ctorIdx، congr_simp، brecOn، below، binductionOn، noConfusion). -/
def musaid (n : Name) : Bool :=
  n.isInternal ||
  (match n with
   | .str _ s => s.startsWith "proof_" || s.startsWith "match_" || s.startsWith "eq_" || s == "eq_def" ||
       s == "sizeOf_spec" || s == "inj" || s == "injEq" || s == "ofNat_ctorIdx" || s.startsWith "congr_simp" ||
       s == "brecOn" || s == "below" || s == "binductionOn" || s == "noConfusion" || s == "noConfusionType"
   | _ => false)

def mubarhana (env : Environment) (n : Name) : Bool :=
  match env.find? n with
  | some (.thmInfo _) => true
  | _ => false

/-- الثوابتُ المستعملة بعد فكّ المساعدات إلى ما تستعمله. -/
partial def lif (env : Environment) (fuel : Nat) (seen : Std.HashSet Name) (acc : Std.HashSet Name) :
    List Name → Std.HashSet Name × Std.HashSet Name
  | [] => (seen, acc)
  | d :: rest =>
    if seen.contains d then lif env fuel seen acc rest
    else
      let seen := seen.insert d
      if minMashru env d then
        if musaid d then
          match fuel, env.find? d with
          | f + 1, some c =>
            match c.value? with
            | some v => let (seen, acc) := lif env f seen acc v.getUsedConstants.toList
                        lif env fuel seen acc rest
            | none => lif env fuel seen acc rest
          | _, _ => lif env fuel seen acc rest
        else if mubarhana env d then lif env fuel seen (acc.insert d) rest
        else lif env fuel seen acc rest
      else lif env fuel seen acc rest

def adadFurud (t : Expr) : MetaM Nat :=
  forallTelescope t fun xs _ => do
    let mut h := 0
    for x in xs do
      let ty ← inferType x
      let s ← inferType ty
      if (← whnf s).isProp then h := h + 1
    pure h

#eval show MetaM Unit from do
  let env ← getEnv
  for (n, c) in env.constants.map₁.toList do
    match c with
    | .thmInfo t =>
      if minMashru env n && !musaid n then
        let (_, acc) := lif env 64 {} {} t.value.getUsedConstants.toList
        let deps := acc.toList.map (·.toString) |>.toArray.qsort (· < ·)
        let nh ← adadFurud t.type
        let m := (modOf env n).map (·.toString) |>.getD "?"
        IO.println s!"LIF\t{n}\t{m}\t{nh}\t{",".intercalate deps.toList}"
    | _ => pure ()
'''


def judhur_tanfidhiyyat():
    """جذورُ التنفيذيّات في lakefile.toml (في كلٍّ منها `main`، فلا تُستورد معًا)."""
    out = set()
    for line in open(os.path.join(ROOT, "lakefile.toml"), encoding="utf-8"):
        m = re.match(r'root = "([^"]+)"', line.strip())
        if m:
            out.add(m.group(1))
    return out


def wahdat():
    """وحداتُ المشروع كلُّها إلّا جذورَ التنفيذيّات (كـtest_wiratha.py)."""
    out = set()
    judhur = judhur_tanfidhiyyat()
    for d in DIRS:
        for dirpath, _, files in os.walk(os.path.join(ROOT, d)):
            for f in files:
                if f.endswith(".lean"):
                    rel = os.path.relpath(os.path.join(dirpath, f), ROOT)
                    out.add(rel[:-5].replace(os.sep, "."))
    for line in open(os.path.join(ROOT, "Audit.lean"), encoding="utf-8"):
        m = re.match(r"import (\S+)", line)
        if m:
            out.add(m.group(1))
    return sorted(out - judhur)


def istikhraj(units, timeout=3600):
    """يشغّل Lean على الوحدات ويعيد {اسم: (وحدة، فروض، [ليف مباشر])}."""
    bawadi = "[" + ", ".join(f'"{d}"' for d in DIRS) + "]"
    src = "".join(f"import {m}\n" for m in units) + "import Lean\n" + LEAN.replace("BAWADI", bawadi)
    with tempfile.TemporaryDirectory() as d:
        p = os.path.join(d, "LifMubarhanat.lean")
        with open(p, "w", encoding="utf-8") as f:
            f.write(src)
        r = subprocess.run(["lake", "env", "lean", p], cwd=ROOT, capture_output=True, text=True, timeout=timeout)
    out = r.stdout + r.stderr
    if r.returncode != 0 or "error" in out:
        raise RuntimeError("فحصُ Lean لم يجرِ:\n" + out[-2000:])
    jadwal = {}
    for line in out.splitlines():
        if not line.startswith("LIF\t"):
            continue
        _, ism, wahda, nh, deps = line.split("\t")
        jadwal[ism] = (wahda, int(nh), [x for x in deps.split(",") if x])
    return jadwal


def lif_kamil(jadwal):
    """الليفُ الكامل بالتعدّي لكلّ مبرهنة (على مبرهنات الجدول)."""
    memo = {}
    sys.setrecursionlimit(10000)

    def go(n, stack):
        if n in memo:
            return memo[n]
        if n in stack:
            return set()
        stack.add(n)
        s = set()
        for d in jadwal.get(n, ("", 0, []))[2]:
            s.add(d)
            s |= go(d, stack)
        stack.discard(n)
        memo[n] = s
        return s

    return {n: go(n, set()) for n in jadwal}


def khulasa(jadwal, kamil, tawzif=None):
    n = len(jadwal)
    awraq = sum(1 for v in jadwal.values() if not v[2])
    mustaamal = {}
    for v in jadwal.values():
        for d in v[2]:
            mustaamal[d] = mustaamal.get(d, 0) + 1
    judhur = sum(1 for k in jadwal if k not in mustaamal)
    bila_furud = sum(1 for v in jadwal.values() if v[1] == 0)
    hubs = sorted(mustaamal.items(), key=lambda kv: (-kv[1], kv[0]))[:10]
    akbar = sorted(((len(kamil[k]), k) for k in jadwal), reverse=True)[:10]
    out = {"mubarhanat": n, "awraq": awraq, "judhur": judhur, "bila_furud": bila_furud,
           "furud_majmu": sum(v[1] for v in jadwal.values()),
           "hubs": hubs, "akbar_lif": [(k, c) for c, k in akbar]}
    if tawzif:
        t = json.load(open(tawzif, encoding="utf-8"))
        ghayr = set(t["ghayr_muwazzafa"])
        out["fi_wahdat_ghayr_muwazzafa"] = sum(1 for v in jadwal.values() if v[0] in ghayr)
        out["fi_wahdat_muwazzafa"] = sum(1 for v in jadwal.values() if v[0] not in ghayr)
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--wahdat", nargs="*")
    ap.add_argument("--out")
    ap.add_argument("--ism", nargs="*", default=[])
    ap.add_argument("--tawzif")
    a = ap.parse_args()
    units = a.wahdat if a.wahdat else wahdat()
    jadwal = istikhraj(units)
    kamil = lif_kamil(jadwal)
    if a.out:
        with open(a.out, "w", encoding="utf-8") as f:
            f.write("ism\twahda\tfurud\tlif_mubashir\tlif_kamil\tlif\n")
            for k in sorted(jadwal):
                w, nh, deps = jadwal[k]
                f.write(f"{k}\t{w}\t{nh}\t{len(deps)}\t{len(kamil[k])}\t{','.join(deps)}\n")
    for k in a.ism:
        if k not in jadwal:
            print(f"LIF {k}: ليس في الجدول")
            continue
        w, nh, deps = jadwal[k]
        print(f"LIF {k} ({w}) furud={nh} mubashir={len(deps)} kamil={len(kamil[k])}")
        for d in deps:
            print(f"  ← {d}")
        for d in sorted(kamil[k] - set(deps)):
            print(f"  ⇐ {d}")
    kh = khulasa(jadwal, kamil, a.tawzif)
    print(json.dumps(kh, ensure_ascii=False))


if __name__ == "__main__":
    main()
