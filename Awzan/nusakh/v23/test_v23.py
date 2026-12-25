"""اختباراتُ v23: توقّعاتُها من التعريف (Lean) ومن v21 مباشرةً لا من مخرج الشيفرة، ولكلٍّ طفرةٌ يجب أن تُسقطه.
يُشغَّل: python3 -I -B test_v23.py"""
import importlib.util, os, re, shutil, sys, tempfile

import numpy as np

D = os.path.dirname(os.path.abspath(__file__))
V21 = os.path.join(os.path.dirname(D), "v21")
LEAN = os.path.join(os.path.dirname(os.path.dirname(D)), "AwzanQina.lean")   # نسخةُ المكتبة
SEED = 20261224


def load(mut=None):
    t = tempfile.mkdtemp(prefix="t23_")
    shutil.copy(os.path.join(D, "qina_mirror.py"), t)
    if mut:
        p = os.path.join(t, mut[0])
        src = open(p, encoding="utf-8").read()
        assert src.count(mut[1]) == 1, ("الطفرةُ لا تقع مرّةً واحدة", mut[1][:50])
        open(p, "w", encoding="utf-8").write(src.replace(mut[1], mut[2]))
    sys.modules.pop("qina_mirror", None)
    spec = importlib.util.spec_from_file_location("qina_mirror", os.path.join(t, "qina_mirror.py"))
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m


def v21_table():
    """جدولُ v21 نفسُه من `tadrib_v21.py` (يُستورد بلا تحميل المودَع)."""
    sys.modules.pop("tadrib_v21", None)
    spec = importlib.util.spec_from_file_location("tadrib_v21", os.path.join(V21, "tadrib_v21.py"))
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m.MURASHSHAH, m.HALAT


def lean_table():
    """جدولُ `murashshah` من نصّ Lean: `| .damma => [.raf, .bina]`، و`| .la => kull`."""
    src = open(LEAN, encoding="utf-8").read()
    kull = re.search(r"def kull : List Hala := \[(.*?)\]", src).group(1)
    kull = [x.strip().lstrip(".") for x in kull.split(",")]
    body = src.split("def murashshah : Alama → List Hala")[1].split("\n\n")[0]
    out = {}
    for m in re.finditer(r"\| \.(\w+) => (.*)", body):
        a, rhs = m.group(1), m.group(2).strip()
        hs = kull if rhs == "kull" else [x.strip().lstrip(".") for x in rhs.strip("[]").split(",")]
        out[a] = tuple(kull.index(h) for h in hs)
    return out, kull


LEAN_ALAMA = {"damma": "damma", "fatha": "fatha", "kasra": "kasra", "sukun": "sukun", "tanwinDamm": "tanwin_damm",
              "tanwinFath": "tanwin_fath", "tanwinKasr": "tanwin_kasr", "la": "la"}


def awzan(n=2000, salib=True):
    """أوزانٌ عشوائيّة: حقيقيّةٌ (بسالبٍ كاللوجيتس، أو في [0,1] كالاحتمالات)، وصحيحةٌ صغيرةٌ تُحدث التعادل."""
    rng = np.random.default_rng(SEED)
    hq = rng.standard_normal((n, 5)) if salib else rng.random((n, 5))
    return [list(v) for v in hq] + [list(v) for v in rng.integers(0, 3, (n, 5))]


def t_jadwal(m):
    """الجدولُ واحدٌ في Lean والمرآة وv21 (الحالاتُ بترتيبها، والمرشَّحاتُ بترتيبها)."""
    lt, kull = lean_table()
    v, halat = v21_table()
    if kull != m.HALAT or halat != m.HALAT:
        return False
    return all(lt[k] == m.MURASHSHAH[LEAN_ALAMA[k]] == v[LEAN_ALAMA[k]] for k in LEAN_ALAMA) and len(lt) == 8


def t_tatabuq(m):
    """مرآةُ `qina_eq_fakk`: الفكُّ بالقناع = الفكُّ داخل المرشَّحات على كلّ وزنٍ (سالبًا وموجبًا، ومع التعادل) وعلامة؛
    ويساويان فكَّ v21 على الاحتمالات (غير السالبة) وهي مجالُه."""
    for w in awzan():
        for a in m.ALAMAT:
            if m.fakk_qina(m.lt_adad, w, a) != m.fakk(m.lt_adad, w, a):
                return False
    for w in awzan(salib=False):
        for a in m.ALAMAT:
            if m.fakk_qina(m.lt_adad, w, a) != m.fakk_v21(w, a):
                return False
    return True


def t_hadd_v21(m):
    """حدُّ أداة v21 (معلَن): قاعُها −1 يفترض احتمالاتٍ، فعلى لوجيتس سالبةٍ يخرج عن المرشَّحات حيث لا يخرج القناعُ −∞."""
    kharaja = 0
    for w in awzan():
        for a in m.ALAMAT:
            if m.fakk_v21(w, a) not in m.MURASHSHAH[a]:
                kharaja += 1
            if m.fakk_qina(m.lt_adad, w, a) not in m.MURASHSHAH[a]:
                return False
    return kharaja > 0


