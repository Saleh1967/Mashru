"""كلُّ لفظٍ في كلّ معجمٍ مودَع، بالبصمة قبل القراءة: المشكولُ يُرخَّص بالقوانين الأربعة وأنماطها، وغيرُ المشكول
(أو ناقصُه) يُعدّ ليفُ هيكله (bwd_exact)، والباقي يُسمّى. نوعُ كلّ مودَع: وضع (معجم)."""
import gzip, hashlib, json, re, sys, statistics, time
from collections import Counter
sys.path.insert(0, "/home/claude/awzan7"); sys.path.insert(0, "/home/claude/awzan8")
import ighlaq as I
import hayakil as H

C = "/home/claude/saleh1967/alghanem/corpora/"
DEPOSITS = [
    ("العين", C + "kitab/0170KhalilFarahidi.Cayn.JK000930-ara1.gz",
     "e809c626239dee34bddd688b4382a8e314a559a0c700831b8b747fb01ed7d8a1", "openiti"),
    ("المخصص", C + "mukhassas/0458IbnSidaMursi.Mukhassas.Shamela0003590-ara1.gz",
     "936c68e0c2c62ddbfb881c573487c7b37650ef69117bca364c219b6d1bf8e76c", "openiti"),
    ("لين", C + "lane/lane-lines.txt.gz",
     "248def99adaf4ba565f250685b102591b3cbce4c1d09524fbb58f92bf270a1d5", "lines"),
    ("لسان العرب", C + "lisan/0711IbnManzurIfriqi.LisanCarab.Shamela0001687-ara1.mARkdown.gz",
     "34fa56710a5b701532a34cb70f8fe440b261e80ae3c40d9667d18b65be7ed86d", "openiti"),
]
TOK = re.compile("[\u0621-\u063A\u0641-\u064A\u0671][\u0621-\u063A\u0641-\u064A\u064B-\u0652\u0670\u0671]*")
UNIQUE = {"LICENSED", "LICENSED_WAQF", "L7", "A6", "A7", "A8"}


def sealed_text(path, sha):
    raw = gzip.decompress(open(path, "rb").read())
    if hashlib.sha256(raw).hexdigest() != sha:
        raise SystemExit("SEAL_BROKEN:" + path)
    return raw.decode("utf-8")


def tokens(text, kind):
    if kind == "openiti":
        i = text.find("#META#Header#End#")
        text = text[i + 17:] if i >= 0 else text
    return TOK.findall(text.replace("\u0640", ""))


def classify(t):
    marked = any(c in I.MARKS for c in t)
    if not marked:
        if len(t) == 1:
            return "SYMBOL", 0
        n, tier = H.fiber(t)
        return (f"SKELETON_T{tier}", n) if n else ("LEFT:SKELETON_ZERO", 0)
    how, cells, _ = I.sense(t)
    if cells is not None:
        if I.law_run(cells, I.conflict)[0]:
            return "LICENSED", 1
        if I.law_run(cells, I.conflict, waqf=True)[0]:
            return "LICENSED_WAQF", 1
        if I.law_run(cells, I.conflict7)[0] or I.law_run(cells, I.conflict7, waqf=True)[0]:
            return "L7", 1
        cat = "dead_other"
    else:
        cat = how
    for f in I.ORDER.get(cat, ()):
        if f is I.close_wasl or f is I.close_names:
            continue                                   # جردُ صيغٍ بلا سابق؛ والفواتحُ للمصحف
        r = f(t, None)
        if r:
            if r.startswith("FIBER"):
                return "COMPLETION_FIBER", int(r.split(":")[1])
            if "FIBER" in r:
                return "PATTERN_FIBER", int(r.split("FIBER")[1])          # بدائلُ نمطٍ مرخَّصةٌ كلُّها
            return r.split(":")[0], 1
    n, tier = H.fiber(t)                               # الهيكلُ مقيَّدًا بعلاماته
    if n:
        return f"MARKED_SKELETON_T{tier}", n
    return "LEFT:" + I.name_left(t, cat), 0


def measure(name, path, sha, kind):
    t0 = time.time()
    occ = Counter(tokens(sealed_text(path, sha), kind))
    by_occ, by_form, fib, left = Counter(), Counter(), {}, Counter()
    for t, k in occ.items():
        c, n = classify(t)
        by_occ[c] += k; by_form[c] += 1
        if n > 1 or c.startswith(("SKELETON", "MARKED", "COMPLETION", "PATTERN_FIBER")):
            fib.setdefault(c, []).append(n)
        if c.startswith("LEFT"):
            left[(c, t)] += k
    N, F = sum(occ.values()), len(occ)
    uniq = sum(v for c, v in by_occ.items() if c in UNIQUE)
    fibc = sum(v for c, v in by_occ.items() if c.startswith(("SKELETON", "MARKED", "COMPLETION", "PATTERN_FIBER")))
    res = {"sha256": sha, "kind": "وضع: معجم", "tokens": N, "forms": F,
           "vocalized_token_pct": round(100 * sum(k for t, k in occ.items() if any(c in I.MARKS for c in t)) / N, 2),
           "by_tokens": dict(by_occ), "by_forms": dict(by_form),
           "unique_pct": round(100 * uniq / N, 3), "fiber_pct": round(100 * fibc / N, 3),
           "symbol_pct": round(100 * by_occ["SYMBOL"] / N, 3),
           "left_pct": round(100 * sum(v for c, v in by_occ.items() if c.startswith("LEFT")) / N, 4),
           "fiber_stats": {c: {"forms": len(v), "median": statistics.median(v), "max": max(v)} for c, v in fib.items()},
           "left_top": [[c, t, k] for (c, t), k in left.most_common(25)], "seconds": round(time.time() - t0)}
    print(name, json.dumps({k: res[k] for k in ("tokens", "forms", "vocalized_token_pct", "unique_pct", "fiber_pct",
                                                "symbol_pct", "left_pct", "seconds")}, ensure_ascii=False), flush=True)
    return res


if __name__ == "__main__":
    only = sys.argv[1:]
    out = {}
    for d in DEPOSITS:
        if not only or d[0] in only:
            out[d[0]] = measure(*d)
    json.dump(out, open("maajim.json" if not only else f"maajim_{'_'.join(only)}.json", "w"), ensure_ascii=False, indent=1)
