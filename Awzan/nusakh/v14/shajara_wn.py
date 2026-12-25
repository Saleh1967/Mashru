"""مرجعُ `shajara`: شجرةُ مفاهيم WordNet 3.0 بترقيمٍ يجعل الأبَ أصغرَ رقمًا (شرطُ `silsila_tanaqus`).

**القواعد (معلنةٌ قبل القياس).**

* **المفهوم**: كلُّ سطرٍ في `data.noun` و`data.verb` و`data.adj` و`data.adv`، ومعرّفُه `offset-pos`. والصفةُ التابعة (s) تُكتب
  `-a` كما في AWN.
* **الأب**: أوّلُ مؤشّر أبوّةٍ في السطر (`@` أو `@i`)، فالأبوّةُ المتعدّدة تُختصر إلى أوّلها. وما لا أبَ له جذرٌ أبوه 0.
* **الترقيم**: بحثٌ بالعرض من الجذور، الأسماءُ ثمّ الأفعال ثمّ الصفات ثمّ الظروف، والجذورُ والأبناءُ بترتيب الإزاحة. فكلُّ أبٍ
  يُرقَّم قبل ابنه.
* **lexname**: من `lexnames` برقم ملفّ المعجميّ في السطر.
"""
from __future__ import annotations

import hashlib
import json
import os
from collections import defaultdict, deque

POS_FILES = (("n", "data.noun"), ("v", "data.verb"), ("a", "data.adj"), ("r", "data.adv"))


def parse_line(line: str) -> dict:
    """سطرُ data.* ← المفهوم، ورقمُ ملفّه، وألفاظُه، وآباؤه بالترتيب."""
    t = line.split(" | ", 1)[0].split()
    off, lexf, ss = t[0], int(t[1]), t[2]
    w = int(t[3], 16)
    words = t[4:4 + 2 * w:2]
    i = 4 + 2 * w
    p = int(t[i])
    ptr = [t[i + 1 + 4 * k:i + 5 + 4 * k] for k in range(p)]
    pos = "a" if ss in ("a", "s") else ss
    ab = [f"{o}-{'a' if q in ('a', 's') else q}" for sym, o, q, _ in ptr if sym in ("@", "@i")]
    return {"id": f"{off}-{pos}", "lexf": lexf, "words": words, "ab": ab}


def read_wordnet(d: str) -> tuple[dict[str, dict], dict[int, str]]:
    lexn = {}
    for ln in open(f"{d}/lexnames", encoding="utf-8"):
        k, name = ln.split()[:2]
        lexn[int(k)] = name
    S = {}
    for pos, fn in POS_FILES:
        for ln in open(f"{d}/{fn}", encoding="utf-8"):
            if ln.startswith("  "):
                continue
            s = parse_line(ln)
            S[s["id"]] = s
    return S, lexn


def number(S: dict[str, dict]) -> dict[str, tuple[int, int]]:
    """المفهوم ← (رقمُه، رقمُ أبيه)، بالعرض من الجذور، فالأبُ أصغر."""
    kids: dict[str, list[str]] = defaultdict(list)
    roots = []
    order = {"n": 0, "v": 1, "a": 2, "r": 3}
    for sid, s in S.items():
        first = next((a for a in s["ab"] if a in S), None)
        if first is None:
            roots.append(sid)
        else:
            kids[first].append(sid)
    key = lambda x: (order[x.rsplit("-", 1)[1]], x)
    out: dict[str, tuple[int, int]] = {}
    q = deque((r, 0) for r in sorted(roots, key=key))
    n = 0
    while q:
        sid, ab = q.popleft()
        n += 1
        out[sid] = (n, ab)
        for c in sorted(kids[sid], key=key):
            q.append((c, n))
    return out


def build(d: str = "/home/claude/dl_wn_x/wordnet", out_dir: str = "/home/claude/awzan13/marajic/wn_shajara",
          zip_path: str = "/home/claude/dl_wn/wordnet.zip") -> dict:
    S, lexn = read_wordnet(d)
    N = number(S)
    os.makedirs(out_dir, exist_ok=True)
    with open(f"{out_dir}/shajara.tsv", "w", encoding="utf-8") as f:
        f.write("raqm\tab\tmafhum\tlexname\tlafz\n")
        for sid, (n, ab) in sorted(N.items(), key=lambda kv: kv[1][0]):
            f.write(f"{n}\t{ab}\t{sid}\t{lexn[S[sid]['lexf']]}\t{S[sid]['words'][0]}\n")
    man = {"ism": "wn_shajara", "naw": "shajara",
           "wasf": "شجرةُ مفاهيم WordNet 3.0 بالأب الأوّل، مربوطةً بالجذور العربيّة عبر awn_arb",
           "masdar": {"url": "https://raw.githubusercontent.com/nltk/nltk_data/gh-pages/packages/corpora/wordnet.zip",
                      "path": zip_path, "bytes": os.path.getsize(zip_path),
                      "sha256": hashlib.sha256(open(zip_path, "rb").read()).hexdigest(),
                      "rukhsa": "WordNet 3.0 license (Princeton University)", "nuzzila": "2026-12-20، بإذن المالك"},
           "jadwal": "shajara.tsv", "rabt": "awn_arb", "udwiyyat": ["wuqu", "jins"], "prereg": "PREREG_shajara.md",
           "qawaid": "shajara_wn.py: الأبُ أوّلُ @ أو @i، والترقيمُ بالعرض من الجذور"}
    json.dump(man, open(f"{out_dir}/manifest.json", "w"), ensure_ascii=False, indent=1)
    return {"mafahim": len(S), "murraqama": len(N), "judhur": sum(1 for v in N.values() if v[1] == 0),
            "ab_asghar": all(ab < n for n, ab in N.values())}


if __name__ == "__main__":
    print(build())
