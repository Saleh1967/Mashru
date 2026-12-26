"""سلالاتُ تصنيف الأجناس وسلاسلُه بالتعيين والتمييز (`PREREG_v16.md` ب): مرآةُ `AwzanTasnif.lean`.

**السلسلة**: فئة › قسم › فصيلة › جنس › نوع، من الأعمّ إلى الأخصّ (ت6).

| المرتبة | المصدر | القاعدة |
|---|---|---|
| الفئة | أسلافُ المفهوم في WordNet بكلّ مسارات الأبوّة | physical_entity ذات، abstraction معنى، الفعلُ حدث، وغيرُها لا حكم |
| القسم | مراسي شجرة المالك للذات، واسمُ الملفّ المعجميّ للمعنى والحدث | person إنسان، animal حيوان، plant نبات، body_part جزء، حيٌّ آخر لا حكم، وما سواها جماد |
| الفصيلة | كتابُ ابن سيده | و«-» لا حكم |
| الجنس | العقدة | — |
| النوع | اللفظ | — |

**السلالة** لكلّ (مفهومٍ مربوط، وقيمةٍ من قيم فئته وقسمه، وعقدةٍ هو مدخلٌ فيها). **والتعيين** أطولُ بادئةٍ معيَّنةٍ تتّفق عليها
سلالاتُ اللفظ كلُّها (`mushtarak`). **والأصناف** بادئاتُها المعيَّنة، مرقّمةً بالعرض فالأبُ أصغر.
"""
from __future__ import annotations

import gzip
import hashlib
import json
import os
import sys
from collections import Counter, defaultdict, deque

sys.path.insert(0, "/home/claude/awzan14")
import shajara_wn as SW  # noqa: E402

OUT = "/home/claude/awzan17"
WN = "/home/claude/dl_wn_x/wordnet"
RAWABIT_V15 = "/home/claude/awzan16/rawabit/awn_kalima/rawabit.tsv.gz"
RAWABIT_LANE = f"{OUT}/rawabit/awn_kalima_lane/rawabit.tsv.gz"
MADAKHIL = "/home/claude/awzan16/rawabit/awn_kalima/madakhil.tsv.gz"
UQAD = "/home/claude/awzan16/ajnas/uqad.tsv"

LA = None                                   # «لا حكم»
MARASI = {"dhat": "00001930-n", "mana": "00002137-n", "insan": "00007846-n", "hayawan": "00015388-n",
          "nabat": "00017222-n", "hayy": "00004258-n", "juz": "05220461-n"}
FIA = ("ذات", "معنى", "حدث")
AQSAM_DHAT = ("جماد", "نبات", "حيوان", "إنسان", "جزء")
RUTAB = ("فئة", "قسم", "فصيلة", "جنس", "نوع")

# الخواصُّ الخمس بالتوريث من شجرة المالك (`Madlul/Wiratha.lean`؛ مبرهنةٌ في `AwzanTasnif.fusul_bil_wiratha`).
KHAWASS = ("التغذّي", "النموّ", "الموت", "الانتقال", "العقل")
SHAJARAT_ALMALIK = {"جماد": ("لا", "لا", LA, "لا", LA), "نبات": ("نعم", "نعم", "نعم", "لا", LA),
                    "حيوان": ("نعم", "نعم", "نعم", "نعم", "لا"), "إنسان": ("نعم", "نعم", "نعم", "نعم", "نعم"),
                    "حيّ": ("نعم", "نعم", "نعم", LA, LA)}


# ---------- مرآةُ Lean ----------

def muayyan(s):
    out = []
    for q in s:
        if q is LA:
            break
        out.append(q)
    return out


def lcp(a, b):
    out = []
    for x, y in zip(a, b):
        if x != y:
            break
        out.append(x)
    return out


def mushtarak(L):
    """التعيين: `foldl lcp` على معيَّن السلالات، والقائمةُ غيرُ فارغة."""
    acc = muayyan(L[0])
    for t in L[1:]:
        acc = lcp(acc, muayyan(t))
    return acc


def sinf(k, s):
    m = muayyan(s)
    return tuple(m[:k + 1]) if k + 1 <= len(m) else None


def umq_tamyiz(a, b):
    """أوّلُ مرتبةٍ يختلف فيها المعيَّنان، أو طولُ الأقصر إن اتّفقا عليه."""
    return len(lcp(a, b))


