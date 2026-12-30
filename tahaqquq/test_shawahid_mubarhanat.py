"""شواهدُ مبرهنات المشروع: يُعاد برهانُ كلِّ شاهدٍ مودَعٍ على نواة Lean (scripts/fahs_shawahid.py على jadawil/shawahid_burhan.tsv).

١. الجدولان بترتيب jadawil/mubarhanat.tsv، ولكلّ مبرهنةٍ سطرٌ واحد؛ وما لا شاهدَ له وما لا تجتمع فروضُه لا يكونان إلّا ممّا سُمّي هنا (BILA، FARIGHA)، فلا يزيد أحدُهما صامتًا
   (وينقصان بلا تعديلٍ هنا: قطعُ الملفّات تجتمع فروضُها إذا زاد عددُها)؛
   و«مغلقة» بلا فروضٍ في ذلك الجدول؛ وما نُسب إلى دفعةٍ («يد/<دفعة>») أواخرُ أسمائه هي أواخرُ الأسماء المكتوبة فيها، لا أقلّ ولا أكثر.
٢. المودَعُ كلُّه تقبله النواةُ في هذا التشغيل، والعبارةُ المكتوبةُ عبارةُ الفاحص.
٣. في التشغيل نفسِه حالاتٌ باليد على `SLGE.Machine.offFrom_ge0` (‏m ≤ offFrom L 0 (m + 1) لكلّ L موجبةٍ على التوالي): شاهدٌ صحيحٌ تُكتب عبارتُه باليد، ومعطوبٌ يُردّ كلٌّ
   بسببه — رأسٌ غيرُ المبرهنة، ومعطًى ناقص، وبرهانُ فرضٍ لغير الفرض (تردّه النواةُ وحدها: وكان قبولُه عيبَ أداة البحث قبل هذا الفاحص، إذ تعود `addDecl` قبل حكم النواة)،
   وثابتٌ غائب، و`sorryAx` في شاهدين، وحسابٌ منفَّذٌ لا تراه النواة (`Lean.reduceBool`)، وحدٌّ غيرُ مغلق، ونوعٌ على غير صاحبه، ونصٌّ فاسد.
   وقبلها كلِّها في التشغيل نفسِه تجربةُ النواة (`tajriba` في الفاحص): تردّ برهانًا كاذبًا، وصادقًا جاوز حدَّ نبضاته؛ وإلّا وقف الفحص.
٤. فحصٌ لم يتمّ خطأٌ لا قبول: عمليّةٌ خرجت بخطإٍ ومخرجُها تامّ، أو مخرجٌ بلا سطر التمام، أو ناقص، أو على غير الأسماء.
٥. اختيارُ أداة الإيجاد (`ikhtiyar`) بفاحصٍ مكتوبٍ هنا، ودفعاتُ اليد التي تعود إليها (`dafaat_li`)، وضمُّ المرشَّحين (`damm`): مصدرُ المكرَّر، وسبقُ المكتوب باليد ما لا مصدرَ له، وآخرُ الدفعتين.
٦. الفاحصُ من سطر الأوامر (`main`) بحكمٍ مصنوعٍ هنا: خروجُ 1 لما رُدّ ولما لا سطرَ له وللملفّ الفارغ، و2 للوسيط الخاطئ، و`--milaf` يقرأ ملفَّه.
٧. ترتيبُ `--jaddid` (الدالّة `jaddid`) بأدواتٍ مصنوعةٍ هنا مكان Lean: ما يعيده من الدفعات (ومنها ما سقط مصدرُ سطرٍ منها ولا اسمَ ناقص)، وما يبحث عنه، وما يضمّه.
الطفرات P2087–P2098 وP2129–P2135 وP2137–P2142 (وP2136 على Qari/Jami.lean يقتلها test_tartib_mubarhanat.py)، وبابُ كلٍّ منها بتشغيل هذا الاختبار تحتها في الجلسة: ١ لـP2088 (ومعه ٢) وP2135 (ومعه ٧)؛ و٢ لـP2087 وP2089 وP2096 وP2129؛ و٣ لـP2090 وP2091 وP2093–P2095
وP2098 وP2131؛ والتجربةُ لـP2092 وP2130؛ و٤ لـP2097 وP2132؛ و٥ لـP2133 وP2134 (ومعه ٧) وP2138 وP2141 وP2142؛ و٦ لـP2137؛ و٧ لـP2139 وP2140. وكاشفٌ بلا طفرةٍ تخصّه: في ١ أسماءُ جدول الشواهد، والأنواع، والمصدرُ الذي ليس دفعة، و«مغلقة» ذاتُ فروض، وBILA وFARIGHA؛ و«٢ العدد»؛ وفي ٣
الصحيحُ، والحدُّ غيرُ المغلق، والعقدةُ اللاحقة، والعقدةُ الفاسدة، والنوعُ الفاسد، و«نفي»، و«لا برهانَ يُودَع لمغلقة»، و«لا فروضَ لها»، والاسمُ الغائب؛ وفي التجربة قبولُ الصادق دون حدّه؛ و«٤ المخرجُ التامّ»؛ و«٥ المردود» و«٥ ما يُزاد وما لا يُزاد»؛ وفي ٦ ما سوى «٦ ما لا سطرَ له» (التمامُ، والقسمُ، و`--milaf`، وما رُدّ، والملفُّ الفارغ، والوسيطُ الخاطئ). ولا يشغّل اختبارٌ أوضاعَ الأداة على Lean (`--jaddid` و`--baqi` و`--bahth` و`--yad` و`--jama`): ما تكتبه
يحكم الفاحصُ في براهينه، والبابُ ٢ في عباراته، والبابُ ١ في مصادره.
"""
import importlib.util, os, sys
R = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
# ما لا شاهدَ له: لا شيء. ومبرهنةٌ جديدةٌ بلا شاهدٍ تُسمّى هنا وفي hawkama/القارئ_على_الجداول.md §٥، أو يُكتب شاهدُها.
BILA = []
# لا تجتمع فروضُها: قطعُ `kull` التي تجاوز عددَ الملفّات اليوم في Nizam/Wiratha.lean، و«لا وضعَ بلا مدلول» ونوعُ المدلول غيرُ خالٍ.
FARIGHA = ["Nizam.Wiratha.aslIsm_5", "Nizam.Wiratha.aslIsm_6", "Nizam.Wiratha.aslIsm_7", "Nizam.Wiratha.wirth_15",
           "SLGE.Awwalan.la_wad_bila_madlul",
           # مساعدتا `where` في برهان إيداع النصّ: فرضُهما أنّ القضيّةَ ليست «له» وأنّها تغيّرت بإيداع نصّ، ولا يجتمعان
           "Nizam.IdaaTaghyir.taghyir_biismiha.ghayr", "Nizam.IdaaTaghyir.taghyir_nass.ghayr"]
