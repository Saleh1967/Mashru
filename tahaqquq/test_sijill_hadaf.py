"""اختبار سجلّ الهدف (tahaqquq/sijill_hadaf.py): توقّعاتُه مكتوبةٌ باليد على ملفّات Lean مصنوعة، لا محسوبةٌ بالأداة نفسِها.

ما يفحصه: قراءةُ التصريحات بأسمائها الكاملة بعد نظر `namespace` و`section` و`_root_`، وإلغاءُ التعليقات (سطريّةً ومتداخلةً)، وسطرُ التدقيق،
وأنّ البوّابةَ لا تُغلق بلا مبرهناتٍ ولا بمبرهنةٍ غائبةٍ أو بلا تدقيق، وأنّ التاليةَ أوّلُ غيرِ المغلقة، ورموزَ الخروج، وبنيةَ السجلّ.
وعلى المستودع الحقيقيّ: لا تُفتح بوّابةٌ أُغلقت (h1 وh2 وh3 وh4 وn1 مغلقةٌ بمبرهناتها باسمها)، ولا يستشهد السجلُّ بمبرهنةٍ غائبة.
حدُّه: لا يبني Lean؛ فلا يحكم أنّ المبرهنة تُبنى ولا بمسلّماتها.
"""
import json
import os
import subprocess
import sys
import tempfile
import unittest

HNA = os.path.dirname(os.path.abspath(__file__))
JIDHR = os.path.dirname(HNA)
sys.path.insert(0, HNA)
import sijill_hadaf as hadaf  # noqa: E402

MILAF_A = """namespace Foo
/-- theorem hidden_in_doc : True -/
-- theorem line_comment : True
theorem ok_one : True := trivial
section
protected theorem ok_two : True := trivial
end
namespace Bar
lemma ok_three : True := trivial
end Bar
theorem _root_.Top.ok_four : True := trivial
/- nested /- inner -/ theorem still_comment : True -/
theorem ok_five : True := trivial
end Foo
theorem outside_six : True := trivial
namespace Baz -- trailing comment
theorem ok_seven : True := trivial -- note
end Baz -- done
theorem after_baz : True := trivial
"""

AUDIT = """import Foo.A
-- #print axioms Foo.ok_two
#print axioms Foo.ok_one
#print axioms Foo.Bar.ok_three
#print axioms Top.ok_four
#print axioms Foo.ok_five
"""


def b(i, thawabit=(), aaiq=(), ism="بوّابة", qadiyya="قضيّة", sadd="سدّ", masdar="مصدر"):
    return {"id": i, "ism": ism, "qadiyya": qadiyya, "thawabit": [{"ism": n, "milaf": "Foo/A.lean"} for n in thawabit],
            "aaiq": [{"ism": n, "milaf": "Foo/A.lean"} for n in aaiq], "sadd": sadd, "masdar": masdar}


def sijill(*bawwabat):
    return {"hadaf": "هدف", "aqwal_malik": [{"waqt": "t", "nass": "n", "masdar": "m"}], "wasm": "رأي", "bawwabat": list(bawwabat)}


def qara_min(files):
    return lambda masar: files.get(masar)


FILES = {"Foo/A.lean": MILAF_A, "Audit.lean": AUDIT}


class TasrihatTests(unittest.TestCase):
    def test_declared_names(self):
        self.assertEqual(hadaf.tasrihat(MILAF_A),
                         {"Foo.ok_one", "Foo.ok_two", "Foo.Bar.ok_three", "Top.ok_four", "Foo.ok_five", "outside_six", "Baz.ok_seven", "after_baz"})

    def test_comments_hide_declarations(self):
        t = hadaf.tasrihat(MILAF_A)
        for gha in ("Foo.hidden_in_doc", "Foo.line_comment", "Foo.still_comment", "hidden_in_doc", "still_comment"):
            self.assertNotIn(gha, t)

    def test_audit_lines(self):
        self.assertEqual(hadaf.tadqiq(AUDIT), {"Foo.ok_one", "Foo.Bar.ok_three", "Top.ok_four", "Foo.ok_five"})


