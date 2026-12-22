"""طفراتُ Lean لـ v16: كلُّ طفرةٍ تغيّر نسخةً من الملفّ، ويجب أن يرفضها Lean."""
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
    ("L1", "AwzanTasnif.lean", "s.takeWhile (fun q => q != .laHukm)", "s.filter (fun q => q != .laHukm)", "المعيَّنُ بتصفيةٍ لا بادئة"),
    ("L2", "AwzanTasnif.lean", "if a = b then a :: lcp as bs else []", "if a = b then a :: lcp as bs else lcp as bs",
     "البادئةُ تتخطّى الاختلاف"),
    ("L3", "AwzanTasnif.lean", "some ((muayyan s).take (k + 1))", "some ((muayyan s).take k)", "الصنفُ بطولٍ ناقص"),
    ("L4", "AwzanTasnif.lean", "  | a, _ => a\n", "  | _, f => f\n", "الفصلُ ينقض الجنس"),
    ("L5", "AwzanTasnif.lean", "  | .jamad => { taghadhdhi := .la, numuw := .la, intiqal := .la }",
     "  | .jamad => { taghadhdhi := .la, numuw := .la, intiqal := .naam }", "فصلُ الجماد في الشجرة يخالف صفَّ المالك"),
    ("L6", "AwzanTasnif.lean", "if a = b then a else .laHukm", "if a = b then a else a", "خواصُّ القراءة الأولى"),
    ("L7", "AwzanTasnifJadwal.lean", "  (2, 0, [1]),\n", "  (2, 0, [1]),\n  (2, 0, [1]),\n", "صنفٌ مكرَّر"),
    ("L8", "AwzanTasnifJadwal.lean", ", [1, 5])", ", [1, 6])", "قسمٌ سادسٌ للذات"),
    ("L9", "AwzanTasnifJadwal.lean", "umq s_tayy_2 L_tayy_2 = 2", "umq s_tayy_2 L_tayy_2 = 3", "عمقُ شاهدٍ خاطئ"),
]


def main():
    ok = True
    for name, fn, old, new, why in TAFRAT:
        d = tempfile.mkdtemp(prefix=f"ltafra_{name}_")
        s = open(f"{LEAN}/{fn}", encoding="utf-8").read()
        if old not in s:
            print(name, "لم يُعثر على النصّ")
            ok = False
            continue
        open(f"{d}/{fn}", "w", encoding="utf-8").write(s.replace(old, new, 1))
        env = {**os.environ, "LEAN_PATH": f"{LIB}:{LEAN}"}
        r = subprocess.run([BIN, fn], cwd=d, capture_output=True, text=True, env=env)
        errs = [l for l in r.stdout.splitlines() if ": error" in l]
        rejected = r.returncode != 0 and errs
        ok &= bool(rejected)
        print(name, why, "← مرفوضة" if rejected else "← قُبلت!", errs[0][:110] if errs else "")
        shutil.rmtree(d)
    print("كلُّ الطفرات مرفوضة" if ok else "طفرةٌ قُبلت")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
