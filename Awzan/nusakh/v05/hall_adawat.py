"""حلُّ الأدوات والأسماء المبنيّة في 2c: مقاطعُها والتقاءاتُها، ومكوّناتُها المستقلّة — بغضّ النظر عن الرسم.

قرارُ المالك (2026-12-19): أدواتُ الربط والأسماءُ المبنيّة (الاستفهام، النفي، الشرط، الاستثناء، الحصر، الإشارة،
الموصول، الضمائر) وحداتٌ 2c بلا جذر — وإن كان لها جذرٌ في QAC — تُحلّ قبل ترخيص الجذر 3c أو 4c.

المستويان:
١. **الحلُّ المقطعيّ** (حتميّ): المقاطعُ من الطبقات الأربع، والالتقاءُ بينها؛ «مكرّر» إذا كان إقفالُ المقطع حاملَ بداية
   تاليه (إدغام)، و«معتلّ» إذا كان فيه مدٌّ أو لِينٌ (وْ/يْ ساكنةٌ بعد غير حركتها). وحكمُ القانون: الالتقاءاتُ مقبولةٌ
   كلُّها ⟸ مرخَّص (مبرهنةُ `AwzanHall.chain`)، ويُطابَق بالحساب المباشر.
٢. **الحلُّ إلى مكوّنات** (توفيقٌ ممكنٌ جبريًّا لا دعوى أصلٍ لغويّ): أقصرُ تحليلٍ للصورة إلى وحداتٍ وظيفيّةٍ مستقلّة
   بثلاث قواعد معلنة: الوصلُ المحض؛ «مكرّر»: نونٌ ساكنةٌ في آخر المكوّن تُدغم في بداية تاليه (ل ر م و ي)؛
   «معتلّ»: مدٌّ في المكوّن لا يظهر في الصورة (لا يُرسم أو يُحذف) — فـ«هَذَا» = هَا + ذَا وإن لم تُرسم ألفُ «ها».
   الكلماتُ الحرّة في أيّ موضع؛ السوابقُ (خانةٌ متحرّكةٌ واحدة) في الأوّل فقط؛ الضمائرُ المتّصلةُ (تبدأ بمتحرّك)
   في الآخر فقط؛ ولا مكوّنَ مدٌّ وحدَه. (المراجَع بعد الفحص: المكوّنُ جذعُ كلمةٍ وظيفيّة وقع مرّتين فأكثر، أو سابقةٌ
   في الأوّل؛ قاعدةٌ واحدةٌ على الأكثر؛ المحذوفُ مدُّه ليس آخرًا؛ الإدغامُ في ل ر م؛ مكوّنان لا أكثر؛ المنوَّنُ خارج.)
"""
import json, csv, sys, itertools
from collections import Counter, defaultdict
sys.path.insert(0, "/home/claude/awzan4")
import os
os.environ["AWZAN_V5"] = "1"
import wazaif2c as W
from wazaif2c import name, syllables, syl_type, act, licensed_act, QT, DEAD, CAR

MADD = {0: 3, 1: 107, 2: 111}
NUN_S = 4 * 24 + 3
IDGHAM_INTO = {22, 9, 23}               # ل ر م (والنونُ في النون لا تتغيّر)؛ وفي و ي لم يُشهد داخل كلمة
L2 = json.load(open("/home/claude/awzan4/law_2c.json"))
CVC = {tuple(u) for u in L2["cvc"]["licensed"]}
CVVC = {tuple(u) for u in L2["cvvc"]["licensed"]}
CV = {a for a in range(116) if a % 4 < 3 and licensed_act(act([a]))}


def tgt(u):                               # tgtQ: الصنفُ بعد الوحدة من صنف البداية
    q = 0
    for a in u:
        q = QT[q][a]
    return q


def dom(c, t):                            # domQ
    return t != DEAD and QT[t][4 * c] != DEAD


def in_layers(s):                         # syll: الطبقاتُ الأربع
    t = syl_type(s)
    return ((t == "cv" and s[0] in CV) or (t == "cvv" and s[0] in CV) or
            (t == "cvc" and tuple(s) in CVC) or (t == "cvvc" and tuple(s) in CVVC)), t