def t_la_khuruj(m):
    """مرآةُ `qina_la_yakhruj` و`fakk_yahkum`: الفكُّ بالقناع داخل المرشَّحات ولا يكون None."""
    return all(m.fakk_qina(m.lt_adad, w, a) in m.MURASHSHAH[a] for w in awzan(500) for a in m.ALAMAT)


def t_marfud(m):
    """مرآةُ `marfud_la_yublagh` و`la_yahdhif`: ما ليس مرشَّحًا لا يبلغه وزن، وكلُّ مرشَّحٍ يبلغه وزنُه الدالّ."""
    ws = awzan(500)
    for a in m.ALAMAT:
        for g in range(5):
            if g not in m.MURASHSHAH[a]:
                if any(m.fakk_qina(m.lt_adad, w, a) == g for w in ws):
                    return False
            else:
                dalil = [1 if h == g else 0 for h in range(5)]
                if m.fakk(m.lt_adad, dalil, a) != g:
                    return False
    return True


def t_tadarruj_sifr(m):
    """واجهةُ التماس: بقناع −∞ احتمالُ غير المرخَّص 0 بالضبط وتدرّجُه 0 بالضبط وفرقُه المحدود 0 بالضبط، والتدرّجُ التحليليّ
    يطابق الفرقَ المحدود على المرخَّص؛ وبقناعٍ ناعم (−30) الاحتمالُ والتدرّجُ غيرُ صفريّين."""
    rng = np.random.default_rng(SEED)
    seen = 0
    for _ in range(300):
        z = rng.standard_normal(5) * 3
        a = m.ALAMAT[rng.integers(0, 7)]              # بلا `la`: لا قاعَ فيها
        C = m.MURASHSHAH[a]
        gold = C[rng.integers(0, len(C))]
        p, g = m.ihtimal(z, a), m.tadarruj(z, a, gold)
        for h in range(5):
            fd = m.farq_mahdud(z, a, gold, h)
            if h in C:
                if abs(g[h] - fd) > 1e-5:
                    return False
            else:
                if not (p[h] == 0.0 and g[h] == 0.0 and fd == 0.0):
                    return False
                if not (m.ihtimal(z, a, qa=-30.0)[h] > 0 and m.tadarruj(z, a, gold, qa=-30.0)[h] > 0):
                    return False
                seen += 1
    return seen > 300


def t_khutwa(m):
    """مرآةُ `tadrib_la_yakhriq`: خطوةُ تدرّجٍ بأيّ معدّلٍ لا تُخرج الفكَّ عن المرشَّحات، وهو الفكُّ داخلها على الأوزان الجديدة."""
    rng = np.random.default_rng(SEED)
    for _ in range(300):
        z = rng.standard_normal(5) * 3
        a = m.ALAMAT[rng.integers(0, 8)]
        C = m.MURASHSHAH[a]
        gold = C[rng.integers(0, len(C))]
        for eta in (0.1, 1.0, 10.0, 1000.0):
            z2, x = m.khutwa(z, a, gold, eta)
            if x not in C or x != m.fakk(m.lt_adad, list(z2), a):
                return False
    return True


TESTS = [
    ("t_jadwal", t_jadwal, ("qina_mirror.py", '"sukun": (Z_, B),', '"sukun": (Z_, B, N_),')),
    ("t_tatabuq", t_tatabuq, ("qina_mirror.py", "        if a is None and b is not None:\n            return True",
                              "        if a is None and b is not None:\n            return False")),
    ("t_hadd_v21", t_hadd_v21, ("qina_mirror.py", "np.where(allow > 0, np.asarray(g, dtype=float), -1)",
                                "np.where(allow > 0, np.asarray(g, dtype=float), -np.inf)")),
    ("t_la_khuruj", t_la_khuruj, ("qina_mirror.py", "    return [w[h] if h in MURASHSHAH[a] else None for h in range(5)]",
                                  "    return [w[h] for h in range(5)]")),
    ("t_marfud", t_marfud, ("qina_mirror.py", "    return y if lt(w[x], w[y]) else x", "    return x if lt(w[x], w[y]) else y")),
    ("t_tadarruj_sifr", t_tadarruj_sifr, ("qina_mirror.py", "QA = -np.inf", "QA = -30.0")),
    ("t_khutwa", t_khutwa, ("qina_mirror.py", "    return z2, fakk_qina(lt_adad, list(z2), a)",
                            "    return z2, aala(lt_adad, list(z2), list(range(5)))")),
]

if __name__ == "__main__":
    ok = 0
    for name, fn, mut in TESTS:
        a = fn(load())
        b = fn(load(mut))
        ok += a and not b
        print(f"{name}: الأصل {'ناجح' if a else 'فاشل'} | الطفرة {'مرفوضة' if not b else 'عاشت'}")
    print(f"{ok}/{len(TESTS)}")
