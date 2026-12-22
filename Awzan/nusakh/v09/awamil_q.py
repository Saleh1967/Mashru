"""معادلةُ العامل على معموله مقيسةً على المصحف (QAC): إعراب(المعمول) = athar(العامل)، مرآةُ `AwzanIrab.atharOf`.

* **العاملُ** حرفٌ من جدول المئة، يُعرف بوسمه وهيئته في QAC (جدولُ الربط أدناه معلن).
* **المعمولُ** أوّلُ جذعٍ بعده في الآية:
  * للجارّ: اسمٌ مجرور.
  * لناصب المضارع: مضارعٌ منصوب.
  * لجازمه: مضارعٌ مجزوم.
  * لإنّ وأخواتها: اسمٌ منصوب، ما لم يكن اسمُها ضميرًا متّصلًا (مبنيّ) أو يتقدّم عليه جارّ.
* **الإعرابُ اللفظيّ** من سمات QAC: GEN/ACC/NOM، وMOOD:SUBJ/JUS."""
import gzip, hashlib, json, sys
from collections import Counter, defaultdict
sys.path.insert(0, "/home/claude/awzan8")
import tayy as T

# (الوسم، الهيئة) ← (اسم العامل في الجدول، الأثر)
LINK = {("P", "min"): ("من", "JARR"), ("P", "<ilaY"): ("إلى", "JARR"), ("P", "Ean"): ("عن", "JARR"),
        ("P", "EalaY"): ("على", "JARR"), ("P", "fiY"): ("في", "JARR"), ("P", "bi"): ("الباء", "JARR"),
        ("P", "li"): ("اللام", "JARR"), ("P", "ka"): ("الكاف", "JARR"), ("P", "Hat~aY`"): ("حتى (جر)", "JARR"),
        ("P", "mun*u"): ("منذ", "JARR"), ("P", "ta"): ("تاء القسم", "JARR"),
        ("SUB", ">an"): ("أنْ", "NASB_FIL"), ("NEG", "lan"): ("لن", "NASB_FIL"), ("SUB", "kay"): ("كي", "NASB_FIL"),
        ("NEG", "lam"): ("لم", "JAZM_FIL"), ("NEG", "lam~aA"): ("لما", "JAZM_FIL"), ("PRO", "laA"): ("لا الناهية", "JAZM_FIL"),
        ("ACC", "<in~"): ("إنّ", "NASB_RAF"), ("ACC", ">an~"): ("أنّ", "NASB_RAF"), ("ACC", "ka>an~"): ("كأنّ", "NASB_RAF"),
        ("ACC", "la`kin~"): ("لكنّ", "NASB_RAF"), ("ACC", "layot"): ("ليت", "NASB_RAF"), ("ACC", "laEal~"): ("لعلّ", "NASB_RAF")}
WANT = {"JARR": "GEN", "NASB_FIL": "MOOD:SUBJ", "JAZM_FIL": "MOOD:JUS", "NASB_RAF": "ACC"}


def segments():
    raw = gzip.decompress(open(T.QAC, "rb").read())
    if hashlib.sha256(raw).hexdigest() != T.QAC_SHA:
        raise SystemExit("QAC_SEAL_BROKEN")
    out = []
    for ln in raw.decode("utf-8").splitlines():
        p = ln.split("\t")
        if len(p) == 4 and p[0].startswith("("):
            s, a, w, g = map(int, p[0].strip("()").split(":"))
            lem = next((x[4:] for x in p[3].split("|") if x.startswith("LEM:")), "")
            out.append({"loc": (s, a, w, g), "tag": p[2], "feat": p[3], "lem": lem, "stem": p[3].startswith("STEM")})
    return out


def main():
    S = segments()
    st, per, bad = Counter(), defaultdict(Counter), Counter()
    for i, x in enumerate(S):
        key = (x["tag"], x["lem"].rstrip("aiu"))
        if key not in LINK and (x["tag"], x["lem"]) in LINK:
            key = (x["tag"], x["lem"])
        if key not in LINK:
            continue
        name, code = LINK[key]
        j = i + 1
        while j < len(S) and S[j]["loc"][:2] == x["loc"][:2] and not S[j]["stem"]:
            if code in ("NASB_RAF", "JARR") and S[j]["tag"] == "PRON" and S[j]["loc"][:3] == x["loc"][:3]:
                break                                     # المعمولُ ضميرٌ متّصلٌ بالعامل: مبنيّ
            j += 1
        if j < len(S) and S[j]["tag"] == "PRON" and not S[j]["stem"] and S[j]["loc"][:3] == x["loc"][:3]:
            st["mamul_attached_pronoun"] += 1
            continue
        if j >= len(S) or S[j]["loc"][:2] != x["loc"][:2]:
            st["no_mamul"] += 1
            continue
        y = S[j]
        if code == "NASB_RAF" and (y["tag"] == "PRON" or y["tag"] in ("P", "T", "LOC")):
            st["ism_pronoun_or_fronted"] += 1
            continue
        if code in ("NASB_FIL", "JAZM_FIL") and y["tag"] != "V":
            st["mamul_not_verb"] += 1
            continue
        if code in ("NASB_FIL", "JAZM_FIL") and "IMPF" not in y["feat"]:
            st["verb_not_mudari"] += 1                    # المعادلةُ في المضارع وحده؛ «أنْ» مع الماضي لا أثرَ لفظيّ
            continue
        if code in ("JARR", "NASB_RAF") and y["tag"] not in ("N", "PN", "ADJ", "IMPN", "T", "LOC", "DEM", "REL", "PRON"):
            st["mamul_not_noun"] += 1
            continue
        if y["tag"] in ("DEM", "REL", "PRON") and code != "JARR":
            st["mamul_mabni"] += 1
            continue
        if y["tag"] in ("DEM", "REL", "PRON"):
            st["majrur_mabni"] += 1                       # مجرورٌ محلًّا: لا علامةَ لفظيّة تُقاس
            continue
        want = WANT[code]
        ok = want in y["feat"]
        st["n"] += 1; st["agree"] += ok
        per[name]["n"] += 1; per[name]["agree"] += ok
        if not ok:
            bad[(name, y["feat"].split("|", 1)[1][:60])] += 1
    res = {"stat": dict(st), "agree_pct": round(100 * st["agree"] / st["n"], 2),
           "per_amil": {k: {**v, "pct": round(100 * v["agree"] / v["n"], 2)} for k, v in sorted(per.items(), key=lambda z: -z[1]["n"])},
           "top_disagreements": [[*k, n] for k, n in bad.most_common(12)]}
    json.dump(res, open("awamil_q.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps({k: res[k] for k in ("stat", "agree_pct", "per_amil")}, ensure_ascii=False))
    for b in res["top_disagreements"][:8]:
        print(b)


if __name__ == "__main__":
    main()
