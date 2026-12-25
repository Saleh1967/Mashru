"""يولّد `AwzanTasnifJadwal.lean` من مخرج `tasnif.py`: المرتبتان الأوليان من شجرة الأصناف، وشواهدُ ألفاظٍ بسلالاتها.

**الرموز**:

* الفئة: 1 ذات، 2 معنى، 3 حدث.
* القسم: 1 جماد، 2 نبات، 3 حيوان، 4 إنسان، 5 جزء، و100 + رقمُ الملفّ المعجميّ للمعنى والحدث.
* الفصيلة: ترتيبُ الكتاب في قائمة الكتب مرتّبةً، من 1.
* الجنس: رقمُ العقدة.
* النوع: ترتيبُ اللفظ في ألفاظ المصدر مرتّبةً، من 1.

**الشاهد**: لكلّ عمقٍ يقع، أوّلُ لفظٍ بالترتيب له ذلك العمق وسلالاتُه 12 فأقلّ.
"""
from __future__ import annotations

import gzip
import sys
from collections import defaultdict

sys.path.insert(0, "/home/claude/awzan17")
import tasnif as TS  # noqa: E402

LEAN = "/home/claude/awzan/lean/AwzanTasnifJadwal.lean"
FIA_R = {"ذات": 1, "معنى": 2, "حدث": 3}
DHAT_R = {"جماد": 1, "نبات": 2, "حيوان": 3, "إنسان": 4, "جزء": 5}


def ramz_qism(name, lex_r):
    return DHAT_R[name] if name in DHAT_R else 100 + lex_r[name]


def mawad(T):
    lex_r = {v: k for k, v in T.lexn.items()}
    kutub = sorted({k for k in TS.uqad()[0].values() if k is not TS.LA})
    out = {}
    for src in ("tayy", "lane"):
        rows = [l.rstrip("\n").split("\t") for l in open(f"{TS.OUT}/tasnif/{src}/asnaf.tsv", encoding="utf-8")][1:]
        code = {}
        asnaf = []
        for raqm, ab, rutba, qima, *_ in rows:
            raqm, ab = int(raqm), int(ab)
            if rutba == "فئة":
                code[raqm] = [FIA_R[qima]]
            elif rutba == "قسم":
                code[raqm] = code[ab] + [ramz_qism(qima, lex_r)]
            else:
                continue
            asnaf.append((raqm, ab, code[raqm]))
        sil = defaultdict(list)
        with gzip.open(f"{TS.OUT}/tasnif/{src}/silalat.tsv.gz", "rt", encoding="utf-8") as f:
            next(f)
            for l in f:
                r = l.rstrip("\n").split("\t")
                sil[r[0]].append(r[2:])
        words = sorted(sil)
        widx = {w: i + 1 for i, w in enumerate(words)}

        def enc(s):
            f, q, k, n, w = s
            return [None if f == "لا حكم" else FIA_R[f], None if q == "لا حكم" else ramz_qism(q, lex_r),
                    None if k == "لا حكم" else kutub.index(k) + 1, int(n), widx[w]]
        umq = {}
        with gzip.open(f"{TS.OUT}/tasnif/{src}/umq.tsv.gz", "rt", encoding="utf-8") as f:
            next(f)
            for l in f:
                r = l.rstrip("\n").split("\t")
                umq[r[0]] = int(r[2])
        shawahid = []
        for d in sorted(set(umq.values())):
            w = next((w for w in words if umq[w] == d and len(sil[w]) <= 12), None)
            if w is not None:
                L = [enc(s) for s in sil[w]]
                m = TS.mushtarak([[TS.LA if x is None else x for x in s] for s in L])
                shawahid.append((w, d, L, m))
        out[src] = (asnaf, shawahid)
    return out


def q(x):
    return "L" if x is None or x is TS.LA else f"q {x}"


