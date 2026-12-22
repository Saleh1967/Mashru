"""سجلُّ كلّ كلمةٍ في المودَع: خاناتُها، وقطعُها من MASAQ بخاناتها وأدوارها، وجذرُها.

حلقةُ tabaqat.py نفسُها (الإقران، المحاذاة، أدوارُ الخانات) مُعادةً مولِّدًا يُخرج سجلَّ الكلمة بدل العدّ؛
وشاهدُ التطابق: `check_against_v3` يعيد عدَّ (خانة، دور الحامل، دور الحالة) ويقارنه بـ tabaqat.json.
"""
import sys, csv, json, itertools
from collections import Counter, defaultdict
sys.path.insert(0, "/home/claude/awzan3")
import tabaqat as T
api = T.api


LAM = 22   # حاملُ اللام بترتيب NABT


def move_shamsi(tags, seg_cells):
    """«ال الشمسيّة»: إن خلت قطعةُ ال من خانة اللام وبدأ ما بعدها بنصف إدغام (ساكنٌ يليه حاملُه متحرّكًا)
    فالنصفُ الأوّل أثرُ لام التعريف المدغمة: يُنقل إلى قطعة ال. يُرجع (القطع، عدد المنقول)."""
    seg_cells = [list(x) for x in seg_cells]
    moved = 0
    for si, tag in enumerate(tags[:-1]):
        nxt = seg_cells[si + 1]
        if (tag == "DET" and not any(a // 4 == LAM for a in seg_cells[si])
                and len(nxt) > 1 and nxt[0] % 4 == 3 and nxt[1] // 4 == nxt[0] // 4):
            seg_cells[si].append(nxt.pop(0))
            moved += 1
    return seg_cells, moved


def iter_tokens(fix_shamsi=True):
    assert T.sha(T.QURAN) == T.QURAN_SHA and T.sha(T.MASAQ) == T.MASAQ_SHA
    law = json.load(open(T.LAW, encoding="utf-8"))
    carriers = law["carriers"]
    g = api.gate()
    lines = [v for v in open(T.QURAN, encoding="utf-8").read().split("\n") if v.strip()]
    rows = list(csv.DictReader(open(T.MASAQ, encoding="utf-8-sig", newline="")))
    groups = [list(gr) for _, gr in itertools.groupby(
        rows, key=lambda r: (r["Sura_No"], r["Verse_No"], r["Column5"], r["Word"]))]
    verse_order, by_verse = [], defaultdict(list)
    for gr in groups:
        key = (int(gr[0]["Sura_No"]), int(gr[0]["Verse_No"]))
        if key not in by_verse:
            verse_order.append(key)
        by_verse[key].append(gr)
    roots = {}
    for r in csv.DictReader(open(T.ROOTS, encoding="utf-8"), delimiter="\t"):
        roots[(int(r["line"]), int(r["pos"]))] = r
    cache = {}

    def cells_of(tok):
        if tok not in cache:
            r = g.enter(tok.encode())
            if not isinstance(r, api.Certificate):
                cache[tok] = None
            else:
                atoms = tuple(4 * carriers.index(x[0]) + T.H.index(x[1]) for x in r.atoms)
                cache[tok] = (atoms, T.cluster_cells(tok, carriers))
        return cache[tok]

    for li, line in enumerate(lines, start=1):
        toks = line.split()
        words = [(p, t) for p, t in enumerate(toks, start=1) if not api.is_marker(t)]
        mgr = list(by_verse[verse_order[li - 1]])
        if li > 1 and line.startswith(lines[0]):
            mgr = list(by_verse[(1, 1)]) + mgr
        i = j = 0
        pairs = []
        while i < len(words) and j < len(mgr):
            bw, bm = T.bare(words[i][1]), T.bare(mgr[j][0]["Word"]).replace(" ", "")
            if bw == bm:
                pairs.append((words[i], mgr[j])); i += 1; j += 1
            elif i + 1 < len(words) and bw + T.bare(words[i + 1][1]) == bm:
                i += 2; j += 1
            elif (i + 1 < len(words) and j + 1 < len(mgr)
                  and T.bare(words[i + 1][1]) == T.bare(mgr[j + 1][0]["Word"]).replace(" ", "")):
                i += 1; j += 1
            elif i + 1 == len(words) and j + 1 == len(mgr):
                i += 1; j += 1
            else:
                break
        paired = {}
        for (pos, tok), mg in pairs:
            paired[pos] = mg
        for pos, tok in words:
            got = cells_of(tok)
            rec = {"li": li, "pos": pos, "tok": tok, "cells": list(got[0]) if got else None}
            if got is None:
                rec["status"] = "gate_refused"; yield rec; continue
            if pos not in paired:
                rec["status"] = "unpaired"; yield rec; continue
            mg = paired[pos]
            atoms, cc = got
            if cc is None or [a for c in cc[0] for a in c] != list(atoms):
                rec["status"] = "cluster_mismatch"; yield rec; continue
            segs = [r for r in mg if r["Segmented_Word"] not in ("(null)", "None", "") and r["Morph_type"] != "Other_i3rab"]
            seg_cells = T.align_cells(tok, [r["Segmented_Word"] for r in segs], cc[0])
            if seg_cells is None or [a for x in seg_cells for a in x] != list(atoms):
                rec["status"] = "segments_not_aligned"; yield rec; continue
            # قاعدةُ «ال الشمسيّة» (v4، معلنة): إن خلت قطعةُ ال من خانة اللام وبدأ الجذعُ بعدها بنصف إدغامٍ
            # (ساكنٌ يليه الحاملُ نفسُه متحرّكًا) فذلك النصفُ أثرُ لام التعريف المدغمة: يُنقل إلى قطعة ال.
            seg_cells = [list(x) for x in seg_cells]
            rec["shamsi_moved"] = 0
            if fix_shamsi:
                seg_cells, rec["shamsi_moved"] = move_shamsi([r["Morph_tag"] for r in segs], seg_cells)
            root = roots.get((li, pos))
            rletters = list(root["root"]) if root else []
            mabni = any(r["Invariable_Declinable"] not in ("معرب",) for r in segs if r["Morph_type"] == "Stem")
            marker = next((r["Case_Mood_Marker"] for r in segs if r["Morph_type"] == "Stem"), "")
            out_segs = []
            for r, cells in zip(segs, seg_cells):
                mt, tag = r["Morph_type"], r["Morph_tag"]
                roles = []
                if mt == "Prefix":
                    cr = T.prefix_role(tag)
                    roles = [(cr, "حركة لاصقة" if a % 4 < 3 else "سكون لاصقة") for a in cells]
                    if tag == "DET" and rec["shamsi_moved"] and cells and cells[-1] // 4 != 22 and cells[-1] % 4 == 3:
                        roles[-1] = ("أداة التعريف (لامٌ مدغمة)", "سكون لاصقة")
                elif mt == "Suffix":
                    cr = T.suffix_role(tag)
                    roles = [(cr, "حركة لاصقة" if a % 4 < 3 else "سكون لاصقة") for a in cells]
                else:
                    radix = T.lcs_radicals(rletters, [carriers[a // 4] for a in cells]) if rletters else {}
                    last = len(cells) - 1
                    for ci, a in enumerate(cells):
                        c, v = divmod(a, 4)
                        prev = cells[ci - 1] if ci > 0 else None
                        is_madd = v == 3 and prev is not None and prev % 4 < 3 and \
                            carriers[c] == {0: "ا", 1: "و", 2: "ي"}[prev % 4]
                        if ci in radix:
                            cr = T.RAD[min(radix[ci], 4)]
                        elif is_madd and rletters and T.weak_slot(rletters, radix, ci):
                            cr = T.RAD[min(T.weak_slot(rletters, radix, ci), 4)] + " (معتلّ مدًّا)"
                        elif not rletters:
                            cr = "مكوّن مبني: " + (tag or "؟")
                        elif is_madd:
                            cr = "حرف مدّ"
                        elif ci == 0 and carriers[c] == "ء" and tok[0] == "ا":
                            cr = "همزة وصل"
                        elif ci == last and carriers[c] == "ن" and v == 3 and any(
                                t in tok for t in ("\u064b", "\u064c", "\u064d")):
                            cr = "نون التنوين"
                        else:
                            cr = "زائد بناء"
                        if is_madd:
                            sr = "سكون مدّ"
                        elif cr == "نون التنوين":
                            sr = "سكون تنوين"
                        elif ci == last:
                            if mabni or not rletters:
                                sr = "حركة بناء" if v < 3 else "سكون بناء"
                            elif marker in ("الضمة", "الفتحة", "الكسرة", "السكون"):
                                sr = "علامة إعراب"
                            else:
                                sr = "حركة بنية" if v < 3 else "سكون بنية"
                        else:
                            sr = "حركة بنية" if v < 3 else "سكون بنية"
                        roles.append((cr, sr))
                out_segs.append({"type": mt, "tag": tag, "cells": list(cells), "roles": roles,
                                 "pos_tag": r["Morph_tag"], "synt": r["Syntactic_Role"],
                                 "inv": r["Invariable_Declinable"]})
            # التنوين: الحالةُ قبل نون التنوين علامةُ الإعراب (كما في v3، عبر حدود القطع)
            flat = [(si, k) for si, s in enumerate(out_segs) for k in range(len(s["cells"]))]
            for t, (si, k) in enumerate(flat):
                if t + 1 < len(flat):
                    s2, k2 = flat[t + 1]
                    if out_segs[s2]["roles"][k2][0] == "نون التنوين" and out_segs[si]["roles"][k][1].startswith("حركة"):
                        out_segs[si]["roles"][k] = (out_segs[si]["roles"][k][0], "علامة إعراب")
            rec.update(status="aligned", segs=out_segs, root="".join(rletters))
            yield rec


def check_against_v3(records):
    occ = Counter()
    for rec in records:
        if rec["status"] == "aligned":
            for s in rec["segs"]:
                for a, (cr, sr) in zip(s["cells"], s["roles"]):
                    occ[(a, cr, sr)] += 1
        elif rec["status"] in ("cluster_mismatch", "segments_not_aligned"):
            for a in rec["cells"]:
                occ[(a, "غير محاذاة", "غير محاذاة")] += 1
        elif rec["status"] == "unpaired":
            for a in rec["cells"]:
                occ[(a, "بلا شاهد", "بلا شاهد")] += 1
    v3 = {(a, cr, sr): n for a, cr, sr, n in json.load(open("/home/claude/awzan3/tabaqat.json"))["cell_roles"]}
    return occ == Counter(v3), sum(occ.values()), sum(v3.values())


if __name__ == "__main__":
    v3 = list(iter_tokens(fix_shamsi=False))
    print("without the shamsi rule, identical to v3 cell roles:", check_against_v3(v3))
    recs = list(iter_tokens())
    print("shamsi cells moved to the article:", sum(r.get("shamsi_moved", 0) for r in recs))
    json.dump(recs, open("kalimat.json", "w"), ensure_ascii=False)
    print(Counter(r["status"] for r in recs))
    print("identical to v3 cell roles:", check_against_v3(recs))
