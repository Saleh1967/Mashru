"""قياسُ التصنيف (`PREREG_v16.md` ب): T1 وصفًا، وT2 حكمًا، وT3 وصفًا.

* **T1**: الألفاظُ والسلالاتُ والأصنافُ في كلّ مرتبة، وتوزيعُ عمق التعيين، لكلّ مصدر (tayy: طيُّ v15، وlane: ما بلغ ل3).
* **T2**: الوحدةُ الألفاظُ المعيَّنة إلى القسم (العمق 2 فأكثر). لكلّ عقدةٍ فيها 5 منها فأكثر نصيبُ القسم الأغلب، والمقيسُ
  المتوسّطُ موزونًا بالألفاظ. وخطُّ الأساس 1,000 تبديلٍ لأقسام الألفاظ على الألفاظ نفسها بالبذرة 1319، وأحجامُ العُقَد ثابتة.
  **RT**: p < 0.01.
* **T3**: القسمُ في الفصيلة للألفاظ المعيَّنة.
"""
from __future__ import annotations

import gzip
import json
import random
import sys
from collections import Counter, defaultdict

sys.path.insert(0, "/home/claude/awzan17")
import tasnif as TS  # noqa: E402

OUT = TS.OUT


def load(src):
    umq, pre = {}, {}
    with gzip.open(f"{OUT}/tasnif/{src}/umq.tsv.gz", "rt", encoding="utf-8") as f:
        next(f)
        for l in f:
            r = l.rstrip("\n").split("\t")
            umq[r[0]] = int(r[2])
            pre[r[0]] = r[3].split(" › ") if r[3] != "-" else []
    return umq, pre


def safa(nodes, lab):
    """النقاءُ الموزون: لكلّ عقدةٍ فيها 5 ألفاظٍ معيَّنةٍ فأكثر نصيبُ القسم الأغلب."""
    num = den = 0
    for ws in nodes.values():
        if len(ws) >= 5:
            c = Counter(lab[w] for w in ws)
            num += c.most_common(1)[0][1]
            den += len(ws)
    return num / den if den else float("nan"), den


def t2(src):
    umq, pre = load(src)
    words = sorted(w for w in umq if umq[w] >= 2)
    lab = {w: tuple(pre[w][:2]) for w in words}
    M = TS.madakhil()
    nodes = defaultdict(list)
    for w in words:
        for n in sorted(set(M[w])):
            nodes[n].append(w)
    P, den = safa(nodes, lab)
    rng, labs, B = random.Random(1319), [lab[w] for w in words], []
    for _ in range(1000):
        rng.shuffle(labs)
        B.append(safa(nodes, dict(zip(words, labs)))[0])
    k = sum(1 for b in B if b >= P)
    mB = sum(B) / len(B)
    return {"alfaz_muayyana": len(words), "uqad_5": sum(1 for ws in nodes.values() if len(ws) >= 5), "wazn": den,
            "P": round(100 * P, 2), "B_mutawassit": round(100 * mB, 2), "B_aqsa": round(100 * max(B), 2),
            "raf": round(P / mB, 3), "p": round((1 + k) / 1001, 5), "RT": bool((1 + k) / 1001 < 0.01)}


def t1(src):
    umq, pre = load(src)
    rows = [l.rstrip("\n").split("\t") for l in open(f"{OUT}/tasnif/{src}/asnaf.tsv", encoding="utf-8")][1:]
    n_sil = 0
    with gzip.open(f"{OUT}/tasnif/{src}/silalat.tsv.gz", "rt", encoding="utf-8") as f:
        next(f)
        for _ in f:
            n_sil += 1
    return {"alfaz": len(umq), "silalat": n_sil,
            "asnaf": {r: sum(1 for x in rows if x[2] == r) for r in TS.RUTAB},
            "umq": dict(sorted(Counter(umq.values()).items())),
            "muayyan_ila": {TS.RUTAB[k]: sum(1 for v in umq.values() if v >= k + 1) for k in range(5)},
            "fiat_almuayyan": dict(Counter(p[0] for p in pre.values() if p).most_common()),
            "aqsam_aldhat": dict(Counter(p[1] for p in pre.values() if len(p) >= 2 and p[0] == "ذات").most_common())}


def t3(src):
    umq, pre = load(src)
    kitab, _ = TS.uqad()
    M = TS.madakhil()
    c = Counter()
    for w, v in umq.items():
        if v >= 2:
            for k in sorted({kitab[n] for n in M[w]}, key=str):
                c[(TS.nass(k), " › ".join(pre[w][:2]))] += 1
    with open(f"{OUT}/tasnif/{src}/T3_fasila_qism.tsv", "w", encoding="utf-8") as f:
        f.write("fasila\tqism\tadad\n")
        for (k, q), n in sorted(c.items(), key=lambda x: (x[0][0], -x[1])):
            f.write(f"{k}\t{q}\t{n}\n")
    return len(c)


def main():
    res = {}
    for src in ("tayy", "lane"):
        res[src] = {"T1": t1(src)}
        n = res[src]["T1"]["muayyan_ila"]["قسم"]
        res[src]["T2"] = t2(src) if n >= 100 else f"لا يُقاس: {n} لفظًا معيَّنًا إلى القسم"
        res[src]["T3_khanat"] = t3(src)
    json.dump(res, open(f"{OUT}/qiyas_tasnif.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps(res, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
