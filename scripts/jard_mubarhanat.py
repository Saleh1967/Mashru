"""جردُ مبرهنات Lean في مستودع: الأسماءُ وصورُ القضايا وتكتيكاتُ البراهين وأصنافُها، وشبكةُ الاشتقاق بينها — **عدُّ أداةٍ على النصّ** لا على النواة.

قولُ المالك (2026-12-27، 08:21 بتوقيت عمّان): «وافحص كل مبرهنات Mashru, Alghanem, algebra الهدف تعلم ما هو منطق البرهان ومنطق رياضي ومنطق
فراكتالي …». الوثيقةُ `hawkama/منطق_البرهان_هدفًا.md`.

التشغيل: python3 -I scripts/jard_mubarhanat.py <جذر> [<مجلّدات…>] --out <json>
يقرأ كلَّ ‎.lean‎ خارج ‎.lake‎ بعد حذف التعليقات (`--` و`/- -/` متداخلةً، مع حفظ ترقيم الأسطر)، ويستخرج التصريحات التي في أوّل السطر أو بإزاحةٍ
حرفين (داخل namespace)، ولكلّ theorem/lemma: القضيّةَ حتى أوّل «:=» والبرهانَ بعده حتى التصريح التالي في أوّل السطر.

**حدودُه (معلنة):** قارئٌ بالتعابير النمطيّة لا محلّلُ Lean: «:=» داخل القضيّة (كـ`let`) يقطعها مبكّرًا؛ والتصريحُ بإزاحةٍ فوق حرفين (داخل `where`
أو `mutual`) لا يُعدّ؛ وصورةُ «∀» تُعدّ من الأقواس المسمّاة أيضًا؛ وشبكةُ الاشتقاق بالاسم الأخير للمبرهنة في نصّ البرهان (اسمٌ مشتركٌ بين
وحدتين يُنسب إليهما معًا؛ والاسمُ القصير أو المبدوء بـh يُستبعد)، فهي تقريبٌ من فوق ومن تحت معًا؛ وصنفُ البرهان بأوّل قاعدةٍ تنطبق من
`ASNAF` بترتيبها. والأعدادُ في الوثيقة من هذا السكربت على شجرةٍ مسمّاة.
"""
import collections
import json
import os
import re
import sys

DECL = re.compile(r"^(?P<ind>[ \t]*)(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+|nonrec\s+|partial\s+)*"
                  r"(?P<kind>theorem|lemma|def|abbrev|instance|structure|inductive|class|opaque|axiom|example)\b\s*(?P<name>[^\s:({\[]*)", re.M)
TACTICS = ["decide", "native_decide", "rfl", "simp", "simp_all", "omega", "induction", "cases", "rcases", "obtain", "intro", "intros",
           "exact", "apply", "refine", "constructor", "unfold", "by_cases", "by_contra", "split", "subst", "funext", "ext",
           "norm_num", "linarith", "nlinarith", "aesop", "trivial", "contradiction", "absurd", "nomatch", "match", "show", "calc",
           "rw", "rewrite", "have", "let", "use", "exists", "left", "right", "injection", "congr", "congrArg", "Classical.em",
           "Classical.byContradiction", "Classical.choice", "Nat.rec", "List.rec", "sorry", "admit", "generalize", "specialize",
           "simpa", "exfalso", "first", "repeat", "all_goals", "any_goals", "<;>", "termination_by", "decreasing_by", "fin_cases",
           "interval_cases", "positivity", "ring", "field_simp", "push_neg", "norm_cast", "exact?", "Decidable.decide", "List.decide"]

