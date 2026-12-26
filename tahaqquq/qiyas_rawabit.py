#!/usr/bin/env python3
"""قياسُ ربط المفرد بالمفرد على MASAQ (الشطر الأوّل وحده) — منفّذُ `hawkama/tasjil_qiyas_rawabit.md`، والنصُّ حاكمٌ عليه.

الاستعمال:  MUDAA_DIR=<المودَعات> python3 -I tahaqquq/qiyas_rawabit.py <مجلّد إخراجٍ خارج المستودع>

يقرأ MASAQ.csv ببصمته المختومة، ويأخذ آياتِ الشطر الأوّل من قسمة القياس «د» (البذرة 20261020، ببصمة قائمتها)، ولا يمسّ الشطرَ
الثاني. ثمّ: `qari --khalaya` على كلّ كلمةٍ وحدها وعلى كلّ كلمتين متجاورتين في آية، و`rawabit dufa` على ما قُبل، و`hisab`
يعدّ الفروض ق0–ق5. الأعدادُ «عدٌّ على مادّةٍ مكشوفة» (التسجيل §٢).
"""
import argparse
import csv
import json
import os
import subprocess
import sys
from collections import Counter, OrderedDict

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import qiyas_d as D  # noqa: E402

ROOT = D.ROOT
WATHIQA = "hawkama/tasjil_qiyas_rawabit.md"
SCRIPT = "tahaqquq/qiyas_rawabit.py"

FIL = {"PV", "IV", "CV", "PV_PASS", "IV_PASS", "UNINFLECTED_VERB"}
ADAT = {"PREP", "CONJ", "PART", "KAAFA_MAKFOUFA"}
ISM_BADIA = ("NOUN", "GERUND", "ADJ", "PRON", "DEM_PRON")
ISM = {"REL_PRON", "INTERROG_PRON", "ADV", "REL_ADV", "EXCEPT_NOUN"}
HALA_ISM = {"مرفوع": 1, "منصوب": 0, "مجرور": 2}
HALA_FIL = {"مرفوع": 1, "منصوب": 0, "مجزوم": 3}
ALAMA_FIL = {"الضمة", "الفتحة", "السكون"}


def qism_dhahab(tag):
    """قسمُ الجذع في MASAQ: fil / ism / adat، أو None لما لا يُصنَّف (التسجيل §٤)."""
    if tag in FIL:
        return "f"
    if tag in ADAT or tag.endswith("_PART"):
        return "a"
    if tag in ISM or tag.startswith(ISM_BADIA):
        return "i"
    return None


def kalimat(path):
    """(سورة، آية، كلمة) ← {word، segs[naw، tag، dawr، murab، irab، alama]}؛ والكلمةُ التي اختلف لفظُها بين صفوفها شذوذٌ يُترك."""
    out, shudhudh = OrderedDict(), set()
    with open(path, encoding="utf-8-sig", newline="") as f:
        for r in csv.DictReader(f):
            k = (int(r["Sura_No"]), int(r["Verse_No"]), int(r["Column5"]))
            w = out.get(k)
            if w is None:
                w = out[k] = {"word": r["Word"], "segs": []}
            elif w["word"] != r["Word"]:
                shudhudh.add(k)
            w["segs"].append({"naw": r["Morph_type"], "tag": r["Morph_tag"], "dawr": r["Syntactic_Role"],
                              "murab": r["Invariable_Declinable"], "irab": r["Case_Mood"], "alama": r["Case_Mood_Marker"]})
    for k in shudhudh:
        out.pop(k, None)
    return out, sorted(shudhudh)


def basita(w):
    """الكلمةُ البسيطة: قطعُها (Prefix/Stem/Suffix) جذعٌ واحد، ومعه على الأكثر سابقةُ التعريف DET. تُعيد (الجذع، أفيها أل) أو None."""
    qita = [s for s in w["segs"] if s["naw"] in ("Prefix", "Stem", "Suffix")]
    stems = [s for s in qita if s["naw"] == "Stem"]
    baqi = [s for s in qita if s["naw"] != "Stem"]
    if len(stems) != 1 or any(not (s["naw"] == "Prefix" and s["tag"] == "DET") for s in baqi):
        return None
    return stems[0], bool(baqi)


