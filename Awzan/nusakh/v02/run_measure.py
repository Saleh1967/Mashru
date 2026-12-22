#!/usr/bin/env python3
"""القياس: يرفض العملَ إن خالفت الشيفرةُ أو البياناتُ البروتوكولَ المسجَّلَ قبله.

  python3 run_measure.py register          # يكتب protocol.json (قبل أيّ قياس)
  python3 run_measure.py dev               # يختار العمقَ بالقاعدة المسجَّلة
  python3 run_measure.py test              # مرّةً واحدة، بالعمق المختار على التطوير
"""
from __future__ import annotations

import hashlib
import json
import math
import random
import sys
from collections import Counter, defaultdict

import awzan as A

FILES = ["awzan.py", "run_measure.py", "qaida116.py",
         "/home/claude/awzan/qanun_classes.json", "/home/claude/awzan/gen_qanun_cert.py",
         "/home/claude/awzan/lean/Awzan.lean", "/home/claude/awzan/lean/AwzanQanun.lean",
         "/home/claude/awzan/lean/AwzanQanunData.lean", "/home/claude/awzan/lean/AwzanQaida.lean",
         "/home/claude/awzan/lean/AwzanWazn.lean"]

PROTOCOL = {
    "title": "الأوزان الليفيّة المرخَّصة v2 — القاعدةُ الموسَّعة بالبوّابة الرسميّة",
    "supersedes": "c05099eaf426d580020968f3eb32badebf4849cdb9a96ff47c41f2a75bec6979 (الحسّ فيه gate.bridge)",
    "deposit": {"path": A.QURAN, "sha256": A.QURAN_SHA},
    "law": {"path": A.LAW_PATH, "sha256": A.LAW_SHA, "mode": "wasl (final_wasl)",
            "context": "صنفٌ من أصناف أصغر آلة (54)"},
    "sense": "Alghanem gate.api.enter (البوّابةُ الرسميّة، DAL_LOCK)، كلمةً كلمة، سياقُ الابتداء والاستمرار؛ رموزُ الطبعة <sel> ليست كلمات",
    "unit": "كتلةٌ بين بسملتين مرصودتين من نصّ الملف؛ وتُحذف البسملةُ من صدر الكتلة",
    "split": "test: block % 10 == 9؛ dev: block % 10 == 4؛ train: الباقي",
    "train_events": "الكلماتُ الجاهزةُ المرخَّصةُ من التدريب وحدَها",
    "models": {
        "law_d0/d1/d2": "ويتن–بِل ليفيّ مقيَّدٌ بالقانون، سياقٌ يرى 0/1/2 خانةً سابقة",
        "nolaw_d2": "الشيءُ نفسُه بلا قانونٍ ولا صنف (كلُّ المقاطع جائزة)",
        "law_uniform": "القانونُ وحدَه: توزيعٌ منتظمٌ على المقاطع المرخَّصة",
        "unigram_fiber": "أكثرُ حالةٍ لكلّ حاملٍ في التدريب، بلا قانونٍ ولا سياق",
        "memory": "أكثرُ قراءةٍ لقاعدة الحوامل نفسها في التدريب؛ وغيرُ المرئيّ خطأ",
        "memory_then_law": "الذاكرةُ إن رُئيت القاعدة، وإلّا law_d*",
    },
    "metrics": ["sense coverage (tokens READY)", "law coverage (READY tokens whose gold is licensed)",
                "word accuracy over READY tokens", "letter (fiber) accuracy, internal vs final",
                "fiber bit budget per word: U=2n, Lambda=log2|S_L|, ell=-log2 P(gold|base,S_L)",
                "bits per symbol on licensed gold: uniform117, law_uniform, law_d*",
                "seen vs unseen base (in train)"],
    "selection_rule": "d* = argmin over d∈{0,1,2} of mean ell per word on dev (licensed gold); ties → smaller d",
    "bootstrap": {"unit": "test block", "resamples": 2000, "seed": 20261219,
                  "pairs": ["law_d* − memory", "law_d* − nolaw_d2", "law_d* − unigram_fiber",
                            "memory_then_law − memory"]},
    "test_runs": "مرّةٌ واحدة بعد اختيار d*؛ وتُنشر كلُّ النماذج",
}


def shas():
    return {f: hashlib.sha256(open(f, "rb").read()).hexdigest() for f in FILES}


