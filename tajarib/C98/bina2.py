# -*- coding: utf-8 -*-
"""مادّةُ الجولة الثانية (C98b). التدريب: أُطُر التدريب الأولى الستّةُ والثلاثون + أُطُر الاختبار الأوّل الستّةَ عشر (استُهلكت). المعايرة: أُطُر المعايرة الثمانيةُ نفسُها بقوالب لم تُدرَّب.
الاختبار: عشرون إطارًا جديدًا (atur2) لم يُستخرج لها شيء، ونصفُ قوالبها لم يَرد في تدريبٍ ولا معايرة."""
import json, random, hashlib, os
from atur import F, PM, PF
from atur2 import F2
import bina_maddah as B1
from tawlid2 import *
OUT = os.environ.get("C98B_MADDAH", "maddah2"); os.makedirs(OUT, exist_ok=True)
FR = {x["id"]: x for x in F + F2}; SP = dict(train=sorted(B1.SPLIT["train"] + B1.SPLIT["test"]), cal=B1.SPLIT["cal"], test=[x["id"] for x in F2])
pick = lambda L, ks: [x for x in L if x[0] in ks]
CAL_ONLY = {"K9", "K11", "K13", "B8", "a11", "a13", "d12", "d13", "u10", "u12"}
KA, KB, KC = [x for x in C_TR if x[0] not in CAL_ONLY], [x for x in C_TR if x[0] in CAL_ONLY], C_HO
BA, BB, BC = [x for x in B_TR if x[0] not in CAL_ONLY], [x for x in B_TR if x[0] in CAL_ONLY], B_HO
EA = {v: [x for x in E_TR[v] if x[0] not in CAL_ONLY] for v in E_TR}; EB = {v: [x for x in E_TR[v] if x[0] in CAL_ONLY] for v in E_TR}; EC = E_HO
OLD = {x[0] for v in T.EV_TR.values() for x in v}
NEW = dict(train=(KA, BA, EA), cal=(KB, BB, EB), test=(KC, BC, EC))
def names(fr, split):
    if fr["subj"] is PM or fr["subj"] is PF: return fr["subj"][:8] if split == "train" else fr["subj"][8:]
    return fr["subj"]
two = lambda r, fr, split: tuple(r.sample(names(fr, split), 2))
FORMS = {1: ["past", "gen", "nom", "acc", "juss"], -1: ["juss", "past", "nom", "gen"]}
def pairs(split, r):
    rows = []
    for fid in SP[split]:
        fr = FR[fid]; fm = fem(fr); RQ = reqs_of(fr)
        for key, e, sg in RQ:
            form = r.choice(FORMS[sg]); s, s2 = two(r, fr, split); span = req_form(e, form, fm)[1]; its = []
            def add(txt, v, kind, tpl): its.append(dict(f=fid, req=key, sign=sg, s=s, span=span, form=form, ev=txt, y=v, kind=kind, tpl=tpl))
            for v, c in ((P, "P"), (N, "N"), (U, "U")):
                if split == "train": ts = [(t, "A") for t in r.sample([x for x in EA[v] if x[0] not in OLD], 3)]
                elif split == "cal": ts = [(t, "A") for t in r.sample(EA[v], 1)] + [(t, "B") for t in EB[v]]
                else: ts = [(t, "A") for t in r.sample(EA[v], 2)] + [(t, "C") for t in EC[v]]
                for (t, tp), g in ts: add(ev(e, s, tp, fm), v, f"tpl{g}", t)
                if v != U and split != "train": add(lex(e, s, v), v, "lex", "lex")
            pool = NEW[split][2] if split != "train" else EA
            for v in ((P, N) if split != "train" else (r.choice([P, N]),)): t, tp = r.choice(pool[v]); add(ev(e, s2, tp, fm), U, "other_subj", t)
            o = [x for x in RQ if x[0] != key]; r.shuffle(o)
            # شاهدٌ على مطلوبٍ آخر من القضيّة نفسِها. نقصٌ في مادّة الجولة الأولى كشفته المعايرة: 29 من 82 خليّةً من هذا الصنف باللفظ المعجميّ قُرئت خطأً
            for i, (_, e2, _) in enumerate(o):
                for v in ((P, N) if split == "train" else ((P, N)[i % 2],)): t, tp = r.choice(pool[v]); add(ev(e2, s, tp, fm), U, "other_req", t); add(lex(e2, s, v), U, "other_lex", "lex")
            # شاهدٌ على الموضوع نفسِه من بابٍ آخر (إطارٌ آخر من القسم نفسه): القارئُ الأوّل كان يقرأ كلَّ إثباتٍ إثباتًا وكلَّ نفيٍ نفيًا
            if human(fr):
                oth = [z for z in SP[split] if z != fid and FR[z]["subj"] is fr["subj"]]
                for fo in r.sample(oth, min(len(oth), 3 if split == "train" else 1)):
                    _, e2, _ = r.choice(reqs_of(FR[fo])); v = r.choice([P, N])
                    if r.random() < .5: add(lex(e2, s, v), U, "other_frame", "lex")
                    else: t, tp = r.choice(pool[v]); add(ev(e2, s, tp, fem(FR[fo])), U, "other_frame", t)
            if split != "train": add(r.choice(irr(fr)).format(s=s) + ".", U, "irr", "irr")
            seen = set()
            for x in its:
                if (x["ev"], x["y"]) not in seen: seen.add((x["ev"], x["y"])); rows.append(x)
    return rows
