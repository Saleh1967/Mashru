"""أعدادُ نظريّة الدالّ وحده على طبقة المقطع (hawkama/نظرية_الدال_وحده.md): لكلّ مقطعٍ صحيحٍ بلا ألف (`SLGE.Valid`، `SLGE.Law.AlifOK`) فعلُه
على مواضع أصغر آلةٍ للجملة (دالّةٌ من المواضع إلى المواضع، بسلسلة خاناته `chainOf`)، وعددُ الأفعال المتمايزة؛ ثمّ أصغرُ آلةٍ على
أبجديّة أصناف المقاطع والحدّ. جدولُ المواضع من ثنائيّ Lean (`hankel`)، وسلسلةُ المقطع مرآةٌ لـ`SLGE.cellsOf`. عدُّ أداةٍ بلا وسم، خارج البوّابة.
التشغيل: python3 -I scripts/nazar_dal.py
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import hankel as H  # noqa: E402

RADIX = [(1, 1), (1, 1), (28, 1), (29, 1), (28, 29), (29, 29)]
ASMA = ["CV", "CVV", "CVC", "CVVC", "CVCC", "CVVCC"]


def madd(h):
    return 2 if h == 0 else 28 if h == 1 else 11


def skip(m, k):
    return k if k < m else k + 1


def chain(t, o, k1, k2):
    c0, h = o // 3, o % 3
    cs = [(c0, h)]
    if t in (1, 3, 5):
        cs.append((madd(h), 3))
    if t in (2, 4):
        cs.append((skip(madd(h), k1), 3))
    if t in (3, 5):
        cs.append((k1, 3))
    if t in (4, 5):
        cs.append((k2, 3))
    return [4 * c + s for c, s in cs]


def alif_ok(t, o, k1, k2):
    c0, h = o // 3, o % 3
    cl = {2: [skip(madd(h), k1)], 3: [k1], 4: [skip(madd(h), k1), k2], 5: [k1, k2]}.get(t, [])
    return c0 != 2 and all(c != 2 for c in cl)


def main():
    mab, K, S = H.jadwal("J")
    n, A = len(K), 117
    r = H.hukm_qanun("J", [k + [a] for k in K for a in range(A)])
    acc = [q for _, q in H.hukm_qanun("J", K)]
    T = np.array([[r[c * A + a][0] for a in range(A)] for c in range(n)], dtype=np.int16)
    af, adad = {}, [0] * 6
    for t in range(6):
        for o in range(87):
            for k1 in range(RADIX[t][0]):
                for k2 in range(RADIX[t][1]):
                    if not alif_ok(t, o, k1, k2):
                        continue
                    adad[t] += 1
                    v = np.arange(n, dtype=np.int16)
                    for a in chain(t, o, k1, k2):
                        v = T[v, a]
                    af.setdefault(v.tobytes(), []).append(t)
    print("maqati_sahiha_bila_alif", sum(adad), dict(zip(ASMA, adad)))
    print("afal_mutamayiza", len(af))
    per = {}
    for k, ts in af.items():
        per.setdefault(tuple(sorted(set(ts))), 0)
        per[tuple(sorted(set(ts)))] += 1
    print("afal_bi_naw", {"+".join(ASMA[t] for t in k): v for k, v in sorted(per.items())})
    # أصغرُ آلةٍ على أبجديّة الأفعال والحدّ: المواضعُ المبلوغة عند حدود المقاطع، مصغَّرةً
    acts = [np.frombuffer(k, dtype=np.int16) for k in af] + [T[:, 116]]
    seen, q = {0}, [0]
    while q:
        c = q.pop()
        for f in acts:
            d = int(f[c])
            if d not in seen:
                seen.add(d)
                q.append(d)
    st = sorted(seen)
    blk = {c: int(acc[c]) for c in st}
    while True:
        sig = {c: (blk[c],) + tuple(blk[int(f[c])] for f in acts) for c in st}
        ids = {}
        new = {c: ids.setdefault(sig[c], len(ids)) for c in st}
        if len(set(new.values())) == len(set(blk.values())):
            break
        blk = new
    print("mawadi_inda_hudud_almaqati", len(st), "asnaf_dunya", len(set(blk.values())))
    return 0

def hudud():
    """مواضعُ ما بعد حدّ الكلمة في آلة الجملة، وما يسمح به كلٌّ منها."""
    mab, K, S = H.jadwal("J")
    n, A = len(K), 117
    r = H.hukm_qanun("J", [k + [a] for k in K for a in range(A)])
    acc = [q for _, q in H.hukm_qanun("J", K)]
    T = [[r[c * A + a][0] for a in range(A)] for c in range(n)]
    dead = [c for c in range(n) if all(T[c][a] == c for a in range(A)) and not acc[c]][0]
    bad = sorted({T[c][116] for c in range(n)} - {dead})
    print("maqbula", sum(acc), "yaqbal_alhadd", sum(1 for c in range(n) if T[c][116] != dead),
          "ila_ibtida", sum(1 for c in range(n) if T[c][116] == 0), "mawadi_bad_alhadd", len(bad))
    print("khanat_masmuha", sorted({sum(1 for a in range(116) if T[p][a] != dead) for p in bad}))
    print("idgham", all([a // 4 for a in range(116) if T[p][a] != dead] == [K[p][-2] // 4] * 3 for p in bad if p != 0))


if __name__ == "__main__":
    main()
    hudud()
