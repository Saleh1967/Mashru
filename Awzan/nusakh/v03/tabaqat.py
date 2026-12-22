#!/usr/bin/env python3
"""ولادةُ الخانات في أدوارها: كلُّ خانةٍ في كلّ كلمةٍ من المودَع ← (دورُ الحامل، دورُ الحالة).

الدالُّ: البوّابةُ الرسميّة gate.api.enter (الخانات)، وجسرُها لربط العنقود بخاناته.
الشاهدُ على الدور: MASAQ (تقطيعٌ ووسمٌ بشريّ، SHA-256 d43d2a81…) وجدولُ الجذور qac-roots.tsv
(مشتقٌّ من QAC بأداة المالك). الأدوارُ تُقرأ من الشاهد بجدولٍ مجمَّدٍ أدناه، ولا يُخمَّن دورٌ لا شاهدَ له.
"""
from __future__ import annotations

import csv
import hashlib
import itertools
import json
import sys
import unicodedata
from collections import Counter, defaultdict

ALG = "/home/claude/saleh1967/alghanem"
sys.path.insert(0, ALG)
from gate import api  # noqa: E402
from gate.bridge import bridge  # noqa: E402
from gate.mabni_bridge import align  # noqa: E402
from gate.residue import clusters as res_clusters, repair  # noqa: E402

QURAN = f"{ALG}/corpora/quran-simple-enhanced.txt"
QURAN_SHA = "37633090743d403886b334d12dd911d1994e49767faa9f2be0f01fd48b466c5a"
MASAQ = "/tmp/masaq_in/MASAQ.csv"
MASAQ_SHA = "d43d2a813afbe0490254bb26623d6041ed352a273d333e731ddbcda3bd0b6f3a"
ROOTS = f"{ALG}/corpora/qac/qac-roots.tsv"
LAW = "/home/claude/sonaiso/nabt/src/nabt/data/law.json"
H = ("\u064e", "\u064f", "\u0650", "\u0652")

# ----------------------------------------------------------------- جدولُ الأدوار (مجمَّدٌ قبل القياس)
PREFIX_ROLE = {
    "CONJ": "أداة ربط متصلة",
    "PREP": "حرف جر متصل",
    "FUTURE_PART": "حرف استقبال", "FUT_PART": "حرف استقبال",
    "INTERROG": "همزة استفهام",
    "DET": "أداة التعريف",
    "IMPERF_PREF": "حرف مضارعة", "IV3MS": "حرف مضارعة", "IV3MP": "حرف مضارعة", "IV3FS": "حرف مضارعة",
    "IV1P": "حرف مضارعة", "IV1S": "حرف مضارعة", "IV2MP": "حرف مضارعة",
    "CV_PREF": "سابقة أمر",
}
PRON_PREFIXES = ("SUBJ_PRON", "POSS_PRON", "OBJ_PRON", "PRON_", "PVSUFF_SUBJ", "PVSUFF_DO", "IVSUFF_SUBJ",
                 "IVSUFF_DO", "CVSUFF_SUBJ", "REL_PRON")
NOMINAL_SUFFIX = ("NSUFF_", "SUFF_FEM_TA", "RELATIVE_YA")


def suffix_role(tag: str) -> str:
    if tag.startswith(PRON_PREFIXES):
        return "ضمير متصل"
    if tag.startswith("CASE_INDEF"):
        return "تنوين"
    if tag.startswith(NOMINAL_SUFFIX):
        return "لاحقة اسمية"
    if tag in ("NOON_V5", "EMPHATIC_NUN", "PROTECT_NUN"):
        return "نون لاحقة"
    return "لاحقة أخرى"


def prefix_role(tag: str) -> str:
    return PREFIX_ROLE.get(tag, "سابقة أخرى")


RAD = {1: "أصل: فاء", 2: "أصل: عين", 3: "أصل: لام", 4: "أصل: لام ثانية"}


def lcs_radicals(root: list, carriers_seq: list) -> dict:
    """أطولُ تتابعٍ مشترك: موضعُ الخانة ← رقمُ الأصل (1…). الأسبقُ موضعًا عند التساوي."""
    m, n = len(root), len(carriers_seq)
    L = [[0] * (n + 1) for _ in range(m + 1)]
    for i in range(m - 1, -1, -1):
        for j in range(n - 1, -1, -1):
            L[i][j] = L[i + 1][j + 1] + 1 if root[i] == carriers_seq[j] else max(L[i + 1][j], L[i][j + 1])
    out, i, j = {}, 0, 0
    while i < m and j < n:
        if root[i] == carriers_seq[j] and L[i][j] == L[i + 1][j + 1] + 1:
            out[j] = i + 1; i += 1; j += 1
        elif L[i + 1][j] >= L[i][j + 1]:
            i += 1
        else:
            j += 1
    return out


