"""اختبارُ الجدول الجامع للأوزان وشواهد المبرهنات: `Jisr/AwzanJami.lean`، و`Jisr/MufradShawahid.lean`، و`mufrad --awzan`، و`scripts/qiyas_awzan.py`.

١. المولَّدان بايتًا: `Jisr/AwzanJadwal.lean` مخرجُ bina_awzan.py، و`Jisr/MufradShawahid.lean` مخرجُ bina_shawahid.py؛ وبصمتا الجدولين هما
   المختومتان في mudaat/sijill.json «معلومات-سابقة»؛ وترتيبُ الحوامل في المولِّد هو ترتيبُ `Dal.hawamil`.
٢. خاناتُ ثلاثةَ عشرَ وزنًا بتوقّعٍ باليد، وأبنيةُ الاسم الثلاثيّ المجرّد العشرةُ باليد.
٣. مخرجُ `mufrad --awzan` على خمس كلماتٍ بتوقّعٍ باليد (و«قَالَ» تُسترجع بألفها أصلًا لا من ق و ل)، منها ما لا اشتقاقَ له، والاستعمالُ الخاطئ خروجٌ بـ2.
٤. قارئُ جذوع QAC على سبعة جذوعٍ باليد، والمطابقةُ على جدولٍ مصنوع.
٥. لكلّ مبرهنةٍ عامّةٍ في الملفّين شاهدٌ واحد، وتُردّ القائمةُ إن نقص منها أو زاد.
٦. بالمودَعات (إن حضرت): سندُ كلّ صفٍّ وكلّ شاهد، والجدولان بايتًا، وأعدادُ القياس على الشطرين.

الطفرات، بـ`tafrat_juz.py` على 915fe4a بلا مودَع (14 من 14): يقتل البناءُ P1981–P1984 وP1988 (Jisr/AwzanJami.lean) وP1990 (Jisr/MufradShawahid.lean)؛ ويقتل هذا
الاختبارُ P1980 وP1985–P1987 وP1989 وP1991–P1993. وفحوصُ ٦ بالمودَع كاشفةٌ بلا طفرةٍ تخصّها.
"""
import hashlib, json, os, re, subprocess, sys
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "scripts"))
import bina_awzan as B, bina_shawahid as S, qiyas_awzan as Q
BIN = os.path.join(ROOT, ".lake/build/bin/mufrad")
D = os.environ.get("MUDAA_DIR", "")
nfail = nchk = 0


def chk(c, m):
    global nfail, nchk
    nchk += 1
    if not c:
        nfail += 1
        print("فشل:", m)


def nass(p):
    return open(os.path.join(ROOT, p), encoding="utf-8").read()


# ١
r = B.sufuf() + B.lawahiq()
chk(nass("Jisr/AwzanJadwal.lean") == B.lean(r), "١ AwzanJadwal.lean ليس مخرجَ المولِّد")
chk(nass("Jisr/MufradShawahid.lean") == S.lean(), "١ MufradShawahid.lean ليس مخرجَ المولِّد")
SJ = {m["milaf"]: m for m in json.loads(nass("mudaat/sijill.json"))["sijill"]}
for f, t in (("awzan_jami.tsv", B.tsv(r)), ("shawahid_mufrad.tsv", S.tsv())):
    m = SJ.get(f, {})
    chk(m.get("sha256") == hashlib.sha256(t.encode()).hexdigest() and m.get("hala") == "مختوم" and m.get("naw") == "معلومات-سابقة",
        f"١ {f}: البصمةُ أو الختمُ أو النوع")
h = re.search(r"def hawamil : List Char :=\s*\[(.*?)\]", nass("Dal/Makharij.lean"), re.S)[1]
chk(re.findall(r"'(.)'", h) == B.HAWAMIL, "١ ترتيبُ الحوامل")

