# -*- coding: utf-8 -*-
# فاحصُ حالات المؤلّف. يُشغَّل: python3 -I fahs_cases.py [cases.json]
# يخرج 0 إن صحّ كلُّ شيء، وغيرَ صفرٍ مع أسباب الردّ.
import json, os, sys
D = os.path.dirname(os.path.abspath(__file__))
P = sys.argv[1] if len(sys.argv) > 1 else os.path.join(D, "cases.json")
ERR = []
def E(*a):
    ERR.append(" ".join(str(x) for x in a))

FILES = {"مغني": "mughni.txt", "قطر": "qatr.txt", "كتاب": "sibawayhi.txt", "ج3": "a2.txt"}
NITAQ = {"مغني": [(5899, 5957), (6302, 6306), (2613, 2614)],
         "قطر": [(115, 118), (403, 408), (326, 332), (189, 190), (124, 128), (137, 143)],
         "كتاب": [(9782, 9787)], "ج3": [(1100, 1100), (1419, 1419)]}
FIA = ["موجب", "حد", "خارج", "غموض"]
ASHKAL = ["ش%d" % i for i in range(1, 11)]
SHAKL = ASHKAL + ["خارج"]
MM, MN, MU, QD, LH = "مودَعة مثبت", "مودَعة منفي", "معلَّقة", "قيد", "لا_حكم"
J1 = [MM, MN, MU, LH]
J2 = J1 + [QD]
HAFFA = ["تعليق", "سببية_ماضية", "امتناع_لوجود", "جمع", "ترتيب_تعقيب", "ترتيب_تراخ", "صلة", "لا_حافة", LH]
FAJWA = ["لا_فجوة", "جواب_غائب", "مرجع_غائب", "عائد_غير_ظاهر", LH]
KEYS = ["id", "fia", "shakl", "nass", "j1", "j2", "haffa", "fajwa", "marsa", "badail", "zawj",
        "mithal_harfi", "sanad", "taliq"]
F5 = ["j1", "j2", "haffa", "fajwa", "marsa"]
WAHIDA = {"ش2", "ش4", "ش7", "ش8", "ش9"}          # أشكالٌ بلا جملةٍ ثانية
AMTHILA = {"إِنْ ذَهَبَ زَيْدٌ ذَهَبَ الْوَلَدُ", "إِنْ ذَهَبَ زَيْدٌ", "لَوْ ذَهَبَ زَيْدٌ لَذَهَبَ الْوَلَدُ", "لَوْ ذَهَبَ زَيْدٌ",
           "لَوْلَا زَيْدٌ لَذَهَبَ الْوَلَدُ", "ذَهَبَ زَيْدٌ ثُمَّ جَاءَ الْوَلَدُ", "مَا ذَهَبَ زَيْدٌ", "مَا ذَهَبَ إِلَّا زَيْدٌ",
           "إِنَّمَا زَيْدٌ قَائِمٌ", "جَاءَ الَّذِي ضَرَبَ زَيْدًا"}
HURUF = set(chr(c) for c in range(0x621, 0x64B))
HARAKAT = set(chr(c) for c in range(0x64B, 0x653))
MADD = set("اويى")

def marsa_ok(m, nwords):
    if m in ("لا_مرسى", "محتمل", LH):
        return True
    if isinstance(m, str) and m.startswith("معيَّن:"):
        t = m[len("معيَّن:"):]
        return t.isdigit() and str(int(t)) == t and 1 <= int(t) <= nwords
    return False

def huqul_ok(o, nwords, who):
    ok = True
    if o.get("j1") not in J1: E(who, "j1 قيمةٌ غير مسموحة:", o.get("j1")); ok = False
    if o.get("j2") is not None and o.get("j2") not in J2: E(who, "j2 قيمةٌ غير مسموحة:", o.get("j2")); ok = False
    if o.get("haffa") not in HAFFA: E(who, "haffa قيمةٌ غير مسموحة:", o.get("haffa")); ok = False
    if o.get("fajwa") not in FAJWA: E(who, "fajwa قيمةٌ غير مسموحة:", o.get("fajwa")); ok = False
    if not marsa_ok(o.get("marsa"), nwords): E(who, "marsa قيمةٌ غير مسموحة أو رقمٌ خارج الجملة:", o.get("marsa")); ok = False
    return ok