def qima(tok):
    """رمزُ القيمة في مخرج rawabit ← (قسم، حالة أو None)."""
    tok = tok.rstrip("*").split("-s")[0] if "-s" in tok else tok.rstrip("*")
    return tok[0], (int(tok[1]) if tok[1:].isdigit() else None)


def mukhrij_qari(lines):
    out = {}
    for line in lines:
        p = line.rstrip("\n").split("\t")
        if len(p) == 3 and p[1] in ("QABUL", "RAFD"):
            out[p[0]] = p[2] if p[1] == "QABUL" else None
        else:
            raise D.Khalal(f"سطرٌ من القارئ بغير الصيغة: {line!r}")
    return out


def mukhrij_dufa(lines):
    out = {}
    for line in lines:
        p = line.rstrip("\n").split("\t")
        if len(p) == 9 and p[1] == "M" and p[3] == "R" and p[5] == "J" and p[7] == "A":
            a = [int(x) for x in p[8].split(":")]
            out[p[0]] = {"m": [[qima(t) for t in w.split(";") if t] for w in p[2].split("|")],
                         "r": {tuple(x.split(":")[i] for i in (0, 2, 3)) for x in p[4].split(",") if x},
                         "j": int(p[6]), "a": a}
        else:
            raise D.Khalal(f"سطرٌ من rawabit بغير الصيغة: {line!r}")
    return out


ILAQAT = (
    # (الاسم، شرطُ الجذع الأوّل، شرطُ الجذع الثاني، الرابطُ المنتظَر)
    ("jarr", lambda a: a["dawr"] == "حرف جر", lambda b: b["dawr"] == "اسم مجرور", ("ai", "0", "1")),
    ("jazm_nasb", lambda a: a["dawr"] in ("حرف جزم", "حرف مصدري ونصب", "حرف نصب (الأفعال)"), lambda b: b["dawr"] == "فعل مضارع", ("af", "0", "1")),
    ("idafa", lambda a: qism_dhahab(a["tag"]) == "i", lambda b: b["dawr"] == "مضاف إليه", ("md", "0", "1")),
    ("fil_fail", lambda a: a["dawr"] == "فعل ماضٍ", lambda b: b["dawr"] == "فاعل", ("fi", "0", "1")),
    ("mubtada_khabar", lambda a: a["dawr"] == "مبتدأ", lambda b: b["dawr"] == "خبر", ("ii", "0", "1")),
)


def nisba(k, n):
    return {"k": k, "n": n, "nisba": (round(k / n, 4) if n else None), "wilson": D.wilson(k, n)}


