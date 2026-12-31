"""المفهومُ الناقص: الأداة `naqis` وما تحسبه (Nizam/Naqis.lean، Nizam/NaqisSullam.lean، Qari/Naqis.lean؛ طلبُ المالك 2026-12-31، 11:06:
«… جبر رياضي للمفهوم الناقص … والتنبؤ بالمفهوم الناقص واستكماله …»؛ والمرفقُ «نبت • ما قبل وعلاقته بما بعد» خارج المستودع وغيرُ مودَع).

يشغّل `naqis` ويقابل مخرجَه بمقارنتين لا تقرآن شفرةَ Lean:
١. عدٌّ بالقوّة الغاشمة في بايثون من تعريف «أصغر إصلاح» وحده: الإصلاحُ مجموعةٌ من الذرّات غيرِ الحيّة وغيرِ المحجوبة يصير بها مسارٌ كاملًا حيًّا،
   والأدنى منها ما لا يحتوي إصلاحًا أصغرَ منه؛ يُعدّ على كلّ مجموعةٍ جزئيّةٍ من ذرّات الصيغة الناقصة (≤ 16 ذرّة)، لا بطرحٍ ولا بتقليلٍ كالأداة.
   وهو على الجدول المنقول من المرفق نفسِه (`tahaqquq/naqis_sullam.tsv`) وعلى جداولَ صغيرةٍ يكتبها الاختبار.
٢. توقّعاتٌ كتبتُها بيدي بعد قراءة مسارات الجدول لا بتشغيل الأداة (ذرّاتُ كلّ صيغةٍ تُقرأ من الجدول بعينه: صيغةُ `implied` فيها token1 وtoken2، وفي
   `verified` مساران: {clock, direct, frame} وآخرُ من أربعٍ وثلاثين ذرّةً يضمّ كلَّ شيء إلا direct) — **وهي قراءةُ البنّاء** للمرفق، لا حكمُ المرفق.
٣. المولِّدُ `scripts/bina_naqis_sullam.py --check` يمرّ (الملفّ المولَّد لا يُحرَّر يدويًّا).
ثمّ: المخرجُ على المدمَج في Lean (`--sullam`) والمخرجُ على ملفّ الجدول سواء؛ وترتيبُ الذرّات في اللازم والممكن وفي كلّ إصلاحٍ ترتيبُها في الجدول؛ وأخطاءُ
الاستعمال والجدول تُردّ بخروج 2 وبلا شيءٍ على المخرج؛ والمرفقُ إن عُيّن في `NAQIS_MURFAQ` يُطابَق على جدوله (وإلّا يُقال إنّه لم يُشغَّل).

حدُّه: ما يُفحص الجدولُ المنقول وجداولُ الاختبار الصغيرة وتسلسلاتُ التعديل التي في القائمة (وعشوائيّةٌ بذرتُها ثابتة)، لا كلُّ جدول؛ وأنّ المنقولَ هو
ما في المرفق يُفحص بالمرفق وحدَه حين يُعيَّن؛ والأدنى بالاحتواء لا الأرخص ولا الوحيد.

الطفرات (P2310 وما بعدها في tahaqquq/tafrat.json): يقتلها هذا الاختبار بعد بناء الأداة (وبعضُها `lake build` قبله).

التشغيل: python3 -I tahaqquq/test_naqis.py
"""
import hashlib
import itertools
import json
import os
import pathlib
import random
import re
import subprocess
import sys
import tempfile

JADHR = pathlib.Path(__file__).resolve().parent.parent
ADAT = JADHR / ".lake" / "build" / "bin" / "naqis"
JADWAL = JADHR / "tahaqquq" / "naqis_sullam.tsv"
TAMMA, NAQISA, MAMTANIA = "تامّة", "ناقصة", "ممتنعة"


