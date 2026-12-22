"""تعيينُ الدور بالصيغة المشكولة: جدولُ (قالبٌ مشكول ← دور) من جذوع المصحف، ثمّ يُطبَّق على صيغ لين.

* **من المصحف**: خلايا QAC بصورة الوقف (`tayy.pause`، عرفُ مفاتيح لين: الطرفُ مجرّد)، وجذرُها، ودورُها من وسم MASAQ.
* **يُقاس الجدولُ** على آياتٍ محجوبةٍ رقمُها ≡ 0 (mod 5).
* **ثمّ يُطبَّق** على 37,553 زوجًا (صيغة، جذر) من لين (`tayy.lane_pairs`)، ويقارَن بليف الرسم (`dalala.roles_of`)."""
import csv, gzip, json, re, sys
from collections import Counter, defaultdict
sys.path.insert(0, "/home/claude/awzan8"); sys.path.insert(0, "/home/claude/awzan9")
import tayy as T
import dalala as D


def quran_vocalized():
    raw = gzip.decompress(open(T.QAC, "rb").read()).decode("utf-8")
    stem = {}
    for ln in raw.splitlines():
        p = ln.split("\t")
        if len(p) == 4 and p[0].startswith("(") and p[3].startswith("STEM|") and "ROOT:" in p[3]:
            s, a, w, _ = map(int, p[0].strip("()").split(":"))
            r = re.search(r"ROOT:([^|]+)", p[3]).group(1)
            cells = T.bw_cells(p[1])
            if cells:
                stem[(s, a, w)] = (T.pause(cells), tuple(T.car(T.BW[x]) for x in r if x in T.BW))
    rd = csv.reader(open(D.C + "MASAQ.csv", encoding="utf-8-sig"))
    h = next(rd); ix = {k: i for i, k in enumerate(h)}
    out = []
    for r in rd:
        if len(r) < len(h) or r[ix["Morph_type"]] != "Stem" or r[ix["Morph_tag"]] not in D.ROLE:
            continue
        key = (int(r[ix["Sura_No"]]), int(r[ix["Verse_No"]]), int(r[ix["Column5"]]))
        if key in stem:
            w, root = stem[key]
            out.append((w, root, D.ROLE[r[ix["Morph_tag"]]], key[1]))
    return out


def pat(w, root):
    A = T.alignments(w, root)
    return (A[0], len(root)) if A else None


def main():
    Q = quran_vocalized()
    tab_tr, tab = defaultdict(Counter), defaultdict(Counter)
    for w, root, role, a in Q:
        p = pat(w, root)
        if p:
            tab[p][role] += 1
            if a % 5:
                tab_tr[p][role] += 1
    st = Counter()
    for w, root, role, a in Q:
        if a % 5:
            continue
        st["held_n"] += 1
        p = pat(w, root)
        roles = set(tab_tr.get(p, {})) if p else set()
        if not roles:
            st["held_unseen"] += 1
            continue
        st["held_contains"] += role in roles
        st["held_unique_right"] += roles == {role}
    L = T.lane_pairs()
    lane, sizes = Counter(), []
    for w, root in L:
        lane["n"] += 1
        p = pat(w, root)
        roles = set(tab.get(p, {})) if p else set()
        if not roles:
            lane["unseen"] += 1
            continue
        lane["with_roles"] += 1
        lane["unique"] += len(roles) == 1
        lane["event_only"] += all(r in D.EVENT for r in roles)
        sizes.append(len(roles))
    res = {"quran_stems": len(Q), "patterns": len(tab), "heldout": dict(st),
           "heldout_pct": {k: round(100 * st[k] / st["held_n"], 2) for k in ("held_contains", "held_unique_right", "held_unseen")},
           "lane": dict(lane), "lane_pct": {k: round(100 * lane[k] / lane["n"], 2) for k in ("with_roles", "unique", "unseen")},
           "lane_roles_median": sorted(sizes)[len(sizes) // 2] if sizes else None}
    json.dump(res, open("lane_roles.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps(res, ensure_ascii=False))


if __name__ == "__main__":
    main()
