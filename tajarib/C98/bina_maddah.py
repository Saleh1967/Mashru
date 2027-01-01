# -*- coding: utf-8 -*-
"""بناءُ المادّة وختمُها. القسمةُ بالإطار (لا بالجملة) ببذرةٍ معلنة؛ وما يُختبر عليه إطاراتٌ وأسماءٌ وقوالبُ لم تُر في التدريب."""
import json, random, hashlib, os, re
from atur import F, PM, PF
from tawlid import *
OUT = os.environ.get("C98_MADDAH", "maddah"); os.makedirs(OUT, exist_ok=True)
R0 = random.Random(SEED)
ids = [x["id"] for x in F]; R0.shuffle(ids)
SPLIT = dict(train=sorted(ids[:36]), cal=sorted(ids[36:44]), test=sorted(ids[44:]))
FR = {x["id"]: x for x in F}

def names(fr, split):
    if fr["subj"] is PM or fr["subj"] is PF: return fr["subj"][:8] if split == "train" else fr["subj"][8:]
    return fr["subj"]
def two(r, fr, split): a, b = r.sample(names(fr, split), 2); return a, b
FORMS = {1: ["past", "gen", "nom"], -1: ["juss", "past", "nom", "gen"]}

def pairs(split, r):
    rows = []
    for fid in SPLIT[split]:
        fr = FR[fid]; fm = fem(fr); RQ = reqs_of(fr)
        for key, e, sg in RQ:
            for form in r.sample(FORMS[sg], 2 if split == "train" else 1):
                s, s2 = two(r, fr, split); span = req_form(e, form, fm)[1]; its = []
                def add(txt, v, kind, tpl): its.append(dict(f=fid, req=key, sign=sg, s=s, span=span, form=form, ev=txt, y=v, kind=kind, tpl=tpl))
                for v in (P, N):
                    tr = r.sample(EV_TR[v], 3 if split == "train" else 2)
                    for t, tp in tr: add(ev(e, s, tp, fm), v, "op_tr", t)
                    if split != "train":
                        for t, tp in (EV_HO[v] if split == "test" else r.sample(EV_HO[v], 2)): add(ev(e, s, tp, fm), v, "op_ho", t)
                    add(lex(e, s, v), v, "lex", "lex")
                for t, tp in r.sample(EV_TR[U], 2): add(ev(e, s, tp, fm), U, "unk_tr", t)
                if split != "train":
                    for t, tp in (EV_HO[U] if split == "test" else r.sample(EV_HO[U], 2)): add(ev(e, s, tp, fm), U, "unk_ho", t)
                for v in (P, N):
                    t, tp = r.choice(EV_TR[v]); add(ev(e, s2, tp, fm), U, "other_subj", t)
                others = [x for x in RQ if x[0] != key]; r.shuffle(others)
                for (k2, e2, _), v in zip(others, r.sample([P, N], 2)):
                    t, tp = r.choice(EV_TR[v]); add(ev(e2, s, tp, fm), U, "other_req", t)
                add(r.choice(irr(fr)).format(s=s) + ".", U, "irr", "irr")
                seen = set()
                for x in its:
                    if (x["ev"], x["y"]) in seen: continue
                    seen.add((x["ev"], x["y"])); rows.append(x)
    return rows

COMBOS = [("c1",), ("c2",), ("c1", "c2"), ("c1", "b"), ("c2", "b"), ("c1", "c2", "b"), ("b",)]
def mk_rule(r, fr, s, combo, split, ho):
    RQ = {k: (k, e, g) for k, e, g in reqs_of(fr)}; RR = [RQ[k] for k in combo]
    if "c1" in combo and "c2" in combo and r.random() < .5: RR[0], RR[1] = RR[1], RR[0]
    ks, bs = (COND_HO, BLK_HO) if ho else (COND_TR, BLK_TR)
    kt = r.choice(ks) if any(x[2] > 0 for x in RR) else None
    if "b" in combo: bt = r.choice([b for b in bs if allowed(kt, b)])
    else: bt = None
    t, sp = rule(fr, s, RR, kt, bt)
    return t, sp, (kt or ("-",))[0], (bt or ("-",))[0], RR
