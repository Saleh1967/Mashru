"""طفراتُ v16: كلُّ طفرةٍ تغيّر سطرًا في نسخةٍ من الشيفرة، ثمّ تُشغَّل `test_v16` عليها، ويجب أن يفشل اختبار."""
from __future__ import annotations

import glob
import os
import shutil
import subprocess
import sys
import tempfile

SRC = "/home/claude/awzan17"
TAFRAT = [
    ("C1", "rabt_lane.py", "if nx and ms == SUK and nx[0] == ch:", "if False:", "المضعَّفُ لا يُدمج"),
    ("C2", "rabt_lane.py", "var = madd if i == 0 else madd + [(l + [ch, \"ا\"], b + [Fa[i], Fa[i + 1]]) for l, b in var]",
     "var = madd", "الممدودةُ وسطَ الكلمة آ وجوبًا"),
    ("C3", "rabt_lane.py", "o = _wasl(Fa[i], Fa[i + 1])", "o = Fa[i] + Fa[i + 1]", "دمجٌ باتّحادٍ لا بوصل"),
    ("C4", "rabt_lane.py", "if root_B is not None and root_B in roots_F:", "if True:", "ل3 بلا جذر"),
    ("C5", "tasnif.py", "        if q is LA:\n            break", "        if q is LA:\n            continue", "المعيَّنُ يتخطّى لا حكم"),
    ("C6", "tasnif.py", "        if x != y:\n            break", "        if x != y:\n            continue", "البادئةُ لا تقف عند الاختلاف"),
    ("C7", "tasnif.py", 'for p in self.S[x]["ab"] if x in self.S else ():', 'for p in self.S[x]["ab"][:1] if x in self.S else ():',
     "الأبُ الأوّلُ وحده"),
    ("C8", "tasnif.py", '({LA} if MARASI["hayy"] in A else {"جماد"})', '{"جماد"}', "الحيُّ بلا قسمٍ جماد"),
    ("C9", "tasnif.py", "out = [a if a == b else LA for a, b in zip(out, v)]", "out = [a for a, b in zip(out, v)]",
     "خواصُّ القراءة الأولى"),
    ("C10", "qiyas_tasnif.py", "if len(ws) >= 5:", "if len(ws) >= 1:", "عُقَدٌ دون الخمسة تُعدّ"),
    ("C11", "qiyas_tasnif.py", '"p": round((1 + k) / 1001, 5)', '"p": round(k / 1000, 5)', "p بلا تصحيح"),
]


def main():
    ok = True
    for name, fn, old, new, why in TAFRAT:
        d = tempfile.mkdtemp(prefix=f"tafra_{name}_")
        for p in glob.glob(f"{SRC}/*.py"):
            shutil.copy(p, d)
        s = open(f"{d}/{fn}", encoding="utf-8").read()
        if old not in s:
            print(name, "لم يُعثر على السطر")
            ok = False
            continue
        open(f"{d}/{fn}", "w", encoding="utf-8").write(s.replace(old, new, 1))
        r = subprocess.run([sys.executable, "-m", "unittest", "test_v16"], cwd=d, capture_output=True, text=True,
                           env={**os.environ, "AWZAN17_CODE": d})
        failed = [l.split(" ")[1] for l in r.stderr.splitlines() if l.startswith(("FAIL:", "ERROR:"))]
        killed = r.returncode != 0
        ok &= killed
        print(name, why, "← مقتولة" if killed else "← نجت!", failed[:4])
        shutil.rmtree(d)
    print("كلُّ الطفرات مقتولة" if ok else "طفرةٌ نجت")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
