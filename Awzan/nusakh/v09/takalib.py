"""الترخيصُ المميِّز للجذور: قناعُ التعارض في القانون على تجاور الأصول، مقيسًا على تقاليب الخليل في العين.

* **المرجع**: كتاب العين (البصمة e809c626…). تُقرأ فيه سلاسلُ الحروف المفردة المتبوعة بحكمٍ: مستعمل، مستعملان،
  مستعملات، مهمل، مهملان، مهملات. كلُّ سلسلةٍ تُقطَّع تقاليبَ من حرفين أو ثلاثة على مجموعةٍ واحدة.
* **المستعمل** ما سمّاه مستعملًا. **وغيرُ المستعمل** سائرُ تقاليب المجموعة الستّة، صرّح بإهماله أو سكت عنه، ويُعدّ
  الصريحُ وحدَه على حدة.
* **القناع**: تعارضٌ بين أصلين متجاورين من مخرجٍ واحد، مختلفين، غيرِ معتلّين. هو قناعُ القانون نفسُه (`conflict` في
  `ighlaq`، و`rawStepC` في Lean). ومعه مقياسُ المجموعة: في المجموعة زوجٌ متعارضٌ ولو لم يتجاورا.
* **وبعده** شهادةُ المعاجم اللاحقة: هل جاء الجذرُ في لسان العرب أو المقاييس (`naql/shuhud.tsv.gz`)."""
import gzip, itertools, json, re, sys
from collections import Counter, defaultdict
sys.path.insert(0, "/home/claude/awzan7"); sys.path.insert(0, "/home/claude/awzan8")
import ighlaq as I
import maajim as M

V = r"(مستعملة|مستعملات|مستعملان|مستعمل|مهملة|مهملات|مهملان|مهمل)"
PAT = re.compile(r"((?:(?<![\u0621-\u064a])[\u0621-\u064a](?![\u0621-\u064a])\s+){2,}[\u0621-\u064a]?\s*)" + V)
NORM = {"أ": "ء", "إ": "ء", "آ": "ء", "ؤ": "ء", "ئ": "ء", "ى": "ي", "ة": "ت"}
SHUHUD = "/home/claude/saleh1967/alghanem/corpora/naql/shuhud.tsv.gz"


def later_roots(path=SHUHUD):
    """جذورُ لسان العرب (m) والمقاييس (f) وحدهما. العمودُ الثالث رمزُ المصادر، وk هو العين نفسُه فلا يُعدّ شاهدًا عليه."""
    return {l.split("\t")[0] for l in gzip.open(path, "rt", encoding="utf-8").read().splitlines()
            if set(l.split("\t")[2]) & {"m", "f"}}


def nabt(ch):
    ch = NORM.get(ch, ch)
    return 28 if ch in "ءا" else I.LET.get(ch)


def conf(a, b):
    return I.conflict(I.TS[a], I.TS[b])


def chunk(L):                         # تقطيعُ السلسلة تقاليبَ من ثلاثة أو اثنين على مجموعةٍ واحدة بلا تكرار
    for k in (3, 2):
        if len(L) % k:
            continue
        ch = [tuple(L[i:i + k]) for i in range(0, len(L), k)]
        if len({tuple(sorted(c)) for c in ch}) == 1 and len(set(ch)) == len(ch):
            return k, ch
    return 0, L


def listings():
    t = M.sealed_text(M.DEPOSITS[0][1], M.DEPOSITS[0][2])
    body = t[t.find("#META#Header#End#"):].replace("~~", " ").replace("\n", " ")
    out = []
    for g, v in PAT.findall(body):
        k, ch = chunk([NORM.get(c, c) for c in g.split()])
        out.append((k, ch, v.startswith("مستعمل") if k else None))
    return out


def main():
    ls = listings()
    st = Counter(k for k, _, _ in ls)
    used, explicit_unused, sets = set(), set(), {}
    for k, ch, ok in ls:
        if k != 3:
            continue
        s = tuple(sorted(ch[0]))
        sets[s] = True
        for c in ch:
            (used if ok else explicit_unused).add(c)
    sh = later_roots()
    tab, counter = Counter(), []
    for s in sets:
        for p in set(itertools.permutations(s)):
            ids = [nabt(c) for c in p]
            if None in ids:
                tab["no_carrier"] += 1
                continue
            adj = conf(ids[0], ids[1]) or conf(ids[1], ids[2])
            whole = any(conf(ids[i], ids[j]) for i in range(3) for j in range(3) if i != j)
            verdict = "مستعمل" if p in used else "مهمل صريح" if p in explicit_unused else "مسكوت"
            tab[("adj_forbidden" if adj else "adj_allowed", verdict)] += 1
            tab[("set_conflict" if whole else "set_clean", verdict)] += 1
            tab[("later_attested" if "".join(p) in sh else "later_absent", verdict)] += 1
            if adj and verdict == "مستعمل":
                counter.append("".join(p))
    def rate(key):
        u = tab[(key, "مستعمل")]; n = u + tab[(key, "مهمل صريح")] + tab[(key, "مسكوت")]
        return {"n": n, "used": u, "used_pct": round(100 * u / n, 2) if n else None}
    res = {"listings": dict(st), "triliteral_sets": len(sets), "permutations_used": len(used),
           "permutations_explicit_unused": len(explicit_unused),
           "adjacent_mask": {"allowed": rate("adj_allowed"), "forbidden": rate("adj_forbidden")},
           "set_mask": {"clean": rate("set_clean"), "conflict": rate("set_conflict")},
           "later_dictionaries": {"attested": rate("later_attested"), "absent": rate("later_absent")},
           "used_but_mask_forbidden": sorted(counter),
           "four_cells": {"مستعمل مرخَّص": tab[("adj_allowed", "مستعمل")],
                          "مهمل مرخَّص": tab[("adj_allowed", "مهمل صريح")] + tab[("adj_allowed", "مسكوت")],
                          "مستعمل يمنعه القناع": tab[("adj_forbidden", "مستعمل")],
                          "ممتنع (قناعًا واستعمالًا)": tab[("adj_forbidden", "مهمل صريح")] + tab[("adj_forbidden", "مسكوت")]},
           "raw": {"|".join(k) if isinstance(k, tuple) else k: v for k, v in tab.items()}}
    json.dump(res, open("takalib.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps({k: v for k, v in res.items() if k != "raw"}, ensure_ascii=False))


if __name__ == "__main__":
    main()
