"""سلّمُ المراتب بالتداخل المشهود (`PREREG_v17.md` ب): أيُّ المصادر يصلح مرتبةً تحت أيّ.

**السلالة** لكلّ (لفظ، مفهومٍ مربوط، قيمةٍ من قيم فئته وقسمه بعد القاعدة R، أبٍ للمفهوم، جدٍّ، عقدة).
وقيمُها: F الفئة، Q القسم، K الكتاب، B العقدة، P2 الجدّ، P1 الأب.

**النقاء** π(s | r): لكلّ صنفٍ من s نصيبُ صنف r الأغلب فيه، موزونًا بالسلالات التي لها القيمتان.

**الخوارزمية**: من الفئة، يُختار في كلّ خطوةٍ أقلُّ المؤهَّلين أصنافًا.
والمؤهَّلُ ما جمع ثلاثة: π ≥ 0.90، وقسمةُ صنفٍ صنفين، وشاهدٌ من أسرةٍ أخرى.

**ثمّ التوفيق**: ما خالف أبوه الأبَ الأغلب لصنفه لا حكم فيه وفيما تحته (مرآةُ `AwzanFasl.muwaffaq`).
"""
from __future__ import annotations

import csv
import gzip
import json
import os
import random
import sys
from collections import Counter, defaultdict
from itertools import combinations

sys.path.insert(0, "/home/claude/awzan16")
sys.path.insert(0, "/home/claude/awzan17")
sys.path.insert(0, "/home/claude/awzan13")
import rabt116 as RB  # noqa: E402
import tasnif as TS  # noqa: E402
import qiyas as Q  # noqa: E402

OUT = "/home/claude/awzan18"
LA = None
TAU = 0.90
MURASHSHAHUN = ("Q", "K", "B", "P2", "P1")           # ترتيبُ التساوي المسجَّل
MIN_WN = ("Q", "P2", "P1")                            # من WordNet: شاهدُها ابن سيده (M2)
MIN_IS = ("K", "B")                                   # من ابن سيده: شاهدُها الشجرة (T2)


def natija_alfasl():
    rows = list(csv.DictReader(open(f"{OUT}/fasl/mafahim.tsv", encoding="utf-8"), delimiter="\t"))
    return {r["mafhum"]: r for r in rows}


def fia_qism(T, c, F):
    """قيمُ (الفئة، القسم) بعد القاعدة R: المقلوبُ معنًى قسمُه ملفُّه المعجميّ، والمحسومُ من الليف كذلك."""
    r = F.get(c)
    lex = T.lexn[T.S[c]["lexf"]] if c in T.S else None
    if r and r["natija"] in ("maqlub", "hasm") and r["ila"] == "معنى":
        return {("معنى", lex)}
    if r and r["natija"] == "hasm" and r["ila"] == "ذات":
        return {fq for fq in T.fia_qism(c) if fq[0] == "ذات"}
    return T.fia_qism(c)


def silalat(source, T, F):
    kitab, _ = TS.uqad()
    M = TS.madakhil()
    out = {}
    for tok, cs in sorted(TS.rawabit(source).items()):
        L = []
        for c in sorted(cs):
            ps = sorted(T.S[c]["ab"]) if c in T.S and T.S[c]["ab"] else [LA]
            for f, q in sorted(fia_qism(T, c, F), key=str):
                for p in ps:
                    gs = sorted(T.S[p]["ab"]) if p is not LA and p in T.S and T.S[p]["ab"] else [LA]
                    for g in gs:
                        for n in M.get(tok, ()):
                            L.append({"F": f, "Q": q, "K": kitab[n], "B": n, "P2": g, "P1": p, "c": c, "w": tok})
        if L:
            out[tok] = L
    return out


def naqawa(S, s, r):
    """π(s | r) على السلالات التي لها القيمتان، وعددُها."""
    by = defaultdict(Counter)
    for L in S.values():
        for l in L:
            if l[s] is not LA and l[r] is not LA:
                by[l[s]][l[r]] += 1
    tot = sum(sum(c.values()) for c in by.values())
    return (sum(c.most_common(1)[0][1] for c in by.values()) / tot if tot else 0.0), tot


def yaqsim(S, s, r):
    """أيقسم s صنفًا واحدًا على الأقلّ من r صنفين؟"""
    by = defaultdict(set)
    for L in S.values():
        for l in L:
            if l[s] is not LA and l[r] is not LA:
                by[l[r]].add(l[s])
    return any(len(v) >= 2 for v in by.values())


