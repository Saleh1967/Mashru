"""الثنائيُّ الواحد (Nizam/ThunaiWahid.lean، والأداة thunai؛ بوّابة الهدف h4: «كل باينري يحول الى معرفة محسوبة»).

يشغّل `thunai` على ثنائيّاتٍ مولَّدةٍ بمرمِّز UTF-8 في بايثون (مستقلٍّ عن `Nizam.IdaaTaghyir.thunai`)، ويفحص:
١. نصُّ كلّ ثنائيٍّ هو النصُّ الذي رُمِّز منه (رحلةٌ كاملة بين مرمِّز بايثون وفاكِّ Lean)، والثنائيُّ المطبوع هو المُدخَل بعينه.
٢. حكمُ القانون وحكمُ الإيداع وعددُ ما يودِعه الثنائيُّ، لجملٍ كتبها البنّاءُ بتوقّعها باليد (حارسُ تراجعٍ على مخرجٍ رآه، **لا توقّعٌ مستقلّ**:
   ما بُني على تعريف — كالكلمة التي تبدأ بساكن تُميت السلسلة، وما ليس بتّاتِ UTF-8 بلا نصّ — من قراءة البنّاء للقانون).
٣. خاصّتان من المبرهنات تُقرآن على المخرج: ما ليس «مقبولًا» لا يودِع شيئًا (`waqiaWahid_ghayr`)، والمقبولُ الذي يودِع إيداعُه غيرُ فارغ؛
   وبتّاتُ ما ليس نصًّا لا تودِع (`waqiaWahid_laNass`).
٤. المُدخَلُ الذي ليس ٠ و١ وحدهما يُردّ بخروج 2 ولا يُطبع شيءٌ قبله (ولو سبقه سطرٌ صحيح)، والملفُّ الفارغ والأسطرُ الفارغة بلا مخرج.
٥. لا حكمَ يكفي عن الإيداع ولا إيداعَ عن الحكم، على الأداة: «كَتَبَ زَيْدٌ» و«كَتَبَ زَيْدُنْ» مقبولتان كلتاهما ولا يودِع إلّا الأولى
   (`hukm_la_yakfi`)، و«زَيْدٌ» مقبولةٌ ولا حكمَ في إيداعها و«كَتَبَ بْ» مردودةٌ ولا حكمَ في إيداعها (`idaa_la_yakfi`).

الطفرات P2280–P2285 (Qari/Thunai.lean): كلُّها يقتلها هذا الاختبار بعد بناء الأداة (تجربةٌ سريعة: تطبيقُ الطفرة، `lake build thunai`، ثمّ هذا الاختبار —
**لا بـ tahaqquq/tafrat_juz.py**).

حدُّه: لا يفحص أنّ الحكمَ على الجملة صحيحٌ نحويًّا (الترخيصُ صوتيّ: انظر رأس Nizam/ThunaiWahid.lean)، ولا يفحص نصًّا غيرَ ما في القائمة.

التشغيل: python3 -I tahaqquq/test_thunai_wahid.py
"""
import pathlib
import subprocess
import sys
import tempfile

JADHR = pathlib.Path(__file__).resolve().parent.parent
ADAT = JADHR / ".lake" / "build" / "bin" / "thunai"

# (النصّ، حكمُ القانون، حكمُ الإيداع، عددُ ما يودِعه)
NUSUS = [
    ("كَتَبَ زَيْدٌ", "مقبول", "يودِع:مثبت:مضى", "2"),
    ("ذَهَبَ الْوَلَدُ", "مقبول", "يودِع:مثبت:مضى", "2"),
    ("ضَرَبَ زَيْدٌ عَمْرًا", "مقبول", "يودِع:مثبت:مضى", "3"),
    ("لَمْ يَكْتُبْ زَيْدٌ", "مقبول", "يودِع:منفي:مضى", "1"),
    ("هَلْ كَتَبَ زَيْدٌ", "مقبول", "لا_يودِع:استفهام", "0"),
    ("زَيْدٌ", "مقبول", "لا_حكم", "0"),
    ("مَا", "مقبول", "لا_حكم", "0"),
    ("كَتَبَ زَيْدُنْ", "مقبول", "لا_حكم", "0"),
    ("كَتَبَ بْ", "مردود:35", "لا_حكم", "0"),
    ("كَتَبَ زَيْدٌ بْ", "مردود:70", "لا_حكم", "0"),
    ("زَيْدْ كَتَبَ", "لا_خلايا:لا_توصل:1", "لا_حكم", "0"),
    ("ذَهَبَ الْوَلَدُ زَيْدْ كَتَبَ", "لا_خلايا:لا_توصل:3", "لا_حكم", "0"),
    ("كَتَبَ ٱ", "لا_خلايا:غير_مقروء", "لا_حكم", "0"),
    ("كتب زيد", "لا_خلايا:غير_مقروء", "لا_حكم", "0"),
    ("اِذْهَبْ", "لا_خلايا:غير_مقروء", "لا_حكم", "0"),
]
# ما ليس بتّاتِ نصٍّ في UTF-8: بايتٌ مستمرٌّ وحده، وبايتٌ أوّلُ بلا تتمّته، وبتّاتٌ ليست مضاعفَ ثمانية
LA_NASS = ["11111111", "10000000", "11011001", "110110", "1"]


