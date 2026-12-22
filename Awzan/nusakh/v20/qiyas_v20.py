"""قياسُ v20 كما سُجّل في `PREREG_v20.md`: H1–H5 على MASAQ (المرجع R) بالمصحف المختوم واقعًا عبر `gate.enter`، وB0.

لا تنبّؤَ هنا يُقرأ من MASAQ: الأدوارُ تُسلَّم إلى خريطة الإطار (`tarkib`، مرآةُ Lean المطابَقة)، والحالةُ تُقارَن بعدها.
يُشغَّل: `PYTHONDONTWRITEBYTECODE=1 python3 -B qiyas_v20.py` (لا يُكتب في نسخة المالك شيء).
"""
from __future__ import annotations

import collections
import csv
import hashlib
import json
import re
import sys

import os  # noqa: E402
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))   # مجلّدُه هو، لا مسارٌ ثابت (كانت الطفراتُ تُحمَّل من الأصل)
sys.path.insert(1, "/home/claude/saleh1967/alghanem")
sys.path.insert(2, "/home/claude/saleh1967/alghanem/src")
import qanun_mirror as Q  # noqa: E402
import tarkib as T  # noqa: E402

MASAQ = "/home/claude/saleh1967/alghanem/corpora/MASAQ.csv"
MASAQ_SHA = "d43d2a813afbe0490254bb26623d6041ed352a273d333e731ddbcda3bd0b6f3a"
CORPUS = "/home/claude/saleh1967/alghanem/corpora/quran-simple-enhanced.txt"
CORPUS_SHA = "37633090743d403886b334d12dd911d1994e49767faa9f2be0f01fd48b466c5a"
OUT = "/home/claude/awzan21/qiyas_v20.json"

MUARAB = {"مرفوع": "raf", "منصوب": "nasb", "مجرور": "jarr", "مجزوم": "jazm"}
NABT = "ابتثجحخدذرزسشصضطظعغفقكلمنهويء"
HAR = {"\u064e": 0, "\u064f": 1, "\u0650": 2, "\u0652": 3}
MARKER = {"الضمة": 1, "الفتحة": 0, "الكسرة": 2, "السكون": 3, "الفتحة (ممنوع من الصرف)": 0}
TANWIN = ("\u064b", "\u064c", "\u064d")

# H1: الدورُ ← (المجموعة، الحالة المتنبَّأ بها من الإطار)
F = T.ismi
H1 = {
    "مبتدأ": ("أ", F("ibtida")[0]), "مبتدأ مؤخر": ("أ", F("ibtida")[0]),
    "خبر": ("أ", F("ibtida")[1]), "خبر مقدم": ("أ", F("ibtida")[1]),
    "اسم حرف ناسخ": ("أ", F("nasbRaf")[0]), "خبر حرف ناسخ": ("أ", F("nasbRaf")[1]),
    "اسم فعل ناسخ": ("أ", F("rafNasb")[0]), "خبر فعل ناسخ": ("أ", F("rafNasb")[1]),
    "فاعل": ("ب", "raf"), "نائب فاعل": ("ب", "raf"), "مفعول به": ("ب", "nasb"), "مفعول لأجله": ("ب", "nasb"),
    "مفعول مطلق": ("ج", "nasb"), "نائب عن مفعول مطلق": ("ج", "nasb"), "مفعول معه": ("ج", "nasb"),
    "ظرف زمان": ("ج", "nasb"), "ظرف مكان": ("ج", "nasb"), "حال": ("ج", "nasb"), "تمييز": ("ج", "nasb"),
    "منادى": ("د", T.ATHAR["nida"][0]),
    "اسم مجرور": ("هـ", "jarr"), "مضاف إليه": ("هـ", "jarr"),
}
TAWABI = {"نعت", "اسم معطوف", "بدل", "توكيد"}
GHAIB = {"اسم لا النافية للجنس", "خبر لا النافية للجنس", "ما العاملة عمل ليس", "مستثنى"}

