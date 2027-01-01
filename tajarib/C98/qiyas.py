# -*- coding: utf-8 -*-
"""القياسُ مرّةً واحدةً على ما سُجّل مسبقًا (PREREG_C98.md). المخرج: natija_<n>.json."""
import json, sys, numpy as np, warnings, hashlib, os; warnings.filterwarnings("ignore")
from collections import defaultdict, Counter
from sklearn.linear_model import LogisticRegression
from sklearn.neural_network import MLPClassifier
from sklearn.preprocessing import StandardScaler
from sklearn.feature_extraction.text import TfidfVectorizer
from mushtarak import *
SP = os.environ.get("C98_SPLIT", "test"); XN = {"test": "xnli_test", "cal": "xnli_val"}[SP]; DRY = SP != "test"
Z = np.load("awzan_c98.npz"); Q = Qari(Z["qW"].astype(np.float64), Z["qb"], Z["qmu"], Z["qsd"]); QH = float(Z["qhat"])
flat = lambda n: (lambda X: X.reshape(len(X), -1).astype(np.float64))(np.load(f"feat/{n}.npz")["X"])
def wil(k, n, z=1.96):
    if not n: return None
    p = k / n; d = 1 + z * z / n; c = (p + z * z / (2 * n)) / d; h = z / d * (p * (1 - p) / n + z * z / (4 * n * n)) ** .5; return [round(c - h, 4), round(c + h, 4)]
def frac(k, n): return dict(k=int(k), n=int(n), p=round(k / n, 4) if n else None, ci=wil(k, n))
class Cells:
    """القراءةُ مخزَّنةً بمفتاح (المطلوب، الموضوع، الشاهد)"""
    def __init__(s): s.p = {}
    def add(s, keys, name, blind=False):
        """blind: في وضع التجربة تُستبدل القراءةُ بعشوائيٍّ، فتُختبر الشيفرةُ ولا يُرى رقمٌ من مادّة الاختبار"""
        pp = np.random.default_rng(0).dirichlet([.3] * 3, len(keys)) if (blind and DRY) else Q.proba(flat(name)); assert len(pp) == len(keys), name
        for k, p in zip(keys, pp): s.p[tuple(k)] = p
        return s
    def read(s, n, sub, e, gate=True, guard=False):
        if gate and not ittihad(sub, e): return U
        p = s.p[(n, sub, e)]
        if guard and (p >= 1 - QH).sum() != 1: return X_
        return int(p.argmax())
def ev_case(C, c, names, signs, **kw):
    cells = [[C.read(n, c["s"], e, **kw) for e in c["ev"]] for n in names]; return judge(signs, cells) + (cells,)
R = {}
# ---------------- H1 القراءة ----------------
T = rd("pairs_" + SP); y = np.array([x["y"] for x in T]); p = Q.proba(flat("pairs_" + SP)); a = p.argmax(1); ga = np.array([v if ittihad(x["s"], x["ev"]) else U for v, x in zip(a, T)])
kinds = defaultdict(list); 
for x, v, g, t in zip(T, a, ga, y): kinds[x["kind"] + "/" + "PNU"[t]].append((v == t, g == t))
tr = rd("pairs_train"); tx = lambda x: x["span"] + " — " + (x.get("s") or "") + " ## " + x["ev"]
vz = TfidfVectorizer(analyzer="char_wb", ngram_range=(2, 5), min_df=2, sublinear_tf=True); S = vz.fit_transform(map(tx, tr)); Sc = vz.transform(map(tx, rd("pairs_cal"))); yc = [x["y"] for x in rd("pairs_cal")]
sf = max((LogisticRegression(C=c, max_iter=800).fit(S, [x["y"] for x in tr]) for c in (.3, 1, 3, 10)), key=lambda m: m.score(Sc, yc)); sa = sf.predict(vz.transform(map(tx, T)))
import re
NEGW = {"لم", "ليس", "ليست", "عدم", "ما", "لا", "نفى", "بلا"}; UNKW = {"يتضح", "يعرف", "التحقق", "سحبت", "يحسم", "ننتظر", "يثبت", "ألغي", "اختلفت"}
def hand(x):
    w = re.sub(r"[.،]", "", x["ev"]).split(); st = lambda u: re.sub(r"^(وال|ال|و)", "", u)[:4]; o = {st(u) for u in x["span"].split()}; ov = len(o & {st(u) for u in w}) / max(1, len(o))
    n = bool(set(w) & NEGW); k = bool(set(w) & UNKW); m = x["s"] in x["ev"]; return [ov, n, k, m, ov * n, ov * k, ov * m, n * m * ov, k * n]
