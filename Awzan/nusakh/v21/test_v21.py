"""اختباراتُ v21: كلُّ اختبارٍ توقّعُه من قراءة المودَع أو من جدول Lean، لا من مخرج الشيفرة المفحوصة، ومعه طفرةٌ يجب أن تُسقطه.
يُشغَّل: python3 -I test_v21.py"""
import importlib.util
import os
import shutil
import sys
import tempfile

D = os.path.dirname(os.path.abspath(__file__))


def load(name, mut=None):
    """يحمّل الوحدةَ من نسخةٍ في مجلّدٍ مؤقّت، مطفَّرةً إن أُعطيت (old, new)."""
    t = tempfile.mkdtemp(prefix="t21_")
    for f in ("qanun_mirror.py", "isnad.py", "qiyas_v21.py", "tadrib_v21.py"):
        shutil.copy(os.path.join(D, f), t)
    if mut:
        p = os.path.join(t, name + ".py")
        src = open(p, encoding="utf-8").read()
        assert src.count(mut[0]) == 1, ("الطفرةُ لا تقع مرّةً واحدة", name, mut[0][:40])
        open(p, "w", encoding="utf-8").write(src.replace(*mut))
    sys.path.insert(0, t)
    for m in ("qanun_mirror", "isnad", "qiyas_v21", "tadrib_v21"):
        sys.modules.pop(m, None)
    spec = importlib.util.spec_from_file_location(name, os.path.join(t, name + ".py"))
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    sys.path.remove(t)
    return mod


ROWS = {}


def rows(q):
    if "r" not in ROWS:
        ROWS["r"] = q.load()
    return ROWS["r"]


def t_jadwal(m):
    """مطابَق: المرآةُ تساوي جدولَ Lean في كلّ الأشجار (20,580) وكلّ أزواج «قبل» (1,372)."""
    o = m.mutabaqa()
    return o["hukm_mutabiq"] == o["lean"] == 20580 and o["qabl_mutabiq"] == o["qabl_lean"] == 1372


def t_bayn(q):
    """«بين» لا يسمّيه سطرٌ من أسطر الإبهام المودَعة (قُرئت في الجلسة) فهو معلومة، و«فوق» يسمّيه القطرُ والكتاب فهو مفهوم."""
    R = rows(q)
    _, _, _, bw = q.Z(R)
    bayn = sum(1 for r in R if r["Syntactic_Role"] == "ظرف مكان" and q.norm(r["Segmented_Word"]) == "بين")
    _, ex, rut, _ = q.Z(R)
    return "بين" not in bw and "فوق" in bw and dict(ex["ج"]).get("بين") == bayn > 0


def t_sahb(q):
    """سحبُ سطر الكتاب س4196–4202 يُنزل «مع» و«مكان» وحدهما، وسحبُ القطر س298–299 يُنزل «لدي» وحده (من نصّ الأسطر)."""
    R = rows(q)
    _, _, base, bw = q.Z(R)
    k1 = q.Z(R, sahb_satr={"الكتاب س4196–4202"})[2]["مفهوم"] == base["مفهوم"] - bw["مع"] - bw["مكان"]
    k2 = q.Z(R, sahb_satr={"القطر س298–299"})[2]["مفهوم"] == base["مفهوم"] - bw["لدي"]
    return k1 and k2 and bw["مع"] > 0 and bw["مكان"] > 0 and bw["لدي"] > 0


def t_marad(q):
    """«فِي قُلُوبِهِمْ مَرَضٌ» (2:10): خبرٌ جارٌّ ومجرورٌ مقدَّم — المسوِّغُ الأوّل عند ابن عقيل (س1574)."""
    tr = {}
    q.N_t1(rows(q), trace=tr)
    return tr.get((2, 10, 3)) == "(1)"


def t_alama(t):
    """علامةُ الآخر من الحروف وحدها: أمثلةٌ مقروءةٌ بالعين."""
    want = {"عَلِيمًا": "tanwin_fath", "هُدًى": "tanwin_fath", "فِي": "la", "قَالُوا": "la", "رَجُلٌ": "tanwin_damm",
            "يَكُنْ": "sukun", "الْعَالَمِينَ": "fatha", "بِسْمِ": "kasra", "نَعْبُدُ": "damma"}
    return all(t.alama(w) == v for w, v in want.items())


def t_murashshahat(t):
    """النموذجُ لا يخرج عن مرشَّحات القانون (نظيرُ `mem_rank`) — على المقسَم المحجوب بخمس دوراتٍ تكفي للخاصّة."""
    rw, lines = t.load()
    ayat, gold, _ = t.muhadhat(rw, lines)
    tr = [i for i in range(len(ayat)) if ayat[i][0][0] % 5 != 0]
    te = [i for i in range(len(ayat)) if ayat[i][0][0] % 5 == 0][:200]
    m = t.tadrib(ayat, tr, iters=5)
    return t.qiyas(ayat, gold, m, te)["khuruj_an_almurashshahat"] == 0


TESTS = [
    ("t_jadwal", "isnad", t_jadwal, ("    return ras(b)[QISM] == \"fil\" or ras(a)[MARIFA] or khass or (q and shibh(b))",
                                     "    return True")),
    ("t_bayn", "qiyas_v21", t_bayn, ('"الكتاب س5983": "حيث اين تحت خلف",', '"الكتاب س5983": "حيث اين تحت خلف بين",')),
    ("t_sahb", "qiyas_v21", t_sahb, ("[k for k in MUBHAM.get(w, []) if k not in sahb_satr]", "MUBHAM.get(w, [])")),
    ("t_marad", "qiyas_v21", t_marad, ("jarr(r1, [(s, v, w - 1), (s, v, w - 2)])", "jarr(r1, [(s, v, w - 1)])")),
    ("t_alama", "tadrib_v21", t_alama, ('if last[0] in "اى" and not last[1]', 'if False and not last[1]')),
    ("t_murashshahat", "tadrib_v21", t_murashshahat, ("    return [int(np.argmax(np.where(allow[:, i] > 0, g[t], -1))) for t, i in enumerate(ids)]",
                                                      "    return [int(np.argmax(g[t] + (allow[:, i] == 0) * 2)) for t, i in enumerate(ids)]")),
]

if __name__ == "__main__":
    ok = 0
    for name, mod, fn, mut in TESTS:
        ROWS.clear()
        a = fn(load(mod))
        ROWS.clear()
        b = fn(load(mod, mut))
        ok += a and not b
        print(f"{name}: الأصل {'ناجح' if a else 'فاشل'} | الطفرة {'مرفوضة' if not b else 'عاشت'}")
    print(f"{ok}/{len(TESTS)}")
