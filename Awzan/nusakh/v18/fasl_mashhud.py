"""الفصلُ المشهود (`PREREG_v17.md` أ وتعديلُه): فئةُ كلّ مفهومٍ اسميّ مربوط بالقاعدة R (مرآةُ `AwzanFasl.qaida`).

**الحالة**: مفهومٌ اسميّ مربوطٌ في v16. **وأسرتُها**: شجرةُ WordNet، ومنها القيمةُ الموروثة v_T (فئةُ v16).

**والأسرُ الثلاث المستقلّة عن الشجرة**:

| الأسرة | ما تشهد به |
|---|---|
| WN | الملفُّ المعجميّ |
| AR | وزنُ مصدرٍ قياسيٍّ لغير الثلاثيّ بطيّ الجذر، إكمالًا لبدائل لفظ AWN |
| MK | رسمُ لفظ AWN مفعولًا مطلقًا بعد فعلٍ من جذره في المخصّص |

**القاعدة R**: يُقلب الموروث بشاهدين للمنافس إذا لم يشهد للموروث شاهد. ويتعارض إذا شهد له واحد. وإلّا فهو موروث.
"""
from __future__ import annotations

import gzip
import json
import math
import os
import random
import re
import sys
from collections import Counter, defaultdict

sys.path.insert(0, "/home/claude/awzan16")
sys.path.insert(0, "/home/claude/awzan17")
sys.path.insert(0, "/home/claude/awzan12")
import rabt116 as RB  # noqa: E402
import tasnif as TS  # noqa: E402

OUT = "/home/claude/awzan18"
PROCESS = "00029677-n"
DHAT, MANA = "ذات", "معنى"
LA = None

WN_MANA = {"noun.act", "noun.event", "noun.process", "noun.phenomenon", "noun.state", "noun.attribute", "noun.feeling",
           "noun.cognition", "noun.communication", "noun.motive", "noun.relation", "noun.time", "noun.quantity",
           "noun.possession", "noun.shape"}
WN_DHAT = {"noun.artifact", "noun.object", "noun.substance", "noun.body", "noun.animal", "noun.plant", "noun.person",
           "noun.food", "noun.location"}
AMTHILA = [("إِكْرَاْم", "كرم", "إفعال"), ("تَعْلِيْم", "علم", "تفعيل"), ("تَعَلُّم", "علم", "تفعّل"),
           ("تَبَاْدُل", "بدل", "تفاعل"), ("اِنْكِسَاْر", "كسر", "انفعال"), ("اِجْتِمَاْع", "جمع", "افتعال"),
           ("اِسْتِخْرَاْج", "خرج", "استفعال")]
MUDARI = set("يتنأ")


# ---------- مرآةُ Lean ----------

def akhar(v):
    return MANA if v == DHAT else DHAT


def kam(w, v):
    return sum(1 for x in w if x == v)


def qaida(v, w):
    """`AwzanFasl.qaida`: w = (wn, ar, mk)."""
    if kam(w, akhar(v)) >= 2:
        return ("maqlub", akhar(v)) if kam(w, v) == 0 else ("taarud", None)
    return ("mawruth", v)


def qaida_sarima(v, w):
    if w[1] == akhar(v) and w[2] == akhar(v):
        return ("maqlub", akhar(v)) if kam(w, v) == 0 else ("taarud", None)
    return ("mawruth", v)


def sahb(i, w):
    w = list(w)
    w[i] = LA
    return tuple(w)


def thabit(v, w):
    return all(qaida(v, sahb(i, w)) == ("maqlub", akhar(v)) for i in range(3))


# ---------- الأسرة WN ----------

def wn_shahid(lexname):
    return MANA if lexname in WN_MANA else (DHAT if lexname in WN_DHAT else LA)


# ---------- الأسرة AR ----------

