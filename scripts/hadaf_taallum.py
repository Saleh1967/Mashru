"""هدفُ التعلّم هو الحساب: بياناتُ تدريبٍ من جدول القانون الذي أخرجه Lean (`jadawil/law.json`)، لا من رموزٍ منعزلة.

قولُ المالك في الجلسة (2026-12-27، 08:07 بتوقيت عمّان): «الضعف واضح: التمثيل الحالي يعامل القيم الرقمية والخانات كرموز منعزلة، فلا يمنح
الشبكة بنية البتات اللازمة لمقارنة السمات والخانات. … المطلوب تحليل الحد الأدنى المكتمل المتحقق بقانون واستنتاج المنطق الرياضي وجعل الحساب هو
هدف التعلم»؛ ثمّ (08:21): «… منطق رياضي هو هدف التعلم والتدريب». والتصميمُ قراءةُ البنّاء، في `hawkama/منطق_البرهان_هدفًا.md`.

**المصدرُ الواحد:** `jadawil/law.json` مخرجُ `lake exe qanunJadwal` من تعريفات `Nabt.Law` في Mashru، وهي `SLGE.Law.δ` بعينها على خلايا Mashru
(`Jisr.Intrubiya.qanun_nabt_huwa_slge`، `kulfa_nabt_huwa_slge`، `nihaya_nabt_huwa_slge`؛ decide +kernel على 97 × 117). ترتيبُ حروفه ترتيبُ NABT
الأبجديّ (`carriers`)، ويُنقل هنا إلى ترتيب خلايا Mashru (`Dal.n`: رتبةُ المخرج) بالتبديل `toSlgeCarrier` المقروء من `Nabt/Law.lean`
(تقابلٌ مبرهن: `Nabt.Law.permutation_inverse`). فلا مرآةَ بايثون للقانون هنا: الجدولُ يُقرأ ولا يُحسب.

**ما يُولَّد** (في مجلّدٍ يُعطى؛ لا يُرفع إلى المستودع إلّا `manifest.json` ببصماته):
  ١. `dhal.jsonl` — الانتقالُ الواحد: لكلّ حالةٍ q < 97 وخليّةٍ m < 116 (بترتيب Mashru): بتّاتُ الحالة (7) وبتّاتُ الخليّة (7، الأعلى أوّلًا
     كما في `Nizam.Bitat.khaliya7`) والحاملُ والحالةُ الإعرابيّة، والهدفُ: الحالةُ التالية `dhal` وكلفتُها `kulfa` وبتّا القبول بعدها
     (`Fwaqf`، `Fwasl`). 11,252 صفًّا = الجدولُ كلُّه.
  ٢. `kamil3.jsonl` — الحدُّ الأدنى المكتمل (`Dal.WiladaJadhr.kamil3`): لكلّ ثلاثيٍّ من حوامل ‎a b c < 29‎ (24,389): خلايا «يَفْعَلُ» و«فَعْلُ»
     (`yafal`، `fal`)، وبتّاتُها، والهدفان `wasl_yafal` و`wasl_fal` بتشغيل الجدول من الصفر، و`jadhr` = ربطُهما (نصُّ المبرهنة)، و`jadhr_mirat`
     من مرآة آلة الجذر `δr` (`SLGE.Root`) على `conflict` المقروء من الجدول نفسِه؛ والمولِّدُ يرفض الكتابةَ إن اختلف العمودان في صفٍّ واحد
     (المرآةُ مطابَقةٌ على المبرهنة، لا العكس).
  ٣. `kalimat.jsonl` — كلماتٌ عشوائيّة (بذرةٌ ثابتة) من خلايا Mashru بطول 1–6: خلاياها وبتّاتُها، وسلسلةُ الحالات خطوةً خطوة (`masar`)،
     والهدفان `Fwaqf` و`Fwasl` على آخرها، والوزنُ `wazn` (`SLGE.Law.wt` بـ`kulfa` من الجدول). الحسابُ لا الرمز: المسارُ هدفٌ مرحليّ.
  ٤. `jadhr_adad.jsonl` — **الحسابُ هدفًا:** لكلّ حالةٍ من آلة الجذر (0 الابتداء، و‎1..29‎ بعد حامل، و30 الميّتة) ووزنٍ متبقٍّ ‎w = 1..6‎: عددُ
     ما يُرخَّص إتمامًا من تلك الحالة بـ‎w‎ حرفًا (`Machine.C` بوزنٍ واحدٍ لكلّ حرف، على مرآة `δr`): من الابتداء 28 و756 و20430 و552078 و14918778
     و403149402 (`wilada_awwal`، `jadhr_bil_qanun`)، وهي على خمسة أصنافٍ لا على الحالات (`SLGE.Law.HisabJadhr`، `Mutakafi`): فالهدفُ عددُ
     الآلة لا إحصاءٌ على عيّنة، والتكرارُ ‎R(k+4) = 25R(k+3) + 54R(k+2) + 18R(k+1)‎ (`wilada`) لازمٌ عنه.
  ٥. `k3.json` — جبرُ الحكم الثلاثيّ: جدولا `wa` و`aw` على {P, N, U} وطبقتا البتّات (`Nizam.Phi.K3.tabaqat`)، منقولةٌ من تعريفاتها بنصّها،
     وحارسُ «لا تعارض» (قبولٌ وردٌّ معًا ممنوعان).
  ٦. `manifest.json` — الأعدادُ والبصماتُ (ومنها بصمةُ `law.json` المقروء).
التشغيل: python3 -I scripts/hadaf_taallum.py <مجلّد المخرج> [--ayyina N] [--badhra S]   ·   و`--check <مجلّد>` يعيد التوليد ويقارن البصمات.
"""
import hashlib
import json
import os
import random
import re
import sys

