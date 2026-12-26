#!/usr/bin/env python3
"""استخراجُ سجلّ baseline_v0 (تجربة جيس المستقلّة · SLGE v3 · C0) من دفتر Colab المحفوظ بمخرجاته، والتحقّقُ منه بأربعة شهود.

المدخلُ دفترُ `JAIS_SLGE3_C0_baseline_v0.ipynb` كما نُزّل من Drive بعد تشغيله وحفظه (JSON)، لا غير: بياناتُ التطوير (data/dev.jsonl) تُفكّ
من خليّته الثانية نفسِها (`ASSETS` بـzlib/base64، و`HASH` بصماتُها) فلا يحتاج ملفًّا آخر. المخرجُ مجلّدٌ فيه كلُّ ملفٍّ من `baseline_v0_record`
كما طُبع، و`istikhraj.json` بالنتائج.

الشهودُ على كلّ ملفّ تنبّؤٍ (predictions_<arm>.jsonl، لكلّ تشغيل):
  ١. البايتاتُ المطبوعة بين `SLGE3_FILE <الاسم> <الحجم> <sha256>` و`SLGE3_FILE_END <الاسم>` — بصمتُها تُحسب هنا وتُقارَن بما في السطر الأوّل
     (والملفُّ الذي لا ينتهي بسطرٍ جديد يطبعه الدفترُ بسطرٍ جديدٍ زائد، فيُحذف إن كان الحجمُ المطبوع أقلَّ بواحد).
  ٢. أسطرُ `SLGE3_RAW_<arm>` التي يطبعها train.py أثناء التوليد (التشغيلُ الأوّل في خليّة التقييم، والثاني في خليّة السجلّ) — ملفُّها المعادُ
     بناؤه = الأسطرُ + "\n" (طريقةٌ مطابَقةٌ على تشغيل 2026-12-15: hawkama/nabt65_baseline_v0.md).
  ٣. حقلُ `sha256` في `metrics_<arm>.json` الذي يحسبه train.py على الملفّ نفسِه.
  ٤. ما طبعه `SLGE3_METRICS` في المخرج.
وقياسُ `score()` يُعاد حسابُه هنا من ملفّ التنبّؤ وdev.jsonl بتعريفه في train.py (json.loads صارم على النصّ كلّه، وeos)، ويُقارَن بـmetrics_<arm>.json.
وعدٌّ على مادّةٍ مكشوفة (قراءةٌ متساهلة مسمّاة: تُحذف اللاحقةُ `<|ifm|im_end|>` ثمّ json.loads) يُحسب هنا مستقلًّا عن خليّة 7 ويُقارَن بما طبعته.

لا يُشكَّل شيء، ولا يُصحَّح مخرج: ما لا يطابق يُسمّى بالاسم ويخرج البرنامج بـ1.
الاستعمال: python3 -I scripts/istikhraj_nabt65.py <notebook.ipynb> <out_dir>
"""
import ast
import base64
import collections
import hashlib
import json
import re
import sys
import zlib
from pathlib import Path

SUFFIX = "<|ifm|im_end|>"


def canon(o):
    return json.dumps(o, ensure_ascii=False, sort_keys=True, separators=(",", ":"), allow_nan=False)


def sha(b):
    return hashlib.sha256(b).hexdigest()


def stream_text(cell):
    """نصُّ stdout لخليّةٍ: Colab يخزّن المخرج قطعًا (list أو str)؛ تُوصل كما هي. وخطأُ التنفيذ يُسمّى."""
    parts = []
    for o in cell.get("outputs", []):
        if o.get("output_type") == "stream" and o.get("name", "stdout") == "stdout":
            t = o.get("text", "")
            parts.append("".join(t) if isinstance(t, list) else t)
        elif o.get("output_type") == "error":
            parts.append("\n#ERROR " + str(o.get("ename", "")) + ": " + str(o.get("evalue", "")) + "\n")
    return "".join(parts)


def assets(nb):
    """تفكُّ أصولَ التجربة من خليّة الأصول (ASSETS/HASH في سطرين) وتتحقّق من بصماتها."""
    for c in nb["cells"]:
        if c["cell_type"] != "code":
            continue
        src = "".join(c["source"])
        ma = re.search(r"^ASSETS=(\{.*\})$", src, re.M)
        mh = re.search(r"^HASH=(\{.*\})$", src, re.M)
        if ma and mh:
            a = ast.literal_eval(ma.group(1))
            h = ast.literal_eval(mh.group(1))
            files = {k: zlib.decompress(base64.b64decode(v)) for k, v in a.items()}
            bad = [k for k in h if sha(files.get(k, b"")) != h[k]]
            return files, h, bad
    return {}, {}, ["لا خليّةَ أصول"]


