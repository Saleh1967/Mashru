#!/usr/bin/env python3
"""أوزانٌ مبنيّةٌ من القانون (مرآةُ Nizam/AwzanMabniya.lean).

يبني أوزانَ الطبقة العتبيّة W[a][q][q'] = [δ q a = q'] من مرآة δ في scripts/bina_hankel.py، ويشغّل الشبكةَ بضرب مصفوفاتٍ وعتبة،
ويقابلها بـ run القانون: على كلّ زوجٍ (حالة، خليّة)، وعلى كلماتٍ عشوائيّة. ورأسُ النقص: الخلايا التي تُبقي الآلةَ حيّةً، وأقصرُ إكمالٍ
إلى الوقف من الحالة المشتعلة (بحثٌ بالعرض على الأوزان نفسِها).
الاستعمال: awzan_mabniya.py [--khalaya 32,72]   (خلايا من qari --khalaya)
"""
import importlib.util, pathlib, random, sys
from collections import deque
import numpy as np

ROOT = pathlib.Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("bina_hankel", ROOT / "bina_hankel.py")
bh = importlib.util.module_from_spec(spec); spec.loader.exec_module(bh)

Q, A, MAYYIT = 97, 116, 96
F, T = bh.qanun()
WAQF = np.array(F["final_waqf"], dtype=np.uint8)

def awzan():
    W = np.zeros((A, Q, Q), dtype=np.uint8)
    for q in range(Q):
        for a in range(A):
            W[a, q, T[q][a]] = 1
    return W

def khatwa(W, a, h):
    return (h @ W[a] >= 1).astype(np.uint8)

def wahid(p):
    h = np.zeros(Q, dtype=np.uint8); h[p] = 1; return h

def tanabbu(W, h):
    return [a for a in range(A) if khatwa(W, a, h)[:MAYYIT].any()]

def masafa(W):
    """أقصرُ عددِ خلايا من كلّ حالةٍ إلى حالة وقف (BFS عكسيّ على الأوزان)."""
    d = [None] * Q; dq = deque()
    for q in range(Q):
        if WAQF[q]: d[q] = 0; dq.append(q)
    rev = [[] for _ in range(Q)]
    for a in range(A):
        src, dst = np.nonzero(W[a])
        for s, t in zip(src, dst): rev[t].append((s, a))
    while dq:
        t = dq.popleft()
        for s, a in rev[t]:
            if d[s] is None: d[s] = d[t] + 1; dq.append(s)
    return d

def main(argv):
    W = awzan()
    assert int(W.sum()) == Q * A, "لكلّ زوجٍ وزنٌ واحد"
    bad = sum(1 for q in range(Q) for a in range(A) if not np.array_equal(khatwa(W, a, wahid(q)), wahid(T[q][a])))
    print(f"الأزواج: {Q*A}، المخالف: {bad}")
    rng = random.Random(20270101); n = 50000; bad = 0
    for _ in range(n):
        w = [rng.randrange(A) for _ in range(rng.randint(1, 12))]
        h = wahid(0)
        for a in w: h = khatwa(W, a, h)
        if int((h * WAQF).any()) != int(WAQF[bh.run(T, 0, w)]): bad += 1
    print(f"الكلماتُ العشوائيّة: {n}، المخالف: {bad}")
    d = masafa(W)
    if "--khalaya" in argv:
        cells = [int(x) for x in argv[argv.index("--khalaya") + 1].split(",")]
        h = wahid(0)
        for a in cells: h = khatwa(W, a, h)
        q = int(np.argmax(h))
        nxt = tanabbu(W, h)
        print(f"الحالة بعد {cells}: {q}، موقوفٌ عليها: {bool(WAQF[q])}، أقصرُ إكمال: {d[q]} خليّة")
        print(f"المتنبَّأُ به للموضع التالي: {len(nxt)} خليّة، أوّلُها {nxt[:12]}")
        print("منها ما يُتمّ في خطوة:", [a for a in nxt if WAQF[T[q][a]]][:12])
    return 0

if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
