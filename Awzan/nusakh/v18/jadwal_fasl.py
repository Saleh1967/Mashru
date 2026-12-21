"""يولّد `AwzanFaslJadwal.lean` من مخرج v17:

* **جدولُ القاعدة R على المودَع كلّه**: لكلّ مفهومٍ موروثٍ بقيمةٍ واحدة شهودُه وحكمُه وأهو تحت process.
  ويعيد Lean الحكمَ بتعريف `AwzanFasl.qaida` نفسه، ويعدّ المقلوبَ وما تحت process منه، ويشهد أنّه لا ثابتَ فيه.
* **المرتبتان الأوليان من السلسلة المتّفق عليها** (فئة › قسم) لكلّ مصدر، بشروط v16 (`salim`، `bila_tikrar`، `la_khamis`).
* **شواهدُ ألفاظٍ** بسلالاتها على السلسلة الجديدة: لكلّ عمقٍ يقع أوّلُ لفظٍ بالترتيب سلالاتُه 12 فأقلّ. ويعيد Lean عمقه.

الرموز: الفئةُ والقسمُ كما في `jadwal_lean.py` (v16). والجنسُ القريب رقمُ المفهوم الأب مضروبًا في 10 مع رقم نوع الكلمة
(n = 1، v = 2). والنوعُ ترتيبُ اللفظ.
"""
from __future__ import annotations

import csv
import gzip
import sys
from collections import defaultdict

sys.path.insert(0, "/home/claude/awzan17")
sys.path.insert(0, "/home/claude/awzan18")
import tasnif as TS  # noqa: E402
import jadwal_lean as JL  # noqa: E402

OUT = "/home/claude/awzan18"
LEAN = "/home/claude/awzan/lean/AwzanFaslJadwal.lean"
FIA = {"ذات": ".dhat", "معنى": ".mana"}
SH = {"ذات": "D", "معنى": "M", "-": "N"}
POS = {"n": 1, "v": 2}


def qawaid():
    rows = list(csv.DictReader(open(f"{OUT}/fasl/mafahim.tsv", encoding="utf-8"), delimiter="\t"))
    out = []
    for r in rows:
        if r["v_T"] not in FIA:
            continue
        nat = {"mawruth": ".mawruth", "taarud": ".taarud"}.get(r["natija"]) or f"(.maqlub {FIA[r['ila']]})"
        out.append((FIA[r["v_T"]], SH[r["wn"]], SH[r["ar"]], SH[r["mk"]], nat, r["process"] == "True"))
    return out


def thabit_count():
    """الثابتُ معدودًا من عمود `thabit` في الجدول، لا من شهود Lean."""
    rows = list(csv.DictReader(open(f"{OUT}/fasl/mafahim.tsv", encoding="utf-8"), delimiter="\t"))
    return sum(1 for r in rows if r["natija"] == "maqlub" and r["thabit"] == "True")


def ramz_p1(x):
    if x == "لا حكم":
        return None
    off, p = x.split("-")
    return int(off) * 10 + POS.get(p, 9)


def maratib(T):
    lex_r = {v: k for k, v in T.lexn.items()}
    out = {}
    for src in ("tayy", "lane"):
        sil = defaultdict(list)
        with gzip.open(f"{OUT}/maratib/{src}/silalat.tsv.gz", "rt", encoding="utf-8") as f:
            next(f)
            for l in f:
                r = l.rstrip("\n").split("\t")
                sil[r[3]].append(r[:4])
        words = sorted(sil)
        widx = {w: i + 1 for i, w in enumerate(words)}

        def enc(s):
            f, q, p1, w = s
            return [None if f == "لا حكم" else JL.FIA_R[f], None if q == "لا حكم" else JL.ramz_qism(q, lex_r),
                    ramz_p1(p1), widx[w]]
        top, code = [], {}
        for L in sil.values():
            for s in L:
                e = enc(s)
                m = TS.muayyan([TS.LA if x is None else x for x in e])
                for k in range(min(2, len(m))):
                    code.setdefault(tuple(m[:k + 1]), None)
        keys = sorted(code, key=lambda k: (len(k), k))
        num = {k: i + 1 for i, k in enumerate(keys)}
        for k in keys:
            top.append((num[k], num[k[:-1]] if len(k) > 1 else 0, list(k)))
        shawahid = []
        U = {w: TS.mushtarak([[TS.LA if x is None else x for x in enc(s)] for s in L]) for w, L in sil.items()}
        for d in sorted({len(m) for m in U.values()}):
            w = next((w for w in words if len(U[w]) == d and len(sil[w]) <= 12), None)
            if w is not None:
                shawahid.append((w, d, [enc(s) for s in sil[w]], U[w]))
        out[src] = (top, shawahid)
    return out


def q(x):
    return "L" if x is None or x is TS.LA else f"q {x}"


