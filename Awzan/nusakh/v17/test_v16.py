"""اختباراتُ v16: لين وسيطًا، والعيّنة، والتصنيفُ ومرآتُه في Lean. التوقّعاتُ من قراءة المودَعات لا من مخرج الشيفرة المفحوصة،
وكلُّ اختبارٍ يقتل طفرةً باسمها في `tafrat_v16.py`."""
from __future__ import annotations

import gzip
import json
import os
import random
import re
import sys
import unittest

CODE = os.environ.get("AWZAN17_CODE", "/home/claude/awzan17")
sys.path.insert(0, CODE)
import rabt_lane as RL  # noqa: E402
import tasnif as TS  # noqa: E402
import qiyas_tasnif as QT  # noqa: E402

OUT = "/home/claude/awzan17"
LA = TS.LA


class TestImla(unittest.TestCase):
    def test_mudaaaf(self):
        """«حَ لْ ل» في لين حَلّ: موضعان لا ثلاثة، والموضعُ الثاني خانتان (لامٌ ساكنة ثمّ لامٌ متحرّكة). [C1، C3]"""
        V = RL.imla("حَلْل")
        self.assertEqual([r for r, _ in V], ["حل"])
        F = V[0][1]
        self.assertEqual(len(F), 2)
        self.assertIn((91, 88), F[1])
        self.assertNotIn((91,), F[1])
        self.assertNotIn((88,), F[1])

    def test_mamduda(self):
        """«ءَاْ» أوّلَ الكلمة آ وجوبًا، وفي وسطها القراءتان. [C2]"""
        V = RL.imla("ءَاْمِر")
        self.assertEqual([r for r, _ in V], ["آمر"])
        self.assertEqual(V[0][1][0], [(112, 3)])
        self.assertEqual({r for r, _ in RL.imla("مَءَاْب")}, {"مآب", "مءاب"})        # مجموعةٌ لا ترتيب

    def test_layf_la_yataghayyar(self):
        """إعادةُ التقطيع لا تغيّر الليف: لكلّ صيغةٍ في عيّنةٍ من لين (البذرة 7). [C3]"""
        forms = RL.lane_forms()
        for form, _ in random.Random(7).sample(forms, 150):
            base = RL.RB.layf(RL.RB.alts(form))
            for _, F in RL.imla(form):
                self.assertEqual(RL.RB.layf(F), base, form)

    def test_bila_tadil(self):
        """بلا تعديلٍ تُعاد الصيغةُ كما هي، فالربطُ قبل التعديل هو التشغيلُ الأوّل."""
        self.assertEqual([r for r, _ in RL.imla("حَلْل", tadil=False)], ["حلل"])


class TestDarajaLane(unittest.TestCase):
    def test_jidhr(self):
        """ل3 تشترط جذرَ لين هو جذرُ AWN: «زَمَن» بجذر زمن 3، وبجذرٍ آخر 2. [C4]"""
        A, F, B = RL.RB.alts("زمن"), RL.imla("زَمَن")[0][1], RL.RB.alts("زَمَن")
        zmn = tuple(RL.RB.T.car(c) for c in "زمن")
        self.assertEqual(RL.daraja_lane(A, F, B, (zmn,), zmn), 3)
        self.assertEqual(RL.daraja_lane(A, F, B, (tuple(RL.RB.T.car(c) for c in "زمم"),), zmn), 2)

    def test_tul(self):
        """صيغةٌ بغير عدد الحروف لا تبلغ ل1."""
        self.assertEqual(RL.daraja_lane(RL.RB.alts("حل"), RL.imla("حَلْل", tadil=False)[0][1], RL.RB.alts("حلّ"), (), None), 0)

    def test_jadwal(self):
        """ما بلغ درجةً في الجدول يحقّق شروطَ ما تحتها إذا أُعيد حسابُه بصيغته (عيّنةٌ بالبذرة 9)."""
        rows = [l.rstrip("\n").split("\t") for l in gzip.open(f"{OUT}/rawabit/awn_kalima_lane/rawabit.tsv.gz", "rt",
                                                             encoding="utf-8")][1:]
        for r in random.Random(9).sample([r for r in rows if r[11] != "0"], 150):
            A, B = RL.RB.alts(r[2]), RL.RB.alts(r[4])
            ok = [RL.taqatu3(A, F, B) for _, F in RL.imla(r[12])]
            self.assertTrue(any(I is not None and all(I) for I in ok), r[:5])
            if int(r[11]) >= 2:
                self.assertTrue(any(I is not None and all(I) and RL.RB.layf(I) > 0 for I in ok), r[:5])


