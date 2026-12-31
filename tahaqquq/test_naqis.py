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

٤. **مسارُ التعلّم** (`naqis --taallum`؛ Nizam/NaqisTaallum.lean): صيغُ الجدول فرضيّاتٌ متنافسة (قراءةُ البنّاء)، والملاحظةُ `@أ,ب=1|0|?`. يُقابَل المخرجُ بمرجعٍ
   في بايثون لا يقرأ شفرةَ Lean: ترشيحُ الفضاء بالعضويّة (مسارٌ منه ⊆ ذرّات العالم) والتسميةُ، والإكمالُ اليقينيُّ الأدنى بعدٍّ غاشمٍ على كلّ مجموعةٍ جزئيّة،
   والمتنبَّأُ بلزومه بتقاطع الإكمالات الدنيا لكلّ فرضيّةٍ باقية؛ على جداولَ عشوائيّةٍ صغيرةٍ بذرتُها ثابتة، وعلى حالاتٍ كتبتُها بيدي، وعلى سلّم المرفق (الترشيحُ وحده:
   ذرّاتُه فوق الستّ عشرة فلا عدّ غاشمَ للإكمال المشترك، وفيه حالتان بيدي). وملاحظاتٌ معيبةٌ تُردّ بخروج 2 وبلا شيءٍ على المخرج.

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

# ===== مسارُ التعلّم =====
TAMM, NAQIS_T, MAMTANI_T, FARIGH = "تامّ", "ناقص", "ممتنع", "فضاءٌ فارغ"

# حالاتٌ بيدي لمسار التعلّم: (الجدول، الوسائط، الأسطرُ المتوقَّعة: تسمية، عددُ الباقية، أسماؤها، الحال، الإصلاحاتُ الدنيا للإكمال المشترك، المتنبَّأ)
T3 = "atom\ta\tx\natom\tb\ty\natom\tc\tz\nlive\t\nformula\tA\ta\tA\nformula\tB\tb\tB\nformula\tC\tc\tC\n"
TA = "atom\ta\tx\natom\tb\ty\nlive\ta\nformula\tA\ta\tA\nformula\tB\tb\tB\n"
YAD_T = [
    (T3, ["@a,b=1", "@a=1"],
     ["0\t3\tA,B,C\tناقص\t{a,b,c}\t-",
      "@a,b=1\t2\tA,B\tناقص\t{a,b}\t-",
      "@a=1\t1\tA\tناقص\t{a}\ta"]),
    (T3, ["@a=0", "@b=0", "@c=0"],
     ["0\t3\tA,B,C\tناقص\t{a,b,c}\t-",
      "@a=0\t2\tB,C\tناقص\t{b,c}\t-",
      "@b=0\t1\tC\tناقص\t{c}\tc",
      "@c=0\t0\t-\tفضاءٌ فارغ\t-\t-"]),
    (TA, ["@a=?", "@a=0", "@a,b=0"],                  # الحيّ a: A تامّة، وB تحتاج b
     ["0\t2\tA,B\tناقص\t{b}\t-",
      "@a=?\t2\tA,B\tناقص\t{b}\t-",              # بلا تسمية لا يُرشَّح شيء
      "@a=0\t1\tB\tناقص\t{b}\tb",                  # A صادقةٌ على {a} فتسقط بتسمية «لا»
      "@a,b=0\t0\t-\tفضاءٌ فارغ\t-\t-"]),
    (TA, ["!b", "@a=1"],                              # b محجوبة: الإكمالُ المشترك ممتنع، وبعد سقوط B يصير تامًّا
     ["0\t2\tA,B\tممتنع\t-\t-",
      "@a=1\t1\tA\tتامّ\t{}\t-"]),
    (TA, ["!b", "@a=0"],                              # يبقى B وحده ومحجوبٌ ما يحتاج
     ["0\t2\tA,B\tممتنع\t-\t-",
      "@a=0\t1\tB\tممتنع\t-\t-"]),
]

