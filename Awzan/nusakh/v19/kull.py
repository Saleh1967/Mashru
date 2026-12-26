"""كلُّ لفظٍ مكتوب (`PREREG_v18.md`): مطابقةُ مرآة Lean، وقياسُ المودَعات بأصناف الحكم.

* **`radd`**: مرآةُ `AwzanKull.radd`، ويطابقها `mutabaqa` بـ`#eval`.
* **`mawt`**: موضعُ موت القراءات كلّها لليفٍ مقروءٍ لا قراءةَ مرخّصة له. وهو أوّلُ موضعٍ لا يبقى بعده حيّ، أو «النهاية»
  إن بقيت حيّةً ولم تختم واحدةٌ بالوقف.
* **`mawadi`**: كلماتُ المودَعات الخمسة: المصحفُ المختوم (أُضيف بعد التسجيل المسبق بحكم م6)، وQAC (من Buckwalter
  الموسَّع بجدول corpus.quran.com)، ولين، وAWN، والمخصّص.
"""
from __future__ import annotations

import gzip
import hashlib
import json
import os
import re
import subprocess
import sys
from collections import Counter, defaultdict

sys.path.insert(0, "/home/claude/awzan16")
import rabt116 as RB  # noqa: E402

OUT = "/home/claude/awzan19"
LEAN_DIR = "/home/claude/awzan/lean"
LEAN_BIN = "/tmp/lean-4.34.1-linux/bin/lean"
LEAN_LIB = "/tmp/lean-4.34.1-linux/lib/lean"
QAC = "/home/claude/saleh1967/alghanem/corpora/qac/quranic-corpus-morphology-0.4.txt.gz"
QAC_SHA = "a1d12923815341face765083805d2148ed2d9f5cc3f7d6665219d887675d8c46"
LANE = "/home/claude/saleh1967/alghanem/corpora/lane/lane-root-keys.tsv"
# المصحفُ المختوم (م6): `gate.api.CORPUS` وبصمتُه `gate.api.CORPUS_SHA256`، مقروءان في الجلسة
MUSHAF = "/home/claude/saleh1967/alghanem/corpora/quran-simple-enhanced.txt"
MUSHAF_SHA = "37633090743d403886b334d12dd911d1994e49767faa9f2be0f01fd48b466c5a"

TATWEEL, DAG, MADDA, WASLA = 0x640, 0x670, 0x622, 0x671
ALAMAT = {0x64E, 0x64F, 0x650, 0x64B, 0x64C, 0x64D, 0x652, 0x651, 0x670}
CAR = [0x627, 0x628, 0x62A, 0x62B, 0x62C, 0x62D, 0x62E, 0x62F, 0x630, 0x631, 0x632, 0x633, 0x634, 0x635, 0x636,
       0x637, 0x638, 0x639, 0x63A, 0x641, 0x642, 0x643, 0x644, 0x645, 0x646, 0x647, 0x648, 0x64A, 0x621]
ALPHABET = CAR + [0x623, 0x625, 0x622, 0x624, 0x626, 0x629, 0x649, WASLA]

# Buckwalter الموسَّع (corpus.quran.com/java/buckwalter.jsp، مقروءٌ في الجلسة)
BW = {"'": 0x621, ">": 0x623, "&": 0x624, "<": 0x625, "}": 0x626, "A": 0x627, "b": 0x628, "p": 0x629, "t": 0x62A,
      "v": 0x62B, "j": 0x62C, "H": 0x62D, "x": 0x62E, "d": 0x62F, "*": 0x630, "r": 0x631, "z": 0x632, "s": 0x633,
      "$": 0x634, "S": 0x635, "D": 0x636, "T": 0x637, "Z": 0x638, "E": 0x639, "g": 0x63A, "_": 0x640, "f": 0x641,
      "q": 0x642, "k": 0x643, "l": 0x644, "m": 0x645, "n": 0x646, "h": 0x647, "w": 0x648, "Y": 0x649, "y": 0x64A,
      "F": 0x64B, "N": 0x64C, "K": 0x64D, "a": 0x64E, "u": 0x64F, "i": 0x650, "~": 0x651, "o": 0x652, "^": 0x653,
      "#": 0x654, "`": 0x670, "{": 0x671, ":": 0x6DC, "@": 0x6DF, '"': 0x6E0, "[": 0x6E2, ";": 0x6E3, ",": 0x6E5,
      ".": 0x6E6, "!": 0x6E8, "-": 0x6EA, "+": 0x6EB, "%": 0x6EC, "]": 0x6ED,
      " ": 0x20}                           # مسافةٌ في صورةٍ واحدة: «إِلْ يَاسِينَ» (37:130)


def is_harf(c):
    return 0x621 <= c <= 0x64A or c == WASLA


