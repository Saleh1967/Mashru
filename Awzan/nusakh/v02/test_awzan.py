"""اختباراتُ awzan: التوقّعاتُ يدويّةٌ أو بعدٍّ غاشمٍ مستقلّ، لا محسوبةٌ بالشيفرة المفحوصة."""
import itertools
import math
import unittest

import awzan as A
from run_measure import letter_expect_uniform

LAW = A.Law()


class ToyLaw(A.Law):
    """قانونُ لعبة: الحالةُ 0 بدءٌ لا تقبل السكون؛ ثمّ الحالةُ 1 تقبل كلَّ شيء؛ والختمُ في 1."""

    def __init__(self):
        self._cache = {}
        self.dead_class = 99
        self.n_classes = 2

    def step(self, q, a):
        return 1

    def kappa(self, q):
        return q

    def allowed(self, q, a):
        return not (q == 0 and a % 4 == 3)

    def final(self, q):
        return q == 1


class ToyLawEndSukun(ToyLaw):
    """كالأوّل، لكنّ الختمَ بالسكون حيٌّ غيرُ مقبول: السكونُ يقود إلى الحالة 2 وليست نهاية."""

    def step(self, q, a):
        return 2 if a % 4 == 3 else 1


class TestEstimator(unittest.TestCase):
    def test_wb_one_level_by_hand(self):
        p = A.FiberedWB.wb([("x",)], {("x",): {"a": 3, "b": 1}}, ["a", "b"])
        self.assertAlmostEqual(p["a"], 2 / 3)
        self.assertAlmostEqual(p["b"], 1 / 3)

    def test_wb_two_levels_by_hand(self):
        table = {("fine",): {"a": 2}, ("coarse",): {"a": 1, "b": 1}}
        p = A.FiberedWB.wb([("fine",), ("coarse",)], table, ["a", "b"])
        self.assertAlmostEqual(p["a"], 5 / 6)
        self.assertAlmostEqual(p["b"], 1 / 6)

    def test_wb_ignores_counts_outside_support(self):
        # عدٌّ لرمزٍ ممنوعٍ لا يسرق كتلة
        p = A.FiberedWB.wb([("x",)], {("x",): {"a": 1, "z": 100}}, ["a", "b"])
        self.assertAlmostEqual(p["a"], (1 + 1 * 0.5) / 2)
        self.assertAlmostEqual(p["b"], 0.5 / 2)


def wb_exact(chain_counts, support):
    """مرآةُ `AwzanWazn.wbChain` بأعدادٍ طبيعيّة: البسوطُ والمقام (الأدقُّ أوّلًا)."""
    num, den = {y: 1 for y in support}, len(support)
    for cnt in reversed(chain_counts):
        n = sum(cnt.get(y, 0) for y in support)
        if n == 0:
            continue
        t = sum(1 for y in support if cnt.get(y, 0) > 0)
        num, den = {y: cnt.get(y, 0) * den + t * num[y] for y in support}, (n + t) * den
    return num, den


class TestLeanMirror(unittest.TestCase):
    def test_float_estimator_equals_exact_lean_mirror(self):
        import random
        rng = random.Random(7)
        for _ in range(300):
            support = list(range(rng.randint(1, 6)))
            levels = [{y: rng.choice([0, 0, 1, 2, 5]) for y in range(8)} for _ in range(rng.randint(0, 4))]
            chain = [("L", i) for i in range(len(levels))]
            table = {("L", i): levels[i] for i in range(len(levels))}
            p = A.FiberedWB.wb(chain, table, support)
            num, den = wb_exact(levels, support)
            self.assertEqual(sum(num.values()), den)          # wbStep_total
            self.assertTrue(all(num[y] > 0 for y in support))  # wbStep_pos
            for y in support:
                self.assertAlmostEqual(p[y], num[y] / den, places=12)


