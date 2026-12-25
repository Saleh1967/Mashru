"""طبقةُ 2c على المودَع: استنفادُ الوحدات الوظيفيّة وتوافيقها، وفصلُ الجذريّ دون ترخيصه.

المدخل: kalimat.json (سجلّاتُ الكلمات، مطابقةٌ لـ v3 خانةً خانة). القانون: law.json وأصنافُه (مرآةُ AwzanTawfiq).
جدولُ الوظائف أدناه مجمَّدٌ قبل القياس من أوسام MASAQ (شاهدٌ على الوضع لا مصدرُ قاعدة).
"""
import json, csv, hashlib, os
from collections import Counter, defaultdict

LAW = "/home/claude/sonaiso/nabt/src/nabt/data/law.json"
assert hashlib.sha256(open(LAW, "rb").read()).hexdigest() == "14e32ae208ac5ed2f754e83506e72133d0962756ef0c944d12370746febddcdd"
law = json.load(open(LAW)); TR = [[e[0] for e in r] for r in law["transitions"]]; CAR = law["carriers"]
cert = json.load(open("/home/claude/awzan/qanun_classes.json"))
kap, rep, DEAD, K = cert["cls_table"], cert["rep"], cert["dead_class"], cert["classes"]
H = "َُِْ"
QT = [[kap[TR[rep[k]][a]] for a in range(116)] for k in range(K)]   # = qT في AwzanTawfiq (qT_ok)


