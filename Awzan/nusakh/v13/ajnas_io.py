"""مودَعُ الأجناس ملفّاتٍ قابلةً للتوسّع: `ajnas/manifest.json` و`uqad.tsv` و`wuqu.tsv.gz` بصيغةٍ طويلة.

**الصيغة.**

* **`wuqu.tsv.gz`**: كلُّ سطرٍ (جذر، عقدة، نوع، عدد). وهو قائمةُ `Waqi` في `AwzanJins.lean` بتكرارها، فمبرهناتُها تصدق على
  كلّ ملفٍّ بهذه الصيغة.
* **`uqad.tsv`**: (عقدة، أبوها، كتابها، عنوانها). والأبُ أصغرُ رقمًا، شرطُ `silsila_tanaqus`.
* **`manifest.json`**: المصادرُ ببصماتها، والأنواع، **والعضويّات**. والعضويّةُ اسمٌ وقائمةُ أنواع، فعضويّةٌ جديدة سطرٌ في البيان
  بلا شيفرة، ونوعٌ جديد أسطرٌ جديدة في `wuqu` بلا تغيير صيغة.
"""
from __future__ import annotations

import gzip
import hashlib
import json
import os
import sys
from collections import defaultdict

sys.path.insert(0, "/home/claude/awzan12")
import madakhil as K  # noqa: E402
import shajara as SH  # noqa: E402

UDWIYYAT = {"wuqu": ["madkhal", "mawsuf", "sharh", "shahid", "isnad"], "jins": ["madkhal", "mawsuf"], "madkhal": ["madkhal"]}


def sha(path: str, gz: bool = False) -> str:
    b = open(path, "rb").read()
    return hashlib.sha256(gzip.decompress(b) if gz else b).hexdigest()


def build(out: str = "/home/claude/awzan13/ajnas") -> None:
    os.makedirs(out, exist_ok=True)
    ns, d, kinds = K.build()
    with gzip.open(f"{out}/wuqu.tsv.gz", "wt", encoding="utf-8") as f:
        f.write("jidhr\tuqda\tnaw\tadad\n")
        for r in sorted(kinds):
            for n in sorted(kinds[r]):
                for k in sorted(kinds[r][n]):
                    if kinds[r][n][k]:
                        f.write(f"{r}\t{n}\t{k}\t{kinds[r][n][k]}\n")
    ab = dict(SH.rows(ns))
    with open(f"{out}/uqad.tsv", "w", encoding="utf-8") as f:
        f.write("uqda\tab\tkitab\tunwan\n")
        for nd in ns:
            f.write(f"{nd['id']}\t{ab[nd['id']]}\t{nd['book']}\t{nd['title'].replace(chr(9), ' ')}\n")
    src = K.C + "mukhassas/0458IbnSidaMursi.Mukhassas.Shamela0003590-ara1.gz"
    man = {
        "ism": "ajnas-mukhassas", "nuskha": "v13", "naw_al_muda": "وضع (بقرار المالك في v10)",
        "masadir": {
            "mukhassas": {"path": src, "sha256_decompressed": sha(src, gz=True), "rukhsa": "CC BY-NC-SA 4.0، للقياس وحده"},
            "skeletons": {"path": str(K.G.SKELETONS), "sha256": sha(str(K.G.SKELETONS))},
            "muhallil": {"path": K.__file__, "sha256": sha(K.__file__)}},
        "jidhr": "RULE_M: هيكلٌ بجذرٍ واحدٍ عند ابن فارس (gen_mukhassas.read_skeletons)",
        "anwa": UDWIYYAT["wuqu"], "udwiyyat": UDWIYYAT,
        "malaffat": {"wuqu": "wuqu.tsv.gz", "uqad": "uqad.tsv"}}
    json.dump(man, open(f"{out}/manifest.json", "w"), ensure_ascii=False, indent=1)


class Muda:
    """المودَعُ محمَّلًا: العُقَد، والعضويّاتُ كما يعلنها البيان."""

    def __init__(self, path: str = "/home/claude/awzan13/ajnas"):
        self.man = json.load(open(f"{path}/manifest.json", encoding="utf-8"))
        rows = [l.rstrip("\n").split("\t") for l in open(f"{path}/{self.man['malaffat']['uqad']}", encoding="utf-8")][1:]
        self.ab = {int(r[0]): int(r[1]) for r in rows}
        self.kitab = {int(r[0]): r[2] for r in rows}
        self.unwan = {int(r[0]): r[3] for r in rows}
        self.rows = []
        with gzip.open(f"{path}/{self.man['malaffat']['wuqu']}", "rt", encoding="utf-8") as f:
            next(f)
            for l in f:
                r, n, k, c = l.rstrip("\n").split("\t")
                self.rows.append((r, int(n), k, int(c)))

    def udwiyya(self, ism: str) -> dict[str, dict[int, int]]:
        """جذرٌ ← عقدةٌ ← عددُ ألفاظه بأنواع العضويّة المعلنة."""
        anwa = set(self.man["udwiyyat"][ism])
        out: dict[str, dict[int, int]] = defaultdict(lambda: defaultdict(int))
        for r, n, k, c in self.rows:
            if k in anwa:
                out[r][n] += c
        return {r: dict(v) for r, v in out.items()}


if __name__ == "__main__":
    build()
    M = Muda()
    print({k: len(M.udwiyya(k)) for k in M.man["udwiyyat"]}, len(M.rows), "سطرًا")
