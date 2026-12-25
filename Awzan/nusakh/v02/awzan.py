#!/usr/bin/env python3
"""الأوزانُ الليفيّةُ المرخَّصة — بناءٌ وقياس (مرآةُ بايثون لـ Awzan.lean وAwzanQanun.lean).

المنهج:
  الحسّ  : البوّابةُ الرسميّة gate.api.enter (Alghanem) بقواعد الطبعة الاثنتي عشرة؛ ما عُلِّق لا يُخمَّن.
  القانون: law.json من NABT (مطابِقٌ للقانون المنسوخ في Lean: table_conforms)؛ وسياقُ الوزن صنفٌ
           من أصناف أصغر آلةٍ (54، law_minimal_states).
  الوزن  : −log₂ P، و P = P(حامل | سياق) · P(حالة | حامل، سياق)، كلٌّ بتقدير ويتن–بِل متداعٍ على سلّمٍ
           ليفيّ (سياقٌ أدقّ ← أعمّ؛ والحالةُ ← الحامل ← مجموعتُه المخرجيّة)، مقيَّدًا بما يرخّصه القانون.
  القراءة: أخفُّ مقطعٍ مرخَّصٍ فوق قاعدة الحوامل (read في Awzan.lean).
"""
from __future__ import annotations

import hashlib
import json
import math
import random
import sys
from collections import Counter, defaultdict

ALGHANEM = "/home/claude/saleh1967/alghanem"
QURAN = f"{ALGHANEM}/corpora/quran-simple-enhanced.txt"
QURAN_SHA = "37633090743d403886b334d12dd911d1994e49767faa9f2be0f01fd48b466c5a"
LAW_PATH = "/home/claude/sonaiso/nabt/src/nabt/data/law.json"
LAW_SHA = "14e32ae208ac5ed2f754e83506e72133d0962756ef0c944d12370746febddcdd"
CLASSES_PATH = "/home/claude/awzan/qanun_classes.json"  # الشهادةُ نفسُها (v1)
HARAKAT = ("\u064e", "\u064f", "\u0650", "\u0652")
# منسوخان من sonaiso/nabt@fe954f9:formal/Nabt/Law.lean (toSlgeCarrier، groups)
TO_SLGE_CARRIER = [2, 26, 18, 24, 9, 4, 6, 17, 23, 15, 19, 20, 10, 21, 12, 16, 22, 3, 5, 25, 7, 8,
                   13, 27, 14, 1, 28, 11, 0]
GROUPS = [0, 0, 0, 1, 1, 2, 2, 3, 4, 5, 5, 5, 6, 7, 8, 9, 10, 10, 10, 11, 11, 11, 12, 12, 12, 13,
          14, 14, 14]
END = 29
BOS = -1
LN2 = math.log(2.0)


def sha256(path: str) -> str:
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def group_of(c: int) -> int:
    """المجموعةُ المخرجيّة للحامل (قاعدةٌ أعمّ فوق الحامل)."""
    return GROUPS[TO_SLGE_CARRIER[c]]


# ---------------------------------------------------------------- القانون

class Law:
    """القانونُ الحتميّ بأصنافه؛ المرخَّصُ ما دخل صنفًا حيًّا."""

    def __init__(self) -> None:
        assert sha256(LAW_PATH) == LAW_SHA, "law.json differs from the pinned export"
        law = json.load(open(LAW_PATH, encoding="utf-8"))
        self.carriers = law["carriers"]
        self.T = [[e[0] for e in row] for row in law["transitions"]]
        self.FW = law["final_wasl"]
        cert = json.load(open(CLASSES_PATH))
        assert cert["law_sha256"] == LAW_SHA
        self.kappa_table = cert["cls_table"]
        self.dead_class = cert["dead_class"]
        self.n_classes = cert["classes"]
        self._cache: dict[int, tuple] = {}

    def step(self, q: int, a: int) -> int:
        return self.T[q][a]

    def kappa(self, q: int) -> int:
        return self.kappa_table[q]

    def allowed(self, q: int, a: int) -> bool:
        return self.kappa(self.T[q][a]) != self.dead_class

    def final(self, q: int) -> bool:
        return bool(self.FW[q])

    def sets(self, q: int):
        """(الحواملُ المرخَّصة مع END إن جاز الختم، وألياف كلّ حامل)."""
        if q not in self._cache:
            fibers = {}
            for c in range(29):
                vs = [v for v in range(4) if self.allowed(q, 4 * c + v)]
                if vs:
                    fibers[c] = vs
            cars = sorted(fibers) + ([END] if self.final(q) else [])
            self._cache[q] = (cars, fibers)
        return self._cache[q]

    def licensed(self, atoms) -> bool:
        q = 0
        for a in atoms:
            if not self.allowed(q, a):
                return False
            q = self.step(q, a)
        return self.final(q)