def qara(nass):
    """الجدولُ بقراءةٍ مستقلّة عن الأداة: (الذرّاتُ بترتيبها، الحيّ، {صيغة: [مجموعة مسار]}، ترتيبُ الصيغ)."""
    dh, hy, sg, tartib = [], set(), {}, []
    for ln in nass.split("\n"):
        if not ln or ln.startswith("#"):
            continue
        f = ln.split("\t")
        if f[0] == "atom":
            dh.append(f[1])
        elif f[0] == "live":
            hy = set(x for x in f[1].split(",") if x)
        elif f[0] == "formula":
            if f[1] not in sg:
                sg[f[1]] = []
                tartib.append(f[1])
            sg[f[1]].append(frozenset(x for x in f[2].split(",") if x))
    return dh, hy, sg, tartib


def tabbiq(hy, mahjub, tokens):
    """`-ذرّة` يسحب، و`+ذرّة` يضيف، و`!ذرّة` يحجب؛ بالترتيب."""
    hy, mahjub = set(hy), set(mahjub)
    for t in tokens:
        if t[0] == "-":
            hy.discard(t[1:])
        elif t[0] == "+":
            hy.add(t[1:])
        elif t[0] == "!":
            mahjub.add(t[1:])
    return hy, mahjub


def aslah_qowa_ghashima(masarat, hy, mahjub):
    """الإصلاحاتُ الدنيا: كلُّ مجموعةٍ جزئيّةٍ من الذرّات غيرِ الحيّة وغيرِ المحجوبة في مسارات الصيغة، يكمل بها مسارٌ، ولا يحتوي إصلاحًا أصغرَ منه."""
    مرشّحة = sorted(set().union(*masarat) - hy - mahjub)
    assert len(مرشّحة) <= 16, len(مرشّحة)
    وجد = []
    for k in range(len(مرشّحة) + 1):
        for s in itertools.combinations(مرشّحة, k):
            S = frozenset(s)
            if any(r <= S for r in وجد):
                continue
            if any(p <= hy | S for p in masarat):
                وجد.append(S)
    return وجد


def hukm_wa_islah(masarat, hy, mahjub):
    r = aslah_qowa_ghashima(masarat, hy, mahjub)
    if frozenset() in r:
        return TAMMA, r
    return (MAMTANIA if not r else NAQISA), r


def shaghghil(*args, nass=None):
    """يشغّل الأداة؛ `nass` جدولٌ يكتبه الاختبار في ملفٍّ مؤقّت ويُمرَّر مساره أوّلًا."""
    if nass is None:
        cmd = [str(ADAT), *args]
        return subprocess.run(cmd, capture_output=True, text=True, timeout=300)
    with tempfile.TemporaryDirectory() as d:
        p = pathlib.Path(d) / "j.tsv"
        p.write_text(nass, encoding="utf-8")
        return subprocess.run([str(ADAT), str(p), *args], capture_output=True, text=True, timeout=300)


def faka_satr(s):
    """سطرُ المخرج: الاسم، الحكم، الإصلاحاتُ (قائمةُ قوائم)، اللازم، الممكن."""
    f = s.split("\t")
    assert len(f) == 5, f
    isl = [] if f[2] == "-" else [x[1:-1].split(",") if x != "{}" else [] for x in f[2].split("|")]
    lz = [] if f[3] == "-" else f[3].split(",")
    mm = [] if f[4] == "-" else f[4].split(",")
    return f[0], f[1], isl, lz, mm


class Fahs:
    def __init__(self):
        self.fashal, self.adad = [], 0

    def __call__(self, shart, wasf):
        self.adad += 1
        if not shart:
            self.fashal.append(wasf)


