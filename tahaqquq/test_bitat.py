"""البتّاتُ واكتمالُ NAND وعقدُ التمثيل والإيصال (Nizam/Bitat.lean، Nizam/Nand.lean، Nizam/AqdTamthil.lean، Nizam/Iisal.lean؛
والأداة `bitat` من Qari/Bitat.lean). مواصفةُ المالك «slge.a116-formal/1.0» (2026-12-10).

ما يحسبه الطرفان (والأداةُ تحسب من النموذج: `bitat`، `minBitat7`، `Dal.fakk`، `Dal.n`، `shannon`، `dnf`، `hirasaKhaliya`):
١. الخليّة (§2 من المواصفة): المتوقَّعُ من صيغة المواصفة ‎e(c,h) = 4c + h‎ بقسمةٍ في بايثون (‎c = n // 4‎، ‎h = n % 4‎) وبتّاتٌ
   بـ`format(n, "07b")` (الأعلى أوّلًا)؛ و116–127 مرفوضةٌ (`minBitat7`)؛ و128 فما فوق «خارج»: حارسُ الأداة نفسِها، لا النموذج.
   وأمثلةٌ باليد: 0 ← 0000000، 5 ← 0000101 (حامل 1، حالة 1)، 115 ← 1110011 (حامل 28، حالة 3).
٢. العدد (§3): أمثلةُ المواصفة ‎[] ↦ 0، [0] ↦ 1، [0, 0] ↦ 117‎؛ وغيرُها بالصيغة ‎Σ (aᵢ+1)·116^(طول−1−i)‎ مكتوبةً هنا؛ والفكُّ يعيد
   الخلايا؛ وخليّةٌ 116 مرفوضة (خروج 2).
٣. NAND (§4): لجداولَ مولَّدةٍ ببذرةٍ ثابتة (عرضُها 0–4، وجداولُ الأصفار والآحاد) ولعرض 5 و8 و12:
   - الجدولُ الذي تطبعه الأداة تقييمُ Lean للتعبير (`Ibara.qayyim`) على التعيينات كلّها، ويُقارَن بالجدول المُدخَل.
   - والتقييمُ المستقلّ: التعبيرُ نفسُه بصيغةٍ بادئة (`ibara`؛ Shannon حتى عرض 8، وDNF حتى عرض 3) يحلّله الاختبارُ ويقيّمه في بايثون،
     المدخلُ 0 أعلى بتّ، فيطابق الجدولَ المُدخَل — لا يمرّ بـ`qayyim` ولا بـ`bitat`.
   - عددُ عُقَد Shannon ‎4·2^k − 4‎ (نصُّ المواصفة)، يُعدّ في بايثون على التعبير المطبوع أيضًا.
   - عددُ عُقَد DNF على عرض 0 و1 باليد من تعريفات Nand.lean (`hadd` فوق `thabit true`، و`fasl` فوق `thabit false`، و`la a = nand a a`) —
     وهو عدٌّ من التعريف لا مستقلٌّ عنه: «1» ← 3، «01» ← 9، «10» ← 13، «11» ← 31، و«00» ← 0. وعلى عرض 2 و3 لا توقّعَ مستقلٌّ للعدد:
     الفحصُ أنّ عددَ `nand` هو عددُ عُقَد تعبير `ibara` (اتّساقٌ بين مخرجين للأداة)؛ وعلى عرض 4 لا يُفحص العدد.
   - فوق عرض 4 لا يُحسب DNF؛ والمدخلُ الخاطئ (طولٌ ليس ‎2^k‎، حرفٌ غيرُ 0/1، عرضٌ فوق الحدّ، أمرٌ مجهول) خروجٌ 2.
٤. حارسُ الخليّة: 508 عقدة (‎4·2⁷ − 4‎)، وجدولُه على الأنماط الـ128 «1» إذا وفقط إذا كان النمطُ دون 116 (المواصفة §2)، بتقييم Lean
   وبتقييم بايثون للتعبير المطبوع.
٥. البرنامجُ بالأسباب (§6): البرنامجُ المبنيّ في Qari/Bitat.lean (`mithalB`) محسوبًا باليد من تعريفه — ‎0 ← tamm 2‎، و‎1 ← naqis zawji‎،
   و‎4 ← mahjub taqsim‎، وإسقاطُ السبب يوافق في الثلاث، والفجواتُ الساكنة «zawji». عرضٌ على مثالٍ مبنيّ، لا مجال.
٦. الإيصال (§7): الطلباتُ الخمسةُ المبنيّةُ في Qari/Bitat.lean محسوبةً باليد من تعريف `harisMithal` بترتيب الفحص: الشكلُ، ثمّ المعرفة،
   ثمّ القوانين، ثمّ النتيجة؛ والسلطةُ «tamthilFaqat» في كلّها (وهي بالنوع لا تكون غيرَها).

ما لا يفحصه: المبرهناتُ نفسُها (يفحصها البناءُ وAudit.lean)؛ ولا عددَ DNF مستقلًّا فوق عرض 1.
الطفراتُ وقاتلُها (tafrat_juz.py على d950a2c، وسجلُّه يطبع في رأسه أنّ MUDAA_DIR غيرُ معيَّن و.mudaa غائب؛ قُتلت 16 من 16): البناءُ يقتل
P1855–P1865 (Nizam/Bitat وNand وAqdTamthil وIisal)، وهذا الاختبارُ يقتل P1866–P1870 (الأداة) — وكانت P1723–P1738 حتى دمج main بعد #150، وأُعيد ترقيمُها لتصادم الأرقام مع طفرات الأوزان v21–v22 وdhakira هناك، وأسماؤها بلا الرقم كما كانت. وP1867 على حارس الأداة (128 «خارج») لا على
النموذج. وشُغّلت معها في التشغيل نفسِه طفراتُ ما يستورده Qari/Bitat القائمةُ قبله (28: Dal/Tamthil وDal/Adad وA116/Model وAql/Qaida وAql/Mawsua):
قاتلُها البناء، إلّا P425 فقاتلُها test_qawaid.py.
التشغيل: python3 -I tahaqquq/test_bitat.py
"""
import pathlib
import random
import subprocess
import sys

