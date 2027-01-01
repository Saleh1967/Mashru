# -*- coding: utf-8 -*-
"""قياسُ الجولة الثالثة (PREREG_C98c.md): شيفرةُ الثانية نفسُها على مادّةٍ ثالثة. C98C_DRY=1 تجربةٌ للشيفرة على اختبار الثانية المستهلَك لا يُقرأ رقمُها."""
import json, os, hashlib, numpy as np, warnings; warnings.filterwarnings("ignore")
from collections import defaultdict, Counter
from sklearn.linear_model import LogisticRegression
from sklearn.neural_network import MLPClassifier
from sklearn.preprocessing import StandardScaler
from sklearn.feature_extraction.text import TfidfVectorizer
from mushtarak import *
from tadrib_b import r2, flat, fx, Y, rule_exact, qism_cells, exact
DRY = bool(os.environ.get("C98C_DRY")); SP = "test"; PX, MD = ("b_", "maddah2") if DRY else ("c_", "maddah3")
r3 = lambda n: [json.loads(l) for l in open(f"{MD}/{n}.jsonl", encoding="utf8")]
Z = np.load("awzan_c98c.npz"); Q = Qiraa2.load(Z); H = Hudud.load(Z); QH = float(Z["qhat"])
read = lambda p: U if p is None else int(p.argmax())          # None: موضوعُ القضيّة غير وارد، فلم يُسأل القارئ
def wil(k, n, z=1.96):
    p = k / n; d = 1 + z * z / n; c = (p + z * z / (2 * n)) / d; h = z / d * (p * (1 - p) / n + z * z / (4 * n * n)) ** .5; return [round(float(c - h), 4), round(float(c + h), 4)]
def frac(k, n): return dict(k=int(k), n=int(n), p=round(float(k / n), 4) if n else None, ci=wil(k, n) if n else None)
def qset(p): s = [k for k in range(3) if p[k] >= 1 - QH]; return s or [0, 1, 2]
R = {}; T = r3("pairs_test"); y = Y(T); p = Q.proba(flat(PX + "pairs_test")); a = np.array([read(q) for q in p]); gt = np.array([ittihad(x["s"], x["ev"]) for x in T]); ga = np.where(gt, a, U)
S_ = rd("pairs_train") + rd("pairs_test") + r2("pairs_train") + r2("akhbar_train") + r2("pairs_test"); Cc = rd("pairs_cal") + r2("pairs_cal"); tx = lambda x: x["span"] + " — " + (x.get("s") or "") + " ## " + x["ev"]; rule_s = lambda pr, R_: np.where([ittihad(x["s"], x["ev"]) for x in R_], pr, U)
vz = TfidfVectorizer(analyzer="char_wb", ngram_range=(2, 5), min_df=2, sublinear_tf=True); X1 = vz.fit_transform(map(tx, S_)); Xc = vz.transform(map(tx, Cc)); sf = max((LogisticRegression(C=c, max_iter=800).fit(X1, Y(S_)) for c in (1, 3, 10)), key=lambda m: m.score(Xc, Y(Cc))); sa = rule_s(sf.predict(vz.transform(map(tx, T))), T)
import re
NEGW = {"لم", "ليس", "ليست", "عدم", "ما", "لا", "نفى", "بلا", "غير", "كذب", "أنكر", "الخطأ", "باطل"}; UNKW = {"يتضح", "يعرف", "التحقق", "سحبت", "يحسم", "ننتظر", "يثبت", "ألغي", "اختلفت", "ملغاة", "رجع", "يقال", "دليل", "يرد", "يدرى", "ربما", "سقطت", "رد"}
def hand(x):
    w = re.sub(r"[.،]", "", x["ev"]).split(); st = lambda u: re.sub(r"^(وال|ال|و)", "", u)[:4]; o = {st(u) for u in x["span"].split()}; ov = len(o & {st(u) for u in w}) / max(1, len(o)); nn = sum(u in NEGW for u in w); n = nn % 2; k = bool(set(w) & UNKW); m = x["s"] in x["ev"]; return [ov, n, k, m, ov * n, ov * k, ov * m, n * m * ov, k * n, nn]
