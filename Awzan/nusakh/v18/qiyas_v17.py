"""قياسُ v17: T1 وT2 على السلسلة المتّفق عليها، ومحورُ ابن سيده، وعيبُ «أ» المقروءة كسرًا في شهود AR."""
from __future__ import annotations

import csv
import gzip
import json
import random
import sys
from collections import Counter, defaultdict

sys.path.insert(0, "/home/claude/awzan17")
sys.path.insert(0, "/home/claude/awzan18")
import tasnif as TS  # noqa: E402
import qiyas_tasnif as QT  # noqa: E402
import fasl_mashhud as FM  # noqa: E402

OUT = "/home/claude/awzan18"


def load(src):
    umq, pre = {}, {}
    with gzip.open(f"{OUT}/maratib/{src}/umq.tsv.gz", "rt", encoding="utf-8") as f:
        next(f)
        for l in f:
            r = l.rstrip("\n").split("\t")
            umq[r[0]] = int(r[2])
            pre[r[0]] = r[3].split(" › ") if r[3] != "-" else []
    return umq, pre


def t2(src):
    """T2 في v16 بعينه على السلسلة الجديدة: نقاءُ العُقَد بالفئة والقسم، والبذرة 1319."""
    umq, pre = load(src)
    words = sorted(w for w in umq if umq[w] >= 2)
    lab = {w: tuple(pre[w][:2]) for w in words}
    M = TS.madakhil()
    nodes = defaultdict(list)
    for w in words:
        for n in sorted(set(M[w])):
            nodes[n].append(w)
    P, den = QT.safa(nodes, lab)
    rng, labs, B = random.Random(1319), [lab[w] for w in words], []
    for _ in range(1000):
        rng.shuffle(labs)
        B.append(QT.safa(nodes, dict(zip(words, labs)))[0])
    k = sum(1 for b in B if b >= P)
    mB = sum(B) / len(B)
    return {"alfaz_muayyana": len(words), "P": round(100 * P, 2), "B": round(100 * mB, 2),
            "raf": round(P / mB, 3), "p": round((1 + k) / 1001, 5), "RT": bool((1 + k) / 1001 < 0.01)}


def mihwar_ibn_sida(src):
    """المحورُ الموازي: كتاب › عقدة › لفظ. وتعيينُه ما اتّفقت عليه عُقَدُ اللفظ."""
    kitab, _ = TS.uqad()
    M = TS.madakhil()
    umq, _ = load(src)
    c = Counter()
    for w in umq:
        ks = {kitab[n] for n in M[w]}
        ns = set(M[w])
        c[0 if len(ks) != 1 or TS.LA in ks else (2 if len(ns) == 1 else 1)] += 1
    return {"la_kitab_wahid": c[0], "kitab_bila_uqda_wahida": c[1], "uqda_wahida": c[2]}


def ayb_alif_kasra():
    """شهودُ AR التي لا تقوم إلّا بقراءة «أ» في أوّل اللفظ بالكسر (114)، وهل يقوم عليها قلب."""
    rows = list(csv.DictReader(open(f"{OUT}/fasl/mafahim.tsv", encoding="utf-8"), delimiter="\t"))
    lem = defaultdict(list)
    for syn, pos, lafz, kind, raw in FM.RB.awn_lemmas():
        if kind == "lemma":
            lem[syn].append((lafz, raw))
    Q = FM.qawalib()
    bad, qalb = 0, []
    for r in rows:
        if r["ar"] != "معنى":
            continue
        ok = False
        for lafz, raw in lem[r["mafhum"]]:
            jr = FM.jidhr(raw)
            F = FM.RB.alts(lafz)
            if jr is None or F is None:
                continue
            if lafz.startswith("أ"):
                F = [[o for o in F[0] if o != (114,)]] + F[1:]
            for _, p in Q:
                if FM.RB.T.wf(jr, p, len(jr)) and FM.RB.in_product(FM.RB.T.fold(jr, p), F):
                    ok = True
        if not ok:
            bad += 1
            if r["natija"] == "maqlub":
                qalb.append(r["mafhum"])
    return {"shuhud_ar": sum(1 for r in rows if r["ar"] == "معنى"), "la_taqum_illa_bihi": bad, "qalb_alayha": qalb}


def main():
    res = {}
    for src in ("tayy", "lane"):
        res[src] = {"T2": t2(src), "mihwar_ibn_sida": mihwar_ibn_sida(src)}
    res["ayb_alif_kasra"] = ayb_alif_kasra()
    json.dump(res, open(f"{OUT}/qiyas_v17.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps(res, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