def register():
    proto = dict(PROTOCOL, files=shas())
    blob = json.dumps(proto, ensure_ascii=False, indent=1, sort_keys=True).encode()
    open("protocol.json", "wb").write(blob)
    print("protocol sha256:", hashlib.sha256(blob).hexdigest())


def check_protocol():
    proto = json.load(open("protocol.json", encoding="utf-8"))
    now = shas()
    bad = [f for f in FILES if proto["files"].get(f) != now[f]]
    if bad:
        sys.exit(f"REFUSED: files changed after registration: {bad}")
    return hashlib.sha256(open("protocol.json", "rb").read()).hexdigest()


def letter_expect_uniform(law, cs, gold):
    """التوقّعُ الدقيق لعدد الحروف الصحيحة تحت التوزيع المنتظم على المرخَّص (أماميّ–خلفيّ بالعدّ)."""
    n = len(cs)
    F = [Counter() for _ in range(n + 1)]
    F[0][0] = 1
    for i, c in enumerate(cs):
        for q, m in F[i].items():
            _, fibers = law.sets(q)
            for v in fibers.get(c, []):
                F[i + 1][law.step(q, 4 * c + v)] += m
    B = [Counter() for _ in range(n + 1)]
    for q in F[n]:
        if law.final(q):
            B[n][q] = 1
    for i in range(n - 1, -1, -1):
        c = cs[i]
        for q in F[i]:
            _, fibers = law.sets(q)
            B[i][q] = sum(B[i + 1].get(law.step(q, 4 * c + v), 0) for v in fibers.get(c, []))
    total = sum(F[n][q] for q in F[n] if law.final(q))
    if total == 0:
        return 0.0, 0
    hits = 0
    for i, c in enumerate(cs):
        a = gold[i]
        for q, m in F[i].items():
            if law.allowed(q, a):
                hits += m * B[i + 1].get(law.step(q, a), 0)
    return hits / total, total


