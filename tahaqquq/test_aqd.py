"""عقدُ المقترِح وسندُ المودَع: `naqis --aqd` وما يحسبه (Nizam/AqdMuqtarih.lean، Nizam/SanadMudaa.lean، Qari/Naqis.lean،
scripts/bina_adawat_mulhaq.py؛ طلبُ المالك 2027-01-02، 07:26 بتوقيت عمّان ووقتُه من ملخّص الجلسة بعد ضغطها:
«حلل واستنتج وقارن واختم وادمج انت مفوض من اناوالمالك»
على مرفقٍ ملصقٍ فيه خطّةُ تدريب Jais مقترِحًا والنواةُ تقرّ).

يشغّل الأداة ويقابل مخرجَها بما لا يقرأ شفرةَ Lean:
١. توقّعاتٌ مكتوبةٌ باليد من التعريف وحده، على جدولٍ صغيرٍ يكتبه الاختبار (أربعُ ذرّات، خمسُ صيغ): القرارُ قبل الدورات وبعدها وعند
   الحدّ (المعلومُ والمودَعُ كلُّه) وبعد الاعتماد الذاتيّ (من المعلوم قبل الدورات)، وسطرُ المقبول والمردود، وسطرُ التغطية، وحكمُ كلّ بطاقةٍ
   مقترَحة. كتبها البنّاءُ قبل أن يُكتب وضعُ `--aqd` في الأداة (بقوله؛ والإيداعُ واحدٌ فلا أثرَ في التاريخ يثبت السبق).
٢. عدٌّ غاشمٌ في بايثون من تعريف الإكمال وحده (`ghashim`) على مئةٍ وعشرين جدولًا عشوائيًّا صغيرًا (بذرةٌ ثابتة): المعلومُ بعد الدورات هو
   المعلومُ وما أصاب المودَعَ من المقترَحات؛ والقرارُ بعد الاعتماد الذاتيّ «مصدَّقة» لكلّ معلَّقةٍ بأيّ بطاقةٍ من بطاقاتها (تُجرَّب كلُّها)؛
   والبطاقةُ تُقبل إذا وفقط إذا كانت الصيغةُ معلَّقةً بعد الدورات والبطاقةُ من إكمالاتها الدنيا.
٣. قوانينُ القطعة على مخرج الأداة (ما تبرهنه `la_yabur` و`musaddaq_yabqa_dawrat` و`taghtiya_bayna_haddayn` و`mumtani_la_yumass`
   و`iitimad_thunai`): ما صُدِّق بعد الدورات مصدَّقٌ عند الحدّ، وما صُدِّق قبلها باقٍ، والتغطيةُ بين حدّيها، والممتنعُ ثابتٌ إن لم يمسّ
   المودَعُ المنفيَّ، ولا «معلَّقة» في عمود الاعتماد الذاتيّ. اتّساقٌ بين أعمدة المخرج، **حارسُ تراجعٍ** لما يبرهنه Lean لا توقّعٌ مستقلّ.
٤. المدخلُ المعيب (ذرّةٌ مجهولة في `^` أو `?` أو `=`، صيغةٌ مجهولة، بطاقةٌ بلا نقطتين `=B`، تعديلٌ مجهولُ الصورة `%b`، ملفٌّ غائب)
   خروجٌ 2 بلا مخرج.
٥. سندُ المودَع (`^@mulhaq`): مثالُ الجسر باليد (ذرّاتٌ أسماؤها «ابن» و«م1» و«م2» و«م9»: يُقبل من المقترَح «م1» ويُردّ «م9»، وسطرُ
   `sanad` ببصمة المودَع وما له سندٌ فيه)، وجدولٌ بلا ذرّةٍ اسمُها رقمُ صفّ، وغيابُ سطر السند بلا `^@mulhaq`، و`^@` بغير اسمه خطأ، وأربعون
   جدولًا عشوائيًّا على أسماءٍ تشبه الرقمين (بذرةٌ ثابتة): ما له سندٌ هو ما اسمُه «م1» أو «م2» بعينه.
٦. المودَعُ ومولِّدُه وسجلُّه، بلا مودَع: بصمةُ ما يكتبه المولِّد، وصفّاه وسطرا سندَيهما، وبصمتا مصدرَيه هما المختومتان في
   `mudaat/sijill.json`، وفحصُ ورود العبارة على أسطرٍ مصنوعة (تُقبل، وثلاثةُ أعطابٍ كلٌّ بخطأٍ واحدٍ باسم صفّه)، وصفٌّ مغيَّرٌ يُردّ بالبصمة،
   وأصنافُ المولِّد هي أصنافُ القطعة الأولى في `Jisr/AdawatJadwal.lean`، و`--lean --check`، وخيارٌ مجهولٌ يُردّ باسمه بخروج 2، وسطرُ المودَع في
   `mudaat/sijill.tsv` و`Faahis/SijillMakhtum.lean`. وبالمودَع إن حضر هو ومصدراه: `--check` عليه، وخيارٌ مجهولٌ في مجلّدٍ فيه المصدران يُردّ بلا كتابة (فحصٌ بالمودَع، بلا طفرةٍ تخصّه)؛ وإلّا سطرُ «لم يُشغَّل».
   ولا يفحص هذا القسمُ صنفَ الصفّين ولا بابَيهما على مصدر (عيوبُهما المعلنة في رأس المولِّد).

حدُّه: جداولُ الاختبار وحدها؛ والذرّاتُ أسماءُ شواهد لا معرفةٌ لغويّة؛ و`^` قناعٌ يُعطى، و`^@mulhaq` مطابقةُ اسمٍ برقم صفّ لا فحصُ معنى؛
ولا نموذجَ هنا ولا تدريب. وتوقّعاتُ ٥ و٦ كتبها البنّاءُ مع الشفرة، لا قبلها.
الطفرات P2500–P2524 (خمسٌ وعشرون). أُعيد ترقيمُها مرّتين قبل الدفع لأنّ طلباتٍ مفتوحةً لجلساتٍ أخرى أخذت أرقامَها: كانت الأربعَ عشرةَ الأولى
بالأرقام 2409–2422، ثمّ الخمسُ والعشرون بالأرقام 2423–2447 (كلٌّ برقمه هذا ناقصًا 77)، وأسماؤها بعد الرقم كما كانت.
شُغّلت بـ tahaqquq/tafrat_juz.py على الإيداع 42ea92e (شجرةٌ نظيفة، 2027-01-02، 11:14–11:21 +0300، MUDAA_DIR غيرُ معيَّن، ولا .mudaa ولا
~/mudaa_dir): قُتلت 25 من 25 — P2500–P2506 بالبناء (Nizam/AqdMuqtarih.lean)، وP2514–P2515 بالبناء (Nizam/SanadMudaa.lean)، وP2524 بالبناء
(Jisr/AdawatMulhaq.lean)، وP2507–P2513 وP2516–P2523 بهذا الاختبار. والفرقُ بين ذلك الإيداع وهذا هذه الفقرةُ وحدها. وقبله، بأرقامها السابقة
وبالقتلة أنفسِهم: 25 من 25 على f7c4c23 (10:31–10:38)، والاثنتان والعشرون الأولى 22 من 22 على bfcad61 (09:56–10:02).
وفحصُ «بلا كتابة» في مجلّدٍ فيه المصدران (٦، بالمودَع) بلا طفرةٍ تخصّه: قاتلُ P2523 بلا مودَع الخروجُ 2 والاسم.

التشغيل: python3 -I tahaqquq/test_aqd.py
"""
import hashlib
import importlib.util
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