class HukmTests(unittest.TestCase):
    def hk(self, *bawwabat, files=FILES):
        return {i: (m, [x[0] for x in g]) for i, m, g in hadaf.hukm(sijill(*bawwabat), qara_min(files))}

    def test_closed_when_all_declared_and_audited(self):
        self.assertEqual(self.hk(b("g1", ["Foo.ok_one", "Foo.Bar.ok_three"])), {"g1": (True, [])})

    def test_declared_but_not_audited_stays_open(self):
        h = self.hk(b("g1", ["Foo.ok_one", "Foo.ok_two"]))
        self.assertEqual(h, {"g1": (False, ["Foo.ok_two"])})

    def test_name_in_comment_is_absent(self):
        self.assertEqual(self.hk(b("g1", ["Foo.hidden_in_doc"])), {"g1": (False, ["Foo.hidden_in_doc"])})

    def test_wrong_namespace_is_absent(self):
        self.assertEqual(self.hk(b("g1", ["Bar.ok_three"])), {"g1": (False, ["Bar.ok_three"])})

    def test_missing_file_is_named(self):
        s = sijill(b("g1", ["Foo.ok_one"]))
        s["bawwabat"][0]["thawabit"][0]["milaf"] = "Nope.lean"
        (i, m, g), = hadaf.hukm(s, qara_min(FILES))
        self.assertFalse(m)
        self.assertEqual(g, [("Foo.ok_one", "الملفُّ غائب: Nope.lean")])

    def test_no_theorems_never_closes_and_never_errs(self):
        self.assertEqual(self.hk(b("g1")), {"g1": (False, [])})

    def test_missing_obstacle_citation_is_a_lie(self):
        self.assertEqual(self.hk(b("g1", ["Foo.ok_one"], aaiq=["Foo.nope"])), {"g1": (False, ["Foo.nope"])})

    def test_obstacle_alone_does_not_close(self):
        self.assertEqual(self.hk(b("g1", [], aaiq=["Foo.ok_one"])), {"g1": (False, [])})


class TaqrirTests(unittest.TestCase):
    def rpt(self, *bawwabat, tafsil=False):
        s = sijill(*bawwabat)
        return hadaf.taqrir(s, hadaf.hukm(s, qara_min(FILES)), tafsil)

    def test_next_is_first_open_not_last(self):
        r = self.rpt(b("g1"), b("g2", ["Foo.ok_one"]), b("g3"))
        self.assertIn("مغلقةٌ 1 من 3", r)
        self.assertEqual(r.count("← التالية"), 1)
        satr = [s for s in r.split("\n") if "← التالية" in s][0]
        self.assertIn(" g1 ", satr)

    def test_all_closed_has_no_next(self):
        r = self.rpt(b("g1", ["Foo.ok_one"]))
        self.assertIn("مغلقةٌ 1 من 1", r)
        self.assertNotIn("التالية", r)

    def test_default_shows_only_next_statement_and_tafsil_shows_all(self):
        bw = (b("g1", qadiyya="قضيّة-واحد", sadd="سدّ-واحد"), b("g2", qadiyya="قضيّة-اثنان", sadd="سدّ-اثنان"))
        r = self.rpt(*bw)
        self.assertIn("قضيّة-واحد", r)
        self.assertNotIn("قضيّة-اثنان", r)
        self.assertNotIn("سدّ-واحد", r)
        t = self.rpt(*bw, tafsil=True)
        for x in ("قضيّة-واحد", "قضيّة-اثنان", "سدّ-واحد", "سدّ-اثنان"):
            self.assertIn(x, t)

    def test_lie_is_printed_with_reason(self):
        r = self.rpt(b("g1", ["Foo.ok_two"]))
        self.assertIn("!! Foo.ok_two: بلا سطر تدقيق في Audit.lean", r)


