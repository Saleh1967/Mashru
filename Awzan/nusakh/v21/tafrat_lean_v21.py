"""طفراتُ Lean لـv21: كلُّ طفرةٍ نسخةٌ معدَّلةٌ في مجلّدٍ مستقلّ، والأصلُ لا يُمسّ. المقبولُ أن يفشل التحويل (مبرهنةٌ تنكسر).
التوقّعُ (المبرهنةُ التي يجب أن تنكسر) مكتوبٌ قبل التشغيل من نصّ المبرهنة، لا من مخرج التشغيل."""
import json
import os
import shutil
import subprocess
import sys

D = os.path.dirname(os.path.abspath(__file__))
LEAN = "/tmp/lean-4.34.1-linux/bin/lean"
LP = ("/tmp/lean-4.34.1-linux/lib/lean:/home/claude/a116b/.lake/build/lib/lean:/home/claude/awzan/lean:"
      "/home/claude/awzan21/lean:/home/claude/mashru_b/.lake/build/lib/lean:" + os.path.join(D, "lean"))

I = "AwzanIsnad.lean"
S = "AwzanSLGE.lean"
A = "AwzanAsl.lean"
M = [
    ("A1", A, "  | .damm n a b r q => L n a b r q && R a && R b", "  | .damm n a b r q => L n a b r q && R b", "asl"),
    ("A2", A, "tasawwurM n a b && ibtidaM n a b q && rabtM n b r && (maniM n a b).isNone",
     "tasawwurM n a b && ibtidaM n a b q && rabtM n b r", "qiyam_khassa"),
    ("A3", A, "tasawwurM n a b && ibtidaM n a b q && rabtM n b r && (maniM n a b).isNone",
     "tasawwurM n a b && rabtM n b r && (maniM n a b).isNone", "asl"),
    ("K1", I, "  | .isnad, b, r => !b.jumla || r", "  | .isnad, b, r => true", "darura_rabt"),
    ("K2", I, "      b.ras.qism == .fil || a.ras.marifa ||", "      true || a.ras.marifa ||", "darura_ibtida"),
    ("K3", I, "!b.jumla && a.ras.mahsus then", "!b.jumla && a.ras.hadath then", "darura_malumat"),
    ("K4", I, "if !b.ras.zaman && b.ras.makan == .mukhtass then", "if !b.ras.zaman && b.ras.makan == .mubham then", "darura_makan"),
    ("K5", I, "          | .atf .fa | .atf .thumma =>", "          | .atf .fa | .atf .thumma | .atf .wa =>", "darura_zaman"),
    ("K6", I, "if W.any (·.muayyid) && !W.any (!·.muayyid) then .mafhum", "if W.any (·.muayyid) then .mafhum", "radd_yunzil"),
    ("K7", I, "  | .majaz _ => .maluma", "  | .majaz _ => .mafhum", "majaz_la_yartaqi"),
    ("K8", I, "      | some alaqa => .majaz alaqa", "      | some alaqa => .haqiqa", "majaz_bi_sijill"),
    ("K9", I, '  if !lafzB t then .laHukm .lafz "قانون116"', '  if false then .laHukm .lafz "قانون116"', "lafz_mayyit"),
    ("K10", I, "  | .isnad, a, b => a.ras.qism == .ism && (b.ras.qism != .harf || b.shibh)",
     "  | .isnad, a, b => (b.ras.qism != .harf || b.shibh)", "darura_qism"),
    ("K11", I, "L.mergeSort fun x y => decide (daraja y ≤ daraja x)",
     "(L.mergeSort fun x y => decide (daraja y ≤ daraja x)).take 1", "mem_rank"),
    ("K12", I, "if W.any (·.muayyid) && !W.any (!·.muayyid) then .mafhum else .maluma", ".mafhum", "darura_shahid"),
    ("K13", I, "  | k + 1 => .damm .isnad zayd (kubraBi k) true false", "  | k + 1 => .damm .isnad zayd (kubraBi k) false false",
     "kubraBi_haqiqa"),
    ("K14", I, "      if q then ahdath (i + b.awraq.length) a ++ ahdath i b else ahdath i a ++ ahdath (i + a.awraq.length) b",
     "      if q then ahdath (i + b.awraq.length) a ++ ahdath i b else ahdath i a ++ ahdath (i + a.awraq.length + 1) b",
     "ahdath_range"),
    ("S1", S, "      | .waraqa _ _, b => 0 :: adwar b", "      | .waraqa _ _, b => adwar b", "adwar_kubraBi"),
    ("S2", S, "if mb.qism == .fil then [3, 2] else [0, 1]", "if mb.qism == .fil then [3, 2] else [0, 0]", "adwar_zayd"),
]


def run(name, fn, old, new):
    src = open(os.path.join(D, "lean", fn), encoding="utf-8").read()
    assert src.count(old) == 1, (name, "الطفرةُ لا تقع مرّةً واحدة")
    d = f"/tmp/mut21/{name}"
    shutil.rmtree(d, ignore_errors=True)
    os.makedirs(d)
    p = os.path.join(d, fn)
    open(p, "w", encoding="utf-8").write(src.replace(old, new))
    env = dict(os.environ, LEAN_PATH=LP + (":" + d if fn == S else ""))
    # طفرةُ AwzanSLGE تستورد AwzanIsnad الأصل (olean في lean/)؛ وطفرةُ AwzanIsnad تُحوَّل وحدها
    r = subprocess.run([LEAN, p], capture_output=True, text=True, env=env, cwd=d, timeout=900)
    return r.returncode, r.stdout + r.stderr, src.replace(old, new)


def munkasir(log, src):
    """أسماءُ المبرهنات المنكسرة: لكلّ خطأٍ أقربُ «theorem» قبل سطره في الملفّ المطفَّر."""
    import re
    L = src.split("\n")
    names = set()
    for m in re.finditer(r":(\d+):\d+: error", log):
        n = int(m.group(1))
        for i in range(n - 1, -1, -1):
            t = re.match(r"\s*(?:private )?theorem (\S+)", L[i]) if i < len(L) else None
            if t:
                names.add(t.group(1))
                break
    return sorted(names)


def main():
    out = {}
    for name, fn, old, new, want in M:
        rc, log, msrc = run(name, fn, old, new)
        br = munkasir(log, msrc)
        hit = want in br
        out[name] = {"rc": rc, "marfud": rc != 0, "mutawaqqa": want, "munkasira": br, "isaba": hit}
        print(name, "مرفوضة" if rc != 0 else "عاشت", "| انكسرت:", br, "| المتوقَّعة بينها:", hit)
    json.dump(out, open(os.path.join(D, "tafrat_lean_v21.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print("مرفوضة:", sum(v["marfud"] for v in out.values()), "/", len(out), "| أصابت المتوقَّعة:", sum(v["isaba"] for v in out.values()))


if __name__ == "__main__":
    main()
