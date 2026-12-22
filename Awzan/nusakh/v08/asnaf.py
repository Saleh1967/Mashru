"""محاورُ اللفظ على المصحف بشواهد MASAQ المودَعة (بصمتها قبل القراءة)، ومعها جذرُ QAC بالموضع نفسه:
الوظيفة (اسم/فعل/حرف)، والإعراب (معرب/مبني)، والصرف (ممنوعٌ مشهود: معربٌ مجرورٌ بالفتحة)، والعُجمة (وسمُ الأجنبيّ)،
والاشتقاق (جامد/مصدر/مشتقّ؛ وفي الفعل متصرّف/جامد). الجداولُ معلنةٌ أدناه؛ وما لا شاهدَ له يُسمّى ولا يُخمَّن."""
import csv, gzip, hashlib, json, re, sys
from collections import Counter, defaultdict

C = "/home/claude/saleh1967/alghanem/corpora/"
MASAQ, MASAQ_SHA = C + "MASAQ.csv", "d43d2a813afbe0490254bb26623d6041ed352a273d333e731ddbcda3bd0b6f3a"
QAC, QAC_SHA = C + "qac/quranic-corpus-morphology-0.4.txt.gz", "a1d12923815341face765083805d2148ed2d9f5cc3f7d6665219d887675d8c46"

ISM = {"NOUN_CONCRETE", "NOUN_ABSTRACT", "GERUND", "GERUND_MEEM", "GERUND_INSTANT", "GERUND_PROFESSION", "NOUN_PROP",
       "NOUN_PROP_FOREIGN", "FOREIGN", "REL_PRON", "NOUN_ACTIVE_PART", "NOUN_PASSIVE_PART", "ADV", "PRON", "PRON_1S",
       "PRON_2MS", "PRON_2MP", "ADJ_QUALIT", "ADJ_COMP", "ADJ_INTENS", "DEM_PRON", "DEM_PRON_MS", "DEM_PRON_MP",
       "DEM_PRON_F", "DEM_PRON_FS", "NOUN_NUM", "INTERROG_PRON", "NOUN_TIME_PLACE", "NOUN_FIVE", "NOUN_RELATIVE",
       "REL_ADV", "EXCEPT_NOUN", "NOUN_INSTRUMENT", "NOUN_VERB_LIKE"}
FIL = {"PV", "IV", "CV", "PV_PASS", "IV_PASS", "UNINFLECTED_VERB"}
HARF = {"PREP", "NEG_PART", "ANNUL_PART", "SUBJUNC_PART", "CONDITION_PART", "CONJ", "EXCEPT_PART", "JUSSIVE_PART",
        "INF_ANNUL_PART", "CERT_PART", "VOC_PART", "INTERROG_PART", "KAAFA_MAKFOUFA", "YES_NO_RESP_PART",
        "FUTUR_PART", "FUT_PART", "PART", "INF_SUBJUNC_PART"}
MUSHTAQ = {"NOUN_ACTIVE_PART", "NOUN_PASSIVE_PART", "ADJ_QUALIT", "ADJ_COMP", "ADJ_INTENS", "NOUN_TIME_PLACE",
           "NOUN_INSTRUMENT"}
MASDAR = {"GERUND", "GERUND_MEEM", "GERUND_INSTANT", "GERUND_PROFESSION"}
AJAMI = {"NOUN_PROP_FOREIGN", "FOREIGN"}
MABNI = {"مبني", "ضمير متصل", "ضمير منفصل مبني", "اسم موصول", "اسم إشارة", "اسم شرط", "اسم استفهام", "ضمير فصل"}


def sealed(path, sha, gz=False):
    raw = open(path, "rb").read()
    raw = gzip.decompress(raw) if gz else raw
    if hashlib.sha256(raw).hexdigest() != sha:
        raise SystemExit("SEAL_BROKEN:" + path)
    return raw.decode("utf-8-sig")


def qac_roots():
    by = defaultdict(set)
    for ln in sealed(QAC, QAC_SHA, gz=True).splitlines():
        p = ln.split("\t")
        if len(p) == 4 and p[0].startswith("(") and "STEM|" in p[3]:
            s, a, w, _ = p[0].strip("()").split(":")
            m = re.search(r"ROOT:([^|]+)", p[3])
            by[(int(s), int(a), int(w))].add(m.group(1) if m else None)
    return by