def name(cells):
    return "".join(CAR[a // 4] + H[a % 4] for a in cells)


def act(u):
    out = []
    for k in range(K):
        q = k
        for a in u:
            q = QT[q][a]
        out.append(q)
    return tuple(out)


def compose(au, aw):                       # actQ_append: فعلُ التركيب تركيبُ الفعلين
    return tuple(aw[x] for x in au)


def licensed_act(av):                      # licensedQ
    return any(k != DEAD and v != DEAD for k, v in enumerate(av))


# ------------------------------------------------------------------ جدولُ الوظائف (مجمَّد)
PREFIX_CAT = {
    "CONJ": "أداة ربط", "PREP": "حرف جر", "DET": "ال التعريف", "INTERROG": "همزة استفهام",
    "FUTURE_PART": "حرف استقبال", "FUT_PART": "حرف استقبال", "PART": "حرف (سابقة)",
    "IMPERF_PREF": "حرف مضارعة", "IV3MS": "حرف مضارعة", "IV3MP": "حرف مضارعة", "IV3FS": "حرف مضارعة",
    "IV1P": "حرف مضارعة", "IV1S": "حرف مضارعة", "IV2MP": "حرف مضارعة", "CV_PREF": "سابقة أمر",
}
PRON_SUFF = ("SUBJ_PRON", "POSS_PRON", "OBJ_PRON", "PRON_", "PVSUFF_SUBJ", "PVSUFF_DO", "IVSUFF_SUBJ",
             "IVSUFF_DO", "CVSUFF_SUBJ")


def suffix_cat(tag):
    if tag.startswith(PRON_SUFF):
        return "ضمير متصل"
    if tag == "REL_PRON":
        return "موصول متصل"
    if tag.startswith("NSUFF_"):
        return "لاحقة اسمية"
    if tag == "SUFF_FEM_TA":
        return "تاء التأنيث"
    if tag == "RELATIVE_YA":
        return "ياء النسب"
    if tag.startswith("CASE_"):
        return "لاحقة إعراب"
    if tag in ("NOON_V5", "EMPHATIC_NUN", "PROTECT_NUN"):
        return {"NOON_V5": "نون الأفعال الخمسة", "EMPHATIC_NUN": "نون التوكيد", "PROTECT_NUN": "نون الوقاية"}[tag]
    return "لاحقة أخرى"


STEM_FUNC = {
    "PREP": "حرف جر", "NEG_PART": "حرف نفي", "ANNUL_PART": "حرف ناسخ", "SUBJUNC_PART": "حرف نصب",
    "CONDITION_PART": "أداة شرط", "CONJ": "أداة ربط", "EXCEPT_PART": "أداة استثناء", "JUSSIVE_PART": "حرف جزم",
    "INF_ANNUL_PART": "حرف مصدري ناسخ", "CERT_PART": "حرف تحقيق", "VOC_PART": "حرف نداء",
    "INTERROG_PART": "حرف استفهام", "KAAFA_MAKFOUFA": "ما الكافة", "PART": "حرف", "YES_NO_RESP_PART": "حرف جواب",
    "FUTUR_PART": "حرف استقبال", "FUT_PART": "حرف استقبال", "INF_SUBJUNC_PART": "حرف مصدري",
    "PRON": "ضمير منفصل", "PRON_1S": "ضمير منفصل", "PRON_2MS": "ضمير منفصل", "PRON_2MP": "ضمير منفصل",
    "PRON_3MP": "ضمير منفصل",
    "DEM_PRON": "اسم إشارة", "DEM_PRON_MS": "اسم إشارة", "DEM_PRON_MP": "اسم إشارة", "DEM_PRON_F": "اسم إشارة",
    "DEM_PRON_FS": "اسم إشارة", "REL_PRON": "اسم موصول", "INTERROG_PRON": "اسم استفهام", "REL_ADV": "ظرف موصول",
    "NOUN_VERB_LIKE": "اسم فعل",
}
ADV_RL = "ظرف مبني"          # ظرفٌ بلا جذر: وظيفيّ؛ وبجذرٍ: جذريّ مؤجَّل
VERB = {"PV", "IV", "CV", "PV_PASS", "IV_PASS", "UNINFLECTED_VERB"}
PARTICLE_TAGS = {t for t, c in STEM_FUNC.items() if c.startswith(("حرف", "أداة", "ما "))}


def stem_domain(tag):
    if tag in VERB:
        return "فعل"
    if tag in PARTICLE_TAGS:
        return "حرف"
    return "اسم" if tag not in ("", "OTHER") else "غير مسمّى"


V5 = os.environ.get("AWZAN_V5") == "1"   # قرارُ المالك (2026-12-19): المبنيّاتُ وظيفيّةٌ بلا جذرٍ وإن كان لها جذرٌ في QAC


def seg_class(seg, root):
    """(وظيفيّ؟، الفئة). الجذعُ الجذريُّ وغيرُ ذي الجذر من غير المغلق: ليسا وظيفيّين."""
    t, tag = seg["type"], seg["tag"]
    if t == "Prefix":
        return True, PREFIX_CAT.get(tag, "سابقة أخرى")
    if t == "Suffix":
        return True, suffix_cat(tag)
    if V5:
        if tag in STEM_FUNC:
            return True, STEM_FUNC[tag]
        if tag == "ADV" and (not root or seg.get("inv", "معرب") != "معرب"):
            return True, ADV_RL
    if tag in STEM_FUNC:
        return True, STEM_FUNC[tag] + (" (له جذرٌ في QAC)" if root else "")
    if tag == "ADV" and not root:
        return True, ADV_RL
    if root:
        return False, "جذع جذري"
    return False, "جذع بلا جذر"


def is_cons(a, sr):                      # صامت: ليس ألفًا وليس سكونَ مدّ
    return CAR[a // 4] != "ا" and sr != "سكون مدّ"


def pattern(cells, roles):
    return "".join("V" if r[1] == "سكون مدّ" or (CAR[a // 4] == "ا" and a % 4 == 3) else ("Cv" if a % 4 < 3 else "C")
                   for a, r in zip(cells, roles))


def syllables(cells):
    """تقطيعٌ حتميّ: يبدأ المقطعُ عند كلّ خانةٍ متحرّكة؛ وما سبق أوّلَ متحرّكةٍ قطعةٌ شاذّة."""
    out, cur, start = [], [], 0
    for i, a in enumerate(cells):
        if a % 4 < 3 and cur:
            out.append((start, cur)); cur = []
        if not cur:
            start = i
        cur.append(a)
    if cur:
        out.append((start, cur))
    return out


MADD = {0: 3, 1: 107, 2: 111}


def syl_type(s):
    if s[0] % 4 == 3:
        return "شاذّ: يبدأ بساكن"
    if len(s) == 1:
        return "cv"
    rest = s[1:]
    m = rest[0] == MADD[s[0] % 4]
    if len(rest) == 1:
        return "cvv" if m else "cvc"
    if len(rest) == 2 and m:
        return "cvvc"
    return "cvcc" if not m and len(rest) == 2 else "أثقل: " + str(len(s))


def main():
    recs = json.load(open("kalimat.json"))
    L2 = json.load(open("law_2c.json"))
    cvc_lic = {tuple(u) for u in L2["cvc"]["licensed"]}
    cvvc_lic = {tuple(u) for u in L2["cvvc"]["licensed"]}
    stat = Counter()

    inv = defaultdict(lambda: {"n": 0, "host": Counter(), "synt": Counter(), "ex": []})
    chains_cat, chains_form = Counter(), Counter()
    chain_ex = {}
    pairs_used = Counter()
    syl = Counter()                    # (cells, نوع، صنفُ الأصل) -> n
    syl_roles = defaultdict(Counter)   # cells -> نمطُ الأدوار -> n
    syl_ex = defaultdict(list)
    deferred = defaultdict(lambda: {"n": 0, "forms": Counter()})
    weak_deriv = defaultdict(Counter)  # جذرٌ معتلّ -> (صورة، أصولٌ ظاهرة، مجال) -> n

    for rec in recs:
        if rec["cells"] is None:
            stat["no_cells:" + rec["status"]] += 1
            continue
        cells = rec["cells"]
        stat["tokens_with_cells"] += 1
        if rec["status"] != "aligned":
            for st, s in syllables(cells):
                ty = syl_type(s)
                stat["syl:" + ty] += 1
                if ty in ("cvc", "cvvc"):
                    syl[(tuple(s), ty, "بلا شاهد")] += 1
            continue
        root = rec["root"]
        segs = rec["segs"]
        stem = next((s for s in segs if s["type"] == "Stem"), None)
        host = stem_domain(stem["tag"]) if stem else "بلا جذع"
        cell_cls, cell_role = [], []
        chain_c, chain_f, fully_func = [], [], True
        prev_func = None
        for s in segs:
            f, cat = seg_class(s, root)
            for a, r in zip(s["cells"], s["roles"]):
                if not f and r[0] == "نون التنوين":
                    # التنوين: نونُه محسوبةٌ في خانات الجذع (وقطعةُ CASE_INDEF صفر) — وظيفيّةٌ لا جذريّة
                    cell_cls.append(("وظيفي", "تنوين"))
                    e = inv[("تنوين", "CASE_INDEF (نونُه في الجذع)", (a,))]
                    e["n"] += 1; e["host"][host] += 1; e["synt"][s["synt"]] += 1
                    e["pattern"], e["cons"] = "C", 1
                    if len(e["ex"]) < 3 and rec["tok"] not in e["ex"]:
                        e["ex"].append(rec["tok"])
                else:
                    cell_cls.append(("وظيفي" if f else ("جذري" if cat == "جذع جذري" else "بلا جذر"), cat))
                cell_role.append(r[0])
            if not s["cells"]:
                stat["empty_segment:" + s["type"]] += 1
                if f:   # وحدةٌ حاضرةٌ في التقطيع بلا خانة (محذوفةٌ في النطق): صورتُها الصفر
                    e = inv[(cat, s["tag"], ())]
                    e["n"] += 1; e["host"][host] += 1; e["synt"][s["synt"]] += 1
                    e["pattern"], e["cons"] = "∅", 0
                    if len(e["ex"]) < 3 and rec["tok"] not in e["ex"]:
                        e["ex"].append(rec["tok"])
                    chain_c.append(cat); chain_f.append("∅")
                continue
            form = tuple(s["cells"])
            if f:
                key = (cat, s["tag"], form)
                e = inv[key]
                e["n"] += 1; e["host"][host] += 1; e["synt"][s["synt"]] += 1
                e["pattern"] = pattern(s["cells"], s["roles"])
                e["cons"] = sum(is_cons(a, r[1]) for a, r in zip(s["cells"], s["roles"]))
                if len(e["ex"]) < 3 and rec["tok"] not in e["ex"]:
                    e["ex"].append(rec["tok"])
                chain_c.append(cat); chain_f.append(name(form))
                if prev_func is not None:
                    pairs_used[(prev_func, form)] += 1
                prev_func = form
            else:
                fully_func = False
                chain_c.append("[" + cat + "]"); chain_f.append("[" + cat + "]")
                prev_func = None
        chains_cat[" + ".join(chain_c)] += 1
        if fully_func:
            chains_form[" + ".join(chain_f)] += 1
            chain_ex.setdefault(" + ".join(chain_f), rec["tok"])
        # المقاطع
        for st, s in syllables(cells):
            ty = syl_type(s)
            stat["syl:" + ty] += 1
            if ty not in ("cvc", "cvvc"):
                continue
            kinds = {cell_cls[st + i][0] for i in range(len(s))}
            origin = ("وظيفي خالص" if kinds == {"وظيفي"} else
                      "وظيفي + جذع جذري" if kinds == {"وظيفي", "جذري"} else
                      "جذع جذري" if kinds == {"جذري"} else
                      "جذع بلا جذر" if kinds == {"بلا جذر"} else "وظيفي + جذع بلا جذر" if kinds == {"وظيفي", "بلا جذر"}
                      else "+".join(sorted(kinds)))
            syl[(tuple(s), ty, origin)] += 1
            rp = " | ".join(cell_role[st + i] for i in range(len(s)))
            syl_roles[(tuple(s), ty)][rp] += 1
            if len(syl_ex[(tuple(s), origin)]) < 2 and rec["tok"] not in syl_ex[(tuple(s), origin)]:
                syl_ex[(tuple(s), origin)].append(rec["tok"])
        # الجذريُّ المؤجَّل: سطحُ الجذر في الجذع
        if stem is not None and root and not seg_class(stem, root)[0]:
            rad = [r[0] for r in stem["roles"] if r[0].startswith("أصل")]
            shown = len({r for r in rad if "معتلّ" not in r})
            madd_w = sum("معتلّ" in r for r in rad)
            rl = len(root)
            weak = any(ch in "وي" for ch in root)
            hamz = "ء" in root or "أ" in root
            gem = rl == 3 and root[1] == root[2]
            dom = stem_domain(stem["tag"])
            if gem:
                b = "مضعّف (عينُه ولامُه حرفٌ واحد)"
            elif shown + madd_w < rl and weak:
                b = "معتلّ حُذف أصلُه في السطح"
            elif shown + madd_w < rl and hamz:
                b = "مهموز حُذفت همزتُه في السطح"
            elif shown + madd_w < rl:
                b = "أصلٌ غيرُ مطابَق (لا علّةَ ولا همز)"
            elif madd_w:
                b = "معتلّ انقلب أصلُه مدًّا"
            else:
                b = "ظاهرُ الأصول"
            if shown <= 2 and b.startswith("معتلّ حُذف"):
                b = b + (" — اسمٌ ثنائيُّ السطح" if dom == "اسم" else " — فعل" if dom == "فعل" else " — " + dom)
            d = deferred[b]
            d["n"] += 1
            d["forms"][(name(stem["cells"]), root, dom)] += 1
            if weak:
                weak_deriv[root][(name(stem["cells"]), shown, madd_w, dom)] += 1

    # ---------------------------------------------------------- جدولُ التوافيق الثنائيّ جبريًّا
    forms = sorted({k[2] for k in inv if k[2]})
    acts = {f: act(f) for f in forms}
    used_set = set(pairs_used)
    verdict = Counter()
    forb_ex, lic_used_bad = [], []
    for x in forms:
        ax = acts[x]
        for y in forms:
            ok = licensed_act(compose(ax, acts[y]))
            u = (x, y) in used_set
            if not ok:
                verdict["ممتنع"] += 1
                if u:
                    lic_used_bad.append((name(x), name(y)))
                elif len(forb_ex) < 12:
                    forb_ex.append(name(x) + "·" + name(y))
            else:
                verdict["مستعمل" if u else "مهمل"] += 1
    act_classes = defaultdict(list)
    for f in forms:
        act_classes[acts[f]].append(name(f))
    shared = sorted((v for v in act_classes.values() if len(v) > 1), key=len, reverse=True)

    # ---------------------------------------------------------- الكتابة
    with open("wazaif_2c.csv", "w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["الفئة", "الوسم", "الصورة", "الخانات", "النمط", "عدد الصوامت", "العدد", "مجال المضيف",
                    "الوظيفة النحوية (MASAQ)", "حكم القانون للصورة", "صنف الفعل", "أمثلة"])
        cls_id = {a: i for i, a in enumerate(act_classes)}
        for (cat, tag, form), e in sorted(inv.items(), key=lambda kv: (kv[0][0], -kv[1]["n"])):
            w.writerow([cat, tag, name(form) if form else "∅", " ".join(map(str, form)), e["pattern"], e["cons"], e["n"],
                        "؛ ".join(f"{h} {n}" for h, n in e["host"].most_common()),
                        "؛ ".join(f"{s} {n}" for s, n in e["synt"].most_common(3)),
                        ("مرخّص" if licensed_act(acts[form]) else "ممتنع") if form else "صفر", cls_id[acts[form]] if form else "", " ".join(e["ex"])])
    with open("tawafiq_azwaj.csv", "w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["الأولى", "الثانية", "التركيب", "العدد في المودع", "حكم القانون (جبريًّا)"])
        for (x, y), n in pairs_used.most_common():
            w.writerow([name(x), name(y), name(x + y), n,
                        "مرخّص" if licensed_act(compose(acts[x], acts[y])) else "ممتنع"])
    with open("tawafiq_silsila.csv", "w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["المستوى", "السلسلة", "العدد", "مثال"])
        for c, n in chains_cat.most_common():
            w.writerow(["فئات", c, n, ""])
        for c, n in chains_form.most_common():
            w.writerow(["صور (كلمة وظيفيّة كلّها)", c, n, chain_ex[c]])
    with open("maqati_2c.csv", "w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["النوع", "المقطع", "الخانات", "حكم الشاهد", "المجموع", "وظيفي خالص", "وظيفي + جذع جذري",
                    "جذع جذري", "أخرى/بلا شاهد", "أكثر أنماط الأدوار", "أمثلة"])
        tot = defaultdict(Counter)
        for (s, ty, origin), n in syl.items():
            tot[(s, ty)][origin] += n
        for ty, lic in (("cvc", cvc_lic), ("cvvc", cvvc_lic)):
            for u in sorted(lic):
                c = tot.get((u, ty), Counter())
                n = sum(c.values())
                other = n - c["وظيفي خالص"] - c["وظيفي + جذع جذري"] - c["جذع جذري"]
                ex = syl_ex.get((u, "وظيفي خالص"), []) + syl_ex.get((u, "وظيفي + جذع جذري"), []) + syl_ex.get((u, "جذع جذري"), [])
                w.writerow([ty, name(u), " ".join(map(str, u)), "مستعمل" if n else "مهمل", n, c["وظيفي خالص"],
                            c["وظيفي + جذع جذري"], c["جذع جذري"], other,
                            "؛ ".join(f"{p} {k}" for p, k in syl_roles[(u, ty)].most_common(2)), " ".join(ex[:3])])
    with open("muajjal_jidhri.csv", "w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["الصندوق (مؤجَّل إلى ترخيص الجذر)", "الجذع", "الجذر", "المجال", "العدد"])
        for b, d in sorted(deferred.items(), key=lambda kv: -kv[1]["n"]):
            for (f, r, dom), n in d["forms"].most_common():
                w.writerow([b, f, r, dom, n])
    with open("muatall_jidhr_mushtaqqat.csv", "w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["الجذر المعتلّ", "المشتقّ (الجذع)", "أصولٌ ظاهرة صوامت", "أصولٌ منقلبةٌ مدًّا", "المجال", "العدد"])
        for r in sorted(weak_deriv, key=lambda r: -sum(weak_deriv[r].values())):
            for (f, sh, mw, dom), n in weak_deriv[r].most_common():
                w.writerow([r, f, sh, mw, dom, n])

    # ---------------------------------------------------------- الخلاصة
    by_cat = defaultdict(lambda: Counter())
    for (cat, tag, form), e in inv.items():
        by_cat[cat]["forms"] += 1; by_cat[cat]["n"] += e["n"]; by_cat[cat][f"{e['cons']}c"] += e["n"]
    syl_used = {ty: {u for (u, t, o) in syl if t == ty} for ty in ("cvc", "cvvc")}
    origin_tot = Counter()
    for (s, ty, origin), n in syl.items():
        origin_tot[(ty, origin)] += n
    summary = {
        "stat": dict(stat),
        "functional_units": {"forms": len(inv), "distinct_cell_forms": len(forms),
                             "occurrences": sum(e["n"] for e in inv.values()),
                             "by_category": {c: dict(v) for c, v in sorted(by_cat.items(), key=lambda kv: -kv[1]["n"])}},
        "functional_forms_law": {"licensed": sum(licensed_act(a) for a in acts.values()), "of": len(forms),
                                 "distinct_actions": len(act_classes),
                                 "largest_shared_action_groups": shared[:12]},
        "pairs": {"total": len(forms) ** 2, **verdict, "used_pairs_distinct": len(used_set),
                  "used_but_forbidden": lic_used_bad[:20], "forbidden_examples": forb_ex},
        "chains": {"category_chains": len(chains_cat), "fully_functional_word_forms": len(chains_form),
                   "fully_functional_tokens": sum(chains_form.values())},
        "syllables_2c": {"cvc_licensed": len(cvc_lic), "cvc_used": len(syl_used["cvc"] & cvc_lic),
                         "cvc_used_unlicensed": len(syl_used["cvc"] - cvc_lic),
                         "cvvc_licensed": len(cvvc_lic), "cvvc_used": len(syl_used["cvvc"] & cvvc_lic),
                         "cvvc_used_unlicensed": len(syl_used["cvvc"] - cvvc_lic),
                         "occurrences_by_origin": {f"{t}|{o}": n for (t, o), n in sorted(origin_tot.items())}},
        "deferred_root_bins": {b: {"tokens": d["n"], "forms": len(d["forms"]),
                                   "top": [f"{f} ({r}، {dom}) {n}" for (f, r, dom), n in d["forms"].most_common(6)]}
                               for b, d in sorted(deferred.items(), key=lambda kv: -kv[1]["n"])},
        "weak_roots": len(weak_deriv),
    }
    json.dump(summary, open("wazaif2c_summary.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps(summary, ensure_ascii=False, indent=1)[:6000])


if __name__ == "__main__":
    main()