def lean(out):
    P = ["/-",
         "  AwzanTasnifJadwal.lean — مولَّدٌ بـ `jadwal_lean.py` من مخرج `tasnif.py` (PREREG_v16.md ب). لا يُحرَّر باليد.",
         "",
         "  * **المرتبتان الأوليان** من شجرة الأصناف لكلّ مصدر: (رقم، أب، بادئةٌ بالرموز).",
         "    `salim`: الأبُ أصغرُ رقمًا، وصنفُ الفئة أبوه الجذر، وأبو صنف القسم صنفُ فئته بعينه.",
         "    `bila_tikrar`: لا يتكرّر صنف، فالإخوةُ يفترقون بفصل.",
         "    `la_khamis`: لا قسمَ للذات خارج الخمسة (جماد، نبات، حيوان، إنسان، جزء).",
         "  * **شواهدُ الألفاظ**: سلالاتُ لفظٍ بالرموز، وعمقُ تعيينه ومعيَّنُه كما حسبهما `tasnif.py`، تعيد حسابَهما تعريفاتُ",
         "    `AwzanTasnif` نفسُها (`decide`).",
         "",
         "  الوسم: مبرهنٌ على الشاهد.",
         "-/",
         "import AwzanTasnif", "", "set_option autoImplicit false", "set_option maxRecDepth 100000", "",
         "namespace AwzanTasnifJadwal", "open AwzanTasnif", "",
         "def q (n : Nat) : Qima := .qima n", "def L : Qima := .laHukm", "",
         "def salim (T : List (Nat × Nat × List Nat)) : Bool :=",
         "  T.all fun r => r.2.1 < r.1 &&",
         "    ((r.2.2.length == 1 && r.2.1 == 0) ||",
         "     (r.2.2.length == 2 && T.any fun p => p.1 == r.2.1 && p.2.2 == r.2.2.take 1))", "",
         "def bila_tikrar : List (List Nat) → Bool",
         "  | [] => true",
         "  | x :: xs => !xs.contains x && bila_tikrar xs", "",
         "def la_khamis (T : List (Nat × Nat × List Nat)) : Bool :=",
         "  T.all fun r => match r.2.2 with",
         "    | [1, c] => [1, 2, 3, 4, 5].contains c",
         "    | _ => true", ""]
    for src, (asnaf, shawahid) in out.items():
        name = "Tayy" if src == "tayy" else "Lane"
        P.append(f"/-- المرتبتان الأوليان للمصدر «{src}» ({len(asnaf)} صنفًا). -/")
        P.append(f"def asnaf{name} : List (Nat × Nat × List Nat) := [")
        P.append(",\n".join(f"  ({a}, {b}, {c})" for a, b, c in asnaf) + "]")
        P.append("")
        P.append(f"theorem salim_{src} : salim asnaf{name} = true := by decide")
        P.append(f"theorem bila_tikrar_{src} : bila_tikrar (asnaf{name}.map (·.2.2)) = true := by decide")
        P.append(f"theorem la_khamis_{src} : la_khamis asnaf{name} = true := by decide")
        P.append("")
        for w, d, Ls, m in shawahid:
            P.append(f"/-- شاهد «{w}» ({src}): {len(Ls)} سلالة، وعمقُ تعيينه {d}. -/")
            P.append(f"def s_{src}_{d} : Silala := [{', '.join(q(x) for x in Ls[0])}]")
            P.append(f"def L_{src}_{d} : List Silala := [" + ", ".join("[" + ", ".join(q(x) for x in s) + "]" for s in Ls[1:]) + "]")
            P.append(f"theorem umq_{src}_{d} : umq s_{src}_{d} L_{src}_{d} = {d} := by decide")
            P.append(f"theorem muayyan_{src}_{d} : mushtarak s_{src}_{d} L_{src}_{d} = [{', '.join(q(x) for x in m)}] := by decide")
            P.append("")
    P.append("end AwzanTasnifJadwal")
    open(LEAN, "w", encoding="utf-8").write("\n".join(P) + "\n")


if __name__ == "__main__":
    out = mawad(TS.Shajara())
    lean(out)
    for src, (a, s) in out.items():
        print(src, len(a), [(w, d, len(L)) for w, d, L, _ in s])
