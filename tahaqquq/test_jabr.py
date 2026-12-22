"""الجبرُ التدريجيُّ المرخَّص على طبقات SLGE (Nizam/JabrTadriji.lean والأداة jabr، Qari/Jabr.lean).

**وسمُ التوقّعات.** كتبها البنّاءُ باليد من ترميز `SLGE.Ladder` وقواعد اللغة أدناه، **بعد أن رأى مخرجَ الأداة** على هذه المُدخَلات في
الجلسة: فهي حارسُ تراجعٍ على مخرجٍ رآه البنّاء، لا توقّعٌ أعمى؛ واستقلالُها أنّها لا تُحسب بالشيفرة المفحوصة. والقطعةُ بنيةٌ لا ضابطَ
مجمَّدَ لها (عدُّها خارج البند 2أ قراءةُ البنّاء تنتظر إمضاءَ المالك).
- الخلايا من جدول المخارج (`Dal.kh?`؛ الخليّةُ أربعةُ أضعاف الحامل والحالة: فتحة 0، ضمّة 1، كسرة 2، سكون 3)، وهي مُدخَلٌ لا مفحوص.
- المقاطعُ بترميز `SLGE.Ladder` حسبتُها باليد: ‎(النوع، 3 × حاملِ الفاتح + حالتِه، المُغلِق، المُغلِق الثاني)‎، والنوعُ CV 0، CVV 1،
  CVC 2، CVVC 3، CVCC 4؛ ومُغلِقُ CVC وأوّلُ مُغلِقَي CVCC ينقص واحدًا إن جاوز حرفَ المدّ الذي يوافق الحركة (`unskip`: الألف 2،
  الواو 28، الياء 11).
- الخلايا يطابقها القارئ: `qari --khalaya` على الكلمات الستّ (و«مَنْ كَتَبَ بِنْتْ») يُخرج هذه الخلايا بعينها (مخرجٌ رآه البنّاء في الجلسة).
- الأحكامُ على الكلمات المقطَّعة من قواعد اللغة لا من الشيفرة: «كَتَبَ» و«قُلْتُ» و«قَالَ» و«مَنْ» كلماتٌ صحيحة؛ و«قَالْتُ» ممتنعة
  (ساكنان في الحشو بعد المدّ، وصوابُها «قُلْتُ»)؛ و«بِنْتْ» (CVCC) صحيحةٌ موقوفًا عليها، ولا تكون قبل كلمةٍ في الوصل.
- وأمّا «لا حكم … kalimaBilaTaqti» فتصميمُ الأداة لا قاعدةُ لغة: الألفُ بفتحة (8) والخليّةُ 116 لا يقطّعهما القارئ (`Dal.qatta`)، فلا
  تُبنى الكلمةُ وحدةً ولا الجملة. وآلةُ المالك تردّهما (δ 0 8 = 96، وδ 0 116 = 96)، و`thunaiya` تثبت ألّا «لا حكم» في طبقات الدالّ.
- عمودا الخانات والمقاطع «مرخَّص» في كلّ كلمةٍ قطّعها القارئ، لأنّ `Dal.qatta` لا يُخرج إلّا مقاطعَ صحيحةً بـ`AlifOK`: فهما يفحصان
  طباعةَ الأداة (موضعَ الحامل والحالة من الخليّة)، لا طبقةً تحكم.
- اللصقُ بحدود الطبقة حسبتُه باليد: أكبرُ حدٍّ لا يزيد على a، وأصغرُ حدٍّ لا يقلّ عن b، والصفرُ وL حدّان أبدًا؛ على a ≤ b ≤ L وحده
  (فرضُ مبرهنات اللصق)، وما سواه استعمالٌ خاطئ.

١. `jabr --khalaya` على تسعة مُدخَلات: الأسطرُ كلُّها بنصّها.
٢. `jabr --lasq` على خمسة مُدخَلات.
٣. الاستعمالُ الخاطئ يخرج 2 بلا مخرج: بلا كلمات، وخلايا ليست أعدادًا (ولو بعد كلمةٍ صحيحة)، ولصقٌ بوسيطٍ ليس عددًا، أو شاهدٍ
   a > b، أو b > L، ووضعٌ مجهول.
٤. الأداةُ في lakefile.toml، وفي `defaultTargets` فيبنيها `lake build` (وإلّا فحص الاختبارُ ثنائيًّا قديمًا أو غائبًا؛ وlakefile.toml خارج
   امتدادات الطفرات، فهذا الفحصُ بلا طفرة).

الطفرات (`tahaqquq/tafrat.json`) وقاتلُها من سجلّ `tafrat_juz.py` على cead8e5 (2026-12-22، 04:14–04:44 UTC؛ قُتلت 21 من 21):
P1760–P1769 وP1777 على الجبر قتلها `lake build` (Nizam/JabrTadriji.lean)، وP1770–P1776 وP1778–P1780 على الأداة قتلها هذا الاختبار.
التشغيل: python3 -I tahaqquq/test_jabr.py
"""
import pathlib
import subprocess
import sys