def syllabic(cells):
    syls = [s for _, s in syllables(cells)]
    marks, ok = [], True
    for i, s in enumerate(syls):
        good, t = in_layers(s)
        ok &= good
        m = []
        if t in ("cvv", "cvvc"):
            m.append("معتلّ: مدّ")
        if t in ("cvc", "cvvc") and s[-1] // 4 in (26, 27) and s[-1] != MADD.get(s[0] % 4):
            m.append("معتلّ: لين")
        if i + 1 < len(syls):
            nxt = syls[i + 1]
            if s[-1] % 4 == 3 and s[-1] // 4 == nxt[0] // 4:
                m.append("مكرّر")
            if not dom(nxt[0] // 4, tgt(s)):
                ok = False; m.append("التقاءٌ ممتنع")
        marks.append((name(s), t, m))
    return syls, marks, ok


def is_madd(cells, i):
    return i > 0 and cells[i] % 4 == 3 and cells[i - 1] % 4 < 3 and cells[i] == MADD[cells[i - 1] % 4]


def bounds(cells):
    """حدودُ المقاطع: مواضعُ بداياتها ونهايةُ الكلمة."""
    return {st for st, _ in syllables(cells)} | {len(cells)}


def variants(comp):
    """صورُ الكلمة الحرّة في السطح بقاعدةٍ واحدةٍ على الأكثر: كما هي (0)، أو محذوفةَ ألف المدّ — «معتلّ» —
    أو بإدغام نونها الأخيرة في بداية تاليها — «مكرّر»."""
    out = [(tuple(comp), None, None)]
    for i in range(len(comp)):
        if is_madd(comp, i) and comp[i] == 3:                    # ألفُ مدٍّ بعد فتحة
            out.append((tuple(comp[:i] + comp[i + 1:]), "معتلّ", None))
    if comp[-1] == NUN_S:
        for c in IDGHAM_INTO:
            out.append((tuple(comp[:-1]) + (4 * c + 3,), "مكرّر", c))
    return out


def factorize(word, free, pre=frozenset()):
    """تحليلٌ تامٌّ إلى كلماتٍ وظيفيّةٍ حرّة (≥ اثنتين) على حدود المقاطع، بقاعدةٍ واحدةٍ على الأكثر في الكلمة.
    المفتاح: (عددُ المكوّنات، عددُ القواعد). يُرجع (المفتاح، التحليلات) أو None."""
    n, B = len(word), bounds(word)
    var = [(c, v, rule, ic, "حرّة") for c in free for (v, rule, ic) in variants(list(c)) if c != tuple(word)]
    var += [(c, c, None, None, "سابقة") for c in pre if c not in free]
    found = []

    def go(i, need, path, rules):
        if i == n:
            if need is None and len(path) >= 2 and any(p[0] in free for p in path):
                found.append(((len(path), rules), path))
            return
        if len(path) == 2:            # مكوّنان لا أكثر (معلن)
            return
        for c, v, rule, ic, kind in var:
            if kind == "سابقة" and i != 0:
                continue
            j = i + len(v)
            if j not in B or word[i:j] != list(v):
                continue
            if need is not None and word[i] // 4 != need:
                continue
            r = rules + (rule is not None)
            if r > 1 or (rule == "معتلّ" and j == n):
                continue
            go(j, ic, path + [(c, rule)], r)
    go(0, None, [], 0)
    if not found:
        return None
    k = min(f[0] for f in found)
    return k, [p for key, p in found if key == k]


def main():
    recs = json.load(open("/home/claude/awzan4/kalimat.json"))
    words = defaultdict(lambda: {"n": 0, "cats": Counter(), "tags": Counter(), "roots": Counter(), "synt": Counter(),
                                  "alone": 0, "ex": []})
    prefixes, suffixes = Counter(), Counter()
    moved = Counter()
    for r in recs:
        if r["status"] != "aligned":
            continue
        segs = r["segs"]
        for s in segs:
            if not s["cells"]:
                continue
            f, cat = W.seg_class(s, r["root"])
            if s["type"] == "Prefix" and f and len(s["cells"]) == 1 and s["cells"][0] % 4 < 3:
                prefixes[tuple(s["cells"])] += 1
            if s["type"] == "Suffix" and cat == "ضمير متصل" and s["cells"][0] % 4 < 3:
                suffixes[tuple(s["cells"])] += 1
            if s["type"] == "Stem" and f:
                w = words[tuple(s["cells"])]
                w["n"] += 1; w["cats"][cat] += 1; w["tags"][s["tag"]] += 1; w["synt"][s["synt"]] += 1
                if r["root"]:
                    w["roots"][r["root"]] += 1
                if len(segs) == 1:
                    w["alone"] += 1
                if any(x[0] == "نون التنوين" for x in s["roles"]):
                    w["tanwin"] = True
                if len(w["ex"]) < 2 and r["tok"] not in w["ex"]:
                    w["ex"].append(r["tok"])
                W.V5 = False
                if not W.seg_class(s, r["root"])[0]:
                    moved[(name(s["cells"]), s["tag"], r["root"])] += 1
                W.V5 = True
    def same_class(a, b):
        return bool(set(words[a]["tags"]) & set(words[b]["tags"]))

    def base_of(c):
        """صورةُ التخلّص من التقاء الساكنين: آخرُها متحرّكٌ وأصلُها بسكونه كلمةٌ وظيفيّةٌ من وسمها نفسه."""
        if len(c) >= 2 and c[-1] % 4 < 3 and c[-2] % 4 < 3:
            b = c[:-1] + (4 * (c[-1] // 4) + 3,)
            if b in words and same_class(b, c):
                return b
        return None

    def alif_of(c):
        """قلبُ الألف ياءً (معتلّ): «…َ يْ» صورةٌ لـ«…َ اْ» من وسمها نفسه (عَلَى/عَلَيْ)."""
        if len(c) >= 2 and c[-1] == 111 and c[-2] % 4 == 0:
            b = c[:-1] + (3,)
            if b in words and same_class(b, c):
                return b
        return None

    # المكوّنُ الحرّ: جذعُ كلمةٍ وظيفيّةٍ (لا لاحقة) وقع جذعًا مرّتين فأكثر، بعد توحيد صور التخلّص؛ والسابقةُ في الأوّل فقط
    stem_n = Counter()
    for c, w in words.items():
        stem_n[base_of(c) or c] += w["n"]
    free = {c for c, n in stem_n.items() if n >= 2 and c[0] % 4 < 3 and not words[c].get("tanwin")}
    PRE_CATS = {"أداة ربط", "حرف جر", "همزة استفهام", "حرف (سابقة)", "حرف استقبال", "سابقة أخرى"}
    pre = set()
    for r in recs:
        if r["status"] == "aligned":
            for sg in r["segs"]:
                if sg["type"] == "Prefix" and len(sg["cells"]) == 1 and sg["cells"][0] % 4 < 3 \
                        and W.seg_class(sg, r["root"])[1] in PRE_CATS:
                    pre.add(tuple(sg["cells"]))
    rows, uses = [], defaultdict(set)
    agree = Counter()
    for c, w in sorted(words.items(), key=lambda kv: -kv[1]["n"]):
        bound = c[0] % 4 == 3                       # صورةُ وصل: تبدأ بساكنٍ يتّصل بما قبلها
        syls, marks, ok = syllabic(list(c)) if not bound else ([], [], None)
        direct = licensed_act(act(list(c)))
        agree[(ok, direct)] += 1
        b = base_of(c)
        if bound:
            res, amb = "صورةُ وصل (تبدأ بساكنٍ يتّصل بما قبلها في كلمتها)", False
        elif w.get("tanwin"):
            res, amb = "منوَّن: معربٌ خارج المبنيّات (وسمُه في MASAQ مغلق)", False
        elif b is not None:
            res, amb = "صورةُ تخلّصٍ من التقاء الساكنين، أصلُها «" + name(b) + "»", False
        elif alif_of(c) is not None:
            res, amb = "صورةُ قلبِ الألف ياءً (معتلّ)، أصلُها «" + name(alif_of(c)) + "»", False
        else:
            fz = factorize(list(c), free, pre)
            if fz:
                key, paths = fz
                res = " + ".join(name(comp) + (f"({rule})" if rule else "") for comp, rule in paths[0])
                for comp, _ in paths[0]:
                    uses[comp].add(c)
                amb = len(paths) > 1
                if amb:
                    res += "  ‖  " + " + ".join(name(comp) + (f"({rule})" if rule else "") for comp, rule in paths[1])
            else:
                res, amb = "", False
        rows.append({"الصورة": name(c), "الخانات": " ".join(map(str, c)), "الفئة": w["cats"].most_common(1)[0][0],
                     "الوسم": "؛ ".join(f"{t} {n}" for t, n in w["tags"].most_common(2)), "العدد": w["n"],
                     "حرّة": "نعم" if w["alone"] else "لا",
                     "عدد الصوامت": sum(1 for i, a in enumerate(c) if CAR[a // 4] != "ا" and not is_madd(list(c), i)),
                     "المقاطع": " | ".join(f"{s}:{t}" + (("[" + "،".join(m) + "]") if m else "") for s, t, m in marks) if marks else "—",
                     "حكم 2c (بالالتقاء)": ("مرخّص" if ok else "ممتنع") if ok is not None else "في كلمتها", "حكم القانون مباشرة": "مرخّص" if direct else "ممتنع",
                     "المكوّنات": res if res else "ذرّة (لا تتحلّل إلى مكوّنات مستقلّة)",
                     "تعدّد التحليل": "نعم" if amb else "", "جذر في QAC (معلومة فقط)": "؛ ".join(w["roots"]),
                     "الوظيفة في MASAQ": "؛ ".join(f"{s} {n}" for s, n in w["synt"].most_common(2)), "أمثلة": " ".join(w["ex"])})
    fields = list(rows[0].keys())
    with open("hall_adawat.csv", "w", newline="", encoding="utf-8") as fh:
        wr = csv.DictWriter(fh, fieldnames=fields); wr.writeheader(); wr.writerows(rows)
    with open("mukawwinat.csv", "w", newline="", encoding="utf-8") as fh:
        wr = csv.writer(fh)
        wr.writerow(["المكوّن", "النوع", "الفئة", "يدخل في (أدوات)", "أمثلة"])
        for c in sorted(uses, key=lambda c: -len(uses[c])):
            known = c in words and words[c]["cats"]
            wr.writerow([name(c), "حرّة" if c in free else "سابقة", words[c]["cats"].most_common(1)[0][0] if known else "سابقة",
                         len(uses[c]), " ".join(name(x) for x in list(uses[c])[:6])])
    with open("muhawwal_min_aljidhr.csv", "w", newline="", encoding="utf-8") as fh:
        wr = csv.writer(fh)
        wr.writerow(["الصورة", "الوسم", "جذر QAC", "العدد"])
        for (f, t, rt), n in moved.most_common():
            wr.writerow([f, t, rt, n])
    atoms = [r for r in rows if r["المكوّنات"].startswith("ذرّة")]
    comp_rows = [r for r in rows if not r["المكوّنات"].startswith(("ذرّة", "صورة", "منوَّن"))]
    syl_rec = defaultdict(set)
    for r in rows:
        if r["المقاطع"] != "—":
            for x in r["المقاطع"].split(" | "):
                syl_rec[x.split(":")[0]].add(r["الصورة"])
    smry = {"function_word_forms": len(rows), "occurrences": sum(r["العدد"] for r in rows),
            "free_forms": len(free),
            "syllabic_2c_licensed": sum(r["حكم 2c (بالالتقاء)"] == "مرخّص" for r in rows),
            "agreement_chain_vs_direct": {f"{a}|{b}": n for (a, b), n in agree.items()},
            "atoms": len(atoms), "atom_occurrences": sum(r["العدد"] for r in atoms),
            "compounds": len(comp_rows), "compound_occurrences": sum(r["العدد"] for r in comp_rows),
            "compounds_ambiguous": sum(r["تعدّد التحليل"] == "نعم" for r in comp_rows),
            "rules_used": {str(k): v for k, v in Counter(("معتلّ" in r["المكوّنات"], "مكرّر" in r["المكوّنات"])
                                                         for r in comp_rows).items()},
            "max_consonants": max(r["عدد الصوامت"] for r in rows),
            "syllable_types": dict(Counter(t for r in rows if r["المقاطع"] != "—" for t in [x.split(":")[1].split("[")[0] for x in r["المقاطع"].split(" | ")])),
            "marks": dict(Counter(m for r in rows if r["المقاطع"] != "—" for x in r["المقاطع"].split(" | ") if "[" in x
                                  for m in x.split("[")[1].rstrip("]").split("،"))),
            "moved_from_root_tokens": sum(moved.values()), "moved_from_root_forms": len(moved),
            "top_components": [(name(c), len(uses[c])) for c in sorted(uses, key=lambda c: -len(uses[c]))[:15]],
            "variants_takhallus": sum(r["المكوّنات"].startswith("صورةُ تخلّص") for r in rows),
            "bound_forms": sum(r["المكوّنات"].startswith("صورةُ وصل") for r in rows),
            "variants_alif_ya": sum(r["المكوّنات"].startswith("صورةُ قلب") for r in rows),
            "tanwin_forms": sum(r["المكوّنات"].startswith("منوَّن") for r in rows),
            "distinct_syllables": len(syl_rec),
            "top_recurring_syllables": sorted(((k, len(v)) for k, v in syl_rec.items()), key=lambda x: -x[1])[:16],
            "examples": {r["الصورة"]: r["المكوّنات"] for r in comp_rows[:40]}}
    json.dump(smry, open("hall_summary.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps(smry, ensure_ascii=False, indent=1)[:5000])


if __name__ == "__main__":
    main()