nfail = nchk = 0


def chk(c, m):
    global nfail, nchk
    nchk += 1
    if not c:
        nfail += 1
        if nfail <= 20:
            print("فشل:", m)


def wahda(ism):
    s = importlib.util.spec_from_file_location(ism, os.path.join(R, "scripts", ism + ".py"))
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m


SH = wahda("shawahid_mubarhanat")
F = SH.FAHIS

# ١
J = F.satr(SH.JADWAL)[1:]
S = F.satr(SH.SHUHUD)
B = F.maudaa()
chk(S[0] == ["ism", "naw", "bi", "ibara"] and [s[0] for s in S[1:]] == [f[2] for f in J], "١ أسماءُ جدول الشواهد غيرُ أسماء الترتيب")
S = S[1:]
chk([(s[0], s[1]) for s in S if s[1] != "بلا شاهد"] == [(b[0], b[1]) for b in B], "١ المودَعُ والجدولُ يختلفان اسمًا أو نوعًا")
chk({s[1] for s in S} <= {"تطبيق", "نفي", "مغلقة", "فارغة", "بلا شاهد"}, "١ الأنواع")
for naw, asma in (("بلا شاهد", BILA), ("فارغة", FARIGHA)):
    zaid = [s[0] for s in S if s[1] == naw and s[0] not in asma]
    chk(not zaid, f"١ «{naw}» لا تُسمّى هنا: {zaid[:10]}")
