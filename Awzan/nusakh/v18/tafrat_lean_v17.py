"""طفراتُ Lean لـ v17: كلُّ طفرةٍ تغيّر نسخةً من الملفّ، ويجب أن يرفضها Lean."""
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
    ("F1", "AwzanFasl.lean", "  if 2 ≤ kam w (akhar v) then (if kam w v = 0", "  if 1 ≤ kam w (akhar v) then (if kam w v = 0", "القلبُ بشاهدٍ واحد"),
    ("F2", "AwzanFasl.lean", "  if 2 ≤ kam w (akhar v) then (if kam w v = 0 then .maqlub (akhar v) else .taarud) else .mawruth",
     "  if 2 ≤ kam w (akhar v) then .maqlub (akhar v) else .mawruth", "لا تعارضَ مع شاهد الموروث"),
    ("F3", "AwzanFasl.lean", "  | .wn, w => { w with wn := none }", "  | .wn, w => w", "السحبُ لا يمحو"),
    ("F4", "AwzanFasl.lean", "  | some c => if r a = m c then some c else none", "  | some c => some c", "التوفيقُ لا يفحص الأب"),
    ("F5", "AwzanFasl.lean", "N - H = (N - C) + (C - D) + (D - H) := by omega", "N - H = (N - C) + (C - D) - (D - H) := by omega",
     "تفكيكٌ خاطئ"),
    ("F6", "AwzanFaslJadwal.lean", "  (.dhat, ⟨D, N, N⟩, .mawruth, false)", "  (.dhat, ⟨D, N, N⟩, .taarud, false)", "حكمٌ مبدَّل في الجدول"),
    ("F7", "AwzanFaslJadwal.lean", ".length = 44 := by decide", ".length = 43 := by decide", "عددُ المقلوب"),
    ("F8", "AwzanFaslJadwal.lean", ".length = 5 := by decide", ".length = 4 := by decide", "عددُ الثابت"),
]


def main():
    ok = True
    for name, fn, old, new, why in TAFRAT:
        d = tempfile.mkdtemp(prefix=f"ltafra_{name}_")
        s = open(f"{LEAN}/{fn}", encoding="utf-8").read()
        if old not in s:
            print(name, "لم يُعثر على النصّ"); ok = False; continue
        open(f"{d}/{fn}", "w", encoding="utf-8").write(s.replace(old, new, 1))
        r = subprocess.run([BIN, fn], cwd=d, capture_output=True, text=True, env={**os.environ, "LEAN_PATH": f"{LIB}:{LEAN}"})
        errs = [l for l in r.stdout.splitlines() if ": error" in l]
        rej = r.returncode != 0 and bool(errs)
        ok &= rej
        print(name, why, "← مرفوضة" if rej else "← قُبلت!", errs[0][:100] if errs else "")
        shutil.rmtree(d)
    print("كلُّ الطفرات مرفوضة" if ok else "طفرةٌ قُبلت")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