# أصنافُ البرهان بترتيب الانطباق (أوّلُ قاعدةٍ تصدق):
ASNAF = [
    ("استقراء", lambda t, p: any(k in t for k in ("induction", "Nat.rec", "List.rec"))),
    ("كلاسيكيّ/تفريع", lambda t, p: any(k in t for k in ("by_cases", "by_contra", "Classical.em", "Classical.byContradiction", "Classical.choice"))),
    ("حسابيّ (omega…)", lambda t, p: any(k in t for k in ("omega", "linarith", "nlinarith", "norm_num", "positivity"))),
    ("decide وحده", lambda t, p: set(t) <= {"decide", "Decidable.decide", "List.decide"} and "decide" in t),
    ("decide مع غيره", lambda t, p: "decide" in t),
    ("تفكيك حالات", lambda t, p: any(k in t for k in ("cases", "rcases", "obtain", "match", "split", "fin_cases", "nomatch"))),
    ("simp/unfold", lambda t, p: any(k in t for k in ("simp", "simp_all", "simpa", "unfold")) and not any(k in t for k in ("exact", "rw", "apply", "refine", "have"))),
    ("rfl", lambda t, p: set(t) <= {"rfl"} and "rfl" in t),
    ("حدّ مباشر (بلا تكتيك)", lambda t, p: not t and "by" not in p.split("\n")[0]),
    ("تركيب حدود (exact/rw/apply…)", lambda t, p: True),
]


def read(p):
    try:
        return open(p, encoding="utf-8").read()
    except Exception:
        return ""


def bila_taliq(s):
    """يحذف تعليقات Lean (-- إلى آخر السطر، و/- … -/ متداخلةً) ويُبقي الأسطرَ لحفظ الترقيم."""
    out = []
    i = 0
    n = len(s)
    depth = 0
    while i < n:
        if depth == 0 and s.startswith("--", i):
            j = s.find("\n", i)
            i = n if j < 0 else j
            continue
        if s.startswith("/-", i):
            depth += 1
            i += 2
            continue
        if depth > 0 and s.startswith("-/", i):
            depth -= 1
            i += 2
            continue
        if depth > 0:
            out.append("\n" if s[i] == "\n" else " ")
            i += 1
            continue
        out.append(s[i])
        i += 1
    return "".join(out)


def sinf(tcount, proof):
    t = set(tcount)
    for ism, q in ASNAF:
        if q(t, proof):
            return ism
    return "؟"


def jard(root, dirs):
    files = []
    for d in dirs:
        for dp, _dn, fn in os.walk(os.path.join(root, d)):
            if ".lake" in dp:
                continue
            for f in fn:
                if f.endswith(".lean"):
                    files.append(os.path.relpath(os.path.join(dp, f), root))
    files.sort()
    out = []
    kinds = collections.Counter()
    texts = {}
    for f in files:
        s = bila_taliq(read(os.path.join(root, f)))
        texts[f] = s
        decls = [m for m in DECL.finditer(s) if len(m.group("ind")) <= 2]
        for i, m in enumerate(decls):
            kind = m.group("kind")
            name = m.group("name")
            kinds[kind] += 1
            if kind not in ("theorem", "lemma"):
                continue
            start = m.start()
            end = len(s)
            for m2 in decls[i + 1:]:
                if m2.group("ind") == "":
                    end = m2.start()
                    break
            body = s[start:end]
            k = body.find(":=")
            stmt = body[:k] if k >= 0 else body
            proof = body[k:] if k >= 0 else ""
            tcount = {t: len(re.findall(r"(?<![\w.])" + re.escape(t) + r"(?![\w'])", proof)) for t in TACTICS}
            tcount = {t: c for t, c in tcount.items() if c}
            shape = []
            if "∀" in stmt or re.search(r"\(\s*\w+(\s+\w+)*\s*:\s*", stmt):
                shape.append("∀")
            if "↔" in stmt:
                shape.append("↔")
            if "∃" in stmt:
                shape.append("∃")
            if re.search(r"\s=\s", stmt):
                shape.append("=")
            if "→" in stmt:
                shape.append("→")
            if "¬" in stmt or "≠" in stmt:
                shape.append("¬")
            if "∧" in stmt:
                shape.append("∧")
            if "∨" in stmt:
                shape.append("∨")
            if "≤" in stmt or "<" in stmt or "≥" in stmt:
                shape.append("≤")
            if "= true" in stmt or "= false" in stmt:
                shape.append("Bool")
            out.append({"milaf": f, "ism": name, "naw": kind, "sura": shape, "sinf": sinf(tcount, proof), "tiwal_qadiyya": len(stmt),
                        "tiwal_burhan": len(proof), "taktikat": tcount, "satr": s.count("\n", 0, start) + 1})
    return files, out, kinds, texts