# أخطاءُ مسار التعلّم: كلٌّ يُردّ بخروج 2 وبلا شيءٍ على المخرج
SAI_T = ["@z=1", "@a=2", "@a", "@a=1=1", "@a,,b=1", "@a=", "@=x"]


def qara_t(nass):
    """الجدولُ بقراءةٍ مستقلّة: (الذرّات، الحيّ، [(اسم، [مجموعةُ مسار])] بترتيب أوّل ظهور)."""
    dh, hy, sg, tartib = qara(nass)
    return dh, hy, [(n, sg[n]) for n in tartib]


def baqi_baqiyya(fs, hy, mahjub):
    """الإكمالُ المشترك الأدنى لقائمة صيغٍ (كلٌّ قائمةُ مسارات)، بعدٍّ غاشمٍ على كلّ مجموعةٍ جزئيّة."""
    ذرّات = set()
    for ms in fs:
        for p in ms:
            ذرّات |= p
    مرشّحة = sorted(ذرّات - hy - mahjub)
    assert len(مرشّحة) <= 16, len(مرشّحة)
    وجد = []
    for k in range(len(مرشّحة) + 1):
        for c in itertools.combinations(مرشّحة, k):
            S = frozenset(c)
            if any(r <= S for r in وجد):
                continue
            if all(any(p <= hy | S for p in ms) for ms in fs):
                وجد.append(S)
    return وجد


def tarshih(hyp, ahd, dh):
    """يرشّح الفرضيّاتِ [(اسم، مسارات)] بملاحظات [(مجموعةُ الذرّات الصادقة، تسميةٌ True|False|None)]."""
    for W, lb in ahd:
        if lb is None:
            continue
        hyp = [(n, ms) for n, ms in hyp if any(p <= W for p in ms) == lb]
    return hyp


def qabil_taallum(fahs, wasf, dh, hy, hyp, tokens, ahd_tokens, satr, mushtarak=True):
    """يقابل أسطرَ `--taallum` بالمرجع. `ahd_tokens` أزواجُ (الرمز، مجموعةُ الذرّات، التسمية)."""
    fahs(len(satr) == len(ahd_tokens) + 1, f"{wasf}: عددُ الأسطر {len(satr)} لا {len(ahd_tokens) + 1}")
    if len(satr) != len(ahd_tokens) + 1:
        return
    idx = {a: i for i, a in enumerate(dh)}
    h2, mahjub = tabbiq(hy, set(), tokens)
    for i in range(len(satr)):
        tag = "0" if i == 0 else ahd_tokens[i - 1][0]
        baq = tarshih(hyp, [(W, lb) for _, W, lb in ahd_tokens[:i]], dh)
        f = satr[i].split("\t")
        fahs(len(f) == 6, f"{wasf} [{i}]: حقولُ السطر {f}")
        if len(f) != 6:
            continue
        fahs(f[0] == tag, f"{wasf} [{i}]: التسمية {f[0]} لا {tag}")
        fahs(f[1] == str(len(baq)), f"{wasf} [{i}]: عددُ الباقية {f[1]} لا {len(baq)}")
        asma = [n for n, _ in baq]
        fahs(f[2] == (",".join(asma) if asma else "-"), f"{wasf} [{i}]: الباقية {f[2]} لا {asma}")
        if not mushtarak:
            continue
        if not baq:
            fahs(f[3] == FARIGH and f[4] == "-" and f[5] == "-", f"{wasf} [{i}]: الفضاءُ الفارغ {f[3:]}")
            continue
        r = baqi_baqiyya([ms for _, ms in baq], h2, mahjub)
        hk = TAMM if frozenset() in r else (MAMTANI_T if not r else NAQIS_T)
        fahs(f[3] == hk, f"{wasf} [{i}]: الحال {f[3]} لا {hk}")
        isl = "-" if not r else "|".join("{" + ",".join(sorted(x, key=idx.get)) + "}" for x in r)
        fahs(sorted(f[4].split("|")) == sorted(isl.split("|")) and f[4].count("|") == isl.count("|"),
             f"{wasf} [{i}]: الإصلاحات {f[4]} لا {isl}")
        رد = [baqi_baqiyya([ms], h2, mahjub) for _, ms in baq]
        if any(not x for x in رد):
            tn = []
        else:
            مش = frozenset.intersection(*[frozenset.intersection(*x) for x in رد])
            tn = sorted(مش, key=idx.get)
        fahs(f[5] == (",".join(tn) if tn else "-"), f"{wasf} [{i}]: المتنبَّأ {f[5]} لا {tn}")


