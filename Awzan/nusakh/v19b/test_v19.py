"""اختباراتُ v19. التوقّعاتُ مستقلّةٌ عن الشيفرة المفحوصة: أمثلةٌ باليد، وعدٌّ بالاستيفاء، وجدولُ أوزان 21 منقولًا من
تقريره، ومخرجُ Lean لقارئ أوزان 22، وقياسُ v18. وكلُّ اختبارٍ تقتله طفرةٌ مسمّاة في `tafrat_v19.py`."""
from __future__ import annotations

import collections
import itertools
import json
import os
import random
import sys
import unittest

CODE = os.environ.get("AWZAN20_CODE", "/home/claude/awzan20")
sys.path.insert(0, CODE)
import mughlaq as M  # noqa: E402
import qanun_mirror as Q  # noqa: E402

OUT = "/home/claude/awzan20"
LEAN = "/home/claude/awzan/lean/AwzanMughlaq.lean"
W = [q for q in range(97) if q != 5 and not (37 <= q <= 66)]


class TestKhana(unittest.TestCase):
    def test_taqabul(self):
        """القاف المضمومة 81 والمفتوحة 80 (كما في تقرير أوزان 23)، والهمزةُ الساكنة 115. [M5]"""
        self.assertEqual(M.khana(20, 1), 81)
        self.assertEqual(M.khana(20, 0), 80)
        self.assertEqual(M.khana(28, 3), 115)
        self.assertEqual(M.tahlil(81), (20, 1))
        kull = {M.khana(c, v) for c in range(29) for v in range(4)}
        self.assertEqual(kull, set(range(116)))
        self.assertTrue(all(M.khana(*M.tahlil(a)) == a for a in range(116)))


class TestQanun(unittest.TestCase):
    def test_mughlaq(self):
        """كلُّ حالةٍ وكلُّ رمزٍ إلى حالةٍ دون 97. [M6]"""
        self.assertTrue(all(Q.raw_step_c(Q.conflict, q, a) < 97 for q in range(200) for a in range(300)))
        self.assertEqual(Q.run_c(Q.conflict, 0, [Q.to_slge(a) for a in [69, 31, 9, 95]]), 96)   # «عُدْتُمْ» ميتة


class TestAdad(unittest.TestCase):
    def test_istifa(self):
        """المتّجه = الاستيفاء للطولين 1 و2 (عدٌّ مستقلّ). [M4]"""
        for fin in (Q.final_wasl, Q.final_waqf):
            for n in (1, 2):
                brute = sum(fin(Q.run_c(Q.conflict, 0, w)) for w in itertools.product(range(116), repeat=n))
                self.assertEqual(M.sadaa(fin, n)[0], brute)

    def test_awzan21(self):
        """الأطوالُ 1–5 كما في جدول أوزان 21 (`combinatorics/README_AR.md`)، منقولةً باليد. [M4، M6]"""
        wasl = [84, 9436, 987840, 104650672, 11059529712]
        waqf = [84, 9436, 1052128, 110116720, 11666282992]
        v, u = M.sadaa(Q.final_wasl, 5), M.sadaa(Q.final_waqf, 5)
        self.assertEqual(v[0], wasl[4])
        self.assertEqual(u[0], waqf[4])
        self.assertEqual([M.sadaa(Q.final_wasl, n)[0] for n in range(1, 5)], wasl[:4])
        self.assertEqual([M.sadaa(Q.final_waqf, n)[0] for n in range(1, 5)], waqf[:4])


