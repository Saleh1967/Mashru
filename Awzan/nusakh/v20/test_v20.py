"""اختباراتُ v20. التوقّعاتُ من نصّ المالك وسطور ابن عقيل المختومة وأمثلةٍ مكتوبةٍ باليد، لا من مخرج الشيفرة المفحوصة."""
from __future__ import annotations

import json
import os
import sys
import unittest

sys.path.insert(0, os.environ.get("AWZAN21", "/home/claude/awzan21"))
sys.path.insert(1, "/home/claude/saleh1967/alghanem")
sys.path.insert(2, "/home/claude/saleh1967/alghanem/src")
import qanun_mirror as Q  # noqa: E402
import qiyas_v20 as QV  # noqa: E402
import tarkib as T  # noqa: E402

R, N, J, Z = "raf", "nasb", "jarr", "jazm"


class TestNatija(unittest.TestCase):
    """نواتجُ العوامل: من تعليق المالك على `Athar` وأعدادُه من `AwamilCount.class_counts`."""

    def test_amthila(self):
        # بالرسم مع الشدّة والهمزة: ترتيبُ الشدّة والحركة في النقاط يختلف، و«إنّ» غيرُ «إنْ»
        key = lambda n: (QV.norm(n), "\u0651" in n, n[:1])
        rows = {key(n): a for n, a in T.rows()}
        rows["ان"] = rows[("ان", True, "إ")]
        self.assertEqual(T.ATHAR[rows["ان"]][:2], (N, R))        # «إنّ: تنصب الاسم وترفع الخبر»
        self.assertEqual(T.ATHAR[rows[("كان", False, "ك")]][:2], (R, N))        # «ترفع كان المبتدا اسما والخبر تنصبه» (س1848)
        self.assertEqual(T.ATHAR[rows[("ظن", True, "ظ")]][:2], (N, N))        # «انصب بفعل القلب جزئي ابتدا» (س2795)
        self.assertEqual(T.ITAR[rows[("لام التعليل", False, "ل")]], ["shibh", "filiyya"])   # «تجرّ الاسمَ وتنصب المضارع»
        self.assertEqual(T.mizaj(rows[("لم", False, "ل")]), Z)
        self.assertIsNone(T.mizaj(rows[("هل", False, "ه")]))
        self.assertEqual(T.ITAR[rows[("الواو", False, "ا")]], ["tabi"])

    def test_aadad_al_malik(self):
        want = {"rafNasb": 13, "jarr": 14, "nasbNasb": 10, "jazmFilayn": 10, "tabi": 8, "nasbFil": 7, "nasbRaf": 6,
                "rafTawil": 6, "jazmFil": 4, "nida": 4, "jarrOrNasb": 3, "jarrOrNasbFil": 1, "none": 14}
        self.assertEqual({c: T.count(c) for c in T.CLASSES}, want)


class TestSuwar(unittest.TestCase):
    """الصورُ الثلاث: الاسميّةُ {رفع، نصب}² (س1445، 1848، 2340 «عكسُ ما لكان»، 2795)، والمزاجُ ثلاث، وشبهُ الجملة جرّ."""

    def test_ismiyya(self):
        self.assertEqual({T.ismi(g) for g in T.AMILAT} - {None}, {(R, R), (N, R), (R, N), (N, N)})

    def test_mizaj_shibh(self):
        self.assertEqual({T.mizaj(g) for g in T.AMILAT} - {None}, {R, N, Z})
        self.assertEqual({T.shibh(g) for g in T.AMILAT} - {None}, {J})


class TestAdad(unittest.TestCase):
    """العدُّ بالتوليد بالقوّة يطابق الصيغتين المبرهنتين؛ والأعدادُ الأولى حُسبت باليد: 37، 200، 852."""

    def test_awwal(self):
        self.assertEqual([len(T.anmat(d)) for d in range(3)], [37, 200, 852])

    def test_siyagh(self):
        for d in range(6):
            A = T.anmat(d)
            self.assertEqual(len(set(A)), len(A))
            self.assertEqual(3 * len(A) + 52, 163 * 4 ** d)
            self.assertEqual(29 * sum(T.waznJ(t) for t in A) + 1059, 19764 * 30 ** d)


class TestMutabaqa(unittest.TestCase):
    def test_lean(self):
        o = T.mutabaqa()
        self.assertEqual(o["natija"], (100, 100))
        self.assertEqual(o["asas"], (37, 37))
        self.assertTrue(o["ismi"] and o["mizaj"] and o["shibh"])
        self.assertTrue(all(v[2] for v in o["adad"].values()))


class TestJisr(unittest.TestCase):
    """الجسرُ على مرآة القانون: الحركاتُ الثلاث متناظرة، والسكونُ بعد ساكنٍ غير مدٍّ لا يُختم وصلًا."""

    def test_haraka(self):
        for q in range(97):
            for c in range(29):
                s = [Q.raw_step_c(Q.conflict, q, Q.to_slge(4 * c + v)) for v in range(3)]
                self.assertEqual(len({x == 96 for x in s}), 1)
                if s[0] != 96:
                    self.assertEqual(s, [1, 2, 3])

    def test_sukun(self):
        S = [4] + list(range(6, 37)) + [q for q in range(67, 96) if q != 69]
        for q in S:
            for c in range(29):
                s = Q.raw_step_c(Q.conflict, q, Q.to_slge(4 * c + 3))
                if q != 4:
                    self.assertFalse(Q.final_wasl(s))
                else:
                    self.assertTrue(s == 96 or 6 <= s < 35)


