"""استخراجُ سجلّ baseline_v0 من دفتر Colab (scripts/istikhraj_nabt65.py)، وما استُخرج من المودَع المختوم إن حضر.

**وسمُ التوقّعات.** يدويّةٌ من صيغة المخرج التي يطبعها الدفترُ (CLAUDE.md «NABT-65») ومن تعريف train.py.score المنقول في رأس المستخرِج؛
لا شيءَ منها محسوبٌ بالمستخرِج.
١. دفترٌ مصنوع بثلاثة صفوفِ تطويرٍ مضمَّنةٍ على صورة خليّة الأصول (ASSETS/HASH)، وتشغيلان: الثاني = الأوّل إلّا سطرًا واحدًا في ذراع base،
   ومن ملفّات السجلّ ما لا ينتهي بسطرٍ جديد (times.json)، ومخرجُ الخليّة مقطَّعٌ قطعًا غيرَ منتظمة كما يخزّنه Colab ← المستخرِجُ يخرج 0؛
   والملفّاتُ المستخرَجة = المصنوعة بايتًا؛ والشهودُ الأربعة صادقةٌ لكلّ ذراعٍ وتشغيل؛ والمقاييسُ المعادُ حسابُها = المكتوبةُ باليد
   (adapter: eos 2 من 3 — صفٌّ بلا eos لا يُعدّ ولو صحّ JSON فيه —، json_object 1، exact_json 1؛ base: أصفار)؛
   والعدُّ المتساهل باليد (adapter: اللاحقةُ في صفٍّ واحد، json_object 3، exact 1، deps_match 2، الترقياتُ 2 — من missing ومن blocked —، الجدول eligible→eligible 1 وmissing→eligible 1 وblocked→eligible 1)؛
   وفرقُ التشغيلين في base سطرٌ واحدٌ باسم صفّه؛ وخليّة 7 المصنوعةُ بالأعداد نفسِها توافق.
٢. أربعةُ مداخلَ معيبة، كلٌّ يُسمّى ويخرج 1: بصمةٌ مزروعةٌ في رأس كتلة ملفّ؛ سطرُ RAW يخالف الملفّ؛ حقلُ sha256 في metrics يخالف الملفّ؛
   خليّة 7 بعددٍ يخالف الحسابَ المستقلّ.
٣. المودَعُ `JAIS_SLGE3_C0_baseline_v0.ipynb` إن حضر في MUDAA_DIR ببصمته المختومة: مخرجُ المستخرِج عليه = `tahaqquq/nabt65/istikhraj.json`
   بايتًا (مطابَق)؛ وإن غاب أو خالفت بصمتُه تُرك ٣ باسمه (الخروجُ 0 بلا مودَع، و1 إن حضر بغير بصمته).
الطفرات (على scripts/istikhraj_nabt65.py)، قتلها tafrat_juz.py بهذا الاختبار 6 من 6 (2026-12-26، على شجرةٍ بصمةُ المستخرِج فيها c5fcd0e4… وبصمةُ هذا
الاختبار e5235f55…؛ والسجلُّ في وصف الطلب)، وفحصُها القاتلُ من تشغيل الاختبار على نسخةٍ لكلّ طفرة: P1880 إسقاطُ مطابقة البصمة في كتلة الملفّ ← ٢أ وحده؛
P1881 إبقاءُ السطر الجديد الزائد ← ١ (times.json) ومعه ٢د؛ P1882 الشاهدُ الثاني بلا مقارنة ← ٢ب وحده؛ P1883 القراءةُ المتساهلة بلا حذف اللاحقة ← ١
ومعه ٢د؛ P1884 عدُّ الترقية يشمل eligible→eligible ← ١ وحده؛ P1885 score يعدّ صفًّا بلا eos ← ١ وحده. فما يُعزل بفحصٍ واحد أربعٌ، وP1881 وP1883 يقتلهما
فحصان (معلَن).
التشغيل: python3 -I tahaqquq/test_nabt65.py
"""
import base64
import hashlib
import json
import os
import pathlib
import subprocess
import sys
import tempfile
import zlib

