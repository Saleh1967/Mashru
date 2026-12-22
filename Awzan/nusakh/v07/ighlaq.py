"""إغلاقُ الفجوات بالأنماط المبرهنة، مقيسًا قبلُ وبعد على المودَعات الثلاثة.
الحسّ: البوّابةُ الرسميّة، ثمّ إصلاحُها وإسقاطُها نفسُهما خارج القاموس المختوم (مجالٌ معلنٌ بإذن المالك 2026-12-19).
الأنماط: A2 همزةُ الابتداء (ibtida_hamza)، A3 الألفُ الصامتة (alif_silent_dead). والقانونُ بقناعه، ثمّ حرًّا (rawStepF)."""
import sys, re, gzip, json, statistics
from collections import Counter
sys.path.insert(0, "/home/claude/saleh1967/alghanem"); sys.path.insert(0, "/home/claude/awzan6")
from gate import api
from gate.residue import repair, has_marks
from gate.api import project, Context
from maqtaa import QT, DEAD, FINAL, law
from istiqra_maqis import quran, tashkeela, sahihain, AR
CAR = law["carriers"]; H = "َُِْ"
TS = [2, 26, 18, 24, 9, 4, 6, 17, 23, 15, 19, 20, 10, 21, 12, 16, 22, 3, 5, 25, 7, 8, 13, 27, 14, 1, 28, 11, 0]
FS = [TS.index(i) for i in range(29)]
GR = [0, 0, 0, 1, 1, 2, 2, 3, 4, 5, 5, 5, 6, 7, 8, 9, 10, 10, 10, 11, 11, 11, 12, 12, 12, 13, 14, 14, 14]
WEAK = {2, 11, 28}
conflict = lambda k, m: GR[k] == GR[m] and k != m and k not in WEAK and m not in WEAK
MADD_S = [2, 28, 11]
g = api.gate()


