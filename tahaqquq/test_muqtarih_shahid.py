#!/usr/bin/env python3
"""٥ت٤٩. المقترِحُ لا يشهد (Nizam/MuqtarihShahid.lean، والأداة naqis --sadd-baqi / --shahid / --azwaj).

سندُه رسالةُ المالك في الجلسة (2027-01-02، 08:27 بتوقيت عمّان)، وأوّلُها
«هل أبني الثلاثة (حقلَ المقترِح في الشاهد، والترتيبَ المعجميّ للسدّ، ومولِّدَ أزواج التفضيل) في Mashru في main …».
وصدرُها سؤالُ البنّاء في جلسةٍ أخرى معدَّلًا (رأسُ Nizam/TartibShahid.lean في الطلب #184)،
وآخرُ لفظ الصدر قبل «سنراجع» بقول خطّة #184 (وتؤرّخ الرسالةَ 08:26 كذلك الرأس، ويقف نقلُها عند «الشامل» بلا «…»،
وجعلُهما على هذه الرسالة قراءةُ البنّاء)، ولا يُعلم في هذه الجلسة أيُّ لفظٍ قبل «سنراجع» هو آخرُه؛
وقولُ المالك منها «انت تعيد بنا Mashru وفق هذا التعديل الدستوري»، وآخرُها «أوافق على الدمج والتصحيح».

المرجعُ هنا بايثون كتبه البنّاءُ من التعريفات في رأس Nizam/MuqtarihShahid.lean، لا من شفرة Lean ولا من مخرج الأداة:
- الإكمالُ `Yukmil`: ذرّاتٌ لا تمسّ المنفيّ تُصدق بها الصيغةُ مع المعلوم؛ والإكمالاتُ الدنيا بطريقين مستقلّين: من المسارات (كلُّ إكمالٍ أدنى هو مسارٌ
  منه ما ليس معلومًا)، وبعدّ كلّ المجموعات في الجداول الصغيرة (سبعُ ذرّاتٍ فما دون)؛ ويُقابَل الطريقان.
- الترتيبُ `qabl`: الأقلُّ ذرّاتٍ أوّلًا، ثمّ المعجميُّ على أرقام الذرّات تصاعديًّا (مقارنةُ القوائم في بايثون).
- الجوابُ: مصدَّقةٌ إن صدقت الصيغةُ بالمعلوم، وإلّا معلَّقةٌ ببطاقاتها مرتّبةً، أو ممتنعةٌ إن لم تكن بطاقة.
- الزوجُ: لكلّ اقتراحٍ يخالف الجوابَ بعد ترتيب بطاقاته وحذف مكرّرها؛ مختارُه الجوابُ ومرفوضُه الاقتراحُ كما اقتُرح.
- يشهد: فحصُ النواة باسمٍ غيرِ فارغ، ومودَعٌ بصمتُه غيرُ فارغةٍ في mudaat/sijill.tsv؛ ولا يشهد قولٌ ولا نموذج. والمعلومُ ما شهد له مَن يشهد وحدَه.

١. جداولُ عشوائيّةٌ بذرتُها ثابتة (20270102): مخرجُ --sadd-baqi و--shahid و--azwaj يطابق المرجع سطرًا سطرًا.
٢. سلّمُ المرفق (tahaqquq/naqis_sullam.tsv) بتعديلاتٍ مسمّاة: --sadd-baqi يطابق المرجع؛ واقتراحُ «مصدَّقة» لكلّ صيغةٍ لم تُصدَّق يولّد زوجًا (الجزمُ بلا سند مرفوض)؛
   وبطاقاتُ الجواب بأيّ ترتيبٍ وتكرارٍ لا تولّد زوجًا؛ والمُدمَجُ (--sullam) والملفّ سواء (اتّساقٌ بين مخرجين للأداة، لا توقّعٌ مستقلّ).
٣. ما اقترحه مَن لا يشهد لا يغيّر المعلومَ ولا السدّ: إضافةُ شواهدَ من نموذجٍ أو قول لا تغيّر سطرًا بعد سطور الشواهد.
٤. العددُ الثاني في سطر azwaj (ما يدخل بياناتِ القواعد من الأزواج) صفرٌ في كلّ تشغيل.
٥. المُدخَلُ المعيب يخرج 2 بلا مخرج.
**وصُحّح المرجعُ بعد أوّل تشغيل** (2027-01-02): فشل ٢ في خمس حالات، لأنّ عدَّ «موافق» في المرجع (`want_m`) أسقط اقتراحَ «مصدَّقة» على صيغةٍ مصدَّقة؛ وهو
موافقٌ بتعريف `zawj` (لا زوجَ لاقتراحٍ يساوي الجوابَ بعد `kanun`)، فزيد عدُّه. والخطأُ في المرجع لا في الأداة، والتصحيحُ من التعريف لا من المخرج.
طفراتُه P2427–P2429 وP2440–P2449 على Nizam/MuqtarihShahid.lean وQari/Naqis.lean (tafrat.json؛ وكانت أرقامُ تسعٍ منها P2430–P2438، فأُعيد ترقيمُها لتصادمها
بطفرات الطلب #184 قبل أيّ تشغيل). وقاتلُها بـtafrat_juz.py على 9d3c3cf بلا MUDAA_DIR ولا .mudaa (قُتلت 13 من 13): البناءُ لـP2427–P2429
وP2441–P2446، وهذا الاختبارُ لـP2440 وP2447–P2449.
"""
import itertools, pathlib, random, subprocess, sys, tempfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
NAQIS = ROOT / ".lake/build/bin/naqis"
fails = 0; checks = 0