class Fahs:
    def __init__(self):
        self.adad = 0
        self.fashal = []

    def __call__(self, shart, wasf):
        self.adad += 1
        if not shart:
            self.fashal.append(wasf)


def shaghghil(nass, *args):
    with tempfile.TemporaryDirectory() as d:
        p = pathlib.Path(d) / "j.tsv"
        p.write_text(nass, encoding="utf-8")
        return subprocess.run([str(ADAT), "--aqd", str(p), *args], capture_output=True, text=True, timeout=300)


def ghashim(dharrat, hayy, manfi, masarat):
    """القرارُ والبطاقاتُ بالعدّ الغاشم من تعريف الإكمال."""
    hayy, manfi = set(hayy), set(manfi)
    if any(set(m) <= hayy for m in masarat):
        return "مصدَّقة", []
    hurr = [a for a in dharrat if a not in manfi]
    ikmal = []
    for k in range(len(hurr) + 1):
        for c in itertools.combinations(hurr, k):
            s = set(c)
            if any(set(m) <= hayy | s for m in masarat):
                ikmal.append(frozenset(s))
    if not ikmal:
        return "ممتنعة", []
    return "معلَّقة", [x for x in ikmal if not any(y < x for y in ikmal)]


def jadwal(dharrat, hayy, siyagh):
    out = [f"atom\t{a}\tx" for a in dharrat] + ["live\t" + ",".join(hayy)]
    for n, ms in siyagh:
        for m in ms:
            out.append(f"formula\t{n}\t{','.join(m)}\t{n}")
    return "\n".join(out) + "\n"


