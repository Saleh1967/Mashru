"""الطيُّ والفكّ على المودَع: (صيغة، جذر) من معجم لين (lane-root-keys.tsv) ومن جذوع QAC.
القالبُ تجريدُ الصيغة بجذرها (محاذاةٌ مرتّبة: أصلٌ بحالته، أو معتلٌّ يظهر خانةً من بدائله، أو محذوف)؛ والفكُّ مرآةُ
`unfold` في AwzanTayy (الليفُ كلُّ جذرٍ يطويه القالبُ إلى الصيغة)، يطابق الاستيفاءَ على 29ⁿ في الاختبار.
الخاناتُ NABT: 4·حامل + حالة (فتحة0 ضمّة1 كسرة2 سكون3)؛ و=26 ي=27 ء=28، والألفُ الساكنة 3."""
import gzip, hashlib, json, re, statistics, sys
from collections import Counter, defaultdict
sys.path.insert(0, "/home/claude/awzan7")
from ighlaq import LET

C = "/home/claude/saleh1967/alghanem/corpora/"
LANE_KEYS = C + "lane/lane-root-keys.tsv"
QAC = C + "qac/quranic-corpus-morphology-0.4.txt.gz"
QAC_SHA = "a1d12923815341face765083805d2148ed2d9f5cc3f7d6665219d887675d8c46"
WAW, YA, HAMZA = 26, 27, 28
WEAK = frozenset({WAW, YA, HAMZA})
V = {"\u064e": 0, "\u064f": 1, "\u0650": 2, "\u0652": 3}


def real(cell):                     # الأصولُ التي تظهر بهذه الخانة إعلالًا أو إبدالًا (معلن)
    c = cell // 4
    if cell == 3:
        return WEAK                 # ألفٌ ساكنة: قال، دعا، آمن
    if c == WAW:
        return frozenset({YA, HAMZA})
    if c == YA:
        return frozenset({WAW, HAMZA})
    if c == HAMZA:
        return frozenset({WAW, YA})
    return frozenset()


def car(ch):
    return HAMZA if ch in "ءأإؤئا" else LET[ch]


# ——— قراءةُ المودَعين ———
def lane_pairs():
    out = []
    for ln in open(LANE_KEYS, encoding="utf-8"):
        form, roots = ln.rstrip("\n").split("\t")
        us = form.split(" ")
        cells = []
        for k, u in enumerate(us):
            L, M = u[0], u[1:]
            if L not in LET and L not in "ءأإؤئ":
                cells = None; break
            c = car(L) if not (L == "ا" and k > 0) else 0
            s = V.get(M[:1], 3) if M else 3               # الطرفُ مجرّد: صورةُ الوقف
            cells.append(4 * c + s)
        if cells:
            for r in roots.split(" "):
                out.append((tuple(cells), tuple(car(x) for x in r)))
    return out


BW = {"'": "ء", ">": "ء", "<": "ء", "&": "ء", "}": "ء", "A": "ا", "b": "ب", "p": "ت", "t": "ت", "v": "ث", "j": "ج",
      "H": "ح", "x": "خ", "d": "د", "*": "ذ", "r": "ر", "z": "ز", "s": "س", "$": "ش", "S": "ص", "D": "ض", "T": "ط",
      "Z": "ظ", "E": "ع", "g": "غ", "f": "ف", "q": "ق", "k": "ك", "l": "ل", "m": "م", "n": "ن", "h": "ه", "w": "و",
      "Y": "ى", "y": "ي", "{": "ٱ"}
BWV = {"a": 0, "u": 1, "i": 2, "o": 3, "F": 0, "N": 1, "K": 2}