hm = LogisticRegression(C=10, max_iter=2000).fit([hand(x) for x in tr], [x["y"] for x in tr]); ha = hm.predict([hand(x) for x in T])
uns = {tuple(x) for x in json.load(open("maddah/manifest.json"))["test_reqs_with_unseen_head"]}; un = np.array([(x["f"], x["req"]) in uns for x in T])
if os.path.exists("feat/kham.npz") and not DRY: zk = np.load("feat/kham.npz"); kh = (zk["s"] - zk["mu"]).argmax(1); khs = dict(chosen=json.load(open("feat/kham_cal.json"))["chosen"], test=frac((kh == y).sum(), len(y)), by_class=[round(float((kh == y)[y == k].mean()), 4) for k in range(3)])
else: khs = None
g1 = p >= 1 - QH; one = g1.sum(1) == 1
R["conformal"] = dict(qhat=QH, covered=frac(int(g1[np.arange(len(y)), y].sum()), len(y)), read=frac(one.sum(), len(y)), right_when_read=frac(int((a == y)[one].sum()), int(one.sum())))
R["H1"] = dict(untrained_jais=khs, jais=frac((a == y).sum(), len(y)), with_subject_rule=frac((ga == y).sum(), len(y)), surface_tfidf=frac((sa == y).sum(), len(y)), hand_features=frac((ha == y).sum(), len(y)), unseen_verb=frac((a == y)[un].sum(), un.sum()),
               by_kind={k: dict(n=len(v), jais=round(np.mean([i for i, _ in v]), 4), with_rule=round(np.mean([j for _, j in v]), 4)) for k, v in sorted(kinds.items())},
               hand_by_kind={k: round(float(np.mean([ha[i] == y[i] for i, x in enumerate(T) if x["kind"] + "/" + "PNU"[y[i]] == k])), 4) for k in sorted(kinds)},
               confusion=[[int(((y == i) & (a == j)).sum()) for j in range(3)] for i in range(3)])
# ---------------- القضايا ----------------
C = Cells().add(json.load(open("feat/case_keys.json")), "cases")
if os.path.exists("feat/cases2.npz"): C.add(json.load(open("feat/case2_keys.json")), "cases2")
pred = json.load(open("feat/pred_names.json")); G = rd("cases_" + SP); n = len(G)
def endto(mode, **kw):
    out = []
    for c, r in zip(G, pred[SP]):
        nm, sg = (c["names"], c["signs"]) if mode == "given" else ([x[0] for x in r], [x[1] for x in r])
        if not nm: out.append((c, None, [], [], [])); continue
        v, mis, rej, con, cells = ev_case(C, c, nm, sg, **kw)
        if any(X_ in row for row in cells): v = "unread"
        out.append((c, v, [nm[i] for i in mis], nm, cells))
    return out
def summ(o):
    ne = [x for x in o if x[0]["verdict"] != "eligible"]; ms = [x for x in o if x[0]["verdict"] == "missing"]; d = [x for x in o if x[1] not in (None, "unread")]
    gm = lambda c: [c["names"][i] for i in c["missing"]]
    return dict(verdict=frac(sum(x[1] == x[0]["verdict"] for x in o), len(o)), missing_named=frac(sum(x[1] == "missing" and sorted(x[2]) == sorted(gm(x[0])) for x in ms), len(ms)), missing_said=frac(sum(x[1] == "missing" for x in ms), len(ms)),
                false_license=frac(sum(x[1] == "eligible" for x in ne), len(ne)), decided=frac(len(d), len(o)), right_when_decided=frac(sum(x[1] == x[0]["verdict"] for x in d), len(d)),
                confusion={g: dict(Counter(x[1] for x in o if x[0]["verdict"] == g)) for g in ("eligible", "missing", "blocked", "conflict")})