def rules(split, r):
    rows = []
    for fid in SPLIT[split]:
        fr = FR[fid]
        for i, combo in enumerate(COMBOS + [("c1", "c2", "b")]):
            s, _ = two(r, fr, split); ho = split != "train" and i % 2 == 1
            t, sp, k, b, RR = mk_rule(r, fr, s, combo, split, ho)
            rows.append(dict(f=fid, s=s, text=t, spans=[(a, z, g) for a, z, g, _ in sp], kt=k, bt=b, ho=ho))
    return rows

def cases(split, n, r):
    rows = []
    for fid in SPLIT[split]:
        fr = FR[fid]; fm = fem(fr)
        for i in range(n):
            s, s2 = two(r, fr, split); combo = r.choice([("c1", "c2", "b")] * 3 + [("c1", "b"), ("c2", "b"), ("c1", "c2")])
            t, sp, k, b, RR = mk_rule(r, fr, s, combo, split, split != "train" and r.random() < .5)
            tgt = ["eligible", "missing", "blocked", "conflict"][i % 4]; m = len(RR)
            if tgt == "eligible": st = ["sup"] * m
            elif tgt == "missing": st = ["sup"] * m; [st.__setitem__(j, "mis") for j in r.sample(range(m), r.choice([1, 1, 2]) if m > 1 else 1)]
            elif tgt == "blocked": st = [r.choice(["sup", "sup", "mis"]) for _ in RR]; st[r.randrange(m)] = "ref"
            else: st = [r.choice(["sup", "sup", "mis", "ref"]) for _ in RR]; st[r.randrange(m)] = "con"
            E = []
            def one(e, v, j, subj=s):
                pool = EV_TR[v] if split == "train" else r.choice([EV_TR[v], EV_HO[v]])
                if v != U and r.random() < 1 / 3: return lex(e, subj, v), "lex"
                tn, tp = r.choice(pool); return ev(e, subj, tp, fm), tn
            for j, ((key, e, sg), x) in enumerate(zip(RR, st)):
                sup, ref = (P, N) if sg > 0 else (N, P)
                want = {"sup": [sup] * (2 if r.random() < .2 else 1), "ref": [ref], "con": [sup, ref], "mis": [U] if r.random() < .5 else []}[x]
                for v in want: tx, tn = one(e, v, j); E.append((tx, j, v, tn))
            for _ in range(r.choice([0, 1, 1, 2])):
                if r.random() < .6: j = r.randrange(m); v = r.choice([P, N]); tn, tp = r.choice(EV_TR[v]); E.append((ev(RR[j][1], s2, tp, fm), -1, U, "other_subj"))
                else: E.append((r.choice(irr(fr)).format(s=s) + ".", -1, U, "irr"))
            seen = set(); E = [x for x in E if not (x[0] in seen or seen.add(x[0]))]; r.shuffle(E)
            if not E: E = [(r.choice(irr(fr)).format(s=s) + ".", -1, U, "irr")]
            cells = [[(v if j == q else U) for _, q, v, _ in E] for j in range(m)]
            sig = [x[2] for x in RR]; v, mis, rej, conf = judge(sig, cells)
            rows.append(dict(id=f"{split}-{fid}-{i}", f=fid, s=s, rule=t, spans=[(a, z, g) for a, z, g, _ in sp], names=[t[a:z] for a, z, _, _ in sp], signs=sig,
                             ev=[x[0] for x in E], kinds=[x[3] for x in E], cells=cells, verdict=v, missing=mis, rejected=rej, conflict=conf, kt=k, bt=b))
    return rows