JADHR = pathlib.Path(__file__).resolve().parent.parent
BIN = JADHR / ".lake" / "build" / "bin" / "jabr"
najah, fashal = 0, []

M, N, U = "مرخَّص", "ممتنع", "لا حكم"
KATABA = "kalima\t{i}\t32,72,104\t(0,24,0,0) (0,54,0,0) (0,78,0,0)\t" + f"{M} {M} {M}\t{M} {M} {M}\t{M}"
BINT = "kalima\t{i}\t106,59,75\t(4,80,13,18)\t" + f"{M} {M} {M}\t{M}\t{M}"
MAN = "kalima\t{i}\t108,59\t(2,81,13,0)\t" + f"{M} {M}\t{M}\t{M}"

KHALAYA = [
    # «كَتَبَ»: ك 8، ت 18، ب 26، بالفتح كلُّها.
    (["32,72,104"], [KATABA.format(i=1), f"jumla\t{M}"]),
    # «قَالْتُ»: ق 7 بفتح، ألف 2 ساكنة (مدُّ الفتحة)، ل 13 ساكنة، ت 18 بضمّ.
    (["28,11,55,73"], [f"kalima\t1\t28,11,55,73\t(3,21,13,0) (0,55,0,0)\t{M} {M} {M} {M}\t{M} {M}\t{N}", f"jumla\t{N}"]),
    # «قُلْتُ»: ق بضمّ، ل ساكنة (13 دون الواو 28)، ت بضمّ.
    (["29,55,73"], [f"kalima\t1\t29,55,73\t(2,22,13,0) (0,55,0,0)\t{M} {M} {M}\t{M} {M}\t{M}", f"jumla\t{M}"]),
    # «قَالَ»: CVV ثمّ CV.
    (["28,11,52"], [f"kalima\t1\t28,11,52\t(1,21,0,0) (0,39,0,0)\t{M} {M} {M}\t{M} {M}\t{M}", f"jumla\t{M}"]),
    # «كَتَبَ بِنْتْ»: CVCC آخرَ الجملة موقوفًا عليها.
    (["32,72,104", "106,59,75"], [KATABA.format(i=1), BINT.format(i=2), f"jumla\t{M}"]),
    # «بِنْتْ كَتَبَ»: CVCC قبل كلمةٍ في الوصل.
    (["106,59,75", "32,72,104"], [BINT.format(i=1), KATABA.format(i=2), f"jumla\t{N}"]),
    # «مَنْ كَتَبَ بِنْتْ»: م 27 بفتح، ن 14 ساكنة؛ CVC قبل الحدّ، ثمّ CVCC آخرًا.
    (["108,59", "32,72,104", "106,59,75"], [MAN.format(i=1), KATABA.format(i=2), BINT.format(i=3), f"jumla\t{M}"]),
    # «كَتَبَ ا»: الألفُ بفتحة لا تُقطَّع، فلا تُبنى الجملةُ وحدةً.
    (["32,72,104", "8"], [KATABA.format(i=1), "kalima\t2\t8\tlaTaqti", f"jumla\t{U}\tkalimaBilaTaqti"]),
    # 116 حدُّ الكلمة لا حرف.
    (["116"], ["kalima\t1\t116\tlaTaqti", f"jumla\t{U}\tkalimaBilaTaqti"]),
]

