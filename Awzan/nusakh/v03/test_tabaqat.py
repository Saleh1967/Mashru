"""اختباراتُ الطبقات: التوقّعاتُ محسوبةٌ يدويًّا من ترتيب الحوامل (ا0 ب1 ت2 … ل22 م23 ن24 ه25 و26 ي27 ء28)."""
import json
import unittest

import tabaqat as T

CAR = json.load(open(T.LAW, encoding="utf-8"))["carriers"]


def cells(tok, pieces):
    per, _ = T.cluster_cells(tok, CAR)
    return T.align_cells(tok, pieces, per)


class TestRadicals(unittest.TestCase):
    def test_qala_weak_middle(self):
        self.assertEqual(T.lcs_radicals(list("قول"), list("قال")), {0: 1, 2: 3})
        self.assertEqual(T.weak_slot(list("قول"), {0: 1, 2: 3}, 1), 2)

    def test_istamaa_augment_skipped(self):
        self.assertEqual(T.lcs_radicals(list("سمع"), list("ءستمع")), {1: 1, 3: 2, 4: 3})


class TestAlign(unittest.TestCase):
    def test_prefix_article_stem(self):   # وَ=104، لْ=91، كِ=86 تَ=8 اْ=3 بِ=6
        self.assertEqual(cells("وَالْكِتَابِ", ["و", "ال", "كتاب"]), [[104], [91], [86, 8, 3, 6]])

    def test_idgham_nun_into_mim(self):   # مِ=94 مْ=95 | مَ=92 اْ=3
        self.assertEqual(cells("مِمَّا", ["من", "ما"]), [[94, 95], [92, 3]])

    def test_shadda_split_across_segments(self):   # ءَ=112 اْ=3 مَ=92 نْ=99 | نَ=96 اْ=3
        self.assertEqual(cells("آمَنَّا", ["آمن", "نا"]), [[112, 3, 92, 99], [96, 3]])

    def test_wasl_alif_not_written(self):   # بِ=6 | سْ=47 مِ=94
        self.assertEqual(cells("بِسْمِ", ["ب", "اسم"]), [[6], [47, 94]])

    def test_tanwin_alif_piece_kept(self):   # نَ=96 اْ=3 رَ=36 نْ=99 | (ألفُ الدعامة بلا خانة)
        self.assertEqual(cells("نَارًا", ["نار", "ا"]), [[96, 3, 36, 99], []])

    def test_ta_marbuta_and_pronoun(self):   # تِ=10 جَ=16 اْ=3 رَ=36 | تُ=9 | هُ=101 مْ=95
        self.assertEqual(cells("تِّجَارَتُهُمْ", ["تجار", "ة", "هم"]), [[10, 16, 3, 36], [9], [101, 95]])

    def test_latin_witness_refused(self):
        self.assertIsNone(cells("وَأُولَئِكَ", ["W", "أولئك"]))


if __name__ == "__main__":
    unittest.main()