def bitat(t):
    return "".join(f"{b:08b}" for b in t.encode("utf-8"))


def shaghghil(d, asatir):
    p = pathlib.Path(d) / "m.txt"
    p.write_text("".join(s + "\n" for s in asatir), encoding="utf-8")
    return subprocess.run([str(ADAT), str(p)], capture_output=True, text=True, timeout=600)


def main():
    if not ADAT.exists():
        print("الأداة thunai غير مبنيّة")
        return 1
    fashal, fuhus = [], 0

    def tahaqqaq(shart, wasf):
        nonlocal fuhus
        fuhus += 1
        if not shart:
            fashal.append(wasf)

    with tempfile.TemporaryDirectory() as d:
        r = shaghghil(d, [bitat(t) for t, *_ in NUSUS] + LA_NASS)
        tahaqqaq(r.returncode == 0, f"٠ خروج {r.returncode}: {r.stderr[-200:]}")
        sutur = [s.split("\t") for s in r.stdout.splitlines()]
        tahaqqaq(len(sutur) == len(NUSUS) + len(LA_NASS), f"٠ عددُ الأسطر {len(sutur)} لا {len(NUSUS) + len(LA_NASS)}")
        for (t, hukm, idaa, adad), s in zip(NUSUS, sutur):
            tahaqqaq(len(s) == 5, f"٠ «{t}»: حقولُ السطر {len(s)} لا 5")
            if len(s) != 5:
                continue
            tahaqqaq(s[0] == bitat(t), f"١ «{t}»: الثنائيُّ المطبوع غيرُ المُدخَل")
            tahaqqaq(s[1] == t, f"١ «{t}»: النصُّ المفكوك «{s[1]}»")
            tahaqqaq(tuple(s[2:]) == (hukm, idaa, adad), f"٢ «{t}»: المخرج {s[2:]} والمتوقَّع {[hukm, idaa, adad]}")
            tahaqqaq(hukm == "مقبول" or adad == "0", f"٣ «{t}»: غيرُ المقبول يودِع {adad}")
            tahaqqaq(not (hukm == "مقبول" and idaa.startswith("يودِع")) or int(adad) > 0, f"٣ «{t}»: المقبولُ الذي يودِع إيداعُه فارغ")
        for b, s in zip(LA_NASS, sutur[len(NUSUS):]):
            tahaqqaq(s == [b, "-", "لا_نص", "-", "0"], f"٣ «{b}»: المخرج {s}")
        # ٥: لا أحدُهما يغني عن الآخر
        m = {t: tuple(s[2:]) for (t, *_), s in zip(NUSUS, sutur) if len(s) == 5}
        tahaqqaq(m["كَتَبَ زَيْدٌ"][0] == m["كَتَبَ زَيْدُنْ"][0] == "مقبول" and m["كَتَبَ زَيْدٌ"][1] != m["كَتَبَ زَيْدُنْ"][1],
                 "٥ الحكمُ وحده يكفي للإيداع")
        tahaqqaq(m["زَيْدٌ"][1] == m["كَتَبَ بْ"][1] and m["زَيْدٌ"][0] != m["كَتَبَ بْ"][0], "٥ الإيداعُ وحده يكفي للحكم")
        # ٤: الردُّ والفراغ
        r = shaghghil(d, [bitat("كَتَبَ زَيْدٌ"), "0102"])
        tahaqqaq(r.returncode == 2 and r.stdout == "" and "0102" in r.stderr, f"٤ المُدخَلُ المعيب: خروج {r.returncode}، المخرج «{r.stdout[:40]}»")
        r = shaghghil(d, [bitat("كَتَبَ زَيْدٌ"), "abc"])
        tahaqqaq(r.returncode == 2 and r.stdout == "", f"٤ حروفٌ: خروج {r.returncode}، المخرج «{r.stdout[:40]}»")
        r = shaghghil(d, ["", "", ""])
        tahaqqaq(r.returncode == 0 and r.stdout == "", f"٤ أسطرٌ فارغة: خروج {r.returncode}، المخرج «{r.stdout[:40]}»")
        r = subprocess.run([str(ADAT)], capture_output=True, text=True, timeout=60)
        tahaqqaq(r.returncode == 2 and r.stdout == "", f"٤ بلا ملفّ: خروج {r.returncode}")
    for f in fashal:
        print("فشل:", f)
    print(f"test_thunai_wahid: {fuhus - len(fashal)}/{fuhus}")
    return 1 if fashal else 0


if __name__ == "__main__":
    sys.exit(main())