# H2: أدوارُ الأدوات
SHAFFAF = {"", "حرف غير عامل", "أداة تحقيق", "حرف استفهام", "لا النافية"}
NASB_R = {"حرف مصدري ونصب", "حرف نصب (الأفعال)", "حرف جر", "حرف جرّ"}
JAZM_R = {"حرف جزم", "لا الناهية"}
SHART_R = {"حرف شرط", "اسم شرط"}


def norm(w):
    w = re.sub("[\u064b-\u0655\u0670\u0640]", "", w)
    return re.sub("[أإآٱ]", "ا", w)


JAZM_SHART = {norm(n) for n, a in T.rows() if a == "jazmFilayn"}


def sha(p):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for b in iter(lambda: f.read(1 << 20), b""):
            h.update(b)
    return h.hexdigest()


def load():
    assert sha(MASAQ) == MASAQ_SHA and sha(CORPUS) == CORPUS_SHA
    with open(MASAQ, encoding="utf-8-sig") as f:
        rows = list(csv.DictReader(f))
    for r in rows:
        r["k"] = (int(r["Sura_No"]), int(r["Verse_No"]), int(r["Column5"]))
        r["Syntactic_Role"] = r["Syntactic_Role"].strip()
    lines = [l for l in open(CORPUS, encoding="utf-8").read().split("\n") if l.strip()]
    return rows, lines


# ---------- المحاذاة ----------
def rasm(w):
    return re.sub("[\u064b-\u0655\u0670\u0640\u06dc-\u06ed]", "", w).replace("ٱ", "ا")


def muhadhat(rows, lines):
    pairs = sorted({r["k"][:2] for r in rows})
    W = collections.defaultdict(dict)
    for r in rows:
        W[r["k"][:2]].setdefault(r["k"][2], r["Word"])
    basm = lines[0].split(" ")
    out, st = {}, collections.Counter()
    for i, p in enumerate(pairs):
        T_ = [t for t in lines[i].split(" ") if not re.fullmatch(r"<[^>]*>", t)]
        ws = W[p]
        n = max(ws)
        if sorted(ws) != list(range(1, n + 1)):
            st["فجوةٌ في ترقيم MASAQ"] += 1
            continue
        if p[0] not in (1, 9) and p[1] == 1 and T_[:4] == basm and len(T_) - 4 >= n:
            T_ = T_[4:]
        j, m = 0, {}
        for k in range(1, n + 1):
            if j < len(T_) and rasm(T_[j]) == rasm(ws[k]):
                m[k] = [T_[j]]; j += 1
            elif j + 1 < len(T_) and rasm(T_[j] + T_[j + 1]) == rasm(ws[k]):
                m[k] = [T_[j], T_[j + 1]]; j += 2
            else:
                break
        if len(m) == n and j == len(T_):
            st["آية محاذاة"] += 1
            for k, v in m.items():
                out[p + (k,)] = v
        else:
            st["آيةٌ لم تُحاذَ"] += 1
    st["كلمات محاذاة"] = len(out)
    return out, dict(st)


# ---------- الشهادات ----------
def shahadat(forms):
    import gate.api as G
    C = {}
    for f in forms:
        c = G.enter(f.encode())
        C[f] = tuple(c.atoms) if hasattr(c, "atoms") else ("REFUSAL", c.status)
    return C


def code(atom):
    return 4 * NABT.index(atom[0]) + HAR[atom[1]]


def huruf_kharij(C):
    return collections.Counter(a[0] for v in C.values() if v[0] != "REFUSAL" for a in v if a[0] not in NABT or a[1] not in HAR)


def law_waqf(cells):
    q = Q.run_c(Q.conflict, 0, [Q.to_slge(a) for a in cells])
    return Q.final_waqf(q), q