# ٢: a = أصل، والرقمُ بعده موضعُه، ثمّ الحالة (فتحة 0، ضمّة 1، كسرة 2، سكون 3)؛ z = زائدٌ برقم حامله
YAD = {
    ("فَعَّال", 3): "a0.0 a1.3 a1.0 z2.3 a2.1", ("مَفْعُول", 3): "z27.0 a0.3 a1.1 z28.3 a2.1", ("اِسْتَفْعَلَ", 3): "z0.2 z20.3 z18.0 a0.3 a1.0 a2.0",
    ("فَعْلَلِيل", 5): "a0.0 a1.3 a2.0 a3.2 z11.3 a4.1", ("فِعْلَلّ", 4): "a0.2 a1.3 a2.0 a3.3 a3.1", ("تَفَاعَلَ", 3): "z18.0 a0.0 z2.3 a1.0 a2.0",
    ("يَفْتَعِلُ", 3): "z11.0 a0.3 z18.0 a1.2 a2.1", ("فُعَيْل", 3): "a0.1 a1.0 z11.3 a2.1", ("أَفْعِلَة", 3): "z0.0 a0.3 a1.2 a2.0 z18.1",
    ("مُفْعَلّ", 3): "z27.1 a0.3 a1.0 a2.3 a2.1", ("فَوَاعِيل", 3): "a0.0 z28.0 z2.3 a1.2 z11.3 a2.1", ("فَعْلَلَ", 4): "a0.0 a1.3 a2.0 a3.0",
    ("اِفْعَوْعَلَ", 3): "z0.2 a0.3 a1.0 z28.3 a1.0 a2.0"}
KH = {(x[2], x[1]): B.ramz(x[8]) for x in r}
for k, v in YAD.items():
    chk(KH.get(k) == v, f"٢ {k}: {KH.get(k)}")
chk([x[2] for x in r if x[0] == "اسم ثلاثيّ مجرّد"] == ["فَعْل", "فِعْل", "فُعْل", "فَعَل", "فَعِل", "فَعُل", "فُعَل", "فُعُل", "فِعَل", "فِعِل"], "٢ العشرة")
chk(len(r) == 702 and max(len(x[8]) for x in r) == 7, "٢ العدد والطول")
# ما صُحّح على نصّ المصدر قبل الختم (الكتاب س14863، س18945، س19013–19014، س19083)
W = {(x[0], x[2], x[6]) for x in r}
for k in (("جمع تكسير", "فِعَالَة", 14863), ("جمع تكسير", "فُعُولَة", 14863), ("اسم ثلاثيّ مزيد", "تَفْعِيلَة", 18945), ("اسم ثلاثيّ مزيد", "فُعْلُل", 19013),
          ("اسم ثلاثيّ مزيد", "فُعْلَل", 19014), ("فعل مضارع مزيد", "يَتَفَعَّلُ", 19083)):
    chk(k in W, f"٢ {k}")
chk(("مصدر ثلاثيّ", "فِعَالَة", 14863) not in W, "٢ فِعَالَة س14863 جمعٌ لا مصدر")


# ٣
def run(*a):
    p = subprocess.run([BIN, *a], capture_output=True, text=True)
    return p.returncode, p.stdout


TAWAQQU = {
    "30,67,110,47,62": ["ishtiqaq\t4\t7,16,27,15\t-\t262 اسم رباعيّ مزيد"],                       # قِطْمِيرٍ: فِعْلِيل
    "28,11,52": ["ishtiqaq\t3\t7,2,13\t-\t1 اسم ثلاثيّ مجرّد؛ 366 مصدر ثلاثيّ؛ 404 اسم فاعل ومفعول"],  # قَالَ: الألفُ أصلًا على فَعْل، لا ق و ل
    "48,60,104": ["ishtiqaq\t3\t12,15,26\t-\t4 اسم ثلاثيّ مجرّد؛ 367 مصدر ثلاثيّ؛ 405 اسم فاعل ومفعول؛ 459 فعل ماضٍ مجرّد"],
    "28,55,72": ["ishtiqaq\t3\t7,13,18\t-\t1 اسم ثلاثيّ مجرّد؛ 366 مصدر ثلاثيّ؛ 404 اسم فاعل ومفعول"],
    "32,72,104,104,104,104,104,104": ["ishtiqaq\tلا"],
}
for w, t in TAWAQQU.items():
    c, o = run("--awzan", w)
    chk(c == 0 and o.splitlines()[1:] == t, f"٣ {w}: {o}")