class SijillTests(unittest.TestCase):
    def tqr(self, s):
        return hadaf.qara_sijill(json.dumps(s))

    def test_valid(self):
        self.assertEqual(len(self.tqr(sijill(b("g1"), b("g2")))["bawwabat"]), 2)

    def test_duplicate_id(self):
        with self.assertRaises(hadaf.SijillMaib) as c:
            self.tqr(sijill(b("g1"), b("g1")))
        self.assertIn("g1", str(c.exception))

    def test_missing_top_key(self):
        s = sijill(b("g1"))
        del s["hadaf"]
        with self.assertRaises(hadaf.SijillMaib) as c:
            self.tqr(s)
        self.assertIn("hadaf", str(c.exception))

    def test_missing_gate_field(self):
        s = sijill(b("g1"))
        del s["bawwabat"][0]["sadd"]
        with self.assertRaises(hadaf.SijillMaib):
            self.tqr(s)

    def test_bad_theorem_entry(self):
        s = sijill(b("g1"))
        s["bawwabat"][0]["thawabit"] = [{"ism": "x"}]
        with self.assertRaises(hadaf.SijillMaib) as c:
            self.tqr(s)
        self.assertIn("g1", str(c.exception))

    def test_not_json(self):
        with self.assertRaises(hadaf.SijillMaib):
            hadaf.qara_sijill("{")


class KhurujTests(unittest.TestCase):
    def jidhr_ma(self, s, files=FILES):
        d = tempfile.mkdtemp()
        self.addCleanup(lambda: __import__("shutil").rmtree(d, ignore_errors=True))
        for masar, nass in dict(files, **({"hawkama/sijill_hadaf.json": s} if s is not None else {})).items():
            full = os.path.join(d, masar)
            os.makedirs(os.path.dirname(full), exist_ok=True)
            with open(full, "w", encoding="utf-8") as f:
                f.write(nass)
        return d

    def run_cli(self, d, *a):
        p = subprocess.run([sys.executable, "-I", os.path.join(HNA, "sijill_hadaf.py"), *a, d], capture_output=True, text=True, encoding="utf-8")
        return p.returncode, p.stdout, p.stderr

    def test_clean_ledger_exits_zero(self):
        d = self.jidhr_ma(json.dumps(sijill(b("g1", ["Foo.ok_one"]), b("g2"))))
        code, out, _ = self.run_cli(d)
        self.assertEqual(code, 0)
        self.assertIn("مغلقةٌ 1 من 2", out)

    def test_lying_ledger_exits_one(self):
        d = self.jidhr_ma(json.dumps(sijill(b("g1", ["Foo.nope"]))))
        code, out, _ = self.run_cli(d)
        self.assertEqual(code, 1)
        self.assertIn("!! Foo.nope", out)

    def test_missing_ledger_exits_two(self):
        code, _, err = self.run_cli(self.jidhr_ma(None))
        self.assertEqual(code, 2)
        self.assertIn("hawkama/sijill_hadaf.json", err)

    def test_broken_ledger_exits_two(self):
        code, _, err = self.run_cli(self.jidhr_ma("{"))
        self.assertEqual(code, 2)
        self.assertIn("معيب", err)

    def test_tafsil_flag(self):
        d = self.jidhr_ma(json.dumps(sijill(b("g1", sadd="سدّ-ظاهر"))))
        self.assertNotIn("سدّ-ظاهر", self.run_cli(d)[1])
        self.assertIn("سدّ-ظاهر", self.run_cli(d, "--tafsil")[1])


class MustawdaTests(unittest.TestCase):
    """على المستودع الحقيقيّ."""

    def test_closed_gates_stay_closed_and_citations_exist(self):
        def qara(masar):
            try:
                with open(os.path.join(JIDHR, masar), encoding="utf-8") as f:
                    return f.read()
            except OSError:
                return None
        s = hadaf.qara_sijill(qara("hawkama/sijill_hadaf.json"))
        natija = {i: (m, g) for i, m, g in hadaf.hukm(s, qara)}
        for i in ("h1", "h2", "h3", "h4", "n1"):
            self.assertEqual(natija[i], (True, []), i)
        self.assertEqual([i for i, (m, g) in natija.items() if g], [], "السجلُّ يستشهد بما ليس موجودًا")


if __name__ == "__main__":
    nata = unittest.main(exit=False, verbosity=0).result
    print(f"سجلّ الهدف: {nata.testsRun} فحصًا")
    sys.exit(0 if nata.wasSuccessful() else 1)