# ---------- H1 ----------
def h1(rows):
    res = collections.defaultdict(lambda: collections.Counter())
    ex = collections.defaultdict(list)
    byverse = collections.defaultdict(list)
    for idx, r in enumerate(rows):
        byverse[r["k"][:2]].append(idx)
    pos = {}
    for v, L in byverse.items():
        for j, idx in enumerate(L):
            pos[idx] = (v, j)
    for idx, r in enumerate(rows):
        role, cm = r["Syntactic_Role"], r["Case_Mood"]
        if role in GHAIB:
            res["بلا تنبّؤ (عاملُه غيرُ مودَع)"][role] += 1
            continue
        if role in H1:
            grp, pred = H1[role]
        elif role in TAWABI:
            grp = "و"
            v, j = pos[idx]
            pred = None
            for jj in range(j - 1, -1, -1):
                rr = rows[byverse[v][jj]]
                if rr["Case_Mood"] in MUARAB and rr["Syntactic_Role"] not in TAWABI:
                    pred = MUARAB[rr["Case_Mood"]]
                    break
            if pred is None:
                res["و"]["لا متبوع"] += 1
                continue
        else:
            continue
        if cm not in MUARAB:
            res[grp]["مبنيٌّ أو بلا وسم"] += 1
            continue
        ok = MUARAB[cm] == pred
        res[grp]["متّفق" if ok else "مختلف"] += 1
        res[grp + ":" + role]["متّفق" if ok else f"مختلف→{cm}"] += 1
        if not ok and len(ex[role]) < 3:
            ex[role].append(f"{r['k']} {r['Word']} ({cm})")
    return {k: dict(v) for k, v in res.items()}, dict(ex)


# ---------- H2 / H2b / H3 ----------
def verb_rows(rows):
    return [i for i, r in enumerate(rows) if r["Syntactic_Role"].startswith("فعل مضارع")]


def shart_jazim(c, t1):
    """أداةُ شرطٍ جازمة: بالدور (المسجَّل)، أو بعمود Invariable_Declinable = «اسم شرط» أيضًا (التعديل ت1)."""
    if c["Syntactic_Role"] in SHART_R or (t1 and c["Invariable_Declinable"] == "اسم شرط"):
        f = norm(c["Segmented_Word"] or c["Without_Diacritics"])
        f = f[1:] if f[:1] in ("و", "ف") and f[1:] in JAZM_SHART else f
        return f in JAZM_SHART, True
    return False, False


def governor(rows, i, words_of, t1=False):
    """القاعدةُ G: من الجذع رجوعًا في قطع كلمته ثمّ الكلمات قبله في الآية."""
    r = rows[i]
    s, v, w = r["k"]
    seq = [j for j in words_of[(s, v, w)] if j < i][::-1]
    for ww in range(w - 1, 0, -1):
        seq += words_of.get((s, v, ww), [])[::-1]
    for j in seq:
        c = rows[j]
        role = c["Syntactic_Role"]
        if t1:
            jz, sh = shart_jazim(c, True)
            if jz:
                return "jazm", j
        if role in SHAFFAF:
            continue
        if role in NASB_R:
            return "nasb", j
        if role in JAZM_R:
            return "jazm", j
        if role in SHART_R:
            f = norm(c["Segmented_Word"] or c["Without_Diacritics"])
            f = f[1:] if f[:1] in ("و", "ف") and f[1:] in JAZM_SHART else f
            if f in JAZM_SHART:
                return "jazm", j
            continue
        if role == "حرف عطف":
            return "tabi", j
        return "raf", None
    return "raf", None


def h2(rows, t1=False):
    words_of = collections.defaultdict(list)
    for i, r in enumerate(rows):
        words_of[r["k"]].append(i)
    V = verb_rows(rows)
    import bisect
    vv = collections.defaultdict(list)          # المضارعاتُ المعربةُ في كلّ آية بترتيبها
    for x in V:
        if rows[x]["Case_Mood"] in MUARAB:
            vv[rows[x]["k"][:2]].append(x)
    res, res_b, ex = collections.Counter(), collections.Counter(), collections.defaultdict(list)
    by_gov = collections.defaultdict(collections.Counter)
    preds = {}
    for i in V:
        r = rows[i]
        g, j = governor(rows, i, words_of, t1)
        if g == "tabi":
            L = vv[r["k"][:2]]
            b = bisect.bisect_left(L, i)
            pred = MUARAB[rows[L[b - 1]]["Case_Mood"]] if b > 0 else "raf"
        else:
            pred = g
        preds[i] = (pred, g)
        if r["Case_Mood"] not in MUARAB:
            res["مبنيٌّ أو بلا وسم"] += 1
            continue
        act = MUARAB[r["Case_Mood"]]
        ok = act == pred
        res["متّفق" if ok else "مختلف"] += 1
        by_gov[g]["متّفق" if ok else f"مختلف→{act}"] += 1
        if not ok and len(ex[g]) < 3:
            ex[g].append(f"{r['k']} {r['Word']} ({r['Case_Mood']})")
        # H2b: جوابُ الشرط
        pb = pred
        if g == "raf":
            x = i - 1
            same = []
            while x >= 0 and rows[x]["k"][:2] == r["k"][:2]:
                same.append(x); x -= 1
            for x in same:
                jz, sh = shart_jazim(rows[x], t1)
                if sh:
                    if jz:
                        n_v = sum(1 for y in range(x + 1, i) if rows[y]["Syntactic_Role"].startswith("فعل"))
                        if n_v == 1:
                            pb = "jazm"
                    break
        res_b["متّفق" if act == pb else "مختلف"] += 1
    return dict(res), dict(res_b), {k: dict(v) for k, v in by_gov.items()}, dict(ex), preds, words_of


