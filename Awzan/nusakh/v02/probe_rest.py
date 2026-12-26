import sys, collections, unicodedata
sys.path.insert(0, "/home/claude/saleh1967/alghanem")
from gate import api
P = "/home/claude/saleh1967/alghanem/corpora/quran-simple-enhanced.txt"
verses = [l for l in open(P, encoding="utf-8").read().split("\n") if l.strip()]
toks = [w for v in verses for w in v.split()]
g = api.gate()
cache = {}
kinds = collections.Counter(); examples = collections.defaultdict(collections.Counter)
for w in toks:
    if w not in cache: cache[w] = g.enter(w.encode())
    r = cache[w]
    if isinstance(r, api.Certificate): kinds["CERT"] += 1; continue
    letters = [c for c in w if "ء" <= c <= "ي"]
    if not letters: k = "MARK_ONLY"
    elif r.status == "DEFER" and "UNVOCALIZED_WORD_IS_NEVER_GUESSED" in r.reasons: k = "LETTERS_NO_MARKS"
    else: k = r.status + ":" + ",".join(r.reasons)
    kinds[k] += 1; examples[k][w] += 1
print(kinds)
for k, c in examples.items(): print(k, c.most_common(20))
