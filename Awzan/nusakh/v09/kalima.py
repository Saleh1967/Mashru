"""دالّةُ اللفظ بمعيار الشخصية ج3 (السطر 374 من المودَع): ما لا يستقلّ بمعناه حرف؛ وما استقلّ فإن دلّ بهيئته على أحد
الأزمنة الثلاثة فهو فعل، وإلّا فاسم. الهيئةُ هنا قالبُ الطيّ (tayy)، والمرجعُ وسومُ QAC على قسمٍ محجوب (آياتٌ رقمُها ≡ 0 mod 5)."""
import gzip, hashlib, json, re, sys
from collections import Counter, defaultdict
sys.path.insert(0, "/home/claude/awzan8")
import tayy as T

ISM = {"N", "PN", "ADJ", "IMPN", "PRON", "DEM", "REL", "T", "LOC"}
CLS = lambda tag: "فعل" if tag == "V" else "اسم" if tag in ISM else "مقطّعة" if tag == "INL" else "حرف"


def stems():
    raw = gzip.decompress(open(T.QAC, "rb").read())
    if hashlib.sha256(raw).hexdigest() != T.QAC_SHA:
        raise SystemExit("QAC_SEAL_BROKEN")
    out = []
    for ln in raw.decode("utf-8").splitlines():
        p = ln.split("\t")
        if len(p) == 4 and p[0].startswith("(") and p[3].startswith("STEM|"):
            s, a, w, _ = map(int, p[0].strip("()").split(":"))
            m = re.search(r"ROOT:([^|]+)", p[3])
            root = tuple(T.car(T.BW[x]) for x in m.group(1) if x in T.BW) if m else None
            asp = next((x for x in ("PERF", "IMPF", "IMPV") if f"|{x}" in p[3]), None)
            cells = T.bw_cells(p[1])
            if cells:
                out.append({"loc": (s, a), "cells": cells, "root": root, "cls": CLS(p[2]), "asp": asp})
    return out


def pattern(x):
    A = T.alignments(x["cells"], x["root"]) if x["root"] else []
    return (A[0], len(x["root"])) if A else None


def main():
    S = stems()
    test = [x for x in S if x["loc"][1] % 5 == 0]
    train = [x for x in S if x["loc"][1] % 5 != 0]
    pc, pa, closed = defaultdict(set), defaultdict(set), defaultdict(set)
    for x in train:
        p = pattern(x)
        if p:
            pc[p].add(x["cls"])
            if x["asp"]:
                pa[p].add(x["asp"])
        else:
            closed[x["cells"]].add(x["cls"])
    by_len = defaultdict(list)
    for p in pc:
        by_len[T.emit_len(p[0])].append(p)
    st = Counter()
    for x in test:
        st["n"] += 1
        # (أ) الطيُّ معطًى (جذرُ QAC): الصنفُ من القالب أو من جرد المغلق
        p = pattern(x)
        cs = pc.get(p) if p else closed.get(x["cells"])
        if not cs:
            st["given:unseen"] += 1
        else:
            st["given:contains"] += x["cls"] in cs
            st["given:unique_right"] += cs == {x["cls"]}
            st["given:ambiguous"] += len(cs) > 1
        if x["asp"] and p:
            asp = pa.get(p)
            st["time:n"] += 1
            st["time:unique_right"] += asp == {x["asp"]}
            st["time:contains"] += bool(asp) and x["asp"] in asp
        # (ب) من الصيغة وحدها: ليفُ الطيّ على جرد القوالب ∪ جردُ المغلق
        fib = set(closed.get(x["cells"], set()))
        for q in by_len.get(len(x["cells"]), ()):
            if T.unfold(x["cells"], q[0], q[1]):
                fib |= pc[q]
        if not fib:
            st["form:empty"] += 1
        else:
            st["form:contains"] += x["cls"] in fib
            st["form:unique_right"] += fib == {x["cls"]}
            st["form:ambiguous"] += len(fib) > 1
    st["train_patterns"], st["train_closed_forms"] = len(pc), len(closed)
    json.dump(dict(st), open("kalima.json", "w"), ensure_ascii=False, indent=1)
    n = st["n"]
    print(json.dumps(dict(st), ensure_ascii=False))
    for k in ("given:contains", "given:unique_right", "given:ambiguous", "given:unseen", "form:contains",
              "form:unique_right", "form:ambiguous", "form:empty"):
        print(k, round(100 * st[k] / n, 2))
    print("time", round(100 * st["time:unique_right"] / st["time:n"], 2), round(100 * st["time:contains"] / st["time:n"], 2))


if __name__ == "__main__":
    main()
