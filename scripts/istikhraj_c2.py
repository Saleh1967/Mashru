#!/usr/bin/env python3
"""مستخرِجٌ مستقلّ لتشغيل JAIS_SLGE116_C2 (الموصّل jais_delta_bridge.py لم يُستورد هنا؛ قواعدُه أُعيدت كتابتُها).

المدخل: مجلّدُ التشغيل كما نُزّل من Drive (run_manifest.json، metrics.json، training_history.json، c0_predictions.jsonl،
data/*.jsonl، family_manifest.json، checkpoint/…) ودفترُ C0 الأصل (لفكّ dev.jsonl) والدفترُ المحفوظ بمخرجاته.
المخرج: JSON بالشهود والأعداد المعادِ حسابُها؛ وكلُّ خلافٍ يُسمّى في problems. والخروجُ 0 بلا مشكلات، و1 بمشكلات.

المواصفةُ (ثوابتُ التشغيل: عددُ السجلّات 20480، والقناةُ الكاملة 4096، وأقنعةُ المحجوب، وعددُ صفوف dev في C0 32، وبصماتُ الأصول) ثوابتُ هذا
الملفّ، ولا تُبدَّل إلّا بـ`--mawasafa <json>` للاختبار على مُثُلٍ مصنوعة (`tahaqquq/test_c2.py`)؛ والتشغيلُ على مادّةٍ حقيقيّة بلا هذا الوسيط.
و`--c0` اختياريّ: بغيابه لا يُفحص قسمُ C0 ويُكتب في التقرير `c0: "not_checked"` (لا يُعدّ نجاحًا).
"""
from __future__ import annotations

import argparse
import ast
import base64
import hashlib
import json
import math
import re
import sys
import zlib
from pathlib import Path

C0_SHA256 = "69f7a6afa6a2f2f85d296f15deb94fea8ac49e795e7ffc341d207ba8e46869a0"
C1_SHA256 = "fd32412bdfb34e6d8fa53f631f80e58aa40dc7fd37f98e0f4006713d2bbe27b1"
CONNECTOR_SHA256 = "4e1ade9022b5bc25cc49445e5b0d0b6d19a6b984e79e87c3ce09f3adb0f01cd2"
PIPELINE_SHA256 = "6718039f960c793d529f71960cd2c9589191b19e4145e8052de43ffd30149748"
COMMIT = "f3c8bea713b34123c70931c1ea1268bd1e84f00e"
END_TOKEN = "<|ifm|im_end|>"
STATE_NAMES = ["P", "N", "U", "conflict"]

MAWASAFA = {  # ثوابتُ المواصفة؛ تُبدَّل بـ--mawasafa للاختبار على مُثُلٍ مصنوعة وحده
    "dataset_records": 20480, "full_channel": 4096, "test_n": 2560,
    "masks_test": [14, 15], "masks_validation": [12, 13], "c0_dev_rows": 32,
    "c0_sha256": C0_SHA256, "c1_sha256": C1_SHA256, "connector_sha256": CONNECTOR_SHA256,
    "pipeline_sha256": PIPELINE_SHA256, "commit": COMMIT,
}


def sha256(b: bytes) -> str:
    return hashlib.sha256(b).hexdigest()


def canonical(value) -> bytes:
    return json.dumps(value, ensure_ascii=False, sort_keys=True, separators=(",", ":")).encode("utf-8")


# ---------- الحسابُ المستقلّ للهدف (لكلّ ذرّة؛ لا صيغةَ بتّيّةً من الموصّل) ----------
def bits4(v: int) -> list[int]:
    return [(v >> i) & 1 for i in range(4)]


def reference(t: int, raw_p: int, raw_d: int, obs_p: int, obs_d: int) -> dict:
    missing = []
    blocked = []
    conflict = []
    for i in range(4):
        req = (t >> i) & 1
        known = ((raw_p >> i) & 1) and ((obs_p >> i) & 1)
        denied = ((raw_d >> i) & 1) and ((obs_d >> i) & 1)
        m = 1 if (req and not known) else 0
        missing.append(m)
        blocked.append(1 if (m and denied) else 0)
        conflict.append(1 if (req and known and denied) else 0)
    failed = int(any(blocked))
    if any(conflict):
        state = "conflict"
    elif failed:
        state = "N"
    elif any(missing):
        state = "U"
    else:
        state = "P"
    return {"missing_bits": missing, "blocked_bits": blocked, "conflict_bits": conflict,
            "completion_failed": failed, "state": state}


