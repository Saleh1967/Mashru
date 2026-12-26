"""اختباراتُ v17: القاعدة R وشهودُها، والفوق‌هندسيّ، وسلّمُ المراتب، ومطابقةُ Lean. التوقّعاتُ مكتوبةٌ باليد أو معدودةٌ من
المودَع بغير الدالّة المفحوصة، وكلُّ اختبارٍ يقتل طفرةً باسمها في `tafrat_v17.py`."""
from __future__ import annotations

import csv
import gzip
import json
import os
import re
import sys
import unittest
from collections import Counter, defaultdict

CODE = os.environ.get("AWZAN18_CODE", "/home/claude/awzan18")
sys.path.insert(0, CODE)
import fasl_mashhud as FM  # noqa: E402
import sullam_maratib as SM  # noqa: E402

OUT = "/home/claude/awzan18"
D, M, N = "ذات", "معنى", None


def rows():
    with open(f"{OUT}/fasl/mafahim.tsv", encoding="utf-8") as f:
        return list(csv.DictReader(f, delimiter="\t"))


class TestQaida(unittest.TestCase):
    def test_hukm(self):
        """شاهدان للمعنى ولا شاهدَ للذات: مقلوب. وشاهدٌ واحد: موروث. وشاهدان مع شاهدٍ للموروث: تعارض. [K1، K2]"""
        self.assertEqual(FM.qaida(D, (M, M, N)), ("maqlub", M))
        self.assertEqual(FM.qaida(D, (M, N, N)), ("mawruth", D))
        self.assertEqual(FM.qaida(D, (D, M, M)), ("taarud", None))
        self.assertEqual(FM.qaida(M, (D, N, N)), ("mawruth", M))

    def test_thabit(self):
        """الثابتُ ما شهدت له الأسرُ الثلاث. [K3]"""
        self.assertTrue(FM.thabit(D, (M, M, M)))
        self.assertFalse(FM.thabit(D, (M, M, N)))

    def test_sarima(self):
        """الصارمة لا تقلب بـWN وAR وحدهما."""
        self.assertEqual(FM.qaida_sarima(D, (M, M, N)), ("mawruth", D))
        self.assertEqual(FM.qaida_sarima(D, (N, M, M)), ("maqlub", M))


class TestShuhud(unittest.TestCase):
    def test_wn(self):
        """noun.group وnoun.Tops لا يشهدان. [K4]"""
        self.assertEqual(FM.wn_shahid("noun.process"), M)
        self.assertEqual(FM.wn_shahid("noun.artifact"), D)
        self.assertIsNone(FM.wn_shahid("noun.group"))
        self.assertIsNone(FM.wn_shahid("noun.Tops"))

    def test_qawalib(self):
        """سبعةُ قوالب، واحدٌ لكلّ وزن، ولا خانةَ ثابتةً فيها من حرفٍ أصليّ. [K5]"""
        Q = FM.qawalib()
        self.assertEqual(sorted(n for n, _ in Q), sorted(n for _, _, n in FM.AMTHILA))

    def test_ar(self):
        """«اِبْتِلاع» من بلع افتعالٌ يشهد. و«إِكْرام» من كرم إفعال. و«كِتاب» من كتب لا يشهد. [K6]"""
        Q = FM.qawalib()
        self.assertEqual(FM.ar_shahid([("اِبْتِلاع", "بلع")], Q)[0], M)
        self.assertEqual(FM.ar_shahid([("إِكْرام", "كرم")], Q)[2], "إفعال")
        self.assertIsNone(FM.ar_shahid([("كِتاب", "كتب")], Q)[0])

    def test_mk(self):
        """«يلفخه لفخا» تشهد للفْخ، و«يكتب كتابة» للكتابة. و«يقرأ لفخا» لا تشهد: ليس في الفعل حروفُ الجذر. [K7]"""
        idx = FM.fihris_alsigha(["يلفخه", "لفخا", "يكتب", "كتابة"])
        self.assertEqual(FM.mk_shahid([("لَفْخ", "لفخ")], idx)[0], M)
        self.assertEqual(FM.mk_shahid([("كِتابة", "كتب")], idx)[0], M)
        idx2 = FM.fihris_alsigha(["يقرأ", "لفخا"])
        self.assertIsNone(FM.mk_shahid([("لَفْخ", "لفخ")], idx2)[0])


