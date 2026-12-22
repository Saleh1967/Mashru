"""اختباراتُ v18: سببُ الردّ، وموضعُ الموت، وعددُ القراءات بالاستيفاء، وجدولُ Buckwalter، والمطابقة، واتّساقُ القياس.
التوقّعاتُ مكتوبةٌ باليد أو بحسابٍ مستقلّ (استيفاءٌ لا انتشار)، وكلُّ اختبارٍ يقتل طفرةً باسمها في `tafrat_v18.py`."""
from __future__ import annotations

import itertools
import json
import os
import random
import sys
import unittest

CODE = os.environ.get("AWZAN19_CODE", "/home/claude/awzan19")
sys.path.insert(0, CODE)
import kull as KL  # noqa: E402

OUT = "/home/claude/awzan19"
B = 0x628


class TestRadd(unittest.TestCase):
    def test_hukm(self):
        """أسبابٌ مكتوبةٌ باليد لكلّ صنف. [Q1، Q2، Q5]"""
        self.assertEqual(KL.radd([]), ("farigh",))
        self.assertEqual(KL.radd([0x64E]), ("alamaAwwal",))
        self.assertEqual(KL.radd([0x41]), ("ghayrMaktub", 0x41))
        self.assertEqual(KL.radd([B, 0x20, B]), ("ghayrMaktub", 0x20))
        self.assertEqual(KL.radd([B, 0x653]), ("ghayrMaktub", 0x653))
        self.assertEqual(KL.radd([B, 0x63B]), ("harfKharij", 0x63B))
        self.assertEqual(KL.radd([B, 0x670]), ("khanjariyya", B))
        self.assertIsNone(KL.radd([0x622, 0x670]))           # آ تُهمل علاماتُها
        self.assertIsNone(KL.radd([0x640, B]))               # التطويلُ يسقط
        self.assertEqual(KL.radd([0x640]), ("farigh",))      # والتطويلُ وحده فراغ [Q6]
        self.assertIsNone(KL.radd([B, 0x651, 0x64E]))        # بَّ

    def test_radd_iff(self):
        """الردُّ إذا وفقط إذا لم يُقرأ، على كلماتٍ من كلّ صنف."""
        ws = [[], [0x64E], [0x41], [B, 0x63B], [B, 0x670], [0x622, 0x670], [B, 0x64E], [0x642, 0x64E, 0x627, 0x644, 0x64E]]
        for w in ws:
            self.assertEqual(KL.alts(w) is None, KL.radd(w) is not None, w)


class TestMawt(unittest.TestCase):
    def ist(self, F):
        """الاستيفاء: أوّلُ k لا تبقى عنده بادئةٌ حيّة، أو 0."""
        for k in range(1, len(F) + 1):
            alive = False
            for us in itertools.product(*F[:k]):
                q = 0
                for u in us:
                    q = KL.RB.I.run_raw(q, list(u))
                    if q == 96:
                        break
                if q != 96:
                    alive = True
                    break
            if not alive:
                return k
        return 0

    def test_mawt(self):
        """موضعُ الموت بالانتشار يساوي الاستيفاءَ على ألياف عشوائيّة صغيرة (البذرة 18). [Q3]"""
        rng = random.Random(18)
        for _ in range(300):
            F = [[tuple(rng.randrange(116) for _ in range(rng.choice((1, 1, 2)))) for _ in range(rng.randint(1, 3))]
                 for _ in range(rng.randint(1, 4))]
            self.assertEqual(KL.mawt(F), self.ist(F), F)

    def test_layf(self):
        """عددُ القراءات المرخّصة بالعدّ يساوي الاستيفاء."""
        rng = random.Random(19)
        for _ in range(200):
            F = [[tuple(rng.randrange(116) for _ in range(rng.choice((1, 2)))) for _ in range(rng.randint(1, 3))]
                 for _ in range(rng.randint(1, 4))]
            n = 0
            for us in itertools.product(*F):
                q = 0
                for u in us:
                    q = KL.RB.I.run_raw(q, list(u))
                    if q == 96:
                        break
                n += q != 96 and KL.RB.I.FINAL_WAQF(q)
            self.assertEqual(KL.RB.layf(F), n)


class TestBW(unittest.TestCase):
    def test_bw(self):
        """«{ll~ahi» و«raHomapi» بجدول corpus.quran.com مكتوبًا باليد. [Q4]"""
        self.assertEqual([KL.BW[c] for c in "{ll~ahi"], [0x671, 0x644, 0x644, 0x651, 0x64E, 0x647, 0x650])
        self.assertEqual([KL.BW[c] for c in "raHomapi"], [0x631, 0x64E, 0x62D, 0x652, 0x645, 0x64E, 0x629, 0x650])