yad = {f[:-len(".lean.in")]: SH.nass(os.path.join(SH.YAD, f)).split("\n") for f in os.listdir(SH.YAD)}
chk({s[2] for s in S} <= {"-"} | {"يد/" + q for q in yad}, "١ مصدرٌ ليس دفعة")
for q, v in yad.items():
    kutiba = sorted(l.split()[1].split(".")[-1] for l in v if l.startswith(("shahid ", "farigha ")))
    mansub = sorted(s[0].split(".")[-1] for s in S if s[2] == "يد/" + q)
    chk(kutiba == mansub, f"١ دفعةُ «{q}»: ما كُتب فيها غيرُ ما نُسب إليها: {sorted(set(kutiba) ^ set(mansub))[:8]}")
for f, s in zip(J, S):
    if s[1] == "مغلقة" and f[4] != "0":
        chk(False, f"١ «{s[0]}» مغلقةٌ ولها فروض")

# ٣: عقدُها 0 المبرهنة، 1 Nat، 3 (fun x => x)، 7 (fun x => Nat.succ_pos x)، 9 العدد
G = "SLGE.Machine.offFrom_ge0"
S0 = "cSLGE.Machine.offFrom_ge0| cNat| b0 l1,2 a0,3 cNat.succ_pos| a5,2 l1,6 a4,7 n2 a8,9"
SORRY = "cSLGE.Machine.offFrom_ge0| cNat| b0 l1,2 a0,3 csorryAx|0 cNat.lt| n0 a6,7 cNat.succ| a9,2 a8,10 a5,11 cBool.false| a12,13 l1,14 a4,15 n2 a16,17"
# برهانُ الفرض فيه `Eq.refl` على `Lean.reduceBool System.Platform.isWindows = false`: تقبله النواةُ بحسابٍ منفَّذ، ومسلّمتُه داخلَ ثابتٍ لا يُكشف جسمُه (opaque)
MUNAFFADH = ("cSLGE.Machine.offFrom_ge0| cNat| b0 l1,2 a0,3 cNat.succ_pos| cEq|1 cBool| a6,7 cLean.reduceBool| cSystem.Platform.isWindows| a9,10 a8,11 cBool.false| a12,13 "
             "b1 a5,15 l14,16 cEq.refl|1 a18,7 a19,13 a17,20 l1,21 a4,22 n2 a23,24")
HALAT = [
    ((G, "تطبيق", S0), None),
    (("Dal.fakk_n", "تطبيق", S0), "رأسُه SLGE.Machine.offFrom_ge0"),
    ((G, "تطبيق", S0.rsplit(" ", 2)[0]), "معطياتُه 2 من 3"),
    ((G, "تطبيق", S0.replace("Nat.succ_pos", "Nat.zero_le")), "ردّته النواة"),
    ((G, "تطبيق", S0.replace("Nat.succ_pos", "Nat.succ_poss")), "unknown constant"),
    ((G, "تطبيق", SORRY), "مسلّماتٌ #[sorryAx]"),
    ((G, "تطبيق", SORRY.replace(" n2 ", " n3 ")), "مسلّماتٌ #[sorryAx]"),   # المسلّمةُ نفسُها في شاهدٍ ثانٍ: زيارةُ الأوّل لا تُخفيها
    ((G, "تطبيق", MUNAFFADH), "مسلّماتٌ #[Lean.trustCompiler]"),
    ((G, "تطبيق", S0.replace("n2", "b0")), "ليس مغلقًا"),
    ((G, "تطبيق", S0.replace("a8,9", "a8,19")), "عقدةٌ لاحقة"),
    ((G, "تطبيق", "ن1"), "عقدةٌ فاسدة"),
    ((G, "في برهان", S0), "نوعُه «في برهان»"),
    ((G, "نفي", S0.rsplit(" ", 2)[0]), "نتيجتُه ليست False"),
    ((G, "مغلقة", "-"), "ليست مغلقة"),
    ((G, "مغلقة", S0), "لا برهانَ يُودَع لمغلقة"),
    ((G, "فارغة", "cNat.succ_pos|"), "ردّته النواة"),
    (("Nizam.TartibMubarhanat.jadwal_maqbul", "فارغة", "cNat.succ_pos|"), "لا فروضَ لها"),
    (("SLGE.Machine.offFrom", "مغلقة", "-"), "لا مبرهنةَ بهذا الاسم"),
    (("La.Ahad", "فارغة", S0), "لا مبرهنةَ بهذا الاسم"),
]