# ---------- الفئةُ والقسم من WordNet ----------

class Shajara:
    def __init__(self, d=WN):
        self.S, self.lexn = SW.read_wordnet(d)
        self._anc = {}

    def asl(self, c):
        """أسلافُ المفهوم ومعه نفسُه، بكلّ مسارات الأبوّة (`@`، `@i`)."""
        if c in self._anc:
            return self._anc[c]
        seen, st = {c}, [c]
        while st:
            x = st.pop()
            for p in self.S[x]["ab"] if x in self.S else ():
                if p not in seen:
                    seen.add(p)
                    st.append(p)
        self._anc[c] = frozenset(seen)
        return self._anc[c]

    def fia_qism(self, c):
        """قيمُ (الفئة، القسم) للمفهوم، ليفًا لا اختيارًا. ومفهومٌ ليس في WordNet لا حكم."""
        if c not in self.S:
            return {(LA, LA)}
        pos = c.rsplit("-", 1)[1]
        lex = self.lexn[self.S[c]["lexf"]]
        if pos == "v":
            return {("حدث", lex)}
        if pos != "n":
            return {(LA, LA)}
        A = self.asl(c)
        out = set()
        if MARASI["dhat"] in A:
            q = {n for k, n in (("insan", "إنسان"), ("hayawan", "حيوان"), ("nabat", "نبات")) if MARASI[k] in A}
            if not q:
                q = {"جزء"} if MARASI["juz"] in A else ({LA} if MARASI["hayy"] in A else {"جماد"})
            out |= {("ذات", x) for x in q}
        if MARASI["mana"] in A:
            out.add(("معنى", lex))
        return out or {(LA, LA)}

    def hayy(self, c):
        return c in self.S and MARASI["hayy"] in self.asl(c)


# ---------- البناء ----------

def rawabit(source):
    path, col = (RAWABIT_V15, 9) if source == "tayy" else (RAWABIT_LANE, 11)
    out = defaultdict(set)
    with gzip.open(path, "rt", encoding="utf-8") as f:
        next(f)
        for l in f:
            r = l.rstrip("\n").split("\t")
            if r[col] == "3":
                out[r[0]].add(r[5])
    return out


def uqad():
    rows = [l.rstrip("\n").split("\t") for l in open(UQAD, encoding="utf-8")][1:]
    return {int(r[0]): (r[2] if r[2] != "-" else LA) for r in rows}, {int(r[0]): r[3] for r in rows}


def madakhil():
    out = defaultdict(list)
    with gzip.open(MADAKHIL, "rt", encoding="utf-8") as f:
        next(f)
        for l in f:
            tok, n, _ = l.rstrip("\n").split("\t")
            out[tok].append(int(n))
    return out


def silalat(source, T=None):
    """اللفظ ← سلالاتُه، وكلُّ سلالةٍ (فئة، قسم، فصيلة، جنس، نوع، المفهوم)."""
    T = T or Shajara()
    kitab, _ = uqad()
    M = madakhil()
    out = {}
    hayy = {}
    for tok, cs in sorted(rawabit(source).items()):
        L = []
        for c in sorted(cs):
            for f, q in sorted(T.fia_qism(c), key=str):
                for n in M.get(tok, ()):
                    L.append(((f, q, kitab[n], n, tok), c))
            hayy[(tok, c)] = T.hayy(c)
        if L:
            out[tok] = L
    return out, hayy


def asnaf(S):
    """شجرةُ البادئات المعيَّنة: (بادئة) ← رقم، مرقّمةً بالعرض فالأبُ أصغر، والأبناءُ بترتيب قيمهم."""
    kids = defaultdict(set)
    for L in S.values():
        for s, _ in L:
            m = muayyan(s)
            for k in range(len(m)):
                kids[tuple(m[:k])].add(tuple(m[:k + 1]))
    raqm, q, n = {(): 0}, deque([()]), 0
    while q:
        p = q.popleft()
        for c in sorted(kids[p], key=lambda x: str(x[-1])):
            n += 1
            raqm[c] = n
            q.append(c)
    return raqm


