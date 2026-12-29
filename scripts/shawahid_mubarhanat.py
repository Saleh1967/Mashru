#!/usr/bin/env python3
"""شواهدُ مبرهنات المشروع: لكلّ مبرهنةٍ عامّةٍ تطبيقٌ مغلقٌ تقبله نواةُ Lean، أو «بلا شاهد» باسمها.

python3 -I scripts/shawahid_mubarhanat.py --bahth <أسماء> <مخرج>    يبحث (Lean: scripts/shawahid_mubarhanat.lean.in) عن شاهدٍ لكلّ اسمٍ في الملفّ
python3 -I scripts/shawahid_mubarhanat.py --jama <مخرج>...          يجمع المخارجَ في jadawil/shawahid_mubarhanat.tsv بترتيب jadawil/mubarhanat.tsv
python3 -I scripts/shawahid_mubarhanat.py --baqi <مخرج>             أسماءُ ما لا شاهدَ له بعد
وعددُ دورات البحث في `SHAHID_DAWRAT` (ثلاثٌ افتراضًا؛ وبصفرٍ يُنشر من براهين ما له شاهدٌ في القائمة وحده).
الشاهدُ واحدٌ من ثلاثة: «مغلقة» (العبارةُ بلا متغيّر، فبرهانُها شاهدُها)، و«تطبيق» (معطياتٌ مغلقةٌ عُيّنت بالبحث، وكلُّ فرضٍ مدفوع)، و«في برهان» (تطبيقٌ مغلقٌ لها
داخلَ برهان المبرهنة المسمّاة). وكلُّها تمرّ بـ`addDecl`، فتقبلها النواة، ثمّ لا تُودَع في البيئة.
حدُّه: الشاهدُ يثبت أنّ الفروضَ تجتمع على معطًى، لا أنّ المبرهنةَ مفيدةٌ ولا أنّها مطابقةٌ للّغة؛ و«بلا شاهد» أنّ البحثَ بميزانه لم يجد، لا أنّه ممتنع. والبحثُ كاملًا
ساعاتٌ، فلا يعيده CI، ويعيد عيّنةً منه (tahaqquq/test_tartib_mubarhanat.py).
"""
import importlib.util
import os
import subprocess
import sys
import tempfile

JADHR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
JADWAL = os.path.join(JADHR, "jadawil/mubarhanat.tsv")
SHUHUD = os.path.join(JADHR, "jadawil/shawahid_mubarhanat.tsv")
UMUD = "ism\tnaw\tbi\tibara"
HADD = 400


def lif():
    s = importlib.util.spec_from_file_location("lif_mubarhanat", os.path.join(JADHR, "tahaqquq/lif_mubarhanat.py"))
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m


def bahth(asma, out, timeout=None):
    L = lif()
    defs = L.LEAN.split("def adadFurud")[0].replace("BAWADI", "[" + ", ".join(f'"{d}"' for d in L.DIRS) + "]")
    src = "".join(f"import {m}\n" for m in L.wahdat()) + "import Lean\n" + defs
    src += open(os.path.join(JADHR, "scripts/shawahid_mubarhanat.lean.in"), encoding="utf-8").read()
    with tempfile.TemporaryDirectory() as d:
        p = os.path.join(d, "Shawahid.lean")
        with open(p, "w", encoding="utf-8") as f:
            f.write(src)
        env = dict(os.environ, SHAHID_MATLUB=os.path.abspath(asma), SHAHID_MAKHRAJ=os.path.abspath(out))
        # التمامُ سطرُ «تمّ» الأخيرُ في السَّير لا رمزُ الخروج: محاولاتُ الدفع الخائبةُ تُسجَّل أخطاءً في مخرج Lean فتخرج بـ1 والبحثُ تامّ.
        sayr = os.path.abspath(out) + ".sayr"
        for q in (out, sayr):
            if os.path.exists(q):
                os.remove(q)
        r = subprocess.run(["lake", "env", "lean", p], cwd=JADHR, env=env, capture_output=True, text=True, timeout=timeout)
    if not (os.path.exists(sayr) and open(sayr, encoding="utf-8").read().splitlines()[-1:] == ["تمّ"]):
        raise RuntimeError((r.stdout + r.stderr)[-1500:])


def qira(p):
    return {x[0]: x for x in (l.split("\t") for l in open(p, encoding="utf-8").read().split("\n")) if len(x) == 4 and x[0] != "ism"}


def asma():
    return [l.split("\t")[2] for l in open(JADWAL, encoding="utf-8").read().split("\n")[1:] if l]


def main():
    a = sys.argv[1:]
    if len(a) == 3 and a[0] == "--bahth":
        bahth(a[1], a[2])
        return 0
    if len(a) == 2 and a[0] == "--baqi":
        s = qira(SHUHUD) if os.path.exists(SHUHUD) else {}
        n = [x for x in asma() if s.get(x, ["", "بلا شاهد"])[1] == "بلا شاهد"]
        open(a[1], "w", encoding="utf-8").write("\n".join(n) + "\n")
        print(len(n))
        return 0
    if len(a) >= 2 and a[0] == "--jama":
        s = qira(SHUHUD) if os.path.exists(SHUHUD) else {}
        for p in a[1:]:
            for n, x in qira(p).items():
                if x[1] != "بلا شاهد" or n not in s:
                    t = " ".join(x[3].split())
                    s[n] = [n, x[1], x[2], t if len(t) <= HADD else t[:HADD] + "…"]
        q = asma()
        rows = [s.get(n, [n, "بلا شاهد", "-", ""]) for n in q]
        open(SHUHUD, "w", encoding="utf-8").write(UMUD + "\n" + "".join("\t".join(r) + "\n" for r in rows))
        print({k: sum(1 for r in rows if r[1] == k) for k in sorted({r[1] for r in rows})})
        return 0
    print(__doc__)
    return 2


if __name__ == "__main__":
    sys.exit(main())
