"""اختباراتُ v13: التوقّعاتُ باليد، أو من قياسٍ سابقٍ مستقلّ (v12)، لا من مخرج الشيفرة المفحوصة."""
import json
import os
import shutil
import sys
import tempfile
import unittest

sys.path.insert(0, "/home/claude/awzan13")
import ajnas_io as A
import marajic as R
import qiyas as Q

KNOWN = {"ءول", "ءخذ", "شبه", "ذلل", "مدد", "كتب", "شيء"}


class TestAwnNorm(unittest.TestCase):
    def test_norm(self):
        n = lambda s: R.awn_norm(s, KNOWN)
        self.assertEqual(n("أول"), ("ءول", "maqbul"))
        self.assertEqual(n("اخذ"), ("ءخذ", "maqbul"))
        self.assertEqual(n("شَبَه"), ("شبه", "maqbul"))
        self.assertEqual(n("ذَلل"), ("ذلل", "maqbul"))
        self.assertEqual(n("مد"), ("مدد", "maqbul"))
        self.assertEqual(n("شاء"), ("-", "alif_dakhil"))
        self.assertEqual(n("شأ\ufffd"), ("-", "talif"))
        self.assertEqual(n("دحرج"), ("-", "laysa_thulathi"))
        self.assertEqual(n("كتبة"), ("-", "ta_marbuta"))
        self.assertEqual(n("قرأ"), ("-", "laysa_fi_almuda"))

    def test_attach(self):
        d = tempfile.mkdtemp()
        p = f"{d}/t.tab"
        open(p, "w", encoding="utf-8").write(
            "# h\tarb\tx\ty\n1-n\tarb:lemma\tأخذ\n1-n\tarb:lemma:root\tأخذ\n1-n\tarb:lemma\tكتاب\n"
            "1-n\tarb:lemma:root\tكتب\n2-v\tarb:lemma\tشبه\n2-v\tarb:lemma:root\tشَبَه\n")
        rows = R.awn_rows(p, KNOWN)
        self.assertEqual(rows, [("1-n", "n", "أخذ", "أخذ", "ءخذ", "maqbul"), ("1-n", "n", "كتاب", "كتب", "كتب", "maqbul"),
                                ("2-v", "v", "شبه", "شَبَه", "شبه", "maqbul")])
        shutil.rmtree(d)


class TestMuda(unittest.TestCase):
    def test_wuqu_equals_membership(self):
        occ = {l.split("\t")[0]: sorted(set(int(x) for x in l.rstrip("\n").split("\t")[1].split()))
               for l in open(A.K.C + "mukhassas/membership.tsv", encoding="utf-8")}
        self.assertEqual({r: sorted(v) for r, v in A.Muda().udwiyya("wuqu").items()}, occ)

    def test_parent_smaller(self):
        M = A.Muda()
        self.assertTrue(all(a < n for n, a in M.ab.items() if a))
        self.assertEqual(M.ab[994], 959)

    def test_new_membership_from_manifest(self):
        """عضويّةٌ جديدة سطرٌ في البيان: «sharh_only» بلا شيفرة."""
        d = tempfile.mkdtemp()
        man = {"malaffat": {"wuqu": "wuqu.tsv.gz", "uqad": "uqad.tsv"}, "udwiyyat": {"sharh_only": ["sharh"], "jins": ["madkhal"]}}
        json.dump(man, open(f"{d}/manifest.json", "w"))
        open(f"{d}/uqad.tsv", "w").write("uqda\tab\tkitab\tunwan\n1\t0\tك\tت\n2\t1\tك\tت\n")
        import gzip
        with gzip.open(f"{d}/wuqu.tsv.gz", "wt", encoding="utf-8") as f:
            f.write("jidhr\tuqda\tnaw\tadad\nكلب\t1\tmadkhal\t2\nكلب\t2\tsharh\t5\nعسب\t2\tshahid\t1\n")
        M = A.Muda(d)
        self.assertEqual(M.udwiyya("sharh_only"), {"كلب": {2: 5}})
        self.assertEqual(M.udwiyya("jins"), {"كلب": {1: 2}})
        shutil.rmtree(d)


class TestQiyas(unittest.TestCase):
    def test_lane_regression(self):
        """لين بالصيغة الجديدة يعيد أرقام v12 بعينها."""
        v12 = json.load(open("/home/claude/awzan12/lane_ajnas.json"))
        got = Q.measure_mafatih("lane_en", R.manifest("lane_en"), A.Muda())
        for u, old in (("wuqu", "occurrence"), ("jins", "jins"), ("madkhal", "madkhal_only")):
            for k in ("pairs", "hits", "precision", "lift", "top1"):
                self.assertEqual(json.loads(json.dumps(got[u][k])), v12[old][k], (u, k))   # الصفُّ في JSON قائمة

    def test_mafahim_toy(self):
        """مرجعٌ ألعوبة: مفهومان، وكلُّ زوجٍ يشترك في عقدته. فالدقّة 100%، والعشوائيُّ نحو الثلث (لكلّ جذرٍ شريكٌ من ثلاثة)."""
        d = tempfile.mkdtemp()
        os.makedirs(f"{d}/ajnas")
        json.dump({"malaffat": {"wuqu": "wuqu.tsv.gz", "uqad": "uqad.tsv"}, "udwiyyat": {"wuqu": ["madkhal"], "jins": ["madkhal"]}},
                  open(f"{d}/ajnas/manifest.json", "w"))
        open(f"{d}/ajnas/uqad.tsv", "w").write("uqda\tab\tkitab\tunwan\n1\t0\tأ\t-\n2\t0\tب\t-\n")
        import gzip
        with gzip.open(f"{d}/ajnas/wuqu.tsv.gz", "wt", encoding="utf-8") as f:
            f.write("jidhr\tuqda\tnaw\tadad\nءءء\t1\tmadkhal\t1\nببب\t1\tmadkhal\t1\nتتت\t2\tmadkhal\t1\nثثث\t2\tmadkhal\t1\n")
        os.makedirs(f"{d}/marajic/t")
        open(f"{d}/marajic/t/j.tsv", "w").write("mafhum\tnaw_kalima\tlafz\tjidhr_awn\tjidhr\tqubul\n"
                                              "1-n\tn\tا\tا\tءءء\tmaqbul\n1-n\tn\tب\tب\tببب\tmaqbul\n"
                                              "2-n\tn\tت\tت\tتتت\tmaqbul\n2-n\tn\tث\tث\tثثث\tmaqbul\n")
        old = R.BASE
        R.BASE = f"{d}/marajic"
        try:
            got = Q.measure_mafahim("t", {"jadwal": "j.tsv"}, A.Muda(f"{d}/ajnas"))
        finally:
            R.BASE = old
            shutil.rmtree(d)
        self.assertEqual((got["S"], got["uqda"]["jins"]["P"]), (2, 100.0))
        self.assertTrue(30 < got["uqda"]["jins"]["B"] < 37)
        self.assertTrue(2.7 < got["uqda"]["jins"]["lift"] < 3.3)


if __name__ == "__main__":
    unittest.main()
