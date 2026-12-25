"""ترخيصُ كلّ لفظٍ في المعاجم بالدلالات الثلاث (الشخصية ج3، السطر 371)، بمودَعاتٍ نوعُها «وضع»، والمعلوماتُ السابقة
عن المعنى مستمدّةٌ منها (قرار المالك، 2026-12-20).

* **اللفظ**: 108,735 زوجًا (جذر، هيكل) من `naql/shuhud.tsv.gz`، من لسان العرب والمقاييس والعين.
* **الجذرُ المرخَّص جبريًّا**:
  * مشهودٌ في المعاجم.
  * حروفُه من الحوامل بلا ألف.
  * وله في المعاجم لفظٌ واحدٌ على الأقلّ ليفُ رسمه مرخَّص (`hayakil.fiber`، `bwd_exact`).
* **المطابقة** = أصلُ الجذر (`naql/usul.tsv`، حكمُ ابن فارس وعددُ أصوله) ⊕ دورُ القالب.
  * القالبُ تجريدُ الهيكل بجذره.
  * ودورُه ليفٌ من جدول (قالب ← دور) مستمدٍّ من المصحف (MASAQ وجذرُ QAC بالموضع).
  * ومقوّماتُ كلّ دور معلنةٌ أدناه.
* **التضمّن**: أجزاءُ المطابقة إن تركّبت.
* **الالتزام**: خطوةٌ واحدة على لوازم مودَعة (`naql/lawazim.tsv`، «الحمل» عند ابن فارس) ولوازمِ الدور المعلنة (الحدثُ يلزمه محدِث).
* **السلالة**: أبوابُ المخصّص للجذر (`mukhassas/membership.tsv` و`nodes.tsv`)، معلومةٌ سابقةٌ لا دلالة.

وما لا شاهدَ له دَينٌ باسمه، ولا يُخمَّن."""
import csv, gzip, hashlib, json, re, statistics, sys
from collections import Counter, defaultdict
sys.path.insert(0, "/home/claude/awzan8"); sys.path.insert(0, "/home/claude/awzan9")
import hayakil as H
import tayy as T

C = "/home/claude/saleh1967/alghanem/corpora/"
SEAL = {"naql/shuhud.tsv.gz": None, "naql/usul.tsv": None, "naql/lawazim.tsv": None,
        "mukhassas/membership.tsv": None, "mukhassas/nodes.tsv": None}
CARR = set("ءبتثجحخدذرزسشصضطظعغفقكلمنهوي")
WEAKL = set("ويء")

ROLE = {"PV": "فعل ماض", "PV_PASS": "فعل ماض مجهول", "IV": "فعل مضارع", "IV_PASS": "فعل مضارع مجهول", "CV": "فعل أمر",
        "UNINFLECTED_VERB": "فعل جامد", "GERUND": "مصدر", "GERUND_MEEM": "مصدر ميمي", "GERUND_INSTANT": "مصدر مرة",
        "GERUND_PROFESSION": "مصدر صناعي", "NOUN_ACTIVE_PART": "اسم فاعل", "NOUN_PASSIVE_PART": "اسم مفعول",
        "ADJ_QUALIT": "صفة مشبهة", "ADJ_INTENS": "صيغة مبالغة", "ADJ_COMP": "اسم تفضيل", "NOUN_TIME_PLACE": "اسم زمان أو مكان",
        "NOUN_INSTRUMENT": "اسم آلة", "NOUN_CONCRETE": "اسم ذات", "NOUN_ABSTRACT": "اسم معنى", "NOUN_PROP": "علم",
        "NOUN_PROP_FOREIGN": "علم أعجمي", "FOREIGN": "أعجمي", "NOUN_NUM": "عدد", "NOUN_RELATIVE": "منسوب",
        "NOUN_FIVE": "من الأسماء الستة"}