def hisab(masaq, ayat, qari1, qari2, dufa1, dufa2):
    """الفروضُ ق0–ق5 (التسجيل §٥). المدخلاتُ قواميس؛ لا يقرأ ملفًّا ولا يشغّل برنامجًا."""
    ks = [k for k in masaq if (k[0], k[1]) in ayat]
    azwaj = [(k, (k[0], k[1], k[2] + 1)) for k in ks if (k[0], k[1], k[2] + 1) in masaq]
    q0 = {"kalimat": len(ks), "maqbula": sum(1 for k in ks if qari1.get(D.miftah(k))),
          "azwaj": len(azwaj), "azwaj_maqbula": sum(1 for a, _ in azwaj if qari2.get(D.miftah(a)))}
    # ق1 وق2: على الكلمات البسيطة المقبولة
    c1, c2i, c2f = Counter(), Counter(), Counter()
    for k in ks:
        b, d = basita(masaq[k]), dufa1.get(D.miftah(k))
        if b is None or d is None:
            continue
        s, _ = b
        g = qism_dhahab(s["tag"])
        if g is None:
            continue
        ms = d["m"][0]
        aqsam = {q for q, _ in ms}
        c1["n"] += 1
        c1["fi"] += g in aqsam
        c1["wahid"] += len(aqsam) == 1
        c1["wahid_sahih"] += aqsam == {g}
        c1["majmu_aqsam"] += len(aqsam)
        c1["n_" + g] += 1
        c1["fi_" + g] += g in aqsam
        if g == "i" and s["murab"] == "معرب" and s["irab"] in HALA_ISM and s["alama"] in D.ALAMAT_QASIRA:
            hs = {h for q, h in ms if q == "i"}
            c2i["n"] += 1
            c2i["fi"] += HALA_ISM[s["irab"]] in hs
            c2i["wahid_sahih"] += hs == {HALA_ISM[s["irab"]]}
        if s["tag"] == "IV" and s["murab"] == "معرب" and s["irab"] in HALA_FIL and s["alama"] in ALAMA_FIL:
            hs = {h for q, h in ms if q == "f"}
            c2f["n"] += 1
            c2f["fi"] += HALA_FIL[s["irab"]] in hs
            c2f["wahid_sahih"] += hs == {HALA_FIL[s["irab"]]}
    # ق3 وق4 وق5: على الأزواج المتجاورة البسيطة المقبولة
    c3, c4, c5 = {n: Counter() for n, *_ in ILAQAT}, Counter(), Counter()
    for a, b in azwaj:
        d = dufa2.get(D.miftah(a))
        if d is None:
            continue
        c5["azwaj"] += 1
        if d["a"][0] > 0:
            c5["maqrua"] += 1
            c5["tarkib_P"] += d["a"][1] == d["a"][0]
            c5["fiha_N"] += d["a"][2] > 0
            c5["jumla_P"] += d["a"][3] == d["a"][0]
        ba, bb = basita(masaq[a]), basita(masaq[b])
        if ba is None or bb is None:
            continue
        sa, sb = ba[0], bb[0]
        c4["n"] += 1
        c4["majmu_rawabit"] += len(d["r"])
        c4["bila_rabit"] += not d["r"]
        for ism, fa, fb, rabit in ILAQAT:
            if fa(sa) and fb(sb):
                c3[ism]["n"] += 1
                c3[ism]["fi"] += rabit in d["r"]
        if sb["dawr"] != "مضاف إليه":
            c4["n_la_idafa"] += 1
            c4["md_zaid"] += ("md", "0", "1") in d["r"]
        if sb["dawr"] != "فاعل":
            c4["n_la_fail"] += 1
            c4["fi_zaid"] += ("fi", "0", "1") in d["r"]
    return {
        "q0": q0,
        "q1": {"fi": nisba(c1["fi"], c1["n"]), "wahid": nisba(c1["wahid"], c1["n"]),
               "wahid_sahih": nisba(c1["wahid_sahih"], c1["wahid"]),
               "mutawassit_aqsam": (round(c1["majmu_aqsam"] / c1["n"], 4) if c1["n"] else None),
               "bil_qism": {g: nisba(c1["fi_" + g], c1["n_" + g]) for g in "fia"}},
        "q2": {"ism": {"fi": nisba(c2i["fi"], c2i["n"]), "wahid_sahih": nisba(c2i["wahid_sahih"], c2i["n"])},
               "mudari": {"fi": nisba(c2f["fi"], c2f["n"]), "wahid_sahih": nisba(c2f["wahid_sahih"], c2f["n"])}},
        "q3": {n: nisba(c["fi"], c["n"]) for n, c in c3.items()},
        "q4": {"azwaj_basita": c4["n"], "mutawassit_rawabit": (round(c4["majmu_rawabit"] / c4["n"], 4) if c4["n"] else None),
               "bila_rabit": nisba(c4["bila_rabit"], c4["n"]),
               "md_zaid": nisba(c4["md_zaid"], c4["n_la_idafa"]), "fi_zaid": nisba(c4["fi_zaid"], c4["n_la_fail"])},
        "q5": {"azwaj": c5["azwaj"], "maqrua": c5["maqrua"], "tarkib_P": nisba(c5["tarkib_P"], c5["maqrua"]),
               "fiha_N": c5["fiha_N"], "jumla_P": nisba(c5["jumla_P"], c5["maqrua"])},
    }


