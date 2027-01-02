"""الاكتمالُ عند لقطة: `naqis --iktimal` وما يحسبه (Nizam/IktimalLuqta.lean، Qari/Naqis.lean؛ طلبُ المالك 2027-01-01، 22:33 بتوقيت عمّان:
«Ntp حلل واستنتج وقارن وابني وفق البرهان»، على مرفقٍ فيه هيكلُ «الالتزامات الأربعة»).

يشغّل الأداة ويقابل مخرجَها بما لا يقرأ شفرةَ Lean:
١. توقّعاتٌ مكتوبةٌ باليد من تعريف القرار وحده، على جدولٍ صغيرٍ يكتبه الاختبار (ثلاثُ ذرّات، أربعُ صيغ): «مصدَّقة» إن صدق مسارٌ بالحيّ،
   و«معلَّقة» ببطاقاتها (أدنى ما يُكمل بلا منفيّ)، و«ممتنعة» إن لم يكن إكمال. كتبها البنّاءُ قبل تشغيل الأداة عليه (بقوله؛ لا أثرَ في المستودع
   يثبت السبق)، وترتيبُ البطاقات في السطر ترتيبُ المنفَّذ. ومعها حالةُ تعارض (ذرّةٌ حيّةٌ منفيّة): القرارُ لا يراها وسطرُ `taarud` يعدّها.
٢. عدٌّ غاشمٌ في بايثون من تعريف الإكمال وحده (`ghashim`: كلُّ مجموعةٍ جزئيّةٍ من الذرّات لا تمسّ المنفيَّ ويصدق بها مع الحيّ مسارٌ؛ أدناها
   بالاحتواء) على ثمانين جدولًا عشوائيًّا صغيرًا (بذرةٌ ثابتة)، فيها مساراتٌ فارغة ومكرَّرة وذرّاتٌ حيّةٌ منفيّة؛ وسطرُ العدّ مجموعُ ثلاثته الكلّ،
   وسطرُ التعارض عددُ الصيغ التي في مساراتها ذرّةٌ حيّةٌ منفيّة.
٣. سطرُ الاستقلال: عدُّ السجلّ 4 وعدُّ الشجرة 1 و«غير_مرفوع» — **حارسُ تراجعٍ** على ما تبرهنه `tawqi_laysa_istiqlal` و`alam_istiqlal_la_yurfa`
   في Lean، لا توقّعٌ مستقلّ (الشجرةُ في Lean وحدها).
٤. المدخلُ المعيب (ذرّةٌ مجهولة، ملفٌّ غائب) خروجٌ 2 بلا مخرج.
٥. قانونُ التعميق على مخرج الأداة: بإضافة ذرّةٍ غيرِ منفيّة لا ينقص المصدَّق ولا يتغيّر الممتنع ولا يزيد المعلَّق (اتّساقٌ بين مخرجين، لا توقّعٌ مستقلّ).

حدُّه: جداولُ الاختبار وحدها؛ والذرّاتُ أسماءُ شواهد لا معرفةٌ لغويّة.
الطفرات P2399–P2408: جُرّبت في الجلسة 2027-01-01 بتجربةٍ سريعة (تطبيقُ الطفرة، ثمّ `lake build naqis Nizam.IktimalLuqta`، ثمّ هذا الاختبار) —
**لا بـ tahaqquq/tafrat_juz.py**، فالقاتلُ على CI قد يكون غيرَ ما هنا، ونتيجتُها في رسالة الإيداع لا هنا حتى تُشغَّل بالأداة.

التشغيل: python3 -I tahaqquq/test_iktimal.py
"""
import itertools
import pathlib
import random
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
        return subprocess.run([str(ADAT), "--iktimal", str(p), *args], capture_output=True, text=True, timeout=300)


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


def qira(out):
    ls = out.strip().split("\n")
    rows = [l.split("\t") for l in ls]
    return rows[:-3], rows[-3], rows[-1], rows[-2]


