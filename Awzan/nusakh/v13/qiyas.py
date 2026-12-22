"""يقيس كلَّ عضويّةٍ في مودَع الأجناس على كلّ مرجعٍ في `marajic/`، بدالّة نوعه. المخرج `qiyas.json`.

* **mafatih** (لين): دقّةُ أزواج (جذر، كتاب) بمفاتيح الكتاب في نصّ الجذر، وخطُّ الأساس، والرفع، والأوّل (`PREREG_lane.md`).
* **mafahim** (AWN): اتّساقُ المترادفات في العقدة والكتاب، بخطّ أساسٍ عشوائيٍّ وإعادة اعتيانٍ مزدوجة (`PREREG_awn.md`).

ولإضافة نوعٍ: دالّةٌ (المرجع، البيان، المودَع) ← قاموس، تُسجَّل في `MEASURES`.
"""
from __future__ import annotations

import json
import random
import re
import sys
from collections import Counter, defaultdict
from itertools import combinations

import numpy as np

sys.path.insert(0, "/home/claude/awzan13")
import ajnas_io as A  # noqa: E402
import marajic as R  # noqa: E402

wilson = R.LA12.wilson


def keywords(path: str) -> tuple[dict[str, list[str]], dict[str, re.Pattern]]:
    kw: dict[str, list[str]] = defaultdict(list)
    for r in R.read_tsv(path):
        kw[r["kitab"]].append(r["miftah"])
    return dict(kw), {b: re.compile(r"\b(?:" + "|".join(re.escape(k) for k in v) + r")\b") for b, v in kw.items()}


def measure_mafatih(name: str, man: dict, muda: A.Muda) -> dict:
    KW, RX = keywords(f"{R.BASE}/{name}/{man['mafatih']}")
    L = R.EXTRACTORS[man["mustakhrij"]](man)
    base = {b: sum(1 for t in L.values() if RX[b].search(t)) / len(L) for b in KW}
    hit = {(r, b): bool(RX[b].search(t)) for r, t in L.items() for b in KW}
    out = {"juthur_almarja": len(L), "khatt_alasas": {b: round(100 * v, 2) for b, v in base.items()}}
    for u in man["udwiyyat"]:
        M = muda.udwiyya(u)
        pairs, per_book, top_k, top_n = [], Counter(), 0, 0
        for r, ns in M.items():
            if r not in L:
                continue
            cnt = Counter(muda.kitab[n] for n in ns if muda.kitab[n] in KW)
            for b in cnt:
                pairs.append((r, b))
                per_book[b] += 1
            if cnt:
                b = sorted(cnt.items(), key=lambda kv: (-kv[1], kv[0]))[0][0]
                top_n += 1
                top_k += hit[(r, b)]
        k, n = sum(hit[p] for p in pairs), len(pairs)
        exp = sum(per_book[b] * base[b] for b in per_book) / n
        out[u] = {"roots": len({r for r, _ in pairs}), "pairs": n, "hits": k, "precision": round(100 * k / n, 2),
                  "wilson95": wilson(k, n), "expected_by_chance": round(100 * exp, 2), "lift": round(k / n / exp, 3),
                  "top1": {"roots": top_n, "precision": round(100 * top_k / top_n, 2), "wilson95": wilson(top_k, top_n)}}
    return out


def measure_mafahim(name: str, man: dict, muda: A.Muda) -> dict:
    rows = [r for r in R.read_tsv(f"{R.BASE}/{name}/{man['jadwal']}") if r["qubul"] == "maqbul"]
    syn: dict[str, set[str]] = defaultdict(set)
    pos: dict[str, str] = {}
    for r in rows:
        syn[r["mafhum"]].add(r["jidhr"])
        pos[r["mafhum"]] = r["naw_kalima"]
    pairs: dict[tuple[str, str], set[str]] = defaultdict(set)
    for s, rs in syn.items():
        for a, b in combinations(sorted(rs), 2):
            pairs[(a, b)].add(pos[s])
    U = {u: muda.udwiyya(u) for u in ("wuqu", "jins")}
    lv = {"uqda": lambda m, r: set(m.get(r, ())),
          "kitab": lambda m, r: {muda.kitab[n] for n in m.get(r, ()) if muda.kitab[n] != "-"}}

    def rand_pairs(S, seed):
        pool = [r for p in S for r in p]
        rng, out = random.Random(seed), []
        while len(out) < 200_000:
            a, b = rng.choice(pool), rng.choice(pool)
            if a != b:
                out.append((a, b))
        return out
    S = sorted(p for p in pairs if p[0] in U["jins"] and p[1] in U["jins"])
    S_all = sorted(p for p in pairs if p[0] in U["wuqu"] and p[1] in U["wuqu"])
    rnd, rnd_all = rand_pairs(S, 1312), rand_pairs(S_all, 1312)
    out = {"mafahim": len(syn), "juthur_maqbula": len({r["jidhr"] for r in rows}), "azwaj": len(pairs),
           "S": len(S), "S_wuqu_kull": len(S_all), "mawlid": "random.Random(1312) للعشوائيّ، numpy default_rng(1313) لإعادة الاعتيان"}
    for name_l, f in lv.items():
        res, H, B = {}, {}, {}
        for u in ("wuqu", "jins"):
            H[u] = np.array([bool(f(U[u], a) & f(U[u], b)) for a, b in S])
            B[u] = sum(bool(f(U[u], a) & f(U[u], b)) for a, b in rnd) / len(rnd)
            k = int(H[u].sum())
            res[u] = {"P": round(100 * k / len(S), 2), "wilson95": wilson(k, len(S)), "B": round(100 * B[u], 2),
                      "lift": round(k / len(S) / B[u], 3)}
        rng = np.random.default_rng(1313)
        diffs = []
        for _ in range(1000):
            ix = rng.integers(0, len(S), len(S))
            diffs.append(H["jins"][ix].mean() / B["jins"] - H["wuqu"][ix].mean() / B["wuqu"])
        lo, hi = np.percentile(diffs, [2.5, 97.5])
        res["farq_alrafc"] = {"jins_minus_wuqu": round(res["jins"]["lift"] - res["wuqu"]["lift"], 3),
                              "ci95": [round(float(lo), 3), round(float(hi), 3)], "hukm": bool(lo > 0)}
        k_all = sum(bool(f(U["wuqu"], a) & f(U["wuqu"], b)) for a, b in S_all)
        b_all = sum(bool(f(U["wuqu"], a) & f(U["wuqu"], b)) for a, b in rnd_all) / len(rnd_all)
        res["wuqu_kull"] = {"P": round(100 * k_all / len(S_all), 2), "B": round(100 * b_all, 2),
                            "lift": round(k_all / len(S_all) / b_all, 3)}
        res["bi_naw_alkalima"] = {}
        for p_ in ("n", "v", "a", "r"):
            idx = [i for i, pr in enumerate(S) if p_ in pairs[pr]]
            if idx:
                res["bi_naw_alkalima"][p_] = {"n": len(idx), **{u: round(float(H[u][idx].mean()) / B[u], 3) for u in ("wuqu", "jins")}}
        out[name_l] = res
    return out