def hirasat(root, out):
    """قبل أيّ قراءة: الإخراجُ خارج المستودع، والشجرةُ نظيفة، وHEAD مدفوع، والوثيقةُ والسكربت كما في HEAD."""
    out = os.path.realpath(out)
    if out == os.path.realpath(root) or out.startswith(os.path.realpath(root) + os.sep):
        return "مجلّدُ الإخراج داخل المستودع"
    if D.git(root, "status", "--porcelain").stdout.strip():
        return "الشجرةُ غيرُ نظيفة"
    head = D.git(root, "rev-parse", "HEAD").stdout.strip()
    far = D.git(root, "rev-parse", "@{u}")
    if far.returncode != 0 or far.stdout.strip() != head:
        return "HEAD غيرُ مدفوع: التسجيلُ يُدفع قبل التشغيل"
    for p in (WATHIQA, SCRIPT):
        if D.git(root, "cat-file", "-e", f"HEAD:{p}").returncode != 0:
            return f"{p} ليس في HEAD"
    return None


def shaghghil(binp, *args):
    p = subprocess.run([binp, *args], capture_output=True, text=True, timeout=7200)
    if p.returncode != 0:
        raise D.Khalal(f"{os.path.basename(binp)} فشل: {p.stderr[-1000:]}")
    return p.stdout.splitlines()


def main(argv):
    ap = argparse.ArgumentParser(add_help=False)
    ap.add_argument("out")
    try:
        a = ap.parse_args(argv)
    except SystemExit:
        print(__doc__)
        return 2
    mdir = os.environ.get("MUDAA_DIR")
    rafd = hirasat(ROOT, a.out) or (None if mdir else "MUDAA_DIR غير معيَّن")
    if rafd:
        print(rafd)
        return 2
    D.tahaqquq_basamat(mdir)
    masaq, shudhudh = kalimat(os.path.join(mdir, D.MASAQ))
    s1, _ = D.shatr([(k[0], k[1]) for k in masaq])
    if D.basmat_shatr(s1) != D.SHATR1_SHA256:
        raise D.Khalal("بصمةُ الشطر الأوّل تخالف المسجَّلة")
    out = os.path.abspath(a.out)
    os.makedirs(out, exist_ok=True)
    qari_bin, raw_bin = (os.path.join(ROOT, ".lake", "build", "bin", b) for b in ("qari", "rawabit"))
    ks = [k for k in masaq if (k[0], k[1]) in s1]
    m1, m2 = os.path.join(out, "madkhal1.tsv"), os.path.join(out, "madkhal2.tsv")
    with open(m1, "w", encoding="utf-8") as f:
        for k in ks:
            f.write(f"{D.miftah(k)}\t{masaq[k]['word']}\n")
    with open(m2, "w", encoding="utf-8") as f:
        for k in ks:
            n = (k[0], k[1], k[2] + 1)
            if n in masaq:
                f.write(f"{D.miftah(k)}\t{masaq[k]['word']} {masaq[n]['word']}\n")
    qari1, qari2 = mukhrij_qari(shaghghil(qari_bin, "--khalaya", m1)), mukhrij_qari(shaghghil(qari_bin, "--khalaya", m2))
    dufa = []
    for i, q in ((1, qari1), (2, qari2)):
        p = os.path.join(out, f"khalaya{i}.tsv")
        with open(p, "w", encoding="utf-8") as f:
            for k, v in q.items():
                if v:
                    f.write(f"{k}\t{v}\n")
        lines = shaghghil(raw_bin, "dufa", p)
        with open(os.path.join(out, f"dufa{i}.tsv"), "w", encoding="utf-8") as f:
            f.write("\n".join(lines) + "\n")
        dufa.append(mukhrij_dufa(lines))
    natija = hisab(masaq, s1, qari1, qari2, dufa[0], dufa[1])
    natija.update({"shudhudh_masaq": len(shudhudh), "badhra": D.BADHRA, "basmat_alshatr1": D.SHATR1_SHA256,
                   "iltizam": D.git(ROOT, "rev-parse", "HEAD").stdout.strip(),
                   "basmat": {os.path.basename(p): D.basma(p) for p in (qari_bin, raw_bin, os.path.join(ROOT, WATHIQA), os.path.join(ROOT, SCRIPT))}})
    with open(os.path.join(out, "khulasa.json"), "w", encoding="utf-8") as f:
        json.dump(natija, f, ensure_ascii=False, indent=1)
    print(json.dumps(natija, ensure_ascii=False, indent=1))
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main(sys.argv[1:]))
    except D.Khalal as e:
        print(f"خلل: {e}")
        sys.exit(1)
