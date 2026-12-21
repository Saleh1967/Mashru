"""اختباراتُ v15: توقّعاتُها باليد من الخانات الـ116 (ف=19، ه=25، د=7، ع=17، ب=1، ل=22، و=26، ء=28)، أو من شيفرة v7 غير المفحوصة هنا."""
import gzip
import itertools
import random
import sys
import unittest

sys.path.insert(0, "/home/claude/awzan16")
import rabt116 as RB

DAL_T2 = [(28,), (29,), (30,), (31,), (31, 28), (31, 29), (31, 30), (28, 99), (29, 99), (30, 99), (31, 28, 99), (31, 29, 99),
          (31, 30, 99)]                                     # خياراتُ الدال في الطرف بالطبقة 2، كما في AwzanRabt116.fahdRasm


class TestAlts(unittest.TestCase):
    def test_marks(self):
        self.assertEqual(RB.alts("فَهْد"), [[(76,)], [(103,)], DAL_T2])
        self.assertEqual(RB.alts("عَدّ"), [[(68,)], [(31, 28), (31, 29), (31, 30)]])      # شدّةٌ بلا حركة: الحركاتُ الثلاث
        self.assertEqual(RB.alts("بٌ"), [[(5, 99)]])                                       # تنوينُ ضمّ: [4·1+1، نون ساكنة]
        self.assertEqual(RB.alts("لْ"), [[(91,)]])
        self.assertIsNone(RB.alts("هٰذا"))                                                 # ألفٌ خنجريّة: لا يُربط
        self.assertIsNone(RB.alts("فهد كبير"))

    def test_root_cells(self):
        self.assertEqual(RB.root_cells("أول"), (28, 26, 22))
        self.assertIsNone(RB.root_cells("شاء"))


class TestLadder(unittest.TestCase):
    def test_grades(self):
        A = RB.alts("فهد")
        g, n = RB.daraja(A, RB.alts("فَهْد"), (19, 25, 7))
        self.assertEqual(g, 3)
        self.assertGreater(n, 0)
        self.assertEqual(RB.daraja(A, RB.alts("فَهْد"), (19, 25, 1))[0], 2)    # جذرٌ لا يطويه قالبٌ إلى هذه الكلمة
        self.assertEqual(RB.daraja(A, RB.alts("فَهْد"), None)[0], 2)           # بلا جذرٍ من AWN: أعلاها القانون
        self.assertEqual(RB.daraja(A, RB.alts("فْهَد"), None)[0], 1)           # الابتداءُ بالسكون ميت
        # تنوينٌ في غير الطرف: الخيارُ (76، 99) حواملُه (ف، ن)، و`mawdi0` يقارن حواملَ الخيار كلّها، فلا حاملَ مشترك.
        # (كان التوقّعُ 0 بقراءةٍ خاطئةٍ لتعريفي نفسِه، لا لموافقة المخرج.)
        self.assertEqual(RB.daraja(A, RB.alts("فًهد"), None)[0], -1)
        # الحاملُ مشترك والخانةُ لا: «إ» كسرةٌ لازمة (v7، A4)، و«أَ» فتحة.
        self.assertEqual(RB.daraja(RB.alts("إتباع"), RB.alts("أَتْبَاْع"), None)[0], 0)
        self.assertEqual(RB.daraja(A, RB.alts("فهر"), None)[0], -1)            # حاملٌ آخر
        self.assertEqual(RB.daraja(A, RB.alts("فهدا"), None)[0], -1)           # عددُ حروفٍ آخر

    def test_in_product(self):
        Ix = [[(76,)], [(103,)], [(31,), (28, 99)]]
        self.assertTrue(RB.in_product((76, 103, 31), Ix))
        self.assertTrue(RB.in_product((76, 103, 28, 99), Ix))
        self.assertFalse(RB.in_product((76, 103), Ix))
        self.assertFalse(RB.in_product((76, 103, 28), Ix))
        self.assertFalse(RB.in_product((76, 103, 31, 5), Ix))       # أطولُ من كلّ إكمال: يُشترط استيفاءُ الخانات كلّها

    def test_layf_bruteforce(self):
        """حسابُ الليف يطابق العدَّ بالاستيفاء: كلُّ إكمالٍ من الجداء بـ`law_run` (v7)."""
        for w in ("فهد", "عَدّ", "كتب", "الفرس"):
            A = RB.alts(w)
            brute = sum(1 for combo in itertools.product(*A)
                        if RB.I.law_run([x for o in combo for x in o], RB.I.conflict, waqf=True)[0])
            self.assertEqual(RB.layf(A), brute, w)


class TestStems(unittest.TestCase):
    def test_stems(self):
        S = RB.stems("والفهد")
        self.assertIn(("وال", "فهد", ""), S)
        self.assertIn(("", "أغبط", "ها"), RB.stems("أغبطها"))
        self.assertIn(("س", "رد", ""), RB.stems("سرد"))                       # عيبٌ معلن: نزعُ السين
        self.assertTrue(all(len(st) >= 2 for _, st, _ in S))
        self.assertNotIn(("و", "ل", "ه"), RB.stems("وله"))                    # جذعٌ من حرفٍ واحد لا يُعدّ


class TestTables(unittest.TestCase):
    def test_sample_reproduces(self):
        """عيّنةُ M3 تُعاد بالبذرة 1317 من جدول الروابط: أوّلُها «وتركه» وآخرُها «صفة» كما في `M3_ayyina.txt`."""
        rows = [l.rstrip("\n").split("\t") for l in gzip.open(f"{RB.OUT}/rawabit/awn_kalima/rawabit.tsv.gz", "rt",
                                                             encoding="utf-8")][1:]
        S = random.Random(1317).sample([r for r in rows if r[9] == "3"], 40)
        self.assertEqual((S[0][0], S[-1][0]), ("وتركه", "صفة"))
        txt = open(f"{RB.OUT}/M3_ayyina.txt", encoding="utf-8").read()
        self.assertIn("[1] مدخل «وتركه»", txt)
        self.assertIn("[40] مدخل «صفة»", txt)

    def test_m3_file(self):
        rows = [l.rstrip("\n").split("\t") for l in open(f"{RB.OUT}/yadawi_M3.tsv", encoding="utf-8") if not l.startswith("#")][1:]
        self.assertEqual(len(rows), 40)
        self.assertTrue(all(h in ("صحيح", "خطأ", "ملتبس") for _, h, _ in rows))

    def test_grades_consistent(self):
        """ما بلغ درجةً في الجدول يحقّق شروطَ ما تحتها إذا أُعيد حسابُه (عيّنةٌ بالبذرة 7)."""
        rows = [l.rstrip("\n").split("\t") for l in gzip.open(f"{RB.OUT}/rawabit/awn_kalima/rawabit.tsv.gz", "rt",
                                                             encoding="utf-8")][1:]
        for r in random.Random(7).sample(rows, 200):
            A, B, g = RB.alts(r[2]), RB.alts(r[4]), int(r[9])
            if g >= 0:
                self.assertTrue(RB.daraja0(A, B))
            if g >= 1:
                self.assertTrue(RB.daraja1(A, B))
            if g >= 2:
                self.assertGreater(RB.layf(RB.taqatu(A, B)), 0)


if __name__ == "__main__":
    unittest.main()
