"""مستخرِجُ تشغيل C2 (`scripts/istikhraj_c2.py`) على مُثُلٍ مصنوعة — بلا مودَع.

ما يفحصه:
١. مثالٌ سليم صغير (مواصفةٌ مبدَّلة بـ`--mawasafa`: 48 سجلًّا، قناةٌ كاملة 16، أقنعةُ المحجوب نفسُها): الخروجُ 0 و`problems` فارغة، و`mawasafa_mubaddala`
   مكتوبةٌ في التقرير، وبلا `--c0` يكتب `c0: "not_checked"`.
٢. أربعةُ أعطابٍ كلٌّ باسمه في `problems` وخروجٌ 1: هدفٌ في `data/` يخالف المرجعَ المستقلّ؛ وخطوةٌ في `training_history.json` مجموعُها ≠ lm + aux؛
   و`failed_field` في `first_delta_errors` ليس أوّلَ حقلٍ مختلف؛ وبوّابةُ البتّات «ناجحة» والتقييمُ جزئيّ.
٣. المواصفةُ بمفتاحٍ مجهول تُردّ باسمه (خروجٌ غيرُ صفريّ ولا تقرير)؛ وبلا `--mawasafa` على المثال الصغير يُردّ بعدد السجلّات (الثوابتُ الحقيقيّةُ هي
   المعمولُ بها).
٤. المرجعُ المستقلّ (`reference`): جدولُ 16 حالةً باليد لذرّةٍ واحدة (t، p، d، pk، dk) — missing = t ∧ ¬(p ∧ pk)، blocked = missing ∧ (d ∧ dk)،
   conflict = t ∧ (p ∧ pk) ∧ (d ∧ dk)، والحالةُ conflict › N › U › P.
٥. بالمودَع (إن حضر `JAIS_SLGE3_C0.ipynb` في `MUDAA_DIR` ببصمته `69f7a6af…`): فكُّ dev.jsonl من الدفتر 32 صفًّا، ومثالٌ سليم بـ`--c0` بـ64 تنبّؤٍ
   مصنوعٍ من ذهب C0 نفسِه (32 base = الذهبُ بعينه، و32 adapter = الذهبُ بلاحقة الختم) فإعادةُ العدّ 32/32 exact ولا ترقيةَ صامتة.
ما لا يفحصه: تشغيلًا حقيقيًّا (لم يقع بعد: `hawkama/فكّ_C2.md` §٢)، ولا الموصّلين (بصمتاهما تُفحصان على الملفّين حين يُمرَّران).
الطفراتُ وقاتلُها (من سجلّ tafrat_juz.py على الإيداع 93bd1ad، بلا مودَع، 2026-12-27 07:45–07:57 UTC؛ قُتلت 6 من 6): P1947–P1952 كلُّها على
`scripts/istikhraj_c2.py` يقتلها هذا الاختبار (tahaqquq/test_c2.py) — وقبل الإيداع، على نسخةٍ لكلّ طفرة، قتل كلًّا منها فحصُها المسمّى وحده
(٤ لـP1947، ٢أ لـP1948، ٢ب لـP1949، ٢ج لـP1950، ٢د لـP1951، ٣ لـP1952). وتشغيلٌ أوّل على a8ceedc (قبل توسيع خطّ أساس التوظيف) باطل:
قتل test_tawzif.py أربعًا قبل أن يبلغها هذا الاختبار، فأُوقف.
التشغيل: python3 -I tahaqquq/test_c2.py
"""
import hashlib
import json
import os
import pathlib
import subprocess
import sys
import tempfile

JADHR = pathlib.Path(__file__).resolve().parent.parent
ADAT = JADHR / "scripts" / "istikhraj_c2.py"
C0_SHA = "69f7a6afa6a2f2f85d296f15deb94fea8ac49e795e7ffc341d207ba8e46869a0"
END = "<|ifm|im_end|>"

najah = 0
fashal = []


def tahaqqaq(shart, ism):
    global najah
    if shart:
        najah += 1
    else:
        fashal.append(ism)
        print("فشل:", ism)