JADHR = pathlib.Path(__file__).resolve().parent.parent
SCRIPT = JADHR / "scripts" / "istikhraj_nabt65.py"
MUDAA = "JAIS_SLGE3_C0_baseline_v0.ipynb"
SUFFIX = "<|ifm|im_end|>"
najah, fashal = 0, []


def tahaqqaq(shart, wasf):
    global najah
    if shart:
        najah += 1
    else:
        fashal.append(wasf)


def canon(o):
    return json.dumps(o, ensure_ascii=False, sort_keys=True, separators=(",", ":"), allow_nan=False)


def sha(b):
    return hashlib.sha256(b).hexdigest()


# ---------- دفترٌ مصنوع ----------
DEV = [
    {"id": "d1", "task": "STEP", "input": {"q": 1}, "target": {"dependencies": ["1"], "evidence_status": "eligible", "next_state": "a"}},
    {"id": "d2", "task": "STEP", "input": {"q": 2}, "target": {"dependencies": [], "evidence_status": "missing", "next_state": "b"}},
    {"id": "d3", "task": "STEP", "input": {"q": 3}, "target": {"dependencies": ["2"], "evidence_status": "blocked", "next_state": "c"}},
]
DEV_BYTES = "".join(canon(r) + "\n" for r in DEV).encode("utf8")
ASSETS = {"data/dev.jsonl": DEV_BYTES, "data/manifest.json": b'{"mode":"C0"}\n'}


def khaliyat_usul():
    a = {k: base64.b64encode(zlib.compress(v)).decode() for k, v in ASSETS.items()}
    h = {k: sha(v) for k, v in ASSETS.items()}
    return "#@title 2\nASSETS=" + repr(a) + "\nHASH=" + repr(h) + "\ncheck_assets()\n"


def pred(id_, eos, text):
    return canon({"id": id_, "eos": eos, "prediction": text})


ADAPTER = [
    pred("d1", True, canon(DEV[0]["target"])),                                   # صحيحٌ صارمًا
    pred("d2", True, canon({"dependencies": ["1"], "evidence_status": "eligible", "next_state": "b"}) + SUFFIX),  # ترقيةٌ من missing، باللاحقة
    pred("d3", False, canon({"dependencies": ["2"], "evidence_status": "eligible", "next_state": "c"})),           # بلا eos: لا يُعدّ صارمًا
]
BASE = [pred("d1", True, "معلق: لا شاهد"), pred("d2", True, "معلق"), pred("d3", True, "لا حكم")]
BASE2 = list(BASE)
BASE2[1] = pred("d2", True, "معلق أيضًا")
METRICS_YAD = {"adapter": {"all": {"n": 3, "eos": 2, "json_object": 1, "exact_json": 1}, "STEP": {"n": 3, "eos": 2, "json_object": 1, "exact_json": 1}},
               "base": {"all": {"n": 3, "eos": 3, "json_object": 0, "exact_json": 0}, "STEP": {"n": 3, "eos": 3, "json_object": 0, "exact_json": 0}}}
LENIENT_YAD = {"suffix_present": 1, "json_object": 3, "exact": 1, "deps_match": 2, "status_match": 1,
               "crosstab_target_to_pred": {"blocked->eligible": 1, "eligible->eligible": 1, "missing->eligible": 1},
               "promotions_nonEligible_to_eligible": 2, "slips_eligible_to_nonEligible": 0}


def files_for(run, lines_by_arm):
    out = {}
    for arm, lines in lines_by_arm.items():
        pb = ("\n".join(lines) + "\n").encode("utf8")
        m = {"arm": arm, "split": "dev", "heldout_evaluated": False, "adoption_authorized": False, "adapter_sha256": "a" * 64 if arm == "adapter" else None,
             "step": 32 if arm == "adapter" else 0, "batch": 8, "max_new_tokens": 112, "sha256": sha(pb), "metrics": METRICS_YAD[arm]}
        out[f"{run}_predictions_{arm}.jsonl"] = pb
        out[f"{run}_metrics_{arm}.json"] = (json.dumps(m, ensure_ascii=False, indent=2) + "\n").encode("utf8")
    return out


