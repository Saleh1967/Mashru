"""استكشافيٌّ بعد اختبار v2 — غيرُ مسجَّل: التوافيقُ المرخَّصة بين العدّ المباشر والوزن الموروث."""
import json
from collections import Counter, defaultdict
import awzan as A
law, free = A.Law(), A.FreeLaw(); sense = A.Sense(law)
verses, _ = A.load_blocks()
tok = defaultdict(list)
for b, v in verses:
    for w in v.split():
        if sense.is_word(w): tok[A.split_of(b)].append(w)
def events(words):
    c = Counter()
    for w in words:
        g = sense.read(w)[0]
        if g is None or not law.licensed(g): continue
        q = 0
        for a in g:
            c[(law.kappa(q), a)] += 1; q = law.step(q, a)
    return c
tr, te = events(tok["train"]), events(tok["test"])
lic = {(k, a) for k in range(law.n_classes) if k != law.dead_class
       for a in range(116) if law.allowed(law.T and json.load(open(A.CLASSES_PATH))["rep"][k], a)}
print("licensed (class,cell) combos:", len(lic))
direct = {x for x in lic if tr[x] > 0}
print("direct evidence in train:", len(direct), " inherited-only:", len(lic - direct))
te_total = sum(te.values()); te_inh = sum(n for x, n in te.items() if x not in direct)
print("test events:", te_total, " on inherited-only combos:", te_inh, f"({te_inh/te_total:.5f})")
print("test combos never seen in train:", sorted(x for x in te if x not in direct)[:12])
m_law, m_free = A.FiberedWB(law, 2), A.FiberedWB(free, 2)
tl = [sense.read(w)[0] for w in tok["train"]]; tl = [g for g in tl if g is not None and law.licensed(g)]
m_law.fit(tl); m_free.fit(tl)
bad = sum(1 for w in tok["test"] if sense.read(w)[0] is not None and
          not law.licensed(A.decode(m_free, [x // 4 for x in sense.read(w)[0]])[0]))
print("nolaw_d2 unlicensed outputs on test:", bad)
