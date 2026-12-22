"""T في `PREREG_v21.md` (الملحق): نموذجٌ خفيّ الحالات يُدرَّب بـEM على نصّ المصحف المختوم الخامّ بلا وسم، مرشَّحاتُ كلّ كلمةٍ
من صورتها وحدها بأسطر ابن عقيل، ثمّ يُقاس على وسم MASAQ (لم يُرَ في التدريب). الحالاتُ: رفع، نصب، جرّ، جزم، بناء.
الفكُّ بأعلى احتمالٍ هامشيّ داخل المرشَّحات؛ فلا يخرج النموذجُ عنها (نظيرُ `mem_rank`: يرتّب ولا يحذف).
"""
from __future__ import annotations

import collections
import csv
import hashlib
import json
import os
import re
import sys

import numpy as np

MASAQ = "/home/claude/saleh1967/alghanem/corpora/MASAQ.csv"
MASAQ_SHA = "d43d2a813afbe0490254bb26623d6041ed352a273d333e731ddbcda3bd0b6f3a"
CORPUS = "/home/claude/saleh1967/alghanem/corpora/quran-simple-enhanced.txt"
CORPUS_SHA = "37633090743d403886b334d12dd911d1994e49767faa9f2be0f01fd48b466c5a"
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "tadrib_v21.json")

HALAT = ["raf", "nasb", "jarr", "jazm", "bina"]
R, N_, J, Z_, B = range(5)
FATHA, DAMMA, KASRA, SUKUN, SHADDA = "\u064e", "\u064f", "\u0650", "\u0652", "\u0651"
TF, TD, TK = "\u064b", "\u064c", "\u064d"
DIAC = set("\u064b\u064c\u064d\u064e\u064f\u0650\u0651\u0652\u0653\u0654\u0655\u0670")
ANNOT = re.compile("[\u06d6-\u06ed]")
# المرشَّحاتُ بأسطر ابن عقيل (انظر الملحق): العلامةُ ← الحالاتُ الممكنة
MURASHSHAH = {
    "damma": (R, B), "fatha": (N_, J, B), "kasra": (J, N_, B), "sukun": (Z_, B),
    "tanwin_damm": (R, B), "tanwin_fath": (N_, B), "tanwin_kasr": (J, B), "la": (R, N_, J, Z_, B),
}
TARTIB_AWWAL = [R, N_, J, Z_, B]   # ترتيبُ الذكر في س406–407 ثمّ البناء


def sha(p):
    return hashlib.sha256(open(p, "rb").read()).hexdigest()


def alama(w):
    """علامةُ آخر الصورة من حروفها وحدها: حركةُ الحرف الأخير، وألفُ تنوين النصب (ا/ى بعد تنوين فتح) تابعةٌ لما قبلها."""
    w = ANNOT.sub("", w)
    clusters, cur = [], None
    for ch in w:
        if ch in DIAC:
            if cur is not None:
                cur[1].add(ch)
        else:
            cur = [ch, set()]
            clusters.append(cur)
    if not clusters:
        return "la"
    last = clusters[-1]
    if last[0] in "اى" and not last[1] and len(clusters) > 1 and TF in clusters[-2][1]:
        return "tanwin_fath"
    d = last[1]
    for ch, n in ((TD, "tanwin_damm"), (TF, "tanwin_fath"), (TK, "tanwin_kasr"), (DAMMA, "damma"),
                  (FATHA, "fatha"), (KASRA, "kasra"), (SUKUN, "sukun")):
        if ch in d:
            return n
    return "la"


def rasm(w):
    return re.sub("[\u064b-\u0655\u0670\u0640\u06dc-\u06ed]", "", w).replace("ٱ", "ا")


def load():
    assert sha(MASAQ) == MASAQ_SHA and sha(CORPUS) == CORPUS_SHA
    rows = list(csv.DictReader(open(MASAQ, encoding="utf-8-sig")))
    for r in rows:
        r["k"] = (int(r["Sura_No"]), int(r["Verse_No"]), int(r["Column5"]))
    lines = [l for l in open(CORPUS, encoding="utf-8").read().split("\n") if l.strip()]
    return rows, lines