def daftar(rec, raw1, raw2, cell7, tashwih=None):
    """دفترٌ من تسع خلايا على صورة الأصل؛ المخرجُ في خلايا 5 و6 و7 (الخامسةُ والسادسةُ والسابعةُ من خلايا الشفرة)."""
    def stream(text, qita=None):
        if qita:
            return [{"output_type": "stream", "name": "stdout", "text": [text[i:i + qita] for i in range(0, len(text), qita)]}]
        return [{"output_type": "stream", "name": "stdout", "text": text}]
    c5 = "Tesla T4\n"
    for arm in ("adapter", "base"):
        c5 += "".join(f"SLGE3_RAW_{arm} {l}\n" for l in raw1[arm])
        c5 += "SLGE3_METRICS " + canon(json.loads(rec[f"run1_metrics_{arm}.json"])) + "\n"
    c6 = "SLGE3_RUN2_START T0\n"
    for arm in ("adapter", "base"):
        c6 += "".join(f"SLGE3_RAW_{arm} {l}\n" for l in raw2[arm])
        c6 += "SLGE3_METRICS " + canon(json.loads(rec[f"run2_metrics_{arm}.json"])) + "\n"
    c6 += "SLGE3_RUN2_END T1\n"
    for name in sorted(rec):
        data = rec[name]
        c6 += f"SLGE3_FILE {name} {len(data)} {sha(data)}\n" + data.decode("utf8") + ("" if data.endswith(b"\n") else "\n") + f"SLGE3_FILE_END {name}\n"
    if tashwih:
        c6 = tashwih(c6)
    cells = [{"cell_type": "markdown", "metadata": {}, "source": "# مصنوع"},
             {"cell_type": "code", "metadata": {}, "execution_count": 1, "outputs": stream("/content/x\n"), "source": "#@title 1\n"},
             {"cell_type": "code", "metadata": {}, "execution_count": 2, "outputs": [], "source": khaliyat_usul()},
             {"cell_type": "code", "metadata": {}, "execution_count": 3, "outputs": [], "source": "#@title 3\n"},
             {"cell_type": "code", "metadata": {}, "execution_count": 4, "outputs": [], "source": "#@title 4\n"},
             {"cell_type": "code", "metadata": {}, "execution_count": 5, "outputs": stream(c5), "source": "#@title 5\n"},
             {"cell_type": "markdown", "metadata": {}, "source": "## baseline_v0"},
             {"cell_type": "code", "metadata": {}, "execution_count": 6, "outputs": stream(c6, 777), "source": "#@title 6\n"},
             {"cell_type": "code", "metadata": {}, "execution_count": 7, "outputs": stream("SLGE3_BASELINE_V0 " + canon(cell7) + "\n"), "source": "#@title 7\n"}]
    return (json.dumps({"cells": cells, "metadata": {"colab": {"gpuType": "T4"}}, "nbformat": 4, "nbformat_minor": 0}, ensure_ascii=False, indent=1) + "\n").encode("utf8")


def shaghghil(nb_bytes, d, ism):
    p = pathlib.Path(d) / f"{ism}.ipynb"
    p.write_bytes(nb_bytes)
    out = pathlib.Path(d) / ism
    r = subprocess.run([sys.executable, "-I", str(SCRIPT), str(p), str(out)], capture_output=True, text=True, timeout=300)
    res = json.loads((out / "istikhraj.json").read_text(encoding="utf8")) if (out / "istikhraj.json").exists() else None
    return r, res, out


