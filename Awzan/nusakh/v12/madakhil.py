"""فصلُ مداخل «المخصّص» من شواهده وشرحه: مودَعُ الأجناس بالمدخل لا بالوقوع.

**المرجع**: «المخصّص» المختوم في Alghanem (`corpora/mukhassas/`، البصمة 936c68e0…)، بعُقَده كما يقطّعها
`tools/gen_mukhassas.py`، وبجذورها بقاعدة `RULE_M` نفسِها (هيكلٌ بجذرٍ واحدٍ عند ابن فارس). فكلُّ جذرٍ هنا جذرٌ في
`membership.tsv`، وكلُّ عقدةٍ له بالمدخل عقدةٌ له بالوقوع.

**أنواعُ اللفظ في العقدة** (القواعد معلنةٌ قبل القياس):

* **إسناد**: اسمُ المصدر اللغويّ الذي يُروى عنه (أبو عبيد، صاحب العين، ابن دريد…). قائمةٌ مغلقة من تواتر «قال X»
  و«X:» في النصّ كلّه (`ISNAD2`، `ISNAD1`). وما يلتبس منها (غيره، ثابت، يونس، النضر) لا يُعدّ إسنادًا إلّا بعد «قال» أو
  قبل «:» أو «،».
* **شاهد**:
  * ما بين قوسين أو معقوفين أو حاصرتين: الشعرُ والآيُ والمثل. إلّا قوسًا في أوّل الفقرة فيه ثلاثُ كلماتٍ فأقلّ، فهو عنوانُ
    مدخل (`(اللسان)`).
  * والآيةُ بين قوسين معكوسين بعد «تعالى» أو «التنزيل» أو «وجل» أو «قوله». فإن تلا «قوله تعالى» و«في التنزيل» و«قول الله»
    حاصرٌ فالشاهدُ ما بين الحاصرين وحده، وما بعده شرحٌ ومداخل.
  * وما بعد «وأنشد» و«قال الشاعر» و«قال الراجز» و«وقال آخر» و«قول الشاعر» و«قال» قبل اسم شاعر، و«في الحديث»،
    و«قوله تعالى» و«قول الله» و«في التنزيل»: إلى الإسناد التالي أو آخرِ الفقرة.
* **مدخل**:
  * أوّلُ لفظٍ بعد الإسناد، أو بعد «وقال» و«قال» بلا اسم، أو في أوّل العقدة، يُتخطّى إليه ما في `SKIP` (يقال، وهو، وقد…).
    وبعد «يقال» يُتخطّى المجرورُ باللام (يقال للسان المقول: المدخل المقول).
  * واللفظُ قبل « - » (شرطةُ الطبعة بين المدخل وشرحه).
  * وعنوانُ المدخل بين قوسين في أوّل الفقرة.
* **شرح**: ما سوى ذلك.

**الجنسُ بالمدخل**: الجذرُ R في العقدة N إن كان جذرَ مدخلٍ فيها. فالشاهدُ والشرحُ والإسنادُ لا تُدخل جذرًا.
"""
from __future__ import annotations

import gzip
import json
import re
import statistics
import sys
from collections import Counter, defaultdict

sys.path.insert(0, "/home/claude/saleh1967/alghanem/tools")
import gen_mukhassas as G  # noqa: E402

C = "/home/claude/saleh1967/alghanem/corpora/"

ISNAD2 = {("أبو", "عبيد"), ("صاحب", "العين"), ("ابن", "دريد"), ("ابن", "السكيت"), ("أبو", "زيد"), ("أبو", "حنيفة"),
          ("أبو", "علي"), ("أبو", "حاتم"), ("أبو", "عبيدة"), ("ابن", "الأعرابي"), ("ابن", "جني"), ("ابن", "جنى"),
          ("أبو", "عمرو"), ("أبو", "الحسن"), ("أبو", "العباس"), ("أبو", "سعيد"), ("أبو", "إسحاق"), ("أبو", "إسحق"),
          ("ابن", "قتيبة"), ("أبو", "بكر"), ("أبو", "الخطاب"), ("أبو", "صاعد"), ("أبو", "مالك"), ("غير", "واحد"),
          ("ابن", "الأنباري"), ("ابن", "كيسان"), ("صاحب", "الكتاب")}
ISNAD1 = {"أبوعبيد", "الأصمعي", "سيبويه", "الفارسي", "ثعلب", "الفراء", "الخليل", "اللحياني", "كراع", "قطرب", "الكسائي",
          "الشيباني", "الأخفش", "الزجاج", "المبرد", "السيرافي", "المتعقب"}