# مقوّماتُ الدور (معلنة من الحدود: الفعلُ حدثٌ وزمنٌ بهيئته، ج3 السطر 374)؛ «أصل» = أصلُ الجذر عند ابن فارس
PARTS = {"فعل ماض": ["أصل", "زمن ماض"], "فعل ماض مجهول": ["أصل", "زمن ماض"], "فعل مضارع": ["أصل", "زمن حال أو استقبال"],
         "فعل مضارع مجهول": ["أصل", "زمن حال أو استقبال"], "فعل أمر": ["أصل", "طلب في الاستقبال"], "فعل جامد": ["أصل"],
         "مصدر": ["أصل"], "مصدر ميمي": ["أصل"], "مصدر مرة": ["أصل", "مرة"], "مصدر صناعي": ["أصل", "نسبة"],
         "اسم فاعل": ["ذات", "أصل", "فاعلية"], "اسم مفعول": ["ذات", "أصل", "مفعولية"], "صفة مشبهة": ["ذات", "أصل", "ثبوت"],
         "صيغة مبالغة": ["ذات", "أصل", "كثرة"], "اسم تفضيل": ["ذات", "أصل", "زيادة"], "اسم زمان أو مكان": ["ظرف", "أصل"],
         "اسم آلة": ["آلة", "أصل"], "اسم ذات": ["أصل"], "اسم معنى": ["أصل"], "علم": ["علم"], "علم أعجمي": ["علم"],
         "أعجمي": ["أعجمي"], "عدد": ["عدد"], "منسوب": ["ذات", "أصل", "نسبة"], "من الأسماء الستة": ["أصل"]}
EVENT = {r for r, p in PARTS.items() if "أصل" in p and (r.startswith(("فعل", "مصدر")) or "ذات" in p)}
STRUCT_LAZIM = "محدِث"     # الحدثُ يلزمه محدِثٌ ذهنًا (معلن)


def sealed_lines(rel):
    raw = open(C + rel, "rb").read()
    raw = gzip.decompress(raw) if rel.endswith(".gz") else raw
    SEAL[rel] = hashlib.sha256(raw).hexdigest()
    return raw.decode("utf-8").splitlines()


def norm(s):
    s = re.sub("[\u064b-\u0652\u0670\u0640]", "", s)
    for a, b in (("آ", "ءا"), ("أ", "ء"), ("إ", "ء"), ("ؤ", "ء"), ("ئ", "ء"), ("ٱ", "ا"), ("ى", "ي")):
        s = s.replace(a, b)
    return s


def rasm_pattern(sk, root):          # أقلُّ محاذاةٍ مرتّبة للجذر في الهيكل: أصلٌ، معتلٌّ يظهر ا/و/ي/ء، محذوف، أو مثلان مطويّان
    best = []

    def go(i, j, acc, cost):
        if i == len(root):
            best.append((cost, tuple(acc + [("F", c) for c in sk[j:]])))
            return
        for k in range(j, len(sk)):
            pre = [("F", c) for c in sk[j:k]]
            if sk[k] == root[i]:
                go(i + 1, k + 1, acc + pre + [("R", i)], cost)
                if i + 1 < len(root) and root[i + 1] == root[i]:
                    go(i + 2, k + 1, acc + pre + [("G", i)], (cost[0], cost[1], cost[2] + 1))
            elif root[i] in WEAKL and sk[k] in "اويء":
                go(i + 1, k + 1, acc + pre + [("W", i, sk[k])], (cost[0], cost[1] + 1, cost[2]))
        if root[i] in WEAKL:
            go(i + 1, j, acc + [("D", i)], (cost[0] + 1, cost[1], cost[2]))

    go(0, 0, [], (0, 0, 0))
    if not best:
        return None
    m = min(c for c, _ in best)
    return min(p for c, p in best if c == m)


PREF = ["", "و", "ف", "ب", "ل", "ك", "ال", "وال", "فال", "بال", "كال", "لل", "ولل", "فلل", "س", "وس", "فس"]
SUF = ["", "ة", "ات", "ون", "ين", "ان", "ا", "ي", "ت", "تم", "تن", "تما", "نا", "وا", "ن", "ه", "ها", "هم", "هن",
       "هما", "ك", "كم", "كن", "كما", "ني"]                      # جردٌ معلنٌ مغلق من وحدات 2c (v5)


