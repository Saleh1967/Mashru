"""قياسُ الجنس بالمدخل على معجم لين الإنجليزيّ، بالتسجيل المسبق `PREREG_lane.md` (المفاتيح والمقياس وقاعدة الحكم)."""
from __future__ import annotations

import glob
import gzip
import json
import math
import re
import sys
from collections import Counter, defaultdict

sys.path.insert(0, "/home/claude/awzan12")
import madakhil as K  # noqa: E402

LANE = "/home/claude/saleh1967/alghanem/corpora/lane/tei/*.xml.gz"
KW = {
    "الكتاب الغنم": "sheep ewe ewes goat goats lamb lambs ram rams kid kids",
    "كتاب الأنواء": "star stars asterism constellation pleiades rain rains",
    "كتاب الإبل": "camel camels she-camel she-camels he-camel",
    "كتاب الحشرات": "insect insects reptile reptiles serpent serpents snake snakes ant ants louse lice scorpion scorpions "
                    "worm worms locust locusts beetle beetles flea fleas gnat gnats spider",
    "كتاب الدهور والأزمنة والأهوية والرياح": "time times period day days night nights month months year years season "
                                             "seasons wind winds morning evening dawn hour",
    "كتاب السباع": "beast_of_prey beasts_of_prey lion lions wolf wolves dog dogs bitch hyena leopard fox panther",
    "كتاب السلاح": "weapon weapons sword swords spear spears lance bow bows arrow arrows shield coat_of_mail armour armor",
    "كتاب الطعام": "food bread meat broth flour milk honey fat butter dish cooked",
    "كتاب الطير": "bird birds fowl eagle hawk falcon pigeon pigeons dove crow raven",
    "كتاب الغرائز": "natural_disposition disposition nature temper character innate",
    "كتاب اللباس": "garment garments cloth clothes clothing robe turban veil shirt mantle wrapper",
    "كتاب النخل": "palm palm-tree palm-trees palms dates raceme spadix",
    "كتاب النساء": "woman women wife wives female",
    "كتاب خلق الإنسان": "man men human mankind body head belly bone bones skin flesh hair eye eyes mouth tooth teeth hand "
                        "foot finger pregnant birth",
}
RX = {b: re.compile(r"\b(?:" + "|".join(re.escape(k.replace("_", " ")) for k in v.split()) + r")\b") for b, v in KW.items()}
HAMZA = str.maketrans({"أ": "ء", "إ": "ء", "ؤ": "ء", "ئ": "ء", "ا": "ء", "آ": "ء", "ى": "ي"})


def lane_key(head: str) -> str | None:
    h = re.sub(r"[^ء-ي]", "", head).translate(HAMZA)
    if len(h) == 2:
        h += h[1]
    return h if len(h) == 3 else None


def lane_texts() -> dict[str, str]:
    """جذرٌ ← نصُّ مادّته الإنجليزيّ بحروفٍ صغيرة."""
    out: dict[str, list[str]] = defaultdict(list)
    for f in sorted(glob.glob(LANE)):
        x = gzip.open(f, "rt", encoding="utf-8").read()
        for blk in x.split('<div2 type="root"')[1:]:
            m = re.search(r'<head><foreign lang="ar">([^<]+)</foreign></head>', blk)
            if not m:
                continue
            k = lane_key(m.group(1))
            if not k:
                continue
            t = re.sub(r"<foreign[^>]*>.*?</foreign>|<orth[^>]*>.*?</orth>", " ", blk, flags=re.S)
            t = re.sub(r"<[^>]+>", " ", t)
            out[k].append(re.sub(r"\s+", " ", t).lower())
    return {k: " ".join(v) for k, v in out.items()}


def wilson(k: int, n: int) -> tuple[float, float]:
    if not n:
        return (0.0, 0.0)
    z, p = 1.96, k / n
    c = (p + z * z / (2 * n)) / (1 + z * z / n)
    h = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / (1 + z * z / n)
    return (round(100 * (c - h), 2), round(100 * (c + h), 2))


def measure(M: dict[str, object], book: dict[int, str], L: dict[str, str], hit) -> dict[str, object]:
    pairs, per_book = [], Counter()
    for r, ns in M.items():
        if r not in L:
            continue
        nodes = list(ns)
        cnt = Counter(book[n] for n in nodes if book[n] in KW)
        for b in cnt:
            pairs.append((r, b))
            per_book[b] += 1
    k = sum(hit[(r, b)] for r, b in pairs)
    n = len(pairs)
    base = {b: sum(1 for t in L.values() if RX[b].search(t)) / len(L) for b in KW}
    exp = sum(per_book[b] * base[b] for b in per_book) / n
    top_k = top_n = 0
    for r, ns in M.items():
        if r not in L:
            continue
        cnt = Counter(book[n] for n in list(ns) if book[n] in KW)
        if not cnt:
            continue
        b = sorted(cnt.items(), key=lambda kv: (-kv[1], kv[0]))[0][0]
        top_n += 1
        top_k += hit[(r, b)]
    return {"roots": len({r for r, _ in pairs}), "pairs": n, "hits": k, "precision": round(100 * k / n, 2),
            "wilson95": wilson(k, n), "expected_by_chance": round(100 * exp, 2), "lift": round(k / n / exp, 3),
            "top1": {"roots": top_n, "precision": round(100 * top_k / top_n, 2), "wilson95": wilson(top_k, top_n)},
            "pairs_by_book": dict(per_book.most_common())}


def main():
    ns, d, kinds = K.build()
    book = {nd["id"]: nd["book"] for nd in ns}
    L = lane_texts()
    hit = defaultdict(bool)
    for r, t in L.items():
        for b, rx in RX.items():
            hit[(r, b)] = bool(rx.search(t))
    occ = K.occurrence()
    res = {"lane_roots": len(L), "lane_roots_in_membership": len(set(L) & set(occ)),
           "base_rate_by_book": {b: round(100 * sum(1 for t in L.values() if RX[b].search(t)) / len(L), 2) for b in KW},
           "occurrence": measure(occ, book, L, hit),
           "jins": measure(K.jins_of(kinds), book, L, hit),
           "madkhal_only": measure(K.jins_of(kinds, ("madkhal",)), book, L, hit)}
    json.dump(res, open("lane_ajnas.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps(res, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
