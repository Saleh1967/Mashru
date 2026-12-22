import csv, sys, itertools, collections
sys.path.insert(0, "/home/claude/saleh1967/alghanem")
from gate import api
rows = list(csv.DictReader(open("/tmp/masaq_in/MASAQ.csv", encoding="utf-8-sig", newline="")))
groups = [list(g) for _, g in itertools.groupby(rows, key=lambda r: (r["Sura_No"], r["Verse_No"], r["Column5"], r["Word"]))]
g = api.gate()
rej = collections.Counter(); ex = collections.defaultdict(list)
for grp in groups:
    W = grp[0]["Word"]; r = g.enter(W.encode())
    if not isinstance(r, api.Certificate):
        rej[(r.status,) + tuple(r.reasons)] += 1
        if len(ex[(r.status,) + tuple(r.reasons)]) < 6: ex[(r.status,) + tuple(r.reasons)].append(W)
for k, n in rej.most_common(6): print(n, k, ex[k])
roots = list(csv.DictReader(open("/home/claude/saleh1967/alghanem/corpora/qac/qac-roots.tsv", encoding="utf-8"), delimiter="\t"))
P = "/home/claude/saleh1967/alghanem/corpora/quran-simple-enhanced.txt"
verses = [l for l in open(P, encoding="utf-8").read().split("\n") if l.strip()]
ok_all = 0
for r in roots:
    toks = verses[int(r["line"]) - 1].split(); p = int(r["pos"]) - 1
    if p < len(toks) and toks[p] == r["word"]: ok_all += 1
print("pos counting all tokens incl. markers:", ok_all, "of", len(roots))
for r in roots[100:104]: print(r)