def qabil_wasf(fahs, wasf, dh, hy, sg, tartib, tokens, satr):
    """يقابل مخرج الأداة (قائمة أسطر) بالعدّ بالقوّة الغاشمة على الجدول (dh, hy, sg)."""
    fahs(len(satr) == len(tartib), f"{wasf}: عددُ الأسطر {len(satr)} لا {len(tartib)}")
    if len(satr) != len(tartib):
        return
    idx = {a: i for i, a in enumerate(dh)}
    for ism, s in zip(tartib, satr):
        n, hk, isl, lz, mm = faka_satr(s)
        h2, mahjub = tabbiq(hy, set(), tokens)
        hk0, r0 = hukm_wa_islah(sg[ism], h2, mahjub)
        fahs(n == ism, f"{wasf} {ism}: الاسم {n}")
        fahs(hk == hk0, f"{wasf} {ism}: الحكم {hk} والمتوقَّع {hk0}")
        fahs({frozenset(x) for x in isl} == set(r0) and len(isl) == len(r0),
             f"{wasf} {ism}: الإصلاحات {isl} والمتوقَّع {sorted(sorted(x) for x in r0)}")
        lz0 = sorted(frozenset.intersection(*r0), key=idx.get) if r0 else []
        mm0 = sorted(frozenset.union(*r0), key=idx.get) if r0 else []
        fahs(lz == lz0, f"{wasf} {ism}: اللازم {lz} والمتوقَّع {lz0}")
        fahs(mm == mm0, f"{wasf} {ism}: الممكن {mm} والمتوقَّع {mm0}")
        for x in isl:
            fahs(x == sorted(x, key=idx.get), f"{wasf} {ism}: ذرّاتُ إصلاحٍ لا بترتيب الجدول {x}")


# توقّعاتٌ بيدي لسلّم المرفق: (التعديلات) ← {صيغةٌ: (الحكم، الإصلاحات)}؛ وما لم يُذكر تامّةٌ.
# القراءةُ من مسارات الجدول: form1 فيها token1؛ read1/said1/fact1 فيها token1 وclock؛ fact فيها sensor؛ implied فيها proof وtoken1 وtoken2؛
# verified: {clock,direct,frame} أو 34 ذرّةً (كلُّ ما عدا direct).
YAD = [
    ([], {}),
    (["+direct"], {}),
    (["!clock"], {}),                                  # الحيُّ لا يُحجب: الحجبُ يمنع الإضافة لا الحضور
    (["-token1"], {"form1": (NAQISA, [["token1"]]), "read1": (NAQISA, [["token1"]]), "said1": (NAQISA, [["token1"]]),
                   "fact1": (NAQISA, [["token1"]]), "implied": (NAQISA, [["token1"]]),
                   "verified": (NAQISA, [["direct"], ["token1"]])}),
    (["-sensor"], {"fact1": (NAQISA, [["sensor"]]), "fact2": (NAQISA, [["sensor"]]),
                   "verified": (NAQISA, [["direct"], ["sensor"]])}),
    (["-proof"], {"implied": (NAQISA, [["proof"]]), "verified": (NAQISA, [["direct"], ["proof"]])}),
    (["-token1", "+direct"], {"form1": (NAQISA, [["token1"]]), "read1": (NAQISA, [["token1"]]), "said1": (NAQISA, [["token1"]]),
                              "fact1": (NAQISA, [["token1"]]), "implied": (NAQISA, [["token1"]])}),
    (["-token1", "!token1"], {"form1": (MAMTANIA, []), "read1": (MAMTANIA, []), "said1": (MAMTANIA, []),
                              "fact1": (MAMTANIA, []), "implied": (MAMTANIA, []), "verified": (NAQISA, [["direct"]])}),
    (["!token1", "-token1"], {"form1": (MAMTANIA, []), "read1": (MAMTANIA, []), "said1": (MAMTANIA, []),
                              "fact1": (MAMTANIA, []), "implied": (MAMTANIA, []), "verified": (NAQISA, [["direct"]])}),
    (["-token1", "!token1", "+token1"], {}),           # الإضافةُ تعيد الحيّ فلا يبقى ناقصٌ
    (["-token1", "-token2"], {"form1": (NAQISA, [["token1"]]), "read1": (NAQISA, [["token1"]]), "said1": (NAQISA, [["token1"]]),
                              "fact1": (NAQISA, [["token1"]]),
                              "form2": (NAQISA, [["token2"]]), "read2": (NAQISA, [["token2"]]), "said2": (NAQISA, [["token2"]]),
                              "fact2": (NAQISA, [["token2"]]),
                              "implied": (NAQISA, [["token1", "token2"]]),
                              "verified": (NAQISA, [["direct"], ["token1", "token2"]])}),
    (["-clock"], {n: (NAQISA, [["clock"]]) for n in
                  ["abstract", "read1", "read2", "said1", "said2", "fact1", "fact2", "implied", "verified"]}),
]