def dhahab(segs):
    """الوسمُ الذهبيّ من MASAQ: آخرُ قطعةٍ ذات حالة؛ «معرب» ← حالتُها، وما سواه ← بناء."""
    m = {"مرفوع": R, "منصوب": N_, "مجرور": J, "مجزوم": Z_}
    for s in reversed(segs):
        if not s["Case_Mood"]:
            continue
        if s["Invariable_Declinable"] == "معرب":
            return m.get(s["Case_Mood"])
        return B
    return None


def muhadhat(rows, lines):
    """محاذاةُ v20 نفسُها (`qiyas_v20.muhadhat`) مع إبقاء مواضع الرموز في الآية."""
    pairs = sorted({r["k"][:2] for r in rows})
    W = collections.defaultdict(dict)
    S = collections.defaultdict(list)
    for r in rows:
        W[r["k"][:2]].setdefault(r["k"][2], r["Word"])
        S[r["k"]].append(r)
    basm = lines[0].split(" ")
    ayat, gold, st = [], {}, collections.Counter()
    kmap = {}   # v22: رقمُ كلمة MASAQ لكلّ (آية، رمزٍ خامّ) — ليُقرأ الشاهدُ في MASAQ بعينه
    for i, p in enumerate(pairs):
        T_ = [t for t in lines[i].split(" ") if not re.fullmatch(r"<[^>]*>", t)]
        ws = W[p]
        n = max(ws)
        if p[0] not in (1, 9) and p[1] == 1 and T_[:4] == basm and len(T_) - 4 >= n:
            T_ = T_[4:]
        ayat.append((p, T_))
        if sorted(ws) != list(range(1, n + 1)):
            st["فجوة"] += 1
            continue
        j, m = 0, {}
        for k in range(1, n + 1):
            if j < len(T_) and rasm(T_[j]) == rasm(ws[k]):
                m[k] = j; j += 1
            elif j + 1 < len(T_) and rasm(T_[j] + T_[j + 1]) == rasm(ws[k]):
                m[k] = j + 1; j += 2
            else:
                break
        if len(m) == n and j == len(T_):
            st["آية محاذاة"] += 1
            for k, jj in m.items():
                g = dhahab(S[p + (k,)])
                if g is not None:
                    gold[(len(ayat) - 1, jj)] = g
                    kmap[(len(ayat) - 1, jj)] = k
        else:
            st["آيةٌ لم تُحاذَ"] += 1
    muhadhat.kmap = kmap
    return ayat, gold, dict(st)


def tadrib(ayat, train_idx, iters=30, lam=0.1, mask_on=True, seed=0):
    forms = sorted({ANNOT.sub("", t) for _, T_ in ayat for t in T_})
    fid = {f: i for i, f in enumerate(forms)}
    F = len(forms)
    allow = np.zeros((5, F))
    for f, i in fid.items():
        for s in (MURASHSHAH[alama(f)] if mask_on else range(5)):
            allow[s, i] = 1.0
    seqs = [[fid[ANNOT.sub("", t)] for t in ayat[i][1]] for i in train_idx if ayat[i][1]]
    A = np.full((5, 5), 0.2)
    pi = np.full(5, 0.2)
    Bm = allow / allow.sum(1, keepdims=True)
    L = max(len(s) for s in seqs)
    Nq = len(seqs)
    idx = np.zeros((Nq, L), dtype=np.int64)
    valid = np.zeros((Nq, L), dtype=bool)
    for n, s in enumerate(seqs):
        idx[n, :len(s)] = s
        valid[n, :len(s)] = True
    for _ in range(iters):
        E = (Bm * allow)[:, idx].transpose(1, 2, 0)          # (N, L, 5)
        E[~valid] = 1.0
        alpha = np.zeros((Nq, L, 5)); c = np.ones((Nq, L))
        a = pi * E[:, 0]; c[:, 0] = a.sum(1); alpha[:, 0] = a / c[:, 0:1]
        for t in range(1, L):
            a = (alpha[:, t - 1] @ A) * E[:, t]
            v = valid[:, t]
            a[~v] = alpha[~v, t - 1]
            c[:, t] = np.where(v, a.sum(1), 1.0)
            alpha[:, t] = a / c[:, t:t + 1]
        beta = np.ones((Nq, L, 5))
        for t in range(L - 2, -1, -1):
            v = valid[:, t + 1]
            b = ((E[:, t + 1] * beta[:, t + 1]) @ A.T) / c[:, t + 1:t + 2]
            beta[:, t] = np.where(v[:, None], b, 1.0)
        g = alpha * beta
        g /= g.sum(2, keepdims=True)
        cnt = np.zeros((5, F))
        for s in range(5):
            np.add.at(cnt[s], idx[valid], g[..., s][valid])
        xi = np.zeros((5, 5))
        for t in range(L - 1):
            v = valid[:, t + 1]
            if not v.any():
                continue
            x = alpha[v, t][:, :, None] * A[None] * (E[v, t + 1] * beta[v, t + 1])[:, None, :] / c[v, t + 1][:, None, None]
            xi += x.sum(0)
        A = xi / xi.sum(1, keepdims=True)
        pi = g[:, 0].sum(0) / g[:, 0].sum()
        Bm = (cnt + lam * allow)
        Bm = Bm / Bm.sum(1, keepdims=True)
    return {"A": A, "pi": pi, "B": Bm, "allow": allow, "fid": fid}


