"""اختباراتُ v10: التوقّعاتُ باليد من نصّ ج3 وقطر الندى، لا من مخرج الشيفرة."""
import unittest
import dalala as D
import irab as R
import awamil_q as A
import nisab as N


class Dalala(unittest.TestCase):
    def test_rasm_pattern(self):                  # مكتوب ← م ف ع و ل؛ قال ← ف (ع=ا) ل؛ مدّ ← م (د مطويٌّ مثلان)
        self.assertEqual(D.rasm_pattern("مكتوب", "كتب"), (("F", "م"), ("R", 0), ("R", 1), ("F", "و"), ("R", 2)))
        self.assertEqual(D.rasm_pattern("قال", "قول"), (("R", 0), ("W", 1, "ا"), ("R", 2)))
        self.assertEqual(D.rasm_pattern("مد", "مدد"), (("R", 0), ("G", 1)))

    def test_affix_segmentation(self):            # ءبزت: جذعٌ «ءبز» ولاحقةُ التاء
        tab = {(("R", 0), ("R", 1), ("R", 2)): {"فعل ماض": 1}}
        roles, segs = D.roles_of("ءبزت", "ءبز", tab)
        self.assertEqual(roles, ["فعل ماض"])
        self.assertIn(("", (("R", 0), ("R", 1), ("R", 2)), "ت"), segs)

    def test_parts(self):                         # الفعلُ حدثٌ وزمن (ج3 374)؛ والعلمُ جزئيّ لا أصلَ فيه
        self.assertEqual(D.PARTS["فعل ماض"], ["أصل", "زمن ماض"])
        self.assertIn("فعل ماض", D.EVENT)
        self.assertNotIn("علم", D.EVENT)


class Irab(unittest.TestCase):
    def test_alama(self):                         # قطر الندى: الستّة تُجرّ بالياء، والأمثلة تُنصب بحذف النون، والجزمُ بحذف حركة
        self.assertEqual(R.alama("sitta", "jarr"), "ya")
        self.assertEqual(R.alama("amthila", "nasb"), "hadhfNun")
        self.assertEqual(R.alama("asl", "jazm"), "sukun")
        self.assertEqual(R.alama("jamMuannath", "nasb"), "kasra")

    def test_bab(self):
        d = lambda stem, feat, pos, det=False: {"stem": stem, "feat": "STEM|POS:" + pos + "|" + feat, "pos": pos,
                                                 "suf1s": False, "det": det}
        self.assertEqual(R.bab_of(d("Ea`lamiyna", "LEM:Ea`lamiyn|ROOT:Elm|MP|GEN", "N", True), "NOUN_ABSTRACT", False),
                         "jamMudhakkar")
        self.assertEqual(R.bab_of(d("jan~a`tK", "LEM:jan~ap|ROOT:jnn|FP|INDEF|GEN", "N"), "NOUN_CONCRETE", False),
                         "jamMuannath")
        self.assertEqual(R.bab_of(d("<ibora`hiyma", "LEM:<iboraAhiym|M|GEN", "PN"), "NOUN_PROP", False), "mamnu")
        self.assertEqual(R.bab_of(d("nuwHK", "LEM:nuwH|M|GEN", "PN"), "NOUN_PROP_FOREIGN", False), "asl")


class Awamil(unittest.TestCase):
    def test_link(self):                          # «من» جارّة، و«لم» جازمة، و«إنّ» تنصب الاسم
        self.assertEqual(A.LINK[("P", "min")], ("من", "JARR"))
        self.assertEqual(A.LINK[("NEG", "lam")], ("لم", "JAZM_FIL"))
        self.assertEqual(A.WANT["JARR"], "GEN")
        self.assertEqual(A.WANT["NASB_RAF"], "ACC")


class Nisab(unittest.TestCase):
    def test_nisba(self):                         # ج3 363: الإسنادية، التقييدية، الإضافية
        self.assertEqual(N.nisba("فاعل"), "إسنادية")
        self.assertEqual(N.nisba("اسم فعل ناسخ"), "إسنادية")
        self.assertEqual(N.nisba("اسم لا النافية للجنس"), "إسنادية")
        self.assertEqual(N.nisba("نعت"), "تقييدية")
        self.assertEqual(N.nisba("مضاف إليه"), "إضافية")
        self.assertEqual(N.nisba("اسم مجرور"), "إضافية")
        self.assertEqual(N.nisba("اسم معطوف"), "تابع")
        self.assertEqual(N.nisba("حرف جر"), "أداة")
        self.assertEqual(N.nisba("لا النافية للجنس"), "أداة")


if __name__ == "__main__":
    unittest.main()