# ٢ و٣ في عمليّةٍ واحدة
H = F.fahs(B + [list(r) for r, _ in HALAT])
ibara = {s[0]: s[3] for s in S}
for (n, naw, _), (ok, t) in zip(B, H):
    if not ok:
        chk(False, f"٢ «{n}» {t}")
    elif ibara[n] != SH.ibara(t):
        chk(False, f"٢ «{n}» عبارتُه في الجدول غيرُ عبارة الفاحص")
chk(len(H) == len(B) + len(HALAT), "٢ العدد")
for ((n, naw, b), w), (ok, t) in zip(HALAT, H[len(B):]):
    if w is None:
        chk(ok and t == "2 ≤ SLGE.Machine.offFrom (fun x => x) 0 (2 + 1)", f"٣ الصحيح: {ok} {t}")
    else:
        chk(not ok and w in t, f"٣ {n} «{naw}» {b[:40]}…: {'قُبل' if ok else t} والمتوقَّعُ ردٌّ بـ«{w}»")

# ٤: المخرجُ التامُّ يُقرأ، وكلُّ ما نقص منه يُردّ؛ ثمّ عمليّةٌ حقيقيّةٌ تكتب مخرجًا تامًّا وتخرج بخطإ
TAMM = [["قُبل", "أ", "ع"], ["رُدّ", "ب", "س"], ["تمّ", "2"]]
chk(F.qiraa(["أ", "ب"], 0, TAMM) == [(True, "ع"), (False, "س")], "٤ المخرجُ التامّ")


def yuradd(m, f, *a):
    try:
        f(*a)
        chk(False, f"٤ {m} قُبل")
    except RuntimeError as e:
        chk("لم يتمّ الفحص" in str(e), f"٤ {m}: {e}")


yuradd("خروجٌ بخطإٍ ومخرجٌ تامّ", F.qiraa, ["أ", "ب"], 1, TAMM)
yuradd("بلا سطر التمام", F.qiraa, ["أ", "ب"], 0, TAMM[:-1])
yuradd("بلا مخرج", F.qiraa, ["أ", "ب"], 0, [])
yuradd("سطرٌ ناقص", F.qiraa, ["أ", "ب"], 0, TAMM[1:])
yuradd("على غير الأسماء", F.qiraa, ["ب", "أ"], 0, TAMM)
asl = F.wahdat, F.LEAN
F.wahdat, F.LEAN = (lambda: []), f'''
#eval show IO Unit from do
  let o ← IO.FS.Handle.mk ((← IO.getEnv "SHAHID_MAKHRAJ").getD "") .write
  o.putStrLn "قُبل\\t{G}\\tع"
  o.putStrLn "تمّ\\t1"
example : False := trivial
'''
yuradd("عمليّةٌ كتبت مخرجًا تامًّا وخرجت بخطإ", F.fahs, [[G, "تطبيق", S0]])
F.wahdat, F.LEAN = asl

# ٥: مرشَّحون بأسمائهم، والمقبولُ منهم ما في MAQBUL
MAQBUL = {("أ", "تطبيق", "ب2"), ("أ", "تطبيق", "ب3"), ("ب", "مغلقة", "-"), ("ج", "تطبيق", "ب4"), ("هـ", "مغلقة", "-")}
ARD = {"أ": [("تطبيق", "-", "ب1"), ("تطبيق", "يد/س", "ب2"), ("تطبيق", "-", "ب3")], "ب": [("تطبيق", "-", "قديم")], "ج": [("تطبيق", "-", "ب4")],
       "د": [("تطبيق", "-", "ب5")], "هـ": []}