class FreeLaw(Law):
    """ضدُّ القانون: كلُّ مقطعٍ جائز، وسياقٌ واحد — لقياس ما يضيفه القانون."""

    def __init__(self) -> None:  # noqa: D401 — لا جدول
        self._cache = {}
        self.n_classes = 1
        self.dead_class = -1

    def step(self, q, a):
        return 0

    def kappa(self, q):
        return 0

    def allowed(self, q, a):
        return True

    def final(self, q):
        return True


# ---------------------------------------------------------------- المودَع والحسّ

def load_blocks():
    """الآياتُ وكتلةُ كلٍّ منها؛ والكتلةُ ما بين بسملتين (تُرصَد من نصّ الملف)."""
    raw = open(QURAN, "rb").read()
    assert hashlib.sha256(raw).hexdigest() == QURAN_SHA, "sealed Quran deposit differs"
    verses = [v for v in raw.decode("utf-8").split("\n") if v.strip()]
    basmala = verses[0]
    out, block = [], 0
    for i, v in enumerate(verses):
        if i > 0 and v.startswith(basmala):
            block += 1
            v = v[len(basmala):].strip()
        if v:
            out.append((block, v))
    return out, block + 1


def split_of(block: int) -> str:
    """مسجَّلٌ قبل القياس: الاختبار ‎b ≡ 9 (mod 10)‎، والتطوير ‎b ≡ 4‎، والباقي تدريب."""
    if block % 10 == 9:
        return "test"
    if block % 10 == 4:
        return "dev"
    return "train"


class Sense:
    """الحسّ: البوّابةُ الرسميّة `gate.api.enter` (Alghanem@9d8fa03)، كلمةً كلمة، في سياق الابتداء والاستمرار.

    رموزُ الطبعة (`<sel>`) ليست كلماتٍ فلا تُعدّ؛ والحروفُ المقطّعةُ بلا علامةٍ تُعلَّق باسمها ولا تُخمَّن.
    """

    def __init__(self, law: Law) -> None:
        sys.path.insert(0, ALGHANEM)
        from gate import api  # noqa: E402
        self.api = api
        self.g = api.gate()
        self.version = "gate.api.enter@" + api.DAL_LOCK
        self.law = law
        self.cache: dict[str, tuple] = {}

    def is_word(self, word: str) -> bool:
        return not self.api.is_marker(word)

    def read(self, word: str):
        if word not in self.cache:
            r = self.g.enter(word.encode("utf-8"))
            if isinstance(r, self.api.Certificate):
                atoms = tuple(4 * self.law.carriers.index(x[0]) + HARAKAT.index(x[1]) for x in r.atoms)
                self.cache[word] = (atoms, "READY", [])
            else:
                self.cache[word] = (None, r.status, list(r.reasons))
        return self.cache[word]


# ---------------------------------------------------------------- الأوزان