class TestShahid(unittest.TestCase):
    """«إِنَّ اللَّهَ غَفُورٌ» بخانات البوّابة: يقبلها القانون، ونمطُ إنّ (حرف، منصوب، مرفوع)."""

    def test_inna(self):
        import gate.api as G
        rows, lines = QV.load()
        toks = [t for l in lines for t in l.split(" ")]
        # الصورُ من المصحف المختوم نفسه (2:173 وأخواتها): «إنّ» ثمّ «الله» ثمّ «غفورٌ» برسمها
        i = next(i for i in range(len(toks) - 2) if [QV.rasm(t) for t in toks[i:i + 3]] == ["إن", "الله", "غفور"]
                 and toks[i + 2].endswith("\u064c"))
        cells = []
        for w in toks[i:i + 3]:
            a = G.enter(w.encode()).atoms
            cells.append([QV.code(x) for x in a])
        self.assertEqual([x // 4 for x in cells[2]], [18, 19, 26, 9, 24])      # غ ف و ر ن
        self.assertEqual(cells[2][3] % 4, 1)                                    # الراءُ مضمومة: علامةُ الرفع
        st = [Q.run_c(Q.conflict, 0, [Q.to_slge(a) for a in w]) for w in cells]
        self.assertTrue(Q.final_wasl(st[0]) and Q.final_wasl(st[1]) and Q.final_waqf(st[2]))
        self.assertEqual(T.nasaq(("mufrad", "nasbRaf")), [("harf", None), ("ism", N), ("ism", R)])


class TestMuhadhat(unittest.TestCase):
    def test_ya(self):
        rows, lines = QV.load()
        M, st = QV.muhadhat(rows, lines)
        self.assertEqual([QV.rasm(t) for t in M[(1, 1, 1)]], ["بسم"])
        self.assertEqual([QV.rasm(t) for t in M[(2, 21, 1)]], ["يا", "أيها"])   # «يَاأَيُّهَا» في MASAQ كلمةٌ واحدة


def _row(role, seg, k, inv="", case="", typ="Stem"):
    return {"Syntactic_Role": role, "Segmented_Word": seg, "Without_Diacritics": seg, "k": k,
            "Invariable_Declinable": inv, "Case_Mood": case, "Morph_type": typ}


class TestQaida(unittest.TestCase):
    """القاعدةُ G كما سُجّلت، على صفوفٍ مكتوبةٍ باليد."""

    def gov(self, rows, t1=False):
        import collections
        W = collections.defaultdict(list)
        for i, r in enumerate(rows):
            W[r["k"]].append(i)
        return QV.governor(rows, len(rows) - 1, W, t1)[0]

    def test_qawaid(self):
        v = lambda w: _row("فعل مضارع", "فعل", (1, 1, w), case="مرفوع")
        self.assertEqual(self.gov([_row("حرف جزم", "لم", (1, 1, 1)), v(2)]), Z)
        self.assertEqual(self.gov([_row("حرف مصدري ونصب", "أن", (1, 1, 1)), _row("", "لا", (1, 1, 1)), v(2)]), N)
        self.assertEqual(self.gov([_row("فاعل", "زيد", (1, 1, 1)), v(2)]), R)
        self.assertEqual(self.gov([_row("حرف عطف", "و", (1, 1, 1)), v(2)]), "tabi")
        shart = [_row("مبتدأ", "من", (1, 1, 1), inv="اسم شرط"), v(2)]
        self.assertEqual(self.gov(shart), R)                 # المسجَّل: الدورُ وحده
        self.assertEqual(self.gov(shart, t1=True), Z)        # ت1: العمودُ الآخر
        self.assertEqual(self.gov([_row("حرف شرط", "إذا", (1, 1, 1)), v(2)]), R)   # إذا لا تجزم (صفّ NONE)

    def test_tanwin_alama(self):
        self.assertEqual(QV.case_atom_index("غَفُورٌ", ("غَ", "فُ", "وْ", "رُ", "نْ")), 3)
        self.assertEqual(QV.case_atom_index("مِنْ", ("مِ", "نْ")), 1)
        self.assertEqual(QV.MARKER["الضمة"], 1)
        self.assertEqual(QV.MARKER["الفتحة (ممنوع من الصرف)"], 0)


class TestTanabbuat(unittest.TestCase):
    """تنبّؤاتُ المبرهنات على القياس المحفوظ: لا صورةَ تختلف فيها الحركاتُ الثلاث، ولا مجزومَ بالسكون ساكنٌ ما قبله وصلًا."""

    def test_qiyas(self):
        o = json.load(open(QV.OUT, encoding="utf-8"))
        b = o["B0"]
        self.assertEqual(b["الثلاثُ مختلفةٌ في صورة"], 0)
        self.assertEqual(b["مرخّصة بالفتح"], b["مرخّصة بالضم"])
        self.assertEqual(b["مرخّصة بالضم"], b["مرخّصة بالكسر"])
        self.assertEqual(b["بالسكون وصلًا (ساكن): مرخّصة"], 0)
        self.assertEqual(b["بالسكون وصلًا (مدّ): مرخّصة"], b["بالسكون وصلًا (مدّ): في cvvc"])
        self.assertNotIn("نقض: ساكنٌ قبل الآخر وصلًا", o["H5"])


if __name__ == "__main__":
    unittest.main(verbosity=1)