m, r = SH.ikhtiyar(list(ARD), ARD, lambda rows: [(x in MAQBUL, "ع" + x[2]) for x in rows])
chk(m == {"أ": ("تطبيق", "يد/س", "ب2", "عب2"), "ب": ("مغلقة", "-", "-", "ع-"), "ج": ("تطبيق", "-", "ب4", "عب4"), "هـ": ("مغلقة", "-", "-", "ع-")}, f"٥ المختار: {m}")
chk(r == [("أ", "عب1"), ("ب", "عقديم"), ("د", "عب5")], f"٥ المردود: {r}")
chk(SH.dafaat_li(["Nizam.Wiratha.wirth_15"], {}) == ["wiratha"], "٥ دفعةُ اسمٍ ليس في الجدول")
chk(SH.dafaat_li(["La.ahad_hunak"], {"La.ahad_hunak": "يد/nizam"}) == ["nizam"] and SH.dafaat_li(["La.ahad_hunak"], {}) == [], "٥ دفعةُ مصدره")

ARD2 = {"أ": [("تطبيق", "-", "ب١")], "ب": [("تطبيق", "يد/q", "ب٢")], "ج": [("تطبيق", "-", "ب٥")], "د": []}
SH.damm(ARD2, "يد/w", [["أ", "تطبيق", "ب١"], ["ب", "تطبيق", "ب٣"], ["ج", "تطبيق", "ب٦"], ["د", "تطبيق", "ب٧"], ["هـ", "تطبيق", "ب٤"], ["أ", "مغلقة", "-"]])
SH.damm(ARD2, "-", [["ب", "تطبيق", "ب٢"], ["ب", "نفي", "ب٢"]])
SH.damm(ARD2, "يد/z", [["د", "تطبيق", "ب٧"]])
chk(ARD2.pop("أ") == [("تطبيق", "يد/w", "ب١")], "٥ مصدرُ المكرَّر")
chk(ARD2.pop("ج") == [("تطبيق", "يد/w", "ب٦"), ("تطبيق", "-", "ب٥")], "٥ المكتوبُ باليد قبل ما لا مصدرَ له")
chk(ARD2.pop("د") == [("تطبيق", "يد/z", "ب٧")], "٥ آخرُ الدفعتين")
chk(ARD2 == {"ب": [("تطبيق", "يد/q", "ب٢"), ("تطبيق", "يد/w", "ب٣"), ("نفي", "-", "ب٢")]}, "٥ ما يُزاد وما لا يُزاد")

# ٦: ثلاثةُ أسماءٍ من جدول المبرهنات، والحكمُ مصنوع
import contextlib, io, tempfile


def saffir(wasait, rows, marfud=()):
    """(رمزُ الخروج، المخرج، ما عُرض) لـ`main` على ملفٍّ فيه rows."""
    urida = []
    asl = F.fahs, F.BURHAN, F.MUBARHANAT, sys.argv
    with tempfile.TemporaryDirectory() as d:
        b, j = os.path.join(d, "b.tsv"), os.path.join(d, "j.tsv")
        for p, u, x in ((b, F.UMUD, rows), (j, ["0", "1", "ism"], [["0", "0", n] for n in ("أ", "ب", "ج")])):
            with open(p, "w", encoding="utf-8") as f:
                f.write("\n".join("\t".join(y) for y in [u] + x) + "\n")
        F.fahs = lambda r: urida.extend(x[0] for x in r) or [(x[0] not in marfud, "س") for x in r]
        F.BURHAN, F.MUBARHANAT, sys.argv = (b if "--milaf" not in wasait else "/la/milaf"), j, ["f"] + [b if w == "B" else w for w in wasait]
        o = io.StringIO()
        try:
            with contextlib.redirect_stdout(o):
                r = F.main()
        finally:
            F.fahs, F.BURHAN, F.MUBARHANAT, sys.argv = asl
    return r, o.getvalue(), urida