# جداولُ صغيرةٌ بقراءتي: (النصّ، التعديلات، {صيغة: (الحكم، الإصلاحات، اللازم، الممكن)}، ترتيب الصيغ)
SAGHIRA = [
    ("atom\ta\tx\natom\tb\ty\natom\tc\tz\natom\td\tw\n"
     "# تعليقٌ وسطرٌ فارغ يُتجاوزان\n\nlive\ta\n"
     "formula\tt\t\tفارغ\n"                    # مسارٌ فارغ: تامّةٌ دائمًا
     "formula\tu\ta,b\tu\nformula\tu\ta,c\tu\n"  # مساران: إصلاحان {b} و{c}
     "formula\tv\tb,c\tv\nformula\tv\tb,c,d\tv\n"  # الثاني يحتوي الأوّل فلا يُعدّ
     "formula\tw\tb\tw\nformula\tw\tb\tw\n"        # مسارٌ مكرَّر يُعدّ مرّةً
     "formula\tx\ta\tx\n"                          # حيّةٌ كلُّها
     "formula\ty\td\ty\n",
     [],
     {"t": (TAMMA, [[]], [], []), "u": (NAQISA, [["b"], ["c"]], [], ["b", "c"]), "v": (NAQISA, [["b", "c"]], ["b", "c"], ["b", "c"]),
      "w": (NAQISA, [["b"]], ["b"], ["b"]), "x": (TAMMA, [[]], [], []), "y": (NAQISA, [["d"]], ["d"], ["d"])},
     ["t", "u", "v", "w", "x", "y"]),
    ("atom\ta\tx\natom\tb\ty\natom\tc\tz\natom\td\tw\nlive\ta\n"
     "formula\tu\ta,b\tu\nformula\tu\ta,c\tu\nformula\ty\td\ty\nformula\tv\tb,c\tv\n",
     ["!b", "!d"],                                  # حُجب b وd: u تبقى بـ{c}، وy ممتنعة، وv ممتنعة
     {"u": (NAQISA, [["c"]], ["c"], ["c"]), "y": (MAMTANIA, [], [], []), "v": (MAMTANIA, [], [], [])},
     ["u", "y", "v"]),
    ("atom\ta\tx\natom\tb\ty\nlive\t\nformula\tf\ta\tf\nformula\tf\tb\tf\nformula\tg\ta,b\tg\n",
     [],                                            # `live` فارغ: لا حيّ
     {"f": (NAQISA, [["a"], ["b"]], [], ["a", "b"]), "g": (NAQISA, [["a", "b"]], ["a", "b"], ["a", "b"])},
     ["f", "g"]),
]

# أخطاءُ الجدول: كلٌّ يُردّ بخروج 2 وبلا شيءٍ على المخرج
SAI = {
    "ذرّة مجهولة في مسار": "atom\ta\tx\nlive\ta\nformula\tf\ta,zzz\tl\n",
    "ذرّة مجهولة في الحيّ": "atom\ta\tx\nlive\ta,zzz\nformula\tf\ta\tl\n",
    "ذرّة مكرَّرة": "atom\ta\tx\natom\ta\ty\nlive\ta\nformula\tf\ta\tl\n",
    "وسمٌ مجهول": "atom\ta\tx\nlive\ta\nfoo\tbar\nformula\tf\ta\tl\n",
    "صيغةٌ بحقلين": "atom\ta\tx\nlive\ta\nformula\tf\n",
}