def is_alama(c):
    return c in ALAMAT


def nuqat(s: str):
    return [ord(ch) for ch in s]


def radd(t):
    """مرآةُ `AwzanKull.radd`."""
    t2 = [c for c in t if c != TATWEEL]
    bad = next((c for c in t2 if not is_harf(c) and not is_alama(c)), None)
    if bad is not None:
        return ("ghayrMaktub", bad)
    if not t2:
        return ("farigh",)
    if is_alama(t2[0]):
        return ("alamaAwwal",)
    for ch, ms in RB.units("".join(map(chr, t2))):
        c, m = ord(ch), [ord(x) for x in ms]
        if c not in ALPHABET:
            return ("harfKharij", c)
        if c != MADDA and DAG in m:
            return ("khanjariyya", c)
    return None


def alts(t):
    a = RB.alts("".join(map(chr, t)))
    return None if a is None else [[list(o) for o in A] for A in a]


def mawt(F):
    """موضعُ موت القراءات كلّها: أوّلُ موضعٍ (من 1) لا يبقى بعده حيّ، أو 0 «النهاية»."""
    S = {0}
    for k, A in enumerate(F, 1):
        S = {q2 for q in S for u in A for q2 in [RB.I.run_raw(q, u)] if q2 != 96}
        if not S:
            return k
    return 0


# ---------- الكلمات ----------

def qac_words():
    raw = gzip.decompress(open(QAC, "rb").read())
    if hashlib.sha256(raw).hexdigest() != QAC_SHA:
        raise SystemExit("QAC_SEAL_BROKEN")
    words = defaultdict(str)
    for ln in raw.decode("utf-8").splitlines():
        if not ln or ln.startswith("#") or ln.startswith("LOCATION"):
            continue
        loc, form = ln.split("\t")[:2]
        s, a, w, _ = loc.strip("()").split(":")
        words[(int(s), int(a), int(w))] += form
    out, seen = [], set()
    for k in sorted(words):
        t = [BW[ch] for ch in words[k]]
        if tuple(t) not in seen:
            seen.add(tuple(t))
            out.append(t)
    return out


def mushaf_words():
    """صورُ المصحف المختوم كما يجمعها `gate.api`: تقسيمٌ بالمسافة، بلا رمز الطبعة `<sel>` (`is_marker`)، وفيها حرفٌ
    من ء إلى ي (`_arabic`). ولا إصلاحَ طبعة: `repair` من البوّابة لا من قارئ الأوزان."""
    raw = open(MUSHAF, "rb").read()
    if hashlib.sha256(raw).hexdigest() != MUSHAF_SHA:
        raise SystemExit("MUSHAF_SEAL_BROKEN")
    out, seen = [], set()
    for w in raw.decode("utf-8").split():
        if (len(w) > 2 and w[0] == "<" and w[-1] == ">") or not any("ء" <= c <= "ي" for c in w):
            continue
        t = nuqat(w)
        if tuple(t) not in seen:
            seen.add(tuple(t))
            out.append(t)
    return out


def lane_words():
    out, seen = [], set()
    for ln in open(LANE, encoding="utf-8"):
        t = nuqat("".join(ln.split("\t")[0].split(" ")))
        if tuple(t) not in seen:
            seen.add(tuple(t))
            out.append(t)
    return out


def awn_words():
    out, seen = [], set()
    for _, _, lafz, kind, _ in RB.awn_lemmas():
        t = nuqat(lafz)
        if tuple(t) not in seen:
            seen.add(tuple(t))
            out.append(t)
    return out


def mukhassas_words():
    out, seen = [], set()
    with gzip.open("/home/claude/awzan16/rawabit/awn_kalima/madakhil.tsv.gz", "rt", encoding="utf-8") as f:
        next(f)
        for l in f:
            t = nuqat(l.split("\t")[0])
            if tuple(t) not in seen:
                seen.add(tuple(t))
                out.append(t)
    return out


def mawadi():
    return {"mushaf": mushaf_words(), "QAC": qac_words(), "lane": lane_words(), "AWN": awn_words(),
            "mukhassas": mukhassas_words()}


def istifa():
    """كلُّ حرفٍ (ومعه الخارج عن الأبجديّة والتطويل) بكلّ علامةٍ ومزدوجها، في كلّ موضع، وحالاتُ الحدّ."""
    letters = ALPHABET + list(range(0x63B, 0x640)) + [TATWEEL]
    marks = [[]] + [[m] for m in sorted(ALAMAT)] + [[0x651, v] for v in (0x64E, 0x64F, 0x650, 0x64B, 0x64C, 0x64D)] + \
        [[0x64E, 0x651], [0x652, 0x64E], [0x670, 0x64E], [0x64E, 0x64F]]
    B = 0x628
    out = []
    for x in letters:
        for m in marks:
            u = [x] + m
            out += [u, u + [B, B], [B] + u + [B], [B, B] + u, [0x627] + u + [B], [WASLA] + u + [B]]
    out += [[], [0x64E], [0x64E, B], [0x41], [0x20], [B, 0x20, B], [0x660], [TATWEEL], [TATWEEL, B], [B, 0x653],
            [0x627, 0x644, 0x634, 0x645, 0x633], [0x671, 0x644, 0x644, 0x651, 0x64E, 0x647]]
    return out