def check(c, msg):
    global fails, checks
    checks += 1
    if not c:
        fails += 1
        if fails <= 20: print("فشل:", msg)

def tool(*args):
    p = subprocess.run([str(NAQIS), *args], capture_output=True, text=True)
    return p.returncode, p.stdout.rstrip("\n"), p.stderr.strip()

if not NAQIS.exists():
    print("الأداة غير مبنيّة: naqis"); sys.exit(1)

# السجلّ: بصماتُ أسطر mudaa في المصدر الذي يُولَّد منه Faahis/SijillMakhtum.lean.
REG = [l.split("\t")[1] for l in (ROOT / "mudaat/sijill.tsv").read_text(encoding="utf-8").splitlines()
       if l.startswith("mudaa\t")]

def qira(nass):
    atoms, live, fs = [], [], {}
    order = []
    for ln in nass.split("\n"):
        if not ln or ln.startswith("#"): continue
        f = ln.split("\t")
        if f[0] == "atom": atoms.append(f[1])
        elif f[0] == "live" and len(f) == 2: live = [x for x in f[1].split(",")] if f[1] else []
        elif f[0] == "formula":
            path = f[2].split(",") if f[2] else []
            if f[1] not in fs: fs[f[1]] = []; order.append(f[1])
            fs[f[1]].append(path)
    idx = {a: i for i, a in enumerate(atoms)}
    K = 0
    for a in live: K |= 1 << idx[a]
    siyagh = [(n, [[idx[a] for a in p] for p in fs[n]]) for n in order]
    return atoms, idx, K, siyagh

def qima(K, paths): return any(all((K >> i) & 1 for i in p) for p in paths)

def dunya_masarat(K, D, paths):
    c = set()
    for p in paths:
        s = 0
        for i in p:
            if not (K >> i) & 1: s |= 1 << i
        if s & D == 0: c.add(s)
    return {s for s in c if not any(t != s and t & s == t for t in c)}

def dunya_kull(K, D, paths, n):
    yk = [s for s in range(1 << n) if s & D == 0 and qima(K | s, paths)]
    return {s for s in yk if not any(t != s and t & s == t for t in yk)}

def mift(s): return (bin(s).count("1"), [i for i in range(s.bit_length()) if (s >> i) & 1])

def sadd(K, D, paths): return [] if qima(K, paths) else sorted(dunya_masarat(K, D, paths), key=mift)

def jawab(K, D, paths):
    if qima(K, paths): return ("musaddaq",)
    s = sadd(K, D, paths)
    return ("mumtani",) if not s else ("muallaq", s)

def kanun(p): return ("muallaq", sorted(set(p[1]), key=mift)) if p[0] == "muallaq" else p

def majmua(atoms, m): return "{" + ",".join(a for i, a in enumerate(atoms) if (m >> i) & 1) + "}"

def wasf(atoms, m): return "-" if m == 0 else ",".join(a for i, a in enumerate(atoms) if (m >> i) & 1)

def satr_sadd(atoms, K, D, n, paths):
    j = jawab(K, D, paths)
    if j[0] == "musaddaq": return n + "\tمصدَّقة\t-\t-"
    if j[0] == "mumtani": return n + "\tممتنعة\t-\t-"
    return n + "\tمعلَّقة\t" + "|".join(majmua(atoms, c) for c in j[1]) + "\t" + ",".join(str(mift(c)[0]) for c in j[1])

def kitaba(atoms, q):
    if q[0] == "musaddaq": return "مصدَّقة"
    if q[0] == "mumtani": return "ممتنعة"
    return "معلَّقة:-" if not q[1] else "معلَّقة:" + "|".join(majmua(atoms, c) for c in q[1])

