"""البرهانُ الجامع بالتركيب (Nizam/Jami.lean، Dal/Thulathiyya.lean، Dal/TahsilIktimal.lean، Dal/WaqfJisr.lean، Dal/JumlaMawdi.lean،
والأداة `jabr --jami` في Qari/Jabr.lean).

**وسمُ التوقّعات.** الجملُ التسع وأسطرُ خلاياها (KALIMAT) رآها البنّاءُ في مخرج الأداة قبل كتابة هذا الاختبار، فهي حارسُ تراجعٍ على مخرجٍ
رآه البنّاء؛ وما سواها لا يُحسب بالشيفرة المفحوصة:
- **اللا-متغيّرُ** (`Dal.JumlaMawdi.Sahih`) يُعاد حسابُه هنا من تعريفه في `hawkama/البرهان_الجامع.md` §٣ على سطر SILSILA: كلُّ رمزٍ موسومٍ
  `k{i}.{j}` خليّتُه خليّةُ الكلمة i في موضعها j من سطر KALIMAT؛ و`hadd` 116؛ و`hamza` دون 3 والكلمةُ الأولى بهمزة وصل؛ و`t{i}.{j}` حركةُ
  الالتقاء (الكسرة) على حامل الخليّة (i، j). ولا يستعمل الفحصُ شفرةَ Lean ولا الأداةَ لحسابه.
- **الموضعُ وحكمُه** (سطر MAWDI) يُطابَقان بمرآة القانون في بايثون (`scripts/bina_hankel.py`: δ وتنعيمُ مور، وهي المرآةُ التي وُلّد بها
  `Nizam/HankelJadwal.lean`) على إسقاط سطر SILSILA: صنفُ `run 0` من المرآة، وقبولُه وقفًا. مطابَقٌ على المرآة لا على Lean.
- **الإطاراتُ وحكمُ الجملة** (سطر ITARAT) تُقابَل بمخرج `qari --itar` على الجمل نفسِها: اتّساقٌ بين مخرجَي برنامجين يستدعيان `Jisr.NassItar`
  نفسَه، لا توقّعٌ مستقلّ.
- **الخلايا** (سطر KALIMAT) تُقابَل بمخرج `qari --khalaya`: اتّساقٌ بين القارئين (كلاهما `Dal.QiraaTahsil.qiraa`).
- **الردُّ باسمه:** سطرٌ بلا «مفتاح⇥جملة» KHALAL، وكلمةٌ يردّها القارئ RAFD بسببها، والملفُّ الغائب خروجٌ بـ2 بلا مخرج.
- **المولِّد** `scripts/bina_thulathiyya.py --check` يعيد `Dal/ThulathiyyaShuhud.lean` بايتًا من المرآة نفسِها.

١. `jabr --jami` على الجمل التسع: السلسلةُ الموسومة تستوفي اللا-متغيّرَ، وموضعُها وحكمُها كما تحسبهما المرآة، وKALIMAT كما يطبعها `qari`،
   وITARAT وحكمُ الجملة كما يطبعهما `qari --itar`، وTAFSIR من صور `Nizam.Rabt.HukmTafsir` الثلاث.
٢. الردُّ باسمه.
٣. المولِّدُ يطابق.

الطفرات (`tahaqquq/tafrat.json`) وقاتلُ كلٍّ من سجلّ `tafrat_juz.py` (شجرةُ العمل على `f3c8bea` قبل الإيداع؛ ثلاثةُ تشغيلات بعد تنقية
المبنيّ بلا مصدر وتوليد tawzif.json):
- `lake build` (Nizam/Jami.lean): P1880–P1884 وP1901 (P1880–P1884 أُعيدت على الشجرة الأخيرة بعد إضافة `maqati_mughlaqa`).
- `lake build` (Dal/JumlaMawdi.lean): P1885–P1887؛ (Dal/Thulathiyya.lean): P1888؛ (Dal/TahsilIktimal.lean): P1889؛ (Dal/WaqfJisr.lean): P1890.
- هذا الاختبار: P1891–P1899 (Qari/Jabr.lean: أسماءُ الأصول، وقلبُ السلسلة في الموضع، وقلبُ حكم الوقف، وقلبُ الكلمات في حكم الجملة،
  وزيادةٌ في TAFSIR، والردُّ بلا سبب، والخروجُ بصفرٍ للملفّ الغائب) وP1900 (scripts/bina_thulathiyya.py: الوقفُ وصلًا في المولِّد، يقتلها ٣).
التشغيل: python3 -I tahaqquq/test_jami.py
"""
import os
import pathlib
import re
import subprocess
import sys
import tempfile

JADHR = pathlib.Path(__file__).resolve().parent.parent
BIN = JADHR / ".lake" / "build" / "bin" / "jabr"
QARI = JADHR / ".lake" / "build" / "bin" / "qari"
sys.path.insert(0, str(JADHR / "scripts"))
from bina_hankel import asnaf, jadwal, qanun  # noqa: E402

