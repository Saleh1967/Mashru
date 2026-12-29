"""اختبارُ محاكاة قواعد العمليّة العقليّة (Aql/Muhakat.lean ومرآتُه scripts/muhakat_dayn.py) — البوّابة ٥ت١٧.

١. جدولُ السقوف: يُطبع من Lean نفسِه (`#eval` على وحدة Aql.Muhakat المبنيّة) ويُقارن بتوقّعٍ مكتوبٍ هنا يدويًّا من النصّ (لا من الشفرة)،
   ثمّ بمرآة بايثون. والتوقّعُ: الفرضُ والتخيّلُ ليسا فكرًا (التفكير [79]، [87])؛ والمدحُ والذمّ ليس فكرًا قبل الشرع (ج3 [339])؛
   والوجودُ من الحسّ والأثر والمتواتر قطعيّ وإلّا ظنّيّ (التفكير [38]، [82]، [90])؛ والصفةُ والكنهُ من الأثر ليسا فكرًا (التفكير [83]–[84])،
   ومن المتواتر قطعيّان (التفكير [90])، وإلّا ظنّيّان (التفكير [38])؛ ووجودُ الصفة كالوجود إلّا من الحسّ فظنّيٌّ إلّا بسياسة إسماعيل
   والأثرِ فظنّيّ؛ والملاءمةُ ظنّيّة.
٢أ. المرآةُ بلا مودَع (يجري دائمًا؛ وُضع 2026-12-27 بعد أن عاشت P1703 في وظيفة tafrat (6) للطلب #157 — التشغيل 51948088369،
   الوظيفة 160613517043 — لأنّ قاتلها الوحيد كان ٢ وهو يتخطّى نفسَه حين يغيب مودَع، وتعذّر جلبُ maqayis.txt هناك بـ503؛ القاعدةُ
   المسجَّلة 2026-11-22: قاتلُ الطفرة يُعزل بلا MUDAA_DIR): `jumal` على سطرٍ مصنوعٍ بعلامتي `<sel>` (الجملُ ما بينهما، والفارغُ لا يُعدّ)،
   و`kalima` على معجمٍ مصنوعٍ بثلاث حالاتٍ (مرشَّحٌ واحدٌ بشاهدَيه ظنّيًّا، ومرشَّحون ولا مرشَّح «لا فكر» بلا شاهد)، و`muhakat` عليهما
   (الوجودُ قطعيٌّ حقيقة، والحكمُ خارجَ النطاق، والمعنى ظنّيٌّ للواحد و«لا فكر» لغيره، والدافعُ لا يغيّر المخرج). طفرتاه P1703 وP1704.
٢. آيةُ الدَّين على المودَعات (يُتخطّى بخروج 0 إن غاب مودَع): عددُ الجمل والكلمات بحسابٍ هنا على السطر نفسِه؛ وكلُّ جملةٍ وجودُها قطعيٌّ
   حقيقة وحكمُها خارجَ النطاق؛ ولا معنى قطعيّ؛ والمعنى الظنّيّ بعدد المرشَّح الواحد؛ والدوافعُ الأربعة مخرجٌ واحد (INV-01)؛ وكلُّ سطر
   شاهدٍ عنوانُ مادّةٍ بجذره في معجمه (يُقرأ السطرُ هنا)؛ والملخّصُ يطابق `tahaqquq/muhakat/natija_1.json` (إعادةُ تشغيل: وصفيّ، لا دقّة).
الطفراتُ في tafrat.json باسم P1697–P1704 (muhakat؛ كانت P1650–P1657 في #140): P1697–P1701 يقتلها البناء، وP1702 يقتلها ١،
وP1703 وP1704 يقتلها ٢أ بلا مودَع (وكان قاتلَهما ٢ وحده).
"""
import hashlib
import json
import os
import re
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "scripts"))
import muhakat_dayn as md  # noqa: E402

JIHAT = ["wujud", "wujudSifa", "sifa", "kunh", "mulaama", "madhDhamm"]
QANAWAT = ["hiss", "athar", "mutawatir", "ahad", "nass", "fard", "takhayyul"]


def tawaqqu(ismail, j, q):
    """التوقّعُ اليدويّ من النصّ (انظر رأس الملفّ)، مستقلٌّ عن saqf في Lean وفي المرآة."""
    if q in ("fard", "takhayyul"):
        return "laFikr"
    if j == "madhDhamm":
        return "laFikr"
    if j == "mulaama":
        return "zanni"
    if j == "wujud":
        return {"hiss": "qati", "athar": "qati", "mutawatir": "qati"}.get(q, "zanni")
    if j == "wujudSifa":
        if q == "mutawatir":
            return "qati"
        if q == "hiss":
            return "qati" if ismail else "zanni"
        return "zanni"
    # sifa, kunh
    if q == "athar":
        return "laFikr"
    if q == "mutawatir":
        return "qati"
    return "zanni"


fails = []


def check(cond, msg):
    if not cond:
        fails.append(msg)


