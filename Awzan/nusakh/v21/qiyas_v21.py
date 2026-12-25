"""قياسُ v21 كما سُجّل في `PREREG_v21.md`: Z (الظرفيّة المكانيّة، س3972)، N (الابتداء بالنكرة، س1569)، S (السحب والردّ).
التنبّؤُ من قوائم المودَعات المختومة وقواعد Lean، وMASAQ مرجعٌ يقارَن به بعدها."""
from __future__ import annotations

import collections
import csv
import hashlib
import json
import os
import re
import sys

MASAQ = "/home/claude/saleh1967/alghanem/corpora/MASAQ.csv"
MASAQ_SHA = "d43d2a813afbe0490254bb26623d6041ed352a273d333e731ddbcda3bd0b6f3a"
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "qiyas_v21.json")
MUARAB = {"مرفوع", "منصوب", "مجرور", "مجزوم"}


def norm(w):
    w = re.sub("[\u064b-\u0655\u0670\u0640]", "", w)
    w = re.sub("[أإآٱ]", "ا", w)
    return w.replace("ى", "ي").replace("ة", "ه")


# شواهدُ الإبهام: كلُّ سطرٍ مختومٍ بالكلمات التي ينصّ عليها بلفظها (قُرئت كلُّها بأداةٍ في الجلسة 2026-12-21:
# القطر 2d9241be…، ابن عقيل /tmp/aqil.txt، الكتاب JK006989 a160f940… = MANIFEST.tsv؛ والمرادفاتُ من Aql/Makan.lean للمالك)
SHAWAHID = {
    "القطر س298–299": "امام فوق يمين عند لدي فرسخ",
    "القطر س299 «وعكسهن» بنقائض اللسان في Makan.lean": "خلف تحت شمال يسار",
    "ابن عقيل س3979–3980": "فوق تحت يمين شمال امام خلف غلوه ميل فرسخ بريد",
    "الكتاب س4196–4202": "خلف امام قدام وراء فوق تحت عند قبل مع علي عن قباله مكان دون بعد ازاء حذاء",
    "الكتاب س4112–4117": "وزن زنه قرابه حذاء ازاء حوالي اقطار وراء مقدم",
    "الكتاب س11484–11486": "اين متي كيف حيث اذ اذا قبل بعد",
    "الكتاب س11530–11554": "اسفل تحت عل امام دون قدام وراء قبل دبر ايمن اشمل يمنه شامه فوق",
    "الكتاب س18511–18514": "قبل بعد اين حيث خلف امام قدام فوق",
    "الكتاب س5983": "حيث اين تحت خلف",
    "Makan.lean: المرادفات": "قدام قبل دبر يسار اسفل عل",
}
MUBHAM = {}
for k, v in SHAWAHID.items():
    for w in v.split():
        MUBHAM.setdefault(w, []).append(k)


def load():
    h = hashlib.sha256(open(MASAQ, "rb").read()).hexdigest()
    assert h == MASAQ_SHA
    rows = list(csv.DictReader(open(MASAQ, encoding="utf-8-sig")))
    for r in rows:
        r["k"] = (int(r["Sura_No"]), int(r["Verse_No"]), int(r["Column5"]))
        r["Syntactic_Role"] = r["Syntactic_Role"].strip()
    return rows


def maful_masdar(w):
    """«ما صيغ من مصدر عامله»: وزنُ مَفْعَل/مَفْعِل (ميمٌ ثمّ ثلاثة أصول)، محتمَلٌ لا قطعيّ."""
    return len(w) == 4 and w[0] == "م"


def Z(rows, sahb=(), radd=(), sahb_satr=()):
    """ظرفُ المكان: صنفُه بالمودَع، ورتبتُه (مفهوم إن بقي له شاهدٌ ولم يُردّ، وإلّا معلومة — المادّة 16) بعد سحب شواهد
    الكلمات `sahb`، أو سحب أسطرٍ بعينها `sahb_satr` من كلّ الكلمات، وردِّ `radd`."""
    res, ex, rutba = collections.Counter(), collections.defaultdict(list), collections.Counter()
    by_word = collections.Counter()
    for r in rows:
        if r["Syntactic_Role"] != "ظرف مكان":
            continue
        w = norm(r["Segmented_Word"] or r["Without_Diacritics"])
        w = w[2:] if w.startswith("ال") and w[2:] in MUBHAM else w
        shuhud = [] if w in sahb else [k for k in MUBHAM.get(w, []) if k not in sahb_satr]
        if w in MUBHAM:
            res["أ: منصوصٌ في المودَع"] += 1
            by_word[w] += 1
            rutba["مفهوم" if shuhud and w not in radd else "معلومة"] += 1
        elif maful_masdar(w):
            res["ب: مَفْعَل محتمَل"] += 1
            rutba["معلومة"] += 1
            if len(ex["ب"]) < 6:
                ex["ب"].append(w)
        else:
            res["ج: سواهما"] += 1
            rutba["معلومة"] += 1
            ex["ج"].append(w)
    ex["ج"] = collections.Counter(ex["ج"]).most_common(12)
    return dict(res), dict(ex), dict(rutba), by_word