class TestFiberAndLaw(unittest.TestCase):
    def test_sense_maps_qala_by_hand(self):
        sense = A.Sense(LAW)
        atoms, st, _ = sense.read("قَالَ")
        self.assertEqual(st, "READY")
        self.assertEqual(atoms, (80, 3, 88))  # ق=20 فتحة، ا=0 سكون، ل=22 فتحة

    def test_split_by_hand(self):
        self.assertEqual([A.split_of(b) for b in (0, 4, 9, 14, 19, 110)],
                         ["train", "dev", "test", "dev", "test", "train"])

    def test_toy_count_by_hand(self):
        # الحرفُ الأوّلُ ثلاثُ حالات (لا سكون)، والثاني أربع: 12
        self.assertEqual(A.count_licensed(ToyLaw(), (5, 7)), 12)

    def test_count_requires_final_by_hand(self):
        # الأوّلُ 3 حالات؛ والثاني 3 (السكونُ لا يُختَم به): 9 لا 12
        self.assertEqual(A.count_licensed(ToyLawEndSukun(), (5, 7)), 9)

    def test_free_law_count_is_four_pow_n(self):
        self.assertEqual(A.count_licensed(A.FreeLaw(), (5, 7, 9)), 64)

    def test_real_law_count_against_brute_force(self):
        for word in ["قَالَ", "كِتَابٌ", "يَعْلَمُونَ", "فَهُمْ"]:
            atoms, st, _ = A.Sense(LAW).read(word)
            if atoms is None:
                continue
            cs = [a // 4 for a in atoms]
            brute = sum(LAW.licensed([4 * c + v for c, v in zip(cs, vs)])
                        for vs in itertools.product(range(4), repeat=len(cs)))
            self.assertEqual(A.count_licensed(LAW, cs), brute, word)


class TestDecode(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        sense = A.Sense(LAW)
        words = ["قَالَ", "قَالُوا", "كَانَ", "كِتَابٌ", "يَعْلَمُونَ", "فَهُمْ", "قُلْ", "لَهُمْ"]
        cls.train = [sense.read(w)[0] for w in words if sense.read(w)[0] is not None]
        cls.model = A.FiberedWB(LAW, 2)
        cls.model.fit([a for a in cls.train if LAW.licensed(a)])

    def brute(self, cs):
        best, best_lp, z, n = None, -math.inf, 0.0, 0
        for vs in itertools.product(range(4), repeat=len(cs)):
            s = tuple(4 * c + v for c, v in zip(cs, vs))
            bits = self.model.word_bits(s)
            if bits is None:
                continue
            lp = -sum(x + y for x, y in bits)
            n += 1
            z += 2.0 ** lp
            if lp > best_lp:
                best, best_lp = s, lp
        return best, math.log2(z), n

    def test_decode_equals_brute_force(self):
        for atoms in self.train:
            cs = [a // 4 for a in atoms]
            best, logz, cnt = A.decode(self.model, cs)
            b2, z2, n2 = self.brute(cs)
            self.assertEqual(best, b2)
            self.assertAlmostEqual(logz, z2, places=9)
            self.assertEqual(cnt, n2)

    def test_decoded_reading_is_licensed_and_keeps_base(self):
        for atoms in self.train:
            cs = [a // 4 for a in atoms]
            best, _, _ = A.decode(self.model, cs)
            self.assertTrue(LAW.licensed(best))
            self.assertEqual([a // 4 for a in best], cs)

    def test_uniform_letter_expectation_brute(self):
        for atoms in self.train:
            cs = [a // 4 for a in atoms]
            lic = [tuple(4 * c + v for c, v in zip(cs, vs))
                   for vs in itertools.product(range(4), repeat=len(cs))
                   if LAW.licensed([4 * c + v for c, v in zip(cs, vs)])]
            want = sum(sum(x == y for x, y in zip(s, atoms)) for s in lic) / len(lic)
            got, total = letter_expect_uniform(LAW, cs, atoms)
            self.assertAlmostEqual(got, want, places=12)
            self.assertEqual(total, len(lic))

    def test_word_bits_sum_to_valid_distribution(self):
        # مجموعُ احتمالات كلّ المقاطع المرخَّصة فوق قاعدةٍ لا يزيد على 1 (والباقي لقواعدَ أخرى)
        for atoms in self.train:
            cs = [a // 4 for a in atoms]
            _, logz, _ = A.decode(self.model, cs)
            self.assertLessEqual(logz, 1e-12)


if __name__ == "__main__":
    unittest.main()