def khawass_qiraa(s, hayy):
    """خواصُّ قراءةٍ واحدة بالتوريث من قسمها في شجرة المالك، والحيُّ بلا قسمٍ يرث «الحيّ»، وما سوى ذلك لا حكم."""
    if s[0] == "ذات" and s[1] in SHAJARAT_ALMALIK:
        return SHAJARAT_ALMALIK[s[1]]
    if s[0] == "ذات" and s[1] is LA and hayy:
        return SHAJARAT_ALMALIK["حيّ"]
    return (LA,) * 5


def ittifaq(vs):
    """خواصُّ اللفظ: ما تتّفق عليه قراءاتُه كلُّها خانةً خانة، وما اختلفت فيه لا حكم (مرآةُ `ittifaq` في Lean)."""
    out = list(vs[0])
    for v in vs[1:]:
        out = [a if a == b else LA for a, b in zip(out, v)]
    return tuple(out)


def nass(x):
    return "لا حكم" if x is LA else str(x)


def build(source, T=None):
    S, hayy = silalat(source, T)
    R = asnaf(S)
    d = f"{OUT}/tasnif/{source}"
    os.makedirs(d, exist_ok=True)
    with gzip.open(f"{d}/silalat.tsv.gz", "wt", encoding="utf-8") as f:
        f.write("lafz\tmafhum\tfia\tqism\tfasila\tjins\tnaw\n")
        for tok, L in S.items():
            for s, c in L:
                f.write("\t".join([tok, c] + [nass(x) for x in s]) + "\n")
    umq = {}
    with gzip.open(f"{d}/umq.tsv.gz", "wt", encoding="utf-8") as f:
        f.write("lafz\tadad_silalat\tumq\tal_muayyan\t" + "\t".join(KHAWASS) + "\n")
        for tok, L in S.items():
            m = mushtarak([s for s, _ in L])
            umq[tok] = m
            kh = ittifaq([khawass_qiraa(s, hayy[(tok, c)]) for s, c in L])
            f.write(f"{tok}\t{len(L)}\t{len(m)}\t{' › '.join(map(str, m)) or '-'}\t" + "\t".join(nass(x) for x in kh) + "\n")
    ext_s, ext_w, ext_m = Counter(), defaultdict(set), Counter()
    for tok, L in S.items():
        for s, _ in L:
            m = muayyan(s)
            for k in range(len(m)):
                ext_s[tuple(m[:k + 1])] += 1
                ext_w[tuple(m[:k + 1])].add(tok)
        for k in range(len(umq[tok])):
            ext_m[tuple(umq[tok][:k + 1])] += 1
    with open(f"{d}/asnaf.tsv", "w", encoding="utf-8") as f:
        f.write("raqm\tab\trutba\tqima\tadad_silalat\tadad_alfaz\tadad_muayyan\n")
        for c, n in sorted(R.items(), key=lambda x: x[1]):
            if c:
                f.write(f"{n}\t{R[c[:-1]]}\t{RUTAB[len(c) - 1]}\t{c[-1]}\t{ext_s[c]}\t{len(ext_w[c])}\t{ext_m[c]}\n")
    return S, R, umq


def sha(p):
    return hashlib.sha256(open(p, "rb").read()).hexdigest()


def manifest(res):
    man = {"ism": "tasnif-ajnas", "nuskha": "v16", "prereg": "PREREG_v16.md ب",
           "naw_al_muda": "معلوماتٌ سابقة مشتقّة (اقتراحُ الوكيل، والمراتبُ ومصادرُها بقرار المالك)",
           "lean": "AwzanTasnif.lean", "rutab": RUTAB, "marasi": MARASI, "khawass": KHAWASS,
           "shajarat_almalik": {k: [nass(x) for x in v] for k, v in SHAJARAT_ALMALIK.items()},
           "masadir": {"rawabit_v15": RAWABIT_V15, "rawabit_lane": RAWABIT_LANE, "madakhil": MADAKHIL, "uqad": UQAD,
                       "wordnet": WN, "tasnif.py": sha(__file__)},
           "nataij": res}
    json.dump(man, open(f"{OUT}/tasnif/manifest.json", "w"), ensure_ascii=False, indent=1)


if __name__ == "__main__":
    T = Shajara()
    res = {}
    for src in ("tayy", "lane"):
        S, R, U = build(src, T)
        res[src] = {"alfaz": len(S), "silalat": sum(len(L) for L in S.values()), "asnaf": len(R) - 1,
                    "umq": dict(sorted(Counter(len(m) for m in U.values()).items()))}
        print(src, res[src])
    manifest(res)