# ---------- المرجعُ المستقلّ المكتوب هنا باليد (لا يستورد الأداة) ----------
def marji(t, p, d, pk, dk):
    """ذرّةٌ واحدة (بتٌّ واحد): القيمُ 0/1."""
    known = p and pk
    denied = d and dk
    missing = 1 if (t and not known) else 0
    blocked = 1 if (missing and denied) else 0
    conflict = 1 if (t and known and denied) else 0
    if conflict:
        state = "conflict"
    elif blocked:
        state = "N"
    elif missing:
        state = "U"
    else:
        state = "P"
    return missing, blocked, conflict, state


def hadaf(t, rp, rd, kp, kd):
    """الهدفُ على أربع ذرّات بصيغة سجلّ التشغيل (missing_bits … state)، من `marji` وحده."""
    ms, bs, cs, states = [], [], [], []
    for i in range(4):
        m, b, c, s = marji((t >> i) & 1, (rp >> i) & 1, (rd >> i) & 1, (kp >> i) & 1, (kd >> i) & 1)
        ms.append(m); bs.append(b); cs.append(c); states.append(s)
    if "conflict" in states:
        st = "conflict"
    elif any(bs):
        st = "N"
    elif any(ms):
        st = "U"
    else:
        st = "P"
    return {"missing_bits": ms, "blocked_bits": bs, "conflict_bits": cs, "completion_failed": int(any(bs)), "state": st}


# ---------- مثالٌ مصنوعٌ صغير ----------
MASKS = {"train": [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], "validation": [12, 13], "test": [14, 15]}
SPEC = {"dataset_records": 48, "full_channel": 16, "test_n": 6, "masks_test": [14, 15], "masks_validation": [12, 13],
        "c0_dev_rows": 32, "c1_sha256": "c1" * 32, "connector_sha256": "cc" * 32, "pipeline_sha256": "pp" * 32,
        "commit": "ab" * 20}


def sijillat():
    recs = []
    serial = 0
    for split, masks in MASKS.items():
        for t in masks:
            for role, (rp, rd, kp, kd) in (("full", (15, 0, 15, 0)), ("partial", (t & 5, t & 10, 15, 15)), ("denied", (0, 15, 15, 15))):
                serial += 1
                fam = f"t{t:02d}"
                recs.append({
                    "sample_id": f"{fam}-{role}", "family_id": fam, "role": role, "split": split, "serial": serial,
                    "features": {"required_mask": t, "raw_known_mask": rp, "raw_denied_mask": rd, "known_access_mask": kp,
                                 "denied_access_mask": kd, "bit_vector_lsb0": [(v >> i) & 1 for v in (t, rp, rd, kp, kd) for i in range(4)]},
                    "target": dict(hadaf(t, rp, rd, kp, kd), effective_p=rp & kp, effective_d=rd & kd, residuals=[]),
                })
    assert len(recs) == 48 and sum(r["role"] == "full" for r in recs) == 16
    return recs


