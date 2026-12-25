"""تصحيحُ جداول v3 بقاعدة «ال الشمسيّة»: يُبنى tabaqat.json مصحَّحًا من kalimat.json ثمّ يُشغَّل jadawil.py كما هو."""
import json, subprocess, shutil
from collections import Counter, defaultdict
recs = json.load(open("kalimat.json"))
occ, cvv, ex = Counter(), Counter(), defaultdict(list)
for r in recs:
    if r["status"] == "aligned":
        flat = [(a, cr, sr) for s in r["segs"] for a, (cr, sr) in zip(s["cells"], s["roles"])]
        for a, cr, sr in flat:
            occ[(a, cr, sr)] += 1
            if len(ex[(cr, sr)]) < 3 and r["tok"] not in ex[(cr, sr)]:
                ex[(cr, sr)].append(r["tok"])
        for t in range(len(flat) - 1):
            a, cr, _ = flat[t]; m, mr, msr = flat[t + 1]
            if a % 4 < 3 and msr == "سكون مدّ":
                cvv[(a, m, cr + " + " + mr)] += 1
    elif r["status"] in ("cluster_mismatch", "segments_not_aligned"):
        for a in r["cells"]: occ[(a, "غير محاذاة", "غير محاذاة")] += 1
    elif r["status"] == "unpaired":
        for a in r["cells"]: occ[(a, "بلا شاهد", "بلا شاهد")] += 1
v3 = json.load(open("/home/claude/awzan3/tabaqat.json"))
out = {"stat": dict(v3["stat"], shamsi_cells_moved_to_article=sum(r.get("shamsi_moved", 0) for r in recs)),
       "cell_roles": [[a, cr, sr, n] for (a, cr, sr), n in sorted(occ.items())],
       "cvv_roles": [[a, m, role, n] for (a, m, role), n in sorted(cvv.items())],
       "examples": {f"{k[0]} | {k[1]}": v for k, v in ex.items()}}
json.dump(out, open("v3_musahhah/tabaqat.json", "w"), ensure_ascii=False, indent=0)
shutil.copy("/home/claude/awzan3/law_levels.json", "v3_musahhah/law_levels.json")
subprocess.run(["python3", "/home/claude/awzan3/jadawil.py"], cwd="v3_musahhah", check=True)
print("cells:", sum(occ.values()), "births (cell × role pair):", len(occ), "role pairs:", len({(c, s) for _, c, s in occ}),
      "carrier roles:", len({c for _, c, _ in occ}), "cvv occurrences:", sum(cvv.values()))
old = Counter(); new = Counter()
for a, cr, sr, n in v3["cell_roles"]: old[cr] += n
for (a, cr, sr), n in occ.items(): new[cr] += n
print({k: (old[k], new[k]) for k in sorted(set(old) | set(new)) if old[k] != new[k]})