def asnaf_adad(S, s):
    return len({l[s] for L in S.values() for l in L if l[s] is not LA})


def shahid_m2(S, s):
    """شاهدُ ابن سيده لمرشّحٍ من WordNet: مقياسُ M2 في v15 بأصناف s (البذرة 1316)."""
    M = TS.madakhil()
    Fs = {w: {l[s] for l in L if l[s] is not LA} for w, L in S.items()}
    Fs = {w: v for w, v in Fs.items() if v}
    stems = {w: {st for _, st, _ in RB.stems(w)} for w in Fs}
    nodes = defaultdict(list)
    for w in Fs:
        for n in set(M[w]):
            nodes[n].append(w)
    pairs = set()
    for ws in nodes.values():
        for a, b in combinations(sorted(ws), 2):
            if not (stems[a] & stems[b]):
                pairs.add((a, b))
    pairs = sorted(pairs)
    pool = [t for p in pairs for t in p]
    rng, rnd = random.Random(1316), []
    while len(rnd) < 200_000:
        a, b = rng.choice(pool), rng.choice(pool)
        if a != b and not (stems[a] & stems[b]):
            rnd.append((a, b))
    k = sum(1 for a, b in pairs if Fs[a] & Fs[b])
    B = sum(1 for a, b in rnd if Fs[a] & Fs[b]) / len(rnd)
    lo, hi = Q.wilson(k, len(pairs))
    return {"azwaj": len(pairs), "P": round(100 * k / len(pairs), 2), "B": round(100 * B, 2),
            "lift95": (round(lo / 100 / B, 3), round(hi / 100 / B, 3)), "mashhud": bool(lo / 100 / B > 1)}


def shahid_t2(S, s, source):
    """شاهدُ الشجرة لمرشّحٍ من ابن سيده: نقاءُ أصنافه بقسم v16 للألفاظ المعيَّنة إليه، بالتبديل (البذرة 1319)."""
    sys.path.insert(0, "/home/claude/awzan17")
    import qiyas_tasnif as QT
    umq, pre = QT.load(source)
    words = sorted(w for w in umq if umq[w] >= 2)
    lab = {w: tuple(pre[w][:2]) for w in words}
    grp = defaultdict(list)
    for w in words:
        for v in sorted({l[s] for l in S.get(w, ()) if l[s] is not LA}, key=str):
            grp[v].append(w)
    P, den = QT.safa(grp, lab)
    rng, labs, Bs = random.Random(1319), [lab[w] for w in words], []
    for _ in range(1000):
        rng.shuffle(labs)
        Bs.append(QT.safa(grp, dict(zip(words, labs)))[0])
    k = sum(1 for b in Bs if b >= P)
    p = (1 + k) / 1001
    return {"P": round(100 * P, 2), "B": round(100 * sum(Bs) / len(Bs), 2), "p": round(p, 5), "mashhud": bool(p < 0.01)}


def sullam(S, source):
    """الخوارزمية المسجَّلة: تُعيد السلسلة، ومصفوفةَ النقاء، وسببَ ردّ كلّ مرشّح في كلّ خطوة."""
    chain, rem, log, cache = ["F"], list(MURASHSHAHUN), [], {}
    matrix = {s: naqawa(S, s, "F") for s in MURASHSHAHUN}
    while rem:
        last = chain[-1]
        n_last = asnaf_adad(S, last)
        step = []
        for s in rem:
            pi, tot = naqawa(S, s, last)
            sp = yaqsim(S, s, last)
            n = asnaf_adad(S, s)
            ok = pi >= TAU and sp and n > n_last
            if ok:
                if s not in cache:
                    cache[s] = shahid_m2(S, s) if s in MIN_WN else shahid_t2(S, s, source)
                ok = cache[s]["mashhud"]
            step.append({"s": s, "naqawa": round(pi, 4), "silalat": tot, "yaqsim": sp, "asnaf": n,
                         "shahid": cache.get(s), "muahhal": ok})
        log.append({"taht": last, "murashshahun": step})
        good = [x for x in step if x["muahhal"]]
        if not good:
            break
        best = min(good, key=lambda x: (x["asnaf"], MURASHSHAHUN.index(x["s"])))
        chain.append(best["s"])
        rem = [s for s in rem if s != best["s"] and asnaf_adad(S, s) > best["asnaf"]]
    return chain, matrix, log


