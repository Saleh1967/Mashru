"""ترتيبُ مبرهنات المشروع واحدةً واحدة (Nizam/TartibMubarhanat.lean، jadawil/mubarhanat.tsv)؛ وشواهدُها في test_shawahid_mubarhanat.py.

١. الجدولان = بيئةُ Lean المبنيّة (`scripts/tartib_mubarhanat.py --check`).
٢. الرتبُ تُحسب هنا من المقدّمات وحدها، والترتيبُ بها، ولا مقدّمةَ بعد مبرهنتها؛ ومبرهنتان مقدّماتُهما باليد من نصّهما.
٣. `jami --mubarhana` على مبرهنةٍ باليد، وعلى اسمٍ غائب، وعلى مبرهنةٍ لا تجتمع فروضُها («la_shahid» لا «shahid»).
الطفرات (شُغّلتا معزولتين على نسخةٍ بلا مودَع 2026-12-28): البناءُ يقتل P2007 (Nizam/TartibMubarhanat.lean)، وهذا الاختبارُ P2008 (١)، وP2136 على Qari/Jami.lean (٣؛ 2026-12-29). و٢ كاشفٌ بلا طفرةٍ تخصّه.
"""
import os, subprocess, sys
R = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(R, ".lake/build/bin/jami")
BILA_SHAHID = 1012   # 989 عند main 628f54c، و23 من مبرهنات التغيير المعرفيّ (2026-12-29) لم يجد لها البحثُ الآليّ شاهدًا مغلقًا؛ رفعٌ مؤقّتٌ إلى أن تُودَع شواهدُها، ولا يحويها الفرعُ nizam/shawahid-2 بعد
AYYINA = ["Nizam.TartibMubarhanat.jadwal_maqbul", "Nizam.TartibMubarhanat.kull_mubarhana_murakhkhasa", "Dal.fakk_n"]
nfail = nchk = 0


def chk(c, m):
    global nfail, nchk
    nchk += 1
    if not c:
        nfail += 1
        print("فشل:", m)


def py(*a):
    return subprocess.run([sys.executable, "-I", *a], capture_output=True, text=True, cwd=R)


def tsv(p):
    return [l.split("\t") for l in open(os.path.join(R, p), encoding="utf-8").read().split("\n") if l]


r = py("scripts/tartib_mubarhanat.py", "--check")
chk(r.returncode == 0, "١ " + (r.stdout + r.stderr)[-300:])

J = tsv("jadawil/mubarhanat.tsv")[1:]
M = [[int(x) for x in f[5].split(",")] if f[5] != "-" else [] for f in J]
rut = []
for i, m in enumerate(M):
    chk(all(x < i for x in m), f"٢ مقدّمةٌ بعد {J[i][2]}") if any(x >= i for x in m) else None
    rut.append(max((rut[x] + 1 for x in m if x < i), default=0))
chk([int(f[1]) for f in J] == rut, "٢ الرتب")
chk([int(f[0]) for f in J] == list(range(len(J))) and [(k, f[3], f[2]) for k, f in zip(rut, J)] == sorted((k, f[3], f[2]) for k, f in zip(rut, J)), "٢ الترتيب")
ism = {f[2]: i for i, f in enumerate(J)}
chk(len(ism) == len(J), "٢ اسمٌ مكرَّر")
T = "Nizam.TartibMubarhanat."
# من نصّ الملفّ: `kull_murakhkhas jadwal jadwal_maqbul`، وبرهانُ kull_murakhkhas يستدعي qabl_natija
chk({J[x][2] for x in M[ism[T + "kull_mubarhana_murakhkhasa"]]} == {T + "kull_murakhkhas", T + "jadwal_maqbul"}, "٢ مقدّمتا kull_mubarhana_murakhkhasa")
chk({J[x][2] for x in M[ism[T + "kull_murakhkhas"]]} == {T + "qabl_natija"}, "٢ مقدّمةُ kull_murakhkhas")

o = subprocess.run([BIN, "--mubarhana", T + "kull_mubarhana_murakhkhasa"], capture_output=True, text=True, cwd=R)
L = [l.split("\t") for l in o.stdout.splitlines()]
chk(o.returncode == 0 and [x[0] for x in L] == ["mubarhana", "muqaddima", "muqaddima", "shahid"] and {x[3] for x in L[1:3]} == {T + "kull_murakhkhas", T + "jadwal_maqbul"}, f"٣ {L}")
o = subprocess.run([BIN, "--mubarhana", "La.Ahad"], capture_output=True, text=True, cwd=R)
chk(o.stdout.startswith("la_hukm\t"), "٣ الاسمُ الغائب")
o = subprocess.run([BIN, "--mubarhana", "SLGE.Awwalan.la_wad_bila_madlul"], capture_output=True, text=True, cwd=R)
L = [l.split("\t") for l in o.stdout.splitlines()]
chk([x[:2] for x in L if "shahid" in x[0]] == [["la_shahid", "فارغة"]], f"٣ ما لا تجتمع فروضُه: {L}")
if nfail:
    print(f"ترتيبُ المبرهنات: فشل {nfail} من {nchk}")
    sys.exit(1)
print(f"ترتيبُ المبرهنات: {nchk}/{nchk} — {len(J)} مبرهنة في {max(rut) + 1} طبقة")
