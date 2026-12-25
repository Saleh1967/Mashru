"""اختباراتُ حلّ الأدوات والأسماء المبنيّة. الخاناتُ باليد: 4·الحامل + الحالة (فتحة0 ضمّة1 كسرة2 سكون3)،
الحوامل: ا0 ب1 ت2 د7 ذ8 ع17 ف19 ك21 ل22 م23 ن24 ه25 و26 ي27 ء28."""
import csv, json, unittest
import hall_adawat as H

ROWS = {r["الصورة"]: r for r in csv.DictReader(open("hall_adawat.csv", encoding="utf-8"))}


class TestSyllabic(unittest.TestCase):
    def test_hadha(self):                       # هَ ذَ اْ
        _, marks, ok = H.syllabic([100, 32, 3])
        self.assertEqual([(s, t) for s, t, _ in marks], [("هَ", "cv"), ("ذَاْ", "cvv")])
        self.assertTrue(ok)

    def test_illa(self):                        # ءِ لْ لَ اْ
        _, marks, ok = H.syllabic([114, 91, 88, 3])
        self.assertEqual(marks, [("ءِلْ", "cvc", ["مكرّر"]), ("لَاْ", "cvv", ["معتلّ: مدّ"])])
        self.assertTrue(ok)

    def test_kayfa(self):                       # كَ يْ فَ
        _, marks, ok = H.syllabic([84, 111, 76])
        self.assertEqual(marks[0], ("كَيْ", "cvc", ["معتلّ: لين"]))
        self.assertTrue(ok)

    def test_forbidden_junction(self):          # بَتْ دَ: تعارضُ المخرج
        self.assertFalse(H.syllabic([4, 11, 28])[2])


class TestFactorize(unittest.TestCase):
    F = {(92, 3), (88, 3), (114, 99), (88,), (68, 99)}       # مَا لَا إِنْ لَ عَنْ

    def test_imma(self):                        # ءِ مْ مَ اْ = إِنْ(مكرّر) + مَا
        _, paths = H.factorize([114, 95, 92, 3], self.F)
        self.assertEqual(paths[0], [((114, 99), "مكرّر"), ((92, 3), None)])

    def test_no_three(self):                    # لَ عَ لْ لَ: لا تحليلَ بثلاثة
        self.assertIsNone(H.factorize([88, 68, 91, 88], self.F))

    def test_no_final_elision(self):            # لَ اْ مَ: «مَا» محذوفةَ المدّ آخرًا ممنوع
        self.assertIsNone(H.factorize([88, 3, 92], self.F))

    def test_no_idgham_ya(self):                # ءِ يْ يَ اْ: إدغامُ النون في الياء داخل الكلمة ممنوع
        self.assertIsNone(H.factorize([114, 111, 108, 3], {(114, 99), (108, 3)}))


class TestDeposit(unittest.TestCase):
    def test_hadha(self):
        self.assertEqual(ROWS["هَذَاْ"]["المكوّنات"], "هَ + ذَاْ")

    def test_ha_prefix_witness(self):           # شاهدُ «ها» قبل «ذا» في MASAQ سطرٌ واحد: أَهَكَذَا = ءَ + هَ + كَ + ذَا (27:42)
        recs = json.load(open("/home/claude/awzan4/kalimat.json"))
        hits = [r for r in recs if r["status"] == "aligned" and [s["cells"] for s in r["segs"]] == [[112], [100], [84], [32, 3]]]
        self.assertEqual(len(hits), 1)
        self.assertEqual([s["tag"] for s in hits[0]["segs"]], ["INTERROG", "OTHER", "OTHER", "DEM_PRON"])

    def test_illa(self):
        self.assertEqual(ROWS["ءِلْلَاْ"]["المكوّنات"], "ءِلْ + لَاْ")

    def test_variants(self):
        self.assertTrue(ROWS["مِنَ"]["المكوّنات"].endswith("«مِنْ»"))
        self.assertTrue(ROWS["عَلَيْ"]["المكوّنات"].endswith("«عَلَاْ»"))
        self.assertNotIn("«ءِلْ»", ROWS["ءِلَ"]["المكوّنات"])

    def test_chain_agrees_with_law(self):
        self.assertTrue(all(r["حكم 2c (بالالتقاء)"] == r["حكم القانون مباشرة"] for r in ROWS.values()
                            if r["حكم 2c (بالالتقاء)"] != "في كلمتها"))


if __name__ == "__main__":
    unittest.main()