raw = endto("raw"); given = endto("given")
R["bounds"] = dict(rules_exact=None, cases_exact=frac(sum([tuple(z) for z in r] == list(zip(c["names"], c["signs"])) for c, r in zip(G, pred[SP])), n))
z = np.load(f"feat/rules_{SP}.npz"); H = Qari(Z["hW"].astype(np.float64), Z["hb"], Z["hmu"], Z["hsd"]); L = np.log(H.proba(z["X"].astype(np.float64)) + 1e-12); o = 0; ok = defaultdict(list)
for r, m in zip(rd("rules_" + SP), z["L"]): ok[r["ho"]].append(names_of(r["text"], viterbi(L[o:o + m])) == [(r["text"][i:j], g) for i, j, g in r["spans"]]); o += m
R["bounds"]["rules_exact"] = dict(seen_templates=frac(sum(ok[False]), len(ok[False])), unseen_templates=frac(sum(ok[True]), len(ok[True])))
R["transparent_raw"] = summ(raw); R["transparent_given_bounds"] = summ(given); R["transparent_raw_no_subject_rule"] = summ(endto("raw", gate=False)); R["transparent_raw_guarded"] = summ(endto("raw", guard=True)); R["transparent_given_guarded"] = summ(endto("given", guard=True))
# ---------------- الرأسُ المباشر المعتم ----------------
VS = ["eligible", "missing", "blocked", "conflict"]; Ct = rd("cases_train"); Cc = rd("cases_cal"); sc = StandardScaler().fit(flat("whole_train")); A, B, D = (sc.transform(flat("whole_" + s)) for s in ("train", "cal", SP))
yv = lambda K: np.array([VS.index(c["verdict"]) for c in K]); ym = lambda K: np.array([[int(i in c["missing"]) for i in range(3)] for c in K])
def direct(mk, name):
    m = mk().fit(A, yv(Ct)); pv = m.predict(D); mm = [mk().fit(A, ym(Ct)[:, i]).predict(D) for i in range(3)]; g = yv(G); ne = g != 0; ms = g == 1
    ex = np.array([[i for i in range(3) if mm[i][k]] == c["missing"] for k, c in enumerate(G)])
    return dict(name=name, cal=round(float((m.predict(B) == yv(Cc)).mean()), 4), train=round(float((m.predict(A) == yv(Ct)).mean()), 4), verdict=frac((pv == g).sum(), len(g)), missing_named=frac(((pv == 1) & ex & ms).sum(), ms.sum()), false_license=frac(((pv == 0) & ne).sum(), ne.sum()))
lin = max((direct(lambda c=c: LogisticRegression(C=c, max_iter=1500), f"خطّيّ C={c}") for c in (1e-4, 1e-3, 1e-2, 1e-1)), key=lambda r: r["cal"])
mlp = [direct(lambda s=s: MLPClassifier((256,), alpha=1e-2, early_stopping=True, max_iter=300, random_state=s), f"MLP-256 بذرة {s}") for s in (1729, 2718, 3141)]
R["direct"] = dict(linear=lin, mlp=mlp); bestd = max([lin] + mlp, key=lambda r: r["verdict"]["k"])
# ---------------- H5 السحب والردّ ----------------
k0 = [tuple(x) for x in json.load(open("feat/radd_keys.json"))] if not DRY else sorted({(n_, c["s"], e) for c in G if c["verdict"] == "eligible" for n_ in c["names"] for e in c["ev"]}); p1 = np.array([C.p[k] for k in k0]); p2 = Q.proba(flat("radd")) if not DRY else p1.copy(); C2 = Cells(); C2.p = dict(zip(k0, p2))
lic = [x for x in given if x[1] == "eligible" and x[0]["verdict"] == "eligible"]; w = [0, 0, 0, 0]
for c, v, _, nm, cells in lic:
    for j, e in enumerate(c["ev"]):
        rest = [k for k in range(len(c["ev"])) if k != j]; sub = [[r[k] for k in rest] for r in cells]; sup = {1: P, -1: N}
        only = [i for i, (g, r) in enumerate(zip(c["signs"], cells)) if r[j] == sup[g] and not any(r[k] == sup[g] for k in rest)]
        vv, mis, *_ = judge(c["signs"], sub); w[0] += 1; w[1] += (mis == only) and (vv == ("missing" if only else "eligible")); w[3] += bool(only)
    r2 = ev_case(C2, c, c["names"], c["signs"]); w[2] += r2[0] == v and r2[4] == cells          # الردّ: قراءةٌ ثانيةٌ للشواهد كلِّها بترتيبٍ ودفعاتٍ أخرى
