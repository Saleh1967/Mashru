"""الربطُ بالكلمة بالترخيص الجبريّ المتدرّج من الخانات الـ116 (`PREREG_rabt116.md`؛ مرآةُ `AwzanRabt116.lean`).

**الجهتان.**

* **المخصّص**: مداخلُه وموصوفاتُه رسمًا بلا علامة، وجذوعُها بنزع سابقةٍ من `PREF` وضميرٍ متّصلٍ من `ENCL` (جردُ 2c).
* **AWN**: لفظٌ مفردٌ مشكولٌ شكلًا جزئيًّا تحت مفهومه، وجذرُه إن كان.

**البدائل** (`alts`): لكلّ حرفٍ خياراتٌ من الخانات.

* بلا علامة: `letter_alts` من v7 بالطبقة 2.
* بعلامة: من حوامل الحرف بالعلامة.

**الدرجات**:

| الدرجة | الشرط |
|---|---|
| 0 الحامل | حاملٌ مشترك في كلّ موضع |
| 1 الخانة | خيارٌ مشترك في كلّ موضع |
| 2 القانون | `fiber_dp(التقاطع) > 0`، بالقانون غير المعدَّل وختم الوقف |
| 3 الطيّ | `fold(r, p)` لقالبٍ من جرد `tayy` إكمالٌ مرخَّصٌ للتقاطع، بجذر AWN |
"""
from __future__ import annotations

import gzip
import json
import os
import pickle
import random
import re
import sys
from collections import Counter, defaultdict

sys.path.insert(0, "/home/claude/awzan7")
sys.path.insert(0, "/home/claude/awzan8")
sys.path.insert(0, "/home/claude/awzan9")
sys.path.insert(0, "/home/claude/awzan12")
sys.path.insert(0, "/home/claude/awzan13")
import ighlaq as I  # noqa: E402
import tayy as T  # noqa: E402
from dalala import PREF  # noqa: E402
import madakhil as K  # noqa: E402
import marajic as R  # noqa: E402

ENCL = ["", "ه", "ها", "هم", "هن", "هما", "ك", "كم", "كن", "كما", "ني"]
AWN_RAW = "/home/claude/dl_awn/wn-data-arb.tab"
VOW = {"\u064e": 0, "\u064f": 1, "\u0650": 2}
TAN = {"\u064b": 0, "\u064c": 1, "\u064d": 2}
SUK, SHD, DAG = "\u0652", "\u0651", "\u0670"
MARKSET = set(VOW) | set(TAN) | {SUK, SHD, DAG}
NUN_SAKINA = 4 * 24 + 3
OUT = "/home/claude/awzan16"


class _All:
    def __contains__(self, x):
        return True


# ---------- البدائل ----------

def units(t: str):
    """(حرف، علامات) لكلّ حرف، أو None لما ليس لفظًا مفردًا."""
    out = []
    for ch in t.replace("\u0640", ""):
        if "\u0621" <= ch <= "\u064a" or ch == "ٱ":
            out.append([ch, ""])
        elif ch in MARKSET and out:
            out[-1][1] += ch
        else:
            return None
    return out or None