sys.setrecursionlimit(20000)

JADHR = pathlib.Path(__file__).resolve().parent.parent
BITAT = JADHR / ".lake" / "build" / "bin" / "bitat"

najah = 0
fashal = []


def tahaqqaq(shart, wasf):
    global najah
    if shart:
        najah += 1
    else:
        fashal.append(wasf)


def shaghghil(*args):
    p = subprocess.run([str(BITAT), *args], cwd=JADHR, capture_output=True, text=True, timeout=300)
    return p.returncode, p.stdout.splitlines()


def hallil(nass):
    """يحلّل `T`، `F`، `x<i>`، `N(أ,ب)` إلى شجرةٍ: ("T",) أو ("F",) أو ("x", i) أو ("N", أ, ب)."""
    pos = 0

    def ibara():
        nonlocal pos
        c = nass[pos]
        if c in "TF":
            pos += 1
            return (c,)
        if c == "x":
            j = pos + 1
            while j < len(nass) and nass[j].isdigit():
                j += 1
            i = int(nass[pos + 1:j])
            pos = j
            return ("x", i)
        if nass.startswith("N(", pos):
            pos += 2
            a = ibara()
            if nass[pos] != ",":
                raise ValueError(f"فاصلةٌ متوقَّعة عند {pos}")
            pos += 1
            b = ibara()
            if nass[pos] != ")":
                raise ValueError(f"قوسٌ متوقَّع عند {pos}")
            pos += 1
            return ("N", a, b)
        raise ValueError(f"حرفٌ غيرُ متوقَّع {c!r} عند {pos}")

    e = ibara()
    if pos != len(nass):
        raise ValueError("بقيّةٌ بعد التعبير")
    return e


