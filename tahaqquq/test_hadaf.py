"""هدفُ التعلّم هو الحساب: المولِّدُ `scripts/hadaf_taallum.py` وشواهدُ `Nizam/HadafTaallum.lean` عبر الأداة `bitat` (lazim، kamil3).

ما يفحصه (بلا مودَع؛ المصدرُ `jadawil/law.json` في المستودع، وقراءتُه هنا مستقلّةٌ عن المولِّد: الجدولُ يُقرأ ثانيةً في هذا الملفّ وتُطبَّق
عليه `toSlgeCarrier` المقروءةُ من `Nabt/Law.lean` نصًّا):
١. أعدادُ المولِّد: الانتقالاتُ ‎97 × 116 = 11,252‎، والثلاثيّاتُ ‎29³ = 24,389‎، والمقبولُ منها جذرًا **20,430** — عددُ Lean
   (`Dal.WiladaJadhr.wilada_awwal`: ‎Mroot.lev 3 0 3 = 20430‎، ويُقرأ الرقمُ من ملفّه نصًّا أيضًا)، لا عدُّ المولِّد؛ و`ikhtilaf_mirat = 0`؛
   وشاهدا `la_yakfi_wahid`: (13، 16، 17) يقبله «يَفْعَلُ» ويردّه الجذر، و(16، 17، 13) يقبله «فَعْلُ» ويردّه الجذر.
   ١ب. وصورتا «يَفْعَلُ» و«فَعْلُ» في صفوف `kamil3.jsonl` كلِّها (24,389) هما صورتا Lean بنصّهما (`def yafal`/`def fal` في Dal/WiladaJadhr.lean
   تُقرآن وتُشغَّلان هنا)، وهدفاهما `wasl_yafal`/`wasl_fal` هما قبولُ الوصل على الجدول المقروء هنا — لا من المولِّد. (زيد بعد أن عاشت P1940 في
   تشغيلٍ أوّل: ٦ على عيّنة 22 ثلاثيًّا لم يقع فيها ما يفرّق الصورتين؛ وبه صارت الفحوصُ 44.)
٢. صفوفُ الانتقال الواحد على توقّعاتٍ من `Dal.WiladaJadhr.wasl_khatwa` باليد: بعد الابتداء حاملٌ مفتوحٌ غيرُ الألف ← 1 والألفُ ← 96 بكلّ حالة؛
   وبعد الفتحة (الحالة 1) حاملٌ ساكن ← 4 للألف و‎67 + a‎ لغيرها؛ والمقبولُ وقفًا من الابتداء 84 (`SLGE.Law.cell_count`)؛ والكلفةُ في {0، 1}،
   والحالةُ التالية دون 97، وبتّا القبول من جدولَي القبول.
٣. البتّات: الأعلى أوّلًا (‎1 ↦ 0000001‎، ‎115 ↦ 1110011‎)، وبتّاتُ الخليّة = بتّاتُ حاملها الخمس ثمّ بتّا حالتها (مرآةُ `bitat_hamil_hala`).
٤. الكلمات: المسارُ يبدأ بالصفر وطولُه الخلايا + 1 وكلُّ خطوةٍ من الجدول، والقبولُ على آخره، والوزنُ مجموعُ الكلفة على المسار؛ والبذرةُ ثابتة
   (تشغيلان متطابقان، و`--check` «مطابق»؛ وبعد العبث بالسجلّ «مخالف»)؛ وبصمةُ `law.json` حارسٌ: ملفٌّ معدَّل يُردّ باسمه.
٥. جبرُ الحكم الثلاثيّ: جدولا `wa` و`aw` وطبقتا البتّات = جداولُ مكتوبةٌ هنا باليد من `Nizam/Phi.lean` (N يغلب في الربط، وP في الفصل).
٦. Lean عبر `bitat lazim`: لكلّ فهرسٍ من السبعة شاهدُ خليّة وشاهدُ حالة، كلٌّ يُحقَّق على الجدول المقروء هنا (الفرقُ في البتّ المسمّى وحده،
   واختلافُ δ)، والسبعةُ كلُّها حاضرة؛ و`bitat kamil3` على الشاهدين وعلى عشرين ثلاثيًّا عشوائيًّا = صفوفُ المولِّد (البتّاتُ والوصلان والجذر):
   الجذرُ من `Mroot.F` في Lean والمولِّدُ من مرآة `δr` — مطابَق.
٧. الحسابُ هدفًا (`jadhr_adad.jsonl`): من الابتداء الأعدادُ الستّة أعدادُ Lean (28، 756، 20430 من `wilada_awwal`؛ و552078، 14918778،
   403149402 من `jadhr_bil_qanun`؛ تُقرأ من Dal/WiladaJadhr.lean نصًّا وتُكتب هنا)، وتكرارُ `wilada` عليها ‎R(k+4) = 25R(k+3) + 54R(k+2) + 18R(k+1)‎؛
   والحالاتُ التي حاملاها من صنفٍ واحد (عددُ مجاوريه من الجدول المقروء هنا) أعدادُها واحدةٌ في كلّ وزن (مرآةُ `Mutakafi`)، والميّتةُ صفرٌ، وبعد الهمزة 27 في الحرف الواحد (مجاورُها الهاء؛ والألفُ لا تعدّ حرفًا).
ما لا يفحصه: المبرهناتُ نفسُها (البناءُ وAudit.lean)؛ ولا شيءَ عن شبكةٍ مدرَّبة.
الطفراتُ وقاتلُها (من سجلّ tafrat_juz.py على الإيداع a106685، بلا مودَع، 2026-12-27 06:52–07:19 UTC؛ قُتلت 14 من 14): P1933–P1941 وP1946 على
المولِّد وP1944–P1945 على Qari/Bitat.lean يقتلها هذا الاختبار (tahaqquq/test_hadaf.py)؛ وP1942–P1943 على Nizam/HadafTaallum.lean يقتلها البناء
(lake build: Nizam/HadafTaallum.lean). وفي تشغيلٍ أوّل على شجرةٍ غيرِ مودَعة (قبل ١ب) عاشت P1940.
التشغيل: python3 -I tahaqquq/test_hadaf.py
"""
import importlib.util
import json
import pathlib
import random
import re
import subprocess
import sys
import tempfile

