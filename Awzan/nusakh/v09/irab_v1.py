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


def bab_of(d, masaq_tag, mudaf):
    f, stem = d["feat"], d["stem"] or ""
    m = re.search(r"ROOT:([^|]+)", f)
    root = m.group(1) if m else ""
    lem = (re.search(r"LEM:([^|]+)", f) or [None, ""])[1]
    if d.get("pos") == "V":
        if re.search(r"\|(3MD|3FD|2D|2MD|2FD|3D|3MP|2MP|2FS)(\||$)", f):
            return "amthila"
        if root[-1:] in ("w", "y"):
            core = re.sub(r"[aiuoFNK~`^#:@\"\[;,.!+%\]-]+$", "", stem)
            return "muctallAlif" if core.endswith(("Y", "A")) else "muctallWY"
        return "asl"
    if re.search(r"\|(MD|FD)(\||$)", f):
        return "muthanna"
    if re.search(r"\|MP(\||$)", f) and re.search(r"(uwna|iyna|uw|iy)$", stem.rstrip("a")):
        return "jamMudhakkar"
    if re.search(r"\|FP(\||$)", f) and re.search(r"aAt[uiaFNK]*$", stem):
        return "jamMuannath"
    if lem.rstrip("aiu") in SITTA and mudaf:
        return "sitta"
    if d["suf1s"]:
        return "maqsur"                                   # غلامي: تقدَّر الحركات كلُّها (قطر الندى)
    core = re.sub(r"[aiuoFNK~`^#:@\"\[;,.!+%\]-]+$", "", stem)
    if core.endswith(("Y", "A")) and root and root[-1:] in ("w", "y", "A"):
        return "maqsur"
    if core.endswith("y") and stem.endswith(("iy", "iy~", "K")) and root[-1:] in ("w", "y"):
        return "manqus"
    if not d["det"] and not mudaf and (masaq_tag in ("NOUN_PROP_FOREIGN", "FOREIGN") or
                                       (d.get("pos") == "PN" and re.search(r"\|FS(\||$)", f)) or
                                       (d.get("pos") == "PN" and re.search(r"aAn[uia]$", stem)) or
                                       masaq_tag == "ADJ_COMP" or re.search(r"aA'[uia]?$", stem)):
        return "mamnu"
    return "asl"


def main():
    W = qac_words()
    rd = csv.reader(open(C + "MASAQ.csv", encoding="utf-8-sig"))
    h = next(rd); ix = {k: i for i, k in enumerate(h)}
    st, by_bab, conf = Counter(), defaultdict(Counter), Counter()
    for r in rd:
        if len(r) < len(h) or r[ix["Morph_type"]] != "Stem" or r[ix["Invariable_Declinable"]] != "معرب":
            continue
        case, mk = CASE.get(r[ix["Case_Mood"]]), MARK.get(r[ix["Case_Mood_Marker"]])
        if not case or not mk:
            st["no_reference"] += 1
            continue
        d = W.get((int(r[ix["Sura_No"]]), int(r[ix["Verse_No"]]), int(r[ix["Column5"]])))
        if not d or not d["stem"]:
            st["no_qac"] += 1
            continue
        bab = bab_of(d, r[ix["Morph_tag"]], r[ix["Possessive_Construct"]] == "مضاف")
        pred = alama(bab, case)
        st["n"] += 1
        ok = pred == mk
        st["agree"] += ok
        by_bab[bab]["n"] += 1; by_bab[bab]["agree"] += ok
        if not ok:
            conf[(bab, case, pred, mk)] += 1
    res = {"stat": dict(st), "agree_pct": round(100 * st["agree"] / st["n"], 2),
           "by_bab": {b: {**v, "pct": round(100 * v["agree"] / v["n"], 2)} for b, v in sorted(by_bab.items(), key=lambda x: -x[1]["n"])},
           "top_disagreements": [[*k, n] for k, n in conf.most_common(20)]}
    json.dump(res, open("irab.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps({k: res[k] for k in ("stat", "agree_pct", "by_bab")}, ensure_ascii=False))
    for x in res["top_disagreements"][:14]:
        print(x)


if __name__ == "__main__":
    main()