class FiberedWB:
    """ويتن–بِل متداعٍ على سلّمٍ ليفيّ، مقيَّدٌ بالمرخَّص في كلّ خطوة.

    depth: كم خانةً سابقةً يرى السياق (0، 1، 2).
    """

    def __init__(self, law: Law, depth: int) -> None:
        self.law, self.depth = law, depth
        self.car = defaultdict(Counter)
        self.fib = defaultdict(Counter)

    def car_chain(self, k, a1, a2):
        chain = [("k", k, a1, a2), ("k", k, a1), ("k", k), ("-",)]
        return chain[2 - self.depth:]

    def fib_chain(self, k, a1, a2, c):
        chain = [("k", k, a1, a2, c), ("k", k, a1, c), ("k", k, c), ("c", c), ("g", group_of(c))]
        return chain[2 - self.depth:]

    def fit(self, words) -> None:
        for atoms in words:
            q, a1, a2 = 0, BOS, BOS
            for a in atoms:
                c, v = divmod(a, 4)
                k = self.law.kappa(q)
                for ctx in self.car_chain(k, a1, a2):
                    self.car[ctx][c] += 1
                for ctx in self.fib_chain(k, a1, a2, c):
                    self.fib[ctx][v] += 1
                q, a2, a1 = self.law.step(q, a), a1, a
            k = self.law.kappa(q)
            for ctx in self.car_chain(k, a1, a2):
                self.car[ctx][END] += 1

    @staticmethod
    def wb(chain, table, support):
        """التداعي من الأعمّ إلى الأدقّ؛ والتوزيعُ على `support` وحدها، ومجموعُه 1 في كلّ مستوى."""
        p = {y: 1.0 / len(support) for y in support}
        for ctx in reversed(chain):
            cnt = table.get(ctx)
            if not cnt:
                continue
            n = sum(cnt.get(y, 0) for y in support)
            t = sum(1 for y in support if cnt.get(y, 0) > 0)
            if n == 0:
                continue
            p = {y: (cnt.get(y, 0) + t * p[y]) / (n + t) for y in support}
        return p

    def p_car(self, q, a1, a2):
        cars, _ = self.law.sets(q)
        return self.wb(self.car_chain(self.law.kappa(q), a1, a2), self.car, cars)

    def p_fib(self, q, a1, a2, c):
        _, fibers = self.law.sets(q)
        return self.wb(self.fib_chain(self.law.kappa(q), a1, a2, c), self.fib, fibers[c])

    def word_bits(self, atoms):
        """بتّاتُ الكلمة رمزًا رمزًا (حامل، حالة، ثمّ الختم)؛ None إن لم يرخّصها القانون."""
        if not self.law.licensed(atoms):
            return None
        q, a1, a2, bits = 0, BOS, BOS, []
        for a in atoms:
            c, v = divmod(a, 4)
            bits.append((-math.log2(self.p_car(q, a1, a2)[c]), -math.log2(self.p_fib(q, a1, a2, c)[v])))
            q, a2, a1 = self.law.step(q, a), a1, a
        bits.append((-math.log2(self.p_car(q, a1, a2)[END]), 0.0))
        return bits


def lse2(x: float, y: float) -> float:
    if x == -math.inf:
        return y
    if y == -math.inf:
        return x
    m = max(x, y)
    return m + math.log2(2.0 ** (x - m) + 2.0 ** (y - m))


def decode(model: FiberedWB, cs):
    """البرمجةُ الديناميكيّة على الألياف: أخفُّ مقطعٍ مرخَّص، ولوغاريتمُ المجموع، وعددُ المرخَّص.

    الحالة: (q، الخانةُ السابقة، والتي قبلها). القيمة: (log₂ مجموع P، أعلى log₂ P، أثرُ الأعلى، العدد).
    """
    law = model.law
    layer = {(0, BOS, BOS): (0.0, 0.0, (), 1)}
    for c in cs:
        nxt: dict = {}
        for (q, a1, a2), (ls, best, path, cnt) in layer.items():
            cars, fibers = law.sets(q)
            if c not in fibers:
                continue
            pc = model.p_car(q, a1, a2)[c]
            pf = model.p_fib(q, a1, a2, c)
            for v in fibers[c]:
                a = 4 * c + v
                w = math.log2(pc) + math.log2(pf[v])
                key = (law.step(q, a), a, a1)
                if key in nxt:
                    ls0, b0, p0, n0 = nxt[key]
                    cand = best + w
                    nxt[key] = (lse2(ls0, ls + w), cand if cand > b0 else b0,
                                path + (a,) if cand > b0 else p0, n0 + cnt)
                else:
                    nxt[key] = (ls + w, best + w, path + (a,), cnt)
        layer = nxt
    logz, best, best_path, count = -math.inf, -math.inf, None, 0
    for (q, a1, a2), (ls, b, path, cnt) in layer.items():
        if not law.final(q):
            continue
        pend = model.p_car(q, a1, a2)[END]
        logz = lse2(logz, ls + math.log2(pend))
        count += cnt
        if b + math.log2(pend) > best:
            best, best_path = b + math.log2(pend), path
    return best_path, logz, count


def count_licensed(law: Law, cs) -> int:
    """عددُ المقاطع المرخَّصة فوق القاعدة (لا وزن)."""
    layer = Counter({0: 1})
    for c in cs:
        nxt = Counter()
        for q, n in layer.items():
            _, fibers = law.sets(q)
            for v in fibers.get(c, []):
                nxt[law.step(q, 4 * c + v)] += n
        layer = nxt
    return sum(n for q, n in layer.items() if law.final(q))
