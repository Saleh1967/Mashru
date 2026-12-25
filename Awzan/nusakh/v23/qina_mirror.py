"""مرآةُ بايثون لـ`lean/AwzanQina.lean` (v23): الحالاتُ والعلاماتُ والمرشَّحات، والفكُّ `aala`/`fakk`، والقناعُ `qina`/`fakk_qina`
بالترتيب نفسِه (التعادلُ للأسبق)؛ وواجهةُ التماس: softmax بقناعٍ −∞ على اللوجيتس، وخسارتُه، وتدرّجُه التحليليّ، وخطوةُ تدرّج.
المرآةُ لا تقرأ المودَع؛ تقرؤه `marfudat_v23.py` و`hadhf_v23.py` بأداة v21."""
from __future__ import annotations

import numpy as np

HALAT = ["raf", "nasb", "jarr", "jazm", "bina"]          # `kull` في Lean، و`HALAT` في v21
R, N_, J, Z_, B = range(5)
ALAMAT = ["damma", "fatha", "kasra", "sukun", "tanwin_damm", "tanwin_fath", "tanwin_kasr", "la"]
# `murashshah` في Lean و`MURASHSHAH` في v21 (أسطر ابن عقيل؛ انظر ملحق PREREG_v21.md)
MURASHSHAH = {
    "damma": (R, B), "fatha": (N_, J, B), "kasra": (J, N_, B), "sukun": (Z_, B),
    "tanwin_damm": (R, B), "tanwin_fath": (N_, B), "tanwin_kasr": (J, B), "la": (R, N_, J, Z_, B),
}


def lt_adad(a, b):
    return a < b


def akhtar(lt, w, x, y):
    """الأسبقُ إلّا أن يكون أدنى صراحةً."""
    return y if lt(w[x], w[y]) else x


def aala(lt, w, L):
    """أعلى القائمة بالوزن؛ الفارغةُ None (استقراءٌ على القائمة كما في Lean)."""
    if not L:
        return None
    x, t = L[0], list(L[1:])
    y = aala(lt, w, t)
    return x if y is None else akhtar(lt, w, x, y)


def lt_qa(lt):
    """ترتيبُ القاع: None دون كلّ ذي وزن ولا يعلو شيئًا."""
    def f(a, b):
        if a is None and b is not None:
            return True
        if a is not None and b is not None:
            return lt(a, b)
        return False
    return f


def qina(w, a):
    """القناعُ الصلب: وزنُ الحالة إن رخّصتها العلامة، وإلّا None (−∞)."""
    return [w[h] if h in MURASHSHAH[a] else None for h in range(5)]


def fakk(lt, w, a):
    """الفكُّ داخل المرشَّحات بترتيب الذكر."""
    return aala(lt, w, [h for h in range(5) if h in MURASHSHAH[a]])


def fakk_qina(lt, w, a):
    """الفكُّ بالقناع: أعلى الحالات الخمس بعد القاع."""
    return aala(lt_qa(lt), qina(w, a), list(range(5)))


def fakk_v21(g, a):
    """فكُّ v21 بعينه: `int(np.argmax(np.where(allow[:, i] > 0, g[t], -1)))`."""
    allow = np.array([1.0 if h in MURASHSHAH[a] else 0.0 for h in range(5)])
    return int(np.argmax(np.where(allow > 0, np.asarray(g, dtype=float), -1)))


# ---- واجهةُ التماس: softmax بقناعٍ −∞ على اللوجيتس ----
QA = -np.inf


def qina_logits(z, a, qa=QA):
    """اللوجيتس بعد القناع: z على المرخَّص، وqa على غيره."""
    z = np.asarray(z, dtype=float)
    return np.array([z[h] if h in MURASHSHAH[a] else qa for h in range(5)])


def softmax(zq):
    m = np.max(zq)
    e = np.exp(zq - m)
    return e / e.sum()


def ihtimal(z, a, qa=QA):
    return softmax(qina_logits(z, a, qa))


def khasara(z, a, gold, qa=QA):
    """خسارةُ الإنتروبيا المتقاطعة −log p[gold]."""
    return -np.log(ihtimal(z, a, qa)[gold])


def tadarruj(z, a, gold, qa=QA):
    """التدرّجُ التحليليّ للخسارة إلى اللوجيتس: p − onehot(gold)؛ وعلى القاع −∞ الاحتمالُ صفرٌ فالتدرّجُ صفر."""
    p = ihtimal(z, a, qa)
    g = p.copy()
    g[gold] -= 1.0
    return g


def farq_mahdud(z, a, gold, h, eps=1e-6, qa=QA):
    """الفرقُ المحدود المركزيّ للخسارة في الاتّجاه h."""
    z = np.asarray(z, dtype=float)
    e = np.zeros(5); e[h] = eps
    return (khasara(z + e, a, gold, qa) - khasara(z - e, a, gold, qa)) / (2 * eps)


def khutwa(z, a, gold, eta, qa=QA):
    """خطوةُ تدرّجٍ على اللوجيتس الخامّ، والقناعُ يُعاد وضعُه عند الفكّ (لا يُخزَّن في الأوزان)."""
    z2 = np.asarray(z, dtype=float) - eta * tadarruj(z, a, gold, qa)
    return z2, fakk_qina(lt_adad, list(z2), a)
