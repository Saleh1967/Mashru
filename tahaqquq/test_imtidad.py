"""سلّمُ الامتدادات وحدودُ أصول الأفعال وحدودُ أصناف الأدوات على الأداة `imtidad` (Qari/Imtidad.lean؛ وحدتا Jisr/SullamImtidad.lean وJisr/IkhtibarMabni.lean).

تشغّل `imtidad` وتقابل مخرجَها بقراءةٍ **مستقلّةٍ من نصوص Lean** بالبايثون (لا بحسابٍ في Lean):
١. السلّم: ترتيبُ `allSp`، و`rk` و`needs` لكلّ امتداد، تُقرأ أسطرُها من `Jisr/SullamImtidad.lean` نصًّا؛ وما يُطبع يطابقها سطرًا سطرًا.
٢. أصولُ الأفعال: صفوفُ `Jisr/AwzanJadwal.lean` (`⟨رقم، باب، أصول، شكل، …⟩`) تُعدّ بالأصول في أبواب الأفعال (20 فما فوق) وفي غيرها، ويطابقها المطبوع؛ والجدولُ كلُّه 682 صفًّا.
٣. حدودُ الأصناف: صفوفُ `Jisr/AdawatJadwal.lean` تُعدّ لكلّ صنفٍ أطولَ صفٍّ بخلاياه وعددَه وعددَ ما فوق أربع؛ وأسماءُ الأصناف من `def asnaf` فيه.
٤. توقّعاتٌ كتبها البنّاءُ باليد (حارسُ تراجعٍ لا قراءةٌ مستقلّة): حدودُ الأصناف الثمانية [6,7,5,5,2,4,5,4]، وتسعةُ صفوفٍ خماسيّةِ الأصول كلُّها خارج أبواب الأفعال، وثمانيةٌ وثلاثون صفًّا فوق أربع خلايا، وهي ما تثبته `hadd_sinf` و`khumasi_asma` و`fawq_arba` على الشاهد.
٥. وسيطٌ زائدٌ يُردّ بخروج 2 ولا يُطبع شيءٌ على المخرج.

الطفرات P2300–P2307 (Qari/Imtidad.lean): يقتلها هذا الاختبار بعد بناء الأداة (تجربةٌ سريعة: تطبيقُ الطفرة، `lake build imtidad`، ثمّ الاختبار؛ **لا بـ tahaqquq/tafrat_juz.py**).

حدُّه: يفحص أنّ الأداة تطبع ما في الجدولين وتعريفاتِ السلّم، لا أنّ تعيين الرتب واللوازم صحيحٌ لغةً (تعيينُ البنّاء ينتظر إمضاءَ المالك)؛ ولا يُفحص ما في الوحدتين من مبرهناتٍ (يحكم بها `lake build` و`Audit.lean`).

التشغيل: python3 -I tahaqquq/test_imtidad.py
"""
import pathlib
import re
import subprocess
import sys

JADHR = pathlib.Path(__file__).resolve().parent.parent
ADAT = JADHR / ".lake" / "build" / "bin" / "imtidad"


def qara(p):
    return (JADHR / p).read_text(encoding="utf-8")


def sullam_min_nass():
    t = qara("Jisr/SullamImtidad.lean")
    m = re.search(r"def allSp : List Sp :=\s*\[(.*?)\]", t, re.S)
    ordr = re.findall(r"\.(\w+)", m.group(1))
    # rk: عدّةُ «| .x => n» في السطر الواحد
    rk = {}
    for blk in re.search(r"def rk : Sp → Nat\n(.*?)\n\n", t, re.S).group(1).split("\n"):
        for a, b in re.findall(r"\.(\w+) => (\d+)", blk):
            rk[a] = int(b)
    nd = re.search(r"def needs : Sp → List \(List Sp\)\n(.*?)\n\ndef rk", t, re.S).group(1)
    needs = {}
    for a, rest in re.findall(r"\| \.(\w+) => ((?:.|\n)*?)(?=\n  \| \.|\Z)", nd):
        alts = re.findall(r"\[((?:\.\w+(?:, )?)*)\]", rest.strip()[1:-1])
        needs[a] = ["-" if not x else ",".join(re.findall(r"\.(\w+)", x)) for x in alts]
    return ordr, rk, needs


def awzan_min_nass():
    t = qara("Jisr/AwzanJadwal.lean")
    return [tuple(map(int, r)) for r in re.findall(r"^\s*⟨(\d+), (\d+), (\d+), (\d+), \[", t, re.M)]