hm = LogisticRegression(C=10, max_iter=3000).fit([hand(x) for x in S_], Y(S_)); ha = rule_s(hm.predict([hand(x) for x in T]), T)
kd = defaultdict(list); [kd[x["kind"] + "/" + "PNU"[t]].append((g == t, h == t)) for x, g, h, t in zip(T, ga, ha, y)]; tp = defaultdict(list); [tp[x["tpl"]].append(g == t) for x, g, t in zip(T, ga, y) if x["kind"] == "tplC"]
R["reading"] = dict(network=frac((ga == y).sum(), len(y)), without_subject_rule=frac((a == y).sum(), len(y)), surface_tfidf=frac((sa == y).sum(), len(y)), hand_cues=frac((ha == y).sum(), len(y)), by_kind={k: dict(n=len(v), network=round(float(np.mean([i for i, _ in v])), 4), hand_cues=round(float(np.mean([j for _, j in v])), 4)) for k, v in sorted(kd.items())}, unseen_templates={k: round(float(np.mean(v)), 3) for k, v in sorted(tp.items())})
sets = [qset(q) if g else [U] for q, g in zip(p, gt)]; R["conformal"] = dict(covered=frac(sum(t in s for t, s in zip(y, sets)), len(y)), single=frac(sum(len(s) == 1 for s in sets), len(y)))
ok = rule_exact(H, r3("rules_test"), fx("b_rules2_test" if DRY else "c_rules_test")); ho = np.array([x["ho"] for x in r3("rules_test")]); R["bounds"] = dict(seen=frac(ok[~ho].sum(), (~ho).sum()), unseen=frac(ok[ho].sum(), ho.sum()))
G = r3("cases_test"); PR = json.load(open(f"feat/{PX}pred_names.json"))["test"]; C = {}
for k, f in ((PX + "case_keys", PX + "cases"), (PX + "case2_keys", PX + "cases2")):
    if os.path.exists(f"feat/{f}.npz"):
        K = json.load(open(f"feat/{k}.json")); C.update({tuple(x): q for x, q in zip(K, Q.proba(flat(f)))})
VS = ["eligible", "missing", "blocked", "conflict"]
def run(mode):
    out = []
    for c, r in zip(G, PR):
        nm, sg = (c["names"], c["signs"]) if mode == "given" else ([x[0] for x in r], [x[1] for x in r])
        if not nm: out.append(dict(c=c, v=None, mis=[], gv=None, gm=[])); continue
        pc = [[C[(n, c["s"], e)] if ittihad(c["s"], e) else None for e in c["ev"]] for n in nm]; v, mis, *_ = judge(sg, [[read(q) for q in row] for row in pc]); hv, hm_ = hirasa(sg, [[[U] if q is None else qset(q) for q in row] for row in pc])
        out.append(dict(c=c, v=v, mis=[nm[i] for i in mis], gv=hv, gm=[nm[i] for i in hm_]))
    return out
def run_hand():
    """المقارنُ البسيط: سماتٌ كتبها البنّاءُ بيده (تطابقُ الكلمات وأدواتُ النفي والشكّ) مكان قراءة جيس، والحدودُ والطبقةُ المحسوبةُ نفسُها"""
    out = []
    for c, r in zip(G, PR):
        if not r: out.append(dict(c=c, v=None, mis=[], gv=None, gm=[])); continue
        nm, sg = [x[0] for x in r], [x[1] for x in r]; cells = [[int(hm.predict([hand(dict(span=n, s=c["s"], ev=e))])[0]) if ittihad(c["s"], e) else U for e in c["ev"]] for n in nm]; v, mis, *_ = judge(sg, cells); out.append(dict(c=c, v=v, mis=[nm[i] for i in mis], gv=None, gm=[]))
    return out
gn = lambda c: sorted(c["names"][i] for i in c["missing"])
def summ(o, key=("v", "mis")):
    a_, b_ = key; ne = [x for x in o if x["c"]["verdict"] != "eligible"]; ms = [x for x in o if x["c"]["verdict"] == "missing"]; d = [x for x in o if x[a_]]; right = lambda x: x[a_] == x["c"]["verdict"] and (x[a_] != "missing" or sorted(x[b_]) == gn(x["c"]))
    return dict(verdict=frac(sum(x[a_] == x["c"]["verdict"] for x in o), len(o)), missing_named=frac(sum(right(x) for x in ms), len(ms)), missing_said=frac(sum(x[a_] == "missing" for x in ms), len(ms)), false_license=frac(sum(x[a_] == "eligible" for x in ne), len(ne)), decided=frac(len(d), len(o)), right_when_decided=frac(sum(right(x) for x in d), len(d)) if d else None, confusion={g: dict(Counter(str(x[a_]) for x in o if x["c"]["verdict"] == g)) for g in VS})
