"""اختباراتُ الطيّ والفكّ وفكّ الرسم والمحاور: توقّعاتٌ باليد أو باستيفاءٍ مستقلّ (لا آلةَ عدّ).
الخاناتُ NABT: ق=20 ل=22 و=26 ي=27 ء=28 ك=21 س=11 ر=9 ب=1 ت=2؛ الألفُ الساكنة 3، والنونُ الساكنة 99."""
import itertools, random, unittest
import tayy as T
import hayakil as H
import asnaf as A
import maajim as M

QAALA = (4 * 20, 3, 4 * 22)                                  # قَ اْ لَ


class Tayy(unittest.TestCase):
    def test_hollow_alignment(self):                          # قَالَ بجذر قول: أصلٌ، معتلٌّ ألفًا، أصل
        self.assertEqual(T.alignments(QAALA, (20, 26, 22)), [(("R", 0, 0), ("W", 1, 3), ("R", 2, 0))])

    def test_qaala_fiber(self):                               # الألفُ الساكنة من و أو ي أو ء (جدولٌ معلن)
        p = (("R", 0, 0), ("W", 1, 3), ("R", 2, 0))
        self.assertEqual(sorted(T.unfold(QAALA, p, 3)), [(20, 26, 22), (20, 27, 22), (20, 28, 22)])

    def test_geminate_radical(self):                          # كَسَّرَ: العينُ مشدّدةٌ أصلٌ واحدٌ في خانتين
        w = (4 * 21, 4 * 11 + 3, 4 * 11, 4 * 9)
        self.assertIn((("R", 0, 0), ("R", 1, 3), ("R", 1, 0), ("R", 2, 0)), T.alignments(w, (21, 11, 9)))

    def test_unfold_equals_exhaustive(self):                  # مواصفةُ mem_unfold: الاستيفاءُ على 29³
        rnd = random.Random(5)
        pairs = rnd.sample(T.lane_pairs(), 25) + rnd.sample([(w, r) for w, r, _ in T.qac_pairs()], 25)
        allr = list(itertools.product(range(29), repeat=3))
        for w, r in pairs:
            if len(r) != 3:
                continue
            for p in T.alignments(w, r)[:1]:
                spec = sorted(x for x in allr if T.wf(x, p, 3) and T.fold(x, p) == w)
                self.assertEqual(sorted(T.unfold(w, p, 3)), spec)
                self.assertIn(r, spec)                        # unfold_fold
                others = [v for v, _ in pairs if len(v) == len(w) and v != w][:3]
                for v in others:                              # صيغةٌ أخرى بالطول نفسه: الليفُ ما يقوله الاستيفاء، وكثيرًا فارغ
                    self.assertEqual(sorted(T.unfold(v, p, 3)),
                                     sorted(x for x in allr if T.wf(x, p, 3) and T.fold(x, p) == v))

    def test_bw_cells(self):                                  # يُخَادِعُ، ءَامَنُ، سْتَتَرَ، رَّحْمَانِ، هُدَنْ
        self.assertEqual(T.bw_cells("yuxa`diEu"), (109, 24, 3, 30, 69))
        self.assertEqual(T.bw_cells("'aAmanu"), (112, 3, 92, 97))
        self.assertEqual(T.bw_cells("{sotatara"), (47, 8, 8, 36))
        self.assertEqual(T.bw_cells("r~aHoma`ni"), (39, 36, 23, 92, 3, 98))
        self.assertEqual(T.bw_cells("hudFY"), (101, 28, 99))

    def test_pause(self):                                     # كِتَابٌ وقفًا: كِتَابْ
        self.assertEqual(T.pause((86, 8, 3, 5, 99)), (86, 8, 3, 7))


class Hayakil(unittest.TestCase):
    def test_initial_alif_is_hamza(self):                     # «ا»: ءَ ءُ ءِ
        self.assertEqual(H.fiber("ا"), (3, 1))

    def test_tanwin_seat(self):                               # «باً»: بَنْ بُنْ بِنْ
        self.assertEqual(H.fiber("باً"), (3, 1))

    def test_qaal_skeleton(self):                             # «قال»: قَالَ قَالُ قَالِ قَالْ
        self.assertEqual(H.fiber("قال"), (4, 1))

    def test_qult_skeleton_waqf(self):                        # «قلت»: 3·3·4 + 3·(3+1) = 48 (منها قَلْتْ وقفًا)
        self.assertEqual(H.fiber("قلت"), (48, 1))

    def test_shamsi_lam(self):                                # «الشمس»: بديلُ اللام الساقطة والشينِ المدغم حاضر
        a = H.alts_of("الشمس")
        self.assertIn([], a[1])
        self.assertIn([4 * 12 + 3, 4 * 12 + 0], a[2])

    def test_count_equals_enumeration(self):                  # bwd_exact: العدُّ = الاستيفاء على الجداء
        for t in ["الكتاب", "والله", "قلت", "رضى", "باً", "مسئول"]:
            alts = H.alts_of(t)
            brute = 0
            for path in itertools.product(*alts):
                q = 0
                for u in path:
                    for a in u:
                        q = H.T[q][a] if q != 96 else 96
                brute += q != 96 and H.FIN[q]
            self.assertEqual(H.count(alts), brute, t)


class Asnaf(unittest.TestCase):
    def test_axes(self):
        self.assertEqual(A.axes("PV", "مبني", "مبني", "السكون"), ("فعل", "مبني", "لا شاهدَ جرّ", "غيرُ موسوم", "متصرّف"))
        self.assertEqual(A.axes("NOUN_PROP_FOREIGN", "معرب", "مجرور", "الفتحة"),
                         ("اسم", "معرب", "ممنوعٌ مشهود", "أعجميّ", "جامد"))
        self.assertEqual(A.axes("REL_PRON", "اسم موصول", "مجرور", "الفتحة")[1:3], ("مبني", "لا شاهدَ جرّ"))
        self.assertEqual(A.axes("NOUN_ACTIVE_PART", "معرب", "مجرور", "الكسرة")[2:], ("مصروفٌ مشهود", "غيرُ موسوم", "مشتقّ"))


class Maajim(unittest.TestCase):
    def test_seal(self):                                      # بصمةٌ مخالفة: لا قراءة
        with self.assertRaises(SystemExit):
            M.sealed_text(M.DEPOSITS[0][1], "0" * 64)

    def test_classify(self):
        self.assertEqual(M.classify("قَالَ"), ("LICENSED", 1))
        self.assertEqual(M.classify("قال"), ("SKELETON_T1", 4))
        self.assertEqual(M.classify("ص"), ("SYMBOL", 0))


if __name__ == "__main__":
    unittest.main()
