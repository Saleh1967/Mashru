"""آلةُ المقاطع الستّة باليد: ب1 ح5 ت2 ج4 ر9 ق20 ك21 ن24 و26 ي27؛ الخانة 4·حامل + حالة (سكون 3)."""
import unittest
from maqtaa import syl_types


class T(unittest.TestCase):
    def test_kitab_pause(self):   # كِ تَ اْ بْ
        self.assertEqual(syl_types([86, 8, 3, 7]), (["cv", "cvvc"], 6))

    def test_bahr(self):          # بَ حْ رْ
        self.assertEqual(syl_types([4, 23, 39])[0], ["cvcc"])

    def test_jann(self):          # جَ اْ نْ نْ
        self.assertEqual(syl_types([16, 3, 99, 99])[0], ["cvvcc"])

    def test_qu(self):            # قُ وْ: مدّ
        self.assertEqual(syl_types([81, 107])[0], ["cvv"])

    def test_invalid(self):       # وُ اْ: ألفٌ بعد ضمّة؛ بَ حْ رْ سْ: أربعةُ سواكن
        self.assertEqual(syl_types([105, 3])[1], 9)
        self.assertEqual(syl_types([4, 23, 39, 47])[1], 9)


if __name__ == "__main__":
    unittest.main()