def masafa(a, b):
    # مسافةُ التحرير على الكلمات
    d = list(range(len(b) + 1))
    for i in range(1, len(a) + 1):
        p, d[0] = d[0], i
        for j in range(1, len(b) + 1):
            p, d[j] = d[j], min(d[j] + 1, d[j - 1] + 1, p + (a[i - 1] != b[j - 1]))
    return d[len(b)]

def bila_badia(line):
    for p in ("### | ", "~~", "# "):
        if line.startswith(p):
            return line[len(p):]
    return line

def miftah(c):
    """ما يوجبه جدول المفتاح للحالة الموجبة؛ None حيث لا يُفحص."""
    s, h = c["shakl"], c["haffa"]
    T = {"ش1": (MU, MU, "تعليق"), "ش2": (MU, None, "لا_حافة"), "ش3": (MN, LH, "سببية_ماضية"),
         "ش4": (MN, None, "لا_حافة"), "ش5": (MM, MN, "امتناع_لوجود"), "ش7": (MN, None, "لا_حافة"),
         "ش8": (MM, None, "لا_حافة"), "ش9": (MM, None, "لا_حافة")}
    if s in T:
        if (c["j1"], c["j2"], h) != T[s]:
            E(c["id"], "يخالف صفَّ", s, "في المفتاح")
        fj = {"ش2": ["جواب_غائب"], "ش4": ["جواب_غائب"], "ش7": ["لا_فجوة", "مرجع_غائب"],
              "ش9": ["لا_فجوة", "مرجع_غائب"]}.get(s, ["لا_فجوة"])
        if c["fajwa"] not in fj:
            E(c["id"], "فجوةٌ لا يجيزها صفُّ", s)
    elif s == "ش6":
        if c["j1"] not in (MM, MN) or c["j2"] not in (MM, MN) or h not in ("جمع", "ترتيب_تعقيب", "ترتيب_تراخ"):
            E(c["id"], "يخالف صفَّ ش6")
        if c["fajwa"] != "لا_فجوة":
            E(c["id"], "ش6 بفجوة")
        w = c["nass"].split(" ")
        has = {"جمع": any(x.startswith("وَ") for x in w[1:]), "ترتيب_تعقيب": any(x.startswith("فَ") for x in w[1:]),
               "ترتيب_تراخ": "ثُمَّ" in w}.get(h, False)
        if not has:
            E(c["id"], "حافّةُ ش6 بلا حرفها في النصّ")
    elif s == "ش10":
        if c["j1"] not in (MM, MN) or c["j2"] != QD or h != "صلة" or c["fajwa"] not in ("لا_فجوة", "عائد_غير_ظاهر"):
            E(c["id"], "يخالف صفَّ ش10")
        w = c["nass"].split(" ")
        m = c["marsa"]
        if not (m.startswith("معيَّن:") and w[int(m.split(":")[1]) - 1] in ("الَّذِي", "الَّتِي")):
            E(c["id"], "مرسى ش10 ليس الموصول")
    if c["fajwa"] == "مرجع_غائب" and c["marsa"] != "لا_مرسى":
        E(c["id"], "مرجع_غائب مع مرسى")