def axes(tag, inv, case, marker):
    func = "اسم" if tag in ISM else "فعل" if tag in FIL else "حرف" if tag in HARF else "لا شاهد"
    irab = "معرب" if inv == "معرب" else "مبني" if inv in MABNI else "لا شاهد"
    sarf = ("ممنوعٌ مشهود" if irab == "معرب" and case == "مجرور" and "الفتحة" in marker else
            "مصروفٌ مشهود" if irab == "معرب" and case == "مجرور" and "الكسرة" in marker else "لا شاهدَ جرّ")
    ajami = "أعجميّ" if tag in AJAMI else "غيرُ موسوم"
    if func == "اسم":
        ishtiqaq = "مشتقّ" if tag in MUSHTAQ else "مصدر" if tag in MASDAR else "جامد"
    elif func == "فعل":
        ishtiqaq = "جامد" if tag == "UNINFLECTED_VERB" else "متصرّف"
    else:
        ishtiqaq = "—"
    return func, irab, sarf, ajami, ishtiqaq


def main():
    rd = csv.reader(sealed(MASAQ, MASAQ_SHA).splitlines())
    hdr = next(rd)
    ix = {h: i for i, h in enumerate(hdr)}
    roots = qac_roots()
    tab = {k: Counter() for k in ("func", "irab", "sarf", "ajami", "ishtiqaq", "func×irab", "func×root",
                                  "ajami×sarf", "ajami×root", "ishtiqaq×root", "dip_tags")}
    dip_forms, aj_forms, odd = Counter(), Counter(), Counter()
    n = aligned = 0
    for r in rd:
        if len(r) < len(hdr) or r[ix["Morph_type"]] != "Stem":
            continue
        n += 1
        tag, inv = r[ix["Morph_tag"]], r[ix["Invariable_Declinable"]]
        f, i, s, a, d = axes(tag, inv, r[ix["Case_Mood"]], r[ix["Case_Mood_Marker"]])
        key = (int(r[ix["Sura_No"]]), int(r[ix["Verse_No"]]), int(r[ix["Column5"]]))   # Column5 رقمُ الكلمة، وWord_No رقمُ القطعة
        rt = roots.get(key)
        aligned += rt is not None
        has_root = "بجذر" if rt and any(rt) else "بلا جذر" if rt is not None else "لا موضع"
        for k, v in (("func", f), ("irab", i), ("sarf", s), ("ajami", a), ("ishtiqaq", d), ("func×irab", f + "|" + i),
                     ("func×root", f + "|" + has_root), ("ajami×sarf", a + "|" + s), ("ajami×root", a + "|" + has_root),
                     ("ishtiqaq×root", d + "|" + has_root)):
            tab[k][v] += 1
        if s == "ممنوعٌ مشهود":
            dip_forms[r[ix["Word"]]] += 1; tab["dip_tags"][tag] += 1
        if a == "أعجميّ":
            aj_forms[r[ix["Word"]]] += 1
        if (f == "حرف" and i == "معرب") or (tag == "PV" and i == "معرب"):
            odd[(tag, i, r[ix["Word"]])] += 1
    out = {"masaq_sha256": MASAQ_SHA, "qac_sha256": QAC_SHA, "stems": n, "aligned_to_qac": aligned,
           "tables": {k: dict(v.most_common()) for k, v in tab.items()},
           "diptote_witness_top": dip_forms.most_common(20), "ajami_top": aj_forms.most_common(20),
           "inconsistent": [[*k, v] for k, v in odd.most_common(15)]}
    json.dump(out, open("asnaf.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps({k: out[k] for k in ("stems", "aligned_to_qac")}, ensure_ascii=False))
    for k in ("func", "irab", "sarf", "ajami", "ishtiqaq", "func×irab", "func×root", "ajami×sarf", "ajami×root",
              "ishtiqaq×root", "dip_tags"):
        print(k, json.dumps(out["tables"][k], ensure_ascii=False))
    print("dip", out["diptote_witness_top"][:12]); print("ajami", out["ajami_top"][:12]); print("odd", out["inconsistent"][:8])


if __name__ == "__main__":
    main()