def h3(rows, preds, words_of):
    res, ex = collections.Counter(), []
    for i, r in enumerate(rows):
        if r["Phrase"] != "جملة فعلية" or r["Phrasal_Function"] not in ("خبر", "خبر حرف ناسخ", "خبر فعل ناسخ"):
            continue
        vs = [j for j in words_of[r["k"]] if j >= i and rows[j]["Syntactic_Role"].startswith("فعل")]
        if not vs or not rows[vs[0]]["Syntactic_Role"].startswith("فعل مضارع"):
            res["أوّلُها ليس مضارعًا"] += 1
            continue
        j = vs[0]
        if rows[j]["Case_Mood"] not in MUARAB:
            res["مبنيّ"] += 1
            continue
        act, (pred, g) = MUARAB[rows[j]["Case_Mood"]], preds[j]
        key = r["Phrasal_Function"]
        res[f"{key}: {'متّفق' if act == pred else 'مختلف'}"] += 1
        if act == "nasb" and pred == "raf":
            res["منصوبٌ بلا عاملٍ داخليّ"] += 1
            if len(ex) < 5:
                ex.append(f"{rows[j]['k']} {rows[j]['Word']}")
    return dict(res), ex


# ---------- H4 / H5 ----------
def case_atom_index(tok, atoms):
    if any(t in tok for t in TANWIN) and atoms and atoms[-1] == "نْ":
        return len(atoms) - 2
    return len(atoms) - 1


def h4h5(rows, M, C):
    res4, res5 = collections.Counter(), collections.Counter()
    ex4, ex5 = collections.defaultdict(list), []
    words = collections.defaultdict(list)
    for i, r in enumerate(rows):
        words[r["k"]].append(i)
    last_w = collections.defaultdict(int)
    for k in words:
        last_w[k[:2]] = max(last_w[k[:2]], k[2])
    for k, idxs in words.items():
        stems = [i for i in idxs if rows[i]["Morph_type"] == "Stem"]
        for i in stems:
            r = rows[i]
            if r["Case_Mood"] not in MUARAB or r["Case_Mood_Marker"] not in MARKER:
                continue
            if any(rows[j]["Morph_type"] == "Suffix" and j > i for j in idxs):
                res4["لاحقةٌ بعد الجذع"] += 1
                continue
            if k not in M:
                res4["كلمةٌ لم تُحاذَ"] += 1
                continue
            tok = M[k][-1]
            atoms = C[tok]
            if atoms[0] == "REFUSAL":
                res4[f"رفضُ البوّابة {atoms[1]}"] += 1
                continue
            ci = case_atom_index(tok, atoms)
            obs = HAR[atoms[ci][1]]
            want = MARKER[r["Case_Mood_Marker"]]
            ok = obs == want
            res4["متّفق" if ok else "مختلف"] += 1
            if not ok:
                res4["مختلف بحسب Invariable_Declinable: " + (r["Invariable_Declinable"] or "∅")] += 1
            if not ok and len(ex4[r["Case_Mood_Marker"]]) < 3:
                ex4[r["Case_Mood_Marker"]].append(f"{k} {tok} {atoms[ci]}")
            if r["Case_Mood"] == "مجزوم" and r["Case_Mood_Marker"] == "السكون" and ok:
                if ci < 1:
                    res5["كلمةٌ من خانةٍ واحدة"] += 1
                    continue
                pen = atoms[ci - 1]
                if HAR[pen[1]] < 3:
                    res5["ما قبل الآخر متحرّك"] += 1
                elif k[2] == last_w[k[:2]]:
                    res5["ساكنٌ قبله في آخر الآية (وقف)"] += 1
                else:
                    madd = ci >= 2 and pen[0] in "اوي" and HAR[atoms[ci - 2][1]] == "اوي".index(pen[0])
                    nk = k[:2] + (k[2] + 1,)
                    nxt = C.get(M[nk][0]) if nk in M else None
                    same = bool(nxt) and nxt[0] != "REFUSAL" and nxt[0][0] == atoms[ci][0]
                    if madd and same:
                        res5["مدٌّ ثمّ مِثلُ الآخر (إدغام)"] += 1
                    else:
                        res5["نقض: ساكنٌ قبل الآخر وصلًا"] += 1
                        if len(ex5) < 6:
                            ex5.append(f"{k} {tok} {atoms}")
    return dict(res4), dict(ex4), dict(res5), ex5


