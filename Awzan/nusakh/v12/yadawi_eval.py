"""دقّةُ المدخل واستيفاؤه على عيّنةٍ معلَّمةٍ باليد: جذورُ المداخل المعلَّمة مقابلَ جذور المحلّل وجذور الوقوع."""
import sys
sys.path.insert(0, "/home/claude/awzan12")
import madakhil as K

def evaluate(path):
    hand = {}
    for l in open(path, encoding="utf-8"):
        if l.startswith("#") or not l.strip():
            continue
        parts = l.rstrip("\n").split("\t")
        hand[int(parts[0])] = parts[1].split() if len(parts) > 1 else []
    ns = {nd["id"]: nd for nd in K.nodes()}
    d = K.G.read_skeletons()
    tot = {"hand": 0, "parser": 0, "hit_parser": 0, "occ": 0, "hit_occ": 0}
    per = {}
    for n, ws in hand.items():
        H = set(K.roots_of(ws, d))
        cl = K.classify(ns[n]["body"])
        P = set(K.roots_of([w for w, k in cl if k == "madkhal"], d))
        O = set(K.roots_of([w for w, k in cl], d))
        per[n] = {"hand": sorted(H), "parser_only": sorted(P - H), "missed": sorted(H - P)}
        tot["hand"] += len(H); tot["parser"] += len(P); tot["hit_parser"] += len(H & P)
        tot["occ"] += len(O); tot["hit_occ"] += len(H & O)
    tot["precision_parser"] = round(100 * tot["hit_parser"] / max(1, tot["parser"]), 1)
    tot["recall_parser"] = round(100 * tot["hit_parser"] / max(1, tot["hand"]), 1)
    tot["precision_occ"] = round(100 * tot["hit_occ"] / max(1, tot["occ"]), 1)
    tot["recall_occ"] = round(100 * tot["hit_occ"] / max(1, tot["hand"]), 1)
    return tot, per

if __name__ == "__main__":
    import json
    tot, per = evaluate(sys.argv[1])
    print(json.dumps(tot, ensure_ascii=False))
    for n, v in per.items():
        print(n, json.dumps(v, ensure_ascii=False))