def bw_cells(form):                 # جذعٌ بترميز QAC → خانات (الصغائرُ وعلاماتُ الرسم تُهمل)
    cells, i, n = [], 0, len(form)
    while i < n:
        ch = form[i]; i += 1
        if ch not in BW:
            continue
        ms = ""
        while i < n and form[i] not in BW:
            ms += form[i]; i += 1
        if ch == "{":
            continue                                       # همزةُ الوصل ساقطةٌ في الدرج
        if ch in "AY" and not any(m in BWV for m in ms):
            if cells and cells[-1] % 4 == 1 + 0 and False:
                pass
            cells.append(3)                                # ألفٌ ساكنة (مدّ أو مقعدُ تنوين يُحذف أدناه)
            continue
        c = car(BW[ch])
        vs = [BWV[m] for m in ms if m in BWV]
        s = vs[0] if vs else 3
        if "~" in ms:
            cells.append(4 * c + 3)
        cells.append(4 * c + s)
        if any(m in "FNK" for m in ms):
            cells.append(4 * 24 + 3)
            if i < n and form[i] in "AY":
                i += 1                                     # مقعدُ تنوين الفتح
        if "`" in ms:
            cells.append(3)
    return tuple(cells)


def qac_pairs():
    raw = gzip.decompress(open(QAC, "rb").read())
    if hashlib.sha256(raw).hexdigest() != QAC_SHA:
        raise SystemExit("QAC_SEAL_BROKEN")
    out = []
    for ln in raw.decode("utf-8").splitlines():
        p = ln.split("\t")
        if len(p) == 4 and p[3].startswith("STEM|") and "ROOT:" in p[3]:
            root = re.search(r"ROOT:([^|]+)", p[3]).group(1)
            r = tuple(car(BW[x]) for x in root if x in BW)
            w = bw_cells(p[1])
            if w:
                out.append((w, r, p[2]))
    return out


# ——— التجريد: كلُّ محاذاةٍ مرتّبة، وأقلُّها كلفةً ———
def alignments(w, r):
    res = []

    def go(i, j, acc, cost):
        if i == len(r):
            res.append((cost, tuple(acc + [("F", x) for x in w[j:]])))
            return
        for k in range(j, len(w)):
            pre = [("F", x) for x in w[j:k]]
            x = w[k]
            if x // 4 == r[i] and x != 3:
                if x % 4 == 3 and k + 1 < len(w) and w[k + 1] // 4 == r[i]:   # أصلٌ مشدَّد
                    go(i + 1, k + 2, acc + pre + [("R", i, 3), ("R", i, w[k + 1] % 4)], cost)
                go(i + 1, k + 1, acc + pre + [("R", i, x % 4)], cost)
            if r[i] in real(x):
                go(i + 1, k + 1, acc + pre + [("W", i, x)], (cost[0], cost[1] + 1))
        if r[i] in WEAK:
            go(i + 1, j, acc + [("D", i)], (cost[0] + 1, cost[1]))

    go(0, 0, [], (0, 0))
    if not res:
        return []
    best = min(c for c, _ in res)
    return sorted({p for c, p in res if c == best})


def inventory(pairs):
    cand = [(x[0], x[1], alignments(x[0], x[1])) for x in pairs]
    weight = Counter()
    for w, r, A in cand:
        for p in A:
            weight[(p, len(r))] += 1 / len(A)
    chosen = []
    for w, r, A in cand:
        if not A:
            chosen.append(None); continue
        m = max(weight[(p, len(r))] for p in A)
        chosen.append([p for p in A if weight[(p, len(r))] == m])
    return chosen, weight


# ——— الطيُّ والفكّ (مرآة AwzanTayy) ———
def emit_len(p):
    return sum(1 for s in p if s[0] != "D")


def fold(r, p):
    out = []
    for s in p:
        if s[0] == "F":
            out.append(s[1])
        elif s[0] == "R":
            out.append(4 * r[s[1]] + s[2])
        elif s[0] == "W":
            out.append(s[2])
    return tuple(out)


def wf(r, p, n):
    if len(r) != n or any(not 0 <= x < 29 for x in r):
        return False
    for s in p:
        if s[0] == "W" and r[s[1]] not in real(s[2]):
            return False
        if s[0] == "D" and r[s[1]] not in WEAK:
            return False
        if s[0] in "RWD" and s[1] >= n:
            return False
    return True


