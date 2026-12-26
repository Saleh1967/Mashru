"""اختباراتُ طبقة 2c على المودَع. التوقّعاتُ مكتوبةٌ باليد من ترتيب الحوامل في law.json
(ا0 ب1 ت2 … ض14 … ل22 م23 ن24 ه25 و26 ي27 ء28؛ الخانة = 4·الحامل + الحالة، الحالات: فتحة0 ضمّة1 كسرة2 سكون3)."""
import csv, json, re, unittest
import kalimat as K
import wazaif2c as W

RECS = json.load(open("kalimat.json"))
INV = list(csv.DictReader(open("wazaif_2c.csv", encoding="utf-8")))
SYL = {(r["النوع"], r["الخانات"]): r for r in csv.DictReader(open("maqati_2c.csv", encoding="utf-8"))}
DEF = list(csv.reader(open("muajjal_jidhri.csv", encoding="utf-8")))


def first(bare):
    return next(r for r in RECS if r["status"] == "aligned" and K.T.bare(r["tok"]) == bare)


class TestSyllables(unittest.TestCase):
    def test_kitab(self):           # وَ لْ كِ تَ اْ بِ
        s = W.syllables([104, 91, 86, 8, 3, 6])
        self.assertEqual([c for _, c in s], [[104, 91], [86], [8, 3], [6]])
        self.assertEqual([W.syl_type(c) for _, c in s], ["cvc", "cv", "cvv", "cv"])

    def test_dallin(self):          # ءَ ضْ ضَ اْ لْ لِ يْ نَ
        s = W.syllables([112, 59, 56, 3, 91, 90, 111, 96])
        self.assertEqual([W.syl_type(c) for _, c in s], ["cvc", "cvvc", "cvv", "cv"])


class TestShamsi(unittest.TestCase):
    def test_move(self):            # وَ | ال | نْ نَ اْ سِ  ←  وَ | نْ | نَ اْ سِ
        self.assertEqual(K.move_shamsi(["CONJ", "DET", "NOUN"], [[104], [], [99, 96, 3, 47]]),
                         ([[104], [99], [96, 3, 47]], 1))

    def test_qamari_untouched(self):
        self.assertEqual(K.move_shamsi(["CONJ", "DET", "NOUN"], [[104], [91], [86, 8, 3, 6]]),
                         ([[104], [91], [86, 8, 3, 6]], 0))

    def test_rahman(self):          # الرَّحْمَنِ: ال = ءَ رْ، والجذعُ يبدأ بـ رَ وهو الفاء
        r = first("الرحمن")
        self.assertEqual(r["segs"][0]["cells"], [112, 39])
        self.assertEqual(r["segs"][1]["cells"][0], 36)
        self.assertEqual(r["segs"][1]["roles"][0][0], "أصل: فاء")

    def test_allah(self):           # اللَّهِ: ال = ءَ لْ، والجذع لَ هِ = العين واللام (الهمزةُ محذوفة)
        r = first("الله")
        self.assertEqual(r["segs"][0]["cells"], [112, 91])
        self.assertEqual(r["segs"][1]["cells"], [88, 102])
        self.assertEqual([x[0] for x in r["segs"][1]["roles"]], ["أصل: عين", "أصل: لام"])


class TestLaw(unittest.TestCase):
    def lic(self, u):
        return W.licensed_act(W.act(u))

    def test_junctions(self):
        self.assertFalse(self.lic([4, 11, 28]))       # بَتْ دَ: تعارضُ المخرج
        self.assertTrue(self.lic([4, 11, 8]))         # بَتْ تَ: إدغام
        self.assertFalse(self.lic([4, 3, 59, 8]))     # بَاضْ تَ: cvvc لا يليه إلّا حاملُه
        self.assertTrue(self.lic([4, 3, 59, 56]))     # بَاضْ ضَ
        self.assertFalse(self.lic([3, 3]))            # اْ اْ

    def test_compose(self):
        u, w = [104, 91], [86, 8, 3, 6]
        self.assertEqual(W.act(u + w), W.compose(W.act(u), W.act(w)))

    def test_lean_rows(self):       # مطابقة: صفوفُ AwzanQT.lean (يشهد عليها qT_ok) = جدولُ المرآة
        rows = [int(h, 16) for h in re.findall(r"0x[0-9a-f]+", open("/home/claude/awzan/lean/AwzanQT.lean").read())]
        self.assertEqual(len(rows), 54)
        self.assertTrue(all((rows[k] >> (6 * a)) % 64 == W.QT[k][a] for k in range(54) for a in range(116)))


class TestInventory(unittest.TestCase):
    def row(self, cat, form):
        return next(r for r in INV if r["الفئة"] == cat and r["الصورة"] == form)

    def test_hum(self):             # هُ مْ = 101 95
        r = self.row("ضمير متصل", "هُمْ")
        self.assertEqual((r["الخانات"], r["النمط"], r["عدد الصوامت"]), ("101 95", "CvC", "2"))

    def test_min(self):             # مِ نْ = 94 99
        r = self.row("حرف جر", "مِنْ")
        self.assertEqual((r["الخانات"], r["عدد الصوامت"], r["حكم القانون للصورة"]), ("94 99", "2", "مرخّص"))

    def test_no_empty_article(self):
        self.assertFalse(any(r["الفئة"] == "ال التعريف" and r["الصورة"] == "∅" for r in INV))

    def test_wan_functional(self):  # وَنْ (وَالنَّاس…): أداةُ ربط + لامُ التعريف المدغمة — وظيفيٌّ خالص
        self.assertGreater(int(SYL[("cvc", "104 99")]["وظيفي خالص"]), 0)

    def test_tanwin(self):
        # نونُ التنوين في v3 كلُّها 7158 (مقيسٌ هناك). منها ما في جذع كلمةٍ وظيفيّة (إِذًا …) فيبقى في صورتها،
        # والباقي وحدةُ «تنوين» (نْ = 99): المجموعُ يجب أن يساوي 7158.
        r = self.row("تنوين", "نْ")
        inside = sum(1 for rec in RECS if rec["status"] == "aligned" for sg in rec["segs"]
                     if W.seg_class(sg, rec["root"])[0] and sg["type"] == "Stem"
                     for x in sg["roles"] if x[0] == "نون التنوين")
        self.assertEqual(r["الخانات"], "99")
        self.assertEqual(int(r["العدد"]) + inside, 7158)

    def test_wal(self):
        r = SYL[("cvc", "104 91")]
        self.assertTrue(r["أكثر أنماط الأدوار"].startswith("أداة ربط متصلة | أداة التعريف"))


class TestDeferred(unittest.TestCase):
    def bin_of(self, form, root):
        return {r[0] for r in DEF[1:] if r[1] == form and r[2] == root}

    def test_yad(self):
        self.assertEqual(self.bin_of("يَدَ", "يدي"), {"معتلّ حُذف أصلُه في السطح — اسمٌ ثنائيُّ السطح"})

    def test_khadd(self):
        self.assertEqual(self.bin_of("خَدْدَ", "خدد"), {"مضعّف (عينُه ولامُه حرفٌ واحد)"})

    def test_qi(self):
        self.assertEqual(self.bin_of("قِ", "وقي"), {"معتلّ حُذف أصلُه في السطح — فعل"})


if __name__ == "__main__":
    unittest.main()