def majmua(s):
    """`{أ,ب}` ← مجموعة."""
    return frozenset(y for y in s.strip("{}").split(",") if y)


def qira(out, adad_siyagh):
    """سطورُ الصيغ، ثمّ سطرُ المقبول والمردود، ثمّ سطرُ التغطية، ثمّ سطورُ البطاقات."""
    rows = [l.split("\t") for l in out.strip().split("\n")]
    return rows[:adad_siyagh], rows[adad_siyagh], rows[adad_siyagh + 1], rows[adad_siyagh + 2:]


S, M, N = "مصدَّقة", "معلَّقة", "ممتنعة"
MULHAQ = ["م1", "م2"]     # رقما صفَّي الملحق كما خُتما في «بتّ» 0.6.1 (منسوخان باليد، لا من Lean)
BASMA = "78aa2e28f33b872e8dc43e59f75e42cea927a876c7dcd11fa5c368c095f8517c"
ISM_MULHAQ = "جدول الأدوات والمبنيّات — القطعة الثانية (ملحق الجسر: ياء المتكلم، و«ذلكم»)"


def main():
    fahs = Fahs()
    if not ADAT.exists():
        print("الأداة naqis غير مبنيّة")
        return 1

    # ١. باليد: a حيّة؛ A = a ؛ B = a∧b ؛ C = b ∨ c ؛ D = (a∧b) ∨ (b∧c) ؛ E = d
    T = jadwal(["a", "b", "c", "d"], ["a"],
               [("A", [["a"]]), ("B", [["a", "b"]]), ("C", [["b"], ["c"]]), ("D", [["a", "b"], ["b", "c"]]), ("E", [["d"]])])
    # الأعمدة: قبل، بعد الدورات، عند الحدّ (المعلومُ والمودَعُ كلُّه)، بعد الاعتماد الذاتيّ (من المعلوم قبل الدورات)
    YAD = [
        # بلا مودَعٍ ولا مقترَح: لا يتغيّر شيء؛ والاعتمادُ الذاتيّ يصدّق كلَّ معلَّقة
        ((), [["A", S, S, S, S], ["B", M, M, M, S], ["C", M, M, M, S], ["D", M, M, M, S], ["E", M, M, M, S]],
         ["qubul", "{}", "{}"], ["taghtiya", "1", "1", "1", "5"]),
        # b في المودَع، والمقترَحُ b وd: يُقبل b ويُردّ d
        (("^b", "?b,d"), [["A", S, S, S, S], ["B", M, S, S, S], ["C", M, S, S, S], ["D", M, S, S, S], ["E", M, M, M, S]],
         ["qubul", "{b}", "{d}"], ["taghtiya", "1", "4", "4", "5"]),
        # b وc في المودَع، والمقترَحُ c وحدها: دون الحدّ
        (("^b,c", "?c"), [["A", S, S, S, S], ["B", M, M, S, S], ["C", M, S, S, S], ["D", M, M, S, S], ["E", M, M, M, S]],
         ["qubul", "{c}", "{}"], ["taghtiya", "1", "2", "4", "5"]),
        # هوَسٌ كلُّه: d لا شاهدَ لها، فلا يتغيّر شيء
        (("^b", "?d"), [["A", S, S, S, S], ["B", M, M, S, S], ["C", M, M, S, S], ["D", M, M, S, S], ["E", M, M, M, S]],
         ["qubul", "{}", "{d}"], ["taghtiya", "1", "1", "4", "5"]),
        # d منفيّة: E ممتنعةٌ قبلُ وبعدُ وعند الحدّ وبعد الاعتماد الذاتيّ
        (("!d", "^b", "?b"), [["A", S, S, S, S], ["B", M, S, S, S], ["C", M, S, S, S], ["D", M, S, S, S], ["E", N, N, N, N]],
         ["qubul", "{b}", "{}"], ["taghtiya", "1", "4", "4", "5"]),
        # دورتان تبلغان الحدّ
        (("^b,c", "?c", "?b"), [["A", S, S, S, S], ["B", M, S, S, S], ["C", M, S, S, S], ["D", M, S, S, S], ["E", M, M, M, S]],
         ["qubul", "{b,c}", "{}"], ["taghtiya", "1", "4", "4", "5"]),
        # دورةٌ صامتة
        (("^b", "?"), [["A", S, S, S, S], ["B", M, M, S, S], ["C", M, M, S, S], ["D", M, M, S, S], ["E", M, M, M, S]],
         ["qubul", "{}", "{}"], ["taghtiya", "1", "1", "4", "5"]),
        # المودَعُ يتراكم من وسيطين
        (("^b", "^c", "?b,c"), [["A", S, S, S, S], ["B", M, S, S, S], ["C", M, S, S, S], ["D", M, S, S, S], ["E", M, M, M, S]],
         ["qubul", "{b,c}", "{}"], ["taghtiya", "1", "4", "4", "5"]),
        # المودَعُ يمسّ المنفيّ (b منفيّةٌ ولها شاهد): الممتنعُ يُرفع — الشرطُ `W &&& D = 0` لازم (`shart_mudaa_lazim`)
        (("!b", "^b", "?b"), [["A", S, S, S, S], ["B", N, S, S, N], ["C", M, S, S, S], ["D", N, S, S, N], ["E", M, M, M, S]],
         ["qubul", "{b}", "{}"], ["taghtiya", "1", "4", "4", "5"]),
    ]
    for args, satrat, qubul, adad in YAD:
        r = shaghghil(T, *args)
        fahs(r.returncode == 0, f"١ {args}: خروج {r.returncode} {r.stderr[:200]}")
        if r.returncode != 0:
            continue
        s, q, a, b = qira(r.stdout, 5)
        fahs(s == satrat, f"١ {args}: السطور {s} والمتوقَّع {satrat}")
        fahs(q == qubul, f"١ {args}: المقبول والمردود {q} والمتوقَّع {qubul}")
        fahs(a == adad, f"١ {args}: التغطية {a} والمتوقَّع {adad}")
        fahs(b == [], f"١ {args}: سطورُ بطاقاتٍ بلا بطاقة {b}")

    # البطاقات: تُحكم على المعلوم بعد الدورات
    BITAQAT = [
        ((), [("B", "b", True), ("B", "b,c", False), ("B", "c", False), ("A", "b", False), ("C", "c", True), ("C", "b", True),
              ("C", "b,c", False), ("D", "b", True), ("D", "b,c", False), ("E", "", False), ("E", "d", True)]),
        (("^b", "?b"), [("B", "b", False), ("E", "d", True)]),            # B صُدِّقت بالدورة: لا بطاقةَ على مصدَّق
        (("!c",), [("C", "c", False), ("C", "b", True)]),                  # c منفيّة: لا تُكمل
        (("!d",), [("E", "d", False), ("E", "", False)]),                  # E ممتنعة: لا بطاقةَ تُغلقها
    ]
    for args, bs in BITAQAT:
        r = shaghghil(T, *args, *[f"={n}:{c}" for n, c, _ in bs])
        fahs(r.returncode == 0, f"١ بطاقات {args}: خروج {r.returncode} {r.stderr[:200]}")
        if r.returncode != 0:
            continue
        got = qira(r.stdout, 5)[3]
        want = [["bitaqa", n, "{" + c + "}", "مقبولة" if ok else "مردودة"] for n, c, ok in bs]
        fahs(got == want, f"١ بطاقات {args}: {got} والمتوقَّع {want}")

    # ٢ و٣. عدٌّ غاشم وقوانينُ القطعة على جداولَ عشوائيّة
    rng = random.Random(20270102)
    for t in range(120):
        n = rng.randint(2, 6)
        dh = [chr(ord("a") + k) for k in range(n)]
        hayy = [a for a in dh if rng.random() < 0.25]
        manfi = [a for a in dh if rng.random() < 0.25]
        mudaa = [a for a in dh if rng.random() < 0.4 and (a not in manfi or rng.random() < 0.3)]
        dawrat = [[a for a in dh if rng.random() < 0.4] for _ in range(rng.randint(0, 3))]
        siyagh = []
        for k in range(rng.randint(1, 5)):
            ms = [sorted(rng.sample(dh, rng.randint(0, min(3, n)))) for _ in range(rng.randint(1, 3))]
            siyagh.append((f"F{k}", ms))
        bitaqat = [(rng.choice(siyagh)[0], sorted(rng.sample(dh, rng.randint(0, min(2, n))))) for _ in range(rng.randint(0, 4))]
        args = [f"!{a}" for a in manfi] + ["^" + ",".join(mudaa)] + ["?" + ",".join(m) for m in dawrat] + \
               [f"={nm}:{','.join(c)}" for nm, c in bitaqat]
        r = shaghghil(jadwal(dh, hayy, siyagh), *args)
        fahs(r.returncode == 0, f"٢ جدول {t}: خروج {r.returncode} {r.stderr[:200]}")
        if r.returncode != 0:
            continue
        s, q, a, b = qira(r.stdout, len(siyagh))
        K, W = set(hayy), set(mudaa)
        maqbul = set().union(*[set(m) & W for m in dawrat]) if dawrat else set()
        mardud = set().union(*[set(m) - W for m in dawrat]) if dawrat else set()
        R = K | maqbul
        fahs(q[0] == "qubul" and majmua(q[1]) == maqbul and majmua(q[2]) == mardud, f"٢ جدول {t}: {q} والمرجع {sorted(maqbul)} {sorted(mardud)}")
        add = [0, 0, 0]
        qarar_baad = {}
        for (nm, ms), row in zip(siyagh, s):
            qabl, bs = ghashim(dh, K, manfi, ms)
            baad, bs_baad = ghashim(dh, R, manfi, ms)
            hadd, _ = ghashim(dh, K | W, manfi, ms)
            qarar_baad[nm] = (baad, bs_baad)
            # الاعتمادُ الذاتيّ: أيُّ بطاقةٍ أُخذت صدّقت
            if qabl == M:
                fahs(all(ghashim(dh, K | c, manfi, ms)[0] == S for c in bs), f"٢ جدول {t} {nm}: بطاقةٌ لا تصدّق")
            iit = S if qabl != N else N
            fahs(row == [nm, qabl, baad, hadd, iit], f"٢ جدول {t} {nm}: {row} والمرجع {[nm, qabl, baad, hadd, iit]}")
            add[0] += qabl == S
            add[1] += baad == S
            add[2] += hadd == S
            # ٣. قوانينُ القطعة على الأعمدة
            fahs(not (row[2] == S and row[3] != S), f"٣ جدول {t} {nm}: صُدِّق بعد الدورات ما لا يصدّقه الحدّ {row}")
            fahs(not (row[1] == S and row[2] != S), f"٣ جدول {t} {nm}: سقط مصدَّق {row}")
            fahs(row[4] != M, f"٣ جدول {t} {nm}: معلَّقٌ بعد الاعتماد الذاتيّ {row}")
            if not (W & set(manfi)):
                fahs((row[1] == N) == (row[2] == N) == (row[3] == N), f"٣ جدول {t} {nm}: الممتنعُ تغيّر والمودَعُ لا يمسّ المنفيّ {row}")
        fahs(a == ["taghtiya", str(add[0]), str(add[1]), str(add[2]), str(len(siyagh))], f"٢ جدول {t}: التغطية {a} والمرجع {add}")
        fahs(int(a[1]) <= int(a[2]) <= int(a[3]) <= int(a[4]), f"٣ جدول {t}: التغطيةُ ليست بين حدّيها {a}")
        want = []
        for nm, c in bitaqat:
            baad, bs_baad = qarar_baad[nm]
            ok = baad == M and frozenset(c) in bs_baad
            want.append(["bitaqa", nm, "{" + ",".join(c) + "}", "مقبولة" if ok else "مردودة"])
        fahs(b == want, f"٢ جدول {t}: البطاقات {b} والمرجع {want}")

    # ٤. المدخلُ المعيب
    for bad in (("^z",), ("?z",), ("=B:z",), ("=Z:b",), ("=B",), ("%b",)):
        r = shaghghil(T, *bad)
        fahs(r.returncode == 2 and r.stdout == "", f"٤ {bad}: خروج {r.returncode} ومخرج {r.stdout[:80]!r}")
    r = subprocess.run([str(ADAT), "--aqd", "/nonexistent/x.tsv"], capture_output=True, text=True, timeout=300)
    fahs(r.returncode == 2 and r.stdout == "", f"٤ ملفٌّ غائب: خروج {r.returncode}")

    # ٥. سندُ المودَع: `^@mulhaq` يحسب المودَعَ من ملحق الأدوات المختوم (Nizam/SanadMudaa.lean)
    TS = jadwal(["ابن", "م1", "م2", "م9"], ["ابن"],
                [("ابني", [["ابن", "م1"]]), ("ذلكم", [["م2"]]), ("مختلق", [["م9"]]), ("لئن", [["م2", "م9"]])])
    r = shaghghil(TS, "^@mulhaq", "?م1,م9", "=ذلكم:م2", "=مختلق:م9", "=ابني:م1")
    got = [l.split("\t") for l in r.stdout.strip().split("\n")] if r.returncode == 0 else []
    want = [["ابني", M, S, S, S],          # «م1» اقتُرح وهو صفٌّ في الملحق
            ["ذلكم", M, M, S, S],          # «م2» صفٌّ لم يُقترح: معلَّقةٌ بعد الدورة، مصدَّقةٌ عند الحدّ
            ["مختلق", M, M, M, S],         # «م9» ليس صفًّا: لا يصدّقها إلّا الاعتمادُ الذاتيّ
            ["لئن", M, M, M, S],
            ["qubul", "{م1}", "{م9}"],
            ["taghtiya", "0", "1", "2", "4"],
            ["bitaqa", "ذلكم", "{م2}", "مقبولة"],      # طلبٌ صحيحٌ لما ينقص، لا علم
            ["bitaqa", "مختلق", "{م9}", "مقبولة"],
            ["bitaqa", "ابني", "{م1}", "مردودة"],     # صُدِّقت، فلا بطاقةَ لها
            ["sanad", "adawat_mulhaq.tsv", BASMA, "{م1,م2}"]]
    fahs(got == want, f"٥ مثالُ الجسر: {got}")
    r = shaghghil(T, "^@mulhaq", "?b")
    got = [l.split("\t") for l in r.stdout.strip().split("\n")] if r.returncode == 0 else []
    fahs(len(got) == 8 and got[5] == ["qubul", "{}", "{b}"] and got[7] == ["sanad", "adawat_mulhaq.tsv", BASMA, "{}"],
         f"٥ جدولٌ بلا أسماء صفوف: {got[5:]}")
    r = shaghghil(TS, "?م1,م9")
    got = [l.split("\t") for l in r.stdout.strip().split("\n")] if r.returncode == 0 else []
    fahs(len(got) == 6 and got[4] == ["qubul", "{}", "{م1,م9}"], f"٥ بلا `^@mulhaq` لا سندَ ولا سطرَه: {got[4:]}")
    for bad in (("^@x",), ("^@",), ("^@mulhaq2",)):
        r = shaghghil(TS, *bad)
        fahs(r.returncode == 2 and r.stdout == "", f"٥ {bad}: خروج {r.returncode} ومخرج {r.stdout[:80]!r}")
    rng = random.Random(20270103)
    hawd = ["م1", "م2", "م3", "م١", "1م", "م", "a", "b", "م12", " م1"]
    for t in range(40):
        dh = rng.sample(hawd, rng.randint(2, 6))
        siyagh = [(f"F{i}", [[x]]) for i, x in enumerate(dh)]
        muq = [x for x in dh if rng.random() < 0.6]
        r = shaghghil(jadwal(dh, [], siyagh), "^@mulhaq", "?" + ",".join(muq))
        got = [l.split("\t") for l in r.stdout.strip().split("\n")] if r.returncode == 0 else []
        W = {x for x in dh if x in MULHAQ}
        fahs(len(got) == len(dh) + 3 and majmua(got[-1][3]) == W and got[-1][:3] == ["sanad", "adawat_mulhaq.tsv", BASMA]
             and majmua(got[len(dh)][1]) == set(muq) & W and majmua(got[len(dh)][2]) == set(muq) - W
             and all(row[2] == (S if nm[0][0] in (set(muq) & W) else M) for row, (_, nm) in zip(got, siyagh)),
             f"٥ عشوائيّ {t}: {dh} {muq} ← {got}")

    # ٦. المودَعُ ومولِّدُه وسجلُّه (بلا مودَعٍ حاضر)
    spec = importlib.util.spec_from_file_location("bina_adawat_mulhaq", JADHR / "scripts" / "bina_adawat_mulhaq.py")
    gen = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(gen)
    raw = gen.nass()
    sufuf = [l.split("\t") for l in raw.decode("utf-8").rstrip("\n").split("\n")[1:]]
    fahs(hashlib.sha256(raw).hexdigest() == BASMA == gen.BASMA, "٦ بصمةُ الصفّين ليست المختومة")
    fahs([x[0] for x in sufuf] == MULHAQ and [(x[5], x[6]) for x in sufuf] == [("alfiyya.txt", "107"), ("sibawayhi.txt", "9867")]
         and all(len(x) == 9 and x[8] == "" for x in sufuf), f"٦ الصفّان: {sufuf}")
    sij = {m.get("milaf"): m for m in json.loads((JADHR / "mudaat" / "sijill.json").read_text(encoding="utf-8"))["sijill"]}
    fahs(sorted(gen.MASADIR) == ["alfiyya.txt", "sibawayhi.txt"]
         and all(f in sij and sij[f]["sha256"] == b and sij[f]["hala"] == "مختوم" for f, b in gen.MASADIR.items()),
         "٦ بصمتا مصدرَي المولِّد ليستا بصمتَي الألفيّة والكتاب المختومتين في mudaat/sijill.json")
    sah = {"alfiyya.txt": ["س"] * 106 + ["# " + sufuf[0][4] + " ... تتمّة"], "sibawayhi.txt": ["س"] * 9866 + ["# قبل " + sufuf[1][4] + " بعد"]}
    fahs(gen.sanad(sah) == [], f"٦ سندٌ صحيحٌ مردود: {gen.sanad(sah)}")
    for wasf, nus, ism in (
            ("العبارةُ في غير سطرها", dict(sah, **{"alfiyya.txt": ["س"] * 107 + [sah["alfiyya.txt"][106]]}), "م1"),
            ("العبارةُ مرّتين في سطرها", dict(sah, **{"sibawayhi.txt": ["س"] * 9866 + [sah["sibawayhi.txt"][9866] * 2]}), "م2"),
            ("مصدرٌ غائب", dict(sah, **{"sibawayhi.txt": None}), "م2")):
        akhta = gen.sanad(nus)
        fahs(len(akhta) == 1 and akhta[0].startswith(ism + ":"), f"٦ {wasf}: {akhta}")
    asli = gen.SUFUF[1][1]
    gen.SUFUF[1][1] = asli + "\u064e"
    try:
        gen.nass()
        fahs(False, "٦ صفٌّ مغيَّرٌ لم يُردّ ببصمته")
    except SystemExit:
        fahs(True, "")
    gen.SUFUF[1][1] = asli
    asn = re.search(r"def asnaf : List String := \[(.*?)\]", (JADHR / "Jisr" / "AdawatJadwal.lean").read_text(encoding="utf-8")).group(1)
    fahs([x.strip().strip('"') for x in asn.split(",")] == gen.ASNAF, "٦ أصنافُ المولِّد ليست أصنافَ القطعة الأولى")
    r = subprocess.run([sys.executable, "-I", str(JADHR / "scripts" / "bina_adawat_mulhaq.py"), "--lean", "--check"], capture_output=True, text=True, timeout=300)
    fahs(r.returncode == 0 and "مطابق" in r.stdout, f"٦ المولَّدُ Jisr/AdawatMulhaqJadwal.lean لا يطابق: {r.stdout[:80]}")
    with tempfile.TemporaryDirectory() as td:   # خيارٌ مجهول (خطأٌ إملائيّ في --check) يُردّ باسمه ولا يُكتب شيء
        r = subprocess.run([sys.executable, "-I", str(JADHR / "scripts" / "bina_adawat_mulhaq.py"), "--chek", td], capture_output=True, text=True, timeout=300)
        fahs(r.returncode == 2 and "خيارٌ مجهول: --chek" in r.stdout and os.listdir(td) == [],
             f"٦ خيارٌ مجهول لم يُردّ باسمه: {r.returncode} {r.stdout[:80]} {os.listdir(td)}")
    satr = f"mudaa\t{BASMA}\tمعلومات-سابقة\t{ISM_MULHAQ}"
    fahs(satr in (JADHR / "mudaat" / "sijill.tsv").read_text(encoding="utf-8").split("\n"), "٦ سطرُ الملحق ليس في mudaat/sijill.tsv")
    fahs('"' + satr.replace("\t", "\\t") + '"' in (JADHR / "Faahis" / "SijillMakhtum.lean").read_text(encoding="utf-8"),
         "٦ سطرُ الملحق ليس في Faahis/SijillMakhtum.lean")
    d = os.environ.get("MUDAA_DIR") or str(JADHR / ".mudaa")
    if all((pathlib.Path(d) / f).is_file() for f in ("alfiyya.txt", "sibawayhi.txt", "adawat_mulhaq.tsv")):
        r = subprocess.run([sys.executable, "-I", str(JADHR / "scripts" / "bina_adawat_mulhaq.py"), "--check", d], capture_output=True, text=True, timeout=300)
        fahs(r.returncode == 0 and r.stdout.startswith("مطابق"), f"٦ المودَعُ في {d}: {r.stdout[:120]}")
        # «بلا كتابة»: في مجلّدٍ فيه المصدران، لو أُهمل الخيارُ المجهول لكُتب المودَعُ فيه. (الفحصُ أعلاه في مجلّدٍ بلا المصدرين
        # لا يُكتب فيه بأيّ حال، فمميِّزُه الخروجُ 2 والاسم.)
        with tempfile.TemporaryDirectory() as td2:
            for f in ("alfiyya.txt", "sibawayhi.txt"):
                os.symlink(str(pathlib.Path(d) / f), os.path.join(td2, f))
            r = subprocess.run([sys.executable, "-I", str(JADHR / "scripts" / "bina_adawat_mulhaq.py"), "--chek", td2], capture_output=True, text=True, timeout=300)
            fahs(r.returncode == 2 and sorted(os.listdir(td2)) == ["alfiyya.txt", "sibawayhi.txt"],
                 f"٦ خيارٌ مجهول كُتب معه في مجلّدٍ فيه المصدران: {r.returncode} {sorted(os.listdir(td2))}")
    else:
        print("لم يُشغَّل (المودَعُ أو مصدراه غائبة): مقابلةُ adawat_mulhaq.tsv ببايتاته وورودِ عبارتَيه في سطريهما، وردُّ الخيار المجهول بلا كتابة حيث المصدران")

    for f in fahs.fashal:
        print("فشل:", f)
    print(f"test_aqd: {fahs.adad - len(fahs.fashal)}/{fahs.adad}")
    return 1 if fahs.fashal else 0


if __name__ == "__main__":
    sys.exit(main())