def weak_slot(root: list, radix: dict, ci: int):
    """أصلٌ معتلٌّ (و/ي) لم يُطابَق، يقع رقمُه بين رقمي الأصلين المحيطين بالخانة ci: رقمُه، وإلّا لا شيء."""
    before = max((k for j, k in radix.items() if j < ci), default=0)
    after = min((k for j, k in radix.items() if j > ci), default=len(root) + 1)
    missing = [k for k in range(before + 1, after) if root[k - 1] in ("و", "ي")]
    return missing[0] if len(missing) == 1 else None


NORM = str.maketrans({"أ": "ا", "إ": "ا", "آ": "ا", "ٱ": "ا", "ؤ": "ء", "ئ": "ء", "ى": "ي", "ة": "ت"})
SHADDA = "\u0651"


def align_cells(token: str, pieces: list, per_cluster: list):
    """قطعُ الشاهد ← خاناتُها، بأربع قواعد معلنة لا غير:
    (أ) توحيدُ كراسي الهمزة وى/ي وة/ت في المقارنة وحدها؛ (ب) شدّةٌ تجمع حرفين متماثلين داخل القطعة أو عبر حدّها
    فنصفُها الساكنُ للأولى والمتحرّكُ للثانية؛ (ج) نونٌ في آخر قطعةٍ تُدغم في أوّل التالية (مِمَّا = من + ما)؛
    (د) ألفُ وصلٍ في صدر قطعةٍ غيرِ أولى لا يقابلها في الرسم ألف: لا تُرسم (بِسْمِ = بِ + اسم)."""
    cl = res_clusters(token)
    letters = [(k, t, ch.translate(NORM)) for k, p in enumerate(pieces) for t, ch in enumerate(p)]
    out = [[] for _ in pieces]
    i = ci = 0
    while ci < len(cl):
        c = cl[ci]
        b = c[0].translate(NORM)
        atoms = per_cluster[ci]
        if i < len(letters) and letters[i][2] == b:
            k = letters[i][0]
            if SHADDA in c and len(atoms) == 2 and i + 1 < len(letters) and letters[i + 1][2] == b:
                out[k].append(atoms[0]); out[letters[i + 1][0]].append(atoms[1]); i += 2  # (ب)
            else:
                out[k].extend(atoms); i += 1
            ci += 1
        elif i < len(letters) and letters[i][0] > 0 and letters[i][1] == 0 and letters[i][2] == "ا":
            i += 1  # (د): الحرفُ يُسقَط، والعنقودُ نفسُه يُطابَق بعده
        elif (i + 1 < len(letters) and letters[i][2] == "ن" and SHADDA in c and len(atoms) == 2
              and letters[i + 1][2] == b and letters[i + 1][0] != letters[i][0]):
            out[letters[i][0]].append(atoms[0]); out[letters[i + 1][0]].append(atoms[1]); i += 2; ci += 1  # (ج)
        elif not atoms and c[0] in "اى":
            ci += 1  # ألفُ دعامةٍ صامتة في الرسم بلا حرفٍ في القطعة
        else:
            return None
    return out if i == len(letters) else None