def main():
    fahs = Fahs()
    if not ADAT.exists():
        print("الأداة naqis غير مبنيّة")
        return 1

    # ١. باليد: a حيّة؛ A = a ؛ B = a∧b ؛ C = b ∨ c ؛ D = (a∧b) ∨ (b∧c)
    T = jadwal(["a", "b", "c"], ["a"], [("A", [["a"]]), ("B", [["a", "b"]]), ("C", [["b"], ["c"]]), ("D", [["a", "b"], ["b", "c"]])])
    YAD = [
        ((), [["A", "مصدَّقة", "-"], ["B", "معلَّقة", "{b}"], ["C", "معلَّقة", "{b}|{c}"], ["D", "معلَّقة", "{b}"]], ["taghtiya", "1", "3", "0", "4"]),
        (("!b",), [["A", "مصدَّقة", "-"], ["B", "ممتنعة", "-"], ["C", "معلَّقة", "{c}"], ["D", "ممتنعة", "-"]], ["taghtiya", "1", "1", "2", "4"]),
        (("!b", "!c"), [["A", "مصدَّقة", "-"], ["B", "ممتنعة", "-"], ["C", "ممتنعة", "-"], ["D", "ممتنعة", "-"]], ["taghtiya", "1", "0", "3", "4"]),
        (("+b",), [["A", "مصدَّقة", "-"], ["B", "مصدَّقة", "-"], ["C", "مصدَّقة", "-"], ["D", "مصدَّقة", "-"]], ["taghtiya", "4", "0", "0", "4"]),
        (("-a",), [["A", "معلَّقة", "{a}"], ["B", "معلَّقة", "{a,b}"], ["C", "معلَّقة", "{b}|{c}"], ["D", "معلَّقة", "{a,b}|{b,c}"]], ["taghtiya", "0", "4", "0", "4"]),
    ]
    for args, satrat, adad in YAD:
        r = shaghghil(T, *args)
        fahs(r.returncode == 0, f"١ {args}: خروج {r.returncode} {r.stderr[:200]}")
        if r.returncode != 0:
            continue
        s, a, i, _ = qira(r.stdout)
        fahs(s == satrat, f"١ {args}: السطور {s} والمتوقَّع {satrat}")
        fahs(a == adad, f"١ {args}: العدّ {a} والمتوقَّع {adad}")
        # ٣. حارسُ تراجع
        fahs(i == ["istiqlal", "4", "1", "غير_مرفوع"], f"٣ {args}: الاستقلال {i}")

    # تعارض: a حيّةٌ ومنفيّة. A = a مصدَّقةٌ بالحيّ (القرارُ لا يرى المنفيّ)، وD = (a∧b) ∨ (b∧c) معلَّقةٌ بـ{b}؛ وفي مسارات A وB وD الذرّةُ a.
    r = shaghghil(T, "!a")
    if r.returncode == 0:
        s, a, _, tr = qira(r.stdout)
        fahs(s == [["A", "مصدَّقة", "-"], ["B", "معلَّقة", "{b}"], ["C", "معلَّقة", "{b}|{c}"], ["D", "معلَّقة", "{b}"]], f"١ تعارض: السطور {s}")
        fahs(tr == ["taarud", "3"], f"١ تعارض: سطرُ التعارض {tr} والمتوقَّع 3")
    else:
        fahs(False, f"١ تعارض: خروج {r.returncode}")
    r = shaghghil(T)
    fahs(r.returncode == 0 and qira(r.stdout)[3] == ["taarud", "0"], "١ بلا منفيّ: سطرُ التعارض ليس 0")

    # ٢. عدٌّ غاشم على جداولَ عشوائيّة
    rng = random.Random(20270101)
    for t in range(80):
        n = rng.randint(2, 6)
        dh = [chr(ord("a") + k) for k in range(n)]
        hayy = [a for a in dh if rng.random() < 0.3]
        manfi = [a for a in dh if rng.random() < 0.3]
        siyagh = []
        for k in range(rng.randint(1, 5)):
            ms = [sorted(rng.sample(dh, rng.randint(0, min(3, n)))) for _ in range(rng.randint(1, 3))]
            if rng.random() < 0.2:
                ms.append(list(ms[0]))
            siyagh.append((f"F{k}", ms))
        r = shaghghil(jadwal(dh, hayy, siyagh), *[f"!{a}" for a in manfi])
        fahs(r.returncode == 0, f"٢ جدول {t}: خروج {r.returncode} {r.stderr[:200]}")
        if r.returncode != 0:
            continue
        s, a, _, tr = qira(r.stdout)
        idx = {x: k for k, x in enumerate(dh)}
        add = {"مصدَّقة": 0, "معلَّقة": 0, "ممتنعة": 0}
        for (nm, ms), row in zip(siyagh, s):
            q, bs = ghashim(dh, hayy, manfi, ms)
            add[q] += 1
            got = set() if row[2] == "-" else {frozenset(y for y in x.strip("{}").split(",") if y) for x in row[2].split("|")}
            fahs(row[0] == nm and row[1] == q and got == set(bs), f"٢ جدول {t} {nm}: {row} والمرجع {q} {sorted(map(sorted, bs))}")
        fahs(a == ["taghtiya", str(add["مصدَّقة"]), str(add["معلَّقة"]), str(add["ممتنعة"]), str(len(siyagh))], f"٢ جدول {t}: العدّ {a} والمرجع {add}")
        fahs(int(a[1]) + int(a[2]) + int(a[3]) == int(a[4]), f"٢ جدول {t}: القسمةُ ليست تامّة {a}")
        nt = sum(1 for _, ms in siyagh if any(set(m) & set(hayy) & set(manfi) for m in ms))
        fahs(tr == ["taarud", str(nt)], f"٢ جدول {t}: التعارض {tr} والمرجع {nt}")

    # ٥. قانونُ التعميق على مخرج الأداة (ما تبرهنه taghtiya_la_tanqus وmumtani_adad_thabit وdhayl_la_yazid): بإضافة ذرّةٍ غيرِ منفيّة
    #    لا ينقص المصدَّق، ولا يتغيّر الممتنع، ولا يزيد المعلَّق. اتّساقٌ بين مخرجين للبرنامج على جداولَ عشوائيّة، لا توقّعٌ مستقلّ.
    for t in range(30):
        n = rng.randint(3, 6)
        dh = [chr(ord("a") + k) for k in range(n)]
        hayy = [a for a in dh if rng.random() < 0.2]
        manfi = [a for a in dh if a not in hayy and rng.random() < 0.3]
        hurr = [a for a in dh if a not in hayy and a not in manfi]
        if not hurr:
            continue
        siyagh = [(f"F{k}", [sorted(rng.sample(dh, rng.randint(1, min(3, n)))) for _ in range(rng.randint(1, 3))]) for k in range(rng.randint(2, 6))]
        J = jadwal(dh, hayy, siyagh)
        qabl = shaghghil(J, *[f"!{a}" for a in manfi])
        bad = shaghghil(J, *[f"!{a}" for a in manfi], f"+{rng.choice(hurr)}")
        if qabl.returncode or bad.returncode:
            fahs(False, f"٥ جدول {t}: خروج {qabl.returncode}/{bad.returncode}")
            continue
        a1, a2 = qira(qabl.stdout)[1], qira(bad.stdout)[1]
        fahs(int(a2[1]) >= int(a1[1]) and a2[3] == a1[3] and int(a2[2]) <= int(a1[2]), f"٥ جدول {t}: قبل {a1} وبعد {a2}")

    # ٤. المدخلُ المعيب
    r = shaghghil(T, "!z")
    fahs(r.returncode == 2 and r.stdout == "", f"٤ ذرّةٌ مجهولة: خروج {r.returncode} ومخرج {r.stdout[:80]!r}")
    r = subprocess.run([str(ADAT), "--iktimal", "/nonexistent/x.tsv"], capture_output=True, text=True, timeout=300)
    fahs(r.returncode == 2 and r.stdout == "", f"٤ ملفٌّ غائب: خروج {r.returncode}")

    for f in fahs.fashal:
        print("فشل:", f)
    print(f"test_iktimal: {fahs.adad - len(fahs.fashal)}/{fahs.adad}")
    return 1 if fahs.fashal else 0


if __name__ == "__main__":
    sys.exit(main())