ISNAD1_LABS = {"غيره", "ثابت", "يونس", "النضر"}
POETS = {"الأعشى", "رؤبة", "العجاج", "الهذلي", "الراعي", "زهير", "جرير", "الفرزدق", "النابغة", "لبيد", "طرفة", "عنترة",
         "الأخطل", "الكميت", "الطرماح", "حسان", "كثير", "جميل", "الجعدي", "الحطيئة", "الشماخ", "الأسود", "المرار",
         "ذو", "امرؤ", "أبو", "ابن", "أوس", "عدي", "البعيث", "العجير", "الكميت", "الأعور"}
"""يُعدّ «قال» قبلها شاهدًا إلّا أن يكون ما بعدها إسنادًا (قال أبو عبيد: إسناد؛ قال أبو ذؤيب: شاهد)."""
SHAHID_1 = {"وأنشد", "أنشد", "وأنشدني", "أنشدني", "وأنشدنا", "أنشدنا", "وأنشده", "وينشد", "ينشد"}
SHAHID_2 = {("قال", "الشاعر"), ("وقال", "الشاعر"), ("قال", "الراجز"), ("وقال", "الراجز"), ("وقال", "آخر"),
            ("قال", "آخر"), ("قول", "الشاعر"), ("وقول", "الشاعر"), ("وفي", "الحديث"), ("في", "الحديث"),
            ("وفي", "حديث"), ("في", "حديث"), ("ومنه", "الحديث"), ("قوله", "تعالى"), ("وقوله", "تعالى"), ("قول", "الله"),
            ("وقول", "الله"), ("قال", "الله"), ("وقال", "الله"), ("وفي", "التنزيل"), ("في", "التنزيل"), ("قال", "تعالى"),
            ("ومنه", "قول"), ("ومنه", "قوله")}
QURAN_REV = {"تعالى", "التنزيل", "وجل", "قوله", "وقوله"}
QURAN_W = {"تعالى", "التنزيل", "الله"}
SKIP = {"قال", "وقال", "فقال", "يقال", "ويقال", "تقول", "وتقول", "يقولون", "ويقولون", "هو", "وهو", "هي", "وهي", "هم", "وهم",
        "هن", "وهن", "قد", "وقد", "إذا", "وإذا", "فإذا", "كذلك", "وكذلك", "ومنه", "منه", "أي", "يعني", "ومن", "من", "في",
        "وفي", "عن", "على", "إن", "وإن", "أن", "وأن", "ما", "لا", "ولا", "كل", "وكل", "بعضهم", "أيضا", "ثم", "أو", "فيه",
        "فيها", "به", "بها", "له", "لها", "ليس", "وليس", "الاسم", "والاسم", "وأما", "أما", "فأما", "وزعم", "زعم", "ذلك",
        "وذلك", "هذا", "وهذا", "التي", "الذي", "والذي", "والتي", "إنما", "وإنما", "كان", "وكان", "يكون", "ويكون", "مثل",
        "ومثله", "مثله", "نحو", "ونحوه", "عنده", "عندي", "عنه", "حكى", "وحكى", "روى", "وروى", "يروى", "ويروى", "سمعت",
        "وسمعت", "أبو", "ابن", "قيل", "وقيل"}
MAWSUF = {"امرأة", "امرءة", "رجل", "ناقة", "جمل", "بعير", "فرس", "شاة", "نعجة", "كبش", "تيس", "عنز", "كلب", "كلبة", "ثور",
          "بقرة", "موت", "يوم", "ليلة", "ليل", "أرض", "ماء", "شيء", "ريح", "سحاب", "مطر", "نخلة", "نخل", "شجرة", "شجر", "سيف",
          "رمح", "قوس", "سهم", "ثوب", "طعام", "لبن", "إبل", "غنم", "خيل", "حمار", "أتان", "ظبي", "جدي", "حية", "طائر", "نبت",
          "بلد", "مكان", "قوم", "نساء", "رجال", "عين", "رأس", "وجه", "يد", "قدر", "درع", "نار", "حجر", "جبل", "وادي", "نهر"}
"""الموصوفُ العامّ قبل صفته (امرأة فتخاء، موت ذعوط): لا يُعدّ مدخلًا، ويُعلَّم «موصوفًا»، والمدخلُ ما بعده."""
TOK = re.compile(r"[ء-ي]+|[(){}\[\]:،؛.\-]|¶")
NAME_PUNCT = {":", "،"}