raw, given = run("raw"), run("given"); R["raw"] = summ(raw); R["given_bounds"] = summ(given); R["raw_guarded"] = summ(raw, ("gv", "gm")); R["given_guarded"] = summ(given, ("gv", "gm")); R["hand_cues_raw"] = summ(run_hand())
okc = np.array([[tuple(z) for z in r] == list(zip(c["names"], c["signs"])) for c, r in zip(G, PR)]); R["bounds"]["cases"] = frac(okc.sum(), len(okc))
# الرأسُ المباشر المعتم على الحالات نفسِها
Ct = rd("cases_train") + rd("cases_test") + r2("cases_train") + r2("cases_test"); Ck = rd("cases_cal") + r2("cases_cal"); XA = np.vstack([flat("whole_train"), flat("whole_test"), flat("b_whole_train"), flat("b_whole_test")]); XK = np.vstack([flat("whole_cal"), flat("b_whole_cal")]); ss = StandardScaler().fit(XA); A, B, D = ss.transform(XA), ss.transform(XK), ss.transform(flat(PX + "whole_test"))
yv = lambda K: np.array([VS.index(c["verdict"]) for c in K]); ym = lambda K: np.array([[int(i in c["missing"]) for i in range(3)] for c in K])
def direct(mk, name):
    m = mk().fit(A, yv(Ct)); pv = m.predict(D); mm = [mk().fit(A, ym(Ct)[:, i]).predict(D) for i in range(3)]; g = yv(G); ne = g != 0; ms = g == 1; ex = np.array([[i for i in range(3) if mm[i][k]] == c["missing"] for k, c in enumerate(G)])
    return dict(name=name, cal=round(float((m.predict(B) == yv(Ck)).mean()), 4), train=round(float((m.predict(A) == yv(Ct)).mean()), 4), verdict=frac((pv == g).sum(), len(g)), missing_named=frac(((pv == 1) & ex & ms).sum(), ms.sum()), false_license=frac(((pv == 0) & ne).sum(), ne.sum()))
lin = max((direct(lambda c=c: LogisticRegression(C=c, max_iter=1500), f"خطّيّ C={c}") for c in (1e-4, 1e-3, 1e-2, 1e-1)), key=lambda r: r["cal"]); mlp = [direct(lambda s=s: MLPClassifier((256,), alpha=1e-2, early_stopping=True, max_iter=300, random_state=s), f"MLP-256 بذرة {s}") for s in (1729, 2718, 3141)]
R["direct"] = dict(linear=lin, mlp=mlp); bd = max([lin] + mlp, key=lambda r: r["verdict"]["k"]); R["best_direct"] = bd["name"]
X = rd("xnli_test" if not DRY else "xnli_test"); R["xnli"] = frac((Q.qutb.proba(flat("xnli_test" if not DRY else "xnli_test")).argmax(1) == Y(X)).sum(), len(X))
# ما انكشف في الجولة الأولى: يُعاد للوصف لا للحكم
def c0(split):
    K = dict(zip([tuple(x) for x in json.load(open("feat/c0_keys.json"))], Q.proba(flat("c0")))); rows = [(c, *judge(c["signs"], [[read(K[(n, None, e)]) for e in c["ev"]] for n in c["names"]])[:2]) for c in rd("c0_" + split)]
    return dict(status=frac(sum(v == c["verdict"] for c, v, _ in rows), len(rows)), missing_named=frac(sum(c["verdict"] == "missing" and v == "missing" and m == c["missing"] for c, v, m in rows), sum(c["verdict"] == "missing" for c, _, _ in rows)), promoted=sum(v == "eligible" and c["verdict"] != "eligible" for c, v, _ in rows))