# ---------- المطابقة ----------

def lean_eval(words, name):
    """Lean يقرأ الكلماتِ من ملفّ ويطبع بتعريفه `alts` و`radd` لكلٍّ منها (`#eval`، اختبارٌ لا برهان)."""
    data = f"{OUT}/fahs/{name}.txt"
    os.makedirs(f"{OUT}/fahs", exist_ok=True)
    with open(data, "w", encoding="utf-8") as f:
        for w in words:
            f.write(" ".join(map(str, w)) + "\n")
    path = f"{LEAN_DIR}/{name}.lean"
    with open(path, "w", encoding="utf-8") as f:
        f.write("import AwzanKull\nopen AwzanKull\n\n"
                "def main' : IO Unit := do\n"
                f"  let ls ← IO.FS.lines \"{data}\"\n"
                "  for l in ls do\n"
                "    let w := (l.splitOn \" \").filterMap String.toNat?\n"
                "    IO.println s!\"{(repr (alts w)).pretty 1000000}\"\n"
                "    IO.println s!\"{(repr (radd w)).pretty 1000000}\"\n\n#eval main'\n")
    r = subprocess.run([LEAN_BIN, path], cwd=LEAN_DIR, capture_output=True, text=True,
                       env={**os.environ, "LEAN_PATH": f"{LEAN_LIB}:{LEAN_DIR}"})
    if r.returncode != 0:
        raise SystemExit(r.stdout[:2000] + r.stderr[:2000])
    lines = r.stdout.splitlines()
    out = []
    for a, b in zip(lines[0::2], lines[1::2]):
        A = None if a == "none" else json.loads(a[len("some "):])
        m = re.match(r"some \(?AwzanKull\.Radd\.(\w+)(?: (\d+))?\)?$", b)
        R = None if b == "none" else ((m.group(1), int(m.group(2))) if m.group(2) else (m.group(1),))
        out.append((A, R))
    return out


def mutabaqa():
    sets = {"istifa": istifa(), **mawadi()}
    res = {}
    for k, ws in sets.items():
        L = lean_eval(ws, f"AwzanKullFahs_{k}")
        bad = [(w, l, (alts(w), radd(w))) for w, l in zip(ws, L) if l != (alts(w), radd(w))]
        nul = sum(1 for w, l in zip(ws, L) if (l[0] is None) != (l[1] is not None))
        res[k] = {"kalimat": len(ws), "lean": len(L), "ikhtilaf": len(bad), "radd_iff_khilaf": nul,
                  "amthila_alikhtilaf": [str(b)[:300] for b in bad[:3]]}
        print(k, res[k]["kalimat"], res[k]["lean"], res[k]["ikhtilaf"], res[k]["radd_iff_khilaf"])
    return res


# ---------- القياس ----------

def qiyas():
    res, amthila = {}, {}
    for k, ws in mawadi().items():
        c, ex = Counter(), defaultdict(list)
        for w in ws:
            r = radd(w)
            if r is not None:
                key = r[0] + (f":{r[1]:04X}" if len(r) > 1 else "")
                c["radd"] += 1
                c[key] += 1
            else:
                F = alts(w)
                n = RB.layf([[tuple(o) for o in A] for A in F])
                if n > 0:
                    key = "murakhkhas"
                else:
                    m = mawt(F)
                    key = "la_qiraa:" + ("alnihaya" if m == 0 else ("awwal" if m == 1 else ("akhir" if m == len(F) else "wasat")))
                    c["la_qiraa"] += 1
                c[key] += 1
            if len(ex[key]) < 10:
                ex[key].append("".join(map(chr, w)))
        res[k] = {"kull": len(ws), **dict(sorted(c.items()))}
        amthila[k] = dict(ex)
        print(k, res[k])
    return res, amthila


if __name__ == "__main__":
    if "--mutabaqa" in sys.argv:
        r = mutabaqa()
        json.dump(r, open(f"{OUT}/mutabaqa.json", "w"), ensure_ascii=False, indent=1)
    if "--qiyas" in sys.argv:
        r, a = qiyas()
        json.dump({"asnaf": r, "amthila": a}, open(f"{OUT}/qiyas_kull.json", "w"), ensure_ascii=False, indent=1)
