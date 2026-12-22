import csv, sys, itertools, collections
sys.path.insert(0, "/home/claude/saleh1967/alghanem")
from gate import api
rows = list(csv.DictReader(open("/tmp/masaq_in/MASAQ.csv", encoding="utf-8-sig", newline="")))
groups = [list(g) for _, g in itertools.groupby(rows, key=lambda r: (r["Sura_No"], r["Verse_No"], r["Column5"], r["Word"]))]
print("MASAQ word groups", len(groups))
roots = {}
for r in csv.DictReader(open("/home/claude/saleh1967/alghanem/corpora/qac/qac-roots.tsv", encoding="utf-8"), delimiter="\t"):
    roots[r["loc"]] = r
g = api.gate()
st = collections.Counter(); same_word = collections.Counter()
for grp in groups:
    W = grp[0]["Word"]; loc = f'{grp[0]["Sura_No"]}:{grp[0]["Verse_No"]}:{grp[0]["Column5"]}'
    r = g.enter(W.encode())
    st["cert" if isinstance(r, api.Certificate) else r.status] += 1
    if loc in roots:
        same_word["root_loc_found"] += 1
        same_word["word_equal" if roots[loc]["word"] == W else "word_differs"] += 1
print(st); print(same_word)
# deposit line/pos semantics
P = "/home/claude/saleh1967/alghanem/corpora/quran-simple-enhanced.txt"
verses = [l for l in open(P, encoding="utf-8").read().split("\n") if l.strip()]
ok = bad = 0
for loc, r in list(roots.items())[:20000]:
    toks = verses[int(r["line"]) - 1].split()
    words = [t for t in toks if not api.is_marker(t)]
    p = int(r["pos"]) - 1
    if p < len(words) and words[p] == r["word"]: ok += 1
    else: bad += 1
print("qac-roots (line,pos) -> deposit word (markers excluded):", ok, bad)
