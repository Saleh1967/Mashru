"""عيّنةُ M3L (`PREREG_v16.md` أ): 40 ربطًا من ل3 بالبذرة 1318، بقاعدة M3 في v15.

لكلّ ربطٍ عقدتُه: أوّلُ عقدةٍ للفظ في `madakhil.tsv.gz` بترتيب الملفّ. ويُعرض سطرُ المدخل في العقدة، وشرحُ المفهوم الإنجليزيّ
من `data.*` في WordNet 3.0، وصيغةُ لين وجذرُها. والتعليمُ يُكتب في `yadawi_M3L.tsv` قبل النظر في M2L.
"""
from __future__ import annotations

import gzip
import random
import re
import sys

sys.path.insert(0, "/home/claude/awzan12")
import madakhil as K  # noqa: E402

OUT = "/home/claude/awzan17"
WN = "/home/claude/dl_wn_x/wordnet"
POS = {"n": "noun", "v": "verb", "a": "adj", "s": "adj", "r": "adv"}


def rows(name="rawabit.tsv.gz"):
    with gzip.open(f"{OUT}/rawabit/awn_kalima_lane/{name}", "rt", encoding="utf-8") as f:
        next(f)
        return [l.rstrip("\n").split("\t") for l in f]


def ayyina(R=None):
    R = rows() if R is None else R
    return random.Random(1318).sample([r for r in R if r[11] == "3"], 40)


def sharh_wn(syn: str) -> str:
    off, p = syn.split("-")
    with open(f"{WN}/data.{POS[p]}", "rb") as f:
        f.seek(int(off))
        ln = f.readline().decode("utf-8")
    head, gloss = ln.split(" | ", 1)
    t = head.split(" ")
    n = int(t[3], 16)
    words = [t[4 + 2 * i] for i in range(n)]
    return " ".join(words) + " | " + gloss.strip()[:160]


def main():
    S = ayyina()
    first = {}
    with gzip.open("/home/claude/awzan16/rawabit/awn_kalima/madakhil.tsv.gz", "rt", encoding="utf-8") as f:
        next(f)
        for l in f:
            tok, n, _ = l.rstrip("\n").split("\t")
            first.setdefault(tok, int(n))
    ns = {nd["id"]: nd for nd in K.nodes()}
    out = []
    for i, r in enumerate(S, 1):
        tok, st, lafz, syn, kind, root, form, jl = r[0], r[2], r[4], r[5], r[7], r[8], r[12], r[13]
        nd = ns[first[tok]]
        txt = K.text_of(nd["body"])
        m = re.search(r"(?<![\u0621-\u064a])" + re.escape(tok) + r"(?![\u0621-\u064a])", txt)
        a = max(0, (m.start() if m else 0) - 100)
        out.append(f"[{i}] مدخل «{tok}» (جذع {st}) | عقدة {nd['id']}: {nd['title']} | AWN «{lafz}» {syn} ({kind}, جذر {root})"
                   f" | لين «{form}» جذر {jl}")
        out.append("    نص: " + txt[a:a + 200].replace("\n", " "))
        out.append("    WN: " + sharh_wn(syn))
    open(f"{OUT}/M3L_ayyina.txt", "w", encoding="utf-8").write("\n".join(out) + "\n")
    print("\n".join(out))


if __name__ == "__main__":
    main()
