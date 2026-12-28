"""ضابطُ «من الأصل إلى الصورة» المجمَّد: الإعلالُ والإدغامُ والإبدالُ في الكلمة (hawkama/منهج_الضوابط.md §٤؛ Jisr/IlalIdgham.lean).

١. التجميد: بصماتُ المواصفة والحالات وفاحصها وإفصاح المؤلّف، وبصمتا المصدرين.
٢. المولَّدان بايتًا (Jisr/IlalDawabit.lean، Jisr/IlalShawahid.lean)؛ وقراءةُ المولِّد لثلاثة ألفاظٍ باليد.
٣. السجلّات: متتالية، والأوّلُ ببصمته الثابتة هنا (NATIJA_1)، وكلُّ سجلٍّ يحمل بصمةَ ما قبله، وآخرُها لبصمات الشفرة الحاليّة، وأعدادُه أعدادُ مبرهنات
   Jisr/IlalQiyas.lean.
٤. أعدادُ مبرهنة `majal` من cases.json هنا.
٥. بالمودَعين (إن حضرا): فاحصُ المؤلّف يخرج 0. كاشفٌ بلا طفرة.
الطفرات (شُغّلت معزولةً على نسخةٍ بلا مودَع 2026-12-28): هذا الاختبارُ يقتل P1994–P1997، والبناءُ P1998 (Jisr/IlalQiyas.lean) وP1999 وP2009 (Jisr/IlalShawahid.lean).
التشغيل: python3 -I tahaqquq/test_ilal.py
"""
import hashlib, importlib.util, json, os, pathlib, re, subprocess, sys

JADHR = pathlib.Path(__file__).resolve().parent.parent
D = JADHR / "tahaqquq/dawabit/ilal"
SHIFRA = ["Jisr/IlalIdgham.lean", "Jisr/IlalDabit.lean", "scripts/bina_dawabit_ilal.py"]
NATIJA_1 = "ffcb2f73f23f0f4e6fa322e5944f79eec25a7cd298f4425e7fe479830b4062a1"
MASADIR = [("alfiyya.txt", "13b351a0a02d9060fdedbb5db568544718eb4e89bef323f5572b8a26c0921ca0"),
           ("sibawayhi.txt", "a160f940bb194e6fe7e6655d2c7f28e41f1fc648c4c5e340cc4e42306d5cb625")]
AHKAM = ["صواب", "نقص", "زيادة", "تجاوز", "خطأ"]
FIAT = ["نص", "عموم", "استثناء", "سالم", "وجهان", "شاذ"]
fashal, najah = [], 0


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def chk(c, m):
    global najah
    if c:
        najah += 1
    else:
        fashal.append(m)


T = json.loads((D / "tajmid.json").read_text(encoding="utf-8"))
for f, k in (("wasf.md", "wasf_sha256"), ("cases.json", "cases_sha256"), ("fahs_cases.py", "fahs_cases_sha256"), ("taalif.md", "taalif_sha256")):
    chk(sha(D / f) == T[k], f"١ بصمةُ {f} غيرُ المجمَّدة")
chk([(m["milaf"], m["sha256"]) for m in T["masadir"]] == MASADIR, "١ بصمتا المصدرين")

r = subprocess.run([sys.executable, "-I", str(JADHR / "scripts/bina_dawabit_ilal.py"), "--check"], capture_output=True, text=True)
chk(r.returncode == 0, "٢ المولَّد: " + (r.stdout + r.stderr).strip()[-300:])
sp = importlib.util.spec_from_file_location("b", JADHR / "scripts/bina_dawabit_ilal.py")
B = importlib.util.module_from_spec(sp)
sp.loader.exec_module(B)
for w, k in (("مُدَّكِرُ", [(27, 1), (17, 3), (17, 0), (8, 2), (15, 1)]), ("آمَنَ", [(0, 0), (2, 3), (27, 0), (14, 0)]), ("قَالُوا", [(7, 0), (2, 3), (13, 1), (28, 3)])):
    chk(B.khalaya(w) == k, f"٢ خلايا «{w}»: {B.khalaya(w)}")

L = sorted(D.glob("natija_*.json"), key=lambda p: int(re.search(r"\d+", p.stem)[0]))
chk([p.name for p in L] == [f"natija_{i}.json" for i in range(1, len(L) + 1)] and len(L) > 1, "٣ أرقامُ السجلّات")
chk(sha(L[0]) == NATIJA_1, "٣ natija_1.json غيرُ ما أُودع أوّلًا")
N = [json.loads(p.read_text(encoding="utf-8")) for p in L]
for i, n in enumerate(N):
    chk(n["tashghil"] == i + 1 and n["cases_sha256"] == T["cases_sha256"], f"٣ {L[i].name}: الرقمُ أو الحالات")
    if i:
        chk(n.get("qablaha") == sha(L[i - 1]), f"٣ {L[i].name} لا يحمل بصمةَ ما قبله")
n, q = N[-1], (JADHR / "Jisr/IlalQiyas.lean").read_text(encoding="utf-8")
chk({m: x["sha256"] for m, x in n["shifra"].items()} == {m: sha(JADHR / m) for m in SHIFRA}, "٣ آخرُ سجلٍّ لغير الشفرة الحاليّة")
adad = lambda s: [int(x) for x in re.findall(r"\d+", s)]
m = re.search(r"theorem natija : ihsa natayij = \[([^\]]*)\]", q)
chk(m and adad(m[1]) == [n["ihsa"][h] for h in AHKAM], "٣ ihsa غيرُ مبرهنة natija")
m = re.search(r"theorem natija_fia .*?=\s*\[(\[.*?\])\] := by", q, re.S)
chk(m and [adad(x) for x in re.findall(r"\[([\d, ]+)\]", m[1])] == [[n["bil_fia"][f][h] for h in AHKAM] for f in FIAT], "٣ bil_fia غيرُ مبرهنة natija_fia")
m = re.search(r"theorem akhta_\d+ : akhta = \[(.*?)\] := by", q, re.S)
chk(m and [list(x) for x in re.findall(r'\("(A\d+)", \.(\w+)\)', m[1])] == n["akhta"], "٣ akhta غيرُ مبرهنتها")
C = json.loads((D / "cases.json").read_text(encoding="utf-8"))
chk(sum(n["ihsa"].values()) == n["huqul_masula"] == len(C), "٣ مجموعُ الحقول")
m = re.search(r"theorem majal : halat.length = (\d+) .*?= \[([\d, ]+)\]", q, re.S)
chk(m and [int(m[1])] + adad(m[2]) == [len(C)] + [sum(1 for c in C if c["fia"] == f) for f in FIAT], "٤ majal غيرُ cases.json")

d = os.environ.get("MUDAA_DIR")
z = "؛ المودَعان غائبان"
if d and all((pathlib.Path(d) / f).exists() and sha(pathlib.Path(d) / f) == b for f, b in MASADIR):
    r = subprocess.run([sys.executable, "-I", str(D / "fahs_cases.py"), d], capture_output=True, text=True, cwd=str(D))
    chk(r.returncode == 0, "٥ فاحصُ المؤلّف: " + (r.stdout + r.stderr)[-300:])
    z = "؛ وفاحصُ المؤلّف على المودَعين 0"
if fashal:
    print("\n".join(fashal))
    print(f"ضابط الإعلال: فشل {len(fashal)}")
    sys.exit(1)
print(f"ضابط الإعلال: {najah}/{najah} — الأولى {N[0]['ihsa']['صواب']} والأخيرة {n['ihsa']['صواب']} من {len(C)}{z}")