COMBOS = [("c1",), ("c2",), ("c1", "c2"), ("c1", "b"), ("c2", "b"), ("c1", "c2", "b"), ("b",), ("c1", "c2", "b")]
def mk(r, fr, s, combo, new, split):
    RQ = {k: (k, e, g) for k, e, g in reqs_of(fr)}; RR = [RQ[k] for k in combo]
    if "c1" in combo and "c2" in combo and r.random() < .5: RR[0], RR[1] = RR[1], RR[0]
    ks, bs = (NEW[split][0], NEW[split][1]) if new else (KA, BA); ks = [k for k in ks if k[0] != "K21" or amm(fr)[1]]; kt = r.choice(ks) if any(x[2] > 0 for x in RR) else None
    bt = None
    if "b" in combo: ok = [b for b in bs if allowed(kt, b)]; bt = r.choice(ok)
    t, sp = rule(fr, s, RR, kt, bt); return t, sp, (kt or ("-",))[0], (bt or ("-",))[0], RR
def rules(split, r, reps):
    rows = []
    for fid in SP[split]:
        for i, combo in enumerate(COMBOS * reps):
            fr = FR[fid]; s, _ = two(r, fr, split); new = split != "train" and i % 2 == 1; t, sp, k, b, _ = mk(r, fr, s, combo, new, split)
            rows.append(dict(f=fid, s=s, text=t, spans=[(a, z, g) for a, z, g, _ in sp], kt=k, bt=b, ho=new))
    return rows
