"""طفراتُ Lean لـ v19: كلُّ طفرةٍ تغيّر نسخةً من `AwzanMughlaq.lean`، ويجب أن يرفضها Lean في مبرهنتها.
وK0 خطُّ الأساس: النسخةُ بلا تغيير تُبنى بلا خطأ."""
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
    ("K1", "decide (q < 97 ∧ q ≠ 5 ∧ ¬(37 ≤ q ∧ q ≤ 66))", "decide (q < 97 ∧ ¬(37 ≤ q ∧ q ≤ 66))", "الحالةُ 5 حالةُ كلمة"),
    ("K2", "!(decide (6 ≤ q ∧ q < 35)) ||", "!(decide (6 ≤ q ∧ q < 34)) ||", "الاستثناءُ ينقص حالة"),
    ("K3", "[0, 84, 9436, 987840,", "[0, 84, 9437, 987840,", "عددُ الطول 2"),
    ("K4", "  | w :: w' :: ws => finalWasl (runC cf 0 w) && waslOK (runC cf 0 w) w' && hukmJumla cf fin (w' :: ws)",
     "  | w :: w' :: ws => waslOK (runC cf 0 w) w' && hukmJumla cf fin (w' :: ws)", "لا شرطَ للنهاية الوصليّة"),
    ("K5", "((List.range 116).map (fun a => v.getD (rawStepC cf q a) 0)).sum",
     "((List.range 115).map (fun a => v.getD (rawStepC cf q a) 0)).sum", "العدُّ ينقص خانة"),
    ("K6", "⟨4 * c.val + v.val, by have := c.isLt; have := v.isLt; omega⟩",
     "⟨3 * c.val + v.val, by have := c.isLt; have := v.isLt; omega⟩", "الخانةُ 3c+v"),
    ("K7", "runC conflict 0 (slgeW [112, 19] ++ slgeW [48, 69]) = 96",
     "runC conflict 0 (slgeW [112, 19] ++ slgeW [4, 69]) = 96", "«أَجْبَعُ» بدل «أَجْشَعُ»"),
    ("K8", "(if a.val / 4 = q.val - 6 ∧ a.val % 4 < 3 then rawStepF 0 a.val else 96)",
     "(if a.val / 4 = q.val - 5 ∧ a.val % 4 < 3 then rawStepF 0 a.val else 96)", "المِثلُ بحاملٍ آخر"),
    ("K9", "    runC cf q (116 :: (4 * c.val + 3) :: w) = 96 := by",
     "    runC cf q (116 :: (4 * c.val + 2) :: w) = 96 := by", "الكسرةُ بعد الفصل ميتة"),
]


def mabrahana(txt, line):
    for l in reversed(txt.splitlines()[:line]):
        for kw in ("theorem ", "def ", "private theorem "):
            if l.startswith(kw):
                return l[len(kw):].split(" ")[0]
    return "?"


def main():
    ok = True
    src = open(f"{LEAN}/AwzanMughlaq.lean", encoding="utf-8").read()
    for name, old, new, why in TAFRAT:
        d = tempfile.mkdtemp(prefix=f"ltafra19_{name}_")
        if old and old not in src:
            print(name, "لم يُعثر على النصّ"); ok = False; continue
        m = src.replace(old, new, 1) if old else src
        open(f"{d}/AwzanMughlaq.lean", "w", encoding="utf-8").write(m)
        r = subprocess.run([BIN, "AwzanMughlaq.lean"], cwd=d, capture_output=True, text=True,
                           env={**os.environ, "LEAN_PATH": f"{LIB}:{LEAN}"})
        errs = [l for l in r.stdout.splitlines() if ": error" in l]
        where = sorted({mabrahana(m, int(e.split(":")[1])) for e in errs})
        if not old:
            good = r.returncode == 0 and not errs
            ok &= good
            print(name, why, "← بُني بلا خطأ" if good else "← فشل الأساس!", where)
        else:
            rej = r.returncode != 0 and bool(errs)
            ok &= rej
            print(name, why, "← مرفوضة في" if rej else "← قُبلت!", where)
        shutil.rmtree(d)
    print("كلُّ الطفرات مرفوضة" if ok else "طفرةٌ قُبلت")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
