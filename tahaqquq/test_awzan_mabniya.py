#!/usr/bin/env python3
"""٥ت٤٦. الأوزانُ المبنيّة وطبقةُ المفهوم (Nizam/AwzanMabniya.lean وNizam/BitaqaNaqis.lean، والأداة naqis --awzan / --bitaqa، والمرآة scripts/awzan_mabniya.py).

١. المرآة: أوزانُ الطبقة W[a][q][q'] = [δ q a = q'] تقابل run القانون على كلّ زوجٍ وعلى 50,000 كلمةٍ عشوائيّة (مخرجُ المرآة «المخالف: 0»).
٢. الأداةُ مقابلَ المرآة على 100 تسلسل خلايا عشوائيٍّ بذرتُه ثابتة: الحالةُ، والوقف، وعددُ المتنبَّأ به، وطولُ الإكمال الأقصر (بحثٌ بالعرض في المرآة،
   مستقلٌّ عن بحث Lean بالطبقات).
٣. توقّعاتٌ كتبها البنّاءُ باليد: من الابتداء المتنبَّأُ به 84 (عددُ المالك `SLGE.Law.cell_count`)، و«كَتَ» (32,72) حالتُها 1 وموقوفٌ عليها والإكمالُ «[]»،
   والخليّة 3 (همزةٌ ساكنةٌ أوّلًا) تُميت؛ والبطاقة: خواصُّ 5 ومطلوبٌ 0,1,2 ← الناقصُ 2، ومعها مانعٌ 2 ← «-»، وخواصُّ 7 ← 0.
   **وتغيّر مخرجُ `--bitaqa` (2027-01-02):** صار بعد المتبقّي حقلُ التعارض (`taarud` أو «-»)، فزيد «⇥-» على التوقّعات الثلاثة ولم يتغيّر حقلُها الأوّل.
   وسببُ الحقل أنّ المتبقّي يعدّ الذرّةَ المطلوبةَ في الخواصّ والموانع معًا معلومةً فلا يراها (`naqis_iff`)، فلبطاقةٍ هي ذرّتُها المطلوبةُ الوحيدة يُخرج
   الإكمالَ الفارغ («0»، `taarud_khafi`)، وكان ذلك غيرَ ظاهر. وصار
   للأداة وسيطا بطاقة أبٍ تُورَّث بـ`warith`؛ والوراثةُ نفسُها صُحّحت في Lean بعد أن وجد المراجعُ المستقلّ على #182 أنّها لا تحفظ ما بتّه الأب.
   والتوقّعاتُ الخمسة الجديدة (التعارض، والتعارضُ لا يُفرغ الإكمالَ دائمًا، ومانعُ الأب يبقى، وما لم يبتّه الأبُ يبتّه الابن، وخاصّةُ الأب تُورَّث) **كُتبت بعد أن رأى البنّاءُ مخرجَ
   الأداة عليها**، فهي حارسُ تراجعٍ على مخرجٍ رآه، لا توقّعٌ مستقلّ؛ وتعليلُ كلٍّ من القانون في تعليقه.
٤. المُدخَلُ المعيب يخرج 2 بلا مخرج، ومنه الخليّة 116 (ليست خليّة: الخلايا دون 116).
طفراتُه P2409–P2417 (tafrat.json؛ كانت P2399–P2407 وأُعيد ترقيمُها بعد دمج #181 لتصادم الأرقام). وقاتلُها بـtafrat_juz.py على a5a6b22
بأرقامها القديمة بلا MUDAA_DIR (9 من 9): البناءُ لـP2409–P2413، وهذا الاختبارُ لـP2414–P2417 (وأُعيدت الأربعُ على 99ac399: 4 من 4).
**وتغيّرت بعده** (2027-01-02) شفرةُ P2412 وP2415 فنُقل نصُّهما، وP2416 صار «دون 117» ليوافق اسمَه وكان «دون 201»، وزيدت P2423–P2425 وP2439؛
فأُعيدت الثلاثَ عشرةَ بـtafrat_juz.py على 9d3c3cf بلا MUDAA_DIR ولا .mudaa (07:17:57Z–07:30:31Z، ومعها طفراتُ #183 والثلاثة؛ قُتلت 32 من 32): البناءُ لـP2409–P2411
(Nizam/AwzanMabniya.lean) ولـP2412 وP2413 وP2423–P2425 (Nizam/BitaqaNaqis.lean)، وهذا الاختبارُ لـP2414–P2417 وP2439.
"""
import pathlib, random, subprocess, sys, importlib.util

ROOT = pathlib.Path(__file__).resolve().parent.parent
NAQIS = ROOT / ".lake/build/bin/naqis"
spec = importlib.util.spec_from_file_location("awzan_mabniya", ROOT / "scripts/awzan_mabniya.py")
am = importlib.util.module_from_spec(spec); spec.loader.exec_module(am)
fails = 0; checks = 0

def check(c, msg):
    global fails, checks
    checks += 1
    if not c:
        fails += 1; print("فشل:", msg)

def tool(*args):
    p = subprocess.run([str(NAQIS), *args], capture_output=True, text=True)
    return p.returncode, p.stdout.strip(), p.stderr.strip()