def run(stage: str, depth_choice: int | None = None):
    proto_sha = check_protocol()
    law = A.Law()
    free = A.FreeLaw()
    sense = A.Sense(law)
    verses, n_blocks = A.load_blocks()
    tokens = defaultdict(list)
    markers = Counter()
    for block, v in verses:
        for w in v.split():
            if not sense.is_word(w):
                markers[A.split_of(block)] += 1
                continue
            tokens[A.split_of(block)].append((block, w))

    train_ready, train_lic = [], []
    for _, w in tokens["train"]:
        atoms, st, _ = sense.read(w)
        if atoms is not None:
            train_ready.append(atoms)
            if law.licensed(atoms):
                train_lic.append(atoms)
    models = {f"law_d{d}": A.FiberedWB(law, d) for d in (0, 1, 2)}
    models["nolaw_d2"] = A.FiberedWB(free, 2)
    for m in models.values():
        m.fit(train_lic)
    memory = defaultdict(Counter)
    uni = defaultdict(Counter)
    for atoms in train_ready:
        memory[tuple(a // 4 for a in atoms)][atoms] += 1
        for a in atoms:
            uni[a // 4][a % 4] += 1

    names = ["law_d0", "law_d1", "law_d2", "nolaw_d2"]
    agg = defaultdict(float)
    per_block = defaultdict(lambda: defaultdict(float))
    sense_reasons = Counter()
    for block, w in tokens[stage]:
        agg["tokens"] += 1
        atoms, st, reasons = sense.read(w)
        if atoms is None:
            agg["sense_gap"] += 1
            for r in set(reasons):
                sense_reasons[r] += 1
            continue
        agg["ready"] += 1
        g, cs, n = atoms, tuple(a // 4 for a in atoms), len(atoms)
        lic = law.licensed(g)
        seen = cs in memory
        agg["letters"] += n
        agg["final_letters"] += 1
        agg["internal_letters"] += n - 1
        agg["seen"] += seen
        pb = per_block[block]
        pb["ready"] += 1
        if lic:
            agg["licensed"] += 1
            agg["U_bits"] += 2 * n
        preds = {}
        for name in names:
            best, logz, cnt = A.decode(models[name], cs)
            preds[name] = best
            if lic and name.startswith("law"):
                gb = models[name].word_bits(g)
                ell = logz + sum(x + y for x, y in gb)
                agg[f"{name}.ell"] += ell
                agg[f"{name}.sym_bits"] += sum(x + y for x, y in gb)
            if name == "nolaw_d2":
                gb = models[name].word_bits(g)
                agg[f"{name}.ell"] += logz + sum(x + y for x, y in gb)
        if lic:
            cntL = A.count_licensed(law, cs)
            agg["Lambda_bits"] += math.log2(cntL)
            agg["symbols"] += n + 1
            q = 0
            for a in g:
                cars, fibers = law.sets(q)
                agg["law_uniform.sym_bits"] += math.log2(sum(len(f) for f in fibers.values()) + int(law.final(q)))
                q = law.step(q, a)
            agg["law_uniform.sym_bits"] += math.log2(sum(len(f) for f in law.sets(q)[1].values()) + 1)
            ex_letters, _ = letter_expect_uniform(law, cs, g)
            agg["law_uniform.word"] += 1.0 / cntL
            agg["law_uniform.letters"] += ex_letters
        # memory
        if seen:
            preds["memory"] = memory[cs].most_common(1)[0][0]
        else:
            preds["memory"] = None
        preds["unigram_fiber"] = tuple(4 * c + max(range(4), key=lambda v: (uni[c][v], -v)) for c in cs)
        for name in list(preds):
            p = preds[name]
            ok_word = p == g
            agg[f"{name}.word"] += ok_word
            pb[f"{name}.word"] += ok_word
            if seen:
                agg[f"{name}.word_seen"] += ok_word
            else:
                agg[f"{name}.word_unseen"] += ok_word
            if p is not None:
                agg[f"{name}.letters"] += sum(x == y for x, y in zip(p, g))
                agg[f"{name}.final"] += p[-1] == g[-1]
                agg[f"{name}.internal"] += sum(x == y for x, y in zip(p[:-1], g[:-1]))
        # الذاكرة ثمّ القانون: يُملأ بعد اختيار العمق
        for d in (0, 1, 2):
            p = preds["memory"] if seen else preds[f"law_d{d}"]
            ok = p == g
            agg[f"memory_then_law_d{d}.word"] += ok
            pb[f"memory_then_law_d{d}.word"] += ok
            if p is not None:
                agg[f"memory_then_law_d{d}.letters"] += sum(x == y for x, y in zip(p, g))

    res = {"stage": stage, "protocol_sha256": proto_sha, "blocks_total": n_blocks,
           "markers_excluded": markers[stage],
           "blocks_in_stage": len(per_block), "train_ready_tokens": len(train_ready),
           "train_licensed_tokens": len(train_lic), "gate_version": sense.version,
           "agg": dict(agg), "sense_reasons_tokens": dict(sense_reasons.most_common())}
    if stage == "dev":
        ells = {d: agg[f"law_d{d}.ell"] / agg["licensed"] for d in (0, 1, 2)}
        dstar = min(ells, key=lambda d: (ells[d], d))
        res["dev_mean_ell"] = ells
        res["d_star"] = dstar
    else:
        dstar = depth_choice
        res["d_star"] = dstar
        rng = random.Random(PROTOCOL["bootstrap"]["seed"])
        blocks = sorted(per_block)
        pairs = {"law_d*−memory": (f"law_d{dstar}", "memory"),
                 "law_d*−nolaw_d2": (f"law_d{dstar}", "nolaw_d2"),
                 "law_d*−unigram_fiber": (f"law_d{dstar}", "unigram_fiber"),
                 "memory_then_law−memory": (f"memory_then_law_d{dstar}", "memory")}
        boots = {}
        for label, (x, y) in pairs.items():
            diffs = []
            for _ in range(PROTOCOL["bootstrap"]["resamples"]):
                sample = [rng.choice(blocks) for _ in blocks]
                tot = sum(per_block[b]["ready"] for b in sample)
                dx = sum(per_block[b][f"{x}.word"] for b in sample) / tot
                dy = sum(per_block[b][f"{y}.word"] for b in sample) / tot
                diffs.append(dx - dy)
            diffs.sort()
            boots[label] = [diffs[int(0.025 * len(diffs))], diffs[int(0.975 * len(diffs)) - 1]]
        res["bootstrap_word_acc_diff_95"] = boots
    json.dump(res, open(f"results_{stage}.json", "w"), ensure_ascii=False, indent=1)
    return res


if __name__ == "__main__":
    cmd = sys.argv[1]
    if cmd == "register":
        register()
    elif cmd == "dev":
        r = run("dev")
        print(json.dumps({"d_star": r["d_star"], "dev_mean_ell": r["dev_mean_ell"]}))
    elif cmd == "test":
        dev = json.load(open("results_dev.json"))
        r = run("test", dev["d_star"])
        print("done", r["d_star"])