def tawfiq(S, chain):
    """مرآةُ `muwaffaq`: لكلّ مرتبةٍ بعد الأولى، الأبُ الأغلب لكلّ صنف؛ وما خالفه لا حكم فيه وفيما تحته."""
    out = {w: [[l[k] for k in chain] + [l["w"]] for l in L] for w, L in S.items()}
    for i in range(1, len(chain)):
        cnt = defaultdict(Counter)
        for Ls in out.values():
            for s in Ls:
                if s[i] is not LA and s[i - 1] is not LA:
                    cnt[s[i]][s[i - 1]] += 1
        m = {c: v.most_common(1)[0][0] for c, v in cnt.items()}
        for Ls in out.values():
            for s in Ls:
                if s[i] is not LA and (s[i - 1] is LA or m.get(s[i]) != s[i - 1]):
                    for j in range(i, len(chain)):
                        s[j] = LA
    return out


def lcs(a, b):
    """أطولُ سلسلةٍ مشتركةٍ بترتيبها: المراتبُ التي في السلسلتين معًا."""
    D = [[[] for _ in range(len(b) + 1)] for _ in range(len(a) + 1)]
    for i in range(len(a) - 1, -1, -1):
        for j in range(len(b) - 1, -1, -1):
            D[i][j] = [a[i]] + D[i + 1][j + 1] if a[i] == b[j] else max(D[i + 1][j], D[i][j + 1], key=len)
    return D[0][0]


def bina(S, chain, src):
    """التصنيفُ بالسلسلة المتّفق عليها بعد التوفيق: السلالات، والعمق، والأصناف، والمسحوب."""
    A = tawfiq(S, chain)
    sahb = Counter()
    for w, Ls in A.items():
        for s, l in zip(Ls, S[w]):
            for i, k in enumerate(chain):
                if s[i] is LA and l[k] is not LA:
                    sahb[k] += 1
    d = f"{OUT}/maratib/{src}"
    os.makedirs(d, exist_ok=True)
    with gzip.open(f"{d}/silalat.tsv.gz", "wt", encoding="utf-8") as f:
        f.write("\t".join(chain + ["naw", "mafhum"]) + "\n")
        for w, Ls in A.items():
            for s, l in zip(Ls, S[w]):
                f.write("\t".join(TS.nass(x) for x in s) + "\t" + l["c"] + "\n")
    U = {w: TS.mushtarak(Ls) for w, Ls in A.items()}
    with gzip.open(f"{d}/umq.tsv.gz", "wt", encoding="utf-8") as f:
        f.write("lafz\tadad_silalat\tumq\tal_muayyan\n")
        for w, m in U.items():
            f.write(f"{w}\t{len(A[w])}\t{len(m)}\t{' › '.join(map(str, m)) or '-'}\n")
    asnaf = Counter()
    seen = set()
    for Ls in A.values():
        for s in Ls:
            m = TS.muayyan(s)
            for k in range(len(m)):
                key = tuple(m[:k + 1])
                if key not in seen:
                    seen.add(key)
                    asnaf[k] += 1
    return {"umq": dict(sorted(Counter(len(m) for m in U.values()).items())),
            "asnaf": {(chain + ["naw"])[k]: n for k, n in sorted(asnaf.items())},
            "masuhub_bil_tawfiq": dict(sahb), "silalat": sum(len(L) for L in A.values()), "alfaz": len(A)}


def main():
    T = TS.Shajara()
    F = natija_alfasl()
    res, S_all = {}, {}
    for src in ("tayy", "lane"):
        S = silalat(src, T, F)
        S_all[src] = S
        chain, matrix, log = sullam(S, src)
        res[src] = {"alfaz": len(S), "silalat": sum(len(L) for L in S.values()),
                    "naqawa_bil_fia": {s: (round(p, 4), t) for s, (p, t) in matrix.items()},
                    "silsila": chain, "khutuwat": log}
        print(src, chain)
    a, b = res["tayy"]["silsila"], res["lane"]["silsila"]
    res["muttafaq"] = lcs(a, b)
    res["mutanaza"] = sorted(set(a) ^ set(b))
    res["muttafaq_mawadi_qiraa_ula"] = [x if i < len(b) and b[i] == x else "لا حكم" for i, x in enumerate(a)]
    for src in ("tayy", "lane"):
        res[src]["bina"] = bina(S_all[src], res["muttafaq"], src)
        print(src, res[src]["bina"])
    json.dump(res, open(f"{OUT}/maratib/sullam.json", "w"), ensure_ascii=False, indent=1, default=str)
    print("المتّفق عليه", res["muttafaq"], "| المتنازَع", res["mutanaza"], "| بالمواضع", res["muttafaq_mawadi_qiraa_ula"])


if __name__ == "__main__":
    main()
