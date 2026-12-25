"""طفراتُ Lean لـv23 على `Awzan/AwzanQina.lean` (نسخةُ المكتبة؛ لا نسخةَ أخرى): كلُّ طفرةٍ في مجلّدٍ مستقلّ، والمتوقَّعُ المبرهنةُ التي تنكسر (مكتوبٌ قبل التشغيل).
الملفُّ بلا استيرادٍ من المشروع، فيكفيه LEAN_PATH مكتبةُ الأداة. يُشغَّل: python3 -I tafrat_lean_v23.py [مسار lean]"""
import json, os, re, shutil, subprocess, sys
D = os.path.dirname(os.path.abspath(__file__))
LEAN = sys.argv[1] if len(sys.argv) > 1 else "/tmp/lean-4.34.1-linux/bin/lean"
LP = os.path.join(os.path.dirname(os.path.dirname(LEAN)), "lib", "lean")
F = "AwzanQina.lean"
M = [
    ("Q1", "  | .sukun => [.jazm, .bina]", "  | .sukun => []", "murashshah_ne_nil"),
    ("Q2", "  | none, some _ => true", "  | none, some _ => false", "aala_qina"),
    ("Q3", "  fun h => if h ∈ murashshah a then some (w h) else none", "  fun h => some (w h)", "qina_eq_fakk"),
    ("Q4", "  aala lt w (kull.filter (· ∈ murashshah a))", "  aala lt w kull", "fakk_fi_murashshah"),
    ("Q5", "def dalil (h : Hala) : Hala → Nat := fun x => if x = h then 1 else 0",
     "def dalil (h : Hala) : Hala → Nat := fun x => if x = h then 0 else 1", "la_yahdhif_shahid"),
    ("Q6", "def kull : List Hala := [.raf, .nasb, .jarr, .jazm, .bina]", "def kull : List Hala := [.raf, .nasb, .jarr, .jazm]",
     "bina_fi_kull"),
    ("Q7", "  | some x, some y => lt x y", "  | some x, some y => lt y x", "aala_qina"),
    ("Q8", "def akhtar (lt : β → β → Bool) (w : Hala → β) (x y : Hala) : Hala := if lt (w x) (w y) then y else x",
     "def akhtar (lt : β → β → Bool) (w : Hala → β) (x y : Hala) : Hala := if lt (w x) (w y) then x else y", "aala_qina"),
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
src0 = open(os.path.join(os.path.dirname(os.path.dirname(D)), F), encoding="utf-8").read()   # نسخةُ المكتبة Awzan/AwzanQina.lean
for name, old, new, want in M:
    assert src0.count(old) == 1, name
    d = f"/tmp/mut23/{name}"; shutil.rmtree(d, ignore_errors=True); os.makedirs(d)
    s = src0.replace(old, new); open(os.path.join(d, F), "w", encoding="utf-8").write(s)
    r = subprocess.run([LEAN, os.path.join(d, F)], capture_output=True, text=True, env=dict(os.environ, LEAN_PATH=LP), cwd=d, timeout=900)
    br = munkasir(r.stdout + r.stderr, s)
    out[name] = {"marfud": r.returncode != 0, "mutawaqqa": want, "munkasira": br, "isaba": want in br}
    print(name, "مرفوضة" if r.returncode else "عاشت", br, want in br)
json.dump(out, open(os.path.join(D, "tafrat_lean_v23.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print("مرفوضة:", sum(v["marfud"] for v in out.values()), "/", len(out), "| أصابت:", sum(v["isaba"] for v in out.values()))
