"""طفراتُ Lean لـv20: كلُّ طفرةٍ تُبنى في نسخةٍ مؤقّتة، ويجب أن يقع خطأٌ داخل المبرهنة المسمّاة."""
from __future__ import annotations

import os
import re
import shutil
import subprocess
import sys
import tempfile

SRC = "/home/claude/awzan21/lean/AwzanTarkib.lean"
LEAN = "/tmp/lean-4.34.1-linux/bin/lean"
LP = "/tmp/lean-4.34.1-linux/lib/lean:/home/claude/a116b/.lake/build/lib/lean:/home/claude/awzan/lean"

K = [
    ("K1", "  | .ibtida => some (.raf, .raf)", "  | .ibtida => some (.raf, .nasb)", "surat_ismiyya"),
    ("K2", "  | .jarrOrNasbFil => [.shibh, .filiyya]", "  | .jarrOrNasbFil => [.shibh]", "taqsim_mia"),
    ("K3", "  | .lafzi .nasbRaf => [(.harf, Option.none)]", "  | .lafzi .nasbRaf => [(.harf, some .raf)]", "sadr_jaiz"),
    ("K4", "(g != .lafzi .rafTawil || j.isMudari)", "(g != .lafzi .rafTawil || true)", "mem_anmat"),
    ("K5", "def wazn : Amil → Nat\n  | .lafzi a => count a\n  | _ => 1", "def wazn : Amil → Nat\n  | .lafzi a => count a\n  | _ => 2",
     "wazn_qiyam"),
    ("K6", "  | some a => w.dropLast ++ [4 * (a / 4) + v]", "  | some a => w.dropLast ++ [4 * (a % 4) + v]", "enc_applyMark"),
    ("K7", "theorem khatwa_haraka : ∀ q : Fin 97, ∀ c : Fin 29, ∀ v : Fin 3,",
     "theorem khatwa_haraka : ∀ q : Fin 97, ∀ c : Fin 29, ∀ v : Fin 4,", "khatwa_haraka"),
    ("K8", "theorem iltiqa_sakinayn : ∀ q : Fin 97, sakinS q.val = true → q.val ≠ 4 → ∀ c : Fin 29,",
     "theorem iltiqa_sakinayn : ∀ q : Fin 97, sakinS q.val = true → ∀ c : Fin 29,", "iltiqa_sakinayn"),
    ("K9", '  else if !qanunB ls then .laHukm (.rafd "قانون116")\n  else if !qismB j ls then .laHukm (.rafd "قسم")',
     '  else if !qismB j ls then .laHukm (.rafd "قسم")\n  else if !qanunB ls then .laHukm (.rafd "قانون116")',
     "hukm_qanun_awwalan"),
    ("K10", 'hukm (.ismMufrad (.lafzi .nasbRaf)) (mithal .fatha .damma) = .muayyan',
     'hukm (.ismMufrad (.lafzi .nasbRaf)) (mithal .fatha .fatha) = .muayyan', "shahid_inna"),
    ("K11", "  | .tajarrud => some .raf\n", "  | .tajarrud => some .nasb\n", "surat_mizaj"),
    ("K13", "((if l.munawwan then l.khanat.dropLast else l.khanat).getLast?).map (· % 4)",
     "(l.khanat.getLast?).map (· % 4)", "shahid_inna"),
    ("K14", "      | some e => (A116.Amil.harakaOf e).map A116.Haraka.index == halAlama l",
     "      | some e => true", "shahid_inna"),
    ("K12", "def ismiB (g : Amil) : Bool := (ismiyyaAlamat g).isSome && g != .lafzi .rafTawil",
     "def ismiB (g : Amil) : Bool := (ismiyyaAlamat g).isSome", "asas_length"),
]

DECL = re.compile(r"^(theorem|def|abbrev|inductive|structure|open|end|/-!|/--|@\[)")


def mada(txt, name):
    L = txt.split("\n")
    a = next(i for i, l in enumerate(L) if re.match(rf"^(open .* in\s*)?theorem {name}\b", l)) + 1
    b = next((i for i in range(a, len(L)) if DECL.match(L[i])), len(L))
    return a, b


def run(k, old, new, name):
    s = open(SRC, encoding="utf-8").read()
    assert s.count(old) == 1, (k, s.count(old))
    t = s.replace(old, new)
    d = tempfile.mkdtemp(prefix=f"kmut_{k}_")
    p = os.path.join(d, "AwzanTarkib.lean")
    open(p, "w", encoding="utf-8").write(t)
    r = subprocess.run([LEAN, p], cwd=d, env=dict(os.environ, LEAN_PATH=LP), capture_output=True, text=True,
                       timeout=1800)
    shutil.rmtree(d)
    lines = [int(m) for m in re.findall(r"AwzanTarkib\.lean:(\d+):\d+: error", r.stdout + r.stderr)]
    a, b = mada(t, name)
    return r.returncode != 0 and any(a <= x <= b for x in lines), lines[:4], (a, b)


def main():
    ok = True
    for k, old, new, name in K:
        killed, lines, rng = run(k, old, new, name)
        ok &= killed
        print(f"{k} → {name}: {'مرفوضة في مبرهنتها' if killed else 'لم تُرفض فيها!'} (أخطاء في {lines}، المبرهنة {rng})")
    print("كلُّ طفرات Lean مرفوضة في مبرهناتها" if ok else "طفرةٌ لم تُرفض")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