def tabbiq(idx, K, D, toks):
    for t in toks:
        i = idx[t[1:]]
        if t[0] == "-": K &= ~(1 << i)
        elif t[0] == "+": K |= 1 << i
        elif t[0] == "!": D |= 1 << i
    return K, D

def yashhad(pr):
    if pr.startswith("nawat:"): return pr[6:] != ""
    if pr.startswith("mudaa:"): b = pr[6:]; return b != "" and b in REG
    return False

def iqtirah(idx, v):
    if v == "musaddaq": return ("musaddaq",)
    if v == "mumtani": return ("mumtani",)
    cs = []
    for b in [x for x in v.split("|") if x]:
        m = 0
        for a in [x for x in b.split(",") if x]: m |= 1 << idx[a]
        cs.append(m)
    return ("muallaq", cs)

def kitaba_iqtirah(atoms, q):
    if q[0] != "muallaq": return q[0]
    return "|".join(",".join(a for i, a in enumerate(atoms) if (c >> i) & 1) for c in q[1])

tmp = pathlib.Path(tempfile.mkdtemp(prefix="muqtarih_shahid_"))
rng = random.Random(20270102)

# ١. جداولُ عشوائيّة
kull_tatabuq = 0
for t in range(40):
    n = rng.randint(3, 7)
    atoms = [f"x{i}" for i in range(n)]
    live = [a for a in atoms if rng.random() < 0.3]
    fs = []
    for k in range(rng.randint(1, 4)):
        for _ in range(rng.randint(1, 3)):
            fs.append((f"f{k}", rng.sample(atoms, rng.randint(1, min(3, n)))))
    nass = "".join(f"atom\t{a}\t-\n" for a in atoms) + "live\t" + ",".join(live) + "\n" + \
        "".join(f"formula\t{nm}\t{','.join(p)}\t-\n" for nm, p in fs)
    path = tmp / f"t{t}.tsv"; path.write_text(nass, encoding="utf-8")
    atoms_, idx, K0, siyagh = qira(nass)
    # الطريقان إلى الإكمالات الدنيا سواء
    for nm, ps in siyagh:
        for _ in range(3):
            K = rng.getrandbits(n); D = rng.getrandbits(n) & ~K if rng.random() < 0.7 else rng.getrandbits(n)
            check(dunya_masarat(K, D, ps) == dunya_kull(K, D, ps, n), f"الطريقان t{t} {nm} K={K} D={D}")
            kull_tatabuq += 1
    # --sadd-baqi
    toks = [rng.choice("-+!") + rng.choice(atoms) for _ in range(rng.randint(0, 3))]
    K, D = tabbiq(idx, K0, 0, toks)
    rc, out, _ = tool("--sadd-baqi", str(path), *toks)
    want = "\n".join(satr_sadd(atoms, K, D, nm, ps) for nm, ps in siyagh)
    check(rc == 0 and out == want, f"--sadd-baqi t{t} {toks}:\n{out}\n≠\n{want}")
    # --shahid
    prs = ["nawat:qatta_flatten", "nawat:", "mudaa:" + rng.choice(REG), "mudaa:deadbeef", "mudaa:", "qawl:malik", "namudhaj"]
    ws = [(rng.choice(atoms), rng.choice(prs)) for _ in range(rng.randint(0, 5))]
    neg = ["!" + rng.choice(atoms) for _ in range(rng.randint(0, 2))]
    Km = 0
    for a, pr in ws:
        if yashhad(pr): Km |= 1 << idx[a]
    Dm = 0
    for t2 in neg: Dm |= 1 << idx[t2[1:]]
    rc, out, _ = tool("--shahid", str(path), *[f"{a}@{pr}" for a, pr in ws], *neg)
    want = "\n".join([f"{a}\t{pr}\t{'يشهد' if yashhad(pr) else 'لا_يشهد'}" for a, pr in ws] +
                     ["maalum\t" + wasf(atoms, Km)] + [satr_sadd(atoms, Km, Dm, nm, ps) for nm, ps in siyagh])
    check(rc == 0 and out == want, f"--shahid t{t}:\n{out}\n≠\n{want}")
    # ٣. ما اقترحه مَن لا يشهد لا يغيّر ما بعد سطور الشواهد
    zaid = [(rng.choice(atoms), rng.choice(["namudhaj", "qawl:malik", "mudaa:deadbeef", "nawat:"])) for _ in range(3)]
    rc2, out2, _ = tool("--shahid", str(path), *[f"{a}@{pr}" for a, pr in ws + zaid], *neg)
    check(rc2 == 0 and out2.split("\n")[len(ws) + len(zaid):] == out.split("\n")[len(ws):], f"الزيادة تغيّر t{t}")
    # --azwaj
    props = []
    for nm, ps in siyagh:
        j = jawab(K, D, ps)
        props.append((nm, ("musaddaq",)))
        props.append((nm, ("mumtani",)))
        props.append((nm, j))
        if j[0] == "muallaq":
            l = j[1][:] + j[1][:1]; rng.shuffle(l)
            props.append((nm, ("muallaq", l)))
        props.append((nm, ("muallaq", [rng.getrandbits(n) or 1 for _ in range(rng.randint(0, 2))])))
    args = [f"={nm}:{kitaba_iqtirah(atoms, p)}" for nm, p in props]
    rc, out, _ = tool("--azwaj", str(path), *toks, *args)
    lines = []; nz = 0
    for (nm, p), a in zip(props, args):
        ps = dict(siyagh)[nm]
        j = jawab(K, D, ps)
        p2 = iqtirah(idx, a.split(":", 1)[1])
        if kanun(p2) != j:
            lines.append(f"{nm}\t{kitaba(atoms, j)}\t{kitaba(atoms, p2)}\tزوج"); nz += 1
        else:
            lines.append(f"{nm}\t{kitaba(atoms, j)}\t-\tموافق")
    want = "\n".join(lines + [f"azwaj\t{nz}\t0"])
    check(rc == 0 and out == want, f"--azwaj t{t}:\n{out}\n≠\n{want}")

