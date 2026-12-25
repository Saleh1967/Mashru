"""طفراتُ بايثون لـ v17: كلُّ طفرةٍ تغيّر سطرًا في نسخةٍ من الشيفرة، ويجب أن يفشل اختبارٌ من `test_v17`."""
from __future__ import annotations

import glob
import os
import shutil
import subprocess
import sys
import tempfile

SRC = "/home/claude/awzan18"
TAFRAT = [
    ("K1", "fasl_mashhud.py", "    if kam(w, akhar(v)) >= 2:\n        return (\"maqlub\", akhar(v)) if kam(w, v) == 0 else (\"taarud\", None)\n    return (\"mawruth\", v)\n\n\ndef qaida_sarima",
     "    if kam(w, akhar(v)) >= 1:\n        return (\"maqlub\", akhar(v)) if kam(w, v) == 0 else (\"taarud\", None)\n    return (\"mawruth\", v)\n\n\ndef qaida_sarima",
     "القلبُ بشاهدٍ واحد"),
    ("K2", "fasl_mashhud.py", "        return (\"maqlub\", akhar(v)) if kam(w, v) == 0 else (\"taarud\", None)",
     "        return (\"maqlub\", akhar(v))", "لا تعارضَ مع شاهد الموروث"),
    ("K3", "fasl_mashhud.py", "    return all(qaida(v, sahb(i, w))", "    return any(qaida(v, sahb(i, w))", "الثباتُ بسحبٍ واحد"),
    ("K4", "fasl_mashhud.py", "\"noun.food\", \"noun.location\"}", "\"noun.food\", \"noun.location\", \"noun.group\"}", "الجماعةُ ذات"),
    ("K5", "fasl_mashhud.py", "            if any(s[0] == \"F\" and s[1] // 4 in rc for s in p):", "            if False:", "المحاذاةُ الزائفة قالب"),
    ("K6", "fasl_mashhud.py", "            if RB.in_product(s, F):", "            if True:", "الوزنُ بلا إكمال"),
    ("K7", "fasl_mashhud.py", "                if is_subseq(r, v):", "                if True:", "الصيغةُ بلا جذر"),
    ("K8", "fasl_mashhud.py", "for i in range(k, min(K, n) + 1)", "for i in range(k + 1, min(K, n) + 1)", "الفوق‌هندسيّ بلا k"),
    ("K9", "sullam_maratib.py", "sum(c.most_common(1)[0][1] for c in by.values())", "sum(min(c.values()) for c in by.values())", "النقاءُ بالأقلّ"),
    ("K10", "sullam_maratib.py", "else max(D[i + 1][j], D[i][j + 1], key=len)", "else []", "الاتّفاقُ بالمواضع"),
    ("K11", "sullam_maratib.py", "                if s[i] is not LA and (s[i - 1] is LA or m.get(s[i]) != s[i - 1]):", "                if False:",
     "التوفيقُ لا يسحب"),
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
        open(f"{d}/{fn}", "w", encoding="utf-8").write(s.replace(old, new, 1))
        r = subprocess.run([sys.executable, "-m", "unittest", "test_v17"], cwd=d, capture_output=True, text=True,
                           env={**os.environ, "AWZAN18_CODE": d})
        failed = [l.split(" ")[1] for l in r.stderr.splitlines() if l.startswith(("FAIL:", "ERROR:"))]
        killed = r.returncode != 0
        ok &= killed
        print(name, why, "← مقتولة" if killed else "← نجت!", failed[:4])
        shutil.rmtree(d)
    print("كلُّ الطفرات مقتولة" if ok else "طفرةٌ نجت")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