def lean(R, M):
    P = ["/-",
         "  AwzanFaslJadwal.lean — مولَّدٌ بـ `jadwal_fasl.py` من مخرج v17 (`PREREG_v17.md`). لا يُحرَّر باليد.",
         "",
         "  * `qaida_mutabiqa`: حكمُ القاعدة R في الجدول لكلّ مفهومٍ يعيده `AwzanFasl.qaida` نفسُه.",
         "  * `adad_almaqlub`، `maqlub_taht_process`: المقلوبُ 44، منها 40 تحت process.",
         "  * `adad_althabit`: الثابتُ (ما شهدت له الأسرُ الثلاث، `thabat_iff`) خمسةٌ من المقلوب.",
         "  * `salim_*`، `bila_tikrar_*`، `la_khamis_*`: المرتبتان الأوليان من السلسلة المتّفق عليها.",
         "  * `umq_*`، `muayyan_*`: شواهدُ ألفاظٍ يعيد Lean عمقَ تعيينها ومعيَّنها.",
         "",
         "  الوسم: مبرهنٌ على الشاهد.",
         "-/",
         "import AwzanFasl", "import AwzanTasnif", "import AwzanTasnifJadwal", "", "set_option autoImplicit false", "set_option maxRecDepth 200000", "",
         "namespace AwzanFaslJadwal", "open AwzanFasl", "",
         "def N : Option Fia := none", "def D : Option Fia := some .dhat", "def M : Option Fia := some .mana", "",
         "def isMaqlub : Natija → Bool", "  | .maqlub _ => true", "  | _ => false", "",
         f"/-- القاعدة R على المودَع: (الموروث، الشهود، الحكم، تحت process)، {len(R)} مفهومًا. -/",
         "def jadwal : List (Fia × Shuhud × Natija × Bool) := ["]
    P.append(",\n".join(f"  ({v}, ⟨{a}, {b}, {c}⟩, {n}, {str(p).lower()})" for v, a, b, c, n, p in R) + "]")
    P += ["",
          "theorem qaida_mutabiqa : jadwal.all (fun r => qaida r.1 r.2.1 == r.2.2.1) = true := by decide",
          "theorem adad_almaqlub : (jadwal.filter (fun r => isMaqlub r.2.2.1)).length = "
          f"{sum(1 for r in R if r[4].startswith('(.maqlub'))} := by decide",
          "theorem maqlub_taht_process : (jadwal.filter (fun r => isMaqlub r.2.2.1 && r.2.2.2)).length = "
          f"{sum(1 for r in R if r[4].startswith('(.maqlub') and r[5])} := by decide",
          "theorem adad_althabit : (jadwal.filter (fun r => isMaqlub r.2.2.1 && decide (kam r.2.1 (akhar r.1) = 3))).length = "
          f"{thabit_count()} := by decide",
          "", "end AwzanFaslJadwal", "",
          "namespace AwzanFaslMaratib", "open AwzanTasnif AwzanTasnifJadwal", ""]
    for src, (top, shawahid) in M.items():
        name = "Tayy" if src == "tayy" else "Lane"
        P.append(f"/-- المرتبتان الأوليان (فئة › قسم) من السلسلة المتّفق عليها للمصدر «{src}». -/")
        P.append(f"def asnaf{name} : List (Nat × Nat × List Nat) := [")
        P.append(",\n".join(f"  ({a}, {b}, {c})" for a, b, c in top) + "]")
        P += ["", f"theorem salim_{src} : salim asnaf{name} = true := by decide",
              f"theorem bila_tikrar_{src} : bila_tikrar (asnaf{name}.map (·.2.2)) = true := by decide",
              f"theorem la_khamis_{src} : la_khamis asnaf{name} = true := by decide", ""]
        for w, d, Ls, m in shawahid:
            P.append(f"/-- شاهد «{w}» ({src}): {len(Ls)} سلالة على فئة › قسم › جنسٍ قريب › نوع، وعمقُ تعيينه {d}. -/")
            P.append(f"def s_{src}_{d} : Silala := [{', '.join(q(x) for x in Ls[0])}]")
            P.append(f"def L_{src}_{d} : List Silala := [" + ", ".join("[" + ", ".join(q(x) for x in s) + "]" for s in Ls[1:]) + "]")
            P.append(f"theorem umq_{src}_{d} : umq s_{src}_{d} L_{src}_{d} = {d} := by decide")
            P.append(f"theorem muayyan_{src}_{d} : mushtarak s_{src}_{d} L_{src}_{d} = [{', '.join(q(x) for x in m)}] := by decide")
            P.append("")
    P.append("end AwzanFaslMaratib")
    open(LEAN, "w", encoding="utf-8").write("\n".join(P) + "\n")


if __name__ == "__main__":
    R = qawaid()
    M = maratib(TS.Shajara())
    lean(R, M)
    print(len(R), {s: (len(t), [(w, d, len(L)) for w, d, L, _ in sh]) for s, (t, sh) in M.items()})