class TestAyyina(unittest.TestCase):
    def test_tuid(self):
        """عيّنةُ M3L تُعاد بالبذرة 1318: أوّلُها «وسال» وآخرُها «فنها» كما في `M3L_ayyina.txt`."""
        rows = [l.rstrip("\n").split("\t") for l in gzip.open(f"{OUT}/rawabit/awn_kalima_lane/rawabit.tsv.gz", "rt",
                                                             encoding="utf-8")][1:]
        S = random.Random(1318).sample([r for r in rows if r[11] == "3"], 40)
        self.assertEqual((S[0][0], S[-1][0]), ("وسال", "فنها"))
        txt = open(f"{OUT}/M3L_ayyina.txt", encoding="utf-8").read()
        self.assertIn("[1] مدخل «وسال»", txt)
        self.assertIn("[40] مدخل «فنها»", txt)

    def test_yadawi(self):
        rows = [l.rstrip("\n").split("\t") for l in open(f"{OUT}/yadawi_M3L.tsv", encoding="utf-8")
                if not l.startswith("#")][1:]
        self.assertEqual([int(r[0]) for r in rows], list(range(1, 41)))
        self.assertTrue(all(h in ("صحيح", "خطأ", "ملتبس") for _, h, _ in rows))
        with open(f"{OUT}/qiyas_lane.json", encoding="utf-8") as f:
            res = json.load(f)
        self.assertEqual(res["M3L"]["adad"], {"صحيح": 5, "ملتبس": 9, "خطأ": 26})


class TestMirat(unittest.TestCase):
    def test_muayyan(self):
        """المعيَّنُ يقف عند أوّل «لا حكم» ولا يتخطّاه. [C5]"""
        self.assertEqual(TS.muayyan(["ذات", LA, "كتاب"]), ["ذات"])
        self.assertEqual(TS.muayyan([LA, "جماد"]), [])

    def test_lcp_mushtarak(self):
        """أطولُ بادئةٍ مشتركة تقف عند أوّل اختلاف. [C6]"""
        self.assertEqual(TS.lcp([1, 2, 3], [1, 2, 4]), [1, 2])
        self.assertEqual(TS.lcp([1, 2, 3], [9, 2, 3]), [])
        self.assertEqual(TS.mushtarak([[1, 2, 3, 4], [1, 2, 5, 6], [1, 2, 3, 7]]), [1, 2])
        self.assertEqual(TS.mushtarak([[1, 2, LA, 4], [1, 2, 3, 4]]), [1, 2])

    def test_sinf(self):
        self.assertEqual(TS.sinf(1, [1, 2, LA]), (1, 2))
        self.assertIsNone(TS.sinf(2, [1, 2, LA]))


