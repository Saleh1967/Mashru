"""مصفوفةُ هانكل المرخَّصة (Nizam/Hankel.lean، والأداة hankel في Qari/Hankel.lean، و`scripts/hankel.py`).

**وسمُ التوقّعات.** كتبها البنّاءُ باليد **بعد أن رأى مخرجَ الأداة** في الجلسة: حارسُ تراجعٍ على مخرجٍ رآه البنّاء، واستقلالُها أنّها لا
تُحسب بالشيفرة المفحوصة. (القطعةُ بنيةٌ على آلة القانون لا حكمٌ من مصدر؛ عدُّها خارج البند 2أ قراءةُ البنّاء تنتظر إمضاءَ المالك.)
- أحكامُ الكلمات من قواعد اللغة وخلاياها من `tahaqquq/test_jabr.py` (الخليّةُ أربعةُ أضعاف الحامل والحالة): «كَتَبَ» و«قُلْتُ» و«مَنْ»
  صحيحةٌ وقفًا ووصلًا؛ و«بِنْتْ» (ساكنان آخرًا) صحيحةٌ موقوفًا عليها لا في الوصل؛ و«قَالْتُ» (ساكنٌ بعد المدّ في الحشو) مردودة؛
  والكلمةُ الفارغة والألفُ المبدوءُ بها والحدُّ في لغة الكلمة مردودة؛ وحاملان مختلفان من المخرج الأوّل متجاوران (0 ساكنًا ثمّ 1)
  مردودان، و0 ساكنًا ثمّ حاملٌ من مخرجٍ آخر (3) مقبول. وفي الجملة: «مَنْ كَتَبَ» و«كَتَبَ بِنْتْ» مقبولتان و«بِنْتْ كَتَبَ» مردودة.
- الأصناف: «كَتَبَ» وخانةُ الفتحة وحدها بعد متحرّكٍ مفتوح، فصنفُهما واحد؛ و«قُلْتُ» (بعد ضمّة) صنفٌ آخر: الألفُ الساكنة تلي
  الفتحةَ ولا تلي الضمّة.
- أعدادُ المبلوغ 55 و54 و83 هي أعدادُ `adad_waqf` و`adad_wasl` و`adad_jumla` المبرهنة؛ وعدّها البنّاءُ قبلها بتصغيرٍ مستقلّ في الجلسة.
- عددُ البوادئ باليد: كلماتُ الجدول N، وكلٌّ منها مزيدًا عليه رمزٌ من A، وكلُّ كلمةٍ غيرِ فارغةٍ منها مزيدةٌ من أخرى (مغلقةٌ بالبادئة):
  N + N·A − (N − 1)؛ للكلمة 55 + 6380 − 54 = 6381.

١. `hankel jadwal`: عددُ المبلوغ وعددُ الكلمات لكلّ لغة، والكلماتُ مغلقةٌ بالبادئة، ولواحقُ الفصل غيرُ فارغة العدد.
٢. `hankel hukm`: القبولُ والأصناف على الكلمات أعلاه.
٣. الاستعمالُ الخاطئ يخرج 2.
٤. `qarin` على صناديق: (أ) مرآةُ القانون «مطابق» بلا خلاف في اللغات الثلاث — وهو أيضًا مقابلةُ مرآة بايثون لـδ بثنائيّ Lean على خانات
   المصفوفة؛ (ب) القانونُ بلا تجاور «مخالف» بدمجٍ ناقص، وأوّلُ خلافه «0 ساكنًا ثمّ 1»؛ (ج) القانونُ وزوجيّةُ عدد خانة الكاف المفتوحة
   (32): فصلٌ زائد؛ (د) صندوقٌ يمتنع عمّا طال: «لا حكم». وكلُّ شاهدٍ في (ب) و(ج) يُعاد سؤالُه: حكمُ الصندوق عليه غيرُ حكم ثنائيّ Lean.
٤هـ. `hankel tamayuz` (Nizam/Tamayuz.lean): «كَتَبَ» و«كُتِبَ» لا يتمايزان بصفّ القانون ولا بالحوامل (آخرُهما مفتوح، وحواملُهما ك ت ب)
   ويفرّق بينهما ضمُّ الأوّل؛ و«أَخْرَجَ» و«يَخْرُجُ» يتمايزان بالصفّ (آخرُ الأولى مفتوحٌ والثانية مضموم) وبالحوامل وكلاهما مقبول؛ و«0» و«4»
   لا يتمايزان بالصفّ ويتمايزان بعد «0 ساكنًا» (التجاور)؛ و«كَتَبَ» و«قُلْتُ» يتمايزان في الثلاثة. والخلايا باليد من جدول المخارج.
٥. `scripts/bina_hankel.py --check`: الجدولُ المودَع مخرجُ المولِّد.
٦. الأداةُ في lakefile.toml وفي `defaultTargets` (بلا طفرة: lakefile.toml خارج امتدادات الطفرات).

الطفرات (`tahaqquq/tafrat.json`) وقاتلُها من سجلَّي `tafrat_juz.py` على ad090891 (2026-12-23؛ تشغيلان، قُتلت 18 من 18: الأوّلُ أُوقف بمهلته
بعد ثماني، والثاني العشرُ الباقية): P1847–P1854 (كانت P1781–P1788 حتى دمج main بعد #155، وأُعيد ترقيمُها لتصادم الأرقام مع طفرات v23 هناك؛ أسماؤها بلا الرقم كما كانت) قتلها `lake build` (Nizam/Hankel.lean)، وP1789–P1798 قتلها هذا الاختبار.
وP1799–P1805 (Nizam/Tamayuz.lean وأمرُ tamayuz) على 87113278: قُتلت 7 من 7 — P1799–P1803 بـ`lake build` (Nizam/Tamayuz.lean)، وP1804–P1805 بهذا الاختبار.
التشغيل: python3 -I tahaqquq/test_hankel.py
"""
import pathlib
import subprocess
import sys

