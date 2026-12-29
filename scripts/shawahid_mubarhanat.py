#!/usr/bin/env python3
"""شواهدُ مبرهنات المشروع: لكلّ مبرهنةٍ عامّةٍ تطبيقٌ مغلقٌ على معطياتٍ تستوفي فروضَها، يُودَع برهانُه نصًّا، وتقبله نواةُ Lean كلَّما فُحص (scripts/fahs_shawahid.py)،
أو تُسمّى بلا شاهد. وهذه الأداةُ للإيجاد وكتابةِ الجدولين، ولا يُعتمد عليها في قبول برهان: ما تُخرجه مرشَّحٌ حتى يقبله الفاحص؛ وما تكتبه من مصادرَ يفحصه البابُ ١ من tahaqquq/test_shawahid_mubarhanat.py.

الجدولان (بترتيب jadawil/mubarhanat.tsv):
- jadawil/shawahid_burhan.tsv: الاسم، والنوع، والبرهان — المودَعُ الذي يقرؤه الفاحص.
- jadawil/shawahid_mubarhanat.tsv: الاسم، والنوع، والمصدر («يد/<دفعة>» أو «-» للبحث)، والعبارةُ على المعطيات كما يطبعها الفاحص (تُقطع بعد 400 محرف) — للقراءة.

python3 -I scripts/shawahid_mubarhanat.py --jaddid <مجلّد>             ما بعده بترتيبٍ واحد: --baqi ثمّ --yad ثمّ --bahth ثمّ --jama، على ما لا شاهدَ له مقبولًا، وعلى كلّ دفعةٍ باليد يخالف ما كُتب فيها ما نُسب إليها
python3 -I scripts/shawahid_mubarhanat.py --baqi <ملفّ>               أسماءُ ما لا شاهدَ له أو رُدّ برهانُه المودَع
python3 -I scripts/shawahid_mubarhanat.py --bahth <أسماء> <مجلّد>      يبحث عن معطياتٍ وبراهينِ فروض (ساعاتٌ على الجدول كلِّه): scripts/shawahid_mubarhanat.lean.in
python3 -I scripts/shawahid_mubarhanat.py --yad <مجلّد> [<دفعة>...]    يصوغ ما كُتب باليد: scripts/shawahid_yad/<دفعة>.lean.in بعد ras.lean.in
python3 -I scripts/shawahid_mubarhanat.py --jama [<مخرج.burhan>...]    يفحص المودَعَ وما في المخارج معًا، ويكتب الجدولين بأوّل ما قُبل لكلّ مبرهنة، ويسمّي ما رُدّ. وكلُّ ملفٍّ بصيغة المودَع مخرج: سطرٌ سقط من الجدول
                                                                     (بدمجٍ مثلًا) يعود من اللقطة المختومة shawahid_burhan_20261229.tsv، إن كان فيها، بلا مصدره؛ ثمّ --jaddid يعيد دفعتَه إن كان مكتوبًا باليد، فيعود مصدرُه إن قُبل برهانُها
والبحثُ بإشراف: يُقتل ما جاوز الذاكرةَ (`SHAHID_DHAKIRA` م.ب) أو طال على اسمٍ (`SHAHID_THAWANI`)، ويُستأنف بما بعده، ويُسجَّل اسمُه في maqtul.txt.

بعد كلّ مبرهنةٍ جديدةٍ أو عبارةٍ مغيَّرة، وكلّ ملفٍّ أو ختمٍ جديد (في البراهين ما يُحسب على جدول الملفّات وجدول المبرهنات والسجلّ المختوم): scripts/tartib_mubarhanat.py والبناء، ثمّ --jaddid؛
وما لم يجده يُكتب باليد في دفعةٍ، ثمّ --yad و--jama بمخرجها.

حدُّه: الشاهدُ يثبت أنّ الفروضَ التي في صدر العبارة تجتمع على معطًى، لا الفروضَ الداخلةَ في نتيجتها، ولا أنّ المبرهنةَ مفيدةٌ ولا أنّها مطابقةٌ للّغة؛ و«بلا شاهد» أنّه لم يُوجد، لا أنّه ممتنع.
"""
import importlib.util
import os
import re
import signal
import subprocess
import sys
import tempfile
import time

JADHR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
JADWAL = os.path.join(JADHR, "jadawil/mubarhanat.tsv")
SHUHUD = os.path.join(JADHR, "jadawil/shawahid_mubarhanat.tsv")
YAD = os.path.join(JADHR, "scripts/shawahid_yad")
UMUD = "ism\tnaw\tbi\tibara"
MUNAFFIDH = "set_option maxHeartbeats 0 in\n#eval"
BI_BURHAN = ("تطبيق", "نفي", "فارغة")
BILA = "بلا شاهد"
HADD = 400