def main():
    try:
        with open(P, encoding="utf-8") as f:
            cases = json.load(f)
    except Exception as e:
        print("JSON غير صالح:", e); return 2
    if not isinstance(cases, list):
        print("ليس قائمة"); return 2
    lines = {k: open(os.path.join(D, "masadir", v), encoding="utf-8").read().split("\n") for k, v in FILES.items()}
    n = len(cases)
    if not 60 <= n <= 80: E("عددُ الحالات", n, "خارج 60–80")
    byid, seen = {}, set()
    for i, c in enumerate(cases):
        if not isinstance(c, dict) or sorted(c.keys()) != sorted(KEYS):
            E("حالة", i + 1, "مفاتيحُها ليست مفاتيحَ الصيغة"); continue
        cid = c["id"]
        if cid != "M%02d" % (i + 1): E("معرّفٌ خارج التسلسل:", cid, "في الموضع", i + 1)
        if cid in byid: E("معرّفٌ مكرَّر:", cid)
        byid[cid] = c
        if c["fia"] not in FIA: E(cid, "fia غير مسموحة")
        if c["shakl"] not in SHAKL: E(cid, "shakl غير مسموح")
        if (c["shakl"] == "خارج") != (c["fia"] == "خارج"): E(cid, "shakl «خارج» لا يوافق الفئة")
        s = c["nass"]
        if not isinstance(s, str) or not s: E(cid, "نصٌّ فارغ"); continue
        if s in seen: E(cid, "جملةٌ مكرَّرة")
        seen.add(s)
        if s != s.strip(" ") or "  " in s: E(cid, "مسافاتٌ زائدة")
        for ch in s:
            if ch != " " and ch not in HURUF and ch not in HARAKAT:
                E(cid, "حرفٌ غير مسموح: U+%04X" % ord(ch)); break
        for k, ch in enumerate(s):
            if ch in HURUF and ch not in MADD:
                if k + 1 >= len(s) or s[k + 1] not in HARAKAT:
                    E(cid, "حرفٌ بلا علامة في الموضع", k); break
            if ch in HARAKAT and (k == 0 or s[k - 1] == " "):
                E(cid, "علامةٌ بلا حرف"); break
        words = s.split(" ")
        if type(c["mithal_harfi"]) is not bool: E(cid, "mithal_harfi ليس منطقيًّا")
        elif c["mithal_harfi"] != (s in AMTHILA): E(cid, "mithal_harfi لا يوافق أمثلةَ المواصفة")
        if not isinstance(c["taliq"], str): E(cid, "taliq ليس نصًّا")
        if not huqul_ok(c, len(words), cid): continue
        # خارج: الأربعة لا_حكم
        if c["fia"] == "خارج":
            if not (c["j1"] == c["haffa"] == c["fajwa"] == c["marsa"] == LH and c["j2"] in (None, LH)):
                E(cid, "خارج وحقولُه ليست لا_حكم")
        # j2 فارغةٌ حيث لا جملةَ ثانية، وحيث الحكمُ قائم
        if c["j1"] != LH:
            if (c["j2"] is None) != (c["shakl"] in WAHIDA):
                E(cid, "j2 لا توافق الشكل (null حيث لا جملةَ ثانية وحده)")
        else:
            if not (c["haffa"] == c["fajwa"] == c["marsa"] == LH and c["j2"] in (None, LH)):
                E(cid, "j1 لا_حكم وسائرُ الحقول ليست كذلك")
        if c["fia"] == "موجب":
            if c["j1"] == LH: E(cid, "موجب بلا حكم")
            else: miftah(c)
        # البدائل
        if (c["fia"] == "غموض") != (c["badail"] is not None):
            E(cid, "badail حاضرةٌ في غير غموض أو غائبةٌ فيه")
        if c["badail"] is not None:
            b = c["badail"]
            if not (isinstance(b, list) and len(b) == 2 and all(isinstance(x, dict) and sorted(x.keys()) == sorted(F5) for x in b)):
                E(cid, "badail ليست قائمةً من كائنين بالحقول الخمسة")
            else:
                for k, x in enumerate(b):
                    huqul_ok(x, len(words), cid + " بديل %d" % (k + 1))
                if b[0] == b[1]: E(cid, "البديلان متطابقان")
                if {f: c[f] for f in F5} not in b: E(cid, "الحقولُ الرئيسة ليست أحدَ البديلين")
        # السند
        sn = c["sanad"]
        if not isinstance(sn, list): E(cid, "sanad ليس قائمة"); continue
        if c["fia"] != "خارج" and len(sn) < 1: E(cid, "بلا سند")
        for x in sn:
            if not (isinstance(x, dict) and sorted(x.keys()) == ["masdar", "nass", "satr"]):
                E(cid, "سندٌ معيبُ الصيغة"); continue
            m, st, t = x["masdar"], x["satr"], x["nass"]
            if m not in FILES or type(st) is not int or not isinstance(t, str) or not t.strip():
                E(cid, "سندٌ معيب"); continue
            if not any(a <= st <= b for a, b in NITAQ[m]):
                E(cid, "سطرٌ خارج النطاق:", m, st); continue
            if "\n" in t or t not in bila_badia(lines[m][st - 1]):
                E(cid, "نصُّ السند ليس قطعةً من سطره:", m, st)
    if ERR:
        return done()
    # الأزواج
    azwaj = set()
    for c in cases:
        z = c["zawj"]
        if z is None: continue
        if z not in byid or z == c["id"]: E(c["id"], "زوجٌ مجهول"); continue
        o = byid[z]
        if o["zawj"] != c["id"]: E(c["id"], "الزوجُ غيرُ متبادل")
        if masafa(c["nass"].split(" "), o["nass"].split(" ")) != 1:
            E(c["id"], "الزوجان لا يختلفان بكلمةٍ واحدة")
        if all(c[f] == o[f] for f in F5): E(c["id"], "الزوجان لا يختلف بينهما حقل")
        azwaj.add(tuple(sorted([c["id"], z])))
    if len(azwaj) < 12: E("الأزواج", len(azwaj), "أقلُّ من 12")
    # الحصص
    def cnt(f): return sum(1 for c in cases if f(c))
    for sh in ASHKAL:
        if sh == "ش6":
            for h in ("جمع", "ترتيب_تعقيب", "ترتيب_تراخ"):
                k = cnt(lambda c: c["fia"] == "موجب" and c["shakl"] == sh and c["haffa"] == h)
                if k < 4: E("ش6", h, "موجب", k, "أقلُّ من 4")
        else:
            k = cnt(lambda c: c["fia"] == "موجب" and c["shakl"] == sh)
            if k < 4: E(sh, "موجب", k, "أقلُّ من 4")
    if cnt(lambda c: c["fia"] == "حد") < 10: E("حد أقلُّ من 10")
    kh = [c for c in cases if c["fia"] == "خارج"]
    if len(kh) < 8: E("خارج أقلُّ من 8")
    for w, name in (("لَكِنْ", "لكن"), ("بَلْ", "بل"), ("أَوْ", "أو"), ("لِأَنَّ", "لأنّ"), ("إِذَا", "إذا"), ("حَتَّى", "حتّى"),
                    ("هَذَا", "اسم إشارة")):
        if not any(w in c["nass"].split(" ") for c in kh): E("خارج بلا", name)
    if not any(any(x in ("هُوَ", "وَهُوَ", "هِيَ", "وَهِيَ", "هُمْ") for x in c["nass"].split(" ")) for c in kh):
        E("خارج بلا ضميرٍ منفصل")
    if cnt(lambda c: c["marsa"].startswith("معيَّن:")) < 6: E("معيَّن أقلُّ من 6")
    if cnt(lambda c: c["marsa"] == "محتمل") < 4: E("محتمل أقلُّ من 4")
    if cnt(lambda c: c["fajwa"] == "مرجع_غائب") < 3: E("مرجع_غائب أقلُّ من 3")
    if cnt(lambda c: c["fajwa"] == "جواب_غائب") < 4: E("جواب_غائب أقلُّ من 4")
    if cnt(lambda c: c["fajwa"] == "عائد_غير_ظاهر") < 3: E("عائد_غير_ظاهر أقلُّ من 3")
    kalimat = set(w for c in cases for w in c["nass"].split(" "))
    if len(kalimat) < 60: E("المفرداتُ قليلة:", len(kalimat))
    return done(cases, azwaj)

def done(cases=None, azwaj=None):
    if ERR:
        for e in ERR: print("ردّ:", e)
        print("فشل: %d" % len(ERR)); return 1
    from collections import Counter
    print("الحالات:", len(cases))
    print("الفئات:", dict(Counter(c["fia"] for c in cases)))
    print("الأشكال:", dict(Counter(c["shakl"] for c in cases)))
    print("موجب لكلّ شكل:", dict(Counter(c["shakl"] for c in cases if c["fia"] == "موجب")))
    print("الأزواج:", len(azwaj))
    print("صحّ"); return 0

if __name__ == "__main__":
    sys.exit(main())