def cases(split, n, r):
    rows = []
    for fid in SP[split]:
        fr = FR[fid]; fm = fem(fr)
        for i in range(n):
            s, s2 = two(r, fr, split); combo = r.choice([("c1", "c2", "b")] * 3 + [("c1", "b"), ("c2", "b"), ("c1", "c2")]); newr = split != "train" and r.random() < .5
            t, sp, k, b, RR = mk(r, fr, s, combo, newr, split); tgt = ["eligible", "missing", "blocked", "conflict"][i % 4]; m = len(RR)
            if tgt == "eligible": st = ["sup"] * m
            elif tgt == "missing":
                st = ["sup"] * m
                for j in r.sample(range(m), r.choice([1, 1, 2]) if m > 1 else 1): st[j] = "mis"
            elif tgt == "blocked": st = [r.choice(["sup", "sup", "mis"]) for _ in RR]; st[r.randrange(m)] = "ref"
            else: st = [r.choice(["sup", "sup", "mis", "ref"]) for _ in RR]; st[r.randrange(m)] = "con"
            E = []; pool = lambda v: EA[v] if split == "train" or r.random() < .5 else NEW[split][2][v]
            def one(e, v):
                if v != U and r.random() < .25: return lex(e, s, v), "lex"
                tn, tp = r.choice(pool(v)); return ev(e, s, tp, fm), tn
            for j, ((key, e, sg), x) in enumerate(zip(RR, st)):
                sup, ref = (P, N) if sg > 0 else (N, P)
                for v in {"sup": [sup] * (2 if r.random() < .2 else 1), "ref": [ref], "con": [sup, ref], "mis": [U] if r.random() < .5 else []}[x]: tx, tn = one(e, v); E.append((tx, j, v, tn))
            for _ in range(r.choice([0, 1, 1, 2])):
                if r.random() < .6: j = r.randrange(m); v = r.choice([P, N]); tn, tp = r.choice(pool(v)); E.append((ev(RR[j][1], s2, tp, fm), -1, U, "other_subj"))
                else: E.append((r.choice(irr(fr)).format(s=s) + ".", -1, U, "irr"))
            seen = set(); E = [x for x in E if not (x[0] in seen or seen.add(x[0]))]; r.shuffle(E)
            if not E: E = [(r.choice(irr(fr)).format(s=s) + ".", -1, U, "irr")]
            cells = [[(v if j == q else U) for _, q, v, _ in E] for j in range(m)]; sig = [x[2] for x in RR]; v, mis, rej, conf = judge(sig, cells)
            rows.append(dict(id=f"{split}2-{fid}-{i}", f=fid, s=s, rule=t, spans=[(a, z, g) for a, z, g, _ in sp], names=[t[a:z] for a, z, _, _ in sp], signs=sig, ev=[x[0] for x in E], kinds=[x[3] for x in E], cells=cells, verdict=v, missing=mis, rejected=rej, conflict=conf, kt=k, bt=b, ho=newr, amm=int(k in AMM)))
    return rows
def dump(name, rows):
    b = "".join(json.dumps(x, ensure_ascii=False, sort_keys=True) + "\n" for x in rows).encode("utf8"); open(f"{OUT}/{name}.jsonl", "wb").write(b); h = hashlib.sha256(b).hexdigest(); print(f"{name:14s}{len(rows):6d}  {h[:16]}"); return dict(rows=len(rows), sha256=h)
if __name__ == "__main__":
    from collections import Counter
    M = dict(seed=SEED2, split=SP, cal_only=sorted(CAL_ONLY), test_only=sorted(x[0] for L in (KC, BC, EC[P], EC[N], EC[U]) for x in L), files={})
    for i, s in enumerate(("train", "cal", "test")): p = pairs(s, random.Random(SEED2 + i)); M["files"]["pairs_" + s] = dump("pairs_" + s, p); print("   ", Counter("PNU"[x["y"]] for x in p), Counter(x["kind"] for x in p))
    for i, (s, n) in enumerate((("train", 2), ("cal", 2), ("test", 1))): M["files"]["rules_" + s] = dump("rules_" + s, rules(s, random.Random(SEED2 + 10 + i), n))
    for i, (s, n) in enumerate((("train", 6), ("cal", 12), ("test", 12))): c = cases(s, n, random.Random(SEED2 + 20 + i)); M["files"]["cases_" + s] = dump("cases_" + s, c); print("   ", Counter(x["verdict"] for x in c), round(sum(len(x["ev"]) for x in c) / len(c), 2))
    json.dump(M, open(f"{OUT}/manifest.json", "w", encoding="utf8"), ensure_ascii=False, indent=1)