for a in (["--awzan"], ["--awzan", "س"], ["--basma", "1"]):
    chk(run(*a) == (2, ""), f"٣ الاستعمال {a}")
chk(run("--basma")[1] == f"awzan_jami.tsv\t{SJ.get('awzan_jami.tsv', {}).get('sha256')}\nshawahid_mufrad.tsv\t{SJ.get('shawahid_mufrad.tsv', {}).get('sha256')}\n", "٣ البصمتان")

# ٤
M = Q.MURSAL
for f, t in {"kataba": [(8, 0), (18, 0), (26, 0)], "{Dorib": [(0, M), (12, 3), (15, 2), (26, 3)], "kaAtibFA": [(8, 0), (2, 3), (18, 2), (26, 0)],
             "Darabuw^A@": [(12, 0), (15, 0), (26, 1), (28, 3)], "EarabiY~N": [(3, 0), (15, 0), (26, 2), (11, 3), (11, 1)], "$ayo_#FA": [(10, 0), (11, 3), (0, 0)], "l~aEal~a": [(13, 0), (3, 0), (13, 3), (13, 0)]}.items():
    chk(Q.khalaya(f) == t, f"٤ {f}: {Q.khalaya(f)}")
JD = [(3, [("a", 0, 0), ("z", 2, 3), ("a", 1, 2), ("a", 2, 1)])]
chk(Q.ahjiba(Q.khalaya("kaAtibaAni"), [8, 18, 26], JD) == [1], "٤ لاحقةُ ان")
chk(Q.ahjiba(Q.khalaya("kaAtabo"), [8, 18, 26], JD) == [] and Q.ahjiba(Q.khalaya("kaAtib"), [8, 18, 15], JD) == [], "٤ ما لا يطابق")
chk(Q.tabaqa([7, 28, 13]) == "معتلّ" and Q.tabaqa([17, 13, 13]) == "مضعَّف" and Q.tabaqa([0, 8, 13]) == "مهموز" and Q.tabaqa([8, 18, 26]) == "سالم", "٤ الطبقات")

# ٥
chk(sorted(S.asma()) == sorted(x[0] for x in S.SHAWAHID) and len(S.SHAWAHID) == 63, "٥ مبرهنةٌ بلا شاهد أو شاهدٌ بلا مبرهنة")
hifz, S.SHAWAHID = S.SHAWAHID, S.SHAWAHID[1:]
chk(any("mem_kull" in k for k in S.fahs("/la-yujad")), "٥ نقصُ شاهدٍ لا يُردّ")
S.SHAWAHID = hifz
audit = nass("Audit.lean")
for n in S.asma():
    chk(re.search(rf"^#print axioms Jisr\.(TanahiMufrad|AwzanJami)\.{n}$", audit, re.M), f"٥ {n} ليس في Audit.lean")

# ٦
if D and all(os.path.exists(os.path.join(D, f)) for f in (B.KT, B.AL, B.QT, S.QAC)):
    n, k = B.fahs(D, r)
    chk(n == 702 and not k, f"٦ أسانيدُ الأوزان {n} {k[:3]}")
    k = S.fahs(D)
    chk(not k, f"٦ أسانيدُ الشواهد {k[:3]}")
    for f, t in (("awzan_jami.tsv", B.tsv(r)), ("shawahid_mufrad.tsv", S.tsv())):
        p = os.path.join(D, f)
        chk(not os.path.exists(p) or open(p, "rb").read() == t.encode(), f"٦ {f} في المودَعات ليس المولَّد")
    J = [(x[1], x[8]) for x in B.sufuf()]
    for sh, t in (("أ", (2704, 2740)), ("ب", (2637, 2674))):
        v = [x for x in Q.qis(D, sh, J)[1].values() if x[0] == "سالم"]
        chk((sum(bool(x[1]) for x in v), len(v)) == t, f"٦ القياسُ على «{sh}»")
else:
    print("تُرك ٦: المودَعاتُ غائبة")

print(f"test_awzan_jami: {nchk - nfail}/{nchk}")
sys.exit(1 if nfail else 0)
