"""جلبُ المودَعات المختومة (mudaat/jalb.py) وإعادةُ بناء جدولَي الجنس والمثال (scripts/bina_jadawil_rabt.py)، بلا شبكة.

**وسمُ التوقّعات.** من القاعدة في رأس jalb.py لا من مخرجه: لا يدخل المجلّدَ ملفٌّ إلّا وبصمتُه بصمتُه المختومة في mudaat/sijill.json.
١. مصدرٌ محلّيّ (`--mahalli`) بايتاتُه غيرُ المختومة (lisan.txt «x») ← «مرفوض» باسمه، ولا يُكتب الملفّ، والخروجُ 1.
٢. مصدرٌ غائب ← «غائب» باسمه، ولا يُكتب.
٣. ما أصولُه غائبة (luzum_mujam.tsv بلا lisan وmaqayis) ← «غائب» بأصوله، ولا يُكتب.
٤. jins.tsv وmithal.tsv يُبنيان، وبصمتاهما بصمتاهما المختومتان في السجلّ (تُقرأ هنا من السجلّ لا من الشفرة).
٥. ملفٌّ حاضرٌ بغير بصمته المختومة لا يُعدّ حاضرًا ويُستبدل بالمبنيّ.
٦. الرسالةُ الأخيرة تعدّ المرشَّحةَ الثمانية بأسمائها، ولا يُغيَّر السجلّ.
٧. إعادةُ المحاولة (`ijlib` بمحاولةٍ مصنوعة `marra` ونومٍ مسجَّل `nawm`، بلا شبكة): 503 مرّتين ثمّ نجاحٌ ← يُجلب بعد ثلاث محاولات
   ونومين 5 ثمّ 10 ثوانٍ؛ و503 ثلاثًا ← «تعذّر الجلب بعد 3 محاولة» ولا مؤقّتَ باقٍ؛ و404 ← محاولةٌ واحدة بلا نوم؛ وانقطاعٌ (curl 56) يُعاد؛
   و`abir` على الحالات الستّ والخروج 22 بغيرها.
الطفرات: P1640 (الجلبُ يكتب بلا مطابقة البصمة: ١)، P1641 (المبنيُّ يُكتب بغير بصمته المختومة: ٤)، P1926 (لا إعادةَ محاولة: ٧)،
P1927 (404 عابرٌ يُعاد: ٧)، P1928 (التراجعُ ثابتٌ لا يتضاعف: ٧).
التشغيل: python3 -I tahaqquq/test_jalb.py
"""
import hashlib
import json
import os
import pathlib
import subprocess
import sys
import tempfile

JADHR = pathlib.Path(__file__).resolve().parent.parent
najah, fashal = 0, []


def tahaqqaq(shart, wasf):
    global najah
    if shart:
        najah += 1
    else:
        fashal.append(wasf)


def iada():
    """٧: إعادةُ المحاولة في ijlib بمحاولةٍ مصنوعة، بلا شبكة. التوقّعاتُ من رأس jalb.py (MUHAWALAT = 5، TARAJU = 5 يتضاعف)."""
    sys.path.insert(0, str(JADHR / "mudaat"))
    import jalb
    tahaqqaq(jalb.MUHAWALAT == 5 and jalb.TARAJU == 5, "٧ الثوابتُ غيرُ المعلنة في الرأس")
    khamsa03 = "curl: (22) The requested URL returned error: 503"

    def masnu(ajwiba):
        sijill = []

        def marra(url, tmp):
            sijill.append(url)
            ramz, khata = ajwiba[len(sijill) - 1]
            if ramz == 0:
                open(tmp, "w").write("ok")
            return ramz, khata
        return marra, sijill

    with tempfile.TemporaryDirectory() as d:
        nawmat = []
        marra, sijill = masnu([(22, khamsa03), (22, khamsa03), (0, "")])
        tmp, sabab = jalb.ijlib("lisan.txt", d, None, marra=marra, nawm=nawmat.append)
        tahaqqaq(tmp is not None and sabab == "" and open(tmp).read() == "ok" and len(sijill) == 3 and nawmat == [5, 10],
                 f"٧ 503 مرّتين ثمّ نجاح: {len(sijill)} محاولة، نوم {nawmat}، {sabab}")
        tahaqqaq(sijill and all(u == jalb.URL["lisan.txt"] for u in sijill), "٧ الرابطُ المطلوب ليس رابطَ الملفّ")
        nawmat = []
        marra, sijill = masnu([(22, khamsa03)] * 5)
        tmp, sabab = jalb.ijlib("lisan.txt", d, None, marra=marra, nawm=nawmat.append)
        tahaqqaq(tmp is None and sabab.startswith("تعذّر الجلب بعد 5 محاولة") and "503" in sabab and len(sijill) == 5 and nawmat == [5, 10, 20, 40],
                 f"٧ 503 خمسًا: {sabab}، {len(sijill)}، {nawmat}")
        nawmat = []
        marra, sijill = masnu([(22, khamsa03)] * 3 + [(0, "")])
        tmp, sabab = jalb.ijlib("lisan.txt", d, None, marra=marra, nawm=nawmat.append)
        tahaqqaq(tmp is not None and len(sijill) == 4 and nawmat == [5, 10, 20], f"٧ 503 ثلاثًا ثمّ نجاح (كان يُردّ بثلاث): {len(sijill)}، {nawmat}")
        nawmat = []
        marra, sijill = masnu([(22, "curl: (22) The requested URL returned error: 404")] * 3)
        tmp, sabab = jalb.ijlib("lisan.txt", d, None, marra=marra, nawm=nawmat.append)
        tahaqqaq(tmp is None and sabab.startswith("تعذّر الجلب بعد 1 محاولة") and len(sijill) == 1 and nawmat == [],
                 f"٧ 404 لا يُعاد: {sabab}، {len(sijill)}، {nawmat}")
        nawmat = []
        marra, sijill = masnu([(56, "curl: (56) Recv failure: Connection reset by peer"), (0, "")])
        tmp, sabab = jalb.ijlib("lisan.txt", d, None, marra=marra, nawm=nawmat.append)
        tahaqqaq(tmp is not None and len(sijill) == 2 and nawmat == [5], f"٧ انقطاعٌ ثمّ نجاح: {len(sijill)}، {nawmat}")
        tahaqqaq(not [x for x in os.listdir(d) if x.startswith(".jalb_") and not os.path.exists(os.path.join(d, x))]
                 and len([x for x in os.listdir(d) if x.startswith(".jalb_")]) == 3, "٧ المؤقّتاتُ: يبقى المجلوبون الثلاثة وحدهم")
    for ramz, khata, mutawaqqa in ((22, "returned error: 408", True), (22, "returned error: 429", True), (22, "returned error: 500", True),
                                  (22, "returned error: 502", True), (22, "returned error: 504", True), (22, "returned error: 403", False),
                                  (22, "returned error: 410", False), (22, "", False), (7, "", True), (28, "", True), (35, "", True),
                                  (1, "", False), (0, "", False)):
        tahaqqaq(jalb.abir(ramz, khata) is mutawaqqa, f"٧ abir({ramz}, {khata!r}) ≠ {mutawaqqa}")