najah, fashal = 0, []

# الجملُ التسع: مفتاحٌ، وجملةٌ مشكولة، وحكمُ الوقف والخلل المتوقَّعان (من اللغة قبل التشغيل: «قَالْتُ» ساكنان بعد مدٍّ في الحشو فممتنعة)،
# وسطرُ TAFSIR كما رآه البنّاء في المخرج (حارسُ تراجع: «لا_قراءة» حيث لا قراءةَ بالعوامل — ومنه «فِي الدَّارِ» و«ضَرَبَ الْوَلَدُ أَبَا الْوَلَدِ»
# و«هَلْ الْوَلَدُ ذَاهِبٌ»، رصدٌ لا تثبيت —، و«واحد:n» بقراءةٍ واحدة).
JUMAL = [
    ("j1", "ذَهَبَ الْوَلَدُ", "وقف_مقبول", "بلا_خلل", "واحد:1"),
    ("j2", "كَتَبَ الْوَلَدُ كِتَابًا", "وقف_مقبول", "بلا_خلل", "واحد:1"),
    ("j3", "فِي الدَّارِ", "وقف_مقبول", "بلا_خلل", "لا_قراءة"),
    ("j4", "ذَهَبَ أَبُو الْوَلَدِ", "وقف_مقبول", "بلا_خلل", "واحد:1"),
    ("j5", "الْوَلَدُ ذَاهِبٌ", "وقف_مقبول", "بلا_خلل", "واحد:2"),
    ("j6", "ضَرَبَ الْوَلَدُ أَبَا الْوَلَدِ", "وقف_مقبول", "بلا_خلل", "لا_قراءة"),
    ("j7", "قَالْتُ", "وقف_مردود", "خلل", "لا_قراءة"),
    ("j8", "كَتَبَ وَلَدٌ", "وقف_مقبول", "بلا_خلل", "واحد:1"),
    # ساكنٌ آخرَ «هَلْ» وساكنٌ أوّلَ «الْوَلَدُ» بعد سقوط همزة الوصل: تحريكُ الالتقاء (هَلِ الْوَلَدُ)، فرمزٌ موسومٌ t.
    ("j9", "هَلْ الْوَلَدُ ذَاهِبٌ", "وقف_مقبول", "بلا_خلل", "لا_قراءة"),
]

RAMZ = re.compile(r"^(\d+):(k(\d+)\.(\d+)|hadd|hamza|t(\d+)\.(\d+))$")


def tahaqqaq(shart, wasf):
    global najah
    if shart:
        najah += 1
    else:
        fashal.append(wasf)


def shaghghil(bin_, *args):
    r = subprocess.run([str(bin_), *args], capture_output=True, text=True, timeout=600)
    return r.returncode, r.stdout


def kalimat_min_satr(s):
    """كلماتُ سطر KALIMAT: (الخلايا، وصل، أل) لكلّ كلمة."""
    out = []
    for w in s.split("|"):
        kh, wasl, al = w.split(";")
        out.append(([int(x) for x in kh.split(",")], wasl == "1", al == "1"))
    return out