# ٢. سلّمُ المرفق
SULLAM = ROOT / "tahaqquq/naqis_sullam.tsv"
nass = SULLAM.read_text(encoding="utf-8")
atoms, idx, K0, siyagh = qira(nass)
for toks in ([], ["-token1", "-clock"], ["-token1", "-bytes1", "!parse1"], ["-clock", "!direct"], ["-frame", "-direct", "!clock"]):
    K, D = tabbiq(idx, K0, 0, toks)
    rc, out, _ = tool("--sadd-baqi", str(SULLAM), *toks)
    want = "\n".join(satr_sadd(atoms, K, D, nm, ps) for nm, ps in siyagh)
    check(rc == 0 and out == want, f"السلّم --sadd-baqi {toks}:\n{out}\n≠\n{want}")
    check(tool("--sadd-baqi", "--sullam", *toks)[1] == out, f"المدمَج والملفّ {toks}")
    # الجزمُ بلا سند، والترتيبُ والتكرار
    args = []; want_z = 0; want_m = 0
    for nm, ps in siyagh:
        j = jawab(K, D, ps)
        args.append(f"={nm}:musaddaq")
        if j[0] != "musaddaq": want_z += 1
        else: want_m += 1
        if j[0] == "muallaq":
            l = list(reversed(j[1])) + j[1][:1]
            args.append(f"={nm}:" + kitaba_iqtirah(atoms, ("muallaq", l))); want_m += 1
    rc, out, _ = tool("--azwaj", str(SULLAM), *toks, *args)
    ls = out.split("\n")
    check(rc == 0 and ls[-1] == f"azwaj\t{want_z}\t0", f"السلّم الأزواج {toks}: {ls[-1]!r}")
    check(sum(1 for l in ls[:-1] if l.endswith("\tزوج") and "\tمصدَّقة\t" in l) == want_z, f"الجزمُ مرفوضٌ في كلّ صيغةٍ لم تُصدَّق {toks}")
    check(sum(1 for l in ls[:-1] if l.endswith("\tموافق")) == want_m, f"الترتيبُ والتكرارُ لا يولّدان زوجًا {toks}")

# ٥. المعيب
for args in (["--sadd-baqi", str(SULLAM), "-nope"], ["--sadd-baqi", str(SULLAM), "token1"], ["--azwaj", str(SULLAM), "=nope:musaddaq"],
             ["--azwaj", str(SULLAM), "=form1"], ["--azwaj", str(SULLAM), "=form1:token1,nope"], ["--shahid", str(SULLAM), "token1@bogus"],
             ["--shahid", str(SULLAM), "nope@namudhaj"], ["--shahid", str(SULLAM), "token1"], ["--shahid", str(SULLAM), "a@b@c"],
             ["--sadd-baqi", str(tmp / "ghaib.tsv")]):
    rc, out, _ = tool(*args)
    check(rc == 2 and out == "", f"المعيب {args}: {rc} {out!r}")

print(f"{'مرّ' if fails == 0 else 'فشل ' + str(fails)} {checks - fails} من {checks}: المقترِح لا يشهد (الطريقان إلى الإكمالات الدنيا على {kull_tatabuq} حالة)")
sys.exit(1 if fails else 0)