if not NAQIS.exists():
    print("الأداة غير مبنيّة: naqis"); sys.exit(1)

# ١
p = subprocess.run([sys.executable, "-I", str(ROOT / "scripts/awzan_mabniya.py")], capture_output=True, text=True)
check(p.returncode == 0 and p.stdout.count("المخالف: 0") == 2, "المرآة: " + p.stdout)

# ٢
W = am.awzan(); d = am.masafa(W)
rng = random.Random(20270102)
for _ in range(100):
    cells = [rng.randrange(116) for _ in range(rng.randint(0, 5))]
    if rng.random() < 0.5:  # كلماتٌ حيّة: خلايا متحرّكةٌ بعد متحرّك
        cells = [rng.randrange(29) * 4 + rng.randrange(3) for _ in range(rng.randint(0, 5))]
    q = am.bh.run(am.T, 0, cells)
    h = am.wahid(q)
    n = len(am.tanabbu(W, h)) if q < 97 else 0
    ik = d[q] if d[q] is not None and d[q] <= 8 else None
    rc, out, _ = tool("--awzan", ",".join(map(str, cells)))
    f = out.split("\t")
    check(rc == 0 and len(f) == 4, f"{cells}: {out}")
    if len(f) != 4: continue
    check(int(f[0]) == q, f"الحالة {cells}: {f[0]} ≠ {q}")
    check(f[1] == str(int(am.WAQF[q])), f"الوقف {cells}")
    check(int(f[2]) == n, f"المتنبَّأ {cells}: {f[2]} ≠ {n}")
    if ik is None:
        check(f[3] == "-", f"الإكمال {cells}: {f[3]}")
    else:
        w = [] if f[3] == "[]" else [int(x) for x in f[3].split(",")]
        check(len(w) == ik, f"طولُ الإكمال {cells}: {len(w)} ≠ {ik}")
        check(am.WAQF[am.bh.run(am.T, q, w)] == 1, f"الإكمالُ لا يقف {cells}")

# ٣
check(tool("--awzan")[1] == "0\t0\t84\t0", "الابتداء: " + tool("--awzan")[1])
check(tool("--awzan", "32,72")[1] == "1\t1\t113\t[]", "كَتَ")
check(tool("--awzan", "3")[1] == "96\t0\t0\t-", "الخليّة 3")
check(tool("--bitaqa", "5", "0", "0,1,2")[1] == "2\t-", "البطاقة 5")
check(tool("--bitaqa", "5", "2", "0,1,2")[1] == "-\t-", "البطاقة بمانع")
check(tool("--bitaqa", "7", "0", "0,1,2")[1] == "0\t-", "البطاقة التامّة")
# حارسُ تراجعٍ على مخرجٍ رآه البنّاء (انظر رأسَ الملفّ ٣):
# البطاقةُ ⟨1,0,0,1⟩ على المطلوب 0 وحده (`taarud_khafi`): المتبقّي يُخرج الإكمالَ الفارغ، والتعارضُ معلَن.
check(tool("--bitaqa", "1", "1", "0")[1] == "0\ttaarud", "التعارض")
# والتعارضُ لا يُفرغ الإكمالَ دائمًا: المطلوبُ 0,1 والذرّةُ 0 متعارضة، فيعدّها المتبقّي معلومةً ويبقى الإكمالُ {1} (2) بـ`naqis_iff`؛ وكتبه البنّاءُ بعد أن
# ظهر المخرجُ في مراجعةٍ مستقلّة، فهو حارسُ تراجعٍ أيضًا.
check(tool("--bitaqa", "1", "1", "0,1")[1] == "2\ttaarud", "التعارضُ لا يُفرغ الإكمال")
# الأبُ مانعُه 0 والابنُ خاصّتُه 0: ما بتّه الأبُ يبقى له، فالمطلوبُ 0 ممنوعٌ ولا إكمال.
check(tool("--bitaqa", "1", "0", "0", "0", "1")[1] == "-\t-", "مانعُ الأب يبقى")
# الأبُ لم يبتّ شيئًا: ما بتّه الابنُ يبقى.
check(tool("--bitaqa", "1", "0", "0", "0", "0")[1] == "0\t-", "ما لم يبتّه الأب")
# الأبُ خاصّتُه 0 والابنُ لم يبتّ: تُورَّث.
check(tool("--bitaqa", "0", "0", "0", "1", "0")[1] == "0\t-", "خاصّةُ الأب تُورَّث")

# ٤
for args in (["--awzan", "200"], ["--awzan", "116"], ["--awzan", "x"], ["--awzan", "1", "2"], ["--bitaqa", "5"], ["--bitaqa", "a", "0", "1"],
             ["--bitaqa", "1", "0", "0", "1"], ["--bitaqa", "1", "0", "0", "x", "0"]):
    rc, out, _ = tool(*args)
    check(rc == 2 and out == "", f"المعيب {args}: {rc} {out!r}")

print(f"{'مرّ' if fails == 0 else 'فشل ' + str(fails)} {checks - fails} من {checks}: الأوزان المبنيّة وطبقة المفهوم")
sys.exit(1 if fails else 0)
