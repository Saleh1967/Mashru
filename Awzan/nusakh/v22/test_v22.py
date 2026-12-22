"""اختباراتُ v22: توقّعاتُها من التعريف أو من MASAQ مباشرةً لا من مخرج الشيفرة، ولكلٍّ طفرةٌ يجب أن تُسقطه.
يُشغَّل: python3 -I -B test_v22.py"""
import importlib.util, json, os, shutil, sys, tempfile

D = os.path.dirname(os.path.abspath(__file__))
CACHE = "/tmp/v22_shahadat.json"


def load(mut=None):
    t = tempfile.mkdtemp(prefix="t22_")
    for f in ("qanun_mirror.py", "tadrib_v21.py", "namudhaj_v22.py"):
        shutil.copy(os.path.join(D, f), t)
    if mut:
        p = os.path.join(t, mut[0])
        src = open(p, encoding="utf-8").read()
        assert src.count(mut[1]) == 1, ("الطفرةُ لا تقع مرّةً واحدة", mut[1][:50])
        open(p, "w", encoding="utf-8").write(src.replace(mut[1], mut[2]))
    for m in ("qanun_mirror", "tadrib_v21", "namudhaj_v22"):
        sys.modules.pop(m, None)
    sys.path.insert(0, t)
    spec = importlib.util.spec_from_file_location("namudhaj_v22", os.path.join(t, "namudhaj_v22.py"))
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    sys.path.remove(t)
    return m


DATA = {}


def data(m):
    """البوّابةُ ليست موضعَ الفحص: تُحسب مرّةً وتُخبَّأ."""
    if "d" not in DATA:
        if os.path.exists(CACHE):
            Cc = {k: tuple(v) for k, v in json.load(open(CACHE, encoding="utf-8")).items()}
            rows, lines = m.T.load()
            ayat, gold, st = m.T.muhadhat(rows, lines)
        else:
            rows, ayat, gold, st, Cc = m.kalimat_al_mushaf()
            json.dump(Cc, open(CACHE, "w", encoding="utf-8"), ensure_ascii=False)
        DATA["d"] = (rows, ayat, gold, Cc)
        DATA["kmap"] = m.T.muhadhat.kmap
    m.T.muhadhat.kmap = DATA["kmap"]   # كلُّ وحدةٍ محمَّلة تأخذ خريطةَ المحاذاة نفسها
    return DATA["d"]


def t_majmu(m):
    """من التعريف: على كلّ سياقٍ مقيس، مجموعُ الاحتمال على المرشَّح 1 وخارجَه 0 (نظيرُ `majmu` و`la_khuruj`)."""
    rows, ayat, gold, Cc = data(m)
    _, cont, pos_tr = m.L(rows, ayat, Cc)
    seen = 0
    for _, evs in pos_tr[:400]:
        for (kh, a, q) in evs:
            if kh[0] != m.K:
                continue
            for mod in ("add2_qanun", "wb3_qanun"):
                s_in = sum(m.ihtimal(cont, kh[1], q, b, mod) for b in m.A(q))
                s_out = sum(m.ihtimal(cont, kh[1], q, b, mod) for b in range(117) if b not in m.A(q))
                if abs(s_in - 1) > 1e-9 or s_out != 0:
                    return False
            seen += 1
    return seen > 1000


def t_sahb(m):
    """السحبُ الدقيق: طرحُ سورة البقرة يساوي إعادةَ العدّ بدونها، في L وC."""
    rows, ayat, gold, Cc = data(m)
    _, cont, pos_tr = m.L(rows, ayat, Cc)
    s = m.S(pos_tr, cont, ayat, gold)
    return s["L_mutasawi"] and s["C_mutasawi"]


def t_shahid(m):
    """كلُّ شاهدٍ يذكره القرارُ موضعٌ وسمُه في MASAQ هو الحكمُ نفسُه (يُقرأ من الصفوف مباشرةً)."""
    rows, ayat, gold, Cc = data(m)
    o, _ = m.C(ayat, gold)
    mx = o["mithal"]
    seg = {}
    for r in rows:
        seg.setdefault(r["k"], []).append(r)
    want = m.T.HALAT.index(mx["hukm"])
    return len(mx["shuhud_awwal"]) == 3 and all(m.T.dhahab(seg[tuple(p)]) == want for p in mx["shuhud_awwal"])


def t_bitat(m):
    """الرموزُ الـ117 تُستردّ من بتّاتها السبع."""
    return all(sum(b << i for i, b in enumerate(m.bitat(a))) == a for a in range(117))


TESTS = [
    ("t_majmu", t_majmu, ("namudhaj_v22.py", "        return p / s if qanun else p", "        return p if qanun else p")),
    ("t_sahb", t_sahb, ("namudhaj_v22.py", "                sub[kh][a] -= 1", "                sub[kh][a] -= 1 if kh[0] else 0")),
    ("t_shahid", t_shahid, ("namudhaj_v22.py", "append(ayat[i][0] + (T.muhadhat.kmap[(i, j)],))", "append(ayat[i][0] + (j + 1,))")),
    ("t_bitat", t_bitat, ("namudhaj_v22.py", "    return [(a >> i) & 1 for i in range(7)]", "    return [(a >> i) & 1 for i in range(6)]")),
]

if __name__ == "__main__":
    ok = 0
    for name, fn, mut in TESTS:
        a = fn(load())
        b = fn(load(mut))
        ok += a and not b
        print(f"{name}: الأصل {'ناجح' if a else 'فاشل'} | الطفرة {'مرفوضة' if not b else 'عاشت'}")
    print(f"{ok}/{len(TESTS)}")