def jadwal_lean():
    lines = ["import Aql.Muhakat", "open Aql.Muhakat"]
    for p in ("true", "false"):
        for j in JIHAT:
            for q in QANAWAT:
                lines.append(f'#eval (s!"{p}|{j}|{q}|" ++ (reprStr (saqf {p} .{j} .{q})))')
    with tempfile.TemporaryDirectory() as d:   # خارج الشجرة: تجري معه اختباراتٌ تجرد وحداتها (البندُ ٥ متوازٍ)
        path = os.path.join(d, "MuhakatJadwal.lean")
        with open(path, "w", encoding="utf-8") as f:
            f.write("\n".join(lines) + "\n")
        p = subprocess.run(["lake", "env", "lean", path], cwd=ROOT, capture_output=True, text=True, timeout=1200)
    if p.returncode != 0:
        fails.append("١: تعذّر تقييم الجدول في Lean:\n" + (p.stdout + p.stderr)[-600:])
        return {}
    out = {}
    for ln in p.stdout.splitlines():
        m = re.fullmatch(r'"(true|false)\|(\w+)\|(\w+)\|Aql\.Muhakat\.Rutba\.(\w+)"', ln.strip())
        if m:
            out[(m.group(1) == "true", m.group(2), m.group(3))] = m.group(4)
    return out


def bab1():
    L = jadwal_lean()
    if not L:
        return
    check(len(L) == 2 * len(JIHAT) * len(QANAWAT), f"١: عددُ خانات Lean {len(L)}")
    for (p, j, q), r in sorted(L.items()):
        check(r == tawaqqu(p, j, q), f"١: Lean saqf {p} {j} {q} = {r}، والمتوقَّع {tawaqqu(p, j, q)}")
        check(md.saqf(p, j, q) == r, f"١: المرآة saqf {p} {j} {q} = {md.saqf(p, j, q)}، وLean {r}")
    for j in JIHAT:
        for q in QANAWAT:
            h = md.hukm(False, j, q, [])
            check(h == ("kharijNitaq" if j == "madhDhamm" else tawaqqu(False, j, q)), f"١: المرآة hukm {j} {q} = {h}")
    check(md.hukm(False, "wujud", "hiss", ["zanni"]) == "zanni", "١: الالتقاءُ في المرآة لا ينزل إلى أضعف المقدّمات")
    check(md.hukm(False, "wujud", "hiss", ["laFikr", "qati"]) == "laFikr", "١: الالتقاءُ في المرآة لا ينزل إلى أضعف المقدّمات")


class MujamMasnu:
    """معجمٌ مصنوعٌ لفحص kalima وmuhakat بلا مودَع: `mursh` يعيد ما في جدوله (موضعُ `Jadhr.mursh` في المرآة)."""

    def __init__(self, jadwal):
        self.jadwal = jadwal

    def mursh(self, w):
        return list(self.jadwal.get(w, []))


def bab2a():
    """٢أ بلا مودَع: سطرٌ مصنوعٌ ومعجمٌ مصنوع، والتوقّعُ بالحساب هنا لا من المرآة."""
    s = "أَلِفٌ بَاءٌ <sel> جِيمٌ <sel> دَالٌ هَاءٌ وَاوٌ"
    check(md.jumal(s) == [["أَلِفٌ", "بَاءٌ"], ["جِيمٌ"], ["دَالٌ", "هَاءٌ", "وَاوٌ"]],
          f"٢أ jumal على سطرٍ مصنوع: {md.jumal(s)}")
    check(md.jumal("<sel> كَلِمَةٌ <sel>") == [["كَلِمَةٌ"]], "٢أ jumal: الفارغُ بين العلامات عُدّ جملة")
    check(md.jumal("كَلِمَةٌ") == [["كَلِمَةٌ"]], "٢أ jumal: سطرٌ بلا علامةٍ جملةٌ واحدة")
    J = MujamMasnu({"بَاءٌ": ["بوء"], "جِيمٌ": ["جوم", "جيم"], "دَالٌ": []})
    satrL, satrQ = {"بوء": 11, "جوم": 12, "جيم": 13}, {"بوء": 21}
    k1 = md.kalima(J, satrL, satrQ, "بَاءٌ")
    check(k1 == {"hala": "murashshah_wahid", "jadhr": "بوء", "shuhud": [("lisan", 11), ("maqayis", 21)], "ms": ["zanni", "zanni"]},
          f"٢أ kalima بمرشَّحٍ واحد: {k1}")
    k2 = md.kalima(J, satrL, satrQ, "جِيمٌ")
    check(k2 == {"hala": "murashshahun", "jadhr": None, "shuhud": [], "ms": ["laFikr"], "murashshahun": ["جوم", "جيم"]},
          f"٢أ kalima بمرشَّحَين: {k2}")
    k3 = md.kalima(J, satrL, satrQ, "دَالٌ")
    check(k3 == {"hala": "la_murashshah", "jadhr": None, "shuhud": [], "ms": ["laFikr"], "murashshahun": []},
          f"٢أ kalima بلا مرشَّح: {k3}")
    js = md.jumal("بَاءٌ <sel> جِيمٌ دَالٌ")
    rows = md.muhakat(md.DAWAFI[0], js, J, satrL, satrQ)
    check([r["jumla"] for r in rows] == [1, 2], f"٢أ muhakat: أرقامُ الجمل {[r['jumla'] for r in rows]}")
    for r in rows:
        check(r["wujud"] == "qati" and r["haqiqa"] is True, f"٢أ muhakat: وجودُ الجملة {r['jumla']} ليس قطعيًّا حقيقة")
        check(r["hukm_shari"] == "kharijNitaq", f"٢أ muhakat: حكمُ الجملة {r['jumla']} ليس خارجَ النطاق")
    mana = [k["mana"] for r in rows for k in r["kalimat"]]
    check(mana == ["zanni", "laFikr", "laFikr"], f"٢أ muhakat: المعاني {mana}، والمتوقَّع ظنّيٌّ للمرشَّح الواحد و«لا فكر» لغيره")
    check(all(md.muhakat(d, js, J, satrL, satrQ) == rows for d in md.DAWAFI), "٢أ muhakat: الدافعُ غيّر المخرج (INV-01)")