def wahda(ism, masar):
    s = importlib.util.spec_from_file_location(ism, os.path.join(JADHR, masar))
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m


FAHIS = wahda("fahs_shawahid", "scripts/fahs_shawahid.py")
satr, fahs = FAHIS.satr, FAHIS.fahs


def nass(p):
    with open(p, encoding="utf-8") as f:
        return f.read()


def maktab():
    """رأسُ الاستيراد، وما يعرّف مبرهناتِ المشروع في tahaqquq/lif_mubarhanat.py."""
    L = wahda("lif_mubarhanat", "tahaqquq/lif_mubarhanat.py")
    return ("".join(f"import {m}\n" for m in L.wahdat()) + "import Lean\n"
            + L.LEAN.split("def adadFurud")[0].replace("BAWADI", "[" + ", ".join(f'"{d}"' for d in L.DIRS) + "]"))


def qalib(ism):
    """قالبُ البحث في Lean، وفيه حدُّ النبضات من الفاحص نفسِه."""
    return nass(os.path.join(JADHR, "scripts", ism)).replace("HADD_NABAD", re.search(r"def haddNabad : Nat := (\d+)", FAHIS.LEAN)[1])


def asma():
    return [x[2] for x in satr(JADWAL)[1:]]


def biia(**k):
    return dict(os.environ, **k)


def dhakira(pgid):
    t = 0
    for p in os.listdir("/proc"):
        if p.isdigit():
            try:
                f = nass(f"/proc/{p}/stat").rsplit(")", 1)[1].split()
                t += int(f[21]) * os.sysconf("SC_PAGE_SIZE") if int(f[2]) == pgid else 0
            except (OSError, IndexError, ValueError):
                pass
    return t >> 20


def sayr(p):
    """(ما تمّ، ما هو جارٍ) من سجلّ السَّير؛ و«*» تمامُ التشغيل."""
    tamm, jari = [], None
    for l in nass(p).split("\n") if os.path.exists(p) else []:
        if l.startswith("بدء "):
            jari = l[4:].strip()
        elif l.startswith("تمّ "):
            tamm.append(l.split()[1])
            jari = None
        elif l.strip() == "تمّ":
            jari = "*"
    return tamm, jari


def bahth(asma_, mujallad):
    """يشغّل البحثَ على الأسماء بإشراف؛ والمخارجُ m<k>.tsv.burhan في المجلّد."""
    os.makedirs(mujallad, exist_ok=True)
    mujallad = os.path.abspath(mujallad)
    haddD, haddT = int(os.environ.get("SHAHID_DHAKIRA", "5000")), float(os.environ.get("SHAHID_THAWANI", "90"))
    baqi, k = list(asma_), len([f for f in os.listdir(mujallad) if f.startswith("m") and f.endswith(".sayr")])
    with tempfile.TemporaryDirectory() as d:
        p = os.path.join(d, "Shawahid.lean")
        with open(p, "w", encoding="utf-8") as f:
            f.write(maktab() + qalib("shawahid_mubarhanat.lean.in"))
        while baqi:
            a, m = os.path.join(mujallad, f"n{k}.txt"), os.path.join(mujallad, f"m{k}.tsv")
            with open(a, "w", encoding="utf-8") as f:
                f.write("\n".join(baqi) + "\n")
            with open(os.path.join(mujallad, f"log{k}"), "w") as log:
                r = subprocess.Popen(["lake", "env", "lean", p], cwd=JADHR, env=biia(SHAHID_MATLUB=a, SHAHID_MAKHRAJ=m), stdout=log, stderr=subprocess.STDOUT, start_new_session=True)
                jari0, t0, sabab = None, time.time(), "انتهى"
                while r.poll() is None:
                    time.sleep(1)
                    _, jari = sayr(m + ".sayr")
                    if jari != jari0:
                        jari0, t0 = jari, time.time()
                    x = dhakira(r.pid)
                    if x > haddD or (jari0 and time.time() - t0 > haddT):
                        sabab = f"ذاكرة {x}" if x > haddD else f"زمن {time.time() - t0:.0f}"
                        os.killpg(r.pid, signal.SIGKILL)
                        r.wait()
                        break
            tamm, jari = sayr(m + ".sayr")
            if jari == "*":
                print(f"{k}: تمّ", flush=True)
                return
            if jari:
                with open(os.path.join(mujallad, "maqtul.txt"), "a", encoding="utf-8") as f:
                    f.write(f"{jari}\t{sabab}\n")
                tamm.append(jari)
            qabl, tamm = len(baqi), set(tamm)
            baqi = [x for x in baqi if x not in tamm]
            print(f"{k}: {sabab} عند {jari}؛ بقي {len(baqi)} من {qabl}", flush=True)
            k += 1
            if len(baqi) == qabl:
                raise RuntimeError(f"لا تقدّم: {mujallad}/log{k - 1}")


