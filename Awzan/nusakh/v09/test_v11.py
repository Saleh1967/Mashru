"""اختباراتُ v11: التوقّعاتُ باليد."""
import unittest
import takalib as K
import maqam as Q
import lane_roles as LR


class Takalib(unittest.TestCase):
    def test_chunk(self):                         # «ج ز ل ز ج ل» تقليبان ثلاثيّان؛ «ع ج ج ع» ثنائيّان
        self.assertEqual(K.chunk(list("جزلزجل")), (3, [("ج", "ز", "ل"), ("ز", "ج", "ل")]))
        self.assertEqual(K.chunk(list("عججع")), (2, [("ع", "ج"), ("ج", "ع")]))
        self.assertEqual(K.chunk(list("عجل")), (3, [("ع", "ج", "ل")]))
        self.assertEqual(K.chunk(list("جزلعقر"))[0], 0)          # مجموعتان مختلفتان: لا تقاليب

    def test_mask(self):                          # التاءُ والدالُ من مخرج، والجيمُ واللامُ لا
        self.assertTrue(K.conf(K.nabt("ت"), K.nabt("د")))
        self.assertFalse(K.conf(K.nabt("ج"), K.nabt("ل")))
        self.assertFalse(K.conf(K.nabt("د"), K.nabt("د")))


class Maqam(unittest.TestCase):
    def test_unayt(self):                         # أ ن: متكلّم؛ ت: مخاطبٌ أو غائبة؛ ي: غائب
        self.assertEqual(Q.MAQAM[28], {1}); self.assertEqual(Q.MAQAM[24], {1})
        self.assertEqual(Q.MAQAM[2], {2, 3}); self.assertEqual(Q.MAQAM[27], {3})

    def test_zaman(self):                         # لم: الماضي؛ لن والسين: المستقبل
        self.assertEqual(Q.ADAT["lam"], "madi"); self.assertEqual(Q.ADAT["lan"], "mustaqbal")
        self.assertEqual(Q.ADAT["sa"], "mustaqbal")


class LaneRoles(unittest.TestCase):
    def test_pattern(self):                       # قَالْ بجذر قول: أصلٌ ومعتلٌّ ألفًا وأصلٌ ساكن
        self.assertEqual(LR.pat((80, 3, 91), (20, 26, 22)), ((("R", 0, 0), ("W", 1, 3), ("R", 2, 3)), 3))



class TestLater(unittest.TestCase):
    def test_no_ayn_in_later(self):
        R = K.later_roots()
        self.assertIn("ءبت", R)                       # في اللسان: «ءبت ءابت m ibn-manzur»
        for r in ("صهه", "جدو", "هيي", "سجو"):        # شهودُها من العين وحده (k)
            self.assertNotIn(r, R)

if __name__ == "__main__":
    unittest.main()
