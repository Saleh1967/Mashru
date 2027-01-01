# -*- coding: utf-8 -*-
"""المشترك: القارئُ المدرَّب، والفكُّ، والطبقةُ المحسوبة، وشرطُ اتّحاد الموضوع. النشرُ على numpy وحده؛ لا يحتاج sklearn."""
import json, numpy as np
from itertools import product
P, N, U, X_ = 0, 1, 2, 3          # أثبت، نفى، لم يبتّ، لم تُقرأ
NAMES = ["أثبت", "نفى", "لم يبتّ", "لم تُقرأ"]
TAGS = ["O", "B+", "I+", "B-", "I-"]      # + شرط، − مانع
rd = lambda n: [json.loads(l) for l in open(f"maddah/{n}.jsonl", encoding="utf8")]

class Qari:
    """خليّةٌ مسمّاةٌ لكلّ صنف: softmax(W·z + b) و z = (x − μ)/σ"""
    def __init__(s, W, b, mu, sd): s.W, s.b, s.mu, s.sd = W, b, mu, sd
    def logits(s, X): return ((X - s.mu) / s.sd) @ s.W.T + s.b
    def proba(s, X): z = s.logits(X); z = z - z.max(1, keepdims=True); e = np.exp(z); return e / e.sum(1, keepdims=True)
    def n(s): return s.W.size + s.b.size
    def nasib(s, last, toks):
        """نصيبُ كلّ رمزٍ من الشاهد ونصيبُ موضع «الحكم:» في كلّ خليّة؛ مجموعُها مع b هو المنطقُ بعينه"""
        d = len(last); Wl, Wt = s.W[:, :d], s.W[:, d:]
        return ((last - s.mu[:d]) / s.sd[:d]) @ Wl.T, ((toks - s.mu[d:]) / s.sd[d:]) @ Wt.T / len(toks)

def judge(signs, cells):
    """مرآةُ Nizam.ShabakaShaffafa.hukm بخلايا العتبة نفسِها"""
    n = len(signs); sup = {1: P, -1: N}; ref = {1: N, -1: P}
    th = [int(sum(v == sup[g] for v in r) >= 1) for g, r in zip(signs, cells)]; mq = [int(sum(v == ref[g] for v in r) >= 1) for g, r in zip(signs, cells)]
    naq = [1 - a - b >= 1 for a, b in zip(th, mq)]; mam = [b - a >= 1 for a, b in zip(th, mq)]; mut = [a + b >= 2 for a, b in zip(th, mq)]
    c, r, m = sum(mut), sum(mam), sum(naq)
    out = [c >= 1, r - n * c >= 1, m - n * c - n * r >= 1, 1 - c - r - m >= 1]; assert sum(out) == 1
    ix = lambda f: [i for i in range(n) if f[i]]
    return ["conflict", "blocked", "missing", "eligible"][out.index(True)], ix(naq), ix(mam), ix(mut)

def hirasa(signs, sets):
    """مرآةُ Nizam.HirasaMajmuat.hirasa. الحراسةُ بالمجموعات: يُنطق بالحكم إن ثبت هو والناقصُ بأسمائه مهما كانت القيمةُ داخل مجموعة كلّ خليّة، وإلّا «لم يُقرأ»"""
    per = []
    for g, row in zip(signs, sets):
        S = {(0, 0)}; sup, ref = (P, N) if g > 0 else (N, P)
        for s in row: S = {(t | (v == sup), m | (v == ref)) for t, m in S for v in s}
        per.append(sorted(S))
    out = set()
    for combo in product(*per):
        conf = any(t and m for t, m in combo); rej = any(m and not t for t, m in combo); mis = tuple(i for i, (t, m) in enumerate(combo) if not t and not m); out.add(("conflict", ()) if conf else ("blocked", ()) if rej else ("missing", mis) if mis else ("eligible", ()))
        if len(out) > 1: return None, ()
    return out.pop()

def ittihad(s, e): return s is None or s in e        # شرطُ اتّحاد الموضوع: لفظُه وارد في الشاهد

def viterbi(L):
    """أعلى تتابعٍ مسموح: لا I بعد غير جنسها"""
    ok = np.full((5, 5), -1e9); ok[:, 0] = 0; ok[:, 1] = 0; ok[:, 3] = 0
    for i in (1, 2): ok[i, 2] = 0
    for i in (3, 4): ok[i, 4] = 0
    T = len(L); s = L[0].copy(); s[[2, 4]] = -1e9; bp = []
    for t in range(1, T): m = s[:, None] + ok; bp.append(m.argmax(0)); s = m.max(0) + L[t]
    y = [int(s.argmax())]
    for b in reversed(bp): y.append(int(b[y[-1]]))
    return y[::-1]
