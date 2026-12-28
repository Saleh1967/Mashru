"""قياسُ الجدول الجامع مع أحكام الإعلال والإدغام على جذوع القرآن (QAC 0.4 المختوم)، بقاعدة hawkama/قياس_الأوزان.md نفسِها وشطريها.

الفرقُ عن scripts/qiyas_awzan.py أنّ المولَّد بعد `Jisr.IlalIdgham.tahwil`، واللواحقَ لواحقُ الجدول الجامع كلُّها (`jami --tawlid`). والشطران مكشوفان، فالأرقامُ
على مادّةٍ مكشوفة. و`--rasm` يصلح قراءتين لرسم المرجع قبل ذلك: ألفٌ مقصورةٌ عليها ألفٌ صغيرة خليّةٌ واحدة، والمقصورةُ آخرًا بعد كسرةٍ ياء. **يشهد ولا يبني.** التشغيل: python3 -I scripts/qiyas_ilal.py <مجلّد المودَعات> أ|ب [--rasm] [--khilaf]
"""
import os, re, subprocess, sys, tempfile

JADHR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(JADHR, "scripts"))
import bina_awzan as B, qiyas_awzan as Q


def main(a):
    if len(a) < 2 or a[1] not in ("أ", "ب"):
        print(__doc__, file=sys.stderr)
        return 2
    if "--rasm" in a:
        asl = Q.khalaya
        Q.khalaya = lambda f: asl(re.sub(r"(?<=i)Y\^?$", "y", f.replace("Y`", "Y")))
    n, nat = Q.qis(a[0], a[1], [(r[1], r[8]) for r in B.sufuf()])
    K = [k for k in nat if len(Q.jidhr(k[0])) == 3]
    with tempfile.TemporaryDirectory() as d:
        p = os.path.join(d, "x")
        with open(p, "w", encoding="utf-8") as f:
            for i, (r, x, akh) in enumerate(K):
                f.write(f"{i}\t{','.join(map(str, Q.jidhr(r)))}\t{','.join(str(c * 10 + h) for c, h in list(x) + [(akh, 3)])}\n")
        r = subprocess.run([os.path.join(JADHR, ".lake/build/bin/jami"), "--tawlid", p], capture_output=True, text=True, check=True)
    baad = {K[int(l.split("\t")[0])]: l.split("\t")[1] for l in r.stdout.splitlines()}
    assert len(baad) == len(K)
    print(f"الشطر «{a[1]}»: {n} آية")
    for t in ("سالم", "مهموز", "مضعَّف", "معتلّ"):
        v = [k for k in K if nat[k][0] == t]
        q, b = [k for k in v if nat[k][1]], [k for k in v if baad[k] != "لا"]
        w = lambda s: sum(len(nat[k][2]) for k in s)
        print(f"{t}\tقبلُ {len(q)} وبعدُ {len(b)} من {len(v)} ({100 * len(b) / len(v):.2f}%)\tورودًا {w(q)} و{w(b)} من {w(v)}\tفُقد {len(set(q) - set(b))}")
    if "--khilaf" in a:
        for k in sorted(K, key=lambda k: -len(nat[k][2])):
            if baad[k] == "لا":
                print("خلاف", nat[k][0], k[0], nat[k][2][0][1], nat[k][2][0][0], len(nat[k][2]), sep="\t")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
