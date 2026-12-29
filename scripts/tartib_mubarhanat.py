#!/usr/bin/env python3
"""ترتيبُ مبرهنات المشروع واحدةً واحدة (Nizam/TartibMubarhanat.lean).

python3 -I scripts/tartib_mubarhanat.py           يقرأ بيئةَ Lean المبنيّة (tahaqquq/lif_mubarhanat.py) ويكتب الجدولين
python3 -I scripts/tartib_mubarhanat.py --check   يقابلهما بالبيئة ولا يكتب
- jadawil/mubarhanat.tsv: raqm، rutba، ism، wahda، furud (عددُ فروض العبارة)، muqaddimat (أرقامُ المبرهنات التي يستعملها البرهان).
- Nizam/MubarhanatJadwal.lean: الأرقامُ وحدها طبقاتٍ، وبصمةُ الأوّل.
الترتيبُ: الرتبةُ (درجةُ الاشتقاق)، ثمّ الوحدة، ثمّ الاسم. ولأنّ المولَّد وحدةٌ في المشروع، يُعاد البناءُ بعد الكتابة ثمّ يُشغَّل `--check`.
"""
import hashlib
import importlib.util
import os
import sys

JADHR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TSV = os.path.join(JADHR, "jadawil/mubarhanat.tsv")
LEAN = os.path.join(JADHR, "Nizam/MubarhanatJadwal.lean")
UMUD = "raqm\trutba\tism\twahda\tfurud\tmuqaddimat"


def lif():
    s = importlib.util.spec_from_file_location("lif_mubarhanat", os.path.join(JADHR, "tahaqquq/lif_mubarhanat.py"))
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m


def rutab(j):
    """رتبةُ كلّ مبرهنة: 0 بلا مقدّمة، وإلّا واحدٌ فوق أعلى مقدّماتها."""
    r = {}
    for n0 in j:
        saff = [n0]
        while saff:
            n = saff[-1]
            if n in r:
                saff.pop()
                continue
            baqi = [m for m in j[n][2] if m in j and m != n and m not in r]
            if baqi:
                saff += baqi
                if len(saff) > 10 * len(j):
                    raise SystemExit("دورٌ في المقدّمات عند " + n)
            else:
                r[n] = max((r[m] + 1 for m in j[n][2] if m in j and m != n), default=0)
                saff.pop()
    return r


def rattib(j):
    r = rutab(j)
    q = sorted(j, key=lambda n: (r[n], j[n][0], n))
    raqm = {n: i for i, n in enumerate(q)}
    return [(i, r[n], n, j[n][0], j[n][1], sorted(raqm[m] for m in j[n][2] if m in raqm and m != n)) for i, n in enumerate(q)]


def tsv(s):
    return UMUD + "\n" + "".join("\t".join([str(i), str(r), n, w, str(f), ",".join(map(str, m)) or "-"]) + "\n" for i, r, n, w, f, m in s)


def lean(s, t):
    b = hashlib.sha256(t.encode()).hexdigest()
    o = ["/-", "  Nizam/MubarhanatJadwal.lean — مولَّدٌ بـ `python3 -I scripts/tartib_mubarhanat.py` من بيئة Lean؛ لا يُحرَّر يدويًّا.",
         "  أسماءُ المبرهنات بأرقامها في jadawil/mubarhanat.tsv.", "-/", "", "namespace Nizam.TartibMubarhanat", "",
         "/-- بصمةُ jadawil/mubarhanat.tsv. -/", f'def basma : String := "{b}"', ""]
    tab, asma = [], []
    for x in s:
        while len(tab) <= x[1]:
            tab.append([])
        tab[x[1]].append(x[5])
    for k, T in enumerate(tab):
        q = []
        for c in range(0, len(T), 400):
            a = f"t{k}_{c // 400}"
            q.append(a)
            o.append(f"def {a} : List (List Nat) := [" + ", ".join("[" + ", ".join(map(str, m)) + "]" for m in T[c:c + 400]) + "]")
        asma.append(" ++ ".join(q))
    o += ["", "/-- مقدّماتُ المبرهنات بترتيبها، طبقةً طبقة. -/", "def jadwal : List (List (List Nat)) := [" + ", ".join(asma) + "]", "", "end Nizam.TartibMubarhanat", ""]
    return "\n".join(o)


def main():
    L = lif()
    s = rattib(L.istikhraj(L.wahdat()))
    t = tsv(s)
    m = {TSV: t, LEAN: lean(s, t)}
    if "--check" in sys.argv:
        ok = True
        for p, x in m.items():
            q = open(p, encoding="utf-8").read() if os.path.exists(p) else ""
            if q != x:
                ok = False
                a, b = {tuple(l.split("\t")[2:5]) for l in q.split("\n") if l.count("\t") == 5}, {tuple(l.split("\t")[2:5]) for l in x.split("\n") if l.count("\t") == 5}
                print("FAIL", os.path.relpath(p, JADHR), "زاد:", [y[0] for y in sorted(b - a)][:8], "نقص:", [y[0] for y in sorted(a - b)][:8])
        print("مطابق" if ok else "غيرُ مطابق", len(s), "مبرهنة،", 1 + max(x[1] for x in s), "طبقة")
        return 0 if ok else 1
    for p, x in m.items():
        with open(p, "w", encoding="utf-8") as f:
            f.write(x)
    print(len(s), "مبرهنة،", 1 + max(x[1] for x in s), "طبقة،", hashlib.sha256(t.encode()).hexdigest())
    return 0


if __name__ == "__main__":
    sys.exit(main())