def fakk(model, T_):
    """أعلى احتمالٍ هامشيّ لكلّ رمزٍ داخل مرشَّحاته."""
    A, pi, Bm, allow, fid = model["A"], model["pi"], model["B"], model["allow"], model["fid"]
    ids = [fid[ANNOT.sub("", t)] for t in T_]
    E = np.array([(Bm * allow)[:, i] for i in ids])
    n = len(ids)
    al = np.zeros((n, 5)); be = np.ones((n, 5))
    a = pi * E[0]; al[0] = a / a.sum()
    cs = [a.sum()]
    for t in range(1, n):
        a = (al[t - 1] @ A) * E[t]; cs.append(a.sum()); al[t] = a / a.sum()
    for t in range(n - 2, -1, -1):
        b = (E[t + 1] * be[t + 1]) @ A.T; be[t] = b / cs[t + 1]
    g = al * be
    return [int(np.argmax(np.where(allow[:, i] > 0, g[t], -1))) for t, i in enumerate(ids)]


def qiyas(ayat, gold, model, eval_idx):
    ok = okf = 0
    uni = 0.0
    n = kharij = amb = okamb = khuruj = 0
    conf = collections.Counter()
    ev = set(eval_idx)
    for i in eval_idx:
        T_ = ayat[i][1]
        if not T_:
            continue
        pred = fakk(model, T_)
        for j, t in enumerate(T_):
            gk = gold.get((i, j))
            if gk is None:
                continue
            C = MURASHSHAH[alama(t)]
            n += 1
            if gk not in C:
                kharij += 1
            if pred[j] not in C:
                khuruj += 1
            ok += pred[j] == gk
            first = next(s for s in TARTIB_AWWAL if s in C)
            okf += first == gk
            uni += (gk in C) / len(C)
            if len(C) > 1:
                amb += 1
                okamb += pred[j] == gk
            if pred[j] != gk:
                conf[(HALAT[gk], HALAT[pred[j]])] += 1
    return {"kalimat": n, "namudhaj": round(ok / n, 4), "awwal": round(okf / n, 4), "tawhid": round(uni / n, 4),
            "kharij_alqanun": kharij, "khuruj_an_almurashshahat": khuruj,
            "multabis": amb, "namudhaj_fil_multabis": round(okamb / max(amb, 1), 4),
            "akhta": [(a + "→" + b, c) for (a, b), c in conf.most_common(6)]}


def main(mask_on=True):
    rows, lines = load()
    ayat, gold, st = muhadhat(rows, lines)
    allx = list(range(len(ayat)))
    tr = [i for i in allx if ayat[i][0][0] % 5 != 0]
    te = [i for i in allx if ayat[i][0][0] % 5 == 0]
    o = {"muhadhat": st, "dhahab": len(gold)}
    m_all = tadrib(ayat, allx, mask_on=mask_on)
    o["E_all"] = qiyas(ayat, gold, m_all, allx)
    m_tr = tadrib(ayat, tr, mask_on=mask_on)
    o["E_held"] = qiyas(ayat, gold, m_tr, te)
    o["E_held"]["ayat_tadrib"], o["E_held"]["ayat_qiyas"] = len(tr), len(te)
    o["A_all"] = np.round(m_all["A"], 3).tolist()
    if mask_on:
        json.dump(o, open(OUT, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print(json.dumps(o, ensure_ascii=False, indent=1))
    return o


if __name__ == "__main__":
    main(mask_on="--bila-qanun" not in sys.argv)