def sahih(ws, ramz):
    """اللا-متغيّرُ من تعريفه: صدقُ أصل الرمز على كلمات الجملة."""
    m = RAMZ.match(ramz)
    if not m:
        return False
    a = int(m.group(1))
    if m.group(2) == "hadd":
        return a == 116
    if m.group(2) == "hamza":
        return a < 3 and len(ws) >= 1 and ws[0][1]
    if m.group(3) is not None:
        i, j = int(m.group(3)), int(m.group(4))
        return 1 <= i <= len(ws) and j < len(ws[i - 1][0]) and ws[i - 1][0][j] == a
    i, j = int(m.group(5)), int(m.group(6))
    return 1 <= i <= len(ws) and j < len(ws[i - 1][0]) and a == 4 * (ws[i - 1][0][j] // 4) + 2


def mirat():
    d, T = qanun()
    TJ = jadwal(T, 117)
    sinf, _, _, mablugh = asnaf(TJ, d["final_waqf"])
    return TJ, d["final_waqf"], sinf, mablugh


def run(TJ, u):
    q = 0
    for a in u:
        q = TJ[q][a] if a < 117 else 96
    return q


def main():
    for b in (BIN, QARI):
        if not b.exists():
            print(f"FAIL الأداة غير مبنيّة: {b} (lake build)")
            sys.exit(1)
    TJ, Fw, sinf, mablugh = mirat()
    tahaqqaq(mablugh == 83, f"المرآة: الأصنافُ المبلوغة {mablugh} لا 83")
    with tempfile.TemporaryDirectory() as td:
        milaf = os.path.join(td, "jumal.tsv")
        with open(milaf, "w", encoding="utf-8") as f:
            for k, s, _, _, _ in JUMAL:
                f.write(f"{k}\t{s}\n")
        code, out = shaghghil(BIN, "--jami", milaf)
        tahaqqaq(code == 0, f"١ jabr --jami خرج {code}")
        _, khalaya = shaghghil(QARI, "--khalaya", milaf)
        _, itar = shaghghil(QARI, "--itar", milaf)
        kh = {l.split("\t")[0]: l.split("\t") for l in khalaya.splitlines()}
        it = {l.split("\t")[0]: l.split("\t") for l in itar.splitlines()}
        sutur = {}
        for l in out.splitlines():
            p = l.split("\t")
            sutur.setdefault(p[0], {})[p[1]] = p[2:]
        for k, s, waqf, khalal, tafsir in JUMAL:
            r = sutur.get(k, {})
            tahaqqaq(set(r) == {"KALIMAT", "SILSILA", "MAWDI", "ITARAT", "TAFSIR"}, f"١ {k}: الأسطرُ {sorted(r)}")
            if set(r) != {"KALIMAT", "SILSILA", "MAWDI", "ITARAT", "TAFSIR"}:
                continue
            # KALIMAT كما يطبعها القارئ.
            tahaqqaq(kh.get(k, [None, None, None])[1:] == ["QABUL", r["KALIMAT"][0]],
                     f"١ {k}: KALIMAT {r['KALIMAT'][0]} وقارئُ --khalaya {kh.get(k)}")
            ws = kalimat_min_satr(r["KALIMAT"][0])
            # اللا-متغيّر على كلّ رمز.
            rumuz = r["SILSILA"][0].split(" ") if r["SILSILA"][0] else []
            tahaqqaq(len(rumuz) > 0 and all(sahih(ws, x) for x in rumuz), f"١ {k}: رمزٌ لا يصدق أصلُه في {rumuz}")
            tahaqqaq(r["SILSILA"][1] == khalal, f"١ {k}: الخلل {r['SILSILA'][1]} لا {khalal}")
            # الموضعُ وحكمُه بالمرآة.
            s_cells = [int(RAMZ.match(x).group(1)) for x in rumuz if RAMZ.match(x)]
            q = run(TJ, s_cells)
            tahaqqaq(r["MAWDI"][0] == str(sinf[q]) and int(r["MAWDI"][0]) < 83,
                     f"١ {k}: الموضع {r['MAWDI'][0]} والمرآة {sinf[q]}")
            tahaqqaq(r["MAWDI"][1] == ("وقف_مقبول" if Fw[q] else "وقف_مردود") and r["MAWDI"][1] == waqf,
                     f"١ {k}: حكمُ الوقف {r['MAWDI'][1]} والمرآة {Fw[q]} والمتوقَّع {waqf}")
            # الإطاراتُ وحكمُ الجملة كما يطبعهما qari --itar (اتّساقٌ بين برنامجين).
            qi = it.get(k, [None, None, None])
            itarat_q = qi[2] if qi[1] != "لا_حكم" else ""
            tahaqqaq(r["ITARAT"][1] == qi[1] and r["ITARAT"][0].replace(":", ": ") == itarat_q,
                     f"١ {k}: ITARAT {r['ITARAT']} وqari --itar {qi}")
            tahaqqaq(re.fullmatch(r"لا_قراءة|واحد:\d+|مختلف:\d+/\d+", r["TAFSIR"][0]) is not None and r["TAFSIR"][0] == tafsir,
                     f"١ {k}: TAFSIR {r['TAFSIR'][0]} والمتوقَّع {tafsir}")
        # ٢. الردُّ باسمه.
        bad = os.path.join(td, "bad.tsv")
        with open(bad, "w", encoding="utf-8") as f:
            f.write("سطرٌ بلا مفتاح\nx1\tقَالَ ا\n")
        code, out = shaghghil(BIN, "--jami", bad)
        lines = out.splitlines()
        tahaqqaq(code == 0 and len(lines) == 2 and lines[0].split("\t")[1] == "KHALAL" and lines[1].startswith("x1\tRAFD\t«ا»"),
                 f"٢ الردُّ باسمه: {code} {lines}")
        code, out = shaghghil(BIN, "--jami", os.path.join(td, "ghaib.tsv"))
        tahaqqaq(code == 2 and out == "", f"٢ الملفُّ الغائب: خرج {code} ومخرجُه {out!r}")
    # ٣. المولِّد.
    r = subprocess.run([sys.executable, "-I", str(JADHR / "scripts" / "bina_thulathiyya.py"), "--check"],
                       capture_output=True, text=True, timeout=1200)
    tahaqqaq(r.returncode == 0 and r.stdout.strip() == "مطابق", f"٣ bina_thulathiyya.py --check: {r.returncode} {r.stdout.strip()!r}")
    if fashal:
        print("\n".join("FAIL " + x for x in fashal))
        sys.exit(1)
    print(f"test_jami: {najah} فحصًا نجح (تسعُ جملٍ: اللا-متغيّرُ من تعريفه، والموضعُ بالمرآة، والخلايا والإطاراتُ بالقارئ؛ والردُّ باسمه؛ والمولِّد)")


if __name__ == "__main__":
    main()
