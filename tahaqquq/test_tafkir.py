"""محرّكُ المصفوفات المعرفيّة منقولًا إلى Lean (Aql/TafkirMuharrik.lean، والأداة `tafkir` من Qari/Tafkir.lean).

**وسمُ المطابقة.** «مطابَق» على شاهد العرض وحده: التوقّعاتُ مخرجُ ملفّ المالك نفسِه (`knowledge_matrix_engine.py --demo`، نسختُه المثبّتة
ببصمتها في tahaqquq/tafkir/)، لا شيفرةُ Lean ولا يدُ البنّاء؛ ويحوّل هذا الاختبارُ JSON الملفّ إلى صيغة أسطر الأداة. فهو يشهد أنّ النقلَ يعيد
لقطاتِ العرض الأربع كاملةً، لا أنّه يساوي الملفَّ على كلّ مدخل.
١. بصمةُ النسخة المثبّتة هي بصمةُ الملفّ المرفوع في الجلسة (2026-12-09).
٢. أسطرُ `tafkir` هي أسطرُ الملفّ محوَّلةً، سطرًا سطرًا وبترتيبها، وسطرُ الأسرار «checks passed» (والملفُّ يطبع "checks": "passed" بعد أسراره).
٣. **حرّاسُ تراجعٍ** على مخرجٍ رآه البنّاء، لا توقّعاتٌ مستقلّة: معانيها من أسرار العرض في الملفّ (السحبُ فعلُه «review_withdrawal_and_replace»،
   وتغيّرُ النطاق يقدّم «rule-scope:R-melt» وفجوتُه «scope_location» وحدها)، لكنّ أسطرَها بصيغة الأداة ودرجتِها وفجوتِها (12، «active_witness»)
   كُتبت بعد رؤية مخرج `tafkir`؛ والمتّجهُ في غير موضعه «missing» ليس في أسرار العرض. فهي تحرس هذه الأسطرَ من التغيّر لا غير.

الطفرات وقاتلُها (بـtafrat_juz.py على شجرة العمل فوق 08978c3 بتصحيحات المراجعة الثالثة، 08:55 UTC، قبل إيداعها، 12 من 12؛ والفرقُ بعدها هذا
الرأسُ وحده): يقتلها
البناء — P1685–P1689 (Aql/Tafkir.lean)، وP1690 وP1691 وP1695 وP1696 (Aql/TafkirMuharrik.lean)؛ ويقتلها هذا الاختبار — P1692 (درجةُ الإصلاح +3)،
وP1693 (المتّجهُ بلا فحص الموضع)، وP1694 (أسرارٌ معطوبة: يُطبع «checks failed»).
التشغيل: python3 -I tahaqquq/test_tafkir.py
"""
import hashlib
import json
import pathlib
import subprocess
import sys

JADHR = pathlib.Path(__file__).resolve().parent.parent
TAFKIR = JADHR / ".lake" / "build" / "bin" / "tafkir"
MUHARRIK = JADHR / "tahaqquq" / "tafkir" / "knowledge_matrix_engine.py"
BASMA = "d8c964b52d2fd581a62b016ce18bbe2380c2c949ad99c7dfc77623975ea06708"
LAQATAT = ["baseline", "missing_witness", "withdrawn_witness", "scope_changed"]

najah = 0
fashal = []


def tahaqqaq(shart, wasf):
    global najah
    if shart:
        najah += 1
    else:
        fashal.append(wasf)


def wasl(l):
    return "|".join(l)


def daraja(x):
    if x is None:
        return "-"
    return str(int(x)) if float(x) == int(x) else str(x)


def hawwil(d):
    """JSON الملفّ ← أسطرُ الأداة."""
    out = []
    for n in LAQATAT:
        s = d[n]
        t = s["next_step"]
        out.append("\t".join([n, "next", t["status"], t["next_concept"] or "-", t["action"],
                              daraja(t.get("score")), wasl(t["reason"])]))
        for kind, key in (("concept", "concepts"), ("rule", "rules")):
            for i, v in s[key].items():
                out.append("\t".join([n, kind, i, v["status"], wasl(v["gaps"])]))
        for i, v in s["rule_evaluations"].items():
            out.append("\t".join([n, "eval", i, v["status"], wasl(v.get("gaps", [])), wasl(v.get("blockers", [])),
                                  wasl(v.get("missing_conditions", [])), v.get("conclusion") or "-"]))
        for kind, key in (("vector", "vectors"), ("case", "cases")):
            for i, v in s[key].items():
                out.append("\t".join([n, kind, i, v["status"], wasl(v["gaps"])]))
    out.append("checks\t" + d["checks"])
    return out


def main():
    # ١
    tahaqqaq(hashlib.sha256(MUHARRIK.read_bytes()).hexdigest() == BASMA, "١ بصمةُ النسخة المثبّتة")
    # ٢
    p = subprocess.run([sys.executable, "-I", str(MUHARRIK), "--demo"], capture_output=True, text=True, timeout=120)
    tahaqqaq(p.returncode == 0, "٢ الملفّ يعمل")
    mutawaqqa = hawwil(json.loads(p.stdout)) if p.returncode == 0 else []
    q = subprocess.run([str(TAFKIR)], cwd=JADHR, capture_output=True, text=True, timeout=120)
    tahaqqaq(q.returncode == 0, "٢ الأداة تعمل")
    makhraj = q.stdout.splitlines()
    tahaqqaq(len(makhraj) == len(mutawaqqa), f"٢ عددُ الأسطر {len(makhraj)} ≠ {len(mutawaqqa)}")
    for i, (a, b) in enumerate(zip(makhraj, mutawaqqa)):
        tahaqqaq(a == b, f"٢ السطر {i + 1}: {a!r} ≠ {b!r}")
    # ٣ حرّاسُ تراجع (كُتبت بعد رؤية المخرج)
    s = set(makhraj)
    tahaqqaq("withdrawn_witness\tnext\tmissing\tphase-change\treview_withdrawal_and_replace\t12\tactive_witness" in s,
             "٣ فعلُ السحب")
    tahaqqaq("scope_changed\tnext\tmissing\trule-scope:R-melt\tverify_or_extend_rule_scope\t12\tscope_location" in s,
             "٣ تغيّرُ النطاق")
    tahaqqaq("scope_changed\trule\tR-melt\tmissing\tscope_location" in s, "٣ فجوةُ النطاق وحدها")
    tahaqqaq("scope_changed\tvector\tP-melt\tmissing\tscope_location" in s, "٣ المتّجهُ في غير موضعه")
    tahaqqaq(makhraj[-1:] == ["checks\tpassed"], "٣ الأسرار")
    for f in fashal:
        print("فشل:", f)
    print(f"محرّك المصفوفات المعرفيّة (tafkir): {najah}/{najah + len(fashal)}")
    sys.exit(1 if fashal else 0)


if __name__ == "__main__":
    main()