def khanat(lafz):
    """خاناتُ لفظٍ مشكولٍ شكلًا تامًّا، والحرفُ الأخير للوقف. وإلّا None (للأمثلة وللتعريف الأوّل)."""
    U, F = RB.units(lafz), RB.alts(lafz)
    if U is None or F is None:
        return None
    out = []
    for i, opts in enumerate(F):
        if i == len(F) - 1:
            cs = {o[0] // 4 for o in opts if len(o) == 1}
            if len(cs) != 1:
                return None
            out.append(4 * cs.pop() + 3)
        elif len(opts) == 1:
            out.extend(opts[0])
        else:
            return None
    return tuple(out)


def jidhr(raw):
    return RB.root_cells(raw) if raw else None


def qawalib():
    """قوالبُ المصادر القياسيّة بالطيّ من الأمثلة السالمة: (اسمُ الوزن، القالب)."""
    out = []
    for w, r, name in AMTHILA:
        c, rc = khanat(w), tuple(RB.T.car(x) for x in r)
        for p in RB.T.alignments(c, rc):
            assert RB.T.fold(rc, p) == c
            if any(s[0] == "F" and s[1] // 4 in rc for s in p):
                continue                    # خانةٌ ثابتةٌ من حرفٍ أصليّ في المثال: محاذاةٌ زائفة لا قالب
            out.append((name, p))
    return out


def ar_shahid(lemmas, Q):
    """(المعدَّل: إكمالٌ للبدائل، والأوّل: شكلٌ تامّ، والوزنُ إن شهد)."""
    adl = awl = False
    wazn = None
    for lafz, raw in lemmas:
        r = jidhr(raw)
        F = RB.alts(lafz)
        if r is None or F is None:
            continue
        full = khanat(lafz)
        for name, p in Q:
            if not RB.T.wf(r, p, len(r)):
                continue
            s = RB.T.fold(r, p)
            if RB.in_product(s, F):
                adl, wazn = True, wazn or name
                if full == s:
                    awl = True
    return (MANA if adl else LA), (MANA if awl else LA), wazn


# ---------- الأسرة MK ----------

def hawamil(word):
    try:
        return tuple(RB.T.car(ch) for ch in word)
    except KeyError:
        return None


def nass_almukhassas():
    import madakhil as K
    toks = []
    for nd in K.nodes():
        toks.extend(re.findall(r"[\u0621-\u064a]+", K.text_of(nd["body"])))
    return toks


def fihris_alsigha(toks):
    """المصدرُ المحتمل ← أفعالٌ قبله أوّلُها ي أو ت أو ن أو أ (بالحوامل)."""
    idx = defaultdict(list)
    for a, b in zip(toks, toks[1:]):
        if a[0] in MUDARI:
            ha, hb = hawamil(a), hawamil(b)
            if ha and hb:
                idx[hb].append(ha)
    return idx


def is_subseq(r, v):
    it = iter(v)
    return all(x in it for x in r)


def contains(s, v):
    n = len(s)
    return any(v[i:i + n] == s for i in range(len(v) - n + 1))


def mk_shahid(lemmas, idx):
    """(المعدَّل: الفعلُ فيه حروفُ الجذر، والأوّل: الفعلُ فيه الرسم والمصدرُ رسمٌ وألف)."""
    adl = awl = False
    for lafz, raw in lemmas:
        U = RB.units(lafz)
        r = jidhr(raw)
        if U is None or r is None:
            continue
        rasm = "".join(u[0] for u in U)
        s = hawamil(rasm)
        if s is None:
            continue
        nasb = hawamil(rasm + "ا")                       # الرسمُ وألفُ النصب بحوامل `car` نفسِها
        keys = [nasb] + ([s] if rasm.endswith("ة") else [])
        for k in keys:
            for v in idx.get(k, ()):
                if is_subseq(r, v):
                    adl = True
                if k == nasb and contains(s, v):
                    awl = True
    return (MANA if adl else LA), (MANA if awl else LA)


# ---------- البناء ----------

def mafahim_mahsuba(T):
    cs = set()
    for src in ("tayy", "lane"):
        for _, s in TS.rawabit(src).items():
            cs |= s
    return sorted(c for c in cs if c.endswith("-n") and c in T.S)


def mawruth(T, c):
    f = {x for x, _ in T.fia_qism(c)} - {LA}
    return tuple(sorted(f, key=lambda x: (x != DHAT)))


def build():
    T = TS.Shajara()
    lem = defaultdict(list)
    for syn, pos, lafz, kind, raw in RB.awn_lemmas():
        if kind == "lemma":
            lem[syn].append((lafz, raw))
    Q = qawalib()
    idx = fihris_alsigha(nass_almukhassas())
    rows = []
    for c in mafahim_mahsuba(T):
        lex = T.lexn[T.S[c]["lexf"]]
        vT = mawruth(T, c)
        wn = wn_shahid(lex)
        ar, ar0, wazn = ar_shahid(lem[c], Q)
        mk, mk0 = mk_shahid(lem[c], idx)
        w, w0 = (wn, ar, mk), (wn, ar0, mk0)
        if len(vT) == 1:
            nat, sar, nat0 = qaida(vT[0], w), qaida_sarima(vT[0], w), qaida(vT[0], w0)
            th = thabit(vT[0], w) if nat[0] == "maqlub" else None
        elif len(vT) == 2:
            pick = [v for v in vT if kam(w, v) >= 2 and kam(w, akhar(v)) == 0]
            nat = ("hasm", pick[0]) if pick else ("layf", None)
            sar, nat0, th = ("layf", None), ("layf", None), None
        else:
            nat = sar = nat0 = ("la_hukm", None)
            th = None
        rows.append({"mafhum": c, "kalimat": " ".join(T.S[c]["words"][:3]), "lexname": lex,
                     "v_T": "+".join(vT) or "-", "wn": wn, "ar": ar, "mk": mk, "ar_awl": ar0, "mk_awl": mk0,
                     "wazn": wazn, "natija": nat[0], "ila": nat[1], "sarima": sar[0], "natija_awl": nat0[0],
                     "thabit": th, "process": PROCESS in T.asl(c),
                     "lafz_awn": " ".join(l for l, _ in lem[c][:3])})
    return rows, Q


def fawqhandasi(N, K, n, k):
    """P(X ≥ k) لسحب n من N فيها K نجاحًا."""
    tot = math.comb(N, n)
    return sum(math.comb(K, i) * math.comb(N - K, n - i) for i in range(k, min(K, n) + 1)) / tot


def qiyas(rows):
    pop = [r for r in rows if r["v_T"] == DHAT]
    R = [r for r in pop if r["natija"] == "maqlub"]
    N, K, n, k = len(pop), sum(r["process"] for r in pop), len(R), sum(r["process"] for r in R)
    p = fawqhandasi(N, K, n, k) if n else 1.0
    maq = [r for r in rows if r["natija"] == "maqlub"]
    sahb_yusqit = Counter()
    for r in maq:
        v = r["v_T"]
        w = (r["wn"], r["ar"], r["mk"])
        for i, f in enumerate(("WN", "AR", "MK")):
            if qaida(v, sahb(i, w))[0] != "maqlub":
                sahb_yusqit[f] += 1
    return {
        "jumhur": len(rows),
        "v_T": dict(Counter(r["v_T"] for r in rows)),
        "shuhud": {f: dict(Counter(str(r[f]) for r in rows)) for f in ("wn", "ar", "mk", "ar_awl", "mk_awl")},
        "natija": dict(Counter((r["v_T"], r["natija"], r["ila"]) for r in rows).items()) and
        {f"{a}|{b}|{c}": n for (a, b, c), n in Counter((r["v_T"], r["natija"], r["ila"]) for r in rows).items()},
        "sarima": dict(Counter(r["sarima"] for r in rows)),
        "natija_bil_tarif_alawwal": dict(Counter(r["natija_awl"] for r in rows)),
        "P1": {"jumhur_dhat": N, "taht_process": K, "maqlub": n, "maqlub_taht_process": k,
               "nasib_fi_almaqlub": round(k / n, 4) if n else None, "nasib_fi_aljumhur": round(K / N, 4),
               "p": p, "RP1": bool(p < 0.01)},
        "P3": {"maqlub": len(maq), "thabit": sum(1 for r in maq if r["thabit"]),
               "hashsh": sum(1 for r in maq if not r["thabit"]), "yusqituhu_sahb": dict(sahb_yusqit)},
        "process": {"kull": sum(r["process"] for r in rows),
                    "natija": dict(Counter(r["natija"] for r in rows if r["process"]))},
    }


def ayyina(rows):
    maq = sorted((r for r in rows if r["natija"] == "maqlub"), key=lambda r: r["mafhum"])
    return maq if len(maq) <= 40 else random.Random(1720).sample(maq, 40)


def main():
    rows, Q = build()
    os.makedirs(f"{OUT}/fasl", exist_ok=True)
    cols = list(rows[0])
    with open(f"{OUT}/fasl/mafahim.tsv", "w", encoding="utf-8") as f:
        f.write("\t".join(cols) + "\n")
        for r in rows:
            f.write("\t".join("-" if r[k] is None else str(r[k]) for k in cols) + "\n")
    res = qiyas(rows)
    res["qawalib"] = [(n, str(p)) for n, p in Q]
    json.dump(res, open(f"{OUT}/fasl/qiyas_fasl.json", "w"), ensure_ascii=False, indent=1)
    S = ayyina(rows)
    with open(f"{OUT}/fasl/P2_ayyina.txt", "w", encoding="utf-8") as f:
        for i, r in enumerate(S, 1):
            f.write(f"[{i}] {r['mafhum']} {r['kalimat']} | {r['lexname']} | AWN {r['lafz_awn']} | "
                    f"WN={r['wn']} AR={r['ar']}({r['wazn']}) MK={r['mk']} | process={r['process']}\n")
    print(json.dumps({k: v for k, v in res.items() if k != "qawalib"}, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