def nodes():
    return G.nodes(G.source())


def text_of(body: list[str]) -> str:
    """نصُّ العقدة بفقراتها: ¶ قبل كلّ سطرٍ يبدأ بـ«# »، بلا أرقام الصفحات ولا الحركات."""
    out = []
    for ln in body:
        out.append(("¶ " + ln[2:]) if ln.startswith("# ") else ln[2:] if ln.startswith("~~") else ln)
    s = re.sub(r"ms\d+", " ", " ".join(out))
    return G.MARKS.sub("", s.replace(" - ", " - ").replace("_", " "))


def isnad_at(T: list[str], i: int) -> int:
    """عددُ ألفاظ الإسناد إن بدأ عند i، وإلّا 0."""
    w = T[i]
    nxt = T[i + 1] if i + 1 < len(T) else ""
    prv = T[i - 1] if i > 0 else ""
    if (w, nxt) in ISNAD2:
        return 2
    if w in ISNAD1:
        return 1
    if w in ISNAD1_LABS and (nxt in NAME_PUNCT or prv in ("قال", "وقال")):
        return 1
    return 0


def classify(body: list[str]) -> list[tuple[str, str]]:
    """كلُّ لفظٍ عربيٍّ في العقدة بنوعه: isnad / shahid / madkhal / mawsuf / sharh."""
    T = TOK.findall(text_of(body))
    out: list[tuple[str, str]] = []
    depth = 0                 # داخل () أو {} أو []
    rev = False               # آيةٌ بين قوسين معكوسين
    wit = False               # شاهدٌ إلى الإسناد التالي أو آخر الفقرة
    want = True               # المدخلُ التالي أوّلُ لفظ (أوّلُ العقدة)
    after_yuqal = False
    chain = False
    para_start = True
    last_word_idx = None      # موضعُ آخر لفظٍ غير شاهدٍ في out، للشرطة
    i = 0
    while i < len(T):
        w = T[i]
        if not re.match(r"[ء-ي]", w):
            chain = False
        if w == "¶":
            wit, para_start = False, True
            i += 1
            continue
        if rev and w == "(":
            rev = False
            i += 1
            continue
        if w in "({[":
            j, d = i + 1, 1
            while j < len(T) and d and j - i <= 80:
                d += T[j] in "({[" and 1 or T[j] in ")}]" and -1 or 0
                j += 1
            if d:                 # قوسٌ لا يُغلق في ثمانين لفظًا: حرفٌ شارد لا شاهد
                i += 1
                continue
            inner = [x for x in T[i + 1:j - 1] if re.match(r"[ء-ي]", x)]
            if w == "(" and para_start and 1 <= len(inner) <= 3 and depth == 0:
                out += [(x, "madkhal") for x in inner]
                i = j
                para_start = False
                continue
            out += [(x, "shahid") for x in inner]
            i = j
            para_start = False
            continue
        if w == ")":
            prv = next((x for x in reversed(T[:i]) if re.match(r"[ء-ي]", x)), "")
            if prv in QURAN_REV:
                rev = True
            i += 1
            continue
        if w in "}]":
            i += 1
            continue
        if w == "-":
            if last_word_idx is not None and out[last_word_idx][1] == "sharh":
                out[last_word_idx] = (out[last_word_idx][0], "madkhal")
            i += 1
            continue
        if not re.match(r"[ء-ي]", w):
            i += 1
            continue
        para_start = False
        if rev:
            out.append((w, "shahid"))
            i += 1
            continue
        k = isnad_at(T, i)
        if k:
            out += [(x, "isnad") for x in T[i:i + k]]
            wit, want, after_yuqal, chain = False, True, False, False
            i += k
            continue
        nxt = T[i + 1] if i + 1 < len(T) else ""
        if (w, nxt) in SHAHID_2 and (w in QURAN_W or nxt in QURAN_W) and i + 2 < len(T) and T[i + 2] in ")({":
            out += [(w, "shahid"), (nxt, "shahid")]  # «قوله تعالى) … (»: الشاهدُ ما بين الحاصرين
            i += 2
            continue
        if w in SHAHID_1 or (w, nxt) in SHAHID_2 or (w in ("قال", "وقال") and nxt in POETS and not isnad_at(T, i + 1)):
            wit, want = True, False
        if wit:
            out.append((w, "shahid"))
            i += 1
            continue
        if w in ("قال", "وقال") and not isnad_at(T, i + 1):
            want = True
        if want:
            if w in ("يقال", "ويقال"):
                after_yuqal = True
            if w in SKIP:
                out.append((w, "sharh"))
                last_word_idx = None
                i += 1
                continue
            if after_yuqal and w.startswith("ل") and len(w) > 3:
                out.append((w, "sharh"))
                after_yuqal = False
                i += 1
                continue
            bare = w[2:] if w.startswith("ال") else w
            if bare in MAWSUF or w in MAWSUF:
                out.append((w, "mawsuf"))
                after_yuqal = False
                i += 1
                continue
            out.append((w, "madkhal"))
            want, after_yuqal, chain = False, False, True
            last_word_idx = len(out) - 1
            i += 1
            continue
        if chain and w.startswith("و") and len(w) > 3 and w not in SKIP:
            out.append((w, "madkhal"))         # عطفُ مدخلٍ على مدخل: ذعوط وذاعط وزاعط
            last_word_idx = len(out) - 1
            i += 1
            continue
        chain = False
        out.append((w, "sharh"))
        last_word_idx = len(out) - 1
        i += 1
    return out