def raw(q, a, cf):                                  # rawStepC بترتيب SLGE (cf=None: الحرّ)
    if q >= 96 or a >= 117: return 96
    if a == 116: return 37 if (1 <= q <= 4 or q >= 67) else (q + 32 if 6 <= q < 35 else 96)
    if a // 4 == 2 and (a % 4 < 3 or q != 1): return 96
    if a % 4 < 3:
        if q <= 4 or q == 37: return 1 + a % 4
        if 6 <= q < 35: return 1 + a % 4 if a // 4 == q - 6 else 96
        if 38 <= q < 67: return 1 + a % 4 if a // 4 == q - 38 else 96
        if q >= 67: return 96 if (cf and cf(q - 67, a // 4)) else 1 + a % 4
        return 96
    if 1 <= q <= 3: return 4 if a // 4 == MADD_S[q - 1] else 67 + a // 4
    if q == 4: return 6 + a // 4
    if q >= 67: return 35
    if 6 <= q < 35: return 36
    return 96


FINAL_WAQF = lambda q: (1 <= q <= 36) or (67 <= q < 96)
AMEND = {(TS[7], TS[2]), (TS[15], TS[2]), (TS[28], TS[25]), (TS[12], TS[4]), (TS[4], TS[12])}   # دت طت ءه شج جش
conflict7 = lambda k, m: conflict(k, m) and (k, m) not in AMEND


def law_run(cells, cf, waqf=False):
    q = 0
    for i, a in enumerate(cells):
        a2 = 4 * TS[a // 4] + a % 4
        r = raw(q, a2, cf)
        if r == 96:
            return False, (q, a2)
        q = r
    return (FINAL_WAQF(q) if waqf else (1 <= q <= 34 or 67 <= q < 96)), None


A2 = re.compile(r"^ا([\u064e\u064f\u0650])")
A2B = re.compile(r"^((?:[وفبلك][\u064e\u064f\u0650]){1,2})ا[\u064e\u064f\u0650]")
A4 = re.compile(r"^إ(?![\u064b-\u0652])")
A5 = re.compile(r"ل\u0652(?=[تثدذرزسشصضطظلن]\u0651)")


def sense(t):
    if not has_marks(t):
        return "unvocalized", None, ()
    rules = ()
    t2 = A2.sub("ء\\1", t)
    if t2 != t: rules += ("A2",)
    t3 = A2B.sub("\\1ا", t2)                       # A2b: علامةٌ على ألف وصلٍ بعد سابقة: لا تُنطق وصلًا
    if t3 != t2: rules += ("A2b",)
    t4 = A4.sub("إ\u0650", t3)                      # A4: إ بلا علامة = إِ (الهمزةُ تحت الألف مقعدُ الكسرة)
    if t4 != t3: rules += ("A4",)
    t5 = A5.sub("ل", t4)                             # A5: لامُ التعريف الساكنة قبل شمسيٍّ مشدَّد: مدغمة
    if t5 != t4: rules += ("A5",)
    t2 = t5
    r = g.enter(t2.encode())
    if isinstance(r, api.Certificate):
        cells, how = [4 * CAR.index(x[0]) + H.index(x[1]) for x in r.atoms], "gate"
    else:
        c, _ = repair(t2)
        d = project(c, Context()) if c else {"status": "REJECT", "reasons": [{"reason": "EMPTY"}]}
        if d.get("status") != "READY":
            rs = ",".join(sorted({x.get("reason", "?") for x in d.get("reasons", [])})) if d.get("reasons") else ""
            return "refused:" + d.get("status", "?") + ":" + rs, None, rules
        cells, how = [4 * CAR.index(x[0]) + H.index(x[1]) for x in d["atoms"]], "widened"
    out = []
    for a in cells:                                   # A3: ألفٌ ساكنةٌ بعد ضمّةٍ أو كسرة
        if a == 3 and out and out[-1] % 4 in (1, 2):
            rules = rules + ("A3",)
            continue
        out.append(a)
    return how, out, rules


LET = {ch: i for i, ch in enumerate(CAR)}
LET.update({x: 28 for x in "أإآؤئ"}); LET.update({"ة": 2, "ى": 0, "ٱ": 0})


def fiber(t):                                         # عددُ التشكيلات المرخَّصة للهيكل (لا تخمين: كلُّ الليف)
    cs = [LET[ch] for ch in t if ch in LET]
    cnt = {0: 1}
    for c in cs:
        nxt = Counter()
        for k, n in cnt.items():
            for s in range(4):
                k2 = QT[k][4 * c + s]
                if k2 != DEAD:
                    nxt[k2] += n
        cnt = nxt
    return sum(n for k, n in cnt.items() if FINAL[k])


def measure(label, tokens):
    st, mask_pairs, other, fib, ex, residue = Counter(), Counter(), Counter(), [], {}, []
    prev = None
    for t in tokens:
        p, prev = prev, t                             # السابقُ في المجرى كما هو (لقانون الوصل)
        if not AR.match(t):
            continue
        st["words"] += 1
        how, cells, rules = sense(t)
        for rr in set(rules):
            st["pattern:" + rr] += 1
        if cells is None:
            st[how] += 1
            residue.append([t, p, how])
            if how == "unvocalized":
                fib.append(fiber(t))
            continue
        st["mapped:" + how] += 1
        ok, death = law_run(cells, conflict)
        if ok:
            st["licensed"] += 1
            continue
        if law_run(cells, conflict, waqf=True)[0]:
            st["licensed_waqf"] += 1                  # تُغلقها نهاياتُ الوقف (waqf_finals)
            continue
        if law_run(cells, conflict7)[0] or law_run(cells, conflict7, waqf=True)[0]:
            st["licensed_amended_mask"] += 1          # تُغلقها L7 (four_laws لكلّ قناع)
        okf, _ = law_run(cells, None)
        if okf:
            q, a = death
            pair = (CAR[FS[q - 67]], CAR[FS[a // 4]])
            mask_pairs[pair] += 1
            ex.setdefault(pair, t)
            st["dead_by_mask_only"] += 1
        else:
            st["dead_other"] += 1
            other[t] += 1
            residue.append([t, p, "dead_other"])
    w = st["words"]
    lic = st["licensed"]; unv = st["unvocalized"]
    closed = lic + st["licensed_waqf"] + st["licensed_amended_mask"]
    res = {"stat": dict(st), "licensed_pct": round(100 * lic / w, 3), "closed_pct": round(100 * closed / w, 3),
           "closed_of_vocalized_pct": round(100 * closed / (w - unv - st.get("refused:DEFER:HARAKA_IS_ABSENT_AND_IS_NEVER_GUESSED", 0)), 3),
           "licensed_free_law_pct": round(100 * (lic + st["dead_by_mask_only"]) / w, 3),
           "licensed_of_vocalized_pct": round(100 * lic / (w - unv), 3) if w > unv else None,
           "mask_pairs": [[f"{a}{b}", n, ex[(a, b)]] for (a, b), n in mask_pairs.most_common()],
           "dead_other_top": other.most_common(15),
           "unvocalized_fiber": {"n": len(fib), "zero": sum(f == 0 for f in fib),
                                 "median": statistics.median(fib) if fib else None, "max": max(fib) if fib else None},
           "residue": residue}
    print(label, json.dumps({k: v for k, v in res.items() if k in ("licensed_pct", "closed_pct", "closed_of_vocalized_pct")}),
          {k: v for k, v in st.items() if not k.startswith("mapped")})
    return res


# ——— الإغلاقُ بعد القياس: يُجرَّب على البقيّة وحدَها بترتيبٍ ثابت، فالقبلُ والبعدُ على المودَع نفسه ———
import itertools
from gate.residue import repair as _repair
MARKS = set("\u064b\u064c\u064d\u064e\u064f\u0650\u0651\u0652\u0670")
VOW = "\u064e\u064f\u0650"
A7R = re.compile("ى(?=[\u064c\u064d\u064e\u064f\u0650\u0651])")
A8R = re.compile("([\u0628\u062a-\u063a\u0641-\u0648\u064a])ا(\u0651?\u064e\u0651?)")
NAMES = {"ا": "أَلِفْ", "ل": "لَامْ", "م": "مِيمْ", "ص": "صَادْ", "ر": "رَا", "ك": "كَافْ", "ه": "هَا", "ي": "يَا",
         "ع": "عَيْنْ", "ط": "طَا", "س": "سِينْ", "ح": "حَا", "ق": "قَافْ", "ن": "نُونْ"}          # معلن، غيرُ مختوم
FAWATIH = {"الم", "المص", "الر", "المر", "كهيعص", "طه", "طسم", "طس", "يس", "ص", "حم", "عسق", "ق", "ن"}


def law_ok(cells, cf=conflict):
    return law_run(cells, cf)[0] or law_run(cells, cf, waqf=True)[0]


def licensed_text(t):
    how, cells, _ = sense(t)
    return cells is not None and law_ok(cells)


def close_A6(t, prev):            # ابتداءٌ بهمزة الوصل المرسومة، لكلّ حركةٍ معًا (wasl_haraka_free)
    if t[0] not in "اٱ" or (len(t) > 1 and t[1] in MARKS):
        return None
    return "A6" if all(licensed_text("ء" + v + t[1:]) for v in VOW) else None


def wasl_chain(t, prev):          # سلسلةُ الموصول بما قبله، بلا همزة الوصل الساقطة في الدرج
    if not prev or not AR.match(prev):
        return None
    _, lc, _ = sense(prev)
    c, _ = _repair(t)
    if lc is None or not c:
        return None
    d = project(c, Context(entry="joined", left=_repair(prev)[0]))
    if d.get("status") != "READY":
        return None
    rc = [4 * CAR.index(x[0]) + H.index(x[1]) for x in d["atoms"]]
    while rc and rc[0] == 3:                      # همزةُ الوصل ساقطةٌ في الدرج
        rc = rc[1:]
    out = []
    for a in lc + rc:                             # A3 على الموصول
        if a == 3 and out and out[-1] % 4 in (1, 2):
            continue
        out.append(a)
    return out


def close_wasl(t, prev):          # وصلٌ بما قبله: سلسلةٌ واحدة (runC_append، four_laws)
    out = wasl_chain(t, prev)
    return "WASL" if out is not None and law_ok(out) else None


def close_A7(t, prev):            # ى المحرّكةُ ياء: بديلُ الألف ميت (alif_vowel_dead)
    t2 = A7R.sub("ي", t)
    return "A7" if t2 != t and licensed_text(t2) else None


A8G = re.compile("([\u0628-\u063a\u0641-\u064a])([\u064b-\u0652]*)ا(\u0651?[\u064e\u064f\u0650]\u0651?)")


def close_A8(t, prev):            # علامةٌ على ألفٍ مجرّدة: قراءتُها ميتة (alif_vowel_dead)، فبدائلُها ثلاثةٌ يحكم فيها القانون:
    m = A8G.search(t)             # (أ) لحرفٍ قبلها بلا علامة، (ب) تكرارٌ لعلامة ما قبلها، (ج) مقعدُ همزة
    if not m:
        return None
    c, cm, am = m.group(1), m.group(2), m.group(3)
    head, tail = t[:m.start()], t[m.end():]
    alts = []
    if not cm and c not in "اى":
        alts.append(head + c + am + "ا" + tail)
    vow = [x for x in am if x in VOW]
    if cm and vow and vow[0] in cm:
        alts.append(head + c + cm + "ا" + tail)
    alts.append(head + c + cm + "أ" + am + tail)
    ok = [a for a in alts if licensed_text(a) or close_A6(a, None)]
    if not ok:
        return None
    kind = "A8" if ok[0] != alts[-1] else "A8:HAMZA"
    return kind if len(ok) == 1 else f"A8:FIBER{len(ok)}"


def incomplete(t):
    pos = []
    for i, ch in enumerate(t):
        if "\u0621" <= ch <= "\u064a" and ch not in "اىآٱ":
            j, ms = i + 1, ""
            while j < len(t) and t[j] in MARKS:
                ms += t[j]; j += 1
            if ms == "":
                pos.append((i, 0))
            elif ms == "\u0651":
                pos.append((i, 1))
    return pos


def completion_fiber(t, cap=5):   # ليفُ الإكمال: كلُّ إكمالٍ مرخَّص يُعدّ، ولا يُختار
    pos = incomplete(t)
    if not pos or len(pos) > cap:
        return None
    opts = [["", *VOW, "\u0652"] if k == 0 else ["", *VOW] for _, k in pos]
    n = 0
    for combo in itertools.product(*opts):
        if not any(combo):
            continue
        s = list(t)
        for (i, k), m in sorted(zip(pos, combo), reverse=True):
            if m:
                s.insert(i + 1 + k, m)
        n += licensed_text("".join(s))
    return n


def close_fiber(t, prev):
    if re.search("ي(?=ي\u0651|ي[\u064e-\u0650]\u0651)", t):
        return None                                # ياءٌ زائدةٌ رسمًا: المقروءُ ليس إكمالًا لها
    n = completion_fiber(t)
    return f"FIBER:{n}" if n else None


CORPUS = [None]


def close_names(t, prev):         # أسماءُ الحروف المقطّعة، كلُّ اسمٍ موقوفٌ عليه (waqf_finals)
    if t not in FAWATIH or (len(t) == 1 and CORPUS[0] != "quran"):
        return None                                # الحرفُ المفردُ خارج المصحف رمزُ اختصار
    for ch in t:
        _, cells, _ = sense(NAMES[ch])
        if cells is None or not law_run(cells, conflict, waqf=True)[0]:
            return None
    return "NAMES"


ORDER = {"refused:REJECT:INITIAL_SUKUN_WITHOUT_REPAIR": (close_A6, close_wasl, close_fiber),
         "refused:REJECT:BARE_ALIF_OWN_MARK_NOT_LICENSED": (close_A7, close_A8, close_fiber),
         "refused:DEFER:TANWIN_ATTACHMENT_IS_AMBIGUOUS": (close_A7, close_fiber),
         "refused:DEFER:HARAKA_IS_ABSENT_AND_IS_NEVER_GUESSED": (close_fiber,),
         "dead_other": (close_fiber,), "unvocalized": (close_names,)}


def name_left(t, cat):
    if cat == "unvocalized":
        return "SINGLE_LETTER_SYMBOL" if len(t) == 1 else "UNVOCALIZED_ZERO_FIBER"
    if re.search("آ[\u0621-\u064a]\u0652", t):
        return "MADD_BEFORE_SUKUN(آ+ساكن)"
    if re.search("[وي]\u0652[\u0621-\u064a]\u0651", t):
        return "LIN_BEFORE_GEMINATE"
    return cat


def letter_alts(t, i, tier):
    ch = t[i]
    st = range(4)
    if ch == "آ":
        return [[4 * 28 + 0, 3]]
    if ch in "اٱ" and i == 0:
        base = [[4 * 28 + v] for v in range(3)]               # ألفُ الابتداء همزةٌ (alif_vowel_dead، ibtida_no_sukun)
    elif ch == "إ":
        base = [[4 * 28 + 2]]
    elif ch in "أؤئء":
        base = [[4 * 28 + v] for v in st]
    elif ch == "ى":
        base = [[4 * 0 + v] for v in st] + [[4 * 27 + v] for v in st]
    elif ch == "ة":
        base = [[4 * 2 + v] for v in st]
    elif ch in LET:
        base = [[4 * LET[ch] + v] for v in st]
    else:
        return None
    if tier >= 2:
        car = base[0][0] // 4
        if ch not in "اٱآى" and car not in (0, 28):
            base = base + [[4 * car + 3, 4 * car + v] for v in range(3)]      # شدّةٌ مطويّة
        if i == len(t) - 1 and ch not in "اى":
            base = base + [u + [4 * 24 + 3] for u in base if u[-1] % 4 < 3]   # تنوينٌ مطويّ
        if i == len(t) - 1 and ch == "ا" and i > 0:
            base = base + [[], [4 * 24 + 3]]                                    # ألفٌ فارقة أو مقعدُ تنوين
        if ch == "ل" and i == 1 and t[0] in "اٱ":
            base = base + [[]]                                                  # لامٌ شمسيّة تُدغم
    return base


def skeleton_alts(t, tier=1):
    t = t.replace("\u0640", "")
    out = []
    for i in range(len(t)):
        a = letter_alts(t, i, tier)
        if a is None:
            return None
        out.append(a)
    return out


def run_raw(q, u, cf=conflict):
    for a in u:
        q = raw(q, 4 * TS[a // 4] + a % 4, cf)
        if q == 96:
            return 96
    return q


def fiber_dp(alts, cf=conflict):                 # عدٌّ أماميّ؛ يطابق bwd_exact في AwzanTayy
    cnt = {0: 1}
    for A in alts:
        nxt = Counter()
        for q, n in cnt.items():
            for u in A:
                q2 = run_raw(q, u, cf)
                if q2 != 96:
                    nxt[q2] += n
        cnt = nxt
    return sum(n for q, n in cnt.items() if FINAL_WAQF(q))


def skeleton_fiber(t):
    for tier in (1, 2):
        alts = skeleton_alts(t, tier)
        if alts is None:
            return 0, 0
        n = fiber_dp(alts)
        if n:
            return n, tier
    return 0, 0


def close_residue(res):
    after, named, ex, hist = Counter(), Counter(), {}, {}
    for t, prev, cat in res["residue"]:
        how = None
        for f in ORDER.get(cat, ()):
            how = f(t, prev)
            if how:
                break
        if not how and cat == "unvocalized":
            n, tier = skeleton_fiber(t)
            if len(t.replace("\u0640", "")) == 1:
                how = None                                   # حرفٌ مفرد غيرُ فاتحة: رمزُ اختصار، لا لفظ
            elif n:
                how = f"SKELETON:{n}:{tier}"
        if how:
            kind = how.split(":")[0]
            size = int(how.split(":")[1]) if kind in ("FIBER", "SKELETON") else None
            if "FIBER" in how and kind not in ("FIBER", "SKELETON"):
                kind, size = "FIBER", int(how.split("FIBER")[1])        # بدائلُ نمطٍ مرخَّصةٌ كلُّها: ليف
            after[kind] += 1
            if size is not None:
                hist.setdefault(kind, []).append(size)
        else:
            nm = name_left(t, cat)
            named[nm] += 1
            ex.setdefault(nm, Counter())[t] += 1
    return {"closed_by": dict(after), "left_named": dict(named),
            "fiber_hist": {k: {"n": len(v), "median": statistics.median(v), "max": max(v)} for k, v in hist.items()},
            "left_examples": {k: v.most_common(6) for k, v in ex.items()}}


if __name__ == "__main__":
    out = {"quran": measure("quran", quran()), "tashkeela": measure("tashkeela", tashkeela()),
           "sahihain": measure("sahihain", sahihain())}
    for k, v in out.items():
        CORPUS[0] = k
        v["after"] = a = close_residue(v)
        w, st, cb = v["stat"]["words"], v["stat"], a["closed_by"]
        unique = (st["licensed"] + st.get("licensed_waqf", 0) + st.get("licensed_amended_mask", 0)
                  + sum(n for c, n in cb.items() if c not in ("FIBER", "SKELETON")))
        fib = cb.get("FIBER", 0) + cb.get("SKELETON", 0)
        left = sum(a["left_named"].values())
        assert unique + fib + left == w, (k, unique, fib, left, w)
        a["closed_unique"], a["closed_fiber"], a["left"] = unique, fib, left
        a["closed_unique_pct"] = round(100 * unique / w, 3)
        a["closed_with_fiber_pct"] = round(100 * (unique + fib) / w, 3)
        print(k, "after:", json.dumps({x: a[x] for x in ("closed_unique_pct", "closed_with_fiber_pct", "closed_by",
                                                          "left_named", "fiber_hist")}, ensure_ascii=False))
    json.dump(out, open("ighlaq.json", "w"), ensure_ascii=False, indent=1)
