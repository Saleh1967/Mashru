"""طفراتُ بايثون لـ v18: كلُّ طفرةٍ تغيّر سطرًا في نسخةٍ من الشيفرة، ويجب أن يفشل اختبارٌ من `test_v18`.
وQ0 خطُّ الأساس: نسخةٌ بلا تغيير يجب أن تنجح، فلا يُحسب قتلٌ سببُه البيئة."""
from __future__ import annotations

import glob
import os
import shutil
import subprocess
import sys
import tempfile

SRC = "/home/claude/awzan19"
K = "kull.py"
T = "tashkhis_v18.py"
TAFRAT = [
    ("Q0", K, "", "", "خطُّ الأساس"),
    ("Q1", K, "        if c != MADDA and DAG in m:", "        if DAG in m:", "الخنجريّةُ تردّ آ"),
    ("Q2", K, "        if c != MADDA and DAG in m:", "        if False:", "الخنجريّةُ لا تردّ"),
    ("Q3", K, "        if not S:\n            return k", "        if not S:\n            return k + 1", "موضعُ الموت بعده"),
    ("Q4", K, '"p": 0x629', '"p": 0x62A', "التاءُ المربوطة تاء"),
    ("Q5", K, "ALAMAT = {0x64E, 0x64F, 0x650, 0x64B, 0x64C, 0x64D, 0x652, 0x651, 0x670}",
     "ALAMAT = {0x64E, 0x64F, 0x650, 0x64B, 0x64C, 0x64D, 0x652, 0x670}", "الشدّةُ ليست علامة"),
    ("Q6", K, "    t2 = [c for c in t if c != TATWEEL]", "    t2 = list(t)", "التطويلُ لا يسقط"),
    ("Q7", T, "SABIQA = {0x648, 0x641, 0x628, 0x643, 0x644}", "SABIQA = {0x648, 0x641, 0x643, 0x644}", "الباءُ ليست سابقة"),
    ("Q8", T, "and 0x64B in U[-1][1]", "and 0x64C in U[-1][1]", "تنوينُ الضمّ بدل الفتح"),
    ("Q9", T, "RB.I.conflict7) > 0", "RB.I.conflict) > 0", "التعديلاتُ لا تُطبَّق"),
]


def main():
    ok = True
    for name, fn, old, new, why in TAFRAT:
        d = tempfile.mkdtemp(prefix=f"tafra_{name}_")
        for p in glob.glob(f"{SRC}/*.py"):
            shutil.copy(p, d)
        s = open(f"{d}/{fn}", encoding="utf-8").read()
        if old not in s:
            print(name, "لم يُعثر على السطر"); ok = False; continue
        if old:
            open(f"{d}/{fn}", "w", encoding="utf-8").write(s.replace(old, new, 1))
        r = subprocess.run([sys.executable, "-m", "unittest", "test_v18"], cwd=d, capture_output=True, text=True,
                           env={**os.environ, "AWZAN19_CODE": d})
        failed = [l.split(" ")[1] for l in r.stderr.splitlines() if l.startswith(("FAIL:", "ERROR:"))]
        killed = r.returncode != 0
        if not old:
            ok &= not killed
            print(name, why, "← نجح" if not killed else "← فشل الأساس!", failed[:4])
        else:
            ok &= killed
            print(name, why, "← مقتولة" if killed else "← نجت!", failed[:4])
        shutil.rmtree(d)
    print("كلُّ الطفرات مقتولة" if ok else "طفرةٌ نجت")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