R["H5"] = dict(withdrawals=w[0], named_as_expected=w[1], restored=w[2], withdrawals_of_only_witness=w[3], licensed_cases=len(lic), reread_cells=len(k0), reread_same=int((p1.argmax(1) == p2.argmax(1)).sum()), max_prob_drift=float(abs(p1 - p2).max()))
# ---------------- H6 C0 ----------------
K = Cells().add(json.load(open("feat/c0_keys.json")), "c0", True); R["H6"] = {}
for s in ("train", "dev"):
    rows = []; roles = 0
    for c in rd("c0_" + s): c = dict(c, s=None); v, mis, rej, con, cells = ev_case(K, c, c["names"], c["signs"], gate=False); rows.append((c, v, mis)); 
    f = lambda a, b=None: sum(1 for c, v, _ in rows if c["verdict"] == a and (b is None or v == b))
    R["H6"][s] = dict(status=frac(sum(v == c["verdict"] for c, v, _ in rows), len(rows)), missing_said=frac(f("missing", "missing"), f("missing")), missing_role_named=frac(sum(c["verdict"] == "missing" and v == "missing" and m == c["missing"] for c, v, m in rows), f("missing")),
                      M1a=f("missing", "eligible"), M1b=f("blocked", "eligible") + f("conflict", "eligible"), M4=f("eligible", "eligible"), confusion={g: dict(Counter(v for c, v, _ in rows if c["verdict"] == g)) for g in VS})
# ---------------- H7 سند ----------------
K = Cells().add(json.load(open("feat/sanad_keys.json")), "sanad", True); rows = []
for x, r in zip(rd("sanad45"), pred["sanad"]):
    if not r: rows.append((x, None, r, [])); continue
    c = dict(x, s=None); v, mis, rej, con, cells = ev_case(K, c, [z[0] for z in r], [z[1] for z in r], gate=False); rows.append((x, v, r, cells))
tri = defaultdict(list); [tri[x["group"]].append(v == x["verdict"]) for x, v, _, _ in rows]
R["H7"] = dict(correct=frac(sum(v == x["verdict"] for x, v, _, _ in rows), 45), triples=sum(all(v) for v in tri.values()), per_class={g: sum(v == g for x, v, _, _ in rows if x["verdict"] == g) for g in VS[:3]}, false_sufficient=sum(v == "eligible" for x, v, _, _ in rows if x["verdict"] != "eligible"), no_bounds=sum(v is None for _, v, _, _ in rows),
               rows=[dict(text=x["rule"] + " " + x["ev"][0], gold=x["verdict"], pred=v, names=r, reading=[NAMES[c[0]] for c in cells]) for x, v, r, cells in rows])
# ---------------- H8 XNLI ----------------
X = rd(XN); yx = np.array([x["y"] for x in X]); px = Q.proba(flat(XN)).argmax(1); nt = rd("nli_train"); v2 = TfidfVectorizer(analyzer="char_wb", ngram_range=(2, 4), min_df=2, sublinear_tf=True); m2 = LogisticRegression(C=1, max_iter=800).fit(v2.fit_transform(map(tx, nt)), [x["y"] for x in nt])
R["H8"] = dict(jais=frac((px == yx).sum(), len(yx)), surface=frac((m2.predict(v2.transform(map(tx, X))) == yx).sum(), len(yx)), per_class=[round(float((px == yx)[yx == k].mean()), 4) for k in range(3)])
# ---------------- H9 القسم ----------------
from bina_kharij import NODE, PROP
K = Cells().add(json.load(open("feat/qism_keys.json")), "qism", True); rows = []; ow = []
for c in rd("qism48"):
    cells = []; own = []
    for pn, k in zip(c["names"], c["props"]):
        r = []; o_ = None
        for e in c["ev"]:
            v = K.read(pn, c["s"], e)
            if v == U:
                for nd, (nm, L_) in NODE.items():
                    if k in L_ and K.read(nm, c["s"], e) == P: v = P; o_ = nd
            r.append(v)
        cells.append(r); own.append(o_)
    v, mis, rej, con = judge(c["signs"], cells); rows.append((c, v, mis))