def unfold(w, p, n):                 # بالمحاذاة: كلُّ جذرٍ r مع wf r p ∧ fold r p = w
    if emit_len(p) != len(w):
        return []
    fixed, allow = [None] * n, [None] * n
    j = 0
    for s in p:
        if s[0] == "D":
            allow[s[1]] = WEAK if allow[s[1]] is None else allow[s[1]] & WEAK
            continue
        x = w[j]; j += 1
        if s[0] == "F":
            if x != s[1]:
                return []
        elif s[0] == "R":
            if x % 4 != s[2] or (fixed[s[1]] is not None and fixed[s[1]] != x // 4) or x // 4 >= 29:
                return []
            fixed[s[1]] = x // 4
        else:
            if x != s[2]:
                return []
            S = real(s[2])
            allow[s[1]] = S if allow[s[1]] is None else allow[s[1]] & S
    opts = []
    for i in range(n):
        if fixed[i] is not None:
            if allow[i] is not None and fixed[i] not in allow[i]:
                return []
            opts.append([fixed[i]])
        elif allow[i] is not None:
            opts.append(sorted(allow[i]))
        else:
            return []                                     # أصلٌ لا يقيّده القالب: خارج الجرد
    out = [()]
    for o in opts:
        out = [t + (x,) for t in out for x in o]
    return out


def fiber(w, P_by_len):
    res = set()
    for p, n in P_by_len.get(len(w), ()):
        for r in unfold(w, p, n):
            res.add((r, p))
    return res


def experiment(name, train, test, witness):
    chosen, _ = inventory(train)
    P = {(p, len(r)) for (w, r, *_), A in zip(train, chosen) if A for p in A}
    by_len = defaultdict(list)
    for p, n in P:
        by_len[emit_len(p)].append((p, n))
    st, sizes, wsizes, npat = Counter(), [], [], []
    tchosen, _ = inventory(test)
    for (w, r, *_), A in zip(test, tchosen):
        st["n"] += 1
        if not A:
            st["no_alignment"] += 1; continue
        own = A[0]
        if (own, len(r)) in P:                                  # القالبُ مثبَّت (معروفٌ من التدريب)
            st["template_seen"] += 1
            u = unfold(w, own, len(r))
            st["fixed_recovered"] += r in u
            st["fixed_unique"] += u == [r]
        F = fiber(w, by_len)
        roots = {x for x, _ in F}
        st["free_recovered"] += r in roots
        if roots:
            sizes.append(len(roots)); npat.append(len({p for _, p in F}))
            wr = {x for x in roots if x in witness}
            wsizes.append(len(wr))
            st["witness_recovered"] += r in wr
            st["multi_template"] += len({p for _, p in F}) > 1
            st["multi_root"] += len(roots) > 1
            st["witness_unique"] += wr == {r}
    q = lambda v: {"median": statistics.median(v), "p90": sorted(v)[int(.9 * (len(v) - 1))], "max": max(v)} if v else None
    return {"inventory_patterns": len(P), "test": dict(st), "roots_per_form": q(sizes), "templates_per_form": q(npat),
            "roots_after_witness": q(wsizes)}


def pause(w):                        # صورةُ الوقف (عرفُ مفاتيح لين: الطرفُ مجرّد): يسقط التنوين ويسكن الطرف
    w = list(w)
    if len(w) >= 2 and w[-1] == 4 * 24 + 3 and w[-2] % 4 < 3:
        w.pop()
    if w and w[-1] != 3:
        w[-1] = 4 * (w[-1] // 4) + 3
    return tuple(w)


if __name__ == "__main__":
    lane = lane_pairs()
    qac = qac_pairs()
    witness = {r for _, r in lane} | {r for _, r, _ in qac}
    split = lambda xs: ([x for k, x in enumerate(xs) if k % 5], [x for k, x in enumerate(xs) if k % 5 == 0])
    lt, le = split(lane)
    qt, qe = split(sorted(set(qac)))
    out = {"lane_pairs": len(lane), "qac_stems": len(qac), "qac_distinct": len(set(qac)), "witness_roots": len(witness),
           "lane": experiment("lane", lt, le, witness),
           "qac": experiment("qac", qt, qe, witness),
           "lane_to_qac": experiment("lane→qac", lane, sorted(set((w, r) for w, r, _ in qac)), witness),
           "lane_to_qac_pause": experiment("lane→qac(وقف)", lane, sorted(set((pause(w), r) for w, r, _ in qac)), witness)}
    json.dump(out, open("tayy.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps(out, ensure_ascii=False))
