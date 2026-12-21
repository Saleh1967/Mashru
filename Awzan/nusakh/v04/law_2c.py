"""جانبُ القانون لطبقة 2c: cvc = cv + ساكنٌ غيرُ مدّ حركتها، cvvc = cvv + ساكن. مرآةٌ لـ AwzanMaqati2c.lean."""
import json, hashlib, itertools, random
LAW = "/home/claude/sonaiso/nabt/src/nabt/data/law.json"
assert hashlib.sha256(open(LAW, "rb").read()).hexdigest() == "14e32ae208ac5ed2f754e83506e72133d0962756ef0c944d12370746febddcdd"
law = json.load(open(LAW)); T = [[e[0] for e in r] for r in law["transitions"]]; CAR = law["carriers"]
cert = json.load(open("/home/claude/awzan/qanun_classes.json"))
kap, rep, dead, K = cert["cls_table"], cert["rep"], cert["dead_class"], cert["classes"]
H = "َُِْ"
name = lambda u: "".join(CAR[a // 4] + H[a % 4] for a in u)

def run(q, u):
    for a in u: q = T[q][a]
    return q
def act(u): return tuple(kap[run(rep[k], u)] for k in range(K))
def licensed(u): return any(k != dead and v != dead for k, v in enumerate(act(u)))
MADD = {0: 3, 1: 4 * 26 + 3, 2: 4 * 27 + 3}
cv = [a for a in range(116) if a % 4 < 3 and licensed([a])]            # 84
sak = [b for b in range(116) if b % 4 == 3]                                 # 29
cvv = [[a, MADD[a % 4]] for a in cv]
assert all(licensed(u) for u in cvv) and len(cvv) == 84

cvc_c = [[a, b] for a in cv for b in sak if b != MADD[a % 4]]
cvc_l = [u for u in cvc_c if licensed(u)]
cvvc_c = [u + [b] for u in cvv for b in sak]
cvvc_l = [u for u in cvvc_c if licensed(u)]

def dom(c):   # أين تُقبل بدايةُ المقطع بحاملٍ c (بالفتحة)
    return tuple(k != dead and kap[T[rep[k]][4 * c]] != dead for k in range(K))
def mk(c, t): return tuple(t if d else dead for d in dom(c))
coda_cvc = lambda b: kap[T[1][b]]        # صنفُ الإقفال: من «بعد فتحة» إلى الساكن
coda_cvvc = lambda b: kap[T[4][b]]       # من «بعد مدّ» إلى الساكن
sig_cvc = lambda u: (u[0] // 4, coda_cvc(u[1]))
sig_cvvc = lambda u: (u[0] // 4, coda_cvvc(u[2]))

res = {}
for nm, C, Lc, sig, tgt in (("cvc", cvc_c, cvc_l, sig_cvc, lambda u: coda_cvc(u[1])),
                             ("cvvc", cvvc_c, cvvc_l, sig_cvvc, lambda u: coda_cvvc(u[2]))):
    forb = [u for u in C if u not in Lc]
    acts = {}
    for u in Lc: acts.setdefault(act(u), []).append(u)
    sigs = {}
    for u in Lc: sigs.setdefault(sig(u), []).append(u)
    assert all(act(u) == mk(u[0] // 4, tgt(u)) for u in Lc), nm          # الفعلُ = mk(حامل البداية، صنف الإقفال)
    iff = all((act(u) == act(v)) == (sig(u) == sig(v)) for g in sigs.values() for u in g[:1] for h in sigs.values() for v in h[:1])
    print(nm, "candidates", len(C), "licensed", len(Lc), "forbidden", len(forb),
          "| forbidden codas:", sorted({name([u[-1]]) for u in forb}), "vowels:", sorted({u[0] % 4 for u in forb}),
          "| actions", len(acts), "signatures", len(sigs), "act==sig classes:", iff,
          "| onset carriers", len({s[0] for s in sigs}), "coda classes", len({s[1] for s in sigs}))
    res[nm] = {"candidates": len(C), "licensed": Lc, "forbidden": forb, "classes": len(acts),
               "sig_classes": sorted(sigs), "coda_class_of": {}}

# صنفُ الإقفال لكلّ ساكن (غير الألف) في cvc: أيّها تشترك؟
codas = [b for b in sak if b != 3]
grp = {}
for b in codas: grp.setdefault(coda_cvc(b), []).append(CAR[b // 4])
print("cvc coda classes:", len(grp), [g for g in grp.values() if len(g) > 1], "singletons:", sum(len(g) == 1 for g in grp.values()))
assert len({coda_cvvc(b) for b in codas}) == 28

# جدولُ التوفيق: بعد المقطع (صنفُ نهايته) أيُّ حامل بداية يُقبل؟ ومستقلٌّ عن حركة البداية؟
onsets = [c for c in range(29) if c != 0]
def allowed(t, c, v=0): return kap[T[rep[t]][4 * c + v]] != dead
for t in set(kap[s] for s in (1, 2, 3, 4)) | set(grp) | {coda_cvvc(b) for b in codas}:
    assert all(allowed(t, c, 0) == allowed(t, c, 1) == allowed(t, c, 2) for c in onsets)
open_ok = all(allowed(kap[s], c) for s in (1, 2, 3, 4) for c in onsets)
cvc_forb = sorted((CAR[b // 4], CAR[c]) for b in codas for c in onsets if not allowed(coda_cvc(b), c))
cvvc_ok = all(allowed(coda_cvvc(b), c) == (b // 4 == c) for b in codas for c in onsets)
print("after open syllable (cv/cvv) every onset allowed:", open_ok)
print("after cvc forbidden (coda, onset) pairs:", len(cvc_forb), cvc_forb)
print("after cvvc only the same carrier (gemination):", cvvc_ok)

# فعلُ التركيب تركيبُ الفعلين (فحصٌ على عيّنة)
random.seed(7)
pool = cv and [[a] for a in range(116)] + cvc_l[:200] + cvvc_l[:200]
for _ in range(3000):
    u, w = random.choice(pool), random.choice(pool)
    au, aw = act(u), act(w)
    assert act(u + w) == tuple(aw[x] for x in au)
print("act(u++w) = act(w)∘act(u) on 3000 sampled pairs: ok")
json.dump({"cvc": res["cvc"], "cvvc": res["cvvc"], "cvc_forbidden_junctions": cvc_forb,
           "coda_groups": list(grp.values())}, open("law_2c.json", "w"), ensure_ascii=False)
