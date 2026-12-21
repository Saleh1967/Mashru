"""اختباراتُ v12: التوقّعاتُ باليد من أعراف الطبعة، ومن مودَع المالك (`ajnas.tsv`)، ومن قيمٍ معروفة؛ لا من مخرج الشيفرة."""
import re
import sys
import unittest

sys.path.insert(0, "/home/claude/awzan12")
import madakhil as K
import lane_ajnas as LA
import qabiliyya_q as QQ
import shajara as SH


def kinds(lines):
    return [(w, k) for w, k in K.classify(lines)]


class TestClassify(unittest.TestCase):
    def test_isnad_mawsuf_shahid(self):
        got = kinds(["# أبو عبيد امرأة فتخاء إذا ارتفع ثدياها وأنشد (قول ... قول) صاحب العين عسب الكلب"])
        want = [("أبو", "isnad"), ("عبيد", "isnad"), ("امرأة", "mawsuf"), ("فتخاء", "madkhal"), ("إذا", "sharh"),
                ("ارتفع", "sharh"), ("ثدياها", "sharh"), ("وأنشد", "shahid"), ("قول", "shahid"), ("قول", "shahid"),
                ("صاحب", "isnad"), ("العين", "isnad"), ("عسب", "madkhal"), ("الكلب", "sharh")]
        self.assertEqual(got, want)

    def test_dash(self):
        got = dict(kinds(["# قال أبو علي وقد تقدم أن الوطباء - الضخمة الثدي"]))
        self.assertEqual(got["الوطباء"], "madkhal")        # شرطةُ الطبعة بعد المدخل
        self.assertEqual(got["الضخمة"], "sharh")

    def test_yuqal_li(self):
        got = dict(kinds(["# ثابت، يقال للسان المقول"]))
        self.assertEqual((got["للسان"], got["المقول"]), ("sharh", "madkhal"))

    def test_quran_reversed(self):
        got = kinds(["# أبو عبيد استودعته وقوله تعالى) فمستقر ومستودع (المستودع - ما في الأرحام"])
        d = {}
        for w, k in got:
            d.setdefault(w, k)
        self.assertEqual((d["فمستقر"], d["ومستودع"]), ("shahid", "shahid"))
        self.assertEqual(d["المستودع"], "madkhal")

    def test_witness_invariance(self):
        body = ["# أبو زيد كلبة مجح قد عظم بطنها"]
        base = [w for w, k in kinds(body) if k in K.JINS]
        more = [w for w, k in kinds(body + ["# وأنشد (فهن يعلكن حدائداتها ... كلبة)", "# وفي الحديث كلب عقور"])
                if k in K.JINS]
        self.assertEqual(base, more)


class TestDeposit(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.ns, cls.d, cls.kk = K.build()
        cls.book = {nd["id"]: nd["book"] for nd in cls.ns}
        cls.J = K.jins_of(cls.kk)

    def test_subset(self):
        occ = K.occurrence()
        self.assertTrue(all(n in set(occ[r]) for r, c in self.J.items() for n in c))

    def test_owner_rows(self):
        """صفوفُ المالك في `ajnas.tsv`: كتابُ الجنس من كتب جذره بالمدخل، لكلّ صفٍّ له جذرٌ واحد."""
        rows = [l.split("\t") for l in open(K.C + "mukhassas/ajnas.tsv", encoding="utf-8").read().splitlines()[1:]]
        n = 0
        for jins, node, line, title, bk in rows:
            rs = self.d.get(K.G.fold(jins))
            if rs and len(rs) == 1:
                n += 1
                self.assertIn(bk, {self.book[x] for x in self.J.get(rs[0], {})}, jins)
        self.assertEqual(n, 4)                         # الإنسان، الكلب، النمل، الإبل (الحيات والحجر بلا جذرٍ واحد)

    def test_isnad_not_genus(self):
        """جذورُ أسماء الرواة: «أبو» (ءبو) و«السكيت» (سكت) لا تكاد تدخل الجنس."""
        self.assertLessEqual(len(self.J.get("ءبو", {})), 2)
        self.assertLessEqual(len(self.J.get("سكت", {})), 10)


class TestLane(unittest.TestCase):
    def test_key(self):
        self.assertEqual(LA.lane_key("اب"), "ءبب")
        self.assertEqual(LA.lane_key("ابل"), "ءبل")
        self.assertEqual(LA.lane_key("اتى"), "ءتي")
        self.assertIsNone(LA.lane_key("دحرج"))

    def test_wilson(self):
        self.assertEqual(LA.wilson(5, 10), (23.66, 76.34))

    def test_keywords(self):
        self.assertTrue(LA.RX["كتاب الإبل"].search("a she-camel that"))
        self.assertTrue(LA.RX["كتاب السباع"].search("a beast of prey"))
        self.assertFalse(LA.RX["كتاب الطير"].search("birdlime"))


class TestQabiliyya(unittest.TestCase):
    def test_nominal(self):
        self.assertFalse(QQ.nominal("SUBJ_PRON"))
        self.assertFalse(QQ.nominal("PVSUFF_SUBJ:3MP"))
        self.assertFalse(QQ.nominal("REL_PRON"))
        self.assertTrue(QQ.nominal("NOUN_CONCRETE"))
        self.assertTrue(QQ.nominal("ADJ_QUALIT"))


class TestShajara(unittest.TestCase):
    def test_lean_table(self):
        src = open("/home/claude/awzan/lean/AwzanJinsShajara.lean", encoding="utf-8").read()
        lean = [tuple(map(int, t)) for t in re.findall(r"\((\d+),(\d+)\)", src.split("def shajara")[1].split("def abOf")[0])]
        self.assertEqual(lean, SH.rows(K.nodes()))

    def test_lean_example(self):
        """شاهدُ `kalb_ushb`: رمزُ الجذر ترتيبُه في `membership.tsv`، و«عسب» مدخلٌ في 994 و«قول» ليس مدخلًا فيها."""
        src = open("/home/claude/awzan/lean/AwzanJinsShajara.lean", encoding="utf-8").read()
        code = {r: i + 1 for i, r in enumerate(sorted(K.occurrence()))}
        self.assertIn(f"[(994, {code['عسب']})]", src)
        self.assertIn(f"(silsila abOf 3 994) {code['قول']} = .laHukm", src)
        ns, d, kk = K.build()
        M = K.jins_of(kk, ("madkhal",))
        self.assertIn(994, M["عسب"])
        self.assertNotIn(994, M.get("قول", {}))

    def test_kitab_parent(self):
        R = dict(SH.rows(K.nodes()))
        self.assertEqual(R[994], 959)                  # «الكلاب وإرادتها» تحت «كتاب السباع» (العقدة 959)
        self.assertEqual(R[959], 0)


if __name__ == "__main__":
    unittest.main()