def N(rows):
    """المبتدأ النكرة ومسوِّغُه البنيويّ."""
    idx = collections.defaultdict(list)
    for i, r in enumerate(rows):
        idx[r["k"]].append(i)
    res, ex = collections.Counter(), collections.defaultdict(list)
    for i, r in enumerate(rows):
        if r["Syntactic_Role"] not in ("مبتدأ", "مبتدأ مؤخر") or r["Invariable_Declinable"] != "معرب":
            continue
        seg = [rows[j] for j in idx[r["k"]]]
        tag = r["Morph_tag"]
        if any(x["Morph_tag"] == "DET" for x in seg) or tag.startswith(("PRON", "DEM_PRON", "REL_PRON", "NOUN_PROP")):
            res["معرفة"] += 1
            continue
        s, v, w = r["k"]
        nxt = [rows[j] for j in idx.get((s, v, w + 1), [])]
        suf = [x for x in seg if x["Morph_type"] == "Suffix"]
        if any(x["Syntactic_Role"] == "مضاف إليه" for x in nxt[:2] + suf):
            res["مضافٌ (خارج المقام)"] += 1
            continue
        res["نكرة"] += 1
        prev = [rows[j] for ww in (w - 1, w - 2) for j in idx.get((s, v, ww), [])] + [x for x in seg if x is not r and x["Morph_type"] == "Prefix"]
        if r["Syntactic_Role"] == "مبتدأ مؤخر":
            res["مسوِّغ: الخبر مقدَّم"] += 1
        elif any(x["Morph_tag"] in ("NEG_PART", "INTERROG", "INTERROG_PART", "INTERROG_PRON") for x in prev):
            res["مسوِّغ: نفيٌ أو استفهام قبله"] += 1
        elif any(x["Syntactic_Role"] == "نعت" for x in nxt[:2]):
            res["مسوِّغ: نعتٌ بعده"] += 1
        else:
            res["بلا مسوِّغٍ بنيويّ"] += 1
            if len(ex["بلا"]) < 12:
                ex["بلا"].append(f"{r['k']} {r['Word']}")
    return dict(res), dict(ex)


def S(rows):
    """السحبُ والردّ على Z: التوقّعُ من جدول الشواهد وحده (من شاهدُه الوحيد سطرٌ بعينه)، والفحصُ بعدّ `Z` نفسه."""
    _, _, base_r, by_word = Z(rows)
    M0 = base_r.get("مفهوم", 0)
    out = {"kalimat": len(by_word), "mafhum0": M0, "sahb_kalima": 0, "radd_kalima": 0, "adna_wahid": 0, "khilaf": []}
    for w, n in by_word.items():
        ok1 = Z(rows, sahb={w})[2].get("مفهوم", 0) == M0 - n
        ok2 = Z(rows, radd={w})[2].get("مفهوم", 0) == M0 - n
        # أصغرُ السند: إبقاءُ كلّ شاهدٍ وحده (بسحب ما سواه من الأسطر) لا يُنزل الكلمة، وسحبُ أسطرها كلِّها يُنزلها
        others = lambda k: set(MUBHAM[w]) - {k}
        nazil = lambda S_: sum(by_word[v] for v in by_word if set(MUBHAM[v]) <= S_)
        wahid = all(Z(rows, sahb_satr=others(k))[2].get("مفهوم", 0) == M0 - nazil(others(k)) for k in MUBHAM[w])
        sifr = Z(rows, sahb_satr=set(MUBHAM[w]))[2].get("مفهوم", 0) == M0 - nazil(set(MUBHAM[w]))
        out["sahb_kalima"] += ok1
        out["radd_kalima"] += ok2
        out["adna_wahid"] += wahid and sifr
        if not (ok1 and ok2 and wahid and sifr):
            out["khilaf"].append(w)
    out["badail"] = {w: len(MUBHAM[w]) for w in sorted(by_word, key=lambda x: -by_word[x])}
    satr = {}
    for k in SHAWAHID:
        wahid = sorted(w for w in by_word if MUBHAM[w] == [k])
        tawaqqu = M0 - sum(by_word[w] for w in wahid)
        fi = Z(rows, sahb_satr={k})[2].get("مفهوم", 0)
        satr[k] = {"yanzil": wahid, "mawadi": M0 - fi, "mutabiq": fi == tawaqqu}
    out["sahb_satr"] = satr
    return out