JADHR = pathlib.Path(__file__).resolve().parent.parent
BITAT = JADHR / ".lake" / "build" / "bin" / "bitat"
LAW = JADHR / "jadawil" / "law.json"

najah = 0
fashal = []


def tahaqqaq(shart, wasf):
    global najah
    if shart:
        najah += 1
    else:
        fashal.append(wasf)


def mawdil():
    spec = importlib.util.spec_from_file_location("hadaf_taallum", JADHR / "scripts" / "hadaf_taallum.py")
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m


def jadwal_mustaqill():
    """قراءةٌ ثانية لـ law.json بترتيب Mashru، لا تمرّ بالمولِّد."""
    d = json.loads(LAW.read_text(encoding="utf-8"))
    s = (JADHR / "Nabt" / "Law.lean").read_text(encoding="utf-8")
    perm = [int(x) for x in re.search(r"def toSlgeCarrier : List Nat :=\s*\[([0-9,\s]+)\]", s).group(1).replace(" ", "").split(",")]
    dhal = {}
    kulfa = {}
    for q in range(97):
        for a in range(116):
            m = 4 * perm[a // 4] + a % 4
            dhal[q, m], kulfa[q, m] = d["transitions"][q][a]
    return dhal, kulfa, [bool(x) for x in d["final_waqf"]], [bool(x) for x in d["final_wasl"]]


def bits7(n):
    return [int(ch) for ch in format(n, "07b")]


def main():
    h = mawdil()
    dhal, kulfa, waqf, wasl = jadwal_mustaqill()
    tmp = tempfile.mkdtemp(prefix="hadaf_")
    man = h.wallid(tmp)
    sufuf = {}
    for name in ("dhal.jsonl", "kamil3.jsonl", "kalimat.jsonl", "jadhr_adad.jsonl"):
        sufuf[name] = [json.loads(l) for l in open(pathlib.Path(tmp) / name, encoding="utf-8")]
    k3 = json.load(open(pathlib.Path(tmp) / "k3.json", encoding="utf-8"))

    # ١. الأعداد
    tahaqqaq(len(sufuf["dhal.jsonl"]) == 97 * 116 == 11252, f"١ dhal {len(sufuf['dhal.jsonl'])}")
    tahaqqaq(len(sufuf["kamil3.jsonl"]) == 29 ** 3 == 24389, f"١ kamil3 {len(sufuf['kamil3.jsonl'])}")
    maqbul = sum(r["jadhr"] for r in sufuf["kamil3.jsonl"])
    wilada = (JADHR / "Dal" / "WiladaJadhr.lean").read_text(encoding="utf-8")
    m_lean = re.search(r"Mroot\.lev 3 0 3 = (\d+)", wilada)
    tahaqqaq(m_lean is not None and int(m_lean.group(1)) == 20430, "١ عددُ Lean للثلاثيّ ليس 20430 في Dal/WiladaJadhr.lean")
    tahaqqaq(maqbul == 20430, f"١ المقبولُ جذرًا {maqbul} ≠ 20430 (wilada_awwal)")
    tahaqqaq(man["milaffat"]["kamil3.jsonl"]["ikhtilaf_mirat"] == 0, "١ ikhtilaf_mirat")
    k = {(r["a"], r["b"], r["c"]): r for r in sufuf["kamil3.jsonl"]}
    r1, r2 = k[13, 16, 17], k[16, 17, 13]
    tahaqqaq(r1["wasl_yafal"] == 1 and r1["jadhr"] == 0 and r1["jadhr_mirat"] == 0, f"١ la_yakfi_wahid (13,16,17): {r1}")
    tahaqqaq(r2["wasl_fal"] == 1 and r2["jadhr"] == 0 and r2["jadhr_mirat"] == 0, f"١ la_yakfi_wahid (16,17,13): {r2}")
    tahaqqaq(all(r["jadhr"] == int(r["wasl_yafal"] and r["wasl_fal"]) for r in sufuf["kamil3.jsonl"]), "١ jadhr ≠ wasl_yafal ∧ wasl_fal")
    tahaqqaq(all(r["jadhr"] == r["jadhr_mirat"] for r in sufuf["kamil3.jsonl"]), "١ jadhr ≠ jadhr_mirat في صفٍّ")
    # ١ب. الهدفان `wasl_yafal` و`wasl_fal` على الصفوف كلِّها، من صورتَي Lean بنصّهما (`def yafal`/`def fal` في Dal/WiladaJadhr.lean) مشغَّلتين
    # على الجدول المقروء هنا — لا من صورتَي المولِّد ولا من حقوله. (كان الفحصُ على عيّنة 22 ثلاثيًّا في ٦ وحده، فعاشت P1940: تغييرُ حركة ياء «يَفْعَلُ»
    # لا يغيّر `wasl_yafal` إلّا في الثلاثيّات التي أوّلُها الألف (784 صفًّا)، ولم يقع منها في العيّنة شيء؛ عدُّ أداةٍ في الجلسة.)
    def sura_lean(ism):
        m_s = re.search(r"def " + ism + r" \(a b c : Nat\) : List Nat := \[([^\]]+)\]", wilada)
        tahaqqaq(m_s is not None, f"١ب صورةُ {ism} غائبةٌ عن Dal/WiladaJadhr.lean")
        hudud = [h_.strip() for h_ in m_s.group(1).split(",")] if m_s else []
        def khalaya(a, b, c):
            return [eval(h_, {"__builtins__": {}}, {"a": a, "b": b, "c": c}) for h_ in hudud]
        return khalaya
    yafal_lean, fal_lean = sura_lean("yafal"), sura_lean("fal")

    def wasl_min_jadwal(cells):
        q = 0
        for m in cells:
            q = dhal[q, m]
        return int(wasl[q])
    khilaf = [(r["a"], r["b"], r["c"]) for r in sufuf["kamil3.jsonl"]
              if r["yafal"] != yafal_lean(r["a"], r["b"], r["c"]) or r["fal"] != fal_lean(r["a"], r["b"], r["c"])
              or r["wasl_yafal"] != wasl_min_jadwal(r["yafal"]) or r["wasl_fal"] != wasl_min_jadwal(r["fal"])]
    tahaqqaq(khilaf == [], f"١ب صورتا Lean وهدفاهما على الجدول المقروء هنا: خلافٌ في {len(khilaf)} صفًّا، أوّلُه {khilaf[:3]}")

    # ٢. الانتقالُ الواحد
    D = {(r["q"], r["m"]): r for r in sufuf["dhal.jsonl"]}
    tahaqqaq(len(D) == 11252 and all((q, m) in D for q in range(97) for m in range(116)), "٢ تغطيةُ الجدول")
    ok_ibtida = all(D[0, 4 * a + 0]["dhal"] == (96 if a == 2 else 1) for a in range(29))
    tahaqqaq(ok_ibtida, "٢ بعد الابتداء: حاملٌ مفتوحٌ ← 1 والألفُ ← 96 (wasl_khatwa)")
    tahaqqaq(all(D[0, 8 + s]["dhal"] == 96 for s in range(4)), "٢ الألفُ بعد الابتداء بكلّ حالة ← 96")
    ok_sukun = all(D[1, 4 * a + 3]["dhal"] == (4 if a == 2 else 67 + a) for a in range(29))
    tahaqqaq(ok_sukun, "٢ بعد الفتحة: الساكنُ ← 4 للألف و67 + a لغيرها (wasl_khatwa)")
    tahaqqaq(all(r["kulfa"] in (0, 1) and r["dhal"] < 97 for r in sufuf["dhal.jsonl"]), "٢ الكلفةُ والحالةُ التالية")
    tahaqqaq(all(r["Fwaqf"] == int(waqf[r["dhal"]]) and r["Fwasl"] == int(wasl[r["dhal"]]) for r in sufuf["dhal.jsonl"]), "٢ بتّا القبول")
    tahaqqaq(all(r["dhal"] == dhal[r["q"], r["m"]] and r["kulfa"] == kulfa[r["q"], r["m"]] for r in sufuf["dhal.jsonl"]),
             "٢ الجدولُ المولَّد ≠ القراءةُ المستقلّة")
    tahaqqaq(all(r["hamil"] == r["m"] // 4 and r["hala"] == r["m"] % 4 for r in sufuf["dhal.jsonl"]), "٢ الحاملُ والحالة")
    tahaqqaq(sum(D[0, m]["Fwaqf"] for m in range(116)) == 84, "٢ المقبولُ وقفًا من الابتداء 84 (SLGE.Law.cell_count)")

    # ٣. البتّات
    tahaqqaq(h.bits(1, 7) == [0, 0, 0, 0, 0, 0, 1] and h.bits(115, 7) == [1, 1, 1, 0, 0, 1, 1], "٣ الأعلى أوّلًا")
    tahaqqaq(all(r["m_bits"] == bits7(r["m"]) and r["q_bits"] == bits7(r["q"]) for r in sufuf["dhal.jsonl"]), "٣ بتّاتُ الصفوف")
    tahaqqaq(all(r["m_bits"] == [int(c) for c in format(r["hamil"], "05b")] + [int(c) for c in format(r["hala"], "02b")]
                 for r in sufuf["dhal.jsonl"]), "٣ بتّاتُ الخليّة = الحامل ثمّ الحالة")
    tahaqqaq(all(r["bits"] == [int(c) for c in format(r["a"], "05b") + format(r["b"], "05b") + format(r["c"], "05b")]
                 for r in sufuf["kamil3.jsonl"]), "٣ بتّاتُ الثلاثيّ")

    # ٤. الكلمات والبذرة والبصمة
    ok = True
    for r in sufuf["kalimat.jsonl"]:
        cells, masar = r["khalaya"], r["masar"]
        if not (masar[0] == 0 and len(masar) == len(cells) + 1):
            ok = False; break
        w = 0
        for i, c in enumerate(cells):
            if masar[i + 1] != dhal[masar[i], c]:
                ok = False; break
            w += kulfa[masar[i], c]
        if not ok or r["wazn"] != w or r["Fwaqf"] != int(waqf[masar[-1]]) or r["Fwasl"] != int(wasl[masar[-1]]):
            ok = False; break
        if r["bits"] != sum((bits7(c) for c in cells), []):
            ok = False; break
    tahaqqaq(ok and len(sufuf["kalimat.jsonl"]) == h.AYYINA, "٤ مسارُ الكلمات ووزنُها وقبولُها")
    tmp2 = tempfile.mkdtemp(prefix="hadaf2_")
    man2 = h.wallid(tmp2)
    tahaqqaq(all(man2["milaffat"][n]["sha256"] == man["milaffat"][n]["sha256"] for n in man["milaffat"]), "٤ البذرةُ ثابتة")
    p = subprocess.run([sys.executable, "-I", str(JADHR / "scripts" / "hadaf_taallum.py"), "--check", tmp], capture_output=True, text=True, cwd=JADHR)
    tahaqqaq(p.returncode == 0 and p.stdout.strip() == "مطابق", f"٤ --check: {p.returncode} {p.stdout!r}")
    mp = pathlib.Path(tmp) / "manifest.json"
    mj = json.loads(mp.read_text(encoding="utf-8"))
    mj["milaffat"]["kalimat.jsonl"]["sha256"] = "0" * 64
    mp.write_text(json.dumps(mj, ensure_ascii=False), encoding="utf-8")
    p = subprocess.run([sys.executable, "-I", str(JADHR / "scripts" / "hadaf_taallum.py"), "--check", tmp], capture_output=True, text=True, cwd=JADHR)
    tahaqqaq(p.returncode == 1 and p.stdout.startswith("مخالف") and "kalimat.jsonl" in p.stdout, f"٤ --check بعد العبث: {p.returncode} {p.stdout!r}")
    fasid = pathlib.Path(tmp) / "law_fasid.json"
    dj = json.loads(LAW.read_text(encoding="utf-8"))
    dj["transitions"][0][0][0] = 1 - dj["transitions"][0][0][0] if dj["transitions"][0][0][0] in (0, 1) else 0
    fasid.write_text(json.dumps(dj), encoding="utf-8")
    asl = h.LAW
    h.LAW = str(fasid)
    try:
        h.iqra_law()
        tahaqqaq(False, "٤ جدولٌ معدَّلٌ قُبل")
    except SystemExit as e:
        tahaqqaq("بصمة" in str(e), f"٤ ردُّ الجدول المعدَّل: {e}")
    finally:
        h.LAW = asl

    # ٥. K3
    P, N, U = "P", "N", "U"
    wa_yad = {}
    aw_yad = {}
    for x in (P, N, U):
        for y in (P, N, U):
            wa_yad[x + y] = N if N in (x, y) else (P if x == y == P else U)
            aw_yad[x + y] = P if P in (x, y) else (N if x == y == N else U)
    tahaqqaq(k3["wa"] == wa_yad and k3["aw"] == aw_yad, "٥ جدولا wa وaw")
    tahaqqaq(k3["tabaqat"] == {"P": [1, 0], "N": [0, 1], "U": [0, 0]}, "٥ طبقتا البتّات")

    # ٦. Lean عبر bitat
    if not BITAT.exists():
        tahaqqaq(False, "٦ الأداةُ bitat غيرُ مبنيّة")
    else:
        p = subprocess.run([str(BITAT), "lazim"], capture_output=True, text=True, cwd=JADHR)
        lines = [l.split("\t") for l in p.stdout.splitlines()]
        kh = {int(l[2]): l for l in lines if len(l) == 10 and l[0] == "lazim" and l[1] == "khaliya"}
        ha = {int(l[2]): l for l in lines if len(l) == 8 and l[0] == "lazim" and l[1] == "hala"}
        tahaqqaq(p.returncode == 0 and sorted(kh) == list(range(7)) and sorted(ha) == list(range(7)), f"٦ lazim: {p.returncode} {len(lines)} سطرًا")
        ok = bool(kh) and bool(ha)
        for i, l in kh.items():
            q, m, m2, d1, d2, f1, f2 = (int(x) for x in l[3:10])
            w = 1 << (6 - i)
            if not (q < 97 and m < 116 and m2 < 116 and m2 == (m ^ w) and dhal[q, m] == d1 and dhal[q, m2] == d2 and d1 != d2
                    and f1 == int(waqf[d1]) and f2 == int(waqf[d2]) and f1 != f2
                    and sum(a != b for a, b in zip(bits7(m), bits7(m2))) == 1):
                ok = False
        for i, l in ha.items():
            q, q2, m, d1, d2 = (int(x) for x in l[3:8])
            w = 1 << (6 - i)
            if not (q < 97 and q2 < 97 and m < 116 and q2 == (q ^ w) and dhal[q, m] == d1 and dhal[q2, m] == d2 and d1 != d2
                    and sum(a != b for a, b in zip(bits7(q), bits7(q2))) == 1):
                ok = False
        tahaqqaq(ok, "٦ شواهدُ Lean على الجدول المقروء هنا")
        rnd = random.Random(20261227)
        thulathiyyat = [(13, 16, 17), (16, 17, 13)] + [(rnd.randrange(29), rnd.randrange(29), rnd.randrange(29)) for _ in range(20)]
        ok = True
        for a, b, c in thulathiyyat:
            p = subprocess.run([str(BITAT), "kamil3", str(a), str(b), str(c)], capture_output=True, text=True, cwd=JADHR)
            l = p.stdout.strip().split("\t")
            r = k[a, b, c]
            if not (p.returncode == 0 and l[:4] == ["kamil3", str(a), str(b), str(c)] and l[4] == "".join(map(str, r["bits"]))
                    and l[5] == str(r["wasl_yafal"]) and l[6] == str(r["wasl_fal"]) and l[7] == str(r["jadhr"])):
                ok = False
                fashal.append(f"٦ kamil3 {a} {b} {c}: Lean {l} ≠ المولِّد {r}")
                break
        tahaqqaq(ok, "٦ kamil3: Lean = المولِّد على 22 ثلاثيًّا")
        p = subprocess.run([str(BITAT), "kamil3", "29", "0", "0"], capture_output=True, text=True, cwd=JADHR)
        tahaqqaq(p.returncode == 2 and p.stdout == "", "٦ kamil3 على حاملٍ خارج 29 يُردّ")

    # ٧. الحسابُ هدفًا
    A = {(r["q"], r["w"]): r["adad"] for r in sufuf["jadhr_adad.jsonl"]}
    tahaqqaq(len(A) == 31 * 6, f"٧ صفوفُ العدّ {len(A)}")
    lean = {}
    for mm in re.finditer(r"Mroot\.lev 3 0 (\d) = (\d+)", wilada):
        lean.setdefault(int(mm.group(1)), int(mm.group(2)))   # أوّلُ ورودٍ لكلّ درجة (وفي wilada_awwal صورةُ التكرار بعده)
    tahaqqaq(lean == {1: 28, 2: 756, 3: 20430, 4: 552078, 5: 14918778, 6: 403149402}, f"٧ أعدادُ Lean في Dal/WiladaJadhr.lean: {lean}")
    tahaqqaq(all(A[0, w] == lean[w] for w in range(1, 7)), f"٧ من الابتداء {[A[0, w] for w in range(1, 7)]}")
    tahaqqaq(all(A[0, k + 4] == 25 * A[0, k + 3] + 54 * A[0, k + 2] + 18 * A[0, k + 1] for k in range(0, 3)), "٧ تكرارُ wilada")
    tahaqqaq(all(A[30, w] == 0 for w in range(1, 7)), "٧ الميّتةُ صفر")
    tahaqqaq(all(A[1, w] < A[0, w] for w in range(1, 7)) and A[1, 1] == 27, "٧ بعد الهمزة (مجاورُها الهاء) 27 في الحرف الواحد")
    def jiran(a):
        return 0 if a == 2 else sum(1 for b in range(29) if b != 2 and b != a and dhal[67 + a, 4 * b] == 96)
    asnaf = {}
    for a in range(29):
        if a != 2:
            asnaf.setdefault(jiran(a), set()).add(tuple(A[a + 1, w] for w in range(1, 7)))
    tahaqqaq(sorted(asnaf) == [0, 1, 2] and all(len(v) == 1 for v in asnaf.values()), f"٧ الأصنافُ الثلاثة بأعدادٍ واحدة: {asnaf}")
    tahaqqaq(all(r["q_bits"] == [int(c) for c in format(r["q"], "05b")] for r in sufuf["jadhr_adad.jsonl"]), "٧ بتّاتُ الحالة")

    for f in fashal:
        print("فشل:", f)
    print(f"هدفُ التعلّم (hadaf): {najah}/{najah + len(fashal)}")
    sys.exit(1 if fashal else 0)


if __name__ == "__main__":
    main()
