"""طفراتٌ يجب أن يرفضها Lean: كلُّ طفرةٍ نسخةٌ من الملفّ بتغييرٍ واحد."""
import subprocess, sys
src = open("/home/claude/awzan/lean/AwzanMaqati2c.lean").read()
M = {
 "T3 زوجُ التقاءٍ مستبدَل (2,7)→(2,8)": ("[(1, 23), (2, 7),", "[(1, 23), (2, 8),"),
 "T4 عددُ cvc المرخَّص 2295": ("cvcLic.length = 2296", "cvcLic.length = 2295"),
 "T5 أصنافُ الإقفال 21": ("codaReps.length = 20 ∧", "codaReps.length = 21 ∧"),
 "T6 الإدغامُ: أيُّ حاملٍ غير الإقفال": ("domQ c (codaV b) == (b / 4 == c)", "domQ c (codaV b) == (b / 4 != c)"),
 "T7 الوراثةُ تحفظ النهايةَ نفسها": ("actQ (u ++ w) = mkQ c (qrun t w) := by", "actQ (u ++ w) = mkQ c t := by"),
}
for name, (a, b) in M.items():
    assert src.count(a) == 1, name
    open("/home/claude/awzan/lean/Mut.lean", "w").write(src.replace(a, b))
    r = subprocess.run(["/tmp/lean-4.34.1-linux/bin/lean", "Mut.lean"], cwd="/home/claude/awzan/lean",
                       env={"LEAN_PATH": "/tmp/lean-4.34.1-linux/lib/lean:.", "PATH": "/usr/bin:/bin"},
                       capture_output=True, text=True, timeout=600)
    errs = [l for l in r.stdout.splitlines() if ": error" in l]
    print(("قُتلت" if errs else "عاشت!"), name, "|", errs[0][:110] if errs else "")