def roles_of(sk, root, tab):         # ليفُ الأدوار على كلّ تقطيعٍ (سابقة، جذع، لاحقة) يشهد جذعُه قالبًا مرصودًا
    roles, segs = set(), []
    for pre in PREF:
        if not sk.startswith(pre):
            continue
        for suf in SUF:
            if suf and not sk.endswith(suf):
                continue
            stem = sk[len(pre):len(sk) - len(suf)] if suf else sk[len(pre):]
            if len(stem) < 2:
                continue
            p = rasm_pattern(stem, root)
            if p and p in tab:
                roles |= set(tab[p]); segs.append((pre, p, suf))
    return sorted(roles), segs


def quran_roles():                    # (هيكلُ الجذع، الجذر، الدور، الآية) من MASAQ مع جذر QAC بالموضع
    roots = {}
    for ln in gzip.decompress(open(T.QAC, "rb").read()).decode("utf-8").splitlines():
        p = ln.split("\t")
        if len(p) == 4 and p[0].startswith("(") and "STEM|" in p[3]:
            m = re.search(r"ROOT:([^|]+)", p[3])
            if m:
                s, a, w, _ = map(int, p[0].strip("()").split(":"))
                roots[(s, a, w)] = "".join(T.BW[x] if T.BW[x] not in "ٱ" else "ا" for x in m.group(1) if x in T.BW).replace("ا", "ء")
    rd = csv.reader(open(C + "MASAQ.csv", encoding="utf-8-sig"))
    h = next(rd); ix = {k: i for i, k in enumerate(h)}
    out = []
    for r in rd:
        if len(r) < len(h) or r[ix["Morph_type"]] != "Stem" or r[ix["Morph_tag"]] not in ROLE:
            continue
        key = (int(r[ix["Sura_No"]]), int(r[ix["Verse_No"]]), int(r[ix["Column5"]]))
        if key in roots:
            out.append((norm(r[ix["Segmented_Word"]]), roots[key], ROLE[r[ix["Morph_tag"]]], key[1]))
    return out


def role_table(rows):
    tab = defaultdict(Counter)
    for sk, root, role, _ in rows:
        p = rasm_pattern(sk, root)
        if p:
            tab[p][role] += 1
    return tab


def measure_role_table(rows):         # على آياتٍ محجوبةٍ رقمُها ≡ 0 (mod 5)
    tab = role_table([x for x in rows if x[3] % 5])
    st = Counter()
    for sk, root, role, a in rows:
        if a % 5:
            continue
        st["n"] += 1
        p = rasm_pattern(sk, root)
        roles = set(tab.get(p, {})) if p else set()
        if not roles:
            st["unseen"] += 1
            continue
        st["contains"] += role in roles
        st["unique_right"] += roles == {role}
        st["event_right"] += (role in EVENT) == any(x in EVENT for x in roles) and all((x in EVENT) == (role in EVENT) for x in roles)
    return dict(st)