def carriers(rasm: str, i: int) -> list[int]:
    """حواملُ الحرف كما في `letter_alts` بالطبقة 1."""
    base = I.letter_alts(rasm, i, 1)
    return sorted({o[0] // 4 for o in base if o}) if base else []


def alts(t: str):
    U = units(t)
    if U is None:
        return None
    rasm = "".join(u[0] for u in U)
    out = []
    for i, (ch, ms) in enumerate(U):
        if not ms or ch == "آ":
            a = I.letter_alts(rasm, i, 2)
            if a is None:
                return None
            out.append([tuple(o) for o in a])
            continue
        if DAG in ms:
            return None
        v = [VOW[m] for m in ms if m in VOW]
        tn = [TAN[m] for m in ms if m in TAN]
        sh, sk = SHD in ms, SUK in ms
        opts = []
        for c in carriers(rasm, i):
            if tn and sh:
                opts.append((4 * c + 3, 4 * c + tn[0], NUN_SAKINA))
            elif tn:
                opts.append((4 * c + tn[0], NUN_SAKINA))
            elif sh:
                opts += [(4 * c + 3, 4 * c + x) for x in (v or [0, 1, 2])]
            elif sk:
                opts.append((4 * c + 3,))
            elif v:
                opts.append((4 * c + v[0],))
        if not opts:
            return None
        out.append(opts)
    return out


# ---------- الدرجات (مرآةُ Lean) ----------

def hamil(o):
    return tuple(x // 4 for x in o)


def taqatu(A, B):
    return [[o for o in a if o in set(b)] for a, b in zip(A, B)]


def daraja0(A, B):
    return len(A) == len(B) and all(any(hamil(o) == hamil(o2) for o in a for o2 in b) for a, b in zip(A, B))


def daraja1(A, B):
    return len(A) == len(B) and all(taqatu(A, B))


def layf(Ix):
    """حسابُ الليف: عددُ إكمالات Ix المرخَّصة (`fiber_dp`، القانون غير المعدَّل، ختمُ الوقف)."""
    return I.fiber_dp([[list(o) for o in a] for a in Ix])


def ikmalat_murakhkhasa(Ix, cap=20000):
    """الإكمالاتُ المرخَّصة نفسُها، بتقليمٍ بحالة القانون، إلى سقف."""
    out = []

    def go(k, q, acc):
        if len(out) >= cap:
            return
        if k == len(Ix):
            if I.FINAL_WAQF(q):
                out.append(tuple(acc))
            return
        for o in Ix[k]:
            q2 = I.run_raw(q, list(o))
            if q2 != 96:
                go(k + 1, q2, acc + list(o))
    go(0, 0, [])
    return out


_P = None


def templates():
    global _P
    if _P is None:
        p = "/tmp/tayy_P.pkl"
        if os.path.exists(p):
            _P = pickle.load(open(p, "rb"))
        else:
            lane, qac = T.lane_pairs(), T.qac_pairs()
            pairs = lane + sorted(set((w, r) for w, r, _ in qac))
            chosen, _ = T.inventory(pairs)
            _P = sorted({(pt, len(r)) for (w, r), A in zip(pairs, chosen) if A for pt in A})
            pickle.dump(_P, open(p, "wb"))
    return _P


_folds: dict[tuple, set] = {}


def folds(r: tuple) -> set:
    if r not in _folds:
        _folds[r] = {T.fold(r, p) for p, n in templates() if n == len(r) and T.wf(r, p, n)}
    return _folds[r]


def root_cells(root: str):
    """جذرُ AWN مطبَّعًا (PREREG_awn) ← حوامل، أو None."""
    j, q = R.awn_norm(root, _All())
    if q != "maqbul":
        return None
    try:
        return tuple(T.car(ch) for ch in j)
    except KeyError:
        return None


def daraja(A, B, root):
    """(أعلى درجة، الليفُ المشترك)."""
    if not daraja0(A, B):
        return -1, 0
    if not daraja1(A, B):
        return 0, 0
    Ix = taqatu(A, B)
    n = layf(Ix)
    if n == 0:
        return 1, 0
    if root is None:
        return 2, n
    F = folds(root)
    if n <= 5000:
        hit = any(s in F for s in ikmalat_murakhkhasa(Ix, cap=5000))
    else:                                  # ليفٌ كبير: يُمرّ على الطيّات نفسها
        hit = any(in_product(s, Ix) and I.law_run(list(s), I.conflict, waqf=True)[0] for s in F)
    return (3 if hit else 2), n


def in_product(s, Ix):
    """هل s إكمالٌ من إكمالات Ix؟ (تقطيعٌ بالبرمجة الديناميّة)."""
    reach = {0}
    for a in Ix:
        nxt = set()
        for j in reach:
            for o in a:
                if tuple(s[j:j + len(o)]) == o:
                    nxt.add(j + len(o))
        reach = nxt
        if not reach:
            return False
    return len(s) in reach


# ---------- الجهتان ----------

def awn_lemmas():
    """(مفهوم، نوعُ الكلمة، لفظ، صنف، جذرُ AWN الخام أو «»)."""
    out = []
    L = open(AWN_RAW, encoding="utf-8", errors="replace").read().splitlines()[1:]
    for k, ln in enumerate(L):
        syn, typ, val = ln.split("\t")
        if typ in ("arb:lemma", "arb:lemma:brokenplural"):
            root = ""
            if k + 1 < len(L):
                s2, t2, v2 = L[k + 1].split("\t")
                if s2 == syn and t2 == "arb:lemma:root":
                    root = v2
            out.append((syn, syn.rsplit("-", 1)[-1], val, typ.split(":")[-1], root))
    return out


def skeleton_key(rasm: str):
    """مفاتيحُ الفهرس: تسلسلاتُ الحوامل الأولى (ى حاملان)."""
    cs = [carriers(rasm, i) for i in range(len(rasm))]
    if any(not c for c in cs):
        return []
    keys = [()]
    for c in cs:
        keys = [k + (x,) for k in keys for x in c]
    return keys


def stems(tok: str):
    out = []
    for pre in PREF:
        if not tok.startswith(pre):
            continue
        for suf in ENCL:
            if suf and not tok.endswith(suf):
                continue
            st = tok[len(pre):len(tok) - len(suf)] if suf else tok[len(pre):]
            if len(st) >= 2:
                out.append((pre, st, suf))
    return out


def entry_tokens():
    """لفظُ المدخل أو الموصوف ← {عقدة: عدد}، من محلّل v12."""
    E = defaultdict(Counter)
    for nd in K.nodes():
        for w, k in K.classify(nd["body"]):
            if k in K.JINS:
                E[w][nd["id"]] += 1
    return E


def build():
    E = entry_tokens()
    lem = awn_lemmas()
    idx = defaultdict(list)
    for i, (syn, pos, lafz, kind, root) in enumerate(lem):
        U = units(lafz)
        if U is None:
            continue
        for key in skeleton_key("".join(u[0] for u in U)):
            idx[key].append(i)
    A_cache, B_cache = {}, {}
    rows = []
    for tok in sorted(E):
        for pre, st, suf in stems(tok):
            if st not in A_cache:
                A_cache[st] = alts(st)
            A = A_cache[st]
            if A is None:
                continue
            seen = set()
            for key in skeleton_key(st):
                for i in idx.get(key, ()):
                    if i in seen:
                        continue
                    seen.add(i)
                    syn, pos, lafz, kind, root = lem[i]
                    if lafz not in B_cache:
                        B_cache[lafz] = alts(lafz)
                    B = B_cache[lafz]
                    if B is None:
                        continue
                    g, n = daraja(A, B, root_cells(root) if root else None)
                    if g >= 0:
                        rows.append((tok, pre, st, suf, lafz, syn, pos, kind, root or "-", g, n))
    os.makedirs(f"{OUT}/rawabit/awn_kalima", exist_ok=True)
    with gzip.open(f"{OUT}/rawabit/awn_kalima/rawabit.tsv.gz", "wt", encoding="utf-8") as f:
        f.write("lafz\tsabiqa\tjidhc\tlahiqa\tlafz_awn\tmafhum\tnaw_kalima\tsinf\tjidhr_awn\tdaraja\tlayf\n")
        for r in rows:
            f.write("\t".join(str(x) for x in r) + "\n")
    with gzip.open(f"{OUT}/rawabit/awn_kalima/madakhil.tsv.gz", "wt", encoding="utf-8") as f:
        f.write("lafz\tuqda\tadad\n")
        for tok in sorted(E):
            for n, c in sorted(E[tok].items()):
                f.write(f"{tok}\t{n}\t{c}\n")
    return E, rows


if __name__ == "__main__":
    E, rows = build()
    g = Counter(r[9] for r in rows)
    print("ألفاظ المداخل", len(E), "أزواج الربط", len(rows), dict(sorted(g.items())))