def jadwal_ashwai(rnd):
    """جدولٌ صغيرٌ عشوائيّ (بذرةٌ ثابتة) يُكتب نصًّا: 4–6 ذرّات، حيٌّ عشوائيّ، 2–4 صيغٍ بمسارٍ أو اثنين."""
    n = rnd.randint(4, 6)
    ذ = [f"a{i}" for i in range(n)]
    حيّ = [a for a in ذ if rnd.random() < 0.35]
    out = [f"atom\t{a}\tx" for a in ذ] + ["live\t" + ",".join(حيّ)]
    for j in range(rnd.randint(2, 4)):
        for _ in range(rnd.randint(1, 2)):
            out.append(f"formula\th{j}\t" + ",".join(rnd.sample(ذ, rnd.randint(0, 3))) + f"\th{j}")
    return "\n".join(out) + "\n", ذ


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

    # ٧. مسارُ التعلّم (`--taallum`): حالاتي، ثمّ المرجعُ الغاشم على جداولَ عشوائيّة، ثمّ سلّمُ المرفق
    for nz, ws, mtw in YAD_T:
        with tempfile.TemporaryDirectory() as d:
            pth = pathlib.Path(d) / "j.tsv"
            pth.write_text(nz, encoding="utf-8")
            r = subprocess.run([str(ADAT), "--taallum", str(pth), *ws], capture_output=True, text=True, timeout=300)
        fahs(r.returncode == 0, f"٧ بيدي {ws}: خروج {r.returncode} {r.stderr[-100:]}")
        fahs(r.stdout.splitlines() == mtw, f"٧ بيدي {ws}: المخرج {r.stdout.splitlines()} والمتوقَّع بيدي {mtw}")
    rnd = random.Random(20261232)

    def shaghghil_t(nz, *ws):
        with tempfile.TemporaryDirectory() as d:
            pth = pathlib.Path(d) / "j.tsv"
            pth.write_text(nz, encoding="utf-8")
            return subprocess.run([str(ADAT), "--taallum", str(pth), *ws], capture_output=True, text=True, timeout=300)

    for k in range(40):
        nz, ذ = jadwal_ashwai(rnd)
        d2, h2, hyp = qara_t(nz)
        tokens = [rnd.choice("-+!") + rnd.choice(ذ) for _ in range(rnd.randint(0, 2))]
        ahd = []
        for _ in range(rnd.randint(0, 4)):
            W = frozenset(a for a in ذ if rnd.random() < 0.5)
            lb = rnd.choice([True, False, None])
            ahd.append(("@" + ",".join(a for a in ذ if a in W) + "=" + {True: "1", False: "0", None: "?"}[lb], W, lb))
        r = shaghghil_t(nz, *tokens, *[a[0] for a in ahd])
        fahs(r.returncode == 0, f"٧ عشوائيّ {k} {tokens} {[a[0] for a in ahd]}: خروج {r.returncode} {r.stderr[-100:]}")
        if r.returncode == 0:
            qabil_taallum(fahs, f"٧ عشوائيّ {k} {tokens}", d2, h2, hyp, tokens, ahd, r.stdout.splitlines())
    # سلّمُ المرفق: الترشيحُ وحده بالمرجع (الذرّاتُ فوق الستّ عشرة فلا عدَّ غاشمَ للإكمال المشترك)، والمدمَجُ في Lean = الملفّ
    حيّة = [a for a in dh if a in hy]
    for ws in (["@=0"], ["@=1"], ["@" + ",".join(حيّة) + "=1"], ["@" + ",".join(حيّة) + "=0"], ["@" + ",".join(dh) + "=1", "@" + ",".join(dh) + "=?"],
               ["@" + ",".join(dh) + "=0"], ["@clock,token1=1", "@" + ",".join(حيّة) + "=1"]):
        r1 = subprocess.run([str(ADAT), "--taallum", "--sullam", *ws], capture_output=True, text=True, timeout=300)
        r2 = subprocess.run([str(ADAT), "--taallum", str(JADWAL), *ws], capture_output=True, text=True, timeout=300)
        fahs(r1.returncode == 0 and r1.stdout == r2.stdout, f"٧ سلّم {ws[:1]}: المدمَجُ غيرُ الملفّ")
        ahd = []
        for w in ws:
            lhs, rhs = w[1:].split("=")
            ahd.append((w, frozenset(x for x in lhs.split(",") if x), {"1": True, "0": False, "?": None}[rhs]))
        qabil_taallum(fahs, f"٧ سلّم {ws[:1]}", dh, hy, [(n, sg[n]) for n in tartib], [], ahd, r1.stdout.splitlines(), mushtarak=False)
    # حالتان بيدي على السلّم (قراءتي لمسارات الجدول): الإكمالُ المشترك بعد سحب token1 {token1}، وبعد سحب token1 وtoken2 {token1,token2}؛
    # والمتنبَّأ فارغٌ فيهما لأنّ ما يلزم **كلَّ** فرضيّةٍ باقية — وفيها صيغٌ تامّةٌ (abstract، form2…) لا تحتاج token1 (كتبتُ أوّلًا {token1} خطأً وصحّحتُه)
    r = subprocess.run([str(ADAT), "--taallum", "--sullam", "-token1"], capture_output=True, text=True, timeout=300)
    fahs(r.stdout.splitlines() == ["0\t11\tform1,form2,abstract,read1,read2,said1,said2,fact1,fact2,implied,verified\tناقص\t{token1}\t-"],
         f"٧ سلّم -token1: {r.stdout.splitlines()}")
    r = subprocess.run([str(ADAT), "--taallum", "--sullam", "-token1", "-token2"], capture_output=True, text=True, timeout=300)
    fahs(r.stdout.splitlines() == ["0\t11\tform1,form2,abstract,read1,read2,said1,said2,fact1,fact2,implied,verified\tناقص\t{token1,token2}\t-"],
         f"٧ سلّم -token1 -token2: {r.stdout.splitlines()}")
    # أخطاءٌ: خروج 2 وبلا شيءٍ على المخرج، ولو سبقتها ملاحظةٌ صحيحة
    for w in SAI_T:
        r = shaghghil_t(T3, "@a=1", w)
        fahs(r.returncode == 2 and r.stdout == "" and r.stderr != "", f"٧ ملاحظةٌ معيبة {w}: خروج {r.returncode}، مخرج «{r.stdout[:40]}»")
    r = shaghghil_t(T3, "@z=1")
    fahs("z" in r.stderr, "٧ الذرّةُ المجهولة في الملاحظة تُسمّى")
    r = subprocess.run([str(ADAT), "--taallum"], capture_output=True, text=True, timeout=300)
    fahs(r.returncode == 2 and r.stdout == "", f"٧ --taallum بلا جدول: خروج {r.returncode}")

    # ٦. المولِّدُ والجدولُ والملفّ المولَّد متّسقة: Nizam/NaqisSullam.lean هو ما يولّده scripts/bina_naqis_sullam.py من الجدول (لا يُحرَّر يدويًّا)
    r = subprocess.run([sys.executable, "-I", str(JADHR / "scripts" / "bina_naqis_sullam.py"), "--check"], capture_output=True, text=True, timeout=300)
    fahs(r.returncode == 0, f"٦ المولِّد --check: خروج {r.returncode} {r.stdout[-200:]}{r.stderr[-200:]}")

    for f in fahs.fashal:
        print("فشل:", f)
    print(f"test_naqis: {fahs.adad - len(fahs.fashal)}/{fahs.adad}")
    return 1 if fahs.fashal else 0


if __name__ == "__main__":
    sys.exit(main())