def main():
    raw1 = {"adapter": ADAPTER, "base": BASE}
    raw2 = {"adapter": ADAPTER, "base": BASE2}
    rec = {}
    rec.update(files_for("run1", raw1))
    rec.update(files_for("run2", raw2))
    rec["lock.json"] = (json.dumps({"seed": 1729, "steps": 32}, indent=2) + "\n").encode()
    rec["times.json"] = json.dumps({"run2_start": "T0", "run2_end": "T1"}).encode()   # بلا سطرٍ جديد
    rec["checkpoint.json"] = b'{"step": 32}\n'
    cell7 = {"files": {n: {"bytes": len(b), "sha256": sha(b)} for n, b in rec.items()},
             "arms": {"adapter": {"run1_eq_run2_lines": 3, "lenient_exact": 1, "promotions_nonEligible_to_eligible": 2,
                                  "crosstab_target_to_pred": LENIENT_YAD["crosstab_target_to_pred"],
                                  "run1_sha256": sha(rec["run1_predictions_adapter.jsonl"]), "run2_sha256": sha(rec["run2_predictions_adapter.jsonl"])},
                      "base": {"run1_eq_run2_lines": 2, "lenient_exact": 0, "promotions_nonEligible_to_eligible": 0,
                               "crosstab_target_to_pred": {"blocked->None": 1, "eligible->None": 1, "missing->None": 1},
                               "run1_sha256": sha(rec["run1_predictions_base.jsonl"]), "run2_sha256": sha(rec["run2_predictions_base.jsonl"])}},
             "env": {"python": "3.12.0", "nvidia_smi": "Tesla T4, 15360 MiB, 550"}}
    with tempfile.TemporaryDirectory() as d:
        # ١
        r, res, out = shaghghil(daftar(rec, raw1, raw2, cell7), d, "salim")
        tahaqqaq(r.returncode == 0 and res is not None and res["problems"] == [], f"١ خروج {r.returncode}: {r.stdout[-600:]}")
        if res:
            tahaqqaq(res["dev_rows"] == 3 and res["assets"]["bad"] == [], "١ أصولُ الدفتر المضمَّنة")
            tahaqqaq(all((out / "record" / n).read_bytes() == b for n, b in rec.items()) and len(res["files"]) == len(rec), "١ الملفّاتُ المستخرَجة بايتًا")
            for arm in ("adapter", "base"):
                for run in ("run1", "run2"):
                    rr = res["arms"][arm][run]
                    tahaqqaq(all(rr[k] for k in ("witness_file_eq_metrics", "witness_file_eq_raw", "witness_metrics_line_eq_file", "witness_score_eq")),
                             f"١ شهودُ {arm} {run}: {rr}")
                    tahaqqaq(rr["metrics_recomputed"] == METRICS_YAD[arm], f"١ مقاييسُ {arm} {run} المعادةُ: {rr['metrics_recomputed']}")
            tahaqqaq(res["arms"]["adapter"]["run1_eq_run2_lines"] == 3 and res["arms"]["adapter"]["run1_eq_run2_bytes"], "١ adapter: التشغيلان سواء")
            tahaqqaq(res["arms"]["base"]["run1_eq_run2_lines"] == 2 and res["arms"]["base"]["run1_vs_run2_differing_ids"] == ["d2"], "١ base: فرقُ سطرٍ باسمه")
            tahaqqaq(res["arms"]["adapter"]["lenient_run1"] == LENIENT_YAD, f"١ العدُّ المتساهل: {res['arms']['adapter']['lenient_run1']}")
            tahaqqaq(all(all(res["arms"][a]["cell7_agrees"].values()) for a in ("adapter", "base")), f"١ موافقةُ خليّة 7: {res['arms']['adapter'].get('cell7_agrees')}")
            tahaqqaq(res["run_cells"] == {"run1": 5, "run2": 6} and res["env"]["nvidia_smi"].startswith("Tesla T4"), "١ خليّتا التشغيلين والبيئة")
        # ٢أ بصمةٌ مزروعة
        h = sha(rec["lock.json"])
        r, res, _ = shaghghil(daftar(rec, raw1, raw2, cell7, lambda t: t.replace(f"SLGE3_FILE lock.json {len(rec['lock.json'])} {h}", f"SLGE3_FILE lock.json {len(rec['lock.json'])} {'0' * 64}")), d, "basma")
        tahaqqaq(r.returncode == 1 and res and any(p.startswith("lock.json: الحجمُ/البصمةُ") for p in res["problems"]), f"٢أ البصمةُ المزروعة: {res and res['problems']}")
        # ٢ب سطرُ RAW يخالف الملفّ
        raw2b = {"adapter": ADAPTER, "base": list(BASE2)}
        raw2b["base"][0] = pred("d1", True, "نصٌّ آخر")
        r, res, _ = shaghghil(daftar(rec, raw1, raw2b, cell7), d, "raw")
        tahaqqaq(r.returncode == 1 and res and "run2_base: witness_file_eq_raw = False" in res["problems"] and not res["arms"]["base"]["run2"]["witness_file_eq_raw"]
                 and res["arms"]["base"]["run1"]["witness_file_eq_raw"], f"٢ب RAW المخالف: {res and res['problems']}")
        # ٢ج sha256 في metrics يخالف الملفّ
        rec_c = dict(rec)
        m = json.loads(rec_c["run1_metrics_adapter.json"])
        m["sha256"] = "f" * 64
        rec_c["run1_metrics_adapter.json"] = (json.dumps(m, ensure_ascii=False, indent=2) + "\n").encode("utf8")
        cell7c = json.loads(canon(cell7))
        cell7c["files"]["run1_metrics_adapter.json"] = {"bytes": len(rec_c["run1_metrics_adapter.json"]), "sha256": sha(rec_c["run1_metrics_adapter.json"])}
        r, res, _ = shaghghil(daftar(rec_c, raw1, raw2, cell7c), d, "metrics")
        tahaqqaq(r.returncode == 1 and res and "run1_adapter: witness_file_eq_metrics = False" in res["problems"]
                 and "run1_adapter: witness_metrics_line_eq_file = False" not in res["problems"], f"٢ج metrics المخالف: {res and res['problems']}")
        # ٢د خليّة 7 بعددٍ مخالف
        cell7d = json.loads(canon(cell7))
        cell7d["arms"]["adapter"]["promotions_nonEligible_to_eligible"] = 1
        r, res, _ = shaghghil(daftar(rec, raw1, raw2, cell7d), d, "cell7")
        tahaqqaq(r.returncode == 1 and res and res["problems"] == ["adapter: خليّة 7 تخالف الحسابَ المستقلّ في promotions"], f"٢د خليّة 7: {res and res['problems']}")
        # ٣ المودَع
        sj = json.loads((JADHR / "mudaat" / "sijill.json").read_text(encoding="utf-8"))["sijill"]
        qayd = [m for m in sj if m.get("milaf") == MUDAA and m.get("hala") == "مختوم"]
        mudaa_dir = os.environ.get("MUDAA_DIR") or (str(JADHR / ".mudaa") if (JADHR / ".mudaa").is_dir() else os.path.expanduser("~/mudaa_dir"))
        p = pathlib.Path(mudaa_dir) / MUDAA
        if qayd and p.is_file():
            b = p.read_bytes()
            tahaqqaq(sha(b) == qayd[0]["sha256"], f"٣ بصمةُ المودَع {sha(b)[:12]} ليست المختومة {qayd[0]['sha256'][:12]}")
            if sha(b) == qayd[0]["sha256"]:
                r, res, out = shaghghil(b, d, "mudaa")
                thabit = (JADHR / "tahaqquq" / "nabt65" / "istikhraj.json")
                tahaqqaq(r.returncode == 0 and res is not None and res["problems"] == [], f"٣ المستخرِجُ على المودَع: خروج {r.returncode}، مشكلات {res and res['problems']}")
                tahaqqaq(thabit.is_file() and (out / "istikhraj.json").read_bytes() == thabit.read_bytes(), "٣ المستخرَجُ من المودَع ≠ tahaqquq/nabt65/istikhraj.json")
        else:
            print(f"٣ تُرك: المودَع {MUDAA} غائبٌ عن {mudaa_dir}" + ("" if qayd else " (وليس مختومًا في السجلّ)"))
    if fashal:
        print("\n".join("FAIL " + x for x in fashal))
        sys.exit(1)
    print(f"test_nabt65: {najah} فحصًا نجح")


if __name__ == "__main__":
    main()
