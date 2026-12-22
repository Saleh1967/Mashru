"""تشخيصُ ما لا قراءةَ مرخّصةً له (بعد القياس، وصفيّ؛ لا يغيّر قارئًا ولا قانونًا).

لكلّ لفظٍ قُرئ ولم تُرخَّص له قراءة في `kull.qiyas`:
* **صنفُه الكتابيّ** بأنماطٍ معلنةٍ هنا بعد رؤية الأمثلة (اقتراحي، معلن)، بترتيبٍ ثابت:
  * `SHADDA_AWWAL`: شدّةٌ على أوّل حرف، وهي في المصحف علامةُ الإدغام من الكلمة السابقة.
  * `TANWIN_ALA_ALIF`: تنوينُ فتحٍ على الألف الأخيرة («مَرَضاً»)، والقارئُ يقبله على ما قبلها («مَرَضًا»).
  * `WASL_BAADA_SABIQA`: ألفٌ بلا علامة أو ألفُ وصلٍ بعد سوابقَ من «و ف ب ك ل» وحدها («بِالْغَيْبِ»، «وَادْعُوا»).
  * `BAQI`: ما سوى ذلك.
* **وهل ترخّصه تعديلاتُ قناع التنافر في `ighlaq.AMEND`** (خمسةُ أزواج: دت، طت، ءه، شج، جش). وليست في القانون
  المبرهَن، وإدخالُها بقرار المالك.
"""
from __future__ import annotations

import json
import os
import sys
from collections import Counter, defaultdict

CODE = os.environ.get("AWZAN19_CODE", "/home/claude/awzan19")
sys.path.insert(0, CODE)
import kull as KL  # noqa: E402

RB = KL.RB
SABIQA = {0x648, 0x641, 0x628, 0x643, 0x644}
ALIFAT = {0x627, 0x671}
ASNAF = ("SHADDA_AWWAL", "TANWIN_ALA_ALIF", "WASL_BAADA_SABIQA", "BAQI")


def wahdat(t):
    return [(ord(ch), [ord(x) for x in ms]) for ch, ms in RB.units("".join(map(chr, t)))]


def sinf(t):
    U = wahdat(t)
    if 0x651 in U[0][1]:
        return "SHADDA_AWWAL"
    if U[-1][0] == 0x627 and 0x64B in U[-1][1]:
        return "TANWIN_ALA_ALIF"
    for i in range(1, len(U) - 1):
        if U[i][0] in ALIFAT and (not U[i][1] or U[i][0] == 0x671) and all(c in SABIQA for c, _ in U[:i]):
            return "WASL_BAADA_SABIQA"
    return "BAQI"


def bi_taadil(F):
    return RB.I.fiber_dp([[list(o) for o in A] for A in F], RB.I.conflict7) > 0


def tashkhis():
    res, ex = {}, {}
    for k, ws in KL.mawadi().items():
        c, e = Counter(), defaultdict(list)
        for w in ws:
            if KL.radd(w) is not None:
                continue
            F = KL.alts(w)
            if RB.layf([[tuple(o) for o in A] for A in F]) > 0:
                continue
            s, b = sinf(w), bi_taadil(F)
            c[s] += 1
            c[s + (":bi_taadil" if b else ":la")] += 1
            c["bi_taadil" if b else "la_bi_taadil"] += 1
            key = s + (":bi_taadil" if b else ":la")
            if len(e[key]) < 6:
                e[key].append("".join(map(chr, w)))
        res[k] = dict(sorted(c.items()))
        ex[k] = dict(e)
        print(k, res[k])
    return res, ex


if __name__ == "__main__":
    r, e = tashkhis()
    with open(f"{KL.OUT}/tashkhis_v18.json", "w", encoding="utf-8") as f:
        json.dump({"asnaf": r, "amthila": e}, f, ensure_ascii=False, indent=1)