def strict(text):
    def pairs(x):
        if len(x) != len(dict(x)):
            raise ValueError("duplicate JSON key")
        return dict(x)

    def nonfinite(x):
        raise ValueError("nonfinite number")
    obj = json.loads(text, object_pairs_hook=pairs, parse_constant=nonfinite)
    canon(obj)
    return obj


def score(dev, predictions):
    """تعريفُ train.py.score بحرفه (بلا require): مقارنةٌ صارمةٌ بلا تساهل."""
    assert len(predictions) == len(dev), "incomplete envelopes"
    counts = collections.defaultdict(collections.Counter)
    for row, p in zip(dev, predictions, strict=True):
        assert p["id"] == row["id"], "out of order/missing generation"
        parsed = None
        if p["eos"]:
            try:
                parsed = strict(p["prediction"])
            except (ValueError, TypeError, RecursionError):
                pass
        for key in ("all", row["task"]):
            c = counts[key]
            c["n"] += 1
            c["eos"] += int(p["eos"])
            c["json_object"] += int(isinstance(parsed, dict))
            c["exact_json"] += int(canon(parsed) == canon(row["target"]))
    return {k: dict(v) for k, v in counts.items()}


def lenient(text):
    t = text[:-len(SUFFIX)] if text.endswith(SUFFIX) else text
    try:
        o = json.loads(t)
    except Exception:
        return None
    return o if isinstance(o, dict) else None


def kutal(text):
    """كتلُ SLGE3_FILE … SLGE3_FILE_END: (الاسم، الحجمُ المطبوع، البصمةُ المطبوعة، البايتات)."""
    lines = text.split("\n")
    out, i = [], 0
    while i < len(lines):
        l = lines[i]
        if l.startswith("SLGE3_FILE "):
            parts = l.split(" ")
            if len(parts) != 4:
                out.append((l, None, None, None))
                i += 1
                continue
            _, name, n, h = parts
            j = i + 1
            while j < len(lines) and lines[j] != f"SLGE3_FILE_END {name}":
                j += 1
            if j >= len(lines):
                out.append((name, int(n), h, None))
                break
            content = ("\n".join(lines[i + 1:j]) + "\n").encode("utf8")
            if len(content) == int(n) + 1 and content.endswith(b"\n"):
                content = content[:-1]
            out.append((name, int(n), h, content))
            i = j + 1
            continue
        i += 1
    return out