class TestFiaQism(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.T = TS.Shajara()

    def test_marasi(self):
        """من سطور data.noun وdata.verb: الحصانُ تحت equine فهو حيوان، والعُشبُ نبات، والوقتُ معنًى في noun.Tops (الملفّ 03)،
        وrun فعلٌ في الملفّ 38 (verb.motion)، وmany صفةٌ لا حكم."""
        T = self.T
        self.assertEqual(T.fia_qism("02374451-n"), {("ذات", "حيوان")})
        self.assertEqual(T.fia_qism("00007846-n"), {("ذات", "إنسان")})
        self.assertEqual(T.fia_qism("12205694-n"), {("ذات", "نبات")})
        self.assertEqual(T.fia_qism("05220461-n"), {("ذات", "جزء")})
        self.assertEqual(T.fia_qism("00028270-n"), {("معنى", "noun.Tops")})
        self.assertEqual(T.fia_qism("02066939-v"), {("حدث", "verb.motion")})
        self.assertEqual(T.fia_qism("01551633-a"), {(LA, LA)})

    def test_kull_almasarat(self):
        """substance أبواه 00020827 (matter، ذات) و13809207 (معنى): له القيمتان، ليفًا. [C7]"""
        self.assertEqual(self.T.fia_qism("00019613-n"), {("ذات", "جماد"), ("معنى", "noun.Tops")})

    def test_hayy_bila_qism(self):
        """fungus أبوه organism مباشرةً: حيٌّ بلا قسم، فقسمُه لا حكم لا جماد. [C8]"""
        self.assertEqual(self.T.fia_qism("12992868-n"), {("ذات", LA)})


class TestKhawass(unittest.TestCase):
    def test_ittifaq(self):
        """حيوانٌ وإنسان يتّفقان إلّا في العقل: خواصُّ الحيوان-الجنس في شجرة المالك. [C9]"""
        h, i = TS.SHAJARAT_ALMALIK["حيوان"], TS.SHAJARAT_ALMALIK["إنسان"]
        self.assertEqual(TS.ittifaq([h, i]), ("نعم", "نعم", "نعم", "نعم", LA))
        self.assertEqual(TS.ittifaq([h]), h)

    def test_qiraa(self):
        self.assertEqual(TS.khawass_qiraa(("ذات", LA, "ك", 1, "w"), True), ("نعم", "نعم", "نعم", LA, LA))
        self.assertEqual(TS.khawass_qiraa(("ذات", LA, "ك", 1, "w"), False), (LA,) * 5)


class TestMuda(unittest.TestCase):
    def test_tayin_bada(self):
        """على المودَع: ما عُيِّن للّفظ بادئةُ معيَّن كلِّ سلالة، ولا عمقَ 4، والعمقُ في الجدول طولُه."""
        for src in ("tayy", "lane"):
            S, _ = TS.silalat(src)
            U = {}
            with gzip.open(f"{OUT}/tasnif/{src}/umq.tsv.gz", "rt", encoding="utf-8") as f:
                next(f)
                for l in f:
                    r = l.rstrip("\n").split("\t")
                    U[r[0]] = int(r[2])
            self.assertEqual(set(U), set(S))
            for w, L in S.items():
                m = TS.mushtarak([s for s, _ in L])
                self.assertEqual(len(m), U[w])
                self.assertNotEqual(len(m), 4)
                for s, _ in L:
                    self.assertEqual(TS.muayyan(s)[:len(m)], m)

    def test_shajara(self):
        """شجرةُ الأصناف: الأبُ أصغرُ رقمًا، ومرتبتُه قبل مرتبة ابنه، ولا يتكرّر ابنٌ بقيمته تحت أبٍ واحد."""
        for src in ("tayy", "lane"):
            rows = [l.rstrip("\n").split("\t") for l in open(f"{OUT}/tasnif/{src}/asnaf.tsv", encoding="utf-8")][1:]
            rutba = {0: -1}
            seen = set()
            for raqm, ab, rt, qima, *_ in rows:
                raqm, ab = int(raqm), int(ab)
                self.assertLess(ab, raqm)
                rutba[raqm] = TS.RUTAB.index(rt)
                self.assertEqual(rutba[ab], rutba[raqm] - 1)
                self.assertNotIn((ab, qima), seen)
                seen.add((ab, qima))


class TestLeanJadwal(unittest.TestCase):
    def test_mutabaqa(self):
        """`AwzanTasnifJadwal.lean` يطابق ما يولّده المودَعُ الآن: المرتبتان الأوليان، وشواهدُ الألفاظ بعمقها ومعيَّنها."""
        import jadwal_lean as JL
        out = JL.mawad(TS.Shajara())
        txt = open(JL.LEAN, encoding="utf-8").read()
        for src, (asnaf, shawahid) in out.items():
            name = "Tayy" if src == "tayy" else "Lane"
            body = txt.split(f"def asnaf{name} : List (Nat × Nat × List Nat) := [")[1].split("]\n")[0] + "]"
            got = [(int(a), int(b), [int(x) for x in c.split(", ")]) for a, b, c in
                   re.findall(r"\((\d+), (\d+), \[([\d, ]+)\]\)", body)]
            self.assertEqual(got, asnaf)
            for w, d, Ls, m in shawahid:
                self.assertIn(f"theorem umq_{src}_{d} : umq s_{src}_{d} L_{src}_{d} = {d} := by decide", txt)
                self.assertEqual(len(m), d)


class TestQiyas(unittest.TestCase):
    def test_safa(self):
        """عقدةٌ فيها خمسةٌ أغلبُها ثلاثة: 3/5؛ وعقدةٌ فيها اثنان لا تُعدّ. [C10]"""
        lab = {"a": "X", "b": "X", "c": "X", "d": "Y", "e": "Y", "f": "Y", "g": "Y"}
        P, den = QT.safa({1: list("abcde"), 2: list("fg")}, lab)
        self.assertEqual((P, den), (0.6, 5))

    def test_p(self):
        """p لا يقلّ عن 1/1001، وما في الملفّ يطابق شرطَ RT. [C11]"""
        with open(f"{OUT}/qiyas_tasnif.json", encoding="utf-8") as f:
            res = json.load(f)
        for src in ("tayy", "lane"):
            self.assertGreaterEqual(res[src]["T2"]["p"], round(1 / 1001, 5))
            self.assertEqual(res[src]["T2"]["RT"], res[src]["T2"]["p"] < 0.01)
        r = QT.t2("tayy")
        self.assertEqual(r["p"], res["tayy"]["T2"]["p"])


if __name__ == "__main__":
    unittest.main()
