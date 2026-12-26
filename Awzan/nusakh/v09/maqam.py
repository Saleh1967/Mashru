"""مقاييسُ المقام والزمن والأسلوب والقابليّة المشهودة على المصحف (QAC وMASAQ)، مرايا `AwzanJumla`.

* **المقام**: حرفُ المضارعة الأوّل ← ليفُ `maqamOf`، والمرجعُ شخصُ QAC (1، 2، 3).
* **الزمن**: هيئةُ QAC (PERF/IMPF/IMPV) وأداةٌ قبلها في الكلمة نفسها أو التي قبلها (لم، لمّا، لن، السين، سوف) ← `zaman`.
* **الأسلوب**: أدواتُ الإنشاء في جدول العوامل وأوسامُها في QAC؛ تُعدّ الآياتُ التي فيها إنشاء.
* **القابليّةُ المشهودة**: (كتابُ المخصّص لجذر الفاعل، جذرُ فعله) من «فاعل» MASAQ وأقربِ فعلٍ قبله في الآية. شاهدُ
  استعمالٍ (وضع)، لا حكمٌ بالحقيقة."""
import csv, gzip, json, re, sys
from collections import Counter, defaultdict
sys.path.insert(0, "/home/claude/awzan8")
import tayy as T

MAQAM = {28: {1}, 24: {1}, 2: {2, 3}, 27: {3}}
ADAT = {"lam": "madi", "lam~aA": "madi", "lan": "mustaqbal", "sa": "mustaqbal", "sawofa": "mustaqbal"}
INSHA = {"INTG": "الاستفهام", "VOC": "النداء", "PRO": "الطلب", "IMPV": "الطلب", "EXH": "الطلب", "SUR": "التعجّب"}
C = "/home/claude/saleh1967/alghanem/corpora/"


def segs():
    out = []
    for ln in gzip.decompress(open(T.QAC, "rb").read()).decode("utf-8").splitlines():
        p = ln.split("\t")
        if len(p) == 4 and p[0].startswith("("):
            s, a, w, g = map(int, p[0].strip("()").split(":"))
            lem = next((x[4:] for x in p[3].split("|") if x.startswith("LEM:")), "")
            root = (re.search(r"ROOT:([^|]+)", p[3]) or [None, None])[1]
            out.append({"loc": (s, a, w, g), "form": p[1], "tag": p[2], "feat": p[3], "lem": lem, "root": root,
                        "stem": p[3].startswith("STEM")})
    return out


def main():
    S = segs()
    mq, zm, us = Counter(), Counter(), Counter()
    insha_ayat, ayat = set(), set()
    for i, x in enumerate(S):
        ayat.add(x["loc"][:2])
        if x["tag"] in INSHA or (x["tag"] == "V" and "IMPV" in x["feat"]):
            insha_ayat.add(x["loc"][:2]); us[INSHA.get(x["tag"], "الطلب")] += 1
        if not (x["stem"] and x["tag"] == "V"):
            continue
        asp = "IMPF" if "IMPF" in x["feat"] else "PERF" if "PERF" in x["feat"] else "IMPV" if "IMPV" in x["feat"] else None
        if asp == "IMPF":
            cells = T.bw_cells(x["form"])
            pre = cells[0] // 4 if cells else None
            person = re.search(r"\|([123])[MF]?[SDP]", x["feat"])
            if pre in MAQAM and person:
                mq["n"] += 1
                fib = MAQAM[pre]
                mq["contains"] += int(person.group(1)) in fib
                mq["unique"] += len(fib) == 1
        if asp:
            prev = [y for y in S[max(0, i - 4):i] if y["loc"][:2] == x["loc"][:2]]
            adat = next((ADAT[y["lem"]] for y in reversed(prev) if y["lem"] in ADAT and y["tag"] in ("NEG", "FUT")), None)
            zm["n"] += 1
            if asp == "PERF":
                zm["madi_by_hayaa"] += 1
            elif asp == "IMPV":
                zm["mustaqbal_by_hayaa"] += 1
            elif adat:
                zm["mudari_narrowed_" + adat] += 1
            else:
                zm["mudari_hal_or_mustaqbal"] += 1
    # القابليّةُ المشهودة
    memb = {l.split("\t")[0]: l.rstrip("\n").split("\t")[1].split() for l in open(C + "mukhassas/membership.tsv", encoding="utf-8")}
    nodes = {r[0]: r for r in (l.rstrip("\n").split("\t") for l in open(C + "mukhassas/nodes.tsv", encoding="utf-8").read().splitlines()[1:])}
    root_of = {}
    verbs_in_ayah = defaultdict(list)
    for x in S:
        if x["stem"] and x["root"]:
            ar = "".join("ء" if T.BW[c] in "ءا" else T.BW[c] for c in x["root"] if c in T.BW)
            root_of[x["loc"][:3]] = ar
            if x["tag"] == "V":
                verbs_in_ayah[x["loc"][:2]].append((x["loc"][2], ar))
    rd = csv.reader(open(C + "MASAQ.csv", encoding="utf-8-sig"))
    h = next(rd); ix = {k: i for i, k in enumerate(h)}
    cap, qs = Counter(), Counter()
    for r in rd:
        if len(r) < len(h) or r[ix["Syntactic_Role"]] != "فاعل":
            continue
        s, a, w = int(r[ix["Sura_No"]]), int(r[ix["Verse_No"]]), int(r[ix["Column5"]])
        qs["facil"] += 1
        fr = root_of.get((s, a, w))
        vs = [v for v in verbs_in_ayah[(s, a)] if v[0] <= w]
        if not fr or not vs:
            qs["no_root_or_verb"] += 1
            continue
        books = {nodes[n][3] for n in memb.get(fr, []) if n in nodes and nodes[n][3] != "-"}
        if not books:
            qs["no_genus"] += 1
            continue
        qs["with_genus"] += 1
        for b in books:
            cap[(b, vs[-1][1])] += 1
    res = {"maqam": {**mq, "contains_pct": round(100 * mq["contains"] / mq["n"], 2), "unique_pct": round(100 * mq["unique"] / mq["n"], 2)},
           "zaman": dict(zm), "uslub_tokens": dict(us), "ayat": len(ayat), "ayat_with_insha": len(insha_ayat),
           "qabiliyya": {**qs, "pairs": len(cap), "top": [[*k, n] for k, n in cap.most_common(12)]}}
    json.dump(res, open("maqam.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps(res, ensure_ascii=False))


if __name__ == "__main__":
    main()