def silsila(ab: dict[int, int], n: int, fuel: int = 64) -> list[int]:
    """مرآةُ `silsila` في Lean: العقدةُ ثمّ سلالةُ أبيها إلى الصفر."""
    out = []
    while n and fuel:
        out.append(n)
        n, fuel = ab[n], fuel - 1
    return out


def measure_shajara(name: str, man: dict, muda: A.Muda) -> dict:
    """اتّساقُ عُقَد المودَع على أجناس WordNet وقرابته القريبة (`PREREG_shajara.md`)."""
    rows = R.read_tsv(f"{R.BASE}/{name}/{man['jadwal']}")
    raqm = {r["mafhum"]: int(r["raqm"]) for r in rows}
    ab = {int(r["raqm"]): int(r["ab"]) for r in rows}
    lexn = {int(r["raqm"]): r["lexname"] for r in rows}
    link = R.manifest(man["rabt"])
    concepts: dict[str, set[int]] = defaultdict(set)
    for r in R.read_tsv(f"{R.BASE}/{man['rabt']}/{link['jadwal']}"):
        if r["qubul"] == "maqbul" and r["naw_kalima"] in ("n", "v") and r["mafhum"] in raqm:
            concepts[r["jidhr"]].add(raqm[r["mafhum"]])
    L1 = {j: {lexn[c] for c in cs} for j, cs in concepts.items()}
    L2 = {j: {a for c in cs for a in silsila(ab, c)[:3]} for j, cs in concepts.items()}
    out = {"juthur_marbuta": len(concepts)}
    for u in man["udwiyyat"]:
        M = muda.udwiyya(u)
        byn: dict[int, list[str]] = defaultdict(list)
        for j, ns in M.items():
            if j in concepts:
                for n in ns:
                    byn[n].append(j)
        pairs = set()
        for n, js in byn.items():
            for a, b in combinations(sorted(set(js)), 2):
                pairs.add((a, b))
        pairs = sorted(pairs)
        pool = [r for p in pairs for r in p]
        rng, rnd = random.Random(1314), []
        while len(rnd) < 200_000:
            a, b = rng.choice(pool), rng.choice(pool)
            if a != b:
                rnd.append((a, b))
        res = {"azwaj": len(pairs), "juthur": len(set(pool))}
        for lvl, F in (("jins_wordnet", L1), ("qaraba", L2)):
            k = sum(1 for a, b in pairs if F[a] & F[b])
            B = sum(1 for a, b in rnd if F[a] & F[b]) / len(rnd)
            lo, hi = wilson(k, len(pairs))
            res[lvl] = {"P": round(100 * k / len(pairs), 2), "wilson95": (lo, hi), "B": round(100 * B, 2),
                        "lift": round(k / len(pairs) / B, 3), "lift95": (round(lo / 100 / B, 3), round(hi / 100 / B, 3))}
        if u == "jins":
            desc = []
            for n, js in byn.items():
                js = sorted(set(js))
                if len(js) >= 5:
                    c = Counter(x for j in js for x in sorted(L1[j]))
                    top, cnt = sorted(c.items(), key=lambda kv: (-kv[1], kv[0]))[0]   # التعادلُ بالاسم، لا بترتيب المجموعة
                    desc.append((n, muda.unwan[n][:40], len(js), top, round(cnt / len(js), 3)))
            res["wasf_aluqad"] = sorted(desc, key=lambda x: -x[2])[:40]
            res["wasf_aluqad_adad"] = len(desc)
        out[u] = res
    if "jins" in out and "wuqu" in out:          # الحكمُ حيث قيست العضويّتان معًا
        for lvl in ("jins_wordnet", "qaraba"):
            out[f"hukm_{lvl}"] = bool(out["jins"][lvl]["lift95"][0] > out["wuqu"][lvl]["lift95"][1])
    return out


MEASURES = {"mafatih": measure_mafatih, "mafahim": measure_mafahim, "shajara": measure_shajara}


def main():
    muda = A.Muda()
    res = {}
    for name in R.references():
        man = R.manifest(name)
        res[name] = {"naw": man["naw"], **MEASURES[man["naw"]](name, man, muda)}
    json.dump(res, open("/home/claude/awzan13/qiyas.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps(res, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