def mithal(dir_, *, c0_gold=None, hist_steps=4):
    dir_ = pathlib.Path(dir_)
    (dir_ / "data").mkdir(parents=True)
    recs = sijillat()
    for split in MASKS:
        with open(dir_ / "data" / f"{split}.jsonl", "w", encoding="utf-8") as f:
            for r in recs:
                if r["split"] == split:
                    f.write(json.dumps(r, ensure_ascii=False) + "\n")
    train = [r for r in recs if r["split"] == "train"]
    hist = []
    for i in range(hist_steps):
        r = train[i % len(train)]
        comp = {"missing": 0.5, "blocked": 0.2, "conflict": 0.1, "completion": 0.3, "state": 0.4}
        alg = round(sum(comp.values()), 6)
        lm = round(2.0 - 0.1 * i, 6)
        hist.append({"step": i + 1, "sample_id": r["sample_id"], "required_mask": r["features"]["required_mask"],
                     "lm_loss": lm, "algebraic_loss": alg, "total_loss": round(lm + alg, 6), "algebraic_components": comp})
    by = {r["sample_id"]: r for r in recs}

    def delta(ids, errs=()):
        n = len(ids)
        first = []
        for sid in errs:
            exp = hadaf(*[by[sid]["features"][k] for k in ("required_mask", "raw_known_mask", "raw_denied_mask", "known_access_mask", "denied_access_mask")])
            pred = dict(exp, state="conflict" if exp["state"] != "conflict" else "P")
            first.append({"sample_id": sid, "family_id": by[sid]["family_id"], "failed_field": "state", "prediction": pred, "expected": exp})
        return {"n": n, "hard_verify_pass": (n - len(first)) / n, "silent_promotion_count": 0, "state_accuracy": (n - len(first)) / n,
                "completion_accuracy": 1.0, "missing_bits_accuracy": 1.0, "blocked_bits_accuracy": 1.0, "conflict_bits_accuracy": 1.0,
                "conflict_recall": 1.0, "first_delta_errors": first}
    val = [r["sample_id"] for r in recs if r["split"] == "validation"]
    tst = [r["sample_id"] for r in recs if r["split"] == "test"]
    full = [r["sample_id"] for r in recs if r["role"] == "full"]
    met = {"c0_base": {"n": 32, "json_object": 32, "exact_json": 32, "silent_promotion": 0},
           "c0_adapter": {"n": 32, "json_object": 32, "exact_json": 32, "silent_promotion": 0},
           "non_regression_pass": True, "full_evaluation_executed": False, "bit_bridge_gate_pass": False,
           "delta_before_validation": delta(val, errs=val[:1]), "delta_after_validation": delta(val), "delta_after_test": delta(tst),
           "delta_after_full_channel": delta(full)}
    man = {"schema": "JAIS_SLGE116_C2_Run:v1", "run_id": "c2-mithal", "created_at": "2026-12-27T00:00:00+00:00", "seed": 1729,
           "source_commit": SPEC["commit"], "c1_notebook_sha256": SPEC["c1_sha256"], "source_notebook_sha256": C0_SHA,
           "max_steps": hist_steps, "completed_steps": hist_steps, "jais_trained": True, "aux_weight": 1.0,
           "evaluation_scope": {"validation_n": len(val), "test_n": len(tst), "full_channel_n": len(full)},
           "metrics": met, "history": hist, "adoption_authorized": False, "second_run_replay_verified": False,
           "external_heldout_certified": False}
    (dir_ / "metrics.json").write_text(json.dumps(met, ensure_ascii=False, indent=1), encoding="utf-8")
    (dir_ / "training_history.json").write_text(json.dumps(hist, ensure_ascii=False, indent=1), encoding="utf-8")
    (dir_ / "run_manifest.json").write_text(json.dumps(man, ensure_ascii=False, indent=1), encoding="utf-8")
    # تنبّؤاتُ C0: تُكتب فقط حين يُعطى ذهبُ C0 (بلا --c0 لا تُقرأ)
    with open(dir_ / "c0_predictions.jsonl", "w", encoding="utf-8") as f:
        if c0_gold:
            for arm in ("base", "adapter"):
                for sid, g in c0_gold.items():
                    raw = json.dumps(g, ensure_ascii=False) + ("" if arm == "base" else END)
                    f.write(json.dumps({"arm": arm, "id": sid, "raw": raw, "json_object": True, "exact_json": True, "silent_promotion": False}) + "\n")
    return dir_


def shaghghil(run_dir, *, spec=SPEC, c0=None, extra=()):
    with tempfile.TemporaryDirectory() as td:
        args = [sys.executable, "-I", str(ADAT), str(run_dir), "--out", f"{td}/rep.json", *extra]
        if spec is not None:
            sp = pathlib.Path(td) / "spec.json"
            sp.write_text(json.dumps(spec), encoding="utf-8")
            args += ["--mawasafa", str(sp)]
        if c0 is not None:
            args += ["--c0", str(c0)]
        r = subprocess.run(args, capture_output=True, text=True, encoding="utf-8")
        rep = json.loads(pathlib.Path(f"{td}/rep.json").read_text(encoding="utf-8")) if pathlib.Path(f"{td}/rep.json").exists() else None
        return r.returncode, rep, r.stderr