def main():
    if not ADAT.exists():
        print("الأداة naqis غير مبنيّة")
        return 1
    fahs = Fahs()

    # ١. الجدولُ المنقول
    nass = JADWAL.read_text(encoding="utf-8")
    dh, hy, sg, tartib = qara(nass)
    fahs(len(dh) == 35 and len(hy) == 34 and tartib == ["form1", "form2", "abstract", "read1", "read2", "said1", "said2", "fact1", "fact2", "implied", "verified"],
         f"١ الجدول: {len(dh)} ذرّة، {len(hy)} حيّة، {tartib}")
    fahs(set(dh) - hy == {"direct"}, f"١ غيرُ الحيّ في البدء {set(dh) - hy}")
    fahs(len(sg["verified"]) == 2 and len(sg["implied"]) == 1, "١ مساراتُ verified وimplied")
    # بصمةُ المرفق في رأس الجدول، وإن عُيّن المرفق يُطابَق بالبصمة والمحتوى
    m = re.search(r"sha256\): ([0-9a-f]{64})", nass)
    fahs(m is not None, "١ بصمةُ المرفق في رأس الجدول")
    murfaq = os.environ.get("NAQIS_MURFAQ")
    if murfaq and pathlib.Path(murfaq).exists():
        raw = pathlib.Path(murfaq).read_bytes()
        fahs(hashlib.sha256(raw).hexdigest() == (m.group(1) if m else ""), "١ بصمةُ المرفق المعيَّن غيرُ المسجَّلة")
        st = json.loads(re.search(rb'<script type="application/json" id="store">(.*?)</script>', raw, re.S).group(1).decode("utf-8"))
        fahs(list(st["words"]) == dh, "١ ذرّاتُ الجدول غيرُ words المرفق")
        fahs(set(st["start"]) == hy, "١ الحيُّ غيرُ start المرفق")
        for ism, ps in st["formula"].items():
            fahs([frozenset(p) for p in ps] == sg.get(ism), f"١ مساراتُ {ism} غيرُ المرفق")
        fahs(set(st["formula"]) == set(sg), "١ صيغُ الجدول غيرُ المرفق")
    else:
        print("ملاحظة: NAQIS_MURFAQ غيرُ معيَّن؛ لم يُطابَق الجدولُ المنقول على المرفق نفسِه")

    # ٢. توقّعاتي على سلّم المرفق، والعدُّ بالقوّة الغاشمة، والمدمَج مقابل الملفّ
    for tokens, tawaqqu in YAD:
        wasf = " ".join(tokens) or "بلا تعديل"
        r1 = shaghghil("--sullam", *tokens)
        r2 = shaghghil(str(JADWAL), *tokens)
        fahs(r1.returncode == 0 and r2.returncode == 0, f"٢ [{wasf}]: خروج {r1.returncode}/{r2.returncode}: {r1.stderr[-100:]}{r2.stderr[-100:]}")
        fahs(r1.stdout == r2.stdout, f"٢ [{wasf}]: المدمَجُ في Lean غيرُ الملفّ")
        satr = r2.stdout.splitlines()
        qabil_wasf(fahs, f"٢ [{wasf}] قوّة", dh, hy, sg, tartib, tokens, satr)
        if len(satr) != len(tartib):
            continue
        for ism, s in zip(tartib, satr):
            n, hk, isl, lz, mm = faka_satr(s)
            hk0, isl0 = tawaqqu.get(ism, (TAMMA, [[]]))
            fahs(hk == hk0, f"٢ [{wasf}] {ism}: الحكم {hk} والمتوقَّع بيدي {hk0}")
            fahs(sorted(map(tuple, isl)) == sorted(map(tuple, isl0)), f"٢ [{wasf}] {ism}: الإصلاحات {isl} والمتوقَّع بيدي {isl0}")

    # ٣. تسلسلاتُ تعديلٍ عشوائيّة (بذرةٌ ثابتة)، على المدمَج وعلى الملفّ
    rnd = random.Random(20261231)
    for _ in range(30):
        tokens = [rnd.choice("-+!") + rnd.choice(dh) for _ in range(rnd.randint(1, 4))]
        # أكثرُ من ستّ عشرةَ ذرّةً ناقصةً في صيغةٍ يعجز عنها العدّ الغاشم: لا يقع هنا (≤ 4 تعديلات بذرّات 35 والحيُّ 34)
        r = shaghghil("--sullam", *tokens)
        fahs(r.returncode == 0, f"٣ {tokens}: خروج {r.returncode} {r.stderr[-100:]}")
        qabil_wasf(fahs, f"٣ {tokens}", dh, hy, sg, tartib, tokens, r.stdout.splitlines())
        r2 = shaghghil(str(JADWAL), *tokens)
        fahs(r.stdout == r2.stdout, f"٣ {tokens}: المدمَجُ غيرُ الملفّ")

    # ٤. جداولُ صغيرةٌ بقراءتي وبالعدّ الغاشم
    for nz, tok, tawaqqu, tab in SAGHIRA:
        d2, h2, s2, t2 = qara(nz)
        r = shaghghil(*tok, nass=nz)
        fahs(r.returncode == 0, f"٤ {tab}: خروج {r.returncode} {r.stderr[-100:]}")
        satr = r.stdout.splitlines()
        qabil_wasf(fahs, f"٤ {tab} قوّة", d2, h2, s2, t2, tok, satr)
        fahs([faka_satr(s)[0] for s in satr] == tab, f"٤ {tab}: ترتيبُ الصيغ {[faka_satr(s)[0] for s in satr]}")
        for s in satr:
            n, hk, isl, lz, mm = faka_satr(s)
            hk0, isl0, lz0, mm0 = tawaqqu[n]
            fahs(hk == hk0, f"٤ {tab} {n}: الحكم {hk} والمتوقَّع {hk0}")
            fahs(sorted(map(tuple, isl)) == sorted(map(tuple, isl0)), f"٤ {tab} {n}: الإصلاحات {isl} والمتوقَّع {isl0}")
            fahs(lz == lz0 and mm == mm0, f"٤ {tab} {n}: اللازم {lz}/{lz0} والممكن {mm}/{mm0}")

    # ٥. الأخطاء: خروج 2 وبلا شيءٍ على المخرج، ولو سبقها ما يصحّ
    for wasf, nz in SAI.items():
        r = shaghghil(nass=nz)
        fahs(r.returncode == 2 and r.stdout == "" and r.stderr != "", f"٥ جدولٌ معيب ({wasf}): خروج {r.returncode}، مخرج «{r.stdout[:40]}»")
    for tokens in (["-zzz"], ["token1"], ["-token1", "-zzz"], ["+zzz"], ["!zzz"], ["-"], ["?token1"]):
        r = shaghghil("--sullam", *tokens)
        fahs(r.returncode == 2 and r.stdout == "" and r.stderr != "", f"٥ وسيطٌ معيب {tokens}: خروج {r.returncode}، مخرج «{r.stdout[:40]}»")
    r = shaghghil("--sullam", "-zzz")
    fahs("zzz" in r.stderr, "٥ الذرّةُ المجهولة تُسمّى")
    r = shaghghil()
    fahs(r.returncode == 2 and r.stdout == "", f"٥ بلا وسيط: خروج {r.returncode}")
    r = shaghghil("/لا/ملفّ/بهذا/الاسم.tsv")
    fahs(r.returncode == 2 and r.stdout == "", f"٥ ملفٌّ غائب: خروج {r.returncode}")

    # ٦. المولِّدُ والجدولُ والملفّ المولَّد متّسقة: Nizam/NaqisSullam.lean هو ما يولّده scripts/bina_naqis_sullam.py من الجدول (لا يُحرَّر يدويًّا)
    r = subprocess.run([sys.executable, "-I", str(JADHR / "scripts" / "bina_naqis_sullam.py"), "--check"], capture_output=True, text=True, timeout=300)
    fahs(r.returncode == 0, f"٦ المولِّد --check: خروج {r.returncode} {r.stdout[-200:]}{r.stderr[-200:]}")

    for f in fahs.fashal:
        print("فشل:", f)
    print(f"test_naqis: {fahs.adad - len(fahs.fashal)}/{fahs.adad}")
    return 1 if fahs.fashal else 0


if __name__ == "__main__":
    sys.exit(main())