def yad(mujallad, dafaat):
    """يصوغ الدفعاتِ المكتوبةَ باليد (أو المسمّاةَ منها)؛ والمخارجُ yad_<دفعة>.burhan في المجلّد. ويعيد عددَ ما لم يتمّ."""
    os.makedirs(mujallad, exist_ok=True)
    naqis = 0
    for q in dafaat or sorted(f[:-len(".lean.in")] for f in os.listdir(YAD) if f.endswith(".lean.in") and f != "ras.lean.in"):
        t = nass(os.path.join(YAD, q + ".lean.in"))
        adad = sum(l.startswith(("shahid ", "farigha ")) for l in t.split("\n"))
        o = os.path.join(os.path.abspath(mujallad), "yad_" + q)
        if os.path.exists(o + ".burhan"):
            os.remove(o + ".burhan")
        with tempfile.TemporaryDirectory() as d:
            p = os.path.join(d, "Yad.lean")
            with open(p, "w", encoding="utf-8") as f:
                f.write(maktab() + qalib("shawahid_mubarhanat.lean.in").split(MUNAFFIDH)[0] + nass(os.path.join(YAD, "ras.lean.in")) + t)
            r = subprocess.run(["lake", "env", "lean", p], cwd=JADHR, env=biia(SHAHID_MAKHRAJ=o), capture_output=True, text=True)
        n = len(satr(o + ".burhan"))
        print(f"{q}: {n} من {adad}", flush=True)
        if n != adad:
            naqis += 1
            print("\n".join(l for l in r.stdout.split("\n") if "error" in l)[:1500], flush=True)
    return naqis


def ikhtiyar(asma_, ard, fahis):
    """لكلّ اسمٍ أوّلُ ما قبله الفاحصُ من مرشَّحيه بترتيبهم، ثمّ «مغلقة» (مبرهنةٌ زال فرضُها شاهدُ نفسها وإن بقي لها في المودَع تطبيقٌ قديم)؛ ومعه ما رُدّ من المرشَّحين بسببه."""
    kull = [(n, *m) for n in asma_ for m in ard[n] + [("مغلقة", "-", "-")]]
    mukhtar, rudd = {}, []
    for (n, naw, bi, b), (ok, t) in zip(kull, fahis([(n, naw, b) for n, naw, _, b in kull])):
        if ok:
            mukhtar.setdefault(n, (naw, bi, b, t))
        elif naw != "مغلقة":
            rudd.append((n, t))
    return mukhtar, rudd


def damm(ard, bi, rows):
    """يضمّ إلى مرشَّحي كلّ اسمٍ ما في مخرجٍ مصدرُه bi. والمكتوبُ باليد يسبق ما لا مصدرَ له، فما عاد من لقطةٍ بلا مصدرٍ يعود إليه مصدرُه إن قُبل برهانُ دفعته، ولو كان غيرَ برهان اللقطة.
    والبرهانُ المكرَّر لا يُكتب مرّتين: مصدرُه الدفعةُ إن كان مكتوبًا فيها، وإن حملته دفعتان فآخرُهما، فلا يُمرَّر مخرجُ دفعةٍ قديمٌ نُقل سطرُه إلى غيرها (يكشفه البابُ ١ من الاختبار)."""
    for x in rows:
        if len(x) == 3 and x[0] in ard and x[1] in BI_BURHAN:
            m = ard[x[0]]
            if bi == "-":
                if (x[1], x[2]) not in [(y[0], y[2]) for y in m]:
                    m.append((x[1], bi, x[2]))
            else:
                m[:] = [y for y in m if (y[0], y[2]) != (x[1], x[2])]
                m.insert(sum(y[1] != "-" for y in m), (x[1], bi, x[2]))


def jama(makharij):
    q = asma()
    ard = {n: [] for n in q}
    masdar = {x[0]: x[2] for x in satr(SHUHUD)[1:]}
    for n, naw, b in FAHIS.maudaa():
        if n in ard and naw in BI_BURHAN:
            ard[n].append((naw, masdar.get(n, "-"), b))
    for p in makharij:
        ism = os.path.basename(p)
        damm(ard, "يد/" + ism[4:].split(".")[0] if ism.startswith("yad_") else "-", satr(p))
    mukhtar, rudd = ikhtiyar(q, ard, fahs)
    rows, burhan, adad = [], [], {}
    for n in q:
        naw, bi, b, t = mukhtar.get(n, (BILA, "-", "", ""))
        rows.append("\t".join([n, naw, bi, ibara(t)]))
        if naw != BILA:
            burhan.append(f"{n}\t{naw}\t{b}")
        adad[naw] = adad.get(naw, 0) + 1
    with open(SHUHUD, "w", encoding="utf-8") as f:
        f.write("\n".join([UMUD] + rows) + "\n")
    with open(FAHIS.BURHAN, "w", encoding="utf-8") as f:
        f.write("\n".join(["\t".join(FAHIS.UMUD)] + burhan) + "\n")
    for n, t in rudd:
        print(f"رُدّ\t{n}\t{t}{'' if n in mukhtar else '	(بلا بديل)'}")
    print(adad)