def c0_nl(split):
    """صفوفُ C0 بأعيانها، والمقدّماتُ المنظومةُ منقولةً إلى جملٍ عربيّة؛ والهدفُ هدفُ C0 نفسُه."""
    NAME = {"cause": "العلة", "capacity": "القابلية", "blocker": "المانع"}
    A = {("cause", "+"): "العلة ثابتة", ("cause", "-"): "العلة منتفية", ("capacity", "+"): "القابلية ثابتة", ("capacity", "-"): "القابلية منتفية", ("blocker", "+"): "المانع قائم", ("blocker", "-"): "المانع منتف"}
    rows = []
    for l in open(f"/home/claude/drive/C0/data/{split}.jsonl", encoding="utf8"):
        r = json.loads(l); sc = r["input"]["typed_state"]["scope"]
        req = [("cause", f"العلة ثابتة في النطاق {sc}", 1), ("capacity", f"القابلية ثابتة في النطاق {sc}", 1), ("blocker", f"المانع قائم في النطاق {sc}", -1)]
        E = []; cells = [[] for _ in req]; pid = []
        for p in r["input"]["premises"]:
            t = A[p["role"], p["sign"]] + f" في النطاق {p['scope']}"; t = t if p["active"] else "سحبت الشهادة بأن " + t
            E.append(t + "."); pid.append(p["id"]); live = p["active"] and p["scope"] == sc
            for i, (ro, _, _) in enumerate(req): cells[i].append((P if p["sign"] == "+" else N) if live and ro == p["role"] else U)
        v, mis, rej, conf = judge([x[2] for x in req], cells)
        assert v == r["target"]["evidence_status"], r["id"]
        rows.append(dict(id=r["id"], names=[x[1] for x in req], roles=[x[0] for x in req], signs=[x[2] for x in req], ev=E, pid=pid, cells=cells, verdict=v, missing=mis, rejected=rej, conflict=conf, deps=r["target"]["dependencies"]))
    return rows

def dump(name, rows):
    b = "".join(json.dumps(x, ensure_ascii=False, sort_keys=True) + "\n" for x in rows).encode("utf8")
    open(f"{OUT}/{name}.jsonl", "wb").write(b); h = hashlib.sha256(b).hexdigest(); print(f"{name:14s}{len(rows):6d}  {h[:16]}"); return dict(rows=len(rows), sha256=h)

if __name__ == "__main__":
    from collections import Counter
    M = dict(seed=SEED, split=SPLIT, files={})
    PR = {s: pairs(s, random.Random(SEED + i)) for i, s in enumerate(("train", "cal", "test"))}
    for s in PR: M["files"]["pairs_" + s] = dump("pairs_" + s, PR[s]); print("   ", Counter(x["y"] for x in PR[s]), Counter(x["kind"] for x in PR[s]))
    for i, s in enumerate(("train", "cal", "test")): M["files"]["rules_" + s] = dump("rules_" + s, rules(s, random.Random(SEED + 10 + i)))
    for i, (s, n) in enumerate((("train", 20), ("cal", 8), ("test", 15))):
        c = cases(s, n, random.Random(SEED + 20 + i)); M["files"]["cases_" + s] = dump("cases_" + s, c); print("   ", Counter(x["verdict"] for x in c), "شواهد/قضية", round(sum(len(x["ev"]) for x in c) / len(c), 2))
    for s in ("train", "dev"): M["files"]["c0_" + s] = dump("c0_" + s, c0_nl(s))
    verb = lambda e: e[1]
    tr = {verb(e) for i in SPLIT["train"] for _, e, _ in reqs_of(FR[i])}; te = [(i, k, verb(e)) for i in SPLIT["test"] for k, e, _ in reqs_of(FR[i])]
    M["test_reqs_with_unseen_head"] = [(i, k) for i, k, v in te if v not in tr]
    print("مطلوباتُ الاختبار برأسٍ لم يُر في التدريب:", len(M["test_reqs_with_unseen_head"]), "من", len(te))
    json.dump(M, open(f"{OUT}/manifest.json", "w", encoding="utf8"), ensure_ascii=False, indent=1)
