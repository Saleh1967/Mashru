"""معادلةُ العلامة مقيسةً على المصحف: العلامة = alama(الباب، الإعراب)، مرآةُ `AwzanIrab.alama` (قطر الندى).

* **الإعرابُ** من MASAQ: مرفوع، منصوب، مجرور، مجزوم.
* **البابُ** من سمات QAC والصيغة بقواعدَ معلنةٍ أدناه، **ولا يُستعمل فيه شيءٌ من العلامة**.
* **المرجعُ المحجوب** علامةُ MASAQ.

وما خالف يُسمّى ولا يُمتصّ."""
import csv, gzip, hashlib, json, re, sys
from collections import Counter, defaultdict
sys.path.insert(0, "/home/claude/awzan8")
import tayy as T

C = "/home/claude/saleh1967/alghanem/corpora/"
CASE = {"مرفوع": "rafc", "منصوب": "nasb", "مجرور": "jarr", "مجزوم": "jazm"}
MARK = {"الضمة": "damma", "الفتحة": "fatha", "الكسرة": "kasra", "السكون": "sukun", "الواو": "waw", "الألف": "alif",
        "الياء": "ya", "ثبوت النون": "thubutNun", "حذف النون": "hadhfNun", "حذف حرف العلة": "hadhfAkhir",
        "ضمة مقدرة": "dammaMuq", "فتحة مقدرة": "fathaMuq", "الكسرة المقدرة": "kasraMuq",
        "الفتحة (ممنوع من الصرف)": "fatha"}
ASL = {"rafc": "damma", "nasb": "fatha", "jarr": "kasra", "jazm": "sukun"}
TABLE = {"sitta": {"rafc": "waw", "nasb": "alif", "jarr": "ya"}, "muthanna": {"rafc": "alif", "nasb": "ya", "jarr": "ya"},
         "jamMudhakkar": {"rafc": "waw", "nasb": "ya", "jarr": "ya"},
         "jamMuannath": {"rafc": "damma", "nasb": "kasra", "jarr": "kasra"},
         "mamnu": {"rafc": "damma", "nasb": "fatha", "jarr": "fatha"},
         "amthila": {"rafc": "thubutNun", "nasb": "hadhfNun", "jazm": "hadhfNun"},
         "muctallAlif": {"rafc": "dammaMuq", "nasb": "fathaMuq", "jazm": "hadhfAkhir"},
         "muctallWY": {"rafc": "dammaMuq", "nasb": "fatha", "jazm": "hadhfAkhir"},
         "maqsur": {"rafc": "dammaMuq", "nasb": "fathaMuq", "jarr": "kasraMuq"},
         "manqus": {"rafc": "dammaMuq", "nasb": "fatha", "jarr": "kasraMuq"}}
SITTA = {">ab", ">ax", "Ham", "fam", "*uw", "*aA", "fuw"}


def alama(bab, irab):                # مرآةُ AwzanIrab.alama
    return ASL[irab] if bab == "asl" else TABLE[bab].get(irab)


def qac_words():
    raw = gzip.decompress(open(T.QAC, "rb").read())
    if hashlib.sha256(raw).hexdigest() != T.QAC_SHA:
        raise SystemExit("QAC_SEAL_BROKEN")
    W = defaultdict(lambda: {"stem": None, "feat": "", "suf1s": False, "det": False})
    for ln in raw.decode("utf-8").splitlines():
        p = ln.split("\t")
        if len(p) != 4 or not p[0].startswith("("):
            continue
        s, a, w, _ = map(int, p[0].strip("()").split(":"))
        d = W[(s, a, w)]
        if p[3].startswith("STEM|"):
            d["stem"], d["feat"], d["pos"] = p[1], p[3], p[2]
        elif "PRON:1S" in p[3] and p[3].startswith("SUFFIX"):
            d["suf1s"] = True
        elif "Al+" in p[3]:
            d["det"] = True
    return W