LASQ = [
    # «ملجأ آمن»: الكلمتان ‎[0، 4)‎ و‎[5، 8)‎؛ الشاهدُ ‎[6، 8)‎ يُلصق بـ«آمن»، و‎[2، 7)‎ بالمركّب كلِّه.
    (["8", "6", "8", "4", "5"], "lasq\t5\t8"),
    (["8", "2", "7", "4", "5"], "lasq\t0\t8"),
    # لا حدَّ داخليّ.
    (["10", "0", "10"], "lasq\t0\t10"),
    # الشاهدُ على حدٍّ من الجهتين.
    (["10", "3", "3", "3"], "lasq\t3\t3"),
    # حدودٌ داخليّة لا تقع على طرفَي الشاهد.
    (["12", "5", "6", "2", "4", "9"], "lasq\t4\t9"),
]

KHATA = [
    ["--khalaya"], ["--khalaya", "3x"], ["--khalaya", "32,72,104", "3x"], [],
    ["--lasq", "8", "a", "8"], ["--lasq", "8", "7", "2", "4", "5"], ["--lasq", "5", "2", "9", "3"], ["--ghayr"],
]


def tahaqqaq(shart, wasf):
    global najah
    if shart:
        najah += 1
    else:
        fashal.append(wasf)


def shaghghil(*args):
    r = subprocess.run([str(BIN), *args], capture_output=True, text=True, timeout=600)
    return r.returncode, r.stdout


def main():
    if not BIN.exists():
        print(f"FAIL الأداة غير مبنيّة: {BIN} (lake build jabr)")
        sys.exit(1)
    for kalimat, mutawaqqa in KHALAYA:
        code, out = shaghghil("--khalaya", *kalimat)
        tahaqqaq(code == 0 and out.splitlines() == mutawaqqa,
                 f"١ jabr --khalaya {' '.join(kalimat)}: {out.splitlines()} لا {mutawaqqa}")
    for args, mutawaqqa in LASQ:
        code, out = shaghghil("--lasq", *args)
        tahaqqaq(code == 0 and out.splitlines() == [mutawaqqa], f"٢ jabr --lasq {' '.join(args)}: {out.splitlines()} لا {mutawaqqa}")
    for args in KHATA:
        code, out = shaghghil(*args)
        tahaqqaq(code == 2 and out == "", f"٣ jabr {' '.join(args)}: خرج {code} ومخرجُه {out!r}")
    lake = (JADHR / "lakefile.toml").read_text(encoding="utf-8")
    tahaqqaq('name = "jabr"' in lake and 'root = "Qari.Jabr"' in lake, "٤ الأداةُ jabr ليست في lakefile.toml")
    hadaf = [l for l in lake.splitlines() if l.startswith("defaultTargets")]
    tahaqqaq(len(hadaf) == 1 and '"jabr"' in hadaf[0], "٤ الأداةُ jabr ليست في defaultTargets، فلا يبنيها lake build ويُفحص ثنائيٌّ قديم")
    if fashal:
        print("\n".join("FAIL " + x for x in fashal))
        sys.exit(1)
    print(f"test_jabr: {najah} فحصًا نجح (تسعُ جملٍ وخمسةُ لصقٍ وثمانيةُ استعمالٍ خاطئ؛ حارسُ تراجعٍ على مخرجٍ رآه البنّاء)")


if __name__ == "__main__":
    main()
