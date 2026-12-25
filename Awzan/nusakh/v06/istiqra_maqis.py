"""القياسُ على المودَعات المشكولة: ما يصل خاناتٍ، وما يُبقيه القانونُ حيًّا، وأنواعُ مقاطعه — وما لا يصل باسمه.
الحسّ: البوّابةُ الرسميّة gate.api.enter أوّلًا، ثمّ الجسرُ الصارم gate.bridge.bridge لما رفضته (READY وحدها)."""
import sys, re, gzip, json, time
from collections import Counter
sys.path.insert(0, "/home/claude/saleh1967/alghanem")
from gate import api, bridge
from maqtaa import dS, syl_types, QT, DEAD, FINAL, law
CAR = law["carriers"]; H = "َُِْ"
AR = re.compile(r"^[\u0621-\u063A\u0641-\u064A\u064B-\u0652\u0670\u0671]+$")
g = api.gate()
name = lambda cs: "".join(CAR[a // 4] + H[a % 4] for a in cs)


def to_cells(atoms):
    return [4 * CAR.index(x[0]) + H.index(x[1]) for x in atoms]


def sense(t, cache={}):
    if t in cache:
        return cache[t]
    r = g.enter(t.encode())
    if isinstance(r, api.Certificate):
        out = ("gate", to_cells(r.atoms))
    else:
        b = bridge.bridge(t)
        if b.get("status") == "READY" and b.get("canonical_atoms"):
            atoms = b["canonical_atoms"]
            try:
                out = ("bridge", to_cells([(x["carrier"], x["haraka"]) if isinstance(x, dict) else x for x in atoms]))
            except Exception:
                out = ("bridge_unreadable", None)
        else:
            out = ("refused:" + r.status + ":" + ",".join(r.reasons), None)
    cache[t] = out
    return out


def measure(label, tokens):
    st, kinds, types, dead_forms, viol = Counter(), Counter(), Counter(), Counter(), 0
    t0 = time.time()
    for t in tokens:
        if not AR.match(t):
            st["non_word"] += 1
            continue
        st["words"] += 1
        how, cells = sense(t)
        kinds[how.split(":")[0] if how.startswith("refused") else how] += 1
        if cells is None:
            st[how] += 1
            continue
        ty, q = syl_types(cells)
        six = q not in (0, 9)
        st["six_type_valid"] += six
        k = 0; live = True
        for i, a in enumerate(cells):
            k = QT[k][a]
            if k == DEAD:
                live = False; break
        if live:
            st["law_live"] += 1
            st["law_accepts"] += FINAL[k]
            qq = 0
            for a in cells:                       # مرآةُ wasl_four: كلُّ بادئةٍ ≤ 6
                qq = dS(qq, a)
                if qq > 6:
                    viol += 1; break
        else:
            dead_forms[name(cells)] += 1
        for x in ty:
            types[x] += 1
        if q in (7, 8):
            st["ends_cvcc_or_cvvcc"] += 1
    st["theorem_violations"] = viol
    print(f"{label}: {dict(st)} | sense {dict(kinds)} | {time.time() - t0:.0f}s")
    return {"stat": dict(st), "sense": dict(kinds), "syllable_types": dict(types),
            "law_dead_top": dead_forms.most_common(25), "law_dead_forms": len(dead_forms)}


def quran():
    lines = [v for v in open("/home/claude/saleh1967/alghanem/corpora/quran-simple-enhanced.txt", encoding="utf-8").read().split("\n") if v.strip()]
    return [t for line in lines for t in line.split() if not api.is_marker(t)]


def tashkeela():
    return open("/home/claude/saleh1967/alghanem/corpora/tashkeela-fadel-test.txt", encoding="utf-8").read().split()


def sahihain(limit=300000):
    out = []
    with gzip.open("/home/claude/saleh1967/alghanem/corpora/hadith/sahihain-lines.txt.gz", "rt", encoding="utf-8") as f:
        for line in f:
            out += [t for t in line.split() if not t.startswith("<")]
            if len(out) >= limit:
                break
    return out[:limit]


if __name__ == "__main__":
    b = bridge.bridge("مُشْتَرَكَةٍ")
    print("bridge atom sample:", b["canonical_atoms"][:2])
    res = {"quran": measure("quran", quran()), "tashkeela_test": measure("tashkeela", tashkeela()),
           "sahihain_first_300k": measure("sahihain", sahihain())}
    json.dump(res, open("istiqra_maqis.json", "w"), ensure_ascii=False, indent=1)
