#!/usr/bin/env python3
"""جداولُ الطبقتين: الولاداتُ برقمها الفريد، وجردُ الأدوار، ووحداتُ cvv — من tabaqat.json وlaw_levels.json."""
import csv
import json
from collections import Counter, defaultdict

LAW = "/home/claude/sonaiso/nabt/src/nabt/data/law.json"
car = json.load(open(LAW, encoding="utf-8"))["carriers"]
H = "َُِْ"
HN = ("فتحة", "ضمّة", "كسرة", "سكون")
name = lambda a: car[a // 4] + H[a % 4]
T = json.load(open("tabaqat.json"))
LV = json.load(open("law_levels.json"))
L1 = set(LV["L1"])

# ---- الولادات: (خانة، دورُ الحامل، دورُ الحالة) — رقمٌ فريد n = 116·r + a، وr رتبةُ زوج الدورين مرتّبًا
pairs = sorted({(c, s) for _, c, s, _ in T["cell_roles"]})
rid = {p: i for i, p in enumerate(pairs)}
with open("wiladat_cv.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(["n", "r", "id", "الخانة", "دور الحامل", "دور الحالة", "العدد"])
    for a, c, s, n in sorted(T["cell_roles"], key=lambda x: (rid[(x[1], x[2])], x[0])):
        r = rid[(c, s)]
        w.writerow([116 * r + a, r, a, name(a), c, s, n])
ns = [116 * rid[(c, s)] + a for a, c, s, n in T["cell_roles"]]
assert len(ns) == len(set(ns)), "رقمُ الولادة غيرُ فريد"

# ---- جردُ الأدوار: لكلّ دورِ حاملٍ خاناتُه المستعملة، والمهملُ = المرخَّص بلا شاهدٍ في الدور، والممتنعُ 3
inv = defaultdict(Counter)
for a, c, s, n in T["cell_roles"]:
    inv[c][a] += n
rows = []
for c, cnt in sorted(inv.items(), key=lambda x: -sum(x[1].values())):
    used = sorted(cnt, key=lambda a: -cnt[a])
    rows.append({
        "role": c, "occurrences": sum(cnt.values()), "used_cells": len(used),
        "unused_licensed": len(L1) - len([a for a in used if a in L1]),
        "outside_law": len([a for a in used if a not in L1]),
        "few_witness_cells(<10)": [name(a) for a in used if cnt[a] < 10],
        "cells": [f"{name(a)}:{cnt[a]}" for a in used[:20]],
    })
with open("jard_adwar_cv.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(["دور الحامل", "الوقوعات", "خانات مستعملة", "مرخَّصة مهملة في الدور", "خارج القانون",
                "خانات بشواهد أقلّ من 10 (تُراجع)", "أكثر الخانات"])
    for r in rows:
        w.writerow([r["role"], r["occurrences"], r["used_cells"], r["unused_licensed"], r["outside_law"],
                    " ".join(r["few_witness_cells(<10)"]), " ".join(r["cells"])])

# ---- وحداتُ cvv: 87 مرشّحًا
lic2 = {tuple(u) for u in LV["cvv_licensed"]}
cls2 = {}
for i, g in enumerate(LV["classes2"]):
    for u in g:
        cls2[tuple(u)] = i
occ2 = Counter()
roles2 = defaultdict(Counter)
for a, m, role, n in T["cvv_roles"]:
    occ2[(a, m)] += n
    roles2[(a, m)][role] += n
with open("wahadat_cvv.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(["الوحدة", "حكم القانون", "صنف القانون (الحامل)", "العدد في المودع", "الحكم", "أكثر الأدوار"])
    for a, m in LV["cvv_candidates"]:
        u = (a, m)
        law = "مرخَّص" if u in lic2 else "ممتنع"
        n = occ2[u]
        verdict = "ممتنع" if law == "ممتنع" else ("مستعمل" if n else "مهمل")
        top = "؛ ".join(f"{k}:{v}" for k, v in roles2[u].most_common(3))
        w.writerow([name(a) + name(m), law, car[a // 4] if u in lic2 else "-", n, verdict, top])

summary = {
    "cells_total": T["stat"]["deposit_certified_cells"],
    "cells_with_witnessed_role": T["stat"]["cells_in_table"] - sum(
        n for a, c, s, n in T["cell_roles"] if c in ("غير محاذاة", "بلا شاهد")),
    "role_pairs": len(pairs), "births": len(T["cell_roles"]),
    "carrier_roles": len(inv),
    "cvv": {"candidates": len(LV["cvv_candidates"]), "licensed": len(lic2), "law_classes": len(LV["classes2"]),
            "used": sum(1 for u in lic2 if occ2[u]), "unused_licensed": sum(1 for u in lic2 if not occ2[u]),
            "occurrences": sum(occ2.values())},
    "inventory_core": {r["role"]: r["cells"][:8] for r in rows if r["role"] in (
        "أداة ربط متصلة", "حرف جر متصل", "حرف استقبال", "همزة استفهام", "حرف مضارعة", "ضمير متصل",
        "أداة التعريف", "سابقة أمر", "نون التنوين", "همزة وصل")},
}
json.dump(summary, open("jadawil_summary.json", "w"), ensure_ascii=False, indent=1)
print(json.dumps(summary, ensure_ascii=False, indent=1))