class TestMutabaqa(unittest.TestCase):
    def test_mutabaqa(self):
        """مرآةُ Lean تطابق بايثون على كلّ كلمةٍ مختبرة، ولا كلمةَ تخالف `radd_iff`."""
        with open(f"{OUT}/mutabaqa.json", encoding="utf-8") as f:
            r = json.load(f)
        # المصحفُ المختوم أُضيف بعد كتابة هذا الاختبار (م6)، فزاد اسمُه هنا؛ ولم يتغيّر توقّعٌ غيرُه.
        self.assertEqual(set(r), {"istifa", "mushaf", "QAC", "lane", "AWN", "mukhassas"})
        for k, v in r.items():
            self.assertEqual(v["kalimat"], v["lean"], k)
            self.assertEqual((v["ikhtilaf"], v["radd_iff_khilaf"]), (0, 0), k)


class TestQiyas(unittest.TestCase):
    def test_ittisaq(self):
        """الأصنافُ تستوفي كلَّ مودَع: المردودُ والمقروءُ بلا قراءةٍ والمرخَّصُ مجموعُها الكلّ."""
        with open(f"{OUT}/qiyas_kull.json", encoding="utf-8") as f:
            r = json.load(f)["asnaf"]
        self.assertEqual(set(r), {"mushaf", "QAC", "lane", "AWN", "mukhassas"})
        for k, v in r.items():
            subs_radd = sum(n for c, n in v.items() if c.split(":")[0] in ("ghayrMaktub", "farigh", "alamaAwwal",
                                                                       "harfKharij", "khanjariyya"))
            subs_la = sum(n for c, n in v.items() if c.startswith("la_qiraa:"))
            self.assertEqual(v.get("radd", 0), subs_radd, k)
            self.assertEqual(v.get("la_qiraa", 0), subs_la, k)
            self.assertEqual(v["kull"], v.get("radd", 0) + v.get("la_qiraa", 0) + v.get("murakhkhas", 0), k)


class TestLean(unittest.TestCase):
    def test_shawahid(self):
        with open("/home/claude/awzan/lean/AwzanKull.lean", encoding="utf-8") as f:
            txt = f.read()
        for s in ("theorem radd_iff", "theorem alts_salim", "theorem kull_lafz", "some 1 := by decide",
                  "= some (.ghayrMaktub 0x653) := by decide", "= some (.harfKharij 0x63B) := by decide"):
            self.assertIn(s, txt)



class TestTashkhis(unittest.TestCase):
    """التشخيصُ بعد القياس: أصنافٌ معلنة، وتوقّعاتُها باليد."""

    def test_sinf(self):
        """[Q7، Q8]"""
        import tashkhis_v18 as T
        n = KL.nuqat
        self.assertEqual(T.sinf(n("لِّلْمُتَّقِينَ")), "SHADDA_AWWAL")
        self.assertEqual(T.sinf(n("مَرَضاً")), "TANWIN_ALA_ALIF")
        self.assertEqual(T.sinf(n("مَرَضًا")), "BAQI")              # التنوينُ على ما قبل الألف ليس منه
        self.assertEqual(T.sinf(n("بِالْغَيْبِ")), "WASL_BAADA_SABIQA")
        self.assertEqual(T.sinf(n("وَبِالْآخِرَةِ")), "WASL_BAADA_SABIQA")
        self.assertEqual(T.sinf(n("بِٱلْغَيْبِ")), "WASL_BAADA_SABIQA")
        self.assertEqual(T.sinf(n("أَبِاللَّهِ")), "BAQI")           # الهمزةُ ليست من السوابق
        self.assertEqual(T.sinf(n("مِائَةَ")), "BAQI")

    def test_taadil(self):
        """«تَسُؤْهُمْ» لا تُرخَّص إلّا بتعديل ءه، و«مِائَةَ» لا تُرخَّص به. [Q9]"""
        import tashkhis_v18 as T
        F = KL.alts(KL.nuqat("تَسُؤْهُمْ"))
        self.assertEqual(KL.RB.layf([[tuple(o) for o in A] for A in F]), 0)
        self.assertTrue(T.bi_taadil(F))
        self.assertFalse(T.bi_taadil(KL.alts(KL.nuqat("مِائَةَ"))))

    def test_istifa(self):
        """أصنافُ التشخيص تستوفي ما لا قراءةَ له في القياس، مودَعًا مودَعًا."""
        import tashkhis_v18 as T
        with open(f"{OUT}/tashkhis_v18.json", encoding="utf-8") as f:
            t = json.load(f)["asnaf"]
        with open(f"{OUT}/qiyas_kull.json", encoding="utf-8") as f:
            q = json.load(f)["asnaf"]
        self.assertEqual(set(t), set(q))
        for k in q:
            la = q[k].get("la_qiraa", 0)
            self.assertEqual(sum(t[k].get(s, 0) for s in T.ASNAF), la, k)
            self.assertEqual(t[k].get("bi_taadil", 0) + t[k].get("la_bi_taadil", 0), la, k)

if __name__ == "__main__":
    unittest.main()
