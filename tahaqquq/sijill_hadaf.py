"""سجلُّ الهدف: يطبع الهدفَ وبوّاباتِه والتاليةَ منها، ويحسب حالَ كلّ بوّابةٍ من المصدر لا من قولٍ مكتوب.

السجلُّ `hawkama/sijill_hadaf.json`: هدفٌ بقول المالك، وبوّاباتٌ مرتَّبة، لكلٍّ منها قضيّتُها ومبرهناتُها المغلِقة (`thawabit`) وما يُستشهد به عائقًا (`aaiq`).
البوّابةُ «مغلقة» إذا وفقط إذا كانت مبرهناتُها غيرَ فارغةٍ وكلُّ واحدةٍ منها (أ) مصرَّحٌ بها `theorem` أو `lemma` في ملفّها باسمها الكامل
بعد نظرِ `namespace` (والتعليقاتُ ملغاة)، و(ب) لها سطرُ `#print axioms` بالاسم نفسِه في Audit.lean. وبلا مبرهناتٍ فهي «غير مبنيّة».
**ما يفحصه هذا وما لا يفحصه:** وجودُ المبرهنة في المصدر وسطرُ تدقيقها؛ لا بناؤها ولا مسلّماتُها (يحكم بهما `lake build` وAudit.lean).
والتاليةُ أوّلُ بوّابةٍ غيرِ مغلقةٍ بترتيب السجلّ.
الخروج: 0 سليم؛ 1 إن استشهد السجلُّ بمبرهنةٍ غائبةٍ أو بلا سطر تدقيق (سجلٌّ يكذب)؛ 2 لسجلٍّ معيب البنية.
التشغيل: python3 -I tahaqquq/sijill_hadaf.py [--tafsil] [جذر المستودع]  (بلا --tafsil: بوّابةٌ في سطر، وقضيّةُ التالية وحدها)
"""
import json
import os
import re
import sys