def qayyim(e, x):
    if e[0] == "T":
        return True
    if e[0] == "F":
        return False
    if e[0] == "x":
        return x[e[1]]
    return not (qayyim(e[1], x) and qayyim(e[2], x))


def adadN(e):
    return 0 if e[0] != "N" else 1 + adadN(e[1]) + adadN(e[2])


def jadwal_py(e, k):
    """تقييمُ التعبير على التعيينات كلّها، والمدخلُ 0 أعلى بتّ في فهرس التعيين."""
    return "".join("1" if qayyim(e, [(i >> (k - 1 - j)) & 1 == 1 for j in range(k)]) else "0" for i in range(2 ** k))


def adad_yadawi(cells):
    n = 0
    for a in cells:
        n = 116 * n + a + 1
    return n


def main():
    if not BITAT.exists():
        print("فشل: الأداة bitat غيرُ مبنيّة")
        print("البتّات وNAND (bitat): 0/1")
        sys.exit(1)

    # ١ الخليّة
    nums = list(range(0, 131))
    code, out = shaghghil("khaliya", *map(str, nums))
    tahaqqaq(code == 0 and len(out) == len(nums), "١ عددُ أسطر الخليّة")
    for n, l in zip(nums, out):
        if n < 116:
            tahaqqaq(l == f"{n}\t{format(n, '07b')}\t{n // 4}\t{n % 4}\t{n}", f"١ الخليّة {n}: {l!r}")
        elif n < 128:
            tahaqqaq(l == f"{n}\tمرفوض", f"١ المرفوض {n}: {l!r}")
        else:
            tahaqqaq(l == f"{n}\tخارج", f"١ الخارج {n}: {l!r}")
    for n, mut in ((0, "0\t0000000\t0\t0\t0"), (5, "5\t0000101\t1\t1\t5"), (115, "115\t1110011\t28\t3\t115")):
        tahaqqaq(out[n] == mut, f"١ باليد {n}")

    # ٢ العدد
    for s, cells, mut in (("-", [], 0), ("0", [0], 1), ("0,0", [0, 0], 117)):
        code, out = shaghghil("adad", s)
        b = s if s != "-" else "-"
        tahaqqaq(code == 0 and out == [f"adad\t{mut}\tfakk\t{b}\tمطابق"], f"٢ مثالُ المواصفة {s}: {out!r}")
    rnd = random.Random(20261210)
    for _ in range(40):
        cells = [rnd.randrange(116) for _ in range(rnd.randrange(1, 6))]
        s = ",".join(map(str, cells))
        code, out = shaghghil("adad", s)
        tahaqqaq(code == 0 and out == [f"adad\t{adad_yadawi(cells)}\tfakk\t{s}\tمطابق"], f"٢ العدد {s}: {out!r}")
    code, _ = shaghghil("adad", "116")
    tahaqqaq(code == 2, "٢ خليّةٌ 116 مرفوضة")

    # ٣ NAND
    def jadwal(k):
        return "".join(rnd.choice("01") for _ in range(2 ** k))

    def ibara(*args):
        code, out = shaghghil("ibara", *args)
        if code != 0 or len(out) != 1:
            return None
        try:
            return hallil(out[0])
        except (ValueError, IndexError, RecursionError):
            return None

    jadawil = [(k, jadwal(k)) for k in range(0, 5) for _ in range(6)]
    jadawil += [(k, "0" * 2 ** k) for k in range(0, 5)] + [(k, "1" * 2 ** k) for k in range(0, 5)]
    for k, t in jadawil:
        code, out = shaghghil("nand", str(k), t)
        tot = 2 ** k
        ok = (code == 0 and len(out) == 2 and out[0] == f"shannon\t{4 * tot - 4}\t{t}"
              and out[1].startswith("dnf\t") and out[1].endswith(f"\t{t}"))
        tahaqqaq(ok, f"٣ nand {k} {t}: {out!r}")
        e = ibara("shannon", str(k), t)
        tahaqqaq(e is not None and jadwal_py(e, k) == t and adadN(e) == 4 * tot - 4,
                 f"٣ Shannon بتقييم بايثون {k} {t}")
        if k <= 3:
            e = ibara("dnf", str(k), t)
            ok = e is not None and jadwal_py(e, k) == t and len(out) == 2 and out[1].split("\t")[1] == str(adadN(e))
            tahaqqaq(ok, f"٣ DNF بتقييم بايثون {k} {t}")
    for k in (5, 8, 12):
        t = jadwal(k)
        code, out = shaghghil("nand", str(k), t)
        tot = 2 ** k
        tahaqqaq(code == 0 and out == [f"shannon\t{4 * tot - 4}\t{t}", "dnf\t-\tلم يُحسب: k أكبر من 4"],
                 f"٣ عرض {k}: {out[:1]!r}")
        if k <= 8:
            e = ibara("shannon", str(k), t)
            tahaqqaq(e is not None and jadwal_py(e, k) == t and adadN(e) == 4 * tot - 4, f"٣ Shannon بتقييم بايثون عرض {k}")
    for k, t, mut in ((0, "1", 3), (0, "0", 0), (1, "01", 9), (1, "10", 13), (1, "11", 31), (1, "00", 0)):
        code, out = shaghghil("nand", str(k), t)
        tahaqqaq(code == 0 and len(out) == 2 and out[1].split("\t")[1] == str(mut), f"٣ DNF باليد {t}: {out!r}")
    for args in (("nand", "2", "011"), ("nand", "1", "0x"), ("nand", "13", "0"), ("nand", "a", "0"),
                 ("ibara", "dnf", "4", "0" * 16), ("ibara", "shannon", "9", "0" * 512), ("ibara", "x", "1", "01")):
        code, _ = shaghghil(*args)
        tahaqqaq(code == 2, f"٣ المدخلُ الخاطئ {args[:3]}")

    # ٤ حارسُ الخليّة
    mut = "".join("1" if i < 116 else "0" for i in range(128))
    code, out = shaghghil("hirasa")
    tahaqqaq(code == 0 and out == [f"hirasa\t508\t{mut}"], f"٤ الحارس: {out!r}")
    e = ibara("hirasa")
    tahaqqaq(e is not None and jadwal_py(e, 7) == mut and adadN(e) == 508, "٤ الحارسُ بتقييم بايثون")

    # ٥ البرنامجُ بالأسباب
    code, out = shaghghil("barnamaj")
    mut = ["0\ttamm\t2\tisqat_mutabiq", "1\tnaqis\tzawji\tisqat_mutabiq", "4\tmahjub\ttaqsim\tisqat_mutabiq", "fajawat\tzawji"]
    tahaqqaq(code == 0 and out == mut, f"٥ البرنامج: {out!r}")

    # ٦ الإيصال
    code, out = shaghghil("iisal")
    mut = ["-\t1\thajb\tshape\t-\ttamthilFaqat",
           "x\t1\ttaliq\trepresentationGap\t-\ttamthilFaqat",
           "qaraa\t1\thajb\tlawInactive\t-\ttamthilFaqat",
           "kataba\t200\thajb\tnoResult\t-\ttamthilFaqat",
           "kataba\t5\tnajah\t-\t5\ttamthilFaqat"]
    tahaqqaq(code == 0 and out == mut, f"٦ الإيصال: {out!r}")

    for f in fashal:
        print("فشل:", f)
    print(f"البتّات وNAND (bitat): {najah}/{najah + len(fashal)}")
    sys.exit(1 if fashal else 0)


if __name__ == "__main__":
    main()