def roots_of(words, d):
    for w in words:
        r = d.get(G.fold(w))
        if r is not None and len(r) == 1:
            yield r[0]


def build():
    """جذرٌ ← عقدةٌ ← عددُ ألفاظه بكلّ نوع."""
    ns = nodes()
    d = G.read_skeletons()
    kinds = defaultdict(lambda: defaultdict(Counter))
    for nd in ns:
        for w, k in classify(nd["body"]):
            for r in roots_of([w], d):
                kinds[r][nd["id"]][k] += 1
    return ns, d, kinds


JINS = ("madkhal", "mawsuf")


def jins_of(kinds, which=JINS):
    """الجنسُ بالمدخل: الجذرُ ← العُقَدُ التي هو فيها مدخلٌ أو موصوف (أو ما في which)."""
    out = {}
    for r, v in kinds.items():
        m = {n: sum(c[k] for k in which) for n, c in v.items() if any(c[k] for k in which)}
        if m:
            out[r] = m
    return out


def occurrence():
    return {l.split("\t")[0]: [int(x) for x in l.rstrip("\n").split("\t")[1].split()]
            for l in open(C + "mukhassas/membership.tsv", encoding="utf-8")}


def main():
    ns, d, kinds = build()
    book = {nd["id"]: nd["book"] for nd in ns}
    memb = occurrence()
    jins = jins_of(kinds)
    madkhal = jins_of(kinds, ("madkhal",))
    sub = all(n in set(memb.get(r, ())) for r, c in jins.items() for n in c)
    with gzip.open("ajnas_madkhal.tsv.gz", "wt", encoding="utf-8") as f:
        f.write("jidhr\tuqda\tkitab\tmadkhal\tmawsuf\tsharh\tshahid\tisnad\n")
        for r in sorted(kinds):
            for n in sorted(kinds[r]):
                c = kinds[r][n]
                f.write(f"{r}\t{n}\t{book[n]}\t{c['madkhal']}\t{c['mawsuf']}\t{c['sharh']}\t{c['shahid']}\t{c['isnad']}\n")

    def spread(m):
        B = [len({book[n] for n in ns_ if book[n] != "-"}) for ns_ in m.values()]
        B = [b for b in B if b]
        N = [len(set(ns_)) for ns_ in m.values()]
        return {"roots": len(m), "pairs": sum(N), "books_median": statistics.median(B),
                "books_p90": sorted(B)[int(0.9 * (len(B) - 1))],
                "nodes_median": statistics.median(N), "nodes_p90": sorted(N)[int(0.9 * (len(N) - 1))]}
    tot = Counter()
    for r in kinds:
        for n in kinds[r]:
            tot.update(kinds[r][n])
    res = {"subset_of_occurrence": sub, "root_tokens_by_kind": dict(tot),
           "occurrence": spread(memb), "jins": spread(jins), "madkhal_only": spread(madkhal),
           "examples": {r: {"occurrence_nodes": len(set(memb.get(r, ()))), "jins_nodes": len(jins.get(r, {}))}
                        for r in ("قوم", "قول", "ءبو", "عين", "سكت", "زيد", "عبد", "درد", "كلب", "ءبل", "نخل", "سيف")}}
    json.dump(res, open("madakhil.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps(res, ensure_ascii=False))


if __name__ == "__main__":
    main()
