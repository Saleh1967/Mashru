"""الاكتمالُ عند لقطة: `naqis --iktimal` وما يحسبه (Nizam/IktimalLuqta.lean، Qari/Naqis.lean؛ طلبُ المالك 2027-01-01، 22:33 بتوقيت عمّان:
«Ntp حلل واستنتج وقارن وابني وفق البرهان»، على مرفقٍ فيه هيكلُ «الالتزامات الأربعة»).

يشغّل الأداة ويقابل مخرجَها بما لا يقرأ شفرةَ Lean:
١. توقّعاتٌ مكتوبةٌ باليد من تعريف القرار وحده، على جدولٍ صغيرٍ يكتبه الاختبار (ثلاثُ ذرّات، أربعُ صيغ): القرارُ «مصدَّقة» إن صدق مسارٌ
   بالحيّ، و«ممتنعة» إن كان في كلّ مسارٍ ذرّةٌ منفيّةٌ غيرُ حيّة، وإلّا «معلَّقة» ببطاقاتها (ما ينقص كلَّ مسارٍ بلا منفيّ، أدناها بالاحتواء).
   كُتبت قبل تشغيل الأداة عليه.
٢. مرجعٌ بالقوّة الغاشمة في بايثون على جداولَ عشوائيّةٍ صغيرة (بذرةٌ ثابتة): القرارُ والبطاقاتُ من التعريف أعلاه، وسطرُ العدّ مجموعُ ثلاثته الكلّ.
٣. سطرُ الاستقلال: عدُّ السجلّ 4 وعدُّ الشجرة 1 و«غير_مرفوع» — **حارسُ تراجعٍ** على ما تبرهنه `tawqi_laysa_istiqlal` و`alam_istiqlal_la_yurfa`
   في Lean، لا توقّعٌ مستقلّ (الشجرةُ في Lean وحدها).
٤. المدخلُ المعيب (ذرّةٌ مجهولة، ملفٌّ غائب) خروجٌ 2 بلا مخرج.

حدُّه: جداولُ الاختبار وحدها؛ والذرّاتُ أسماءُ شواهد لا معرفةٌ لغويّة. الطفرات P2399–P2407، جُرّبت في الجلسة 2027-01-01 بتجربةٍ سريعة (تطبيقُ الطفرة، ثمّ `lake build naqis Nizam.IktimalLuqta`، ثمّ هذا
الاختبار) — **لا بـ tahaqquq/tafrat_juz.py**، فالقاتلُ على CI قد يكون غيرَ ما هنا: البناءُ (مبرهنةٌ في Nizam/IktimalLuqta.lean) لـP2399–P2403،
وهذا الاختبار لـP2404 وP2405 وP2407 (١) وP2406 (٣).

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


def marji(dharrat, hayy, manfi, masarat):
    """القرارُ والبطاقاتُ من التعريف: مساراتُ الصيغة قوائمُ ذرّات."""
    hayy, manfi = set(hayy), set(manfi)
    if any(set(m) <= hayy for m in masarat):
        return "مصدَّقة", []
    naqs = [frozenset(m) - hayy for m in masarat if not ((set(m) - hayy) & manfi)]
    if not naqs:
        return "ممتنعة", []
    adna = [x for x in naqs if not any(y < x for y in naqs)]
    fard = []
    for x in adna:
        if x not in fard:
            fard.append(x)
    return "معلَّقة", fard


def jadwal(dharrat, hayy, siyagh):
    out = [f"atom\t{a}\tx" for a in dharrat] + ["live\t" + ",".join(hayy)]
    for n, ms in siyagh:
        for m in ms:
            out.append(f"formula\t{n}\t{','.join(m)}\t{n}")
    return "\n".join(out) + "\n"


def qira(out):
    ls = out.strip().split("\n")
    rows = [l.split("\t") for l in ls]
    return rows[:-2], rows[-2], rows[-1]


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
        s, a, i = qira(r.stdout)
        fahs(s == satrat, f"١ {args}: السطور {s} والمتوقَّع {satrat}")
        fahs(a == adad, f"١ {args}: العدّ {a} والمتوقَّع {adad}")
        # ٣. حارسُ تراجع
        fahs(i == ["istiqlal", "4", "1", "غير_مرفوع"], f"٣ {args}: الاستقلال {i}")

    # ٢. مرجعٌ غاشم على جداولَ عشوائيّة
    rng = random.Random(20270101)
    for t in range(40):
        n = rng.randint(2, 6)
        dh = [chr(ord("a") + k) for k in range(n)]
        hayy = [a for a in dh if rng.random() < 0.3]
        manfi = [a for a in dh if a not in hayy and rng.random() < 0.3]
        siyagh = []
        for k in range(rng.randint(1, 5)):
            ms = [sorted(rng.sample(dh, rng.randint(1, min(3, n)))) for _ in range(rng.randint(1, 3))]
            siyagh.append((f"F{k}", ms))
        r = shaghghil(jadwal(dh, hayy, siyagh), *[f"!{a}" for a in manfi])
        fahs(r.returncode == 0, f"٢ جدول {t}: خروج {r.returncode} {r.stderr[:200]}")
        if r.returncode != 0:
            continue
        s, a, _ = qira(r.stdout)
        idx = {x: k for k, x in enumerate(dh)}
        add = {"مصدَّقة": 0, "معلَّقة": 0, "ممتنعة": 0}
        for (nm, ms), row in zip(siyagh, s):
            q, bs = marji(dh, hayy, manfi, ms)
            add[q] += 1
            got = set() if row[2] == "-" else {frozenset(x.strip("{}").split(",")) for x in row[2].split("|")}
            fahs(row[0] == nm and row[1] == q and got == set(bs), f"٢ جدول {t} {nm}: {row} والمرجع {q} {sorted(map(sorted, bs))}")
        fahs(a == ["taghtiya", str(add["مصدَّقة"]), str(add["معلَّقة"]), str(add["ممتنعة"]), str(len(siyagh))], f"٢ جدول {t}: العدّ {a} والمرجع {add}")
        fahs(int(a[1]) + int(a[2]) + int(a[3]) == int(a[4]), f"٢ جدول {t}: القسمةُ ليست تامّة {a}")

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