# ---------- B0 ----------
def b0(C):
    st = collections.Counter()
    for f, atoms in C.items():
        if atoms[0] == "REFUSAL":
            st["رفض"] += 1
            continue
        cells = [code(a) for a in atoms]
        ok, _ = law_waqf(cells)
        st["مرخّصة قبلُ"] += ok
        st["صور"] += 1
        last = cells[-1]
        if last % 4 < 3:
            st["آخرُها متحرّك"] += 1
            vs = [law_waqf(cells[:-1] + [4 * (last // 4) + v])[0] for v in range(3)]
            st["مرخّصة بالفتح"] += vs[0]
            st["مرخّصة بالضم"] += vs[1]
            st["مرخّصة بالكسر"] += vs[2]
            st["الثلاثُ مختلفةٌ في صورة"] += len(set(vs)) > 1
            sk, q = law_waqf(cells[:-1] + [4 * (last // 4) + 3])
            st["مرخّصة بالسكون"] += sk
            pq = Q.run_c(Q.conflict, 0, [Q.to_slge(a) for a in cells[:-1]])
            cls = "متحرّك" if 1 <= pq <= 3 else "مدّ" if pq == 4 else "ساكن" if pq != 96 else "ميت"
            st["بالسكون: ما قبله " + cls] += 1
            qs = Q.raw_step_c(Q.conflict, pq, Q.to_slge(4 * (last // 4) + 3)) if pq < 97 else 96
            st[f"بالسكون وصلًا ({cls}): مرخّصة"] += Q.final_wasl(qs)
            st[f"بالسكون وصلًا ({cls}): في cvvc"] += 6 <= qs < 35
    return dict(st)


def main():
    rows, lines = load()
    M, mst = muhadhat(rows, lines)
    import gate.api as G
    forms = sorted(G.sealed_forms())
    C = shahadat(set(forms) | {t for v in M.values() for t in v})
    out = {"masaq_rows": len(rows), "muhadhat": mst, "sealed_forms": len(forms), "huruf_kharij": dict(huruf_kharij(C))}
    assert not out["huruf_kharij"], out["huruf_kharij"]
    out["H1"], out["H1_amthila"] = h1(rows)
    out["H2"], out["H2b"], out["H2_bil_amil"], out["H2_amthila"], preds, words_of = h2(rows)
    out["H2_t1"], out["H2b_t1"], out["H2_t1_bil_amil"], _, _, _ = h2(rows, t1=True)
    out["H3"], out["H3_amthila"] = h3(rows, preds, words_of)
    out["H4"], out["H4_amthila"], out["H5"], out["H5_amthila"] = h4h5(rows, M, C)
    out["B0"] = b0({f: C[f] for f in forms})
    json.dump(out, open(OUT, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print(json.dumps(out, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