def shabaka(files, ms, texts):
    """شبكةُ الاشتقاق: حافّةٌ من المبرهنة إلى كلّ مبرهنةٍ يذكر برهانُها اسمَها الأخير."""
    byname = collections.defaultdict(list)
    TAC = set(TACTICS) | {"split", "asl", "adad", "jam", "this", "left", "right", "first"}

    def salih(last):
        return last not in TAC and (("_" in last and len(last) >= 5) or len(last) >= 8) and not re.match(r"^h[A-Z0-9_]?\w*$", last)

    for i, m in enumerate(ms):
        last = m["ism"].split(".")[-1]
        if salih(last):
            byname[last].append(i)
    pat = re.compile(r"[A-Za-z_][A-Za-z0-9_'.]*")
    edges = []
    indeg = collections.Counter()
    outdeg = collections.Counter()
    top = re.compile(r"^(theorem|lemma|def|abbrev|structure|inductive|instance|end|namespace|section|@\[)")
    for i, m in enumerate(ms):
        lines = texts[m["milaf"]].split("\n")
        start = m["satr"] - 1
        j = start + 1
        while j < len(lines) and not top.match(lines[j]):
            j += 1
        body = "\n".join(lines[start:j])
        k = body.find(":=")
        proof = body[k:] if k >= 0 else ""
        refs = set()
        for tok in pat.findall(proof):
            last = tok.split(".")[-1]
            if last in byname and last != m["ism"].split(".")[-1]:
                refs.update(byname[last])
        for t in refs:
            edges.append((i, t))
            indeg[t] += 1
            outdeg[i] += 1
    adj = collections.defaultdict(list)
    for a, b in edges:
        adj[a].append(b)
    sys.setrecursionlimit(100000)
    depth = {}
    onstack = set()

    def d(i):
        if i in depth:
            return depth[i]
        if i in onstack:
            return 0
        onstack.add(i)
        best = 0
        for b in adj.get(i, []):
            best = max(best, 1 + d(b))
        onstack.discard(i)
        depth[i] = best
        return best

    for i in range(len(ms)):
        d(i)
    return {"n": len(ms), "edges": len(edges), "leaves": sum(1 for i in range(len(ms)) if outdeg[i] == 0),
            "depth_hist": {str(k): v for k, v in sorted(collections.Counter(depth.values()).items())},
            "max_depth": max(depth.values()) if depth else 0,
            "hubs": [(ms[i]["milaf"], ms[i]["ism"], indeg[i]) for i, _ in indeg.most_common(12)],
            "deepest": [(ms[i]["milaf"], ms[i]["ism"], depth[i]) for i in sorted(depth, key=lambda x: -depth[x])[:8]]}


def khulasa(ms):
    asnaf = collections.Counter(m["sinf"] for m in ms)
    tak = collections.Counter()
    for m in ms:
        for t, c in m["taktikat"].items():
            tak[t] += c
    suwar = collections.Counter(x for m in ms for x in m["sura"])
    mujalladat = collections.Counter(m["milaf"].split("/")[0] for m in ms)
    return {"n": len(ms), "asnaf": dict(asnaf), "taktikat": dict(tak.most_common(20)), "suwar": dict(suwar), "mujalladat": dict(mujalladat),
            "sorry_admit_native": sum(1 for m in ms if any(k in m["taktikat"] for k in ("sorry", "admit", "native_decide")))}


if __name__ == "__main__":
    args = sys.argv[1:]
    o = args.index("--out")
    outp = args[o + 1]
    args = args[:o] + args[o + 2:]
    root = args[0]
    dirs = args[1:] or ["."]
    files, out, kinds, texts = jard(root, dirs)
    res = {"root": root, "dirs": dirs, "files": len(files), "kinds": dict(kinds), "khulasa": khulasa(out), "shabaka": shabaka(files, out, texts),
           "mubarhanat": out}
    json.dump(res, open(outp, "w", encoding="utf-8"), ensure_ascii=False, indent=0)
    print(json.dumps({k: v for k, v in res.items() if k != "mubarhanat"}, ensure_ascii=False, indent=1))