JADHR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LAW = os.path.join(JADHR, "jadawil", "law.json")
NABT_LAW = os.path.join(JADHR, "Nabt", "Law.lean")
LAW_SHA = "14e32ae208ac5ed2f754e83506e72133d0962756ef0c944d12370746febddcdd"   # بصمةُ law.json المسجَّلة (CLAUDE.md: «14e32ae2…»)
DEAD = 96
Q = 97
M = 116
AYYINA = 20000
BADHRA = 20261227


def sha(p):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for c in iter(lambda: f.read(1 << 20), b""):
            h.update(c)
    return h.hexdigest()


def bits(n, w):
    """بتّاتُ n على w خانةً، الأعلى أوّلًا (`Nizam.Bitat.bitat` مقلوبُ `Mawsua.ilaBits`)."""
    return [(n >> (w - 1 - i)) & 1 for i in range(w)]


def to_slge_carrier():
    """التبديلُ من ترتيب NABT الأبجديّ إلى رتبة المخرج، من `Nabt/Law.lean` بنصّه (`def toSlgeCarrier`)."""
    s = open(NABT_LAW, encoding="utf-8").read()
    m = re.search(r"def toSlgeCarrier : List Nat :=\s*\[([0-9,\s]+)\]", s)
    if not m:
        raise SystemExit("toSlgeCarrier غائبٌ عن Nabt/Law.lean")
    p = [int(x) for x in m.group(1).replace(" ", "").split(",")]
    if sorted(p) != list(range(29)):
        raise SystemExit("toSlgeCarrier ليس تبديلًا على 29")
    return p