class TestP1(unittest.TestCase):
    def test_fawqhandasi(self):
        """عشرةٌ فيها ثلاثةُ نجاح، وسحبُ اثنين كلاهما نجاح: 3/45. [K8]"""
        self.assertAlmostEqual(FM.fawqhandasi(10, 3, 2, 2), 3 / 45)
        self.assertAlmostEqual(FM.fawqhandasi(10, 3, 2, 0), 1.0)

    def test_P1(self):
        """أرقامُ P1 في الملفّ تطابق عدَّ الجدول نفسه."""
        R = rows()
        pop = [r for r in R if r["v_T"] == D]
        maq = [r for r in pop if r["natija"] == "maqlub"]
        with open(f"{OUT}/fasl/qiyas_fasl.json", encoding="utf-8") as f:
            P1 = json.load(f)["P1"]
        self.assertEqual((P1["jumhur_dhat"], P1["maqlub"], P1["maqlub_taht_process"]),
                         (len(pop), len(maq), sum(r["process"] == "True" for r in maq)))
        # كانا 24 و23 قبل إصلاح مفتاح MK الذي كشفه K7 (ألفُ النصب بحاملٍ خاطئ)، فصارا 44 و40.
        self.assertEqual((P1["maqlub"], P1["maqlub_taht_process"]), (44, 40))
        self.assertTrue(P1["p"] < 0.01)

    def test_yadawi(self):
        """التعليمُ على عيّنة البذرة 1720 من المقلوب (44 فوق الأربعين)، بترتيبها."""
        import random
        with open(f"{OUT}/yadawi_P2.tsv", encoding="utf-8") as f:
            y = [l.rstrip("\n").split("\t") for l in f if not l.startswith("#")][1:]
        maq = sorted(r["mafhum"] for r in rows() if r["natija"] == "maqlub")
        self.assertEqual([r[1] for r in y], random.Random(1720).sample(maq, 40))
        self.assertEqual(Counter(r[2] for r in y), {"صحيح": 34, "ملتبس": 3, "خطأ": 3})


class TestSullam(unittest.TestCase):
    def S(self):
        L = [{"F": "A", "s": "a", "w": 1}, {"F": "A", "s": "a", "w": 2}, {"F": "B", "s": "a", "w": 3},
             {"F": "B", "s": "b", "w": 4}, {"F": "B", "s": "b", "w": 5}]
        return {i: [l] for i, l in enumerate(L)}

    def test_naqawa(self):
        """الصنفُ a: اثنان تحت A وواحدٌ تحت B، والصنفُ b: اثنان تحت B؛ فالنقاء (2+2)/5. [K9]"""
        self.assertEqual(SM.naqawa(self.S(), "s", "F"), (0.8, 5))

    def test_yaqsim(self):
        S = {0: [{"F": "A", "s": "a"}], 1: [{"F": "B", "s": "b"}]}
        self.assertFalse(SM.yaqsim(S, "s", "F"))
        self.assertTrue(SM.yaqsim(self.S(), "s", "F"))

    def test_lcs(self):
        """المتّفقُ عليه ما في السلسلتين بترتيبه. [K10]"""
        self.assertEqual(SM.lcs(["F", "Q", "P1"], ["F", "Q", "P2", "P1"]), ["F", "Q", "P1"])

    def test_tawfiq(self):
        """صنفُ a أبوه الأغلب A، فما كان منه تحت B يُسحب. [K11]"""
        S = {i: [dict(l, **{"w": i})] for i, l in enumerate([{"F": "A", "Q": "a"}, {"F": "A", "Q": "a"}, {"F": "B", "Q": "a"}])}
        A = SM.tawfiq(S, ["F", "Q"])
        self.assertEqual([A[i][0][1] for i in range(3)], ["a", "a", None])

    def test_natija(self):
        """السلسلتان والمتّفقُ عليه كما في `sullam.json`، ونقاءُ الكتاب والعقدة بالفئة دون τ في المصدرين."""
        with open(f"{OUT}/maratib/sullam.json", encoding="utf-8") as f:
            r = json.load(f)
        self.assertEqual((r["tayy"]["silsila"], r["lane"]["silsila"]), (["F", "Q", "P1"], ["F", "Q", "P2", "P1"]))
        self.assertEqual((r["muttafaq"], r["mutanaza"]), (["F", "Q", "P1"], ["P2"]))
        for src in ("tayy", "lane"):
            for s in ("K", "B"):
                self.assertLess(r[src]["naqawa_bil_fia"][s][0], SM.TAU)

    def test_tadakhul_tamm(self):
        """على المودَع بعد التوفيق: كلُّ جنسٍ قريبٍ معيَّنٍ تحت (فئةٍ، قسمٍ) واحد."""
        for src in ("tayy", "lane"):
            par = defaultdict(set)
            with gzip.open(f"{OUT}/maratib/{src}/silalat.tsv.gz", "rt", encoding="utf-8") as f:
                next(f)
                for l in f:
                    F, Q, P1 = l.split("\t")[:3]
                    if P1 != "لا حكم":
                        par[P1].add((F, Q))
            self.assertTrue(all(len(v) == 1 for v in par.values()))


class TestLean(unittest.TestCase):
    def test_jadwal(self):
        """جدولُ `AwzanFaslJadwal.lean` يطابق الجدول: عددُ الصفوف، وكلُّ حكم."""
        with open("/home/claude/awzan/lean/AwzanFaslJadwal.lean", encoding="utf-8") as f:
            txt = f.read()
        body = txt.split("def jadwal : List (Fia × Shuhud × Natija × Bool) := [")[1].split("]\n")[0]
        got = re.findall(r"\(\.(dhat|mana), ⟨([NDM]), ([NDM]), ([NDM])⟩, (\.mawruth|\.taarud|\(\.maqlub \.(?:dhat|mana)\)), (true|false)\)", body)
        R = [r for r in rows() if r["v_T"] in (D, M)]
        self.assertEqual(len(got), len(R))
        sh = {D: "D", M: "M", "-": "N"}
        for g, r in zip(got, R):
            self.assertEqual(g[1:4], (sh[r["wn"]], sh[r["ar"]], sh[r["mk"]]))
            self.assertEqual(g[4].startswith("(.maqlub"), r["natija"] == "maqlub")


if __name__ == "__main__":
    unittest.main()