KULL = [[n, "مغلقة", "-"] for n in ("أ", "ب", "ج")]
chk(saffir([], KULL) == (0, "قُبل 3 من 3، وبلا سطرٍ 0\n", ["أ", "ب", "ج"]), "٦ التمام")
chk(saffir(["1/2"], KULL) == (0, "قُبل 1 من 1، وبلا سطرٍ 0\n", ["ب"]), "٦ القسم")
chk(saffir(["--milaf", "B"], KULL)[0] == 0, "٦ --milaf")
chk(saffir([], KULL, ["ب"])[:2] == (1, "رُدّ\tب\tس\nقُبل 2 من 3، وبلا سطرٍ 0\n"), "٦ ما رُدّ")
chk(saffir([], KULL[:2])[:2] == (1, "بلا سطر\tج\nقُبل 2 من 2، وبلا سطرٍ 1\n"), "٦ ما لا سطرَ له")
chk(saffir([], [])[0] == 1, "٦ الملفُّ الفارغ")
for w in (["3"], ["1/0"], ["2/2"], ["x/3"], ["--milaf"], ["0/2", "1/2"]):
    chk(saffir(w, KULL)[0] == 2, f"٦ الوسيطُ الخاطئ {w}")



# ٧: أدواتٌ مصنوعةٌ تسجّل ما طُلب منها
def jaddid(baqi, masdar, katabat):
    """(الدفعاتُ المُعادة، ما بُحث عنه، ما ضُمّ) لـ`jaddid`: وما لا شاهدَ له baqi، ومصادرُ الجدول masdar، وما تكتبه كلُّ دفعةٍ katabat."""
    uidat, buhitha, dumma = [], [], []
    asl = SH.baqi, SH.yad, SH.bahth, SH.jama, SH.SHUHUD
    with tempfile.TemporaryDirectory() as d:
        j = os.path.join(d, "j.tsv")
        with open(j, "w", encoding="utf-8") as f:
            f.write("\n".join([SH.UMUD] + [f"{n}\tتطبيق\t{m}\tع" for n, m in masdar.items()]) + "\n")

        def yad_(mujallad, dafaat):
            uidat.extend(dafaat)
            for q in dafaat:
                with open(os.path.join(mujallad, f"yad_{q}.burhan"), "w", encoding="utf-8") as f:
                    f.write("".join(f"{n}\tتطبيق\tب\n" for n in katabat.get(q, [])))

        def bahth_(asma, mujallad):
            buhitha.extend(asma)
            os.makedirs(mujallad)
            open(os.path.join(mujallad, "m0.tsv.burhan"), "w").close()

        SH.baqi, SH.yad, SH.bahth, SH.jama, SH.SHUHUD = (lambda: list(baqi)), yad_, bahth_, (lambda p: dumma.extend(os.path.basename(x) for x in p)), j
        try:
            with contextlib.redirect_stdout(io.StringIO()):
                SH.jaddid(d)
        finally:
            SH.baqi, SH.yad, SH.bahth, SH.jama, SH.SHUHUD = asl
    return uidat, buhitha, dumma


M = {s[0]: s[2] for s in S}
W = "Nizam.Wiratha.jinat_khassa"
chk(M.get(W) == "يد/wiratha" and jaddid([], M, {}) == ([], [], []), "٧ لا شيءَ يُعاد")
chk(jaddid([], {**M, W: "-"}, {}) == (["wiratha"], [], ["yad_wiratha.burhan"]), "٧ مصدرٌ سقط")
chk(jaddid(["Nizam.Wiratha.wirth_15", "La.ahad"], M, {"wiratha": ["Nizam.Wiratha.wirth_15"]}) == (["wiratha"], ["La.ahad"], ["yad_wiratha.burhan", "m0.tsv.burhan"]), "٧ ما وُجد باليد لا يُبحث عنه")

if nfail:
    print(f"شواهدُ المبرهنات: فشل {nfail} من {nchk} (مبرهنةٌ جديدةٌ أو مغيَّرة، أو ختمٌ جديد: ما يُعاد في رأس scripts/shawahid_mubarhanat.py)")
    sys.exit(1)
adad = {}
for s in S:
    adad[s[1]] = adad.get(s[1], 0) + 1
print(f"شواهدُ المبرهنات: {nchk}/{nchk} — {len(B)} سطرًا لـ{len(J)} مبرهنة، قبلت النواةُ ما فيها من برهان: {adad}؛ وحالاتٌ باليد {len(HALAT)}")
