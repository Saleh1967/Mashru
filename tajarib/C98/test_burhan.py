# -*- coding: utf-8 -*-
"""طفراتٌ على Lean: كلُّ تغييرٍ في وزنٍ أو عتبةٍ أو تعريفٍ يجب أن يُسقط البناء."""
import subprocess, os, tempfile
L = os.environ.get("LEAN", "/home/claude/lean/lean-4.34.1-linux/bin/lean"); src = open("Nizam/ShabakaShaffafa.lean", encoding="utf8").read()
MU = {"L1 وزنُ الكبت −n ← −1 في «معلَّق»": ("(majmuF n (naqis ρ T E) : Int) - n * (majmuF n (mutaarid ρ T E) : Int) - n * (majmuF n (mamnu ρ T E) : Int))\ndef", "(majmuF n (naqis ρ T E) : Int) - 1 * (majmuF n (mutaarid ρ T E) : Int) - 1 * (majmuF n (mamnu ρ T E) : Int))\ndef"),
      "L2 عتبةُ «ناقص» 1 ← 0": ("decide (1 ≤ 1 - bit (thabit", "decide (0 ≤ 1 - bit (thabit"),
      "L3 المانعُ المنفيّ لا يدعم": ("  | false, .nafa => true\n  | _, _ => false\n\n/-- القراءةُ تقدح", "  | false, .lamYabutt => true\n  | _, _ => false\n\n/-- القراءةُ تقدح"),
      "L4 «متعارض» يكفيه واحد": ("decide (2 ≤ bit", "decide (1 ≤ bit"),
      "L5 «لم تُقرأ» تُعدّ إثباتًا": ("  | true, .athbat => true\n  | false, .nafa => true", "  | true, .athbat => true\n  | true, .lamTuqra => true\n  | false, .nafa => true")}
for k, (a, b) in MU.items():
    assert src.count(a) == 1, (k, src.count(a)); d = tempfile.mkdtemp(); p = d + "/M.lean"; open(p, "w", encoding="utf8").write(src.replace(a, b))
    r = subprocess.run([L, "-DwarningAsError=true", p], env={**os.environ, "LEAN_PATH": "build"}, capture_output=True, text=True); n = r.stdout.count("error"); print("مقتولة" if r.returncode else "نجت!", k, "| أخطاء", n)
src2 = open("Nizam/HirasaMajmuat.lean", encoding="utf8").read()
M2 = {"L6 الحراسةُ تنطق بأوّل تركيبٍ بلا اتّفاق": ("if vs.all (fun w => decide (w = v)) then some v else none", "if vs.all (fun w => decide (w = v)) then some v else some v"),
      "L7 تُهمَل قيمُ المجموعة بعد الأولى": ("(S e).map fun q => khatwa s q x", "((S e).take 1).map fun q => khatwa s q x"),
      "L8 الناقصُ يُؤخذ من القادح وحده": ("fun i => st i = (false, false) else [])", "fun i => (st i).2 = false else [])")}
for k, (a, b) in M2.items():
    assert src2.count(a) >= 1, (k, src2.count(a)); d = tempfile.mkdtemp(); p = d + "/M.lean"; open(p, "w", encoding="utf8").write(src2.replace(a, b))
    r = subprocess.run([L, "-DwarningAsError=true", p], env={**os.environ, "LEAN_PATH": "build"}, capture_output=True, text=True); n = r.stdout.count("error"); print("مقتولة" if r.returncode else "نجت!", k, "| أخطاء", n)