def qism(rows_, keys, f, blind=False):
    ks = [tuple(x) for x in json.load(open(f"feat/{keys}.json"))]; pp = np.random.default_rng(0).dirichlet([.3] * 3, len(ks)) if blind else Q.proba(flat(f)); D = dict(zip(ks, pp)); rows = []
    for c in rows_: cells = qism_cells(D, c); v, mis, *_ = judge(c["signs"], cells); rows.append(dict(c=c, v=v, mis=mis, cells=cells))
    ms = [x for x in rows if x["c"]["verdict"] == "missing"]; ne = [x for x in rows if x["c"]["verdict"] != "eligible"]
    return dict(verdict=frac(sum(x["v"] == x["c"]["verdict"] for x in rows), len(rows)), missing_named=frac(sum(x["v"] == "missing" and x["mis"] == x["c"]["missing"] for x in ms), len(ms)), false_license=frac(sum(x["v"] == "eligible" for x in ne), len(ne)), rows=[dict(query=x["c"]["query"], ev=x["c"]["ev"], gold=x["c"]["verdict"], pred=x["v"], gold_missing=[x["c"]["names"][i] for i in x["c"]["missing"]], pred_missing=[x["c"]["names"][i] for i in x["mis"]], cells=x["cells"]) for x in rows])
R["exposed_c0"] = {s: c0(s) for s in ("train", "dev")}; R["exposed_qism1"] = {k: v for k, v in qism(rd("qism48"), "qism_keys", "qism").items() if k != "rows"}; R["exposed_qism2"] = {k: v for k, v in qism(r2("qism2"), "b_qism_keys", "b_qism").items() if k != "rows"}
J = dict(H1c=R["reading"]["network"]["p"] >= .90 and R["reading"]["network"]["p"] - R["reading"]["surface_tfidf"]["p"] >= .10, H2c=R["raw"]["verdict"]["p"] - bd["verdict"]["p"] >= .10, H3c=R["raw"]["missing_named"]["p"] >= .70, H4c=R["raw_guarded"]["false_license"]["k"] <= 3 and R["raw_guarded"]["decided"]["p"] >= .40, H5c=R["bounds"]["unseen"]["p"] >= .80)
R["ahkam"] = J; R["weights_sha256"] = hashlib.sha256(open("awzan_c98c.npz", "rb").read()).hexdigest(); R["prereg_sha256"] = hashlib.sha256(open("PREREG_C98c.md", "rb").read()).hexdigest() if os.path.exists("PREREG_C98c.md") else None; R["adoption_authorized"] = False
R["cases"] = [dict(id=x["c"]["id"], gold=x["c"]["verdict"], gold_missing=gn(x["c"]), pred=x["v"], pred_missing=x["mis"], guarded=x["gv"]) for x in raw]
k = 1
while os.path.exists(f"natija_c{k}.json"): k += 1
fn = "tajriba_c.json" if DRY else f"natija_c{k}.json"; json.dump(R, open(fn, "w", encoding="utf8"), ensure_ascii=False, indent=1, default=lambda o: o.item()); print("كُتب", fn)
pr = lambda d: f"{d['k']}/{d['n']} = {d['p']}" if d else None
print("قراءة", {k: pr(v) for k, v in R["reading"].items() if "k" in v}); print(json.dumps(R["reading"]["by_kind"], ensure_ascii=False)); print(R["reading"]["unseen_templates"]); print("مطابقة", {k: pr(v) for k, v in R["conformal"].items()}); print("حدود", {k: pr(v) for k, v in R["bounds"].items()})
for q in ("raw", "given_bounds", "raw_guarded", "given_guarded", "hand_cues_raw"): print(q, {i: pr(v) for i, v in R[q].items() if i != "confusion"}, R[q]["confusion"])
for q in [lin] + mlp: print("مباشر", q["name"], q["train"], q["cal"], pr(q["verdict"]), pr(q["missing_named"]), pr(q["false_license"]))
print("XNLI", pr(R["xnli"])); print(json.dumps({k: ({a_: b_ for a_, b_ in v.items() if a_ != "rows"} if isinstance(v, dict) else v) for k, v in R.items() if k.startswith("exposed")}, ensure_ascii=False, default=lambda o: o.item())); print(J)