RE_NS = re.compile(r"^\s*namespace\s+(\S+)\s*$")
RE_SEC = re.compile(r"^\s*(?:noncomputable\s+)?section(?:\s+\S+)?\s*$")
RE_END = re.compile(r"^\s*end(?:\s+\S+)?\s*$")
RE_DECL = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:(?:protected|private|noncomputable|unsafe)\s+)*(?:theorem|lemma)\s+([^\s:({\[]+)")
RE_AUDIT = re.compile(r"^#print axioms\s+(\S+)\s*$")
MFATIH = ("hadaf", "aqwal_malik", "wasm", "bawwabat")
MFATIH_BAWWABA = ("id", "ism", "qadiyya", "thawabit", "aaiq", "sadd", "masdar")


class SijillMaib(Exception):
    pass


def bila_tawdih(nass):
    """يحذف تعليقات Lean (`--` إلى آخر السطر، و`/- … -/` متداخلةً) ويُبقي أسطرَ النصّ في مواضعها."""
    out, i, omq = [], 0, 0
    while i < len(nass):
        zawj = nass[i:i + 2]
        if zawj == "/-":
            omq += 1
            i += 2
            continue
        if omq and zawj == "-/":
            omq -= 1
            i += 2
            continue
        if omq == 0 and zawj == "--":
            j = nass.find("\n", i)
            i = len(nass) if j < 0 else j
            continue
        if omq == 0 or nass[i] == "\n":
            out.append(nass[i])
        i += 1
    return "".join(out)


def tasrihat(nass):
    """مجموعةُ الأسماء الكاملة للمبرهنات المصرَّح بها في نصّ ملفّ Lean."""
    asma, mudun = set(), []
    for satr in bila_tawdih(nass).split("\n"):
        m = RE_NS.match(satr)
        if m:
            mudun.append(("ns", m.group(1)))
            continue
        if RE_SEC.match(satr):
            mudun.append(("sec", ""))
            continue
        if RE_END.match(satr):
            if mudun:
                mudun.pop()
            continue
        m = RE_DECL.match(satr)
        if m:
            ism = m.group(1)
            if ism.startswith("_root_."):
                asma.add(ism[len("_root_."):])
            else:
                bada = ".".join(n for k, n in mudun if k == "ns")
                asma.add(bada + "." + ism if bada else ism)
    return asma


def tadqiq(nass):
    """مجموعةُ ما له سطرُ `#print axioms` في نصّ Audit.lean."""
    return {m.group(1) for m in (RE_AUDIT.match(s) for s in nass.split("\n")) if m}


def qara_sijill(nass):
    try:
        s = json.loads(nass)
    except ValueError as e:
        raise SijillMaib(f"JSON معيب: {e}")
    if not isinstance(s, dict) or any(k not in s for k in MFATIH):
        raise SijillMaib("مفتاحٌ ناقص في السجلّ: " + "، ".join(k for k in MFATIH if not isinstance(s, dict) or k not in s))
    ids = set()
    for b in s["bawwabat"]:
        if not isinstance(b, dict) or any(k not in b for k in MFATIH_BAWWABA):
            raise SijillMaib("بوّابةٌ ناقصةُ الحقول: " + str(b.get("id") if isinstance(b, dict) else b))
        if b["id"] in ids:
            raise SijillMaib("معرِّفٌ مكرَّر: " + b["id"])
        ids.add(b["id"])
        for k in ("thawabit", "aaiq"):
            for t in b[k]:
                if not (isinstance(t, dict) and isinstance(t.get("ism"), str) and isinstance(t.get("milaf"), str)):
                    raise SijillMaib(f"{b['id']}: عنصرٌ معيبٌ في {k}")
    return s


def hukm(sijill, qara):
    """لكلّ بوّابةٍ: (id، مغلقة؟، قائمةُ ما غاب مع سببه). `qara(مسار)` يعيد النصَّ أو None إن غاب الملفّ."""
    audit = tadqiq(qara("Audit.lean") or "")
    natija = []
    for b in sijill["bawwabat"]:
        ghaib = []
        for t in b["thawabit"] + b["aaiq"]:
            nass = qara(t["milaf"])
            if nass is None:
                ghaib.append((t["ism"], "الملفُّ غائب: " + t["milaf"]))
            elif t["ism"] not in tasrihat(nass):
                ghaib.append((t["ism"], "غيرُ مصرَّحٍ بها في " + t["milaf"]))
            elif t["ism"] not in audit:
                ghaib.append((t["ism"], "بلا سطر تدقيق في Audit.lean"))
        maghlaqa = bool(b["thawabit"]) and not ghaib
        natija.append((b["id"], maghlaqa, ghaib))
    return natija


def taqrir(sijill, natija, tafsil=False):
    k = sum(1 for _, m, _ in natija if m)
    tali = next((i for i, m, _ in natija if not m), None)
    s = ["الهدف: " + sijill["hadaf"]]
    s += [f"قولُ المالك ({q['waqt']}): «{q['nass']}»" for q in sijill["aqwal_malik"]]
    s.append(f"البوّابات: مغلقةٌ {k} من {len(natija)}")
    b_by = {b["id"]: b for b in sijill["bawwabat"]}
    for i, m, ghaib in natija:
        b = b_by[i]
        s.append(f"  {'✔' if m else '✘'} {i} {b['ism']}" + ("  ← التالية" if i == tali else ""))
        if not m and (tafsil or i == tali):
            s.append("      القضيّة: " + b["qadiyya"])
        if not m and tafsil:
            if b["sadd"]:
                s.append("      السدّ: " + b["sadd"])
            s.append("      المصدر: " + b["masdar"])
        for ism, sabab in ghaib:
            s.append(f"      !! {ism}: {sabab}")
    if not tafsil:
        s.append("للسدّ والمصدر: python3 -I tahaqquq/sijill_hadaf.py --tafsil")
    s.append(sijill["wasm"])
    return "\n".join(s)


def main(argv):
    tafsil = "--tafsil" in argv
    ghayr = [a for a in argv[1:] if a != "--tafsil"]
    jidhr = os.path.abspath(ghayr[0]) if ghayr else os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

    def qara(masar):
        try:
            with open(os.path.join(jidhr, masar), encoding="utf-8") as f:
                return f.read()
        except OSError:
            return None
    nass = qara("hawkama/sijill_hadaf.json")
    if nass is None:
        print("غاب hawkama/sijill_hadaf.json", file=sys.stderr)
        return 2
    try:
        sijill = qara_sijill(nass)
    except SijillMaib as e:
        print("سجلُّ الهدف معيب:", e, file=sys.stderr)
        return 2
    natija = hukm(sijill, qara)
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8")
    print(taqrir(sijill, natija, tafsil))
    return 1 if any(g for _, _, g in natija) else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
