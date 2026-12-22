#!/usr/bin/env python3
"""القاعدةُ الموسَّعة: الحسُّ بالبوّابة الرسميّة، وإحصاءُ توافيق الـ116 كلِّها بأحكامها الثلاثة.

الحسّ   : gate.api.enter (Alghanem@9d8fa03) — المدخلُ الرسميّ الوحيد، بقواعد الطبعة الاثنتي عشرة.
القانون : law.json من NABT (مطابِقٌ للقانون المنسوخ في Lean: table_conforms)، بأصنافه الـ54.
الحكم   : لكلّ توفيقةٍ (خانة، موضع) و(صنف، خانة):
          ممتنع — القانونُ لا يرخّصها؛ مهمل — يرخّصها ولا شاهدَ لها في المودَع؛ مستعمل — لها شاهد.
"""
from __future__ import annotations

import hashlib
import json
import sys
from collections import Counter, defaultdict

ALGHANEM = "/home/claude/saleh1967/alghanem"
QURAN = f"{ALGHANEM}/corpora/quran-simple-enhanced.txt"
QURAN_SHA = "37633090743d403886b334d12dd911d1994e49767faa9f2be0f01fd48b466c5a"
LAW_PATH = "/home/claude/sonaiso/nabt/src/nabt/data/law.json"
LAW_SHA = "14e32ae208ac5ed2f754e83506e72133d0962756ef0c944d12370746febddcdd"
CLASSES = "/home/claude/awzan/qanun_classes.json"
HARAKAT = ("\u064e", "\u064f", "\u0650", "\u0652")
HNAME = ("فتحة", "ضمّة", "كسرة", "سكون")


def load_law():
    raw = open(LAW_PATH, "rb").read()
    assert hashlib.sha256(raw).hexdigest() == LAW_SHA
    law = json.loads(raw)
    T = [[e[0] for e in row] for row in law["transitions"]]
    cert = json.load(open(CLASSES))
    assert cert["law_sha256"] == LAW_SHA
    return law["carriers"], T, law["final_wasl"], cert


class Sense:
    """البوّابةُ الرسميّة: كلمةً كلمة في سياق الابتداء والاستمرار (gate.api.gate())."""

    def __init__(self, carriers):
        sys.path.insert(0, ALGHANEM)
        from gate import api  # noqa: E402
        self.api = api
        self.g = api.gate()
        self.carriers = carriers
        self.cache: dict[str, tuple] = {}

    def read(self, w: str):
        if w not in self.cache:
            api = self.api
            if api.is_marker(w):
                self.cache[w] = (None, "MARKER", ())
            else:
                r = self.g.enter(w.encode("utf-8"))
                if isinstance(r, api.Certificate):
                    atoms = tuple(4 * self.carriers.index(x[0]) + HARAKAT.index(x[1]) for x in r.atoms)
                    self.cache[w] = (atoms, "CERT", tuple(e[0] for e in r.residue))
                else:
                    self.cache[w] = (None, r.status, r.reasons)
        return self.cache[w]


