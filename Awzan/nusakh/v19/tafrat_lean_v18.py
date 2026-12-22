"""طفراتُ Lean لـ v18: كلُّ طفرةٍ تغيّر نسخةً من `AwzanKull.lean`، ويجب أن يرفضها Lean، ويُطبع اسمُ المبرهنة
التي رفضها. وK0 خطُّ الأساس: النسخةُ بلا تغيير تُبنى بلا خطأ."""
from __future__ import annotations

import os
import shutil
import subprocess
import sys
import tempfile

LEAN = "/home/claude/awzan/lean"
BIN = "/tmp/lean-4.34.1-linux/bin/lean"
LIB = "/tmp/lean-4.34.1-linux/lib/lean"
TAFRAT = [
    ("K0", "", "", "خطُّ الأساس"),
    ("K1", "def alphabet : List Nat := CARt ++ [0x623, 0x625, 0x622, 0x624, 0x626, 0x629, 0x649, WASLA]",
     "def alphabet : List Nat := CARt ++ [0x623, 0x625, 0x622, 0x624, 0x626, 0x649, WASLA]", "التاءُ المربوطة خارج الأبجديّة"),
    ("K2", "    else if u.1 != MADDA && u.2.contains DAG then some (.khanjariyya u.1)",
     "    else if u.2.contains DAG then some (.khanjariyya u.1)", "الخنجريّةُ تردّ آ"),
    ("K3", "base ++ [[4 * car + 3, 4 * car], [4 * car + 3, 4 * car + 1], [4 * car + 3, 4 * car + 2]] else base\n  let last",
     "base ++ [[4 * car + 3, 4 * car + 8], [4 * car + 3, 4 * car + 1], [4 * car + 3, 4 * car + 2]] else base\n  let last",
     "خانةٌ خارج الـ116"),
    ("K4", "    some 1 := by decide", "    some 2 := by decide", "عددُ قراءات «قال»"),
    ("K5", "def murakhkhas (w : List Nat) : Bool := finalWaqf (runC conflict 0 w)",
     "def murakhkhas (w : List Nat) : Bool := finalWasl (runC conflict 0 w)", "الترخيصُ بختم الوصل"),
    ("K6", "  else if u.2.contains DAG then none\n  else if mOpts", "  else if mOpts", "الخنجريّةُ تُقرأ"),
]


def mabrahana(txt, line):
    """اسمُ المبرهنة أو التعريف الذي يقع فيه السطر."""
    for l in reversed(txt.splitlines()[:line]):
        for kw in ("theorem ", "def ", "private theorem "):
            if l.startswith(kw):
                return l[len(kw):].split(" ")[0]
    return "?"


def main():
    ok = True
    for name, old, new, why in TAFRAT:
        d = tempfile.mkdtemp(prefix=f"ltafra_{name}_")
        s = open(f"{LEAN}/AwzanKull.lean", encoding="utf-8").read()
        if old not in s:
            print(name, "لم يُعثر على النصّ"); ok = False; continue
        m = s.replace(old, new, 1) if old else s
        open(f"{d}/AwzanKull.lean", "w", encoding="utf-8").write(m)
        r = subprocess.run([BIN, "AwzanKull.lean"], cwd=d, capture_output=True, text=True,
                           env={**os.environ, "LEAN_PATH": f"{LIB}:{LEAN}"})
        errs = [l for l in r.stdout.splitlines() if ": error" in l]
        rej = r.returncode != 0 and bool(errs)
        where = [mabrahana(m, int(e.split(":")[1])) for e in errs]
        if not old:
            ok &= not rej and r.returncode == 0
            print(name, why, "← بُني بلا خطأ" if r.returncode == 0 and not errs else "← فشل الأساس!", where[:3])
        else:
            ok &= rej
            print(name, why, "← مرفوضة في" if rej else "← قُبلت!", sorted(set(where)))
        shutil.rmtree(d)
    print("كلُّ الطفرات مرفوضة" if ok else "طفرةٌ قُبلت")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