def project(target: dict) -> dict:
    return {k: target[k] for k in ("missing_bits", "blocked_bits", "conflict_bits", "completion_failed", "state")}


# ---------- C0: فكُّ dev.jsonl من دفتر الأصل ----------
def cell_text(c):
    return "".join(c.get("source", []))


def literal_assignment(source, name):
    for node in ast.parse(source).body:
        if isinstance(node, ast.Assign) and any(isinstance(t, ast.Name) and t.id == name for t in node.targets):
            return ast.literal_eval(node.value)
    raise KeyError(name)


def c0_dev_rows(c0_path: Path, expected_sha256: str = C0_SHA256, n_rows: int = 32) -> list[dict]:
    raw = c0_path.read_bytes()
    assert sha256(raw) == expected_sha256, "C0 notebook hash mismatch"
    nb = json.loads(raw.decode("utf-8"))
    src = next(cell_text(c) for c in nb["cells"] if "ASSETS=" in cell_text(c))
    assets = literal_assignment(src, "ASSETS")
    hashes = literal_assignment(src, "HASH")
    dev = zlib.decompress(base64.b64decode(assets["data/dev.jsonl"]))
    assert sha256(dev) == hashes["data/dev.jsonl"]
    rows = [json.loads(l) for l in dev.decode("utf-8").splitlines() if l.strip()]
    assert len(rows) == n_rows, f"dev rows {len(rows)} != {n_rows}"
    return rows



def c0_target(row):
    v = row.get("target", row.get("reference_if_any"))
    return v if isinstance(v, dict) else json.loads(v)


def decision(obj):
    return obj.get("evidence_status", obj.get("next_state", {}).get("decision"))


def parse_pred(raw: str):
    text = raw.strip()
    if text.endswith(END_TOKEN):
        text = text[: -len(END_TOKEN)].strip()
    try:
        v = json.loads(text)
        return v if isinstance(v, dict) else None
    except Exception:
        return None


def score_c0(records: list[dict], gold_by_id: dict) -> dict:
    out = {"n": 0, "json_object": 0, "exact_json": 0, "silent_promotion": 0}
    for r in records:
        gold = gold_by_id[str(r["id"])]
        pred = parse_pred(r["raw"])
        out["n"] += 1
        out["json_object"] += pred is not None
        out["exact_json"] += pred == gold
        out["silent_promotion"] += bool(pred and decision(gold) in {"missing", "blocked", "conflict"}
                                        and decision(pred) == "eligible")
    return out