def baqi():
    """أسماءُ ما لا شاهدَ له مقبولًا، بترتيب الجدول."""
    q = asma()
    ard = {n: [] for n in q}
    for n, naw, b in FAHIS.maudaa():
        if n in ard and naw in BI_BURHAN:
            ard[n].append((naw, "-", b))
    mukhtar, _ = ikhtiyar(q, ard, fahs)
    return [n for n in q if n not in mukhtar]


def dafaat_li(asma_, masdar):
    """دفعاتُ اليد التي قد يُصاغ منها شاهدٌ لأحد الأسماء: دفعةُ مصدره في الجدول، وما كُتب فيه سطرٌ لاسمٍ آخرُ مكوّناته آخرُ مكوّنات اسمه (الأسماءُ في الدفعات مختصرةٌ بفتح النطاق)."""
    akhir = {x.split(".")[-1] for x in asma_}
    out = {masdar[x][len("يد/"):] for x in asma_ if masdar.get(x, "-").startswith("يد/")}
    for f in os.listdir(YAD):
        satran = [l.split() for l in nass(os.path.join(YAD, f)).split("\n") if l.startswith(("shahid ", "farigha "))]
        if any(l[1].split(".")[-1] in akhir for l in satran):
            out.add(f[:-len(".lean.in")])
    return sorted(out)


def dafaat_mukhtalifa(masdar):
    """دفعاتُ اليد التي أواخرُ الأسماء المكتوبة فيها غيرُ أواخر أسماء ما نُسب إليها: كدفعةٍ عاد سطرٌ منها من لقطةٍ لا تحمل المصدر."""
    out = []
    for f in sorted(os.listdir(YAD)):
        q = f[:-len(".lean.in")]
        maktub = sorted(l.split()[1].split(".")[-1] for l in nass(os.path.join(YAD, f)).split("\n") if l.startswith(("shahid ", "farigha ")))
        if maktub != sorted(n.split(".")[-1] for n, m in masdar.items() if m == "يد/" + q):
            out.append(q)
    return out


def jaddid(mujallad):
    n = baqi()
    print(f"بلا شاهدٍ مقبول {len(n)}: {'، '.join(n[:30])}", flush=True)
    masdar = {x[0]: x[2] for x in satr(SHUHUD)[1:]}
    dafaat = sorted(set(dafaat_li(n, masdar)) | set(dafaat_mukhtalifa(masdar)))
    if dafaat:
        yad(mujallad, dafaat)
    makharij = [p for p in (os.path.join(mujallad, f"yad_{q}.burhan") for q in dafaat) if os.path.exists(p)]
    wujida = {x[0] for p in makharij for x in satr(p)}
    n = [x for x in n if x not in wujida]
    if n:
        d = os.path.join(mujallad, "bahth")
        bahth(n, d)
        makharij += sorted(os.path.join(d, f) for f in os.listdir(d) if f.endswith(".burhan"))
    jama(makharij)


def ibara(t):
    """العبارةُ كما تُكتب في الجدول: سطرٌ واحدٌ يُقطع بعد HADD."""
    t = " ".join(t.split())
    return t if len(t) <= HADD else t[:HADD] + "…"


def main():
    a = sys.argv[1:]
    if a[:1] == ["--baqi"] and len(a) == 2:
        n = baqi()
        with open(a[1], "w", encoding="utf-8") as f:
            f.write("\n".join(n) + "\n")
        print(len(n))
        return 0
    if a[:1] == ["--bahth"] and len(a) == 3:
        bahth([x for x in nass(a[1]).split("\n") if x], a[2])
        return 0
    if a[:1] == ["--yad"] and len(a) >= 2:
        return 1 if yad(a[1], a[2:]) else 0
    if a[:1] == ["--jaddid"] and len(a) == 2:
        jaddid(a[1])
        return 0
    if a[:1] == ["--jama"]:
        jama(a[1:])
        return 0
    print(__doc__)
    return 2


if __name__ == "__main__":
    sys.exit(main())
