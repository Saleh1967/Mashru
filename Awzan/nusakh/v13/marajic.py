"""مراجعُ القياس المستقلّة ملفّاتٍ قابلةً للتوسّع: مجلّدٌ لكلّ مرجعٍ في `marajic/`، فيه `manifest.json` وجداولُه.

* المرجعُ الجديد مجلّدٌ جديد ببيانٍ بنوعٍ معروف (`mafatih` أو `mafahim`)، بلا تغيير شيفرة.
* والنوعُ الجديد دالّةُ قياسٍ تُسجَّل في `qiyas.MEASURES`، ومستخرِجٌ إن احتاج في `EXTRACTORS`.
* والصيغةُ مفصّلةٌ في `marajic/SCHEMA.md`.
"""
from __future__ import annotations

import csv
import glob
import hashlib
import json
import os
import re
import sys

sys.path.insert(0, "/home/claude/awzan12")
import lane_ajnas as LA12  # noqa: E402

BASE = "/home/claude/awzan13/marajic"
DIAC = re.compile(r"[\u064B-\u0652\u0670\u0640]")
HAMZA = str.maketrans({"أ": "ء", "إ": "ء", "آ": "ء", "ؤ": "ء", "ئ": "ء", "ى": "ي"})


def sha(path: str) -> str:
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def references(base: str | None = None) -> list[str]:
    base = base or BASE          # BASE وقتَ النداء لا وقتَ التعريف، فمجلّدُ مراجع آخر يُختار بتغييره
    return sorted(d for d in os.listdir(base) if os.path.isfile(f"{base}/{d}/manifest.json"))


def manifest(name: str, base: str | None = None) -> dict:
    base = base or BASE
    return json.load(open(f"{base}/{name}/manifest.json", encoding="utf-8"))


def read_tsv(path: str) -> list[dict[str, str]]:
    with open(path, encoding="utf-8") as f:
        return list(csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE))


# ----- المستخرِجات: نصُّ كلّ جذرٍ من مصدر مرجعٍ من نوع mafatih -----

def lane_tei(man: dict) -> dict[str, str]:
    return LA12.lane_texts()


EXTRACTORS = {"lane_tei": lane_tei}


# ----- AWN: تطبيعُ الجذر بقواعد PREREG_awn.md -----

def awn_norm(raw: str, known: set[str]) -> tuple[str, str]:
    """جذرُ AWN ← (جذر، «maqbul») أو («-»، سببُ الرفض)."""
    if "\ufffd" in raw:
        return "-", "talif"
    s = re.sub(r"[^\u0621-\u064A]", "", DIAC.sub("", raw)).translate(HAMZA)
    if s.startswith("ا"):
        s = "ء" + s[1:]
    if "ا" in s:
        return "-", "alif_dakhil"
    if "ة" in s:
        return "-", "ta_marbuta"
    if len(s) == 2:
        s += s[1]
    if len(s) != 3:
        return "-", "laysa_thulathi"
    if s not in known:
        return "-", "laysa_fi_almuda"
    return s, "maqbul"


def awn_rows(raw_path: str, known: set[str]) -> list[tuple[str, str, str, str, str, str]]:
    """(مفهوم، نوعُ الكلمة، لفظ، جذرُ AWN، جذر، قبول) لكلّ سطر جذر؛ والجذرُ للفظ الذي قبله في المفهوم نفسه."""
    out, cur = [], {}
    for ln in open(raw_path, encoding="utf-8", errors="replace").read().splitlines()[1:]:
        syn, typ, val = ln.split("\t")
        if typ in ("arb:lemma", "arb:lemma:brokenplural"):
            cur = {"syn": syn, "lafz": val}
        elif typ == "arb:lemma:root":
            lafz = cur.get("lafz", "-") if cur.get("syn") == syn else "-"
            j, q = awn_norm(val, known)
            out.append((syn, syn.rsplit("-", 1)[-1], lafz, val, j, q))
    return out


def build_awn(raw_path: str, known: set[str], out_dir: str = f"{BASE}/awn_arb") -> None:
    os.makedirs(out_dir, exist_ok=True)
    rows = awn_rows(raw_path, known)
    with open(f"{out_dir}/jadhr_mafhum.tsv", "w", encoding="utf-8") as f:
        f.write("mafhum\tnaw_kalima\tlafz\tjidhr_awn\tjidhr\tqubul\n")
        for r in rows:
            f.write("\t".join(x.replace("\t", " ") for x in r) + "\n")
    man = {"ism": "awn_arb", "naw": "mafahim", "wasf": "Arabic WordNet (AWN v2) من OMW: لفظٌ عربيٌّ تحت مفهومٍ من WordNet 3.0 بجذره",
           "masdar": {"url": "https://raw.githubusercontent.com/omwn/omw-data/main/wns/arb/wn-data-arb.tab",
                      "path": raw_path, "bytes": os.path.getsize(raw_path), "sha256": sha(raw_path),
                      "rukhsa": "CC BY SA 3.0", "nuzzila": "2026-12-20، بإذن المالك"},
           "tatbi": "PREREG_awn.md", "jadwal": "jadhr_mafhum.tsv", "udwiyyat": ["wuqu", "jins"],
           "prereg": "PREREG_awn.md"}
    json.dump(man, open(f"{out_dir}/manifest.json", "w"), ensure_ascii=False, indent=1)


def build_lane(out_dir: str = f"{BASE}/lane_en") -> None:
    os.makedirs(out_dir, exist_ok=True)
    with open(f"{out_dir}/mafatih.tsv", "w", encoding="utf-8") as f:
        f.write("kitab\tmiftah\n")
        for b, v in LA12.KW.items():
            for k in v.split():
                f.write(f"{b}\t{k.replace('_', ' ')}\n")
    files = sorted(glob.glob(LA12.LANE))
    man = {"ism": "lane_en", "naw": "mafatih", "wasf": "معجم لين العربيّ الإنجليزيّ: نصُّ مادّة الجذر الإنجليزيّ، ومفاتيحُ لكلّ كتاب",
           "masdar": {"path": LA12.LANE, "files": len(files),
                      "sha256_of_shas": hashlib.sha256("".join(sha(p) for p in files).encode()).hexdigest(),
                      "rukhsa": "CC BY-SA 3.0 US"},
           "mustakhrij": "lane_tei", "mafatih": "mafatih.tsv", "udwiyyat": ["wuqu", "jins", "madkhal"],
           "prereg": "PREREG_lane.md (v12)"}
    json.dump(man, open(f"{out_dir}/manifest.json", "w"), ensure_ascii=False, indent=1)


if __name__ == "__main__":
    sys.path.insert(0, "/home/claude/awzan13")
    import ajnas_io as A
    known = set(A.Muda().udwiyya("wuqu"))
    build_lane()
    build_awn("/home/claude/dl_awn/wn-data-arb.tab", known)
    from collections import Counter
    print(Counter(r["qubul"] for r in read_tsv(f"{BASE}/awn_arb/jadhr_mafhum.tsv")))
    print(references())
