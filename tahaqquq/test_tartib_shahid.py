"""ترتيبُ قوى الشاهد: `naqis --sadd` و`naqis --tafdil` (Nizam/TartibShahid.lean، Qari/Naqis.lean؛ طلبُ المالك 2027-01-02، 08:26 بتوقيت عمّان).

١. توقّعاتٌ باليد من التعريف (كتبها البنّاء بعد أن رأى مخرجَ الأداة على خمسٍ منها، فهي لتلك الخمس **حارسُ تراجع**؛ والباقي كُتب قبل تشغيله):
   الصلاحيةُ تُسقط الذاتيَّ والمشتقّ، والسدُّ بالمفتاح المعجميّ (العدد، الكلفة، العمق)، والتعادلُ تعليق، والسقفُ أضعفُ الشواهد، والمرتبة.
٢. مرجعٌ مستقلٌّ في بايثون على مدخلاتٍ عشوائيّة (بذرةٌ ثابتة): الحلولُ الصالحة، وأدناها بمقارنة الثلاثيّات (`min` على tuples)، والمتعادلون،
   والسقف، والمرتبة؛ وأزواجُ التفضيل بحلقتين.
٣. خواصُّ على المخرج: لا مردودَ في يسار زوج، ولا زوجَ وعكسُه، وتبديلُ درجات النموذج لا يغيّر الأزواج (ما تبرهنه `mardud_la_yufaddal`،
   `afdal_la_tanazur`، `ishara_la_tatbau_daraja`): اتّساقٌ لا توقّعٌ مستقلّ.
٤. المدخلُ المعيب خروجٌ 2 بلا مخرج.

الطفرات P2430–P2438: نتيجةُ تجربتها في رسالة الإيداع، ولا يُكتب قاتلُها هنا حتى تُشغَّل بـ tahaqquq/tafrat_juz.py.
التشغيل: python3 -I tahaqquq/test_tartib_shahid.py
"""
import pathlib
import random
import subprocess
import sys

JADHR = pathlib.Path(__file__).resolve().parent.parent
ADAT = JADHR / ".lake" / "build" / "bin" / "naqis"


def run(*a):
    return subprocess.run([str(ADAT), *a], capture_output=True, text=True, timeout=120)


def sh(w):
    return ".".join(str(x) for x in w)


def marji_sadd(muq, ataba, itimad, cands):
    salih = [(i, W) for i, W in enumerate(cands, 1) if all(w[0] != muq and w[1] == 0 for w in W)]
    if not salih:
        return ["sadd", "la_sadd", "-"], ["martaba", "رأي", "-"]
    key = lambda W: (len(W), sum(w[3] for w in W), max(w[4] for w in W))
    best = min(key(W) for _, W in salih)
    ties = [(i, W) for i, W in salih if key(W) == best]
    # الأداةُ ترقّم بمساواة المحتوى: كلُّ مرشَّحٍ يساوي حلًّا متعادلًا يُذكر رقمُه
    def arqam(ws):
        out = []
        for _, W in ws:
            for j, V in enumerate(cands, 1):
                if V == W and str(j) not in out:
                    out.append(str(j))
        return ",".join(out)
    if len(ties) == 1:
        W = ties[0][1]
        sq = min(w[2] for w in W)
        sq = min(sq, 6)
        return ["sadd", "wahid", arqam(ties)], ["martaba", "يقين" if ataba <= sq and itimad else "راجح", str(sq)]
    return ["sadd", "muallaq", arqam(ties)], ["martaba", "معلَّق", "-"]


def afdal(a, b):
    return a[0] == 1 and (b[0] == 0 or a[1] < b[1] or (a[1] == b[1] and a[2] < b[2]))