def words(t): return t.split(" ")
def gold_tags(t, spans):
    out = []; p = 0
    for w in words(t):
        a, z = p, p + len(w); p = z + 1; g = 0
        for x, y, sg in spans:
            if a < y and z > x: g = (1 if sg > 0 else 3) if a <= x < z else (2 if sg > 0 else 4)
        out.append(g)
    return out
def names_of(t, tags):
    W = words(t); R = []
    for i, g in enumerate(tags):
        if g in (1, 3): w = W[i]; w = w[1:] if w.startswith("و") and i and tags[i - 1] else w; R.append([[w], 1 if g == 1 else -1])
        elif g in (2, 4) and R: R[-1][0].append(W[i])
    return [(" ".join(w).strip("،. "), s) for w, s in R]

class Qiraa2:
    """قارئُ الجولة الثانية، خليّتان مسمّاتان بدل واحدة. «في المطلوب نفسِه؟» (اتّحادُ المحمول) تسأل عن الصلة، وخلايا القطبيّة تسأل عمّا قاله الشاهد.
    القراءةُ حاصلُهما بالحساب: أثبت = صلة × أثبت، ونفى = صلة × نفى، ولم يبتّ = ما بقي."""
    def __init__(s, sila, qutb): s.sila, s.qutb = sila, qutb
    @staticmethod
    def load(Z): f = lambda k: Qari(Z[k + "W"].astype(np.float64), Z[k + "b"], Z[k + "mu"], Z[k + "sd"]); return Qiraa2(f("m"), f("q"))
    def parts(s, X): return s.sila.proba(X)[:, 1], s.qutb.proba(X)
    def proba(s, X): m, p = s.parts(X); return np.stack([m * p[:, 0], m * p[:, 1], 1 - m + m * p[:, 2]], 1)

def fakk(L, W):
    """فكُّ الجولة الثانية: أعلى تتابعٍ مسموح، وزِيد قيدٌ محسوبٌ من النحو: لا يبدأ مطلوبٌ ملاصقًا لآخرَ بلا عاطف (و)"""
    base = np.full((5, 5), -1e9); base[:, 0] = 0; base[0, 1] = base[0, 3] = 0
    for i in (1, 2): base[i, 2] = 0
    for i in (3, 4): base[i, 4] = 0
    s = L[0].copy(); s[[2, 4]] = -1e9; bp = []
    for t in range(1, len(L)):
        ok = base.copy()
        if W[t].startswith("و"): ok[1:, 1] = ok[1:, 3] = 0
        x = s[:, None] + ok; bp.append(x.argmax(0)); s = x.max(0) + L[t]
    y = [int(s.argmax())]
    for b in reversed(bp): y.append(int(b[y[-1]]))
    return y[::-1]
def asma(t, tags, harf):
    """أسماءُ المطلوبات؛ وخليّةُ «حرفٌ متّصل» تقول أيُنزع أوّلُ حرفٍ من أوّل كلمة (مرهونٌ بـ…، ويبطل ذلك بـ…)"""
    W = words(t); R = []
    for i, g in enumerate(tags):
        if g in (1, 3): w = W[i]; w = w[1:] if (w.startswith("و") and i and tags[i - 1]) or harf[i] else w; R.append([[w], 1 if g == 1 else -1])
        elif g in (2, 4) and R: R[-1][0].append(W[i])
    return [(" ".join(w).strip("،. "), s) for w, s in R]
class Hudud:
    """قارئُ الحدود: خمسُ خلايا للوسم وخليّةٌ لحرف الجرّ المتّصل"""
    def __init__(s, wasm, harf): s.wasm, s.harf = wasm, harf
    @staticmethod
    def load(Z): f = lambda k: Qari(Z[k + "W"].astype(np.float64), Z[k + "b"], Z[k + "mu"], Z[k + "sd"]); return Hudud(f("h"), f("j"))
    def read(s, texts, X, lens):
        L = np.log(s.wasm.proba(X) + 1e-12); J = s.harf.proba(X)[:, 1] >= .5; o = 0; R = []
        for t, m in zip(texts, lens): l, j = L[o:o + m], J[o:o + m]; o += m; W = words(t); y = fakk(l, W); R.append(asma(t, y, [bool(q) and w[0] in "بل" for q, w in zip(j, W)]))
        return R
