"""القابليّةُ المشهودة على المصحف بالجنس المصحَّح: الفاعليّة والنيابة والمفعوليّة والنعت (MASAQ)، بالوقوع وبالمدخل.

**الأزواج.**

* **الفاعل ونائبُه والمفعولُ به**: صفُّ MASAQ بالدور، **اسمٌ ظاهر** (وسمُه يبدأ بـ NOUN أو ADJ أو GERUND)، وجذرُه من QAC.
  وفعلُه أقربُ فعلٍ قبله في الآية **في كلمةٍ أخرى**. فالضميرُ المتّصل (قالوا) لا يُعدّ، لأنّ جذرَ كلمته جذرُ الفعل نفسِه.
* **النعت**: صفُّ «نعت» اسمًا ظاهرًا، ومنعوتُه أقربُ اسمٍ (N في QAC) قبله في الآية.

**الحكمُ على الزوج (اسم n، معه c)** بعضويّة M (الوقوع، أو الجنسُ بالمدخل):

* **لا جنس**: ليس لـ n كتابٌ في M.
* **مشهودة**: لـ n كتابٌ B في M، و c مدخلٌ في B (أو واقعٌ فيه، في عضويّة الوقوع). وهي شهادةُ وضعٍ، لا حكمٌ بالحقيقة.
* **لا حكم**: لـ n جنس، ولا شاهدَ لـ c فيه. فالغيابُ ليس امتناعًا، ولا مجازَ بلا رخصةٍ مسمّاة مودَعة.

**ومقياسُها على لين (بعديّ، غيرُ مسجَّلٍ مسبقًا)**: كلُّ (كتابٍ شاهد B، c) حكمٌ مستقلّ، وصوابُه أن يذكر لين لجذر c مفتاحًا
من مفاتيح B. ومعه المتوقَّعُ بالمصادفة والرفع كما في `PREREG_lane.md`.
"""
from __future__ import annotations

import csv
import json
import sys
from collections import Counter, defaultdict

sys.path.insert(0, "/home/claude/awzan9")
sys.path.insert(0, "/home/claude/awzan12")
import maqam as Q9  # noqa: E402
import madakhil as K  # noqa: E402
import lane_ajnas as LA  # noqa: E402

ROLES = {"فاعل": "الفاعليّة", "نائب فاعل": "النيابة", "مفعول به": "المفعوليّة", "نعت": "النعت"}


def nominal(tag: str) -> bool:
    return tag.startswith(("NOUN", "ADJ", "GERUND"))


def pairs():
    S = Q9.segs()
    root_of, verbs, nouns = {}, defaultdict(list), defaultdict(list)
    for x in S:
        if x["stem"] and x["root"]:
            ar = "".join("ء" if Q9.T.BW[c] in "ءا" else Q9.T.BW[c] for c in x["root"] if c in Q9.T.BW)
            root_of[x["loc"][:3]] = ar
            if x["tag"] == "V":
                verbs[x["loc"][:2]].append((x["loc"][2], ar))
            elif x["tag"] == "N":
                nouns[x["loc"][:2]].append((x["loc"][2], ar))
    rd = csv.reader(open(K.C + "MASAQ.csv", encoding="utf-8-sig"))
    h = next(rd)
    ix = {k: i for i, k in enumerate(h)}
    out, skipped = [], Counter()
    for r in rd:
        if len(r) < len(h) or r[ix["Syntactic_Role"]] not in ROLES:
            continue
        rel = ROLES[r[ix["Syntactic_Role"]]]
        if not nominal(r[ix["Morph_tag"]]):
            skipped[rel + ":ضمير أو غيره"] += 1
            continue
        s, a, w = int(r[ix["Sura_No"]]), int(r[ix["Verse_No"]]), int(r[ix["Column5"]])
        n = root_of.get((s, a, w))
        pool = nouns if rel == "النعت" else verbs
        prev = [v for v in pool[(s, a)] if v[0] < w]
        if not n or not prev:
            skipped[rel + ":بلا جذر أو بلا عامل"] += 1
            continue
        c = prev[-1][1]
        out.append((rel, c, n) if rel == "النعت" else (rel, n, c))
    return out, skipped


def main():
    ns, d, kinds = K.build()
    book = {nd["id"]: nd["book"] for nd in ns}
    occ = K.occurrence()
    J = K.jins_of(kinds)
    Mk = K.jins_of(kinds, ("madkhal",))

    def books(m, r):
        return {book[n] for n in m.get(r, ()) if book[n] != "-"}
    tables = {"occurrence": (lambda r: books(occ, r), lambda r: books(occ, r)),
              "jins": (lambda r: books(J, r), lambda r: books(Mk, r))}
    L = LA.lane_texts()
    base = {b: sum(1 for t in L.values() if LA.RX[b].search(t)) / len(L) for b in LA.KW}
    P, skipped = pairs()
    res = {"pairs": dict(Counter(p[0] for p in P)), "skipped": dict(skipped)}
    for name, (G, Qb) in tables.items():
        dist = defaultdict(Counter)
        lane = defaultdict(Counter)
        for rel, n, c in P:
            g = G(n)
            if not g:
                dist[rel]["لا جنس"] += 1
                continue
            wit = g & Qb(c)
            if not wit:
                dist[rel]["لا حكم"] += 1
                continue
            dist[rel]["مشهودة"] += 1
            if c in L:
                for b in wit:                      # كلُّ كتابٍ شاهدٍ حكمٌ مستقلّ (كتاب، c)
                    if b in LA.KW:
                        lane[rel]["n"] += 1
                        lane[rel]["hit"] += bool(LA.RX[b].search(L[c]))
                        lane[rel]["exp"] += base[b]
        res[name] = {rel: {**dict(dist[rel]),
                           "lane_per_judgement": {"n": lane[rel]["n"],
                                                  "precision": round(100 * lane[rel]["hit"] / max(1, lane[rel]["n"]), 2),
                                                  "wilson95": LA.wilson(lane[rel]["hit"], lane[rel]["n"]),
                                                  "expected_by_chance": round(100 * lane[rel]["exp"] / max(1, lane[rel]["n"]), 2),
                                                  "lift": round(lane[rel]["hit"] / max(1e-9, lane[rel]["exp"]), 3)}}
                     for rel in ROLES.values()}
    json.dump(res, open("qabiliyya_q.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps(res, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