def main():
    fashal, adad = [], 0

    def fahs(ok, wasf):
        nonlocal adad
        adad += 1
        if not ok:
            fashal.append(wasf)

    if not ADAT.exists():
        print("الأداة naqis غير مبنيّة")
        return 1

    A, B, DH, MU = "1.0.5.2.1", "2.0.3.1.1", "9.0.6.0.0", "3.1.6.0.0"
    YAD = [
        (("9", "5", "1", DH, A, MU, B, A + "+" + B), "sadd\twahid\t4\nmartaba\tراجح\t3\n"),
        (("9", "5", "1", A), "sadd\twahid\t1\nmartaba\tيقين\t5\n"),
        (("9", "5", "1", A, A), "sadd\tmuallaq\t1,2\nmartaba\tمعلَّق\t-\n"),
        (("9", "5", "1", DH), "sadd\tla_sadd\t-\nmartaba\tرأي\t-\n"),
        (("9", "5", "0", A), "sadd\twahid\t1\nmartaba\tراجح\t5\n"),
        # كُتبت قبل التشغيل:
        (("9", "6", "1", A), "sadd\twahid\t1\nmartaba\tراجح\t5\n"),                       # العتبةُ فوق السقف
        (("1", "5", "1", A, B), "sadd\twahid\t2\nmartaba\tراجح\t3\n"),                    # المقترِحُ 1: A ذاتيّ
        (("9", "3", "1", A + "+" + B, B + "+" + A), "sadd\tmuallaq\t1,2\nmartaba\tمعلَّق\t-\n"),  # مفتاحٌ واحد بترتيبين
        (("9", "3", "1", A + "+" + B, "2.0.3.1.2"), "sadd\twahid\t2\nmartaba\tيقين\t3\n"),        # الأقلُّ عددًا يسبق ولو أعمق
        (("9", "3", "1", "1.0.4.5.1", "2.0.4.5.2"), "sadd\twahid\t1\nmartaba\tيقين\t4\n"),        # الكلفةُ واحدة والأقلُّ عمقًا
        (("9", "3", "1", "1.0.4.5.1", "2.0.4.4.9"), "sadd\twahid\t2\nmartaba\tيقين\t4\n"),        # الأقلُّ كلفةً يسبق ولو أعمق
        (("9", "3", "1", A + "+" + DH), "sadd\tla_sadd\t-\nmartaba\tرأي\t-\n"),                  # شاهدٌ ذاتيٌّ يُسقط الحلَّ كلَّه
        (("9", "3", "1", "1.0.9.0.0"), "sadd\twahid\t1\nmartaba\tيقين\t6\n"),                    # السقفُ لا يعلو 6
    ]
    for args, mutawaqqa in YAD:
        r = run("--sadd", *args)
        fahs(r.returncode == 0 and r.stdout == mutawaqqa, f"١ {args}: {r.stdout!r} والمتوقَّع {mutawaqqa!r}")
    r = run("--tafdil", "1.2.1.0", "1.3.1.5", "0.0.0.99")
    fahs(r.stdout == "1>2\n1>3\n2>3\nazwaj\t3\n", f"١ تفضيل: {r.stdout!r}")
    r = run("--tafdil", "1.2.1.0", "1.2.1.7")
    fahs(r.stdout == "azwaj\t0\n", f"١ تفضيل متساويان: {r.stdout!r}")
    r = run("--tafdil", "1.2.3.0", "1.2.1.0")
    fahs(r.stdout == "2>1\nazwaj\t1\n", f"١ تفضيل بالكلفة: {r.stdout!r}")

    rng = random.Random(20270102)
    for t in range(150):
        muq = rng.randint(0, 3)
        cands = [[(rng.randint(0, 3), 1 if rng.random() < 0.15 else 0, rng.randint(0, 7), rng.randint(0, 3), rng.randint(0, 3))
                  for _ in range(rng.randint(1, 3))] for _ in range(rng.randint(1, 5))]
        ataba, itimad = rng.randint(0, 7), rng.randint(0, 1)
        r = run("--sadd", str(muq), str(ataba), str(itimad), *["+".join(sh(w) for w in W) for W in cands])
        s, m = marji_sadd(muq, ataba, itimad, cands)
        fahs(r.returncode == 0 and r.stdout == "\t".join(s) + "\n" + "\t".join(m) + "\n", f"٢ سدّ {t}: {r.stdout!r} والمرجع {s} {m} على {muq} {ataba} {itimad} {cands}")
    for t in range(100):
        qs = [(rng.randint(0, 1), rng.randint(0, 3), rng.randint(0, 2), rng.randint(0, 9)) for _ in range(rng.randint(1, 6))]
        r = run("--tafdil", *[sh(q) for q in qs])
        mut = [f"{i+1}>{j+1}" for i, a in enumerate(qs) for j, b in enumerate(qs) if afdal(a, b)]
        ls = r.stdout.strip().split("\n")
        fahs(r.returncode == 0 and ls[:-1] == mut and ls[-1] == f"azwaj\t{len(mut)}", f"٢ تفضيل {t}: {ls} والمرجع {mut}")
        # ٣
        az = {tuple(x.split(">")) for x in ls[:-1]}
        fahs(all(qs[int(a) - 1][0] == 1 for a, _ in az), f"٣ تفضيل {t}: مردودٌ في اليسار")
        fahs(all((b, a) not in az for a, b in az), f"٣ تفضيل {t}: زوجٌ وعكسُه")
        r2 = run("--tafdil", *[sh((q[0], q[1], q[2], 9 - q[3])) for q in qs])
        fahs(r2.stdout == r.stdout, f"٣ تفضيل {t}: تغيّر بتبديل الدرجات")

    for args in (("--sadd", "9", "5", "2", A), ("--sadd", "9", "5", "1"), ("--sadd", "9", "5", "1", "1.0.5"), ("--sadd", "9", "5", "1", "1.2.5.0.0"),
                 ("--sadd", "x", "5", "1", A), ("--tafdil",), ("--tafdil", "2.0.0.0"), ("--tafdil", "1.0.0")):
        r = run(*args)
        fahs(r.returncode == 2 and r.stdout == "", f"٤ {args}: خروج {r.returncode} ومخرج {r.stdout!r}")

    for f in fashal[:12]:
        print("فشل:", f)
    print(f"test_tartib_shahid: {adad - len(fashal)}/{adad}")
    return 1 if fashal else 0


if __name__ == "__main__":
    sys.exit(main())
