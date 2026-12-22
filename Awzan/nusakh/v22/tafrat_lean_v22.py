"""طفراتُ Lean لـv22 على AwzanBitat: كلُّ طفرةٍ في مجلّدٍ مستقلّ، والمتوقَّعُ المبرهنةُ التي تنكسر (مكتوبٌ قبل التشغيل)."""
import json, os, re, shutil, subprocess
D = os.path.dirname(os.path.abspath(__file__))
LEAN = "/tmp/lean-4.34.1-linux/bin/lean"
LP = ("/tmp/lean-4.34.1-linux/lib/lean:/home/claude/a116b/.lake/build/lib/lean:/home/claude/awzan/lean:"
      "/home/claude/awzan21/lean:/home/claude/mashru_b/.lake/build/lib/lean:/home/claude/awzan22/lean")
F = "AwzanBitat.lean"
M = [
    ("B1", "def wazn {E : Type} [DecidableEq E] (D : Mawda E) (e : E) : Nat := (shuhud D e).length",
     "def wazn {E : Type} [DecidableEq E] (D : Mawda E) (e : E) : Nat := (shuhud D e).length + 1", "jam"),
    ("B2", "def bast (A : List Nat) (w : Nat → Nat) (α a : Nat) : Nat := if a ∈ A then w a + α else 0",
     "def bast (A : List Nat) (w : Nat → Nat) (α a : Nat) : Nat := if a ∈ A then w a + α else α", "la_khuruj"),
    ("B3", "def bitat (a : Nat) : List Bool := (List.range 7).map a.testBit",
     "def bitat (a : Nat) : List Bool := (List.range 6).map a.testBit", "bitat_rajia"),
    ("B4", "def shuhud {E : Type} [DecidableEq E] (D : Mawda E) (e : E) : List Nat := (D.filter (fun x => x.2 == e)).map (·.1)",
     "def shuhud {E : Type} [DecidableEq E] (D : Mawda E) (e : E) : List Nat := (D.filter (fun x => x.2 == e)).map (fun x => x.1 + 1)", "tatabbu"),
    ("B5", "  | .damm n a b _ _ => s n a b + naqat s a + naqat s b", "  | .damm n a b _ _ => s n a b + naqat s a", "naqat_tafkik"),
]

def munkasir(log, src):
    L = src.split("\n"); names = set()
    for m in re.finditer(r":(\d+):\d+: error", log):
        for i in range(int(m.group(1)) - 1, -1, -1):
            t = re.match(r"\s*theorem (\S+)", L[i])
            if t:
                names.add(t.group(1)); break
    return sorted(names)

out = {}
src0 = open(os.path.join(D, "lean", F), encoding="utf-8").read()
for name, old, new, want in M:
    assert src0.count(old) == 1, name
    d = f"/tmp/mut22/{name}"; shutil.rmtree(d, ignore_errors=True); os.makedirs(d)
    s = src0.replace(old, new); open(os.path.join(d, F), "w", encoding="utf-8").write(s)
    r = subprocess.run([LEAN, os.path.join(d, F)], capture_output=True, text=True, env=dict(os.environ, LEAN_PATH=LP), cwd=d, timeout=900)
    br = munkasir(r.stdout + r.stderr, s)
    out[name] = {"marfud": r.returncode != 0, "mutawaqqa": want, "munkasira": br, "isaba": want in br}
    print(name, "مرفوضة" if r.returncode else "عاشت", br, want in br)
json.dump(out, open(os.path.join(D, "tafrat_lean_v22.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print("مرفوضة:", sum(v["marfud"] for v in out.values()), "/", len(out), "| أصابت:", sum(v["isaba"] for v in out.values()))
