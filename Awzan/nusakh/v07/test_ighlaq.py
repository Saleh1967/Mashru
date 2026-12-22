"""أنماطُ الإغلاق باليد: ب1 ت2 د7 ع17 ل22 م23 ن24 ه25 و26 ي27 ء28؛ ءِ=114، لْ=91، اْ=3، تْ=11، تُ=9."""
import unittest
import ighlaq as I


class T(unittest.TestCase):
    def test_A4_hamza_below(self):            # إذَا: إ بلا علامة = إِ
        how, cells, rules = I.sense("إذَا")
        self.assertIn("A4", rules); self.assertEqual(cells[0], 114)

    def test_A2b_wasl_after_proclitic(self):  # وَاَللَّهُ: علامةُ ألف الوصل لا تُنطق
        how, cells, rules = I.sense("وَاَللَّهُ")
        self.assertIn("A2b", rules); self.assertEqual(cells[:2], [104, 91])

    def test_A3_silent_alif(self):            # مِائَةٍ: لا ألفَ ساكنةً بعد كسرة
        how, cells, rules = I.sense("مِائَةٍ")
        self.assertIn("A3", rules); self.assertNotIn(3, cells)

    def test_waqf_closes(self):               # قُلْت: cvcc آخرًا — مقبولٌ وقفًا لا وصلًا
        _, cells, _ = I.sense("قُلْت")
        self.assertFalse(I.law_run(cells, I.conflict)[0]); self.assertTrue(I.law_run(cells, I.conflict, waqf=True)[0])

    def test_amended_mask(self):              # فَعُدْتُ: (د،ت) يُميته القناعُ الأصليّ ويقبله L7
        _, cells, _ = I.sense("فَعُدْتُ")
        self.assertFalse(I.law_run(cells, I.conflict)[0]); self.assertTrue(I.law_run(cells, I.conflict7)[0])



class Closures(unittest.TestCase):
    """التوقّعاتُ باليد؛ والخانات NABT: ب1 س11 ل22 م23 ء28 ⇒ بِ=6 ءْ=115 سَ=44 لِ=90 سْ=47 مُ=93."""

    def test_A6_hamzat_wasl(self):            # الِاسْمُ: ابتداءٌ بهمزةٍ لكلّ حركة
        self.assertEqual(I.close_A6("الِاسْمُ", None), "A6")
        self.assertIsNone(I.close_A6("لْيَقْطَعْ", None))
        self.assertIsNone(I.close_A6("لدُنْيَا", None))   # أوّلُها لامٌ لا ألف: ليست همزةَ وصل

    def test_wasl_chain(self):                # بِئْسَ الِاسْمُ: تسقط الهمزتان في الدرج
        self.assertEqual(I.wasl_chain("الِاسْمُ", "بِئْسَ"), [6, 115, 44, 90, 47, 93])
        self.assertEqual(I.close_wasl("لْيَقْطَعْ", "ثُمَّ"), "WASL")
        self.assertIsNone(I.close_wasl("لْيَقْطَعْ", None))

    def test_A7_dotless_ya(self):             # رَضِىَ = رَضِيَ؛ وهُدىً تنوينٌ لا ياء
        self.assertEqual(I.close_A7("رَضِىَ", None), "A7")
        self.assertIsNone(I.close_A7("هُدىً", None))

    def test_A8_mark_on_bare_alif(self):      # قَالاَ = قَالَا، وقَالأَ ميت
        self.assertEqual(I.close_A8("قَالاَ", None), "A8")

    def test_completion_fiber(self):          # قُلْت: تَ تُ تِ تْ(وقفًا) = 4؛ ثُمّ: مَّ مُّ مِّ = 3
        self.assertEqual(I.completion_fiber("قُلْت"), 4)
        self.assertEqual(I.completion_fiber("ثُمّ"), 3)

    def test_names_only_fawatih(self):        # كهيعص في المصحف؛ و«ص» المفردةُ خارجه رمز
        I.CORPUS[0] = "quran"; self.assertEqual(I.close_names("كهيعص", None), "NAMES")
        I.CORPUS[0] = "tashkeela"; self.assertIsNone(I.close_names("ص", None))

    def test_skeleton_initial_alif(self):     # «ا» هيكلًا: ءَ ءُ ءِ = 3 في الطبقة الأولى
        self.assertEqual(I.skeleton_fiber("ا"), (3, 1))

    def test_dp_equals_enumeration(self):     # العدُّ الأماميّ = العدُّ بالاستيفاء (مستقلّ: لا آلةَ عدّ)
        import random, itertools
        rnd = random.Random(7)
        for _ in range(60):
            alts = [[[rnd.randrange(116) for _ in range(rnd.randint(0, 2))] for _ in range(rnd.randint(1, 3))]
                    for _ in range(rnd.randint(1, 4))]
            brute = 0
            for path in itertools.product(*alts):
                q = 0
                for u in path:
                    q = I.run_raw(q, u) if q != 96 else 96
                brute += q != 96 and I.FINAL_WAQF(q)
            self.assertEqual(I.fiber_dp(alts), brute)


if __name__ == "__main__":
    unittest.main()