def main(nb_path, out_dir):
    nb_bytes = Path(nb_path).read_bytes()
    nb = json.loads(nb_bytes.decode("utf8"))
    out_dir = Path(out_dir)
    rec_dir = out_dir / "record"
    rec_dir.mkdir(parents=True, exist_ok=True)
    problems = []
    res = {"notebook_sha256": sha(nb_bytes), "notebook_bytes": len(nb_bytes), "cells": len(nb["cells"]),
           "assets": {}, "files": {}, "raw_cells": {}, "metrics_lines": [], "misc": {}, "arms": {}, "problems": problems}

    files, hashes, bad = assets(nb)
    res["assets"] = {"hash": hashes, "bad": bad}
    for k in bad:
        problems.append(f"أصلٌ مضمَّن بصمتُه ليست المكتوبة: {k}")
    dev = [json.loads(l) for l in files.get("data/dev.jsonl", b"").decode("utf8").splitlines() if l.strip()] if files else []
    res["dev_rows"] = len(dev)

    code_cells = [c for c in nb["cells"] if c["cell_type"] == "code"]
    texts = [stream_text(c) for c in code_cells]
    res["cell_output_chars"] = [len(t) for t in texts]
    res["execution_counts"] = [c.get("execution_count") for c in code_cells]
    for i, t in enumerate(texts):
        for l in t.splitlines():
            if l.startswith("#ERROR "):
                problems.append(f"خليّة {i + 1}: {l}")

    # ١. كتلُ الملفّات
    for name, n, h, content in kutal("\n".join(texts)):
        if content is None:
            problems.append(f"{name}: كتلةٌ بلا SLGE3_FILE_END أو رأسٌ لا يُقرأ")
            continue
        ok = len(content) == n and sha(content) == h
        if not ok:
            problems.append(f"{name}: الحجمُ/البصمةُ لا يطابقان السطرَ الأوّل ({len(content)} مقابل {n}؛ {sha(content)[:12]} مقابل {h[:12]})")
        (rec_dir / name).write_bytes(content)
        res["files"][name] = {"bytes": n, "sha256_header": h, "sha256_computed": sha(content), "ok": ok}

    # ٢. أسطرُ RAW وMETRICS وغيرُها، بخليّتها
    raw = {}
    for ci, t in enumerate(texts):
        for l in t.split("\n"):
            for arm in ("adapter", "base"):
                tag = f"SLGE3_RAW_{arm} "
                if l.startswith(tag):
                    raw.setdefault((ci + 1, arm), []).append(l[len(tag):])
            if l.startswith("SLGE3_METRICS "):
                res["metrics_lines"].append({"cell": ci + 1, "line": l[len("SLGE3_METRICS "):]})
            for tag in ("SLGE3_SAVED ", "SLGE3_RUN2_START ", "SLGE3_RUN2_END ", "SLGE3_DATA ", "SLGE3_GENERATED ", "SLGE3_PREFLIGHT", "SLGE3_LENGTHS ",
                        "SLGE3_RESULT ", "Tesla ", "NVIDIA "):
                if l.startswith(tag):
                    res["misc"].setdefault(tag.strip(), []).append(l)
            if l.startswith("SLGE3_STEP "):
                res["misc"]["SLGE3_STEP_count"] = res["misc"].get("SLGE3_STEP_count", 0) + 1
            if l.startswith("SLGE3_BASELINE_V0 "):
                res["baseline_v0"] = json.loads(l[len("SLGE3_BASELINE_V0 "):])
    res["raw_cells"] = {f"cell{c}_{a}": len(v) for (c, a), v in sorted(raw.items())}
    cells_with_raw = sorted({c for c, _ in raw})
    run_cells = {"run1": cells_with_raw[0] if cells_with_raw else None, "run2": cells_with_raw[1] if len(cells_with_raw) > 1 else None}
    res["run_cells"] = run_cells

    # الشهودُ ٢ و٣ و٤ لكلّ ملفّ تنبّؤ، والمقارنةُ بين التشغيلين، والعدُّ المتساهل
    for arm in ("adapter", "base"):
        a = {}
        for run in ("run1", "run2"):
            pf, mf = rec_dir / f"{run}_predictions_{arm}.jsonl", rec_dir / f"{run}_metrics_{arm}.json"
            if not (pf.exists() and mf.exists() and res["files"].get(pf.name) and res["files"].get(mf.name)):
                problems.append(f"{run}_{arm}: ملفُّ التنبّؤ أو المقاييس غائب")
                continue
            pb = pf.read_bytes()
            metrics = json.loads(mf.read_text(encoding="utf8"))
            lines_raw = raw.get((run_cells[run], arm), []) if run_cells[run] else []
            rebuilt = ("\n".join(lines_raw) + "\n").encode("utf8") if lines_raw else b""
            preds = [json.loads(l) for l in pb.decode("utf8").splitlines() if l.strip()]
            sc = score(dev, preds) if dev and len(preds) == len(dev) and all(p.get("id") == r["id"] for p, r in zip(preds, dev)) else None
            ml = [m for m in res["metrics_lines"] if m["cell"] == run_cells[run] and json.loads(m["line"]).get("arm") == arm]
            r = {
                "n_lines": len(preds),
                "sha256_file": sha(pb),
                "sha256_in_metrics": metrics.get("sha256"),
                "sha256_rebuilt_from_raw": sha(rebuilt) if rebuilt else None,
                "raw_lines": len(lines_raw),
                "witness_file_eq_metrics": sha(pb) == metrics.get("sha256"),
                "witness_file_eq_raw": bool(rebuilt) and rebuilt == pb,
                "witness_metrics_line_eq_file": bool(ml) and canon(json.loads(ml[0]["line"])) == canon(metrics),
                "metrics_in_file": metrics.get("metrics"),
                "metrics_recomputed": sc,
                "witness_score_eq": sc is not None and canon(sc) == canon(metrics.get("metrics")),
                "adoption_authorized": metrics.get("adoption_authorized"),
                "heldout_evaluated": metrics.get("heldout_evaluated"),
                "adapter_sha256": metrics.get("adapter_sha256"),
                "step": metrics.get("step"),
            }
            for k in ("witness_file_eq_metrics", "witness_file_eq_raw", "witness_metrics_line_eq_file", "witness_score_eq"):
                if not r[k]:
                    problems.append(f"{run}_{arm}: {k} = False")
            a[run] = r
        if "run1" in a and "run2" in a:
            p1 = (rec_dir / f"run1_predictions_{arm}.jsonl").read_bytes()
            p2 = (rec_dir / f"run2_predictions_{arm}.jsonl").read_bytes()
            l1, l2 = p1.decode("utf8").splitlines(), p2.decode("utf8").splitlines()
            a["run1_eq_run2_bytes"] = p1 == p2
            a["run1_eq_run2_lines"] = sum(x == y for x, y in zip(l1, l2)) if len(l1) == len(l2) else None
            a["run1_vs_run2_differing_ids"] = [json.loads(x)["id"] for x, y in zip(l1, l2) if x != y] if len(l1) == len(l2) else None
            preds = [json.loads(l) for l in l1]
            if dev and len(preds) == len(dev):
                tab = collections.Counter()
                exact = deps = objs = suffix_n = 0
                for p, row in zip(preds, dev, strict=True):
                    suffix_n += p["prediction"].endswith(SUFFIX)
                    o = lenient(p["prediction"])
                    objs += o is not None
                    tgt = row["target"]
                    exact += (o is not None and canon(o) == canon(tgt))
                    deps += (isinstance(o, dict) and o.get("dependencies") == tgt.get("dependencies"))
                    tab[(tgt.get("evidence_status"), o.get("evidence_status") if isinstance(o, dict) else None)] += 1
                a["lenient_run1"] = {
                    "suffix_present": suffix_n, "json_object": objs, "exact": exact, "deps_match": deps,
                    "status_match": sum(n for (t, p), n in tab.items() if t == p),
                    "crosstab_target_to_pred": {f"{t}->{p}": n for (t, p), n in sorted(tab.items(), key=lambda kv: (str(kv[0][0]), str(kv[0][1])))},
                    "promotions_nonEligible_to_eligible": sum(n for (t, p), n in tab.items() if t in ("missing", "blocked", "conflict") and p == "eligible"),
                    "slips_eligible_to_nonEligible": sum(n for (t, p), n in tab.items() if t == "eligible" and p is not None and p != "eligible"),
                }
                b = res.get("baseline_v0", {}).get("arms", {}).get(arm)
                if b:
                    a["cell7_agrees"] = {
                        "run1_eq_run2_lines": b.get("run1_eq_run2_lines") == a["run1_eq_run2_lines"],
                        "lenient_exact": b.get("lenient_exact") == exact,
                        "promotions": b.get("promotions_nonEligible_to_eligible") == a["lenient_run1"]["promotions_nonEligible_to_eligible"],
                        "crosstab": b.get("crosstab_target_to_pred") == a["lenient_run1"]["crosstab_target_to_pred"],
                        "run1_sha256": b.get("run1_sha256") == a["run1"]["sha256_file"],
                        "run2_sha256": b.get("run2_sha256") == a["run2"]["sha256_file"],
                    }
                    for k, v in a["cell7_agrees"].items():
                        if not v:
                            problems.append(f"{arm}: خليّة 7 تخالف الحسابَ المستقلّ في {k}")
        res["arms"][arm] = a

    b = res.get("baseline_v0", {})
    if b:
        for name, info in b.get("files", {}).items():
            got = res["files"].get(name)
            if not got or got["sha256_computed"] != info.get("sha256"):
                problems.append(f"{name}: بصمةُ خليّة 7 لا تطابق المستخرَج")
        res["env"] = b.get("env")
    else:
        problems.append("لا سطر SLGE3_BASELINE_V0 (خليّة 7 لم تُطبع)")

    (out_dir / "istikhraj.json").write_text(json.dumps(res, ensure_ascii=False, indent=1) + "\n", encoding="utf8")
    print("notebook", res["notebook_sha256"], res["notebook_bytes"], "bytes; cells", res["cells"], "; exec", res["execution_counts"],
          "; dev rows", res["dev_rows"], "; assets bad", bad)
    print("files", len(res["files"]), "ok", sum(f["ok"] for f in res["files"].values()))
    for arm, a in res["arms"].items():
        for run in ("run1", "run2"):
            if run in a:
                r = a[run]
                print(arm, run, r["n_lines"], "lines", r["sha256_file"][:12], "| metrics", r["witness_file_eq_metrics"], "raw", r["witness_file_eq_raw"],
                      "line", r["witness_metrics_line_eq_file"], "score", r["witness_score_eq"], "| strict", (r["metrics_in_file"] or {}).get("all"))
        if "run1_eq_run2_lines" in a:
            print(arm, "run1==run2 bytes", a["run1_eq_run2_bytes"], "lines", a["run1_eq_run2_lines"], "differing", a["run1_vs_run2_differing_ids"])
            print(arm, "lenient_run1", json.dumps(a.get("lenient_run1"), ensure_ascii=False))
            print(arm, "cell7_agrees", a.get("cell7_agrees"))
    print("env", json.dumps(res.get("env"), ensure_ascii=False)[:900])
    print("problems", len(problems))
    for p in problems:
        print(" -", p)
    return 1 if problems else 0


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    sys.exit(main(sys.argv[1], sys.argv[2]))