def bab_of(d, masaq_tag, mudaf):     # قواعدُ الباب (قطر الندى)؛ صُحِّحت بعد قراءة المخالفات (انظر README)
    f, stem = d["feat"], d["stem"] or ""
    m = re.search(r"ROOT:([^|]+)", f)
    root = m.group(1) if m else ""
    lem = (re.search(r"LEM:([^|]+)", f) or [None, ""])[1]
    plural_or_dual = re.search(r"\|(MP|FP|MD|FD|P)(\||$)", f)
    if d.get("pos") == "V":
        if re.search(r"\|(3MD|3FD|2D|2MD|2FD|3D|3MP|2MP|2FS)(\||$)", f):
            return "amthila"
        if root[-1:] in ("w", "y"):
            core = re.sub(r"[aiuoFNK~`^#:@\"\[;,.!+%\]-]+$", "", stem)
            return "muctallAlif" if core.endswith(("Y", "A")) else "muctallWY"
        return "asl"
    if re.search(r"\|(MD|FD)(\||$)", f):
        return "muthanna"
    if re.search(r"\|MP(\||$)", f) and re.search(r"(uwna?|iyna?|uw|iy)$", stem):
        return "jamMudhakkar"
    if re.search(r"\|FP(\||$)", f) and re.search(r"a[A`]t[uiaFNK]*$", stem):
        return "jamMuannath"
    if lem.rstrip("aiu") in SITTA and mudaf and not plural_or_dual and "|FS" not in f:
        return "sitta"
    if d["suf1s"]:
        return "maqsur"                                   # غلامي: تقدَّر الحركات كلُّها (قطر الندى)
    if (re.search(r"(Y|aA)(`|F|N|K)?$|FY$", stem) and "~" not in stem[-3:]) and (not root or root[-1:] in ("w", "y", "A")):
        return "maqsur"
    if re.search(r"(iy|K)$", stem) and root[-1:] in ("w", "y") and not plural_or_dual:
        return "manqus"
    if not d["det"] and not mudaf:
        foreign = d.get("pos") == "PN" and not root
        cells = sum(1 for c in stem if c in T.BW and c not in "AY")    # حروفُ العلم بلا تنوينٍ ولا ألفِ مدّ
        if foreign and cells > 3:                         # علمٌ بلا جذرٍ عربيّ: عَلَميّةٌ وعُجمة
            return "mamnu"
        if masaq_tag in ("NOUN_PROP_FOREIGN", "FOREIGN") and cells > 3:
            return "mamnu"
        if d.get("pos") == "PN" and re.search(r"\|FS(\||$)", f):
            return "mamnu"                                # عَلَميّةٌ وتأنيث
        if d.get("pos") == "PN" and re.search(r"aAn[uia]$", stem):
            return "mamnu"                                # عَلَميّةٌ وزيادةُ الألف والنون
        if masaq_tag == "ADJ_COMP" and stem.startswith(">a"):
            return "mamnu"                                # وصفٌ على أفعل
        if re.search(r"aA'[uia]?$", stem):
            return "mamnu"                                # ألفُ التأنيث الممدودة
    return "asl"


def main():
    W = qac_words()
    rd = csv.reader(open(C + "MASAQ.csv", encoding="utf-8-sig"))
    h = next(rd); ix = {k: i for i, k in enumerate(h)}
    st, by_bab, conf = Counter(), defaultdict(Counter), Counter()
    for r in rd:
        if len(r) < len(h) or r[ix["Morph_type"]] != "Stem" or r[ix["Invariable_Declinable"]] != "معرب":
            continue
        mcase, mk = CASE.get(r[ix["Case_Mood"]]), MARK.get(r[ix["Case_Mood_Marker"]])
        if not mcase or not mk:
            st["no_reference"] += 1
            continue
        d = W.get((int(r[ix["Sura_No"]]), int(r[ix["Verse_No"]]), int(r[ix["Column5"]])))
        if not d or not d["stem"]:
            st["no_qac"] += 1
            continue
        f = d["feat"]                                     # الإعرابُ اللفظيّ من QAC، وإعرابُ المحلّ من MASAQ
        case = ("jarr" if "|GEN" in f else "nasb" if "|ACC" in f else "rafc" if "|NOM" in f else
                "jazm" if "MOOD:JUS" in f else "nasb" if "MOOD:SUBJ" in f else "rafc" if "IMPF" in f else mcase)
        if case != mcase:
            st["lafz_ne_mahall"] += 1
        held = int(r[ix["Verse_No"]]) % 5 == 0
        bab = bab_of(d, r[ix["Morph_tag"]], r[ix["Possessive_Construct"]] == "مضاف")
        pred = alama(bab, case)
        st["n"] += 1
        ok = pred == mk
        st["agree"] += ok
        st["held_n"] += held; st["held_agree"] += held and ok
        by_bab[bab]["n"] += 1; by_bab[bab]["agree"] += ok
        if not ok:
            conf[(bab, case, pred, mk)] += 1
    res = {"stat": dict(st), "agree_pct": round(100 * st["agree"] / st["n"], 2),
           "held_pct": round(100 * st["held_agree"] / st["held_n"], 2),
           "by_bab": {b: {**v, "pct": round(100 * v["agree"] / v["n"], 2)} for b, v in sorted(by_bab.items(), key=lambda x: -x[1]["n"])},
           "top_disagreements": [[*k, n] for k, n in conf.most_common(20)]}
    json.dump(res, open("irab.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps({k: res[k] for k in ("stat", "agree_pct", "held_pct", "by_bab")}, ensure_ascii=False))
    for x in res["top_disagreements"][:14]:
        print(x)


if __name__ == "__main__":
    main()
