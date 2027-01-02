#!/usr/bin/env python3
"""٥ت٤٧. المقترِحُ المنضبط (Nizam/Muqtarih.lean، والأداة naqis --tawlid).

١. الأداةُ مقابلَ مرآةٍ (اختيارُ أعلى درجةٍ بالأسبق عند التعادل، والقناعُ خلايا لا تُميت، على جدول القانون في scripts/awzan_mabniya.py)
   على 60 بذرة × ثلاثة أطوال: الخلايا نفسُها، والحالةُ نفسُها؛ وبالقناع لا تبلغ الحالةُ 96 أبدًا (`tawlid_hayy`)، والخلايا دون 116.
   **والمرآةُ ليست مستقلّةً في الدرجات:** `darajat` هنا منسوخةٌ من `darajat` في Qari/Naqis.lean بثوابتها (وجده المراجعُ المستقلّ على #183)؛ فالمقابلةُ تفحص
   الاختيارَ والقناعَ والقانونَ على درجاتٍ واحدةٍ في الطرفين، لا الدرجاتِ نفسَها. ولا يضرّ ذلك ما يُقال هنا: الدرجاتُ مقامُ نموذجٍ لا يُعرف ما تعلّمه، ومبرهنتا
   `ikhtar_la_yumit` و`tawlid_hayy` لكلّ درجات.
٢. بلا قناع: الأداةُ = المرآة، ويُعدّ ما مات (الرقمُ قبلَ القناع؛ وبعده صفرٌ بالمبرهنة).
٣. توقّعٌ باليد: الخليّةُ 3 من الابتداء تُميت (`bila_qina_yumit`).
٤. المُدخَلُ المعيب يخرج 2 بلا مخرج.
طفراتُه P2418–P2422 وP2426 (tafrat.json). وقاتلُها بـtafrat_juz.py على 9e9b052 وMUDAA_DIR فارغ (5 من 5): البناءُ لـP2418–P2420
(Nizam/Muqtarih.lean)، وهذا الاختبارُ لـP2421–P2422. وأُعيدت الستُّ على 9d3c3cf بلا MUDAA_DIR ولا .mudaa (قُتلت 6 من 6): القتلةُ أنفسُهم، والبناءُ لـP2426.
"""
import pathlib, subprocess, sys, importlib.util

ROOT = pathlib.Path(__file__).resolve().parent.parent
NAQIS = ROOT / ".lake/build/bin/naqis"
spec = importlib.util.spec_from_file_location("awzan_mabniya", ROOT / "scripts/awzan_mabniya.py")
am = importlib.util.module_from_spec(spec); spec.loader.exec_module(am)
T = am.T
fails = 0; checks = 0

def check(c, msg):
    global fails, checks
    checks += 1
    if not c:
        fails += 1; print("فشل:", msg)

M32 = 4294967296
def darajat(b, q, a):
    h = (a * 2654435761 + q * 40503 + b * 7919 + 1) % M32
    h = ((h ^ (h >> 13)) * 1274126177) % M32
    return h ^ (h >> 16)

def tawlid(b, k, qina):
    q, w = 0, []
    for _ in range(k):
        cand = [a for a in range(116) if (T[q][a] != 96 or not qina)]
        if not cand: break
        best = cand[0]
        for a in cand[1:]:
            if darajat(b, q, a) > darajat(b, q, best): best = a
        w.append(best); q = int(T[q][best])
    return w, q

def naqis(*args):
    r = subprocess.run([str(NAQIS), "--tawlid", *map(str, args)], capture_output=True, text=True)
    return r.returncode, r.stdout, r.stderr

if not NAQIS.exists():
    print("الأداة غير مبنيّة"); sys.exit(2)

mat = 0; tot = 0
for b in range(60):
    for k in (1, 5, 12):
        for qina in (True, False):
            rc, out, _ = naqis(k, b, *([] if qina else ["--bila-qina"]))
            w, q = tawlid(b, k, qina)
            cells, st, hayy, waqf = out.strip().split("\t")
            got = [int(x) for x in cells.split(",") if x]
            check(rc == 0 and got == w and int(st) == q, f"b={b} k={k} qina={qina}: {out.strip()} ≠ {w} {q}")
            check(hayy == ("1" if q != 96 else "0") and waqf == ("1" if am.WAQF[q] else "0"), f"حقلا الحياة والوقف b={b} k={k}")
            if qina:
                check(q != 96 and all(a < 116 for a in got), f"بالقناع ماتت b={b} k={k}")
            else:
                tot += 1; mat += (q == 96)

check(int(T[0][3]) == 96, "الخليّة 3 من الابتداء تُميت")
for bad in (["x", "1"], ["1"], ["1", "2", "--qina"], ["1", "y"]):
    rc, out, err = naqis(*bad)
    check(rc == 2 and out == "" and err, f"المعيب {bad}")

print(f"بلا قناع ماتت {mat} من {tot}، وبالقناع 0 من {tot}")
print(f"مرّ {checks - fails} من {checks}: المقترِح المنضبط" if fails == 0 else f"فشل {fails} من {checks}")
sys.exit(1 if fails else 0)
