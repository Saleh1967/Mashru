"""قياسُ لين وسيطًا (`PREREG_v16.md` أ): M2L على شجرة WordNet بمقياس v15 نفسِه، وM3L من `yadawi_M3L.tsv`.

قاعدتا الحكم المسجّلتان:

* **RL1**: أدنى فاصل رفع ل3 فوق أعلى فاصل الطيّ في v15 (1.112 في المستوى الأوّل، 1.250 في الثاني).
* **RL2**: أدنى فاصل Wilson لنسبة «صحيح» في M3L فوق 34.76%، أعلى فاصل v15 (8 من 40).
"""
from __future__ import annotations

import gzip
import json
import random
import sys
from collections import Counter, defaultdict
from itertools import combinations

sys.path.insert(0, "/home/claude/awzan16")
sys.path.insert(0, "/home/claude/awzan13")
import qiyas_rabt as QR  # noqa: E402
import rabt116 as RB  # noqa: E402
import qiyas as Q  # noqa: E402

OUT = "/home/claude/awzan17"
V15_G3_ALA = {"jins_wordnet": 1.112, "qaraba": 1.250}      # أعلى فاصل g3 في v15 (`qiyas_rabt.json`)
V15_M3_ALA = 34.76                                         # أعلى فاصل Wilson لـ 8 من 40


def load_lane(name):
    links = defaultdict(list)
    with gzip.open(f"{OUT}/rawabit/awn_kalima_lane/{name}", "rt", encoding="utf-8") as f:
        next(f)
        for l in f:
            r = l.rstrip("\n").split("\t")
            links[r[0]].append((r[5], r[6], int(r[11]), r[2]))
    return links


def m2(links, nodes, raqm, ab, lexn, stems, g):
    """مقياسُ v15 (`qiyas_rabt.main`) بعينه على روابط بالدرجة g فأعلى."""
    C = QR.concepts(links, raqm, g)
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
    return out


def main():
    _, nodes = QR.load()
    raqm, ab, lexn = QR.tree()
    res = {}
    for key, name in (("baad", "rawabit.tsv.gz"), ("qabl", "rawabit_qabla_altadil.tsv.gz")):
        links = load_lane(name)
        stems = {tok: {st for _, st, _ in RB.stems(tok)} for tok in links}
        res[key] = {"M2L": m2(links, nodes, raqm, ab, lexn, stems, 3)}
        res[key]["RL1"] = {lvl: bool(res[key]["M2L"][lvl]["lift95"][0] > V15_G3_ALA[lvl]) for lvl in V15_G3_ALA}
    m3 = [l.rstrip("\n").split("\t") for l in open(f"{OUT}/yadawi_M3L.tsv", encoding="utf-8") if not l.startswith("#")][1:]
    c = Counter(h for _, h, _ in m3)
    lo, hi = Q.wilson(c["صحيح"], len(m3))
    res["M3L"] = {"adad": dict(c), "sahih95": (lo, hi), "RL2": bool(lo > V15_M3_ALA)}
    json.dump(res, open(f"{OUT}/qiyas_lane.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps(res, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