def sha(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def bare(s: str) -> str:
    return "".join(ch for ch in unicodedata.normalize("NFC", s) if unicodedata.category(ch) != "Mn" and ch != "ـ")


# ----------------------------------------------------------------- العنقودُ ← خاناته
def cluster_cells(token: str, carriers):
    """خاناتُ كلّ عنقودٍ من الرسم، عبر إصلاح الطبعة ثمّ الجسر؛ ومعها مطابقةُ المجموع لشهادة البوّابة."""
    canonical, edits = repair(token)
    n = len(res_clusters(token))
    idx: list = list(range(n))
    for rule, i, _ in edits:
        if rule in ("ASSIM", "SHAMSI", "WASL_SILENT", "FARIQA", "AMR_WAW", "ULA_WAW"):
            idx.pop(i)
        elif rule == "IBN_ALIF":
            idx.insert(0, None)
    rec = bridge(canonical)
    if rec["status"] != "READY":
        return None
    cl = rec["words"][0]["clusters"]
    if len(cl) != len(idx):
        return None
    per = [[] for _ in range(n)]
    for j, c in enumerate(cl):
        if idx[j] is not None:
            per[idx[j]].extend(4 * carriers.index(x[0]) + H.index(x[1]) for x in c.get("atoms") or [])
    return per, [e[0] for e in edits]


def main():
    assert sha(QURAN) == QURAN_SHA and sha(MASAQ) == MASAQ_SHA
    law = json.load(open(LAW, encoding="utf-8"))
    carriers = law["carriers"]
    g = api.gate()
    lines = [v for v in open(QURAN, encoding="utf-8").read().split("\n") if v.strip()]

    # MASAQ: كلماتُ كلّ آيةٍ بترتيبها
    rows = list(csv.DictReader(open(MASAQ, encoding="utf-8-sig", newline="")))
    groups = [list(gr) for _, gr in itertools.groupby(
        rows, key=lambda r: (r["Sura_No"], r["Verse_No"], r["Column5"], r["Word"]))]
    verse_order, by_verse = [], defaultdict(list)
    for gr in groups:
        key = (int(gr[0]["Sura_No"]), int(gr[0]["Verse_No"]))
        if key not in by_verse:
            verse_order.append(key)
        by_verse[key].append(gr)
    assert len(verse_order) == len(lines), (len(verse_order), len(lines))
    roots = {}
    for r in csv.DictReader(open(ROOTS, encoding="utf-8"), delimiter="\t"):
        roots[(int(r["line"]), int(r["pos"]))] = r
    # تحقّقُ اتّساق ترتيب الآيات مع جدول الجذور
    for (ln, _), r in list(roots.items())[:5000]:
        s, v, _ = r["loc"].split(":")
        assert verse_order[ln - 1] == (int(s), int(v))

    stat = Counter()
    occ = Counter()            # (cell, carrier_role, state_role) -> n
    cvv_occ = Counter()        # (cv, madd, role) -> n
    examples = defaultdict(list)
    cache = {}
    seen_pos = set()
    for li, line in enumerate(lines, start=1):
        toks = line.split()
        words = [(p, t) for p, t in enumerate(toks, start=1) if not api.is_marker(t)]
        mgr = list(by_verse[verse_order[li - 1]])
        if li > 1 and line.startswith(lines[0]):
            mgr = list(by_verse[(1, 1)]) + mgr   # البسملةُ في صدر الكتلة: شاهدُها شاهدُ الآية 1:1 (معلَن)
            stat["basmala_witness_reused_tokens"] += len(by_verse[(1, 1)])
        i = j = 0
        pairs = []
        while i < len(words) and j < len(mgr):
            bw, bm = bare(words[i][1]), bare(mgr[j][0]["Word"]).replace(" ", "")
            if bw == bm:
                pairs.append((words[i], mgr[j])); i += 1; j += 1
            elif i + 1 < len(words) and bw + bare(words[i + 1][1]) == bm:
                stat["joined_in_masaq_tokens"] += 2; i += 2; j += 1
            elif (i + 1 < len(words) and j + 1 < len(mgr)
                  and bare(words[i + 1][1]) == bare(mgr[j + 1][0]["Word"]).replace(" ", "")):
                stat["orthography_differs_tokens"] += 1; i += 1; j += 1   # إعادةُ مزامنة: كلمةٌ واحدةٌ رسمُها مختلف
            elif i + 1 == len(words) and j + 1 == len(mgr):
                stat["orthography_differs_tokens"] += 1; i += 1; j += 1
            else:
                stat["verse_alignment_broken_tokens"] += len(words) - i
                break
        for (pos, tok), mg in pairs:
            seen_pos.add((li, pos))
            stat["tokens"] += 1
            if tok not in cache:
                r = g.enter(tok.encode())
                if not isinstance(r, api.Certificate):
                    cache[tok] = None
                else:
                    atoms = tuple(4 * carriers.index(x[0]) + H.index(x[1]) for x in r.atoms)
                    cc = cluster_cells(tok, carriers)
                    cache[tok] = (atoms, cc)
            got = cache[tok]
            if got is None:
                stat["gate_refused"] += 1
                continue
            atoms, cc = got
            if cc is None or [a for c in cc[0] for a in c] != list(atoms):
                stat["cluster_mapping_mismatch"] += 1
                for a in atoms:
                    occ[(a, "غير محاذاة", "غير محاذاة")] += 1
                continue
            per_cluster = cc[0]
            segs = [r for r in mg if r["Segmented_Word"] not in ("(null)", "None", "") and r["Morph_type"] != "Other_i3rab"]
            pieces = [r["Segmented_Word"] for r in segs]
            seg_cells = align_cells(tok, pieces, per_cluster)
            if seg_cells is None or [a for x in seg_cells for a in x] != list(atoms):
                stat["segments_not_aligned"] += 1
                stat["segments_not_aligned:" + "+".join(r["Morph_type"][0] + ":" + r["Morph_tag"] for r in segs)] += 1
                for a in atoms:
                    occ[(a, "غير محاذاة", "غير محاذاة")] += 1
                continue
            root = roots.get((li, pos))
            rletters = list(root["root"]) if root else []
            mabni = any(r["Invariable_Declinable"] not in ("معرب",) for r in segs if r["Morph_type"] == "Stem")
            marker = next((r["Case_Mood_Marker"] for r in segs if r["Morph_type"] == "Stem"), "")
            stat["aligned_tokens"] += 1
            word_roles = []
            for r, cells in zip(segs, seg_cells):
                mt, tag = r["Morph_type"], r["Morph_tag"]
                if mt == "Prefix":
                    cr = prefix_role(tag)
                    word_roles += [(a, cr, "حركة لاصقة" if a % 4 < 3 else "سكون لاصقة") for a in cells]
                elif mt == "Suffix":
                    cr = suffix_role(tag)
                    word_roles += [(a, cr, "حركة لاصقة" if a % 4 < 3 else "سكون لاصقة") for a in cells]
                else:  # الجذع
                    # الأصول: أطولُ تتابعٍ مشترك بين حروف الجذر وحوامل الجذع (يُسقَط حرفُ العلّة المحذوف ولا
                    # يُخمَّن)؛ وعند التساوي الأسبقُ موضعًا. وما بقي من حرف علّةٍ يقابله مدٌّ بين أصلين: «معتلّ».
                    radix = lcs_radicals(rletters, [carriers[a // 4] for a in cells]) if rletters else {}
                    if rletters:
                        stat["root_letters_total"] += len(rletters)
                        stat["root_letters_matched"] += len(radix)
                    last = len(cells) - 1
                    for ci, a in enumerate(cells):
                        c, v = divmod(a, 4)
                        prev = cells[ci - 1] if ci > 0 else None
                        is_madd = v == 3 and prev is not None and prev % 4 < 3 and \
                            carriers[c] == {0: "ا", 1: "و", 2: "ي"}[prev % 4]
                        if ci in radix:
                            cr = RAD[min(radix[ci], 4)]
                        elif is_madd and rletters and weak_slot(rletters, radix, ci):
                            cr = RAD[min(weak_slot(rletters, radix, ci), 4)] + " (معتلّ مدًّا)"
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
                        # دورُ الحالة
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
                        word_roles.append((a, cr, sr))
            # التنوين: الحالةُ قبل نون التنوين علامةُ الإعراب
            fixed_roles = []
            for t, (a, cr, sr) in enumerate(word_roles):
                if t + 1 < len(word_roles) and word_roles[t + 1][1] == "نون التنوين" and sr.startswith("حركة"):
                    sr = "علامة إعراب"
                fixed_roles.append((a, cr, sr))
            for a, cr, sr in fixed_roles:
                occ[(a, cr, sr)] += 1
                if len(examples[(cr, sr)]) < 3 and tok not in examples[(cr, sr)]:
                    examples[(cr, sr)].append(tok)
            # cvv: خانةُ cv يليها مدُّ حركتها
            for t in range(len(fixed_roles) - 1):
                a, cr, _ = fixed_roles[t]
                m, mr, msr = fixed_roles[t + 1]
                if a % 4 < 3 and msr == "سكون مدّ":
                    cvv_occ[(a, m, cr + " + " + mr)] += 1

    # كلُّ كلمةٍ في المودَع مشهودٍ لها لم تدخل المحاذاة: خاناتُها «بلا شاهد» — فالحكمُ يغطّي كلَّ خانة
    total_cells = 0
    for li, line in enumerate(lines, start=1):
        for pos, tok in enumerate(line.split(), start=1):
            if api.is_marker(tok):
                continue
            r = g.enter(tok.encode())
            if not isinstance(r, api.Certificate):
                continue
            total_cells += len(r.atoms)
            if (li, pos) not in seen_pos:
                for x in r.atoms:
                    occ[(4 * carriers.index(x[0]) + H.index(x[1]), "بلا شاهد", "بلا شاهد")] += 1
    stat["deposit_certified_cells"] = total_cells
    stat["cells_in_table"] = sum(occ.values())
    out = {
        "stat": dict(stat),
        "cell_roles": [[a, cr, sr, n] for (a, cr, sr), n in sorted(occ.items())],
        "cvv_roles": [[a, m, role, n] for (a, m, role), n in sorted(cvv_occ.items())],
        "examples": {f"{k[0]} | {k[1]}": v for k, v in examples.items()},
    }
    json.dump(out, open("tabaqat.json", "w"), ensure_ascii=False, indent=0)
    print(json.dumps(out["stat"], ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