def main():
    sj = json.loads((JADHR / "mudaat/sijill.json").read_text(encoding="utf-8"))["sijill"]
    mk = {m["milaf"]: m["sha256"] for m in sj if m["hala"] == "مختوم"}
    murashshah = [m["milaf"] for m in sj if m["hala"] == "مرشح"]
    qabl = hashlib.sha256((JADHR / "mudaat/sijill.json").read_bytes()).hexdigest()
    with tempfile.TemporaryDirectory() as d, tempfile.TemporaryDirectory() as src:
        open(os.path.join(src, "lisan.txt"), "w").write("x")
        open(os.path.join(d, "jins.tsv"), "w").write("fasid\n")
        p = subprocess.run([sys.executable, "-I", str(JADHR / "mudaat/jalb.py"), d, "--mahalli", src],
                           capture_output=True, text=True, timeout=600)
        out = p.stdout
        tahaqqaq(p.returncode == 1, f"خروج {p.returncode} لا 1")
        tahaqqaq(any(l.startswith("مرفوض: lisan.txt") for l in out.splitlines()) and not os.path.exists(os.path.join(d, "lisan.txt")),
                 "١ lisan.txt بغير بصمته كُتب أو لم يُرفض")
        tahaqqaq(any(l.startswith("غائب: maqayis.txt") for l in out.splitlines()) and not os.path.exists(os.path.join(d, "maqayis.txt")),
                 "٢ maqayis.txt الغائب")
        tahaqqaq("غائب: luzum_mujam.tsv (أصولُه غائبة" in out and not os.path.exists(os.path.join(d, "luzum_mujam.tsv")),
                 "٣ luzum_mujam.tsv بلا أصوله")
        for f in ("jins.tsv", "mithal.tsv"):
            q = os.path.join(d, f)
            tahaqqaq(os.path.exists(q) and hashlib.sha256(open(q, "rb").read()).hexdigest() == mk[f], f"٤/٥ {f} غيرُ المختوم")
        # كانت ثمانيةً مرشَّحة، وخُتمت كلُّها بإذن المالك 2026-11-21 (13:57)؛ فلا مرشَّحَ يُذكر، والثمانيةُ في «غائبٌ بلا جلب» بأسمائها.
        tahaqqaq(murashshah == [] and "مرشَّحةٌ لا تُجلب" not in out, "٦ مرشَّحٌ باقٍ بعد الختم")
        tahaqqaq(all(f"غائبٌ بلا جلب: {f}" in out for f in ("hawass.tsv", "awwaliyyat.tsv", "azmina.tsv", "makan.tsv", "mirsat.tsv",
                                                         "isnad.tsv", "jisr_dal.tsv", "nisab_asnaf.tsv")),
                 "٦ب الثمانيةُ المختومة غائبةٌ بلا جلب")
        tahaqqaq(not [x for x in os.listdir(d) if x.startswith(".jalb_")], "مؤقّتٌ باقٍ في المجلّد")
    tahaqqaq(hashlib.sha256((JADHR / "mudaat/sijill.json").read_bytes()).hexdigest() == qabl, "٦ تغيّر السجلّ")
    iada()
    if fashal:
        print("\n".join("FAIL " + x for x in fashal))
        sys.exit(1)
    print(f"test_jalb: {najah} فحصًا نجح")


if __name__ == "__main__":
    main()
