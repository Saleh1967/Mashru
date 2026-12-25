"""تجربةُ مصفوفة هانكل على شبكةٍ عصبيّةٍ صغيرة (GRU). التسجيلُ المسبق: `hawkama/مصفوفة_هانكل.md` §٥، والنصُّ هناك حاكمٌ على هذا السكربت.

ثلاثةُ نماذج على لغة الكلمة موقوفًا عليها (W): (أ) مدرَّبٌ على حكم القانون؛ (ب) غيرُ مدرَّب (ضابطٌ سالب)؛ (ج) مدرَّبٌ على القانون بلا قيد
تجاور المخارج. ثمّ `scripts/hankel.py` (`qarin`) على كلٍّ، والقانونُ من ثنائيّ Lean. يحتاج torch (ليس في البوّابة ولا CI).

التشغيل: python3 scripts/tajriba_hankel.py <ملفّ المخرج json>
"""
import hashlib
import json
import os
import random
import sys

import torch

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "scripts"))
import bina_hankel as B  # noqa: E402
import hankel as H  # noqa: E402

BADHRA = 20261223
TUL = 10          # أقصى طول لسلسلة التدريب
KHATAWAT = 3000   # خطواتُ التدريب
DUFA = 256        # حجمُ الدفعة
HASHW = 116       # رمزُ الحشو


def jadwal(tajawur):
    sizes = B.makharij() if tajawur else [1] * 29
    return [[B.delta(q, a, sizes) if a < 116 else 96 for a in range(117)] for q in range(97)]


def qabul(q):
    return 1 <= q <= 36 or 67 <= q < 96


def silsila(T, rng):
    """سلسلةٌ بطولٍ عشوائيّ: مشيٌ في الآلة على انتقالٍ حيّ، وباحتمال 0.15 في كلّ خطوةٍ رمزٌ عشوائيّ."""
    n = rng.randint(1, TUL)
    q, u = 0, []
    for _ in range(n):
        hayy = [a for a in range(116) if T[q][a] != 96]
        a = rng.randrange(116) if (not hayy or rng.random() < 0.15) else rng.choice(hayy)
        u.append(a)
        q = T[q][a]
    return u


def wusum(T, u):
    q, out = 0, []
    for a in u:
        q = T[q][a]
        out.append(1.0 if qabul(q) else 0.0)
    return out


class Shabaka(torch.nn.Module):
    def __init__(self):
        super().__init__()
        self.tadmin = torch.nn.Embedding(117, 32, padding_idx=HASHW)
        self.gru = torch.nn.GRU(32, 96, batch_first=True)
        self.makhraj = torch.nn.Linear(96, 1)

    def forward(self, x):
        h, _ = self.gru(self.tadmin(x))
        return self.makhraj(h).squeeze(-1)


def darrib(T, khatawat):
    torch.manual_seed(BADHRA)
    rng = random.Random(BADHRA)
    m = Shabaka()
    if khatawat == 0:
        return m
    opt = torch.optim.Adam(m.parameters(), lr=3e-3)
    for _ in range(khatawat):
        us = [silsila(T, rng) for _ in range(DUFA)]
        L = max(len(u) for u in us)
        x = torch.full((DUFA, L), HASHW, dtype=torch.long)
        y = torch.zeros((DUFA, L))
        w = torch.zeros((DUFA, L))
        for i, u in enumerate(us):
            x[i, :len(u)] = torch.tensor(u)
            y[i, :len(u)] = torch.tensor(wusum(T, u))
            w[i, :len(u)] = 1.0
        loss = (torch.nn.functional.binary_cross_entropy_with_logits(m(x), y, reduction="none") * w).sum() / w.sum()
        opt.zero_grad()
        loss.backward()
        opt.step()
    return m


def sunduq(m):
    """صندوقٌ بالجملة: الكلمةُ الفارغة مرفوضة (الابتداءُ ليس قبولًا في القانون ولا تراه الشبكة)."""
    def f(kalimat):
        out = [False] * len(kalimat)
        idx = [i for i, u in enumerate(kalimat) if u]
        with torch.no_grad():
            for s in range(0, len(idx), 4096):
                qita = idx[s:s + 4096]
                L = max(len(kalimat[i]) for i in qita)
                x = torch.full((len(qita), L), HASHW, dtype=torch.long)
                for r, i in enumerate(qita):
                    x[r, :len(kalimat[i])] = torch.tensor(kalimat[i])
                z = m(x)
                for r, i in enumerate(qita):
                    out[i] = bool(z[r, len(kalimat[i]) - 1] > 0)
        return out
    return f


def tahaqquq_shawahid(r, f):
    """كلُّ شاهدٍ خلافٌ حقًّا: حكمُ الصندوق عليه غيرُ حكم ثنائيّ Lean. (عدد الشواهد، عدد الصادق منها، عدد ما بلا شاهد)."""
    ws = [s["shahid"] for s in r["shawahid_fasl"] + r["shawahid_damj"]]
    bila = sum(1 for w in ws if w is None)
    ws = [w for w in ws if w is not None]
    if not ws:
        return 0, 0, bila
    q = [x for _, x in H.hukm_qanun("W", ws)]
    fs = f(ws)
    return len(ws), sum(1 for a, b in zip(fs, q) if a != b), bila


def main():
    out = sys.argv[1]
    Tq, Tb = jadwal(True), jadwal(False)
    natija = {"badhra": BADHRA, "khatawat": KHATAWAT, "torch": torch.__version__,
              "sha_sikribt": hashlib.sha256(open(__file__, "rb").read()).hexdigest(),
              "sha_hankel": hashlib.sha256(open(H.__file__, "rb").read()).hexdigest()}
    for ism, T, kh in (("a_qanun", Tq, KHATAWAT), ("b_bila_tadrib", Tq, 0), ("c_bila_tajawur", Tb, KHATAWAT)):
        m = darrib(T, kh)
        f = sunduq(m)
        r = H.qarin(f, "W", hadd_shawahid=10 ** 9, jumlatan=True)
        n, sadiq, bila = tahaqquq_shawahid(r, f)
        # خلافُ النموذج مع القانون: كم منه موافقٌ لمعلِّمه (القانون بلا تجاور)؟
        mablugh, K, S = H.jadwal("W")
        khanat = [u + v for u in H.bawadi(K, 116) for v in S]
        fq = [x for _, x in H.hukm_qanun("W", khanat)]
        ff = f(khanat)
        muallim = H.sunduq_miraa("W", tajawur=False)
        maa_muallim = sum(1 for w, a, b in zip(khanat, ff, fq) if a != b and a == muallim(w))
        natija[ism] = {k: r[k] for k in ("bawadi", "lawahiq", "khanat", "sufuf_qanun", "sufuf_namudhaj", "khilaf",
                                         "fasl_zaid", "damj_naqis", "hukm", "awwal_khilaf")}
        natija[ism].update({"shawahid": n, "shawahid_sadiqa": sadiq, "bila_shahid": bila,
                            "khilaf_yuwafiq_bila_tajawur": maa_muallim})
        print(ism, natija[ism], flush=True)
    json.dump(natija, open(out, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    return 0


if __name__ == "__main__":
    sys.exit(main())