def main():
    carriers, T, FW, cert = load_law()
    kappa, dead, K = cert["cls_table"], cert["dead_class"], cert["classes"]
    reach, rep = cert["reach"], cert["rep"]

    def allowed(q, a):
        return kappa[T[q][a]] != dead

    raw = open(QURAN, "rb").read()
    assert hashlib.sha256(raw).hexdigest() == QURAN_SHA
    verses = [v for v in raw.decode("utf-8").split("\n") if v.strip()]
    tokens = [w for v in verses for w in v.split()]
    sense = Sense(carriers)

    status = Counter()
    rules = Counter()
    law_ok = Counter()
    law_fail_forms = Counter()
    cell = Counter()
    pos = defaultdict(Counter)        # (position) -> cell counts
    ctx = Counter()                    # (class, cell) attestations
    for w in tokens:
        atoms, st, extra = sense.read(w)
        status[st] += 1
        if atoms is None:
            continue
        for r in set(extra):
            rules[r] += 1
        # القانون على صورة البوّابة
        q, ok = 0, True
        for a in atoms:
            if not allowed(q, a):
                ok = False
                break
            ctx[(kappa[q], a)] += 1
            q = T[q][a]
        ok = ok and bool(FW[q])
        law_ok[ok] += 1
        if not ok:
            law_fail_forms[w] += 1
        n = len(atoms)
        for i, a in enumerate(atoms):
            cell[a] += 1
            p = "single" if n == 1 else "initial" if i == 0 else "final" if i == n - 1 else "medial"
            pos[p][a] += 1

    # جانبُ القانون، لكلّ خانة: في أيّ موضعٍ يرخّصها؟
    live = {q for q in reach if kappa[q] != dead}
    # الحالاتُ التي منها ختمٌ بعد k خانة على الأقلّ
    can_end_now = {q for q in live if FW[q]}
    can_continue = {q for q in live if any(allowed(q, a) and T[q][a] in can_end_now
                                            for a in range(116))} | set()
    # إغلاقٌ: q يقبل امتدادًا مرخَّصًا ينتهي بختم بعد خانةٍ أو أكثر
    changed = True
    while changed:
        changed = False
        for q in live:
            if q not in can_continue and any(allowed(q, a) and T[q][a] in can_continue for a in range(116)):
                can_continue.add(q)
                changed = True
    reached_nonempty = {T[q][a] for q in reach for a in range(116) if allowed(q, a)}

    def law_pos(a):
        return {
            "single": allowed(0, a) and T[0][a] in can_end_now,
            "initial": allowed(0, a) and T[0][a] in can_continue,
            "medial": any(allowed(q, a) and T[q][a] in can_continue for q in reached_nonempty),
            "final": any(allowed(q, a) and T[q][a] in can_end_now for q in reached_nonempty),
        }

    table = []
    verdicts = Counter()
    for a in range(116):
        c, v = divmod(a, 4)
        lp = law_pos(a)
        row = {"id": a, "cell": carriers[c] + HARAKAT[v], "carrier": carriers[c], "haraka": HNAME[v],
               "count": cell[a], "positions": {}}
        any_licensed = any(lp.values())
        for p in ("single", "initial", "medial", "final"):
            n = pos[p][a]
            verdict = "مستعمل" if n > 0 else ("مهمل" if lp[p] else "ممتنع")
            if n > 0 and not lp[p]:
                verdict = "مستعمل_خارج_القانون"
            row["positions"][p] = {"count": n, "law": lp[p], "verdict": verdict}
            verdicts[(p, verdict)] += 1
        row["overall"] = ("مستعمل" if cell[a] > 0 else ("مهمل" if any_licensed else "ممتنع"))
        verdicts[("overall", row["overall"])] += 1
        table.append(row)

    # (صنف، خانة): 54 × 116
    pair_verdict = Counter()
    pair_rows = []
    for k in range(K):
        q = rep[k]
        for a in range(116):
            if k == kappa[96] or not allowed(q, a):
                v = "ممتنع"
            elif ctx[(k, a)] > 0:
                v = "مستعمل"
            else:
                v = "مهمل"
            pair_verdict[v] += 1
            pair_rows.append((k, a, v, ctx[(k, a)]))

    summary = {
        "tokens": len(tokens),
        "sense_status_tokens": dict(status),
        "words_excluding_markers": len(tokens) - status["MARKER"],
        "certified_share_of_words": status["CERT"] / (len(tokens) - status["MARKER"]),
        "residue_rules_used_tokens": dict(rules.most_common()),
        "nabt_law_on_certified_tokens": {"licensed": law_ok[True], "not_licensed": law_ok[False]},
        "nabt_law_failures_top": law_fail_forms.most_common(25),
        "nabt_law_failure_forms": len(law_fail_forms),
        "cells_overall": {k[1]: n for k, n in verdicts.items() if k[0] == "overall"},
        "cells_by_position": {p: {k[1]: n for k, n in verdicts.items() if k[0] == p}
                              for p in ("single", "initial", "medial", "final")},
        "class_cell_pairs": dict(pair_verdict),
        "unattested_licensed_cells": [r["cell"] for r in table if r["overall"] == "مهمل"],
        "forbidden_cells": [r["cell"] for r in table if r["overall"] == "ممتنع"],
        "attested_outside_law": [(r["cell"], p) for r in table for p, x in r["positions"].items()
                                 if x["verdict"] == "مستعمل_خارج_القانون"],
    }
    json.dump({"summary": summary, "cells": table,
               "class_cell": [{"class": k, "cell": a, "verdict": v, "count": n} for k, a, v, n in pair_rows]},
              open("qaida116.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps(summary, ensure_ascii=False, indent=1)[:6000])


if __name__ == "__main__":
    main()
