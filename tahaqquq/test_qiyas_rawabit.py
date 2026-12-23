#!/usr/bin/env python3
"""اختبارُ منفّذ قياس الروابط (`tahaqquq/qiyas_rawabit.py`) على بياناتٍ مصنوعة — لا يقرأ MASAQ ولا يشغّل القارئ.

التوقّعاتُ مكتوبةٌ باليد من تعريف الفروض في `hawkama/tasjil_qiyas_rawabit.md` §٤–§٥، لا من مخرج السكربت.
١. `qism_dhahab` و`basita` و`qima` و`mukhrij_dufa` على مُدخَلاتٍ يدويّة.
٢. `hisab` على آيتين مصنوعتين: الأعدادُ ق0–ق5 باليد.
٣. `hirasat` يرفض الإخراجَ داخل المستودع.
الطفرات P1840–P1846.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import qiyas_rawabit as Q  # noqa: E402

fails = []


def chk(name, got, want):
    if got != want:
        fails.append(f"{name}: {got!r} ≠ {want!r}")


def seg(naw, tag, dawr="", murab="مبني", irab="مبني", alama=""):
    return {"naw": naw, "tag": tag, "dawr": dawr, "murab": murab, "irab": irab, "alama": alama}


# ١
for tag, want in (("PV", "f"), ("IV_PASS", "f"), ("NOUN_CONCRETE", "i"), ("GERUND_MEEM", "i"), ("ADJ_COMP", "i"), ("PRON_1S", "i"),
                  ("DEM_PRON_MS", "i"), ("REL_PRON", "i"), ("ADV", "i"), ("PREP", "a"), ("NEG_PART", "a"), ("CONJ", "a"),
                  ("KAAFA_MAKFOUFA", "a"), ("OTHER", None), ("", None), ("FOREIGN", None)):
    chk(f"qism {tag}", Q.qism_dhahab(tag), want)
S = seg("Stem", "NOUN_CONCRETE", "فاعل", "معرب", "مرفوع", "الضمة")
chk("basita جذع", Q.basita({"segs": [S]}), (S, False))
chk("basita أل", Q.basita({"segs": [seg("Prefix", "DET"), S, seg("Other_i3rab", "")]}), (S, True))
chk("basita سابقة", Q.basita({"segs": [seg("Prefix", "CONJ"), S]}), None)
chk("basita لاحقة", Q.basita({"segs": [S, seg("Suffix", "PRON")]}), None)
chk("basita جذعان", Q.basita({"segs": [S, S]}), None)
for tok, want in (("i1", ("i", 1)), ("i-", ("i", None)), ("f3", ("f", 3)), ("f-", ("f", None)), ("a-s7", ("a", None)),
                  ("f-s1", ("f", None)), ("i1*", ("i", 1))):
    chk(f"qima {tok}", Q.qima(tok), want)
d = Q.mukhrij_dufa(["k\tM\tf-;i0|i1\tR\tif:-:1:0,fi:-:0:1\tJ\t1\tA\t2:1:1:0", "e\tM\ti1\tR\t\tJ\t0\tA\t0:0:0:0"])
chk("dufa m", d["k"]["m"], [[("f", None), ("i", 0)], [("i", 1)]])
chk("dufa r", d["k"]["r"], {("if", "1", "0"), ("fi", "0", "1")})
chk("dufa a", d["k"]["a"], [2, 1, 1, 0])
chk("dufa فارغ", d["e"]["r"], set())
try:
    Q.mukhrij_dufa(["k\tKHATA"])
    fails.append("dufa: سطرٌ بغير الصيغة قُبل")
except Q.D.Khalal:
    pass

# ٢. آيتان: (1,1) أربعُ كلمات في الشطر، و(1,2) كلمةٌ خارجه.
ism = lambda dawr, irab, alama="الضمة": seg("Stem", "NOUN_CONCRETE", dawr, "معرب", irab, alama)  # noqa: E731
masaq = {
    (1, 1, 1): {"word": "ذهب", "segs": [seg("Stem", "PV", "فعل ماضٍ")]},
    (1, 1, 2): {"word": "الولد", "segs": [seg("Prefix", "DET"), ism("فاعل", "مرفوع")]},
    (1, 1, 3): {"word": "في", "segs": [seg("Stem", "PREP", "حرف جر")]},
    (1, 1, 4): {"word": "الدار", "segs": [seg("Prefix", "DET"), ism("اسم مجرور", "مجرور", "الكسرة")]},
    (1, 1, 5): {"word": "وكتابه", "segs": [seg("Prefix", "CONJ"), ism("مضاف إليه", "مجرور", "الكسرة"), seg("Suffix", "PRON")]},
    (1, 2, 1): {"word": "خارج", "segs": [ism("مبتدأ", "مرفوع")]},
}
ayat = {(1, 1)}
qari1 = {"1:1:1": "c", "1:1:2": "c", "1:1:3": "c", "1:1:4": "c", "1:1:5": None, "1:2:1": "c"}
qari2 = {"1:1:1": "c", "1:1:2": "c", "1:1:3": "c", "1:1:4": None}
D1 = lambda m: {"m": [m], "r": set(), "j": 0, "a": [0, 0, 0, 0]}  # noqa: E731
dufa1 = {
    "1:1:1": D1([("f", None), ("i", 0)]),      # الذهبُ فعل، وفي المرشَّحات: نعم؛ قسمان
    "1:1:2": D1([("i", 1)]),                    # اسمٌ مرفوع: قسمٌ واحد صحيح، وحالةٌ واحدة صحيحة
    "1:1:3": D1([("i", None)]),                 # الذهبُ أداة، والمرشَّحُ اسم: لا؛ قسمٌ واحد خاطئ
    "1:1:4": D1([("i", 2), ("i", 0)]),          # الحالةُ في المرشَّحات وليست واحدة
}
D2 = lambda r, a: {"m": [[], []], "r": r, "j": 0, "a": a}  # noqa: E731
dufa2 = {
    "1:1:1": D2({("fi", "0", "1"), ("md", "0", "1")}, [2, 2, 0, 1]),   # فعل+فاعل: fi نعم؛ md زائد (الثاني ليس مضافًا إليه)
    "1:1:2": D2(set(), [0, 0, 0, 0]),                                    # فاعل+حرف جرّ: بلا رابط
    "1:1:3": D2({("ai", "0", "1")}, [1, 0, 1, 0]),                       # جارّ+مجرور: ai نعم؛ وقراءةُ العوامل فيها N
}
n = Q.hisab(masaq, ayat, qari1, qari2, dufa1, dufa2)
chk("q0", n["q0"], {"kalimat": 5, "maqbula": 4, "azwaj": 4, "azwaj_maqbula": 3})
chk("q1 fi", (n["q1"]["fi"]["k"], n["q1"]["fi"]["n"]), (3, 4))
chk("q1 wahid", (n["q1"]["wahid"]["k"], n["q1"]["wahid"]["n"]), (3, 4))
chk("q1 wahid_sahih", (n["q1"]["wahid_sahih"]["k"], n["q1"]["wahid_sahih"]["n"]), (2, 3))
chk("q1 mutawassit", n["q1"]["mutawassit_aqsam"], 1.25)
chk("q1 أداة", (n["q1"]["bil_qism"]["a"]["k"], n["q1"]["bil_qism"]["a"]["n"]), (0, 1))
chk("q2 ism fi", (n["q2"]["ism"]["fi"]["k"], n["q2"]["ism"]["fi"]["n"]), (2, 2))
chk("q2 ism wahid", n["q2"]["ism"]["wahid_sahih"]["k"], 1)
chk("q2 mudari", n["q2"]["mudari"]["fi"]["n"], 0)
chk("q3 fil_fail", (n["q3"]["fil_fail"]["k"], n["q3"]["fil_fail"]["n"]), (1, 1))
chk("q3 jarr", (n["q3"]["jarr"]["k"], n["q3"]["jarr"]["n"]), (1, 1))
chk("q3 idafa", n["q3"]["idafa"]["n"], 0)
chk("q4 azwaj", n["q4"]["azwaj_basita"], 3)
chk("q4 mutawassit", n["q4"]["mutawassit_rawabit"], 1.0)
chk("q4 bila", n["q4"]["bila_rabit"]["k"], 1)
chk("q4 md", (n["q4"]["md_zaid"]["k"], n["q4"]["md_zaid"]["n"]), (1, 3))
chk("q4 fi", (n["q4"]["fi_zaid"]["k"], n["q4"]["fi_zaid"]["n"]), (0, 2))
chk("q5", (n["q5"]["azwaj"], n["q5"]["maqrua"], n["q5"]["tarkib_P"]["k"], n["q5"]["fiha_N"], n["q5"]["jumla_P"]["k"]), (3, 2, 1, 1, 0))

# ٣
chk("hirasat داخل", Q.hirasat(Q.ROOT, os.path.join(Q.ROOT, "x")), "مجلّدُ الإخراج داخل المستودع")
chk("hirasat الجذر", Q.hirasat(Q.ROOT, Q.ROOT), "مجلّدُ الإخراج داخل المستودع")

if fails:
    print("\n".join(fails))
    print(f"test_qiyas_rawabit: فشل {len(fails)}")
    sys.exit(1)
print("test_qiyas_rawabit: مرّ")
