"""جانبُ القانون للطبقتين: أفعالُ الوحدات على أصناف أصغر آلة (54)."""
import json, hashlib
LAW = "/home/claude/sonaiso/nabt/src/nabt/data/law.json"
assert hashlib.sha256(open(LAW, "rb").read()).hexdigest() == "14e32ae208ac5ed2f754e83506e72133d0962756ef0c944d12370746febddcdd"
law = json.load(open(LAW)); T = [[e[0] for e in r] for r in law["transitions"]]; CAR = law["carriers"]
cert = json.load(open("/home/claude/awzan/qanun_classes.json"))
kap, rep, dead, K = cert["cls_table"], cert["rep"], cert["dead_class"], cert["classes"]
H = "َُِْ"
def run(q, u):
    for a in u: q = T[q][a]
    return q
def act(u):  # فعلُ الوحدة على الأصناف: صنفُ الحالة بعدها من ممثّل كلّ صنف
    return tuple(kap[run(rep[k], u)] for k in range(K))
DEADV = tuple(dead for _ in range(K))
def licensed(u):  # عاملٌ مرخَّص: من صنفٍ حيٍّ ما إلى صنفٍ حيّ
    return any(k != dead and v != dead for k, v in enumerate(act(u)))
cells = list(range(116))
L1 = [a for a in cells if licensed([a])]
acts1 = {}
for a in L1: acts1.setdefault(act([a]), []).append(a)
name = lambda a: CAR[a // 4] + H[a % 4]
print("level1 licensable:", len(L1), "distinct law-actions N1:", len(acts1))
big = sorted(acts1.values(), key=len, reverse=True)
print("largest classes:", [[name(a) for a in g] for g in big[:6]])
print("class sizes:", sorted((len(g) for g in big), reverse=True))
MADD = {0: 4 * CAR.index("ا") + 3, 1: 4 * CAR.index("و") + 3, 2: 4 * CAR.index("ي") + 3}
cands = [(a, MADD[a % 4]) for a in cells if a % 4 < 3]
lic2 = [u for u in cands if licensed(list(u))]
print("CVV candidates:", len(cands), "licensed:", len(lic2), "forbidden:", [name(a) + name(m) for a, m in cands if (a, m) not in lic2])
acts2 = {}
for u in lic2: acts2.setdefault(act(list(u)), []).append(u)
print("CVV distinct law-actions N2:", len(acts2), "sizes:", sorted((len(g) for g in acts2.values()), reverse=True))
# التوريث: صنفُ cvv دالّةٌ في (صنف cv، المدّ)؟
cls1 = {a: i for i, g in enumerate(acts1.values()) for a in g}
f = {}
ok = True
for a, m in lic2:
    key = (cls1[a], m); v = act([a, m])
    if key in f and f[key] != v: ok = False
    f[key] = v
print("CVV class is a function of (CV class, madd):", ok)
json.dump({"L1": L1, "classes1": [g for g in acts1.values()], "cvv_candidates": cands, "cvv_licensed": lic2,
           "classes2": [g for g in acts2.values()]}, open("law_levels.json", "w"))