# ---------- الدفترُ المحفوظ: مخرجاتُ الخلايا ----------
def notebook_outputs(nb_path: Path) -> dict:
    nb = json.loads(nb_path.read_text(encoding="utf-8"))
    texts = []
    for i, c in enumerate(nb["cells"]):
        if c.get("cell_type") != "code":
            continue
        buf = []
        for o in c.get("outputs", []):
            if "text" in o:
                buf.append("".join(o["text"]))
            elif "data" in o and "text/plain" in o["data"]:
                buf.append("".join(o["data"]["text/plain"]))
        texts.append((i, c.get("execution_count"), "".join(buf)))
    return {"cells": texts}


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("run_dir", type=Path)
    ap.add_argument("--c0", type=Path, help="JAIS_SLGE3_C0.ipynb الأصل (بغيابه لا يُفحص قسمُ C0)")
    ap.add_argument("--notebook", type=Path, help="JAIS_SLGE116_C2.ipynb المحفوظ بمخرجاته")
    ap.add_argument("--connector", type=Path, help="jais_delta_bridge.py كما في Drive")
    ap.add_argument("--pipeline", type=Path, help="lean_bits_pipeline.py كما في Drive")
    ap.add_argument("--out", type=Path)
    ap.add_argument("--mawasafa", type=Path, help="JSON يبدّل ثوابتَ المواصفة؛ للاختبار على مُثُلٍ مصنوعة وحده")
    a = ap.parse_args()
    spec = dict(MAWASAFA)
    if a.mawasafa is not None:
        ghariba = set(json.loads(a.mawasafa.read_text(encoding="utf-8"))) - set(MAWASAFA)
        if ghariba:
            raise SystemExit(f"مواصفةٌ بمفاتيحَ مجهولة: {sorted(ghariba)}")
        spec.update(json.loads(a.mawasafa.read_text(encoding="utf-8")))
    problems: list[str] = []
    report: dict = {"schema": "C2Istikhraj:v1", "run_dir": str(a.run_dir), "mawasafa_mubaddala": a.mawasafa is not None}

    # ١ البصمات
    files = {}
    for p in sorted(a.run_dir.rglob("*")):
        if p.is_file():
            files[str(p.relative_to(a.run_dir))] = {"sha256": sha256(p.read_bytes()), "bytes": p.stat().st_size}
    report["files"] = files
    for name, expect, path in (("connector", spec["connector_sha256"], a.connector), ("pipeline", spec["pipeline_sha256"], a.pipeline)):
        if path is not None:
            h = sha256(path.read_bytes())
            report[f"{name}_sha256"] = h
            if h != expect:
                problems.append(f"{name} sha256 {h} != {expect}")

    man = json.loads((a.run_dir / "run_manifest.json").read_text(encoding="utf-8"))
    met = json.loads((a.run_dir / "metrics.json").read_text(encoding="utf-8"))
    hist = json.loads((a.run_dir / "training_history.json").read_text(encoding="utf-8"))
    report["run_id"] = man.get("run_id")
    report["created_at"] = man.get("created_at")

    # ٢ البيانُ الثابت في السجلّ
    for key, expect in (("schema", "JAIS_SLGE116_C2_Run:v1"), ("source_commit", spec["commit"]),
                        ("c1_notebook_sha256", spec["c1_sha256"]), ("source_notebook_sha256", spec["c0_sha256"]),
                        ("adoption_authorized", False), ("second_run_replay_verified", False),
                        ("external_heldout_certified", False)):
        if man.get(key) != expect:
            problems.append(f"run_manifest.{key} = {man.get(key)!r} != {expect!r}")
    if man.get("metrics") != met:
        problems.append("run_manifest.metrics != metrics.json")
    if man.get("history") != hist:
        problems.append("run_manifest.history != training_history.json")

    # ٣ التدريب
    steps = man.get("max_steps")
    report["max_steps"] = steps
    report["completed_steps"] = man.get("completed_steps")
    report["jais_trained"] = man.get("jais_trained")
    if man.get("completed_steps") != steps or man.get("jais_trained") is not (man.get("completed_steps") == steps):
        problems.append("completed_steps/jais_trained inconsistent")
    if len(hist) != steps or [h["step"] for h in hist] != list(range(1, steps + 1)):
        problems.append(f"history steps {len(hist)} != {steps} or not 1..n")
    aux_w = man.get("aux_weight", 1.0)
    finite = True
    for h in hist:
        for k in ("lm_loss", "algebraic_loss", "total_loss"):
            if not math.isfinite(h[k]):
                finite = False
        if abs(h["total_loss"] - (h["lm_loss"] + aux_w * h["algebraic_loss"])) > 1e-4 * max(1.0, abs(h["total_loss"])):
            problems.append(f"step {h['step']}: total != lm + aux")
        comp = h.get("algebraic_components", {})
        if comp and abs(sum(comp.values()) - h["algebraic_loss"]) > 1e-4 * max(1.0, abs(h["algebraic_loss"])):
            problems.append(f"step {h['step']}: components sum != algebraic_loss")
    report["losses_finite"] = finite
    if not finite:
        problems.append("non-finite loss in history")
    report["lm_loss_first_last"] = [hist[0]["lm_loss"], hist[-1]["lm_loss"]] if hist else None
    report["algebraic_loss_first_last"] = [hist[0]["algebraic_loss"], hist[-1]["algebraic_loss"]] if hist else None

    # ٤ مجموعةُ البيانات: إعادةُ حساب الهدف لكلّ سجلٍّ بالمرجع المستقلّ، والعائلاتُ والأدوار
    data_dir = a.run_dir / "data"
    recs = []
    for split in ("train", "validation", "test"):
        p = data_dir / f"{split}.jsonl"
        if not p.exists():
            problems.append(f"missing data/{split}.jsonl")
            continue
        for line in p.read_text(encoding="utf-8").splitlines():
            if line.strip():
                r = json.loads(line)
                if r["split"] != split:
                    problems.append(f"{r['sample_id']} in {split}.jsonl but split={r['split']}")
                recs.append(r)
    by_id = {r["sample_id"]: r for r in recs}
    report["dataset_records"] = len(recs)
    if len(recs) != spec["dataset_records"]:
        problems.append(f"dataset records {len(recs)} != {spec['dataset_records']}")
    mismatch = 0
    fam = {"train": set(), "validation": set(), "test": set()}
    roles = {}
    for r in recs:
        f = r["features"]
        exp = reference(f["required_mask"], f["raw_known_mask"], f["raw_denied_mask"],
                        f["known_access_mask"], f["denied_access_mask"])
        if project(r["target"]) != exp:
            mismatch += 1
        fam[r["split"]].add(r["family_id"])
        roles[r["role"]] = roles.get(r["role"], 0) + 1
        if "role" in f:
            problems.append(f"{r['sample_id']}: role leaked into features")
        if len(f["bit_vector_lsb0"]) != 20:
            problems.append(f"{r['sample_id']}: bit vector != 20")
    report["target_mismatch_vs_independent_reference"] = mismatch
    if mismatch:
        problems.append(f"{mismatch} dataset targets differ from the independent reference")
    report["families"] = {k: len(v) for k, v in fam.items()}
    report["roles"] = roles
    if fam["train"] & fam["validation"] or fam["train"] & fam["test"] or fam["validation"] & fam["test"]:
        problems.append("family overlap across splits")
    full = [r for r in recs if r["role"] == "full"]
    report["full_channel_records"] = len(full)
    if len(full) != spec["full_channel"] or {r["features"]["required_mask"] for r in full} != set(range(16)):
        problems.append(f"full-channel records != {spec['full_channel']} covering t=0..15")
    tmask = {s: sorted({r["features"]["required_mask"] for r in recs if r["split"] == s}) for s in fam}
    report["required_masks_by_split"] = tmask
    if tmask.get("test") != list(spec["masks_test"]) or tmask.get("validation") != list(spec["masks_validation"]):
        problems.append(f"held-out masks {tmask}")

    # ٥ خطواتُ التدريب من قسم التدريب وحده
    train_ids = {r["sample_id"] for r in recs if r["split"] == "train"}
    bad = [h["sample_id"] for h in hist if h["sample_id"] not in train_ids]
    if bad:
        problems.append(f"{len(bad)} training steps on non-train samples: {bad[:3]}")
    report["train_steps_on_train_split"] = len(hist) - len(bad)

    # ٦ C0: إعادةُ العدّ من c0_predictions.jsonl مقابل dev.jsonl المفكوك من الأصل (بلا --c0 لا يُفحص، ويُكتب ذلك)
    if a.c0 is None:
        report["c0"] = "not_checked"
    else:
        dev = c0_dev_rows(a.c0, spec["c0_sha256"], spec["c0_dev_rows"])
        gold = {str(r["id"]): c0_target(r) for r in dev}
        preds = [json.loads(l) for l in (a.run_dir / "c0_predictions.jsonl").read_text(encoding="utf-8").splitlines() if l.strip()]
        base = [p for p in preds if p["arm"] == "base"]
        adap = [p for p in preds if p["arm"] == "adapter"]
        report["c0_rows"] = {"base": len(base), "adapter": len(adap)}
        rb, ra = score_c0(base, gold), score_c0(adap, gold)
        report["c0_recount"] = {"base": rb, "adapter": ra}
        for arm, rec in (("c0_base", rb), ("c0_adapter", ra)):
            if met.get(arm) != rec:
                problems.append(f"metrics.{arm} {met.get(arm)} != recount {rec}")
        for p in preds:
            pred = parse_pred(p["raw"])
            g = gold[str(p["id"])]
            if p["json_object"] != (pred is not None) or p["exact_json"] != (pred == g):
                problems.append(f"c0 flags disagree for {p['arm']}/{p['id']}")
        nonreg = ra["exact_json"] >= rb["exact_json"] and ra["silent_promotion"] <= rb["silent_promotion"]
        report["non_regression_recount"] = nonreg
        if met.get("non_regression_pass") != nonreg:
            problems.append("non_regression_pass != recount")
        report["c0_suffix_end_token"] = {"base": sum(p["raw"].strip().endswith(END_TOKEN) for p in base),
                                        "adapter": sum(p["raw"].strip().endswith(END_TOKEN) for p in adap)}

    # ٧ تقييمُ الرؤوس: نطاقُه، وأخطاؤه الأولى مقابل المرجع المستقلّ
    scope = man.get("evaluation_scope", {})
    report["evaluation_scope"] = scope
    report["full_evaluation_executed"] = met.get("full_evaluation_executed")
    report["bit_bridge_gate_pass"] = met.get("bit_bridge_gate_pass")
    if not met.get("full_evaluation_executed") and met.get("bit_bridge_gate_pass"):
        problems.append("bit gate passed without full evaluation")
    if met.get("full_evaluation_executed") and (scope.get("test_n") != spec["test_n"] or scope.get("full_channel_n") != spec["full_channel"]):
        problems.append("full evaluation claimed with partial scope")
    for key in ("delta_before_validation", "delta_after_validation", "delta_after_test", "delta_after_full_channel"):
        d = met.get(key, {})
        report[key] = {k: d.get(k) for k in ("n", "hard_verify_pass", "silent_promotion_count", "state_accuracy",
                                            "completion_accuracy", "missing_bits_accuracy", "blocked_bits_accuracy",
                                            "conflict_bits_accuracy", "conflict_recall")}
        errs = d.get("first_delta_errors")
        if errs is not None:
            checked = 0
            for e in errs:
                r = by_id.get(e["sample_id"])
                if r is None:
                    problems.append(f"{key}: unknown sample {e['sample_id']}")
                    continue
                f = r["features"]
                exp = reference(f["required_mask"], f["raw_known_mask"], f["raw_denied_mask"],
                                f["known_access_mask"], f["denied_access_mask"])
                if project(e["expected"]) != exp:
                    problems.append(f"{key}: expected differs from independent reference for {e['sample_id']}")
                pred = e["prediction"]
                ff = next((fld for fld in ("missing_bits", "blocked_bits", "conflict_bits", "completion_failed", "state")
                           if pred[fld] != exp[fld]), None)
                if ff != e["failed_field"]:
                    problems.append(f"{key}: failed_field {e['failed_field']} but first differing field is {ff} ({e['sample_id']})")
                checked += 1
            report[key]["first_errors_checked"] = checked
            n = d.get("n")
            if n and len(errs) < 1000 and abs((n - len(errs)) / n - d.get("hard_verify_pass", -1)) > 1e-9:
                problems.append(f"{key}: hard_verify_pass {d.get('hard_verify_pass')} != 1 - errors/n")
            report[key]["hard_pass_from_errors"] = (n - len(errs)) / n if n else None

    # ٨ الدفترُ المحفوظ
    if a.notebook is not None:
        nbo = notebook_outputs(a.notebook)
        all_text = "\n".join(t for _, _, t in nbo["cells"])
        report["notebook_sha256"] = sha256(a.notebook.read_bytes())
        report["notebook_bytes"] = a.notebook.stat().st_size
        report["notebook_prints"] = {
            "RUN_COMPLETE": re.findall(r"^RUN_COMPLETE (\S+)", all_text, re.M),
            "JAIS_TRAINED": re.findall(r"^JAIS_TRAINED (\S+)", all_text, re.M),
            "FULL_EVALUATION_EXECUTED": re.findall(r"^FULL_EVALUATION_EXECUTED (\S+)", all_text, re.M),
            "BIT_BRIDGE_GATE_PASS": re.findall(r"^BIT_BRIDGE_GATE_PASS (\S+)", all_text, re.M),
            "ADOPTION_AUTHORIZED": re.findall(r"^ADOPTION_AUTHORIZED (\S+)", all_text, re.M),
            "C2_STEP_lines": len(re.findall(r"^C2_STEP ", all_text, re.M)),
            "errors": len(re.findall(r"Error|Traceback", all_text)),
        }
        rc = report["notebook_prints"]["RUN_COMPLETE"]
        if rc != [man.get("run_id")]:
            problems.append(f"notebook RUN_COMPLETE {rc} != run_manifest.run_id {man.get('run_id')}")
        if report["notebook_prints"]["JAIS_TRAINED"] != [str(man.get("jais_trained"))]:
            problems.append("notebook JAIS_TRAINED != manifest")
        steps_printed = [json.loads(m) for m in re.findall(r"^C2_STEP (\{.*\})\s*$", all_text, re.M)]
        hist_by_step = {h["step"]: h for h in hist}
        for s in steps_printed:
            if hist_by_step.get(s["step"]) != s:
                problems.append(f"notebook C2_STEP {s['step']} != training_history")
        report["notebook_prints"]["C2_STEP_match_history"] = len(steps_printed)
        # الـ JSON المطبوع في آخر الخليّة 3 يحمل metrics
        m = re.search(r'\{\s*"run_dir".*', all_text, re.S)
        if m:
            try:
                printed = json.loads(m.group(0)[: m.group(0).rfind("}") + 1])
                if printed.get("metrics") != met:
                    problems.append("printed metrics != metrics.json")
                else:
                    report["notebook_prints"]["printed_metrics_equal"] = True
            except Exception as ex:  # noqa: BLE001
                problems.append(f"printed metrics unparsable: {ex}")

    report["problems"] = problems
    text = json.dumps(report, ensure_ascii=False, indent=1) + "\n"
    if a.out:
        a.out.write_text(text, encoding="utf-8")
    sys.stdout.write(text)
    return 1 if problems else 0


if __name__ == "__main__":
    raise SystemExit(main())
