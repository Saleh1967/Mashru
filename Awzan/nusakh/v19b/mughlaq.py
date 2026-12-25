"""مرآةُ v19 في بايثون: الخانة، والعدّ لكلّ طول، والوصل، والجملة، وقياسُ صنف «شدّةٌ على أوّل حرف».

* **`khana`، `tahlil`**: ‎a = 4c + v‎ وعكسُها.
* **`sadaa`**: متّجهُ الأعداد، مرآةُ `AwzanMughlaq.sadaa`.
* **`wasl_ok`، `jumla`، `hukm_jumla`**: مرآةُ `waslOK` و`jumla` و`hukmJumla`.
* **`kalima_hayya`**: مولّدُ كلماتٍ حيّةٍ عشوائيّة من الانتقالات الحيّة، ليُمتحن استثناءُ cvvc لا الكلماتُ الميّتة وحدها.
* **`qiyas_shadda`**: لكلّ صورةٍ من الصنف، هل كلُّ قراءاتها تبدأ بخانةٍ ساكنة؟
"""
from __future__ import annotations

import json
import os
import random
import sys

CODE = os.environ.get("AWZAN20_CODE", "/home/claude/awzan20")
sys.path.insert(0, CODE)
import qanun_mirror as Q  # noqa: E402

OUT = "/home/claude/awzan20"
CF = Q.conflict


def khana(c, v):
    return 4 * c + v


def tahlil(a):
    return a // 4, a % 4


def sadaa(fin, n, cf=CF):
    v = [1 if fin(q) else 0 for q in range(97)]
    for _ in range(n):
        v = [sum(v[Q.raw_step_c(cf, q, a)] for a in range(116)) for q in range(97)]
    return v


def wasl_ok(q, w):
    if not (6 <= q < 35):
        return True
    return bool(w) and w[0] // 4 == q - 6


def jumla(ws):
    out = []
    for i, w in enumerate(ws):
        if i:
            out.append(Q.FASL)
        out.extend(w)
    return out


def hukm_jumla(fin, ws, cf=CF):
    if not ws:
        return fin(0)
    for w, w2 in zip(ws, ws[1:]):
        q = Q.run_c(cf, 0, w)
        if not (Q.final_wasl(q) and wasl_ok(q, w2)):
            return False
    return fin(Q.run_c(cf, 0, ws[-1]))


def kalima_hayya(rng, cf=CF, maxlen=7):
    """كلمةٌ من خاناتٍ تبقى حيّةً خطوةً خطوة؛ وقد تنتهي في أيّ حالةٍ حيّة."""
    w, q = [], 0
    for _ in range(rng.randint(1, maxlen)):
        live = [a for a in range(116) if Q.raw_step_c(cf, q, a) != Q.DEAD]
        if not live:
            break
        a = rng.choice(live)
        w.append(a)
        q = Q.raw_step_c(cf, q, a)
    return w


def qiyas_shadda():
    """صورُ «شدّةٌ على أوّل حرف» في المودَعات الثلاثة: هل كلُّ قراءةٍ تبدأ بخانةٍ ساكنة (بترتيب SLGE)؟"""
    sys.path.insert(0, "/home/claude/awzan19")
    import warnings
    warnings.simplefilter("ignore")
    import kull as KL
    import tashkhis_v18 as T
    res = {}
    for name, ws in (("mushaf", KL.mushaf_words()), ("QAC", KL.qac_words()), ("AWN", KL.awn_words())):
        kull, kulluha_sakina, amthila = 0, 0, []
        for w in ws:
            if KL.radd(w) is not None:
                continue
            F = KL.alts(w)
            if KL.RB.layf([[tuple(o) for o in A] for A in F]) > 0 or T.sinf(w) != "SHADDA_AWWAL":
                continue
            kull += 1
            awail = {Q.to_slge(o[0]) % 4 for o in F[0] if o}
            faragh = any(not o for o in F[0])
            if awail == {3} and not faragh:
                kulluha_sakina += 1
            elif len(amthila) < 10:
                amthila.append("".join(map(chr, w)))
        res[name] = {"kull": kull, "kulluha_sakina": kulluha_sakina, "khilaf": amthila}
        print(name, res[name])
    return res


if __name__ == "__main__":
    r = qiyas_shadda()
    with open(f"{OUT}/qiyas_shadda_v19.json", "w", encoding="utf-8") as f:
        json.dump(r, f, ensure_ascii=False, indent=1)


# مرآةُ قارئ `Awzan22.Text.scan` (أوزان 22، في `Awzan23.lean`): 29 حرفًا وأربعُ علامات، وما سواها باقٍ.
HURUF22 = list("ابتثجحخدذرزسشصضطظعغفقكلمنهويء")
ALAMAT22 = ["\u064e", "\u064f", "\u0650", "\u0652"]


def sinf22(s):
    """0 قانونيّة، 1 بحروفٍ عارية، 2 باقية — كـ`sinf` في `QiraaNass23.lean`."""
    toks, i = [], 0
    while i < len(s):
        x = s[i]
        if i + 1 < len(s) and x in HURUF22 and s[i + 1] in ALAMAT22:
            toks.append("cell"); i += 2
        else:
            toks.append("bare" if x in HURUF22 else "residual"); i += 1
    if "residual" in toks:
        return 2
    return 0 if all(t == "cell" for t in toks) else 1