def bab2(dir_):
    for m in ("quran-simple-enhanced.txt", "lisan.txt", "maqayis.txt"):
        if not os.path.isfile(os.path.join(dir_, m)):
            print(f"٢ تُخطّي: {m} غائب في {dir_}")
            return
    with open(os.path.join(dir_, "quran-simple-enhanced.txt"), encoding="utf-8") as f:
        satr = f.read().split("\n")[288]
    jumal_huna = satr.count("<sel>") + 1
    kalimat_huna = len([w for w in satr.split() if w != "<sel>"])
    m, natayij = md.mulakhkhas(dir_)
    check(m["jumal"] == jumal_huna, f"٢: الجمل {m['jumal']}، وبالعدّ هنا {jumal_huna}")
    check(m["kalimat"] == kalimat_huna, f"٢: الكلمات {m['kalimat']}، وبالعدّ هنا {kalimat_huna}")
    check(m["wujud_qati_haqiqa"] == jumal_huna, "٢: جملةٌ ليس وجودُها قطعيًّا حقيقة")
    check(m["hukm_shari_kharij"] == jumal_huna, "٢: جملةٌ حُكم فيها بالمدح والذمّ قبل الشرع")
    check(m["mana"]["qati"] == 0, "٢: معنًى لفظيٌّ بلغ القطع من نقلٍ آحاد")
    check(m["mana"]["zanni"] == m["halat_jadhr"]["murashshah_wahid"], "٢: المعنى الظنّيّ لا يساوي عددَ المرشَّح الواحد")
    check(m["mana"]["laFikr"] == m["halat_jadhr"]["murashshahun"] + m["halat_jadhr"]["la_murashshah"],
          "٢: ما لا مرشَّحَ واحدًا له لم يُترك «لا حكم»")
    basamat = {d: hashlib.sha256(json.dumps(v, ensure_ascii=False, sort_keys=True).encode()).hexdigest()
               for d, v in natayij.items()}
    check(len(natayij) == 4 and len(set(basamat.values())) == 1, "٢: INV-01: الدوافعُ الأربعة لم تُخرج مخرجًا واحدًا")
    with open(os.path.join(dir_, "lisan.txt"), encoding="utf-8") as f:
        lisan = f.read().split("\n")
    with open(os.path.join(dir_, "maqayis.txt"), encoding="utf-8") as f:
        maqayis = f.read().split("\n")
    for row in next(iter(natayij.values())):
        for k in row["kalimat"]:
            for mujam, n in k["shuhud"]:
                ln = (lisan if mujam == "lisan" else maqayis)[n - 1]
                pat = r"^### \$ ([^:\s]+):" if mujam == "lisan" else r"^### \| \(([^)\s]+)\)\s*$"
                mm = re.match(pat, ln)
                check(bool(mm) and md.jl.norm(mm.group(1)) == k["jadhr"],
                      f"٢: سطرُ الشاهد {mujam}:{n} ليس عنوانَ {k['jadhr']}")
    natija = os.path.join(ROOT, "tahaqquq", "muhakat", "natija_1.json")
    with open(natija, encoding="utf-8") as f:
        mahfuz = json.load(f)
    check(mahfuz == m, "٢: الملخّصُ لا يطابق natija_1.json")


def main():
    bab1()
    bab2a()
    bab2(os.environ.get("MUDAA_DIR", os.path.expanduser("~/mudaa_dir")))
    if fails:
        print("\n".join(fails))
        print(f"محاكاة العقل: فشل {len(fails)}")
        sys.exit(1)
    print("محاكاة العقل: نجح (جدول السقوف 84 خانة، والمرآةُ بلا مودَع، وآية الدَّين)")


if __name__ == "__main__":
    main()