def adawat_min_nass():
    t = qara("Jisr/AdawatJadwal.lean")
    asnaf = re.findall(r'"([^"]+)"', re.search(r"def asnaf : List String := \[(.*?)\]", t, re.S).group(1))
    sufuf = []
    for r in re.findall(r'^\s*⟨(\d+), "[^"]*", (\d+), "[^"]*", "[^"]*", \[([\d, ]*)\]⟩', t, re.M):
        sufuf.append((int(r[1]), len([x for x in r[2].split(",") if x.strip()])))
    return asnaf, sufuf


def shaghghil(*wasait):
    return subprocess.run([str(ADAT), *wasait], capture_output=True, text=True, timeout=600)


def main():
    fails, n = [], 0

    def tahaqqaq(shart, msg):
        nonlocal n
        n += 1
        if not shart:
            fails.append(msg)

    if not ADAT.exists():
        print(f"FAIL: الأداةُ غيرُ مبنيّة ({ADAT}) — lake build imtidad")
        return 1
    r = shaghghil()
    tahaqqaq(r.returncode == 0 and r.stderr == "", f"خروجٌ {r.returncode} ومخرجُ الخطأ {r.stderr[:80]!r}")
    asatir = [l.split("\t") for l in r.stdout.split("\n") if l]
    salla = [a for a in asatir if a[0] == "سلّم"]
    usul = [a for a in asatir if a[0] == "أصول"]
    sinf = [a for a in asatir if a[0] == "صنف"]
    tahaqqaq(len(salla) + len(usul) + len(sinf) == len(asatir), "أسطرٌ ليست من الأنواع الثلاثة")
    # ١ السلّم
    ordr, rk, needs = sullam_min_nass()
    tahaqqaq(len(ordr) == 17 and set(ordr) == set(rk) == set(needs), f"قراءةُ السلّم من المصدر: {len(ordr)} {len(rk)} {len(needs)}")
    tahaqqaq(len(salla) == len(ordr), f"عددُ أسطر السلّم {len(salla)} لا {len(ordr)}")
    for i, (a, nm) in enumerate(zip(salla, ordr)):
        tahaqqaq(a[1:4] == [str(i), nm, str(rk.get(nm))], f"سلّم {i}: {a[1:4]} ≠ {[str(i), nm, str(rk.get(nm))]}")
        tahaqqaq(len(a) == 5 and a[4] == "|".join(needs.get(nm, ["؟"])), f"لوازمُ {nm}: {a[4:]} ≠ {needs.get(nm)}")
    # ٢ الأصول
    saff = awzan_min_nass()
    tahaqqaq(len(saff) == 682, f"صفوفُ جدول الأوزان {len(saff)}")
    tahaqqaq([a[1] for a in usul] == [str(k) for k in range(8)], "أعدادُ الأصول المطبوعة ليست 0..7")
    for a in usul:
        k = int(a[1])
        fil = sum(1 for s in saff if s[1] >= 20 and s[2] == k)
        gh = sum(1 for s in saff if s[1] < 20 and s[2] == k)
        tahaqqaq(a[2:] == [str(fil), str(gh)], f"أصول {k}: {a[2:]} ≠ {[str(fil), str(gh)]}")
    # ٣ الأصناف
    asnaf, sufuf = adawat_min_nass()
    tahaqqaq(len(sufuf) == 271 and len(asnaf) == 8, f"قراءةُ جدول الأدوات {len(sufuf)} {len(asnaf)}")
    tahaqqaq(len(sinf) == 8, f"أسطرُ الأصناف {len(sinf)}")
    for a in sinf:
        s = int(a[1])
        kh = [c for (sn, c) in sufuf if sn == s]
        tmn = [str(s), asnaf[s], str(max(kh, default=0)), str(len(kh)), str(sum(1 for c in kh if c > 4))]
        tahaqqaq(a[1:] == tmn, f"صنف {s}: {a[1:]} ≠ {tmn}")
    # ٤ توقّعات باليد
    tahaqqaq([a[3] for a in sinf] == ["6", "7", "5", "5", "2", "4", "5", "4"], "حدودُ الأصناف الثمانية باليد")
    tahaqqaq(usul[5][2:] == ["0", "9"], f"الخماسيّ: {usul[5][2:]} لا (0 أفعال، 9 غيرها)")
    tahaqqaq(sum(int(a[5]) for a in sinf) == 38, "ثمانيةٌ وثلاثون صفًّا فوق أربع خلايا")
    # ٥ وسيط زائد
    r2 = shaghghil("x")
    tahaqqaq(r2.returncode == 2 and r2.stdout == "", f"وسيطٌ زائد: خروج {r2.returncode} ومخرج {r2.stdout[:40]!r}")
    if fails:
        print(f"FAIL {len(fails)} من {n}:")
        for f in fails[:25]:
            print(" -", f)
        return 1
    print(f"OK {n} فحصًا")
    return 0


if __name__ == "__main__":
    sys.exit(main())
