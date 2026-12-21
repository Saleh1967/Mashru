import sys, time, collections
sys.path.insert(0, "/home/claude/saleh1967/alghanem")
t0 = time.time()
from gate import api
P = "/home/claude/saleh1967/alghanem/corpora/quran-simple-enhanced.txt"
verses = [l for l in open(P, encoding="utf-8").read().split("\n") if l.strip()]
toks = [w for v in verses for w in v.split()]
forms = collections.Counter(toks)
g = api.gate(); print("gate built in", round(time.time()-t0,1), "s")
res = {}
for f in forms:
    r = g.enter(f.encode("utf-8"))
    res[f] = r
st = collections.Counter(); reasons = collections.Counter(); tokst = collections.Counter()
for f, r in res.items():
    k = "CERT" if isinstance(r, api.Certificate) else r.status
    st[k] += 1; tokst[k] += forms[f]
    if not isinstance(r, api.Certificate):
        for x in r.reasons: reasons[x] += forms[f]
print("forms", st, "\ntokens", tokst, "total tokens", len(toks))
print("refusal reasons (tokens):", reasons.most_common(12))
for w in ["الْحَمْدُ", "الصَّلَاةَ", "مُوسَى", "وَالْكِتَابِ", "اهْدِنَا", "أُولَئِكَ", "يُؤْمِنُونَ", "ۚ"]:
    r = g.enter(w.encode()); print(w, (r.atoms if isinstance(r, api.Certificate) else (r.status, r.reasons)), getattr(r, "residue", None))
print("total", round(time.time()-t0,1), "s")
