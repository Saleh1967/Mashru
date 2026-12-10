"""البتّاتُ واكتمالُ NAND وعقدُ التمثيل والإيصال (Nizam/Bitat.lean، Nizam/Nand.lean، Nizam/AqdTamthil.lean، Nizam/Iisal.lean؛
والأداة `bitat` من Qari/Bitat.lean). مواصفةُ المالك «slge.a116-formal/1.0» (2026-12-10).

التوقّعاتُ مستقلّةٌ عن شيفرة Lean: من نصّ المواصفة أو بحسابٍ في بايثون بطريقٍ غيرِ طريق Lean.
١. الخليّة (§2 من المواصفة): كلُّ رقمٍ دون 116 بتّاتُه `format(n, "07b")` وحاملُه ‎n // 4‎ وحالتُه ‎n % 4‎ ويُستردّ؛ و116–127 مرفوضةٌ كلُّها،
   و128 فما فوق خارج. وأمثلةٌ باليد: 0 ← 0000000، 5 ← 0000101 (حامل 1، حالة 1)، 115 ← 1110011 (حامل 28، حالة 3).
٢. العدد (§3): أمثلةُ المواصفة ‎[] ↦ 0، [0] ↦ 1، [0, 0] ↦ 117‎؛ وغيرُها بالصيغة ‎Σ (aᵢ+1)·116^(طول−1−i)‎ مكتوبةً هنا؛ والفكُّ يعيد
   الخلايا؛ وخليّةٌ 116 مرفوضة (خروج 2).
٣. NAND (§4): لجداولَ مولَّدةٍ ببذرةٍ ثابتة، عرضُها 0–4، ولجدولين بعرض 5 و12: Shannon يطابق الجدولَ على التعيينات كلّها، وعددُ عُقَده
   ‎4·2^k − 4‎ (نصُّ المواصفة)؛ وDNF يطابقه حتى عرض 4، والمترجمان متّفقان؛ وفوق 4 لا يُحسب DNF. وعددُ عُقَد DNF على عرض 0 و1 باليد
   من التعريف (`hadd` فوق `thabit true`، و`fasl` فوق `thabit false`، و`la a = nand a a`): «1» ← 3، «01» ← 9، «10» ← 13، «11» ← 31، و«00» ← 0.
   والمدخلُ الخاطئ (طولٌ ليس ‎2^k‎، حرفٌ غيرُ 0/1، ‎k > 12‎) خروجٌ 2.
٤. حارسُ الخليّة: 508 عقدة (‎4·2⁷ − 4‎)، ويطابق `minBitat7` على الأنماط الـ128، ويقبل 116.
٥. البرنامجُ بالأسباب (§6): البرنامجُ في Qari/Bitat.lean (`mithalB`) محسوبًا باليد — ‎0 ← tamm 2‎، و‎1 ← naqis zawji‎، و‎4 ← mahjub taqsim‎،
   وإسقاطُ السبب يوافق في الثلاث، والفجواتُ الساكنة «zawji».
٦. الإيصال (§7): الطلباتُ الخمسةُ في Qari/Bitat.lean محسوبةً باليد بترتيب الفحص: الشكلُ، ثمّ المعرفة، ثمّ القوانين، ثمّ النتيجة؛ والسلطةُ
   «tamthilFaqat» في كلّها.

ما لا يفحصه: المبرهناتُ نفسُها (يفحصها البناءُ وAudit.lean)؛ وأمثلةُ ٥ و٦ مبنيّةٌ في الأداة لا مأخوذةٌ من مجال.
الطفراتُ وقاتلُها في CLAUDE.md وtafrat.json.
التشغيل: python3 -I tahaqquq/test_bitat.py
"""
import pathlib
import random
import subprocess
import sys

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
    p = subprocess.run([str(BITAT), *args], cwd=JADHR, capture_output=True, text=True, timeout=120)
    return p.returncode, p.stdout.splitlines()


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

    jadawil = [(k, jadwal(k)) for k in range(0, 5) for _ in range(6)]
    jadawil += [(k, "0" * 2 ** k) for k in range(0, 5)] + [(k, "1" * 2 ** k) for k in range(0, 5)]
    for k, t in jadawil:
        code, out = shaghghil("nand", str(k), t)
        tot = 2 ** k
        ok = (code == 0 and len(out) == 3 and out[0] == f"shannon\t{4 * tot - 4}\t{tot}/{tot}"
              and out[1].startswith("dnf\t") and out[1].endswith(f"\t{tot}/{tot}") and out[2] == f"ittifaq\t{tot}/{tot}")
        tahaqqaq(ok, f"٣ nand {k} {t}: {out!r}")
    for k in (5, 12):
        t = "".join(rnd.choice("01") for _ in range(2 ** k))
        code, out = shaghghil("nand", str(k), t)
        tot = 2 ** k
        tahaqqaq(code == 0 and out == [f"shannon\t{4 * tot - 4}\t{tot}/{tot}", "dnf\t-\tلم يُحسب: k أكبر من 4"],
                 f"٣ عرض {k}: {out!r}")
    for k, t, mut in ((0, "1", 3), (0, "0", 0), (1, "01", 9), (1, "10", 13), (1, "11", 31), (1, "00", 0)):
        code, out = shaghghil("nand", str(k), t)
        tahaqqaq(code == 0 and len(out) == 3 and out[1].split("\t")[1] == str(mut), f"٣ DNF باليد {t}: {out!r}")
    for args in (("nand", "2", "011"), ("nand", "1", "0x"), ("nand", "13", "0"), ("nand", "a", "0")):
        code, _ = shaghghil(*args)
        tahaqqaq(code == 2, f"٣ المدخلُ الخاطئ {args}")

    # ٤ حارسُ الخليّة
    code, out = shaghghil("hirasa")
    tahaqqaq(code == 0 and out == ["hirasa\t508\t128/128\t116"], f"٤ الحارس: {out!r}")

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