def iqra_law():
    if sha(LAW) != LAW_SHA:
        raise SystemExit(f"بصمةُ {LAW} ليست المسجَّلة {LAW_SHA[:12]}")
    d = json.load(open(LAW, encoding="utf-8"))
    if (d["state_count"], d["alphabet_size"], d["dead_state"], d["start_state"]) != (Q, M, DEAD, 0):
        raise SystemExit("رأسُ law.json غيرُ المتوقَّع")
    perm = to_slge_carrier()
    # transitions[q][a] بترتيب NABT؛ نعيد فهرستها بترتيب Mashru: m = 4*perm[a/4] + a%4
    dhal = [[None] * M for _ in range(Q)]
    kulfa = [[None] * M for _ in range(Q)]
    for q in range(Q):
        for a in range(M):
            m = 4 * perm[a // 4] + a % 4
            dhal[q][m], kulfa[q][m] = d["transitions"][q][a]
    waqf = [bool(x) for x in d["final_waqf"]]
    wasl = [bool(x) for x in d["final_wasl"]]
    if any(None in r for r in dhal):
        raise SystemExit("التبديلُ لم يغطِّ الخلايا")
    return dhal, kulfa, waqf, wasl, d["carriers"], perm


def run(dhal, cells):
    q, masar = 0, [0]
    for m in cells:
        q = dhal[q][m]
        masar.append(q)
    return q, masar


def wazn(dhal, kulfa, cells):
    q, w = 0, 0
    for m in cells:
        w += kulfa[q][m]
        q = dhal[q][m]
    return w


def conflict_min_jadwal(dhal):
    """التجاورُ `SLGE.Law.conflict a b` مقروءًا من الجدول: بعد حاملٍ a ≠ ا (الحالة 67 + a) تُغلق الخليّةُ 4b + 0 إلى 96 إذا وفقط إذا b = ا أو
    conflict a b (`Dal.WiladaJadhr.wasl_khatwa`، الشطر الثالث). فلحاملين غيرِ الألف: conflict a b ⟺ dhal[67 + a][4b] = 96."""
    def c(a, b):
        if a == 2 or b == 2:
            return False
        return dhal[67 + a][4 * b] == DEAD
    return c


def dhal_r(conflict):
    """مرآةُ آلة الجذر `SLGE.Root.δr` بنصّها: `if 30 ≤ q ∨ 29 ≤ c ∨ c = 2 then 30 else if q = 0 then c + 1 else if conflict (q - 1) c then 30 else c + 1`."""
    def f(q, c):
        if 30 <= q or 29 <= c or c == 2:
            return 30
        if q == 0:
            return c + 1
        return 30 if conflict(q - 1, c) else c + 1
    return f


def adad_jadhr(dr, W=6):
    """`Machine.C` لآلة الجذر بوزنٍ واحدٍ لكلّ حرف: ‎C[w][q]‎ عددُ سلاسل الحروف (دون 29) بطول ‎w‎ من الحالة ‎q‎ التي تنتهي في حالةٍ مقبولة
    (‎1 ≤ q ≤ 29‎، `Mroot.F`)؛ وهو ‎Mroot.C f w q‎ لكلّ ‎f ≥ w‎ لأنّ الوزنَ واحدٌ والقبولُ عند نفاد الوزن وحده."""
    C = [[0] * 31 for _ in range(W + 1)]
    for q in range(31):
        C[0][q] = 1 if 1 <= q <= 29 else 0
    for w in range(1, W + 1):
        for q in range(31):
            C[w][q] = sum(C[w - 1][dr(q, c)] for c in range(29))
    return C


def yafal(a, b, c):
    return [4 * 11 + 0, 4 * a + 3, 4 * b + 0, 4 * c + 1]


def fal(a, b, c):
    return [4 * a + 0, 4 * b + 3, 4 * c + 1]


K3 = {"wa": {("N", x): "N" for x in "PNU"} | {(x, "N"): "N" for x in "PNU"} | {("P", "P"): "P", ("P", "U"): "U", ("U", "P"): "U", ("U", "U"): "U"},
      "aw": {("P", x): "P" for x in "PNU"} | {(x, "P"): "P" for x in "PNU"} | {("N", "N"): "N", ("N", "U"): "U", ("U", "N"): "U", ("U", "U"): "U"},
      "tabaqat": {"P": [1, 0], "N": [0, 1], "U": [0, 0]}}


def k3_json():
    for op in ("wa", "aw"):
        for (x, y), z in K3[op].items():
            tx, ty, tz = K3["tabaqat"][x], K3["tabaqat"][y], K3["tabaqat"][z]
            if op == "wa" and tz != [tx[0] & ty[0], tx[1] | ty[1]]:
                raise SystemExit("tabaqat_wa لا تطابق")
            if op == "aw" and tz != [tx[0] | ty[0], tx[1] & ty[1]]:
                raise SystemExit("tabaqat_aw لا تطابق")
    return {"qiyam": ["P", "N", "U"],
            "wa": {f"{x}{y}": z for (x, y), z in sorted(K3["wa"].items())},
            "aw": {f"{x}{y}": z for (x, y), z in sorted(K3["aw"].items())},
            "tabaqat": K3["tabaqat"],
            "la_taarud": "qabul && radd = false لكلّ قيمة (Nizam.Phi.tabaqat_la_taarud)",
            "masdar": "Nizam/Phi.lean: K3.wa، K3.aw، K3.tabaqat؛ وtabaqat_wa وtabaqat_aw مبرهنتان"}


def wallid(d, ayyina=AYYINA, badhra=BADHRA):
    os.makedirs(d, exist_ok=True)
    dhal, kulfa, waqf, wasl, carriers, perm = iqra_law()
    conflict = conflict_min_jadwal(dhal)
    dr = dhal_r(conflict)
    manifest = {"law_sha256": LAW_SHA, "tartib": "Mashru (Dal.n: 4·رتبةُ المخرج + الحالة)", "badhra": badhra, "ayyina": ayyina, "milaffat": {}}

    # ١. الانتقالُ الواحد
    p1 = os.path.join(d, "dhal.jsonl")
    n = 0
    with open(p1, "w", encoding="utf-8") as f:
        for q in range(Q):
            for m in range(M):
                t = dhal[q][m]
                f.write(json.dumps({"q": q, "q_bits": bits(q, 7), "m": m, "hamil": m // 4, "hala": m % 4, "m_bits": bits(m, 7),
                                    "dhal": t, "kulfa": kulfa[q][m], "Fwaqf": int(waqf[t]), "Fwasl": int(wasl[t])}, ensure_ascii=False) + "\n")
                n += 1
    manifest["milaffat"]["dhal.jsonl"] = {"sufuf": n}

    # ٢. الحدُّ الأدنى المكتمل
    p2 = os.path.join(d, "kamil3.jsonl")
    n = ikhtilaf = 0
    with open(p2, "w", encoding="utf-8") as f:
        for a in range(29):
            for b in range(29):
                for c in range(29):
                    y, fa = yafal(a, b, c), fal(a, b, c)
                    wy = int(wasl[run(dhal, y)[0]])
                    wf = int(wasl[run(dhal, fa)[0]])
                    qr = 0
                    for x in (a, b, c):
                        qr = dr(qr, x)
                    jm = int(1 <= qr <= 29)          # Mroot.F q = decide (1 ≤ q ∧ q ≤ 29)
                    j = int(wy and wf)               # kamil3: Mroot.F … = true ↔ Fwasl (run 0 yafal) ∧ Fwasl (run 0 fal)
                    if j != jm:
                        ikhtilaf += 1
                    f.write(json.dumps({"a": a, "b": b, "c": c, "bits": bits(a, 5) + bits(b, 5) + bits(c, 5),
                                        "yafal": y, "fal": fa, "yafal_bits": sum((bits(m, 7) for m in y), []),
                                        "fal_bits": sum((bits(m, 7) for m in fa), []),
                                        "wasl_yafal": wy, "wasl_fal": wf, "jadhr": j, "jadhr_mirat": jm}, ensure_ascii=False) + "\n")
                    n += 1
    if ikhtilaf:
        os.remove(p2)
        raise SystemExit(f"مرآةُ δr تخالف kamil3 في {ikhtilaf} صفًّا؛ لم يُكتب kamil3.jsonl")
    manifest["milaffat"]["kamil3.jsonl"] = {"sufuf": n, "ikhtilaf_mirat": 0}

    # ٣. كلماتٌ عشوائيّة بمسارها
    p3 = os.path.join(d, "kalimat.jsonl")
    rnd = random.Random(badhra)
    n = maqbul_waqf = 0
    with open(p3, "w", encoding="utf-8") as f:
        for _ in range(ayyina):
            L = rnd.randint(1, 6)
            cells = [rnd.randrange(M) for _ in range(L)]
            q, masar = run(dhal, cells)
            fw = int(waqf[q])
            maqbul_waqf += fw
            f.write(json.dumps({"khalaya": cells, "bits": sum((bits(m, 7) for m in cells), []), "masar": masar,
                                "Fwaqf": fw, "Fwasl": int(wasl[q]), "wazn": wazn(dhal, kulfa, cells)}, ensure_ascii=False) + "\n")
            n += 1
    manifest["milaffat"]["kalimat.jsonl"] = {"sufuf": n, "maqbul_waqf": maqbul_waqf}

    # ٤. الحسابُ هدفًا: عددُ الإتمام من كلّ حالةٍ من آلة الجذر
    C = adad_jadhr(dr)
    p4 = os.path.join(d, "jadhr_adad.jsonl")
    n = 0
    with open(p4, "w", encoding="utf-8") as f:
        for q in range(31):
            for w in range(1, 7):
                f.write(json.dumps({"q": q, "q_bits": bits(q, 5), "hamil_sabiq": (q - 1) if 1 <= q <= 29 else None,
                                    "w": w, "adad": C[w][q]}, ensure_ascii=False) + "\n")
                n += 1
    manifest["milaffat"]["jadhr_adad.jsonl"] = {"sufuf": n, "min_al_ibtida": [C[w][0] for w in range(1, 7)]}

    # ٥. جبرُ الحكم
    p5 = os.path.join(d, "k3.json")
    json.dump(k3_json(), open(p5, "w", encoding="utf-8"), ensure_ascii=False, indent=1)

    for name in ("dhal.jsonl", "kamil3.jsonl", "kalimat.jsonl", "jadhr_adad.jsonl", "k3.json"):
        manifest["milaffat"].setdefault(name, {})["sha256"] = sha(os.path.join(d, name))
    manifest["carriers_nabt"] = carriers
    manifest["toSlgeCarrier"] = perm
    json.dump(manifest, open(os.path.join(d, "manifest.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    return manifest


def main(argv):
    if argv and argv[0] == "--check":
        d = argv[1]
        qadim = json.load(open(os.path.join(d, "manifest.json"), encoding="utf-8"))
        import tempfile
        with tempfile.TemporaryDirectory() as t:
            jadid = wallid(t, qadim.get("ayyina", AYYINA), qadim.get("badhra", BADHRA))
        farq = [k for k in qadim["milaffat"] if qadim["milaffat"][k].get("sha256") != jadid["milaffat"].get(k, {}).get("sha256")]
        if farq or qadim["law_sha256"] != jadid["law_sha256"]:
            print("مخالف: " + ", ".join(farq))
            return 1
        print("مطابق")
        return 0
    if not argv:
        print(__doc__)
        return 2
    d = argv[0]
    ayyina = int(argv[argv.index("--ayyina") + 1]) if "--ayyina" in argv else AYYINA
    badhra = int(argv[argv.index("--badhra") + 1]) if "--badhra" in argv else BADHRA
    m = wallid(d, ayyina, badhra)
    print(json.dumps({k: v for k, v in m["milaffat"].items()}, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