JADHR = pathlib.Path(__file__).resolve().parent.parent
BIN = JADHR / ".lake" / "build" / "bin" / "hankel"
sys.path.insert(0, str(JADHR / "scripts"))
import hankel as H  # noqa: E402

najah, fashal = 0, []


def fahs(ism, shart, tafsil=""):
    global najah
    if shart:
        najah += 1
    else:
        fashal.append(f"{ism}: {tafsil}")


def shaghghil(args, madkhal=""):
    r = subprocess.run([str(BIN)] + args, input=madkhal, capture_output=True, text=True)
    return r.returncode, r.stdout


# ١
MABLUGH = {"W": 55, "L": 54, "J": 83}
for x, n in MABLUGH.items():
    m, K, S = H.jadwal(x, str(BIN))
    fahs(f"١ mablugh {x}", m == n and len(K) == n, f"{m} {len(K)}")
    kset = {tuple(k) for k in K}
    fahs(f"١ بادئة {x}", len(kset) == n and all(tuple(k[:-1]) in kset for k in K if k), "ليست مغلقةً بالبادئة")
    fahs(f"١ لواحق {x}", 0 < len(S) < n and [] in S, str(len(S)))

# ٢
KATABA, QALTU, QULTU, BINT, MAN = [32, 72, 104], [28, 11, 55, 73], [29, 55, 73], [106, 59, 75], [108, 59]
HUKM = {
    "W": [(KATABA, True), (QALTU, False), (QULTU, True), (BINT, True), (MAN, True), ([], False), ([8], False),
          ([116], False), (KATABA + [116], False), ([0, 3, 4], False), ([0, 3, 12], True)],
    "L": [(KATABA, True), (QALTU, False), (QULTU, True), (BINT, False), (MAN, True), ([], False), ([0, 3, 4], False)],
    "J": [(KATABA, True), (MAN + [116] + KATABA, True), (KATABA + [116] + BINT, True), (BINT + [116] + KATABA, False),
          ([116], False), (BINT, True)],
}
for x, hs in HUKM.items():
    r = H.hukm_qanun(x, [u for u, _ in hs], str(BIN))
    for (u, q), (_, got) in zip(hs, r):
        fahs(f"٢ قبول {x} {u}", got == q, str(got))
sn = [s for s, _ in H.hukm_qanun("W", [KATABA, [0], QULTU, [], [8]], str(BIN))]
fahs("٢ صنف كتب = صنف الفتحة", sn[0] == sn[1], str(sn))
fahs("٢ صنف قلت ≠ صنف كتب", sn[2] != sn[0], str(sn))
fahs("٢ الابتداء ≠ الممتنع", sn[3] != sn[4] and sn[3] == 0, str(sn))

# ٣
for args, mad in ((["jadwal", "X"], ""), (["hukm", "W"], "x\n"), (["hukm"], ""), ([], ""), (["hukm", "W", "z"], "")):
    code, out = shaghghil(args, mad)
    fahs(f"٣ خاطئ {args}", code == 2 and out == "", f"{code} {out[:40]!r}")


# ٤
def sadiqa(r, f, x):
    """كلُّ شاهدٍ خلافٌ حقًّا بإعادة السؤال؛ ولا زوجَ بلا شاهد."""
    ws = [s["shahid"] for s in r["shawahid_fasl"] + r["shawahid_damj"]]
    if not ws or any(w is None for w in ws):
        return False
    q = [b for _, b in H.hukm_qanun(x, ws, str(BIN))]
    return all(f(w) != b for w, b in zip(ws, q))


