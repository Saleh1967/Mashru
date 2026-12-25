"""طفراتُ بايثون لـ v19: كلُّ طفرةٍ تغيّر سطرًا في نسخةٍ من الشيفرة، ويجب أن يفشل اختبارٌ من `test_v19`.
وQ0 خطُّ الأساس: نسخةٌ بلا تغيير يجب أن تنجح."""
from __future__ import annotations

import glob
import os
import shutil
import subprocess
import sys
import tempfile

SRC = "/home/claude/awzan20"
M, Qm = "mughlaq.py", "qanun_mirror.py"
TAFRAT = [
    ("Q0", M, "", "", "خطُّ الأساس"),
    ("M1", M, "    if not (6 <= q < 35):\n        return True", "    if not (6 <= q < 34):\n        return True", "الاستثناءُ ينقص حالة"),
    ("M2", M, "w[0] // 4 == q - 6", "w[0] // 4 == q - 5", "المِثلُ بحاملٍ آخر"),
    ("M3", M, "            out.append(Q.FASL)", "            pass", "الجملةُ بلا فصل"),
    ("M4", M, "        v = [sum(v[Q.raw_step_c(cf, q, a)] for a in range(116)) for q in range(97)]",
     "        v = [sum(v[Q.raw_step_c(cf, q, a)] for a in range(115)) for q in range(97)]", "العدُّ ينقص خانة"),
    ("M5", M, "    return 4 * c + v", "    return 4 * v + c", "الخانةُ مقلوبة"),
    ("M6", Qm, "def conflict(k, m): return group(k) == group(m) and k != m and not weak(k) and not weak(m)",
     "def conflict(k, m): return False", "لا قناعَ تنافر"),
    ("M7", M, "        if not (Q.final_wasl(q) and wasl_ok(q, w2)):", "        if not wasl_ok(q, w2):", "لا شرطَ للنهاية الوصليّة"),
    ("M8", M, "            if awail == {3} and not faragh:", "            if awail == {2} and not faragh:", "الساكنُ كسرة"),
    ("M9", M, 'ALAMAT22 = ["\\u064e", "\\u064f", "\\u0650", "\\u0652"]', 'ALAMAT22 = ["\\u064e", "\\u064f", "\\u0650"]',
     "قارئُ أوزان 22 بلا سكون"),
]


def main():
    ok = True
    for name, fn, old, new, why in TAFRAT:
        d = tempfile.mkdtemp(prefix=f"tafra19_{name}_")
        for p in glob.glob(f"{SRC}/*.py"):
            shutil.copy(p, d)
        s = open(f"{d}/{fn}", encoding="utf-8").read()
        if old not in s:
            print(name, "لم يُعثر على السطر"); ok = False; continue
        if old:
            open(f"{d}/{fn}", "w", encoding="utf-8").write(s.replace(old, new, 1))
        r = subprocess.run([sys.executable, "-m", "unittest", "test_v19"], cwd=d, capture_output=True, text=True,
                           env={**os.environ, "AWZAN20_CODE": d})
        failed = sorted({l.split(" ")[1] for l in r.stderr.splitlines() if l.startswith(("FAIL:", "ERROR:"))})
        killed = r.returncode != 0
        if not old:
            ok &= not killed
            print(name, why, "← نجح" if not killed else "← فشل الأساس!", failed)
        else:
            ok &= killed
            print(name, why, "← مقتولة" if killed else "← نجت!", failed[:4])
        shutil.rmtree(d)
    print("كلُّ الطفرات مقتولة" if ok else "طفرةٌ نجت")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