def main():
    sh = [l.split("\t") for l in sealed_lines("naql/shuhud.tsv.gz")]
    usul = {r[0]: r for r in (l.split("\t") for l in sealed_lines("naql/usul.tsv"))}
    haml = defaultdict(list)
    for r in (l.split("\t") for l in sealed_lines("naql/lawazim.tsv")):
        if r[2] == "haml":
            for w in r[4].split():
                w = norm(w)
                haml[(r[0], w[2:] if w.startswith("ال") else w)].append(int(r[3]))
    memb = {r[0]: r[1].split() for r in (l.split("\t") for l in sealed_lines("mukhassas/membership.tsv"))}
    nodes = {r[0]: r for r in (l.split("\t") for l in sealed_lines("mukhassas/nodes.tsv")[1:])}
    qrows = quran_roles()
    held = measure_role_table(qrows)
    tab = role_table(qrows)
    # الجذورُ المرخَّصة جبريًّا
    by_root = defaultdict(list)
    for r in sh:
        by_root[r[0]].append(r[1])
    licensed = {}
    for root, sks in by_root.items():
        ok_letters = all(c in CARR for c in root)
        licensed[root] = ok_letters and any(H.fiber(s)[0] > 0 for s in sks[:50])
    st, debts, role_hist, sample = Counter(), Counter(), Counter(), []
    out = gzip.open("dalala.tsv.gz", "wt", encoding="utf-8")
    out.write("root\tword\tdictionaries\tasl_hukm\tasl_n\tpattern\troles\tmutabaqa\ttadammun\tiltizam\tsulala\n")
    for root, sk, codes, *_ in sh:
        st["words"] += 1
        if not licensed[root]:
            debts["جذرٌ غيرُ مرخَّص"] += 1
            continue
        st["root_licensed"] += 1
        u = usul.get(root)
        hukm, n_asl = (u[1], int(u[2])) if u else ("—", 0)
        w = sk[2:] if sk.startswith("ال") and len(sk) > 4 else sk
        roles, segs = roles_of(sk, root, tab)
        p = segs[0][1] if segs else rasm_pattern(w, root)
        st["segmented"] += bool(segs) and any(a or b for a, _, b in segs)
        if not roles:
            debts["قالبٌ غيرُ مرصود"] += 1
        asl_atoms = [f"أصل{j}" for j in range(1, n_asl + 1)] if n_asl else []
        if not asl_atoms:
            debts["لا أصلَ مقيسًا (" + hukm + ")"] += 1
        # المطابقةُ ليفٌ على (أصل × دور)؛ والعدُّ بالتحاليل المرخَّصة لا بالأقوال
        analyses = []
        for role in roles:
            parts = PARTS[role]
            if "أصل" in parts and not asl_atoms:
                continue
            for a in (asl_atoms if "أصل" in parts else [None]):
                analyses.append([a if x == "أصل" else x for x in parts])
        if not analyses:
            st["no_mutabaqa"] += 1
            continue
        st["mutabaqa"] += 1
        st["mutabaqa_unique"] += len(analyses) == 1
        st["tadammun"] += any(len(m) >= 2 for m in analyses)
        dep = haml.get((root, w), []) or haml.get((root, sk), [])
        lz_struct = any(r in EVENT for r in roles)
        st["iltizam_deposit"] += bool(dep)
        st["iltizam_struct"] += lz_struct
        st["iltizam_any"] += bool(dep) or lz_struct
        sul = [nodes[x][3] + " › " + nodes[x][4] for x in memb.get(root, []) if x in nodes]
        st["sulala"] += bool(sul)
        for r in roles:
            role_hist[r] += 1
        out.write("\t".join([root, sk, codes, hukm, str(n_asl), "".join(x[0] + str(x[1]) if x[0] in "RWDG" else x[1]
                                                                          for x in p) if p else "",
                             "|".join(roles), ";".join("+".join(m) for m in analyses[:8]),
                             str(max(len(m) for m in analyses)), ";".join([f"حمل:{x}" for x in dep] + ([STRUCT_LAZIM] if lz_struct else [])),
                             str(len(sul))]) + "\n")
        if len(sample) < 12 and len(analyses) <= 3 and dep:
            sample.append([root, sk, roles, analyses, dep, sul[:2]])
    out.close()
    q = Counter()                                         # المصحف: الدورُ مشهودٌ بوسم MASAQ، لا ليفَ قالب
    for sk, root, role, _ in qrows:
        q["stems"] += 1
        u = usul.get(root)
        n_asl = int(u[2]) if u else 0
        parts = PARTS[role]
        if "أصل" in parts and not n_asl:
            q["no_asl"] += 1
            continue
        q["mutabaqa"] += 1
        q["mutabaqa_unique"] += "أصل" not in parts or n_asl == 1
        q["tadammun"] += len(parts) >= 2
        q["iltizam_struct"] += role in EVENT
        q["iltizam_deposit"] += bool(haml.get((root, sk)))
    res = {"seals": SEAL, "quran": dict(q), "words": st["words"], "roots": len(by_root), "roots_licensed": sum(licensed.values()),
           "stat": dict(st), "debts": dict(debts), "role_table_patterns": len(tab), "role_table_heldout": held,
           "role_hist": dict(role_hist.most_common()), "sample": sample}
    json.dump(res, open("dalala.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps({k: res[k] for k in ("quran", "words", "roots", "roots_licensed", "stat", "debts", "role_table_patterns",
                                          "role_table_heldout")}, ensure_ascii=False))


if __name__ == "__main__":
    main()
