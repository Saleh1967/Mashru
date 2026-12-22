"""طفراتُ بايثون لـv20: كلُّ طفرةٍ تُطبَّق على نسخةٍ في مجلّدٍ مؤقّت، ويجب أن يرفضها اختبارٌ باسمه."""
from __future__ import annotations

import os
import shutil
import subprocess
import sys
import tempfile

SRC = "/home/claude/awzan21"
FILES = ["tarkib.py", "qiyas_v20.py", "qanun_mirror.py", "test_v20.py"]

TAFRAT = [
    ("M1", "tarkib.py", '"nasbRaf": (N, R, "ism")', '"nasbRaf": (R, N, "ism")', "إنّ ترفع وتنصب"),
    ("M2", "tarkib.py", '"jarrOrNasbFil": ["shibh", "filiyya"]', '"jarrOrNasbFil": ["shibh"]', "لامُ التعليل بلا فعل"),
    ("M3", "tarkib.py", '        return (R, R)\n', '        return (R, N)\n', "الابتداءُ ينصب الخبر"),
    ("M4", "tarkib.py", ' + [("jumla", "rafTawil", t) for t in mud]', ' + []', "كادُ بلا خبر"),
    ("M5", "qiyas_v20.py", '        if role == "حرف عطف":\n            return "tabi", j', '        if role == "حرف عطف":\n            continue',
     "العطفُ شفّاف"),
    ("M6", "qiyas_v20.py", '    if any(t in tok for t in TANWIN) and atoms and atoms[-1] == "نْ":\n        return len(atoms) - 2',
     '    if False:\n        return len(atoms) - 2', "التنوينُ لا يُتخطّى"),
    ("M7", "qiyas_v20.py", 'MARKER = {"الضمة": 1,', 'MARKER = {"الضمة": 0,', "الضمّةُ فتحة"),
    ("M8", "qiyas_v20.py", '            elif j + 1 < len(T_) and rasm(T_[j] + T_[j + 1]) == rasm(ws[k]):',
     '            elif False:', "لا دمجَ لـ«يا»"),
    ("M9", "tarkib.py", '    return count(g) if g in ATHAR else 1', '    return count(g) if g in ATHAR else 2', "وزنُ المعنويّ اثنان"),
    ("M10", "qiyas_v20.py", '(t1 and c["Invariable_Declinable"] == "اسم شرط")', 'False', "ت1 معطَّل"),
    ("M11", "qiyas_v20.py", 'SHAFFAF = {"", "حرف غير عامل",', 'SHAFFAF = {"", "حرف جزم", "حرف غير عامل",', "الجازمُ شفّاف"),
]


def run(name, f, old, new):
    d = tempfile.mkdtemp(prefix=f"tafra_{name}_")
    for x in FILES:
        shutil.copy(os.path.join(SRC, x), d)
    p = os.path.join(d, f)
    s = open(p, encoding="utf-8").read()
    assert s.count(old) == 1, (name, s.count(old))
    open(p, "w", encoding="utf-8").write(s.replace(old, new))
    env = dict(os.environ, AWZAN21=d, PYTHONDONTWRITEBYTECODE="1")
    r = subprocess.run([sys.executable, "-B", os.path.join(d, "test_v20.py")], cwd="/tmp", env=env,
                       capture_output=True, text=True, timeout=1800)
    shutil.rmtree(d)
    failed = [l.split()[1] for l in r.stderr.splitlines() if l.startswith(("FAIL:", "ERROR:"))]
    return r.returncode != 0, failed


def main():
    ok = True
    for name, f, old, new, why in TAFRAT:
        killed, by = run(name, f, old, new)
        ok &= killed
        print(f"{name} ({why}): {'مقتولة' if killed else 'حيّة!'} ← {', '.join(sorted(set(by)))}")
    print("كلُّ الطفرات مقتولة" if ok else "طفرةٌ حيّة")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
