"""اختباراتُ v14: توقّعاتُها باليد، أو من قراءةٍ مستقلّة لملفّات WordNet، لا من مخرج الشيفرة المفحوصة."""
import gzip
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import unittest

sys.path.insert(0, "/home/claude/awzan14")
sys.path.insert(0, "/home/claude/awzan13")
import shajara_wn as W
import ajnas_io as A
import marajic as R
import qiyas as Q

WN = "/home/claude/dl_wn_x/wordnet"


class TestParse(unittest.TestCase):
    def test_line(self):
        s = W.parse_line("00001930 03 n 02 physical_entity 0 phys 0 003 @ 00001740 n 0000 ~ 00002452 n 0000 "
                         "@i 00002684 n 0000 | an entity")
        self.assertEqual(s, {"id": "00001930-n", "lexf": 3, "words": ["physical_entity", "phys"],
                             "ab": ["00001740-n", "00002684-n"]})

    def test_satellite(self):
        s = W.parse_line("00002312 00 s 01 abaxial 0 001 & 00002098 a 0000 | facing away")
        self.assertEqual((s["id"], s["ab"]), ("00002312-a", []))

    def test_number(self):
        S = {"1-n": {"ab": []}, "2-n": {"ab": ["1-n"]}, "3-n": {"ab": ["1-n"]}, "4-n": {"ab": ["2-n", "3-n"]},
             "9-v": {"ab": []}}
        self.assertEqual(W.number(S), {"1-n": (1, 0), "9-v": (2, 0), "2-n": (3, 1), "3-n": (4, 1), "4-n": (5, 3)})


class TestRealTree(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows = R.read_tsv(f"{R.BASE}/wn_shajara/shajara.tsv")
        cls.ab = {int(r["raqm"]): int(r["ab"]) for r in cls.rows}
        cls.id_of = {int(r["raqm"]): r["mafhum"] for r in cls.rows}
        cls.raqm = {r["mafhum"]: int(r["raqm"]) for r in cls.rows}

    def test_count_and_parent(self):
        self.assertEqual(len(self.rows), 82115 + 13767 + 18156 + 3621)   # grep -c لأسطر data.* بلا رأس الرخصة
        self.assertTrue(all(a < n for n, a in self.ab.items()))

    def test_chain_independent_reader(self):
        """سلالةُ «dog» (02084071-n) بقراءةٍ مستقلّة: أوّلُ « @ » أو « @i » في سطر data.noun، حتّى لا أب."""
        lines = {l[:8]: l for l in open(f"{WN}/data.noun", encoding="utf-8") if not l.startswith("  ")}
        want, off = [], "02084071"
        while off:
            want.append(f"{off}-n")
            m = re.search(r" @i? (\d{8}) n ", lines[off].split(" | ")[0])
            off = m.group(1) if m else None
        got = [self.id_of[n] for n in Q.silsila(self.ab, self.raqm["02084071-n"])]
        self.assertEqual(got, want)
        self.assertEqual(len(want), 14)


def toy(d, with_adj=False):
    os.makedirs(f"{d}/ajnas")
    json.dump({"malaffat": {"wuqu": "wuqu.tsv.gz", "uqad": "uqad.tsv"}, "udwiyyat": {"wuqu": ["madkhal"], "jins": ["madkhal"]}},
              open(f"{d}/ajnas/manifest.json", "w"))
    open(f"{d}/ajnas/uqad.tsv", "w").write("uqda\tab\tkitab\tunwan\n1\t0\tأ\tأ\n2\t0\tب\tب\n")
    with gzip.open(f"{d}/ajnas/wuqu.tsv.gz", "wt", encoding="utf-8") as f:
        f.write("jidhr\tuqda\tnaw\tadad\nءءء\t1\tmadkhal\t1\nببب\t1\tmadkhal\t1\nتتت\t2\tmadkhal\t1\nثثث\t2\tmadkhal\t1\n")
    os.makedirs(f"{d}/marajic/awn")
    json.dump({"jadwal": "j.tsv"}, open(f"{d}/marajic/awn/manifest.json", "w"))
    j = ("mafhum\tnaw_kalima\tlafz\tjidhr_awn\tjidhr\tqubul\n6-n\tn\tا\tا\tءءء\tmaqbul\n7-n\tn\tب\tب\tببب\tmaqbul\n"
         "8-n\tn\tت\tت\tتتت\tmaqbul\n9-n\tn\tث\tث\tثثث\tmaqbul\n")
    if with_adj:
        j += "10-a\ta\tا\tا\tءءء\tmaqbul\n11-a\ta\tت\tت\tتتت\tmaqbul\n"
    open(f"{d}/marajic/awn/j.tsv", "w").write(j)
    os.makedirs(f"{d}/marajic/sh")
    # T ← p2، q2 ← p، q ← (a1، b1)، (c1، d1)؛ فالسلفُ على خطوتين يجمع a1 وb1 بـp، وc1 وd1 بـq، ولا يجمع a1 وc1
    open(f"{d}/marajic/sh/s.tsv", "w").write(
        "raqm\tab\tmafhum\tlexname\tlafz\n1\t0\tT-n\tnoun.Tops\tT\n2\t1\tp2-n\tnoun.X\tp2\n3\t1\tq2-n\tnoun.Y\tq2\n"
        "4\t2\tp-n\tnoun.X\tp\n5\t3\tq-n\tnoun.Y\tq\n6\t4\t6-n\tnoun.X\ta1\n7\t4\t7-n\tnoun.X\tb1\n8\t5\t8-n\tnoun.Y\tc1\n"
        "9\t5\t9-n\tnoun.Y\td1\n10\t0\t10-a\tadj.all\tj1\n11\t0\t11-a\tadj.all\tj2\n")


class TestMeasureToy(unittest.TestCase):
    def run_toy(self, with_adj=False):
        d = tempfile.mkdtemp()
        toy(d, with_adj)
        old = R.BASE
        R.BASE = f"{d}/marajic"
        try:
            return Q.measure_shajara("sh", {"jadwal": "s.tsv", "rabt": "awn", "udwiyyat": ["jins"]}, A.Muda(f"{d}/ajnas"))
        finally:
            R.BASE = old
            shutil.rmtree(d)

    def test_toy(self):
        r = self.run_toy()["jins"]
        self.assertEqual(r["azwaj"], 2)
        for lvl in ("jins_wordnet", "qaraba"):
            self.assertEqual(r[lvl]["P"], 100.0)
            self.assertTrue(30 < r[lvl]["B"] < 37, (lvl, r[lvl]["B"]))   # لكلّ جذرٍ شريكٌ من ثلاثة

    def test_adjectives_ignored(self):
        r = self.run_toy(with_adj=True)["jins"]
        self.assertTrue(30 < r["jins_wordnet"]["B"] < 37, r["jins_wordnet"]["B"])


class TestReproducible(unittest.TestCase):
    def test_hash_seed(self):
        """القياسُ لا يتبع بذرةَ تجزئة بايثون."""
        outs = []
        for seed in ("3", "4"):
            env = dict(os.environ, PYTHONHASHSEED=seed)
            subprocess.run(["python3", "/home/claude/awzan13/qiyas.py"], env=env, capture_output=True, check=True)
            outs.append(open("/home/claude/awzan13/qiyas.json", "rb").read())
        self.assertEqual(outs[0], outs[1])


if __name__ == "__main__":
    unittest.main()