for x, n in MABLUGH.items():
    r = H.qarin(H.sunduq_miraa(x), x, str(BIN))
    A = H.ABJAD[x]
    fahs(f"٤أ مطابق {x}", r["hukm"] == "مطابق" and r["khilaf"] == 0 and r["imtina"] == 0, str(r["hukm"]))
    fahs(f"٤أ صفوف {x}", r["sufuf_namudhaj"] == n == r["sufuf_qanun"] == r["asnaf_qanun"], str(r["sufuf_namudhaj"]))
    fahs(f"٤أ بوادئ {x}", r["bawadi"] == n + n * A - (n - 1) and r["khanat"] == r["bawadi"] * r["lawahiq"], str(r["bawadi"]))
    fahs(f"٤أ لا فصل ولا دمج {x}", r["fasl_zaid"] == 0 and r["damj_naqis"] == 0)

fb = H.sunduq_miraa("W", tajawur=False)
rb = H.qarin(fb, "W", str(BIN), hadd_shawahid=10 ** 9)
fahs("٤ب مخالف", rb["hukm"] == "مخالف" and rb["khilaf"] > 0 and rb["damj_naqis"] > 0, str(rb["hukm"]))
fahs("٤ب صفوف أقلّ", rb["sufuf_namudhaj"] < 55 and rb["sufuf_qanun"] == 55, str(rb["sufuf_namudhaj"]))
fahs("٤ب أوّل خلاف", rb["awwal_khilaf"] == [0, 3, 4], str(rb["awwal_khilaf"]))
fahs("٤ب شواهد صادقة", sadiqa(rb, fb, "W"))

fq = H.sunduq_miraa("W")
fc = lambda u: fq(u) and u.count(32) % 2 == 0  # noqa: E731
rc = H.qarin(fc, "W", str(BIN), hadd_shawahid=10 ** 9)
fahs("٤ج مخالف بفصلٍ زائد", rc["hukm"] == "مخالف" and rc["fasl_zaid"] > 0, f"{rc['hukm']} {rc['fasl_zaid']}")
fahs("٤ج صفوف أكثر", rc["sufuf_namudhaj"] > 55, str(rc["sufuf_namudhaj"]))
fahs("٤ج شواهد صادقة", sadiqa(rc, fc, "W"))

fd = lambda u: None if len(u) > 2 else fq(u)  # noqa: E731
rd = H.qarin(fd, "W", str(BIN))
fahs("٤د لا حكم", rd["hukm"] == "لا حكم" and rd["imtina"] > 0 and rd["khilaf"] == 0, str(rd["hukm"]))
rj = H.qarin(lambda us: [fq(u) for u in us], "W", str(BIN), jumlatan=True)
fahs("٤ بالجملة", rj["hukm"] == "مطابق" and rj["sufuf_namudhaj"] == 55, str(rj["hukm"]))

# ٤هـ: عدمُ التمايز (hankel tamayuz): بصفّ القانون، وبالحوامل، وحكمُ الصيغة البديل.
AKHRAJA, YAKHRUJU, KUTIBA = [0, 27, 60, 36], [44, 27, 61, 37], [33, 74, 104]
TAM = [(KATABA, KUTIBA, "1\t1\t0"), (AKHRAJA, YAKHRUJU, "0\t0\t1"), ([0], [4], "1\t0\t1"),
       ([0, 3, 0], [0, 3, 4], "0\t0\t1"), (KATABA, KATABA, "1\t1\t1"), (KATABA, QULTU, "0\t0\t0")]
code, out = shaghghil(["tamayuz", "W"], "".join(H.nass(u) + "\n" + H.nass(v) + "\n" for u, v, _ in TAM))
fahs("٤هـ tamayuz", code == 0 and out.split("\n")[:-1] == [t for _, _, t in TAM], f"{code} {out!r}")
code, out = shaghghil(["tamayuz", "W"], "0\n")
fahs("٤هـ عددٌ فرديّ", code == 2 and out == "", f"{code} {out!r}")
r2 = H.hukm_qanun("W", [AKHRAJA, YAKHRUJU, KUTIBA], str(BIN))
fahs("٤هـ قبول", all(q for _, q in r2), str(r2))

# ٥
r = subprocess.run([sys.executable, "-I", str(JADHR / "scripts" / "bina_hankel.py"), "--check"], capture_output=True, text=True)
fahs("٥ المولَّد", r.returncode == 0, (r.stdout + r.stderr)[-200:])

# ٦
lf = (JADHR / "lakefile.toml").read_text(encoding="utf-8")
dt = next(s for s in lf.split("\n") if s.startswith("defaultTargets"))
fahs("٦ lakefile", '"hankel"' in dt and 'name = "hankel"\nroot = "Qari.Hankel"' in lf)

print(f"test_hankel: {najah} نجح، {len(fashal)} فشل")
for f in fashal:
    print("  ✗", f)
sys.exit(1 if fashal else 0)