def main():
    rows = load()
    o = {}
    o["Z"], o["Z_amthila"], o["Z_rutba"], bw = Z(rows)
    o["Z_kalimat"] = dict(bw.most_common(20))
    o["N"], o["N_amthila"] = N(rows)
    o["S"] = S(rows)
    json.dump(o, open(OUT, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print(json.dumps(o, ensure_ascii=False, indent=1))


if __name__ == "__main__" and "--t1" not in sys.argv:
    main()


def N_t1(rows, trace=None):
    """ت1 — معلنٌ بعد القياس لا قبله (لا يُحسب نجاحًا للتسجيل): يفكّك «بلا مسوِّغ» بمسوِّغاتٍ أخرى من قائمة ابن عقيل المختومة
    (س1574–1617، أربعةٌ وعشرون مسوِّغًا) مما يُرى في البنية: (1) تقدُّمُ الخبر ظرفًا أو جارًّا ومجرورًا بلا وسم «مبتدأ مؤخر»،
    (23) لامُ الابتداء، (9) العموم «كل»؛ وما بقي يُسمّى بجذعه."""
    idx = collections.defaultdict(list)
    for i, r in enumerate(rows):
        idx[r["k"]].append(i)
    stem = lambda k: [rows[j] for j in idx.get(k, []) if rows[j]["Morph_type"] == "Stem"]
    res, baqi = collections.Counter(), collections.Counter()
    for i, r in enumerate(rows):
        if r["Syntactic_Role"] not in ("مبتدأ", "مبتدأ مؤخر") or r["Invariable_Declinable"] != "معرب":
            continue
        seg = [rows[j] for j in idx[r["k"]]]
        if any(x["Morph_tag"] == "DET" for x in seg) or r["Morph_tag"].startswith(("PRON", "DEM_PRON", "REL_PRON", "NOUN_PROP")):
            continue
        s, v, w = r["k"]
        nxt = [rows[j] for j in idx.get((s, v, w + 1), [])]
        suf = [x for x in seg if x["Morph_type"] == "Suffix"]
        if any(x["Syntactic_Role"] == "مضاف إليه" for x in nxt[:2] + suf) or r["Syntactic_Role"] == "مبتدأ مؤخر":
            continue
        prev = [rows[j] for ww in (w - 1, w - 2) for j in idx.get((s, v, ww), [])] + [x for x in seg if x["Morph_type"] == "Prefix"]
        if any(x["Morph_tag"] in ("NEG_PART", "INTERROG", "INTERROG_PART", "INTERROG_PRON") for x in prev):
            continue
        if any(x["Syntactic_Role"] == "نعت" for x in nxt[:2]):
            continue
        p1, p2 = stem((s, v, w - 1)), stem((s, v, w - 2))
        r1 = {x["Syntactic_Role"] for x in p1}
        r2 = {x["Syntactic_Role"] for x in p2}
        jarr = lambda rr, ws: ("اسم مجرور" in rr and any(x["Morph_tag"] == "PREP" for k in ws for x in [rows[j] for j in idx.get(k, [])]))
        if r1 & {"ظرف مكان", "ظرف زمان"} or jarr(r1, [(s, v, w - 1), (s, v, w - 2)]) or ("مضاف إليه" in r1 and (r2 & {"ظرف مكان", "ظرف زمان"} or jarr(r2, [(s, v, w - 3), (s, v, w - 2)]))):
            res["(1) الخبرُ ظرفٌ أو جارٌّ مقدَّم"] += 1
            if trace is not None: trace[r["k"]] = "(1)"
        elif any(x["Morph_type"] == "Prefix" and x["Segmented_Word"] == "ل" for x in seg):
            res["(23) لامُ الابتداء"] += 1
        elif norm(r["Segmented_Word"]) == "كل":
            res["(9) العموم: كل"] += 1
        elif norm(r["Segmented_Word"]) == "سلام":
            res["(11) الدعاء: سلام (مثالُ ابن عقيل بلفظه)"] += 1
        else:
            res["باقٍ باسمه"] += 1
            baqi[norm(r["Segmented_Word"])] += 1
            if trace is not None: trace[r["k"]] = "baqi"
    return dict(res), baqi.most_common(15)


if __name__ == "__main__" and "--t1" in sys.argv:
    o = json.load(open(OUT, encoding="utf-8"))
    o["N_t1"], o["N_t1_baqi"] = N_t1(load())
    json.dump(o, open(OUT, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print(o["N_t1"], o["N_t1_baqi"])