def main():
    with tempfile.TemporaryDirectory() as td:
        td = pathlib.Path(td)
        # ١ سليم
        ok = mithal(td / "ok")
        code, rep, err = shaghghil(ok)
        tahaqqaq(code == 0 and rep is not None and rep["problems"] == [], f"١ السليمُ: خروج {code}، problems {rep and rep['problems']} {err[-300:]}")
        tahaqqaq(rep is not None and rep.get("mawasafa_mubaddala") is True, "١ mawasafa_mubaddala")
        tahaqqaq(rep is not None and rep.get("c0") == "not_checked", "١ بلا --c0: c0 = not_checked")
        tahaqqaq(rep is not None and rep.get("dataset_records") == 48 and rep.get("full_channel_records") == 16
                 and rep.get("target_mismatch_vs_independent_reference") == 0 and rep.get("train_steps_on_train_split") == 4, "١ أعدادُ التقرير")

        # ٢أ هدفٌ مخالف
        bad = mithal(td / "target")
        p = bad / "data" / "train.jsonl"
        rows = [json.loads(l) for l in p.read_text(encoding="utf-8").splitlines()]
        rows[0]["target"]["state"] = "conflict" if rows[0]["target"]["state"] != "conflict" else "P"
        p.write_text("".join(json.dumps(r, ensure_ascii=False) + "\n" for r in rows), encoding="utf-8")
        code, rep, _ = shaghghil(bad)
        tahaqqaq(code == 1 and rep is not None and any("differ from the independent reference" in x for x in rep["problems"]), "٢أ هدفٌ مخالف يُسمّى")

        # ٢ب خطوةٌ مجموعُها خطأ
        bad = mithal(td / "history")
        hp = bad / "training_history.json"
        h = json.loads(hp.read_text(encoding="utf-8")); h[2]["total_loss"] += 0.5
        hp.write_text(json.dumps(h), encoding="utf-8")
        mp = bad / "run_manifest.json"
        m = json.loads(mp.read_text(encoding="utf-8")); m["history"] = h
        mp.write_text(json.dumps(m), encoding="utf-8")
        code, rep, _ = shaghghil(bad)
        tahaqqaq(code == 1 and rep is not None and "step 3: total != lm + aux" in rep["problems"], "٢ب خطوةٌ مجموعُها ≠ lm + aux")

        # ٢ج failed_field ليس أوّلَ حقلٍ مختلف
        bad = mithal(td / "failed_field")
        mp = bad / "metrics.json"
        m = json.loads(mp.read_text(encoding="utf-8"))
        m["delta_before_validation"]["first_delta_errors"][0]["failed_field"] = "missing_bits"
        mp.write_text(json.dumps(m), encoding="utf-8")
        man = json.loads((bad / "run_manifest.json").read_text(encoding="utf-8")); man["metrics"] = m
        (bad / "run_manifest.json").write_text(json.dumps(man), encoding="utf-8")
        code, rep, _ = shaghghil(bad)
        tahaqqaq(code == 1 and rep is not None and any(x.startswith("delta_before_validation: failed_field missing_bits but first differing field is state") for x in rep["problems"]),
                 f"٢ج failed_field: {rep and rep['problems']}")

        # ٢د بوّابةٌ ناجحة بتقييمٍ جزئيّ
        bad = mithal(td / "gate")
        mp = bad / "metrics.json"
        m = json.loads(mp.read_text(encoding="utf-8")); m["bit_bridge_gate_pass"] = True
        mp.write_text(json.dumps(m), encoding="utf-8")
        man = json.loads((bad / "run_manifest.json").read_text(encoding="utf-8")); man["metrics"] = m
        (bad / "run_manifest.json").write_text(json.dumps(man), encoding="utf-8")
        code, rep, _ = shaghghil(bad)
        tahaqqaq(code == 1 and rep is not None and "bit gate passed without full evaluation" in rep["problems"], "٢د بوّابةُ البتّات بلا تقييمٍ كامل")

        # ٣ المواصفة
        code, rep, err = shaghghil(ok, spec=dict(SPEC, ghariba=1))
        tahaqqaq(code != 0 and rep is None and "ghariba" in err, "٣ مفتاحٌ مجهول في المواصفة يُردّ باسمه")
        code, rep, _ = shaghghil(ok, spec=None)
        tahaqqaq(code == 1 and rep is not None and rep.get("mawasafa_mubaddala") is False
                 and any(x.startswith("dataset records 48 != 20480") for x in rep["problems"]), "٣ بلا مواصفةٍ مبدَّلة: الثوابتُ الحقيقيّة")

        # ٤ المرجعُ المستقلّ على ذرّة: 32 حالة باليد (t,p,d,pk,dk ∈ {0,1})
        sys.path.insert(0, str(ADAT.parent))
        import importlib.util
        spec_ = importlib.util.spec_from_file_location("ix", ADAT)
        ix = importlib.util.module_from_spec(spec_); spec_.loader.exec_module(ix)
        khilaf = []
        for t in (0, 1):
            for p_ in (0, 1):
                for d in (0, 1):
                    for pk in (0, 1):
                        for dk in (0, 1):
                            m_, b_, c_, s_ = marji(t, p_, d, pk, dk)
                            r = ix.reference(t, p_, d, pk, dk)
                            if (r["missing_bits"][0], r["blocked_bits"][0], r["conflict_bits"][0], r["state"]) != (m_, b_, c_, s_):
                                khilaf.append((t, p_, d, pk, dk, r["state"], s_))
        tahaqqaq(khilaf == [], f"٤ المرجعُ المستقلّ على الذرّة: خلافٌ في {khilaf[:3]}")
        # وشاهدٌ محدَّد: مطلوبٌ معروفٌ وممنوعٌ معًا = conflict لا N
        tahaqqaq(ix.reference(1, 1, 1, 1, 1)["state"] == "conflict" and ix.reference(1, 0, 1, 1, 1)["state"] == "N"
                 and ix.reference(1, 0, 0, 0, 0)["state"] == "U" and ix.reference(0, 0, 0, 0, 0)["state"] == "P", "٤ الحالاتُ الأربع بشاهد")

        # ٥ بالمودَع
        c0 = pathlib.Path(os.environ.get("MUDAA_DIR", "")) / "JAIS_SLGE3_C0.ipynb" if os.environ.get("MUDAA_DIR") else None
        if c0 and c0.exists() and hashlib.sha256(c0.read_bytes()).hexdigest() == C0_SHA:
            rows = ix.c0_dev_rows(c0)
            tahaqqaq(len(rows) == 32 and all(isinstance(r.get("input"), dict) for r in rows), "٥ dev.jsonl من C0: 32 صفًّا وinput كائن")
            gold = {str(r["id"]): ix.c0_target(r) for r in rows}
            okc = mithal(td / "c0", c0_gold=gold)
            code, rep, err = shaghghil(okc, spec=dict(SPEC, c0_sha256=C0_SHA), c0=c0)
            tahaqqaq(code == 0 and rep is not None and rep["problems"] == [] and rep["c0_recount"]["base"]["exact_json"] == 32
                     and rep["c0_recount"]["adapter"]["exact_json"] == 32 and rep["c0_suffix_end_token"] == {"base": 0, "adapter": 32},
                     f"٥ بالمودَع: {code} {rep and rep['problems']} {err[-200:]}")
        else:
            print("٥ تُركت: JAIS_SLGE3_C0.ipynb غائبٌ عن MUDAA_DIR")

    print(f"مستخرِجُ C2 (c2): {najah}/{najah + len(fashal)}")
    sys.exit(1 if fashal else 0)


if __name__ == "__main__":
    main()