class TestWasl(unittest.TestCase):
    def test_bunya(self):
        """لكلّ حالة كلمةٍ ولكلّ رمزٍ أوّل: بعد الفصل كالبداية إن صحّ الوصل، وإلّا موت. [M1، M2]"""
        bad = 0
        for q in W:
            for a in range(121):
                lhs = Q.run_c(Q.conflict, q, [116, a])
                ok = Q.final_wasl(q) and (not (6 <= q < 35) or a // 4 == q - 6)
                bad += lhs != (Q.run_c(Q.conflict, 0, [a]) if ok else 96)
        self.assertEqual(bad, 0)
        for q in W:
            self.assertEqual(M.wasl_ok(q, []), not (6 <= q < 35))

    def test_yad(self):
        """«قَالْ» ثمّ «بَ» ميت، ثمّ «لَهُ» حيّ؛ «بَ» ثمّ «بَ» حيّ. [M1، M2]"""
        S = lambda w: [Q.to_slge(a) for a in w]
        qal, ba, lahu = S([80, 3, 91]), S([4]), S([88, 101])
        self.assertFalse(M.hukm_jumla(Q.final_wasl, [qal, ba]))
        self.assertTrue(M.hukm_jumla(Q.final_wasl, [qal, lahu]))
        self.assertTrue(M.hukm_jumla(Q.final_wasl, [ba, ba]))
        self.assertEqual(Q.run_c(Q.conflict, 0, M.jumla([qal, ba])), 96)

    def test_jumal(self):
        """جملٌ عشوائيّة من كلماتٍ حيّة: التشغيلُ على الجملة كلّها = حكمُ الكلمات والوصلات. [M3، M7]
        (المولّدُ نادرًا ما ينتهي بـcvvc — 33 من 20,000 في التشغيل الأوّل — فامتحانُ الاستثناء في `test_cvvc`.)"""
        rng = random.Random(1900)
        diff = 0
        for _ in range(20000):
            ws = [M.kalima_hayya(rng) for _ in range(rng.randint(1, 4))]
            for fin in (Q.final_wasl, Q.final_waqf):
                diff += fin(Q.run_c(Q.conflict, 0, M.jumla(ws))) != M.hukm_jumla(fin, ws)
        self.assertEqual(diff, 0)

    def test_cvvc(self):
        """لكلّ حالة cvvc يبلغها القانون: أقصرُ كلمةٍ إليها، ثمّ كلُّ خانةٍ أولى مع ذيلٍ حيّ. [M1، M2، M7]"""
        tariq, fr = {0: []}, [0]
        while fr:
            q = fr.pop(0)
            for a in range(116):
                r = Q.raw_step_c(Q.conflict, q, a)
                if r not in tariq:
                    tariq[r] = tariq[q] + [a]
                    fr.append(r)
        cvvc = sorted(q for q in tariq if 6 <= q < 35)
        self.assertEqual(cvvc, [6, 7] + list(range(9, 35)))      # ما يبلغه القانونُ من cvvc (8 = ألفٌ ساكنة بعد مدّ: ميت)
        rng = random.Random(1901)
        diff = n = 0
        for q in cvvc:
            for a in range(116):
                tail = M.kalima_hayya(rng)
                ws = [tariq[q], [a] + tail[1:]]
                for fin in (Q.final_wasl, Q.final_waqf):
                    diff += fin(Q.run_c(Q.conflict, 0, M.jumla(ws))) != M.hukm_jumla(fin, ws)
                    n += 1
        self.assertEqual(diff, 0)
        self.assertEqual(n, len(cvvc) * 116 * 2)


class TestShadda(unittest.TestCase):
    def test_kulluha_sakina(self):
        """كلُّ قراءاتِ صنف «شدّةٌ على أوّل حرف» تبدأ بساكن، وأعدادُ الصنف كما قاسها v18. [M8]"""
        with open(f"{OUT}/qiyas_shadda_v19.json", encoding="utf-8") as f:
            saved = json.load(f)
        r = M.qiyas_shadda()
        self.assertEqual(r, saved)
        with open("/home/claude/awzan19/tashkhis_v18.json", encoding="utf-8") as f:
            t = json.load(f)["asnaf"]
        for k in ("mushaf", "QAC", "AWN"):
            self.assertEqual(r[k]["kull"], t[k].get("SHADDA_AWWAL", 0))
            self.assertEqual(r[k]["kull"], r[k]["kulluha_sakina"])
        self.assertEqual([r[k]["kull"] for k in ("mushaf", "QAC", "AWN")], [910, 721, 8])


class TestAwzan23(unittest.TestCase):
    def test_qari22(self):
        """مرآةُ قارئ أوزان 22 تطابق مخرجَ Lean بقارئهم نفسه على المصحف المختوم. [M9]"""
        with open(f"{OUT}/qiraa_nass23_lean.txt", encoding="utf-8") as f:
            lean = f.read().split()
        sys.path.insert(0, "/home/claude/awzan19")
        import warnings
        warnings.simplefilter("ignore")
        import kull as KL
        c = collections.Counter(M.sinf22("".join(map(chr, w))) for w in KL.mushaf_words())
        self.assertEqual(lean, ["canonical", str(c[0]), "bare_only", str(c[1]), "residual", str(c[2])])
        self.assertEqual(sum(c.values()), 18200)


class TestLean(unittest.TestCase):
    def test_mubarhanat(self):
        with open(LEAN, encoding="utf-8") as f:
            txt = f.read()
        for s in ("theorem taqabul", "theorem munoid_mughlaq", "theorem adad_tamm", "theorem sadaa_eq",
                  "theorem wasl ", "theorem jumla_hukm", "theorem kull_jumla", "theorem fasl_la_sakin",
                  "theorem lasq_la_yughliq", "11059529712", "11666282992"):
            self.assertIn(s, txt)
        self.assertNotIn("sorry", txt)


if __name__ == "__main__":
    unittest.main()
