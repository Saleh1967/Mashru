"""قياسُ الربط بالكلمة (`PREREG_rabt116.md`): M1 وصفًا، وM2 حكمًا على شجرة v14، وM3 من تعليم `yadawi_M3.tsv`."""
from __future__ import annotations

import gzip
import json
import random
import statistics
import sys
from collections import Counter, defaultdict
from itertools import combinations

sys.path.insert(0, "/home/claude/awzan16")
sys.path.insert(0, "/home/claude/awzan13")
import rabt116 as RB  # noqa: E402
import marajic as R  # noqa: E402
import qiyas as Q  # noqa: E402

V14 = {"jins_wordnet": 1.031, "qaraba": 1.053}        # أعلى فاصل الرفع بالجذر في v14 (الجنسُ بالمدخل)


def load(path=f"{RB.OUT}/rawabit/awn_kalima"):
    links = defaultdict(list)
    with gzip.open(f"{path}/rawabit.tsv.gz", "rt", encoding="utf-8") as f:
        next(f)
        for l in f:
            tok, pre, st, suf, lafz, syn, pos, kind, root, g, n = l.rstrip("\n").split("\t")
            links[tok].append((syn, pos, int(g), st))
    nodes = defaultdict(set)
    with gzip.open(f"{path}/madakhil.tsv.gz", "rt", encoding="utf-8") as f:
        next(f)
        for l in f:
            tok, n, c = l.rstrip("\n").split("\t")
            nodes[int(n)].add(tok)
    return links, nodes


def tree():
    rows = R.read_tsv(f"{R.BASE}/wn_shajara/shajara.tsv")
    raqm = {r["mafhum"]: int(r["raqm"]) for r in rows}
    ab = {int(r["raqm"]): int(r["ab"]) for r in rows}
    lexn = {int(r["raqm"]): r["lexname"] for r in rows}
    return raqm, ab, lexn


def concepts(links, raqm, g):
    """لفظ ← مفاهيمُه (أرقامُ الشجرة) من روابطه بالدرجة g فأعلى، بالأسماء والأفعال وحدها."""
    out = {}
    for tok, L in links.items():
        cs = {raqm[s] for s, pos, d, _ in L if d >= g and pos in ("n", "v") and s in raqm}
        if cs:
            out[tok] = cs
    return out


def main():
    links, nodes = load()
    raqm, ab, lexn = tree()
    stems = {tok: {st for _, st, _ in RB.stems(tok)} for tok in links}
    res = {"M1": {}, "M2": {}}
    for g in (0, 1, 2, 3):
        C = concepts(links, raqm, g)
        k = [len(v) for v in C.values()]
        res["M1"][g] = {"alfaz_marbuta": len(C), "mafahim_wasit": statistics.median(k), "mafahim_mutawassit": round(sum(k) / len(k), 2)}
    for g in (0, 2, 3):
        C = concepts(links, raqm, g)
        L1 = {t: {lexn[c] for c in cs} for t, cs in C.items()}
        L2 = {t: {a for c in cs for a in Q.silsila(ab, c)[:3]} for t, cs in C.items()}
        pairs = set()
        for n, toks in nodes.items():
            ts = sorted(t for t in toks if t in C)
            for a, b in combinations(ts, 2):
                if not (stems.get(a, set()) & stems.get(b, set())):
                    pairs.add((a, b))
        pairs = sorted(pairs)
        pool = [t for p in pairs for t in p]
        rng, rnd = random.Random(1316), []
        while len(rnd) < 200_000:
            a, b = rng.choice(pool), rng.choice(pool)
            if a != b and not (stems.get(a, set()) & stems.get(b, set())):
                rnd.append((a, b))
        out = {"azwaj": len(pairs), "alfaz": len(set(pool))}
        for lvl, F in (("jins_wordnet", L1), ("qaraba", L2)):
            k = sum(1 for a, b in pairs if F[a] & F[b])
            B = sum(1 for a, b in rnd if F[a] & F[b]) / len(rnd)
            lo, hi = Q.wilson(k, len(pairs))
            out[lvl] = {"P": round(100 * k / len(pairs), 2), "B": round(100 * B, 2), "lift": round(k / len(pairs) / B, 3),
                        "lift95": (round(lo / 100 / B, 3), round(hi / 100 / B, 3))}
        res["M2"][g] = out
    res["R1"] = {lvl: bool(res["M2"][2][lvl]["lift95"][0] > V14[lvl]) for lvl in V14}
    res["R2"] = {lvl: bool(res["M2"][3][lvl]["lift95"][0] > res["M2"][0][lvl]["lift95"][1]) for lvl in V14}
    m3 = [l.rstrip("\n").split("\t") for l in open(f"{RB.OUT}/yadawi_M3.tsv", encoding="utf-8") if not l.startswith("#")][1:]
    res["M3"] = dict(Counter(h for _, h, _ in m3))
    json.dump(res, open(f"{RB.OUT}/qiyas_rabt.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps(res, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