R["H9"] = dict(verdict=frac(sum(v == c["verdict"] for c, v, _ in rows), len(rows)), missing_named=frac(sum(c["verdict"] == "missing" and v == "missing" and m == c["missing"] for c, v, m in rows), sum(c["verdict"] == "missing" for c, _, _ in rows)), cut=frac(sum(c["state"] == "cut" and v == c["verdict"] and m == c["missing"] for c, v, m in rows), 12), false_license=frac(sum(v == "eligible" and c["verdict"] != "eligible" for c, v, _ in rows), sum(c["verdict"] != "eligible" for c, _, _ in rows)),
               rows=[dict(id=c["id"], ev=c["ev"], gold=c["verdict"], pred=v, missing_gold=[c["names"][i] for i in c["missing"]], missing_pred=[c["names"][i] for i in m]) for c, v, m in rows])
# ---------------- الأحكام ----------------
r = R; J = {}
J["H1"] = r["H1"]["jais"]["p"] >= .85 and r["H1"]["jais"]["p"] - r["H1"]["surface_tfidf"]["p"] >= .10
J["H2"] = r["transparent_raw"]["verdict"]["p"] - bestd["verdict"]["p"] >= .10
J["H3"] = r["transparent_raw"]["missing_named"]["p"] >= .70
J["H4"] = r["transparent_raw_guarded"]["false_license"]["k"] <= 3
J["H5"] = r["H5"]["named_as_expected"] == r["H5"]["withdrawals"] and r["H5"]["restored"] == r["H5"]["licensed_cases"] and r["H5"]["reread_same"] == r["H5"]["reread_cells"]
J["H6"] = r["H6"]["dev"]["missing_said"]["k"] >= 6 and r["H6"]["dev"]["M1a"] + r["H6"]["dev"]["M1b"] <= 1
J["H7"] = r["H7"]["correct"]["k"] > 30; J["H8"] = r["H8"]["jais"]["p"] >= .62 and r["H8"]["jais"]["p"] - r["H8"]["surface"]["p"] >= .10; J["H9"] = r["H9"]["verdict"]["p"] >= .70
R["ahkam"] = J; R["best_direct"] = bestd["name"]; R["body_hash"] = json.load(open("feat/body_hash.json")); R["prereg_sha256"] = hashlib.sha256(open("PREREG_C98.md", "rb").read()).hexdigest(); R["weights_sha256"] = hashlib.sha256(open("awzan_c98.npz", "rb").read()).hexdigest(); R["adoption_authorized"] = False
k = 1
while os.path.exists(f"natija_{k}.json"): k += 1
fn = "tajriba.json" if DRY else f"natija_{k}.json"; json.dump(R, open(fn, "w", encoding="utf8"), ensure_ascii=False, indent=1, default=lambda o: o.item()); print("كُتب", fn)
pr = lambda d: f"{d['k']}/{d['n']} = {d['p']}"
print("بلا تدريب:", r["H1"]["untrained_jais"]); print("مطابقة:", r["conformal"]); print("H1 قراءة", pr(r["H1"]["jais"]), "| بشرط الموضوع", pr(r["H1"]["with_subject_rule"]), "| سطح", pr(r["H1"]["surface_tfidf"]), "| سماتٌ باليد", pr(r["H1"]["hand_features"]), "| فعلٌ لم يُر", pr(r["H1"]["unseen_verb"]))
print(json.dumps(r["H1"]["by_kind"], ensure_ascii=False)); print("باليد", json.dumps(r["H1"]["hand_by_kind"], ensure_ascii=False)); print("حدود", json.dumps(r["bounds"], ensure_ascii=False))
for q in ("transparent_raw", "transparent_given_bounds", "transparent_raw_no_subject_rule", "transparent_raw_guarded", "transparent_given_guarded"): print(q, {i: pr(v) for i, v in r[q].items() if i != "confusion"})
print(r["transparent_raw"]["confusion"])
for q in [lin] + mlp: print("مباشر", q["name"], "تدريب", q["train"], "معايرة", q["cal"], pr(q["verdict"]), "ناقص باسمه", pr(q["missing_named"]), "ترخيص خاطئ", pr(q["false_license"]))
print("H5", r["H5"]); print("H6", json.dumps(r["H6"], ensure_ascii=False)); print("H7", {i: v for i, v in r["H7"].items() if i != "rows"}); print("H8", r["H8"]); print("H9", {i: v for i, v in r["H9"].items() if i != "rows"}); print("الأحكام", J)
