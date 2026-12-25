"""النِّسَبُ الثلاث بلفظ ج3 (السطر 363): الإسنادية، التقييدية، الإضافية، على أدوار MASAQ في المصحف كلّه.

الجدولُ معلن. وعلى كلّ دورٍ واحدٌ من خمسة:

| القسم | ما يدخله |
|---|---|
| الإسنادية | المسندُ والمسندُ إليه |
| التقييدية | قيدٌ على مسندٍ أو حدّ |
| الإضافية | المضافُ إليه، والمجرورُ بحرف الإضافة («تفضي بمعاني الأفعال إلى الأسماء»، ج3 السطر 467) |
| تابع | يرث نسبةَ متبوعه |
| أداة | عاملٌ أو حرفٌ لا نسبةَ له |

وما لم يُعيَّن يُسمّى.

ومعادلةُ رأس الإسناد تُقاس على كلّ آية:

* كلُّ مسندٍ إليه يقابله مسند: مبتدأ ↔ خبر، وفاعلٌ أو نائبُه ↔ فعل.
* الرأسُ ما لا يقع في محلّ (Phrasal_Function فارغ)."""
import csv, hashlib, json
from collections import Counter

C = "/home/claude/saleh1967/alghanem/corpora/"
ISNAD = ("مبتدأ", "خبر", "فاعل", "نائب فاعل", "اسم حرف ناسخ", "خبر حرف ناسخ", "اسم فعل ناسخ", "خبر فعل ناسخ",
         "اسم لا النافية للجنس", "خبر لا النافية للجنس", "فعل ماضٍ", "فعل مضارع", "فعل أمر")
TAQYID = ("مفعول", "نائب عن مفعول", "حال", "تمييز", "ظرف", "مستثنى", "منادى", "نعت")
IDAFA = ("مضاف إليه", "اسم مجرور")
TABI = ("اسم معطوف", "بدل", "توكيد", "معطوف")
ADAT = ("حرف", "أداة", "كافة ومكفوفة", "لا النافية", "لا الناهية", "ما العاملة", "اسم فعل")


def nisba(role):
    if not role:
        return None
    if role == "حروف مقطعة":
        return "مقطّعة"
    if role.startswith(IDAFA):
        return "إضافية"
    if role.startswith(TABI):
        return "تابع"
    if role.startswith(ADAT) and not role.startswith(("اسم فعل ناسخ",)):
        return "أداة"
    if role.startswith(ISNAD):
        return "إسنادية"
    if role.startswith(TAQYID):
        return "تقييدية"
    return None


def main():
    raw = open(C + "MASAQ.csv", "rb").read()
    assert hashlib.sha256(raw).hexdigest() == "d43d2a813afbe0490254bb26623d6041ed352a273d333e731ddbcda3bd0b6f3a"
    rd = csv.reader(raw.decode("utf-8-sig").splitlines())
    h = next(rd); ix = {k: i for i, k in enumerate(h)}
    st, by, unk, per_ayah = Counter(), Counter(), Counter(), Counter()
    for r in rd:
        if len(r) < len(h) or r[ix["Morph_type"]] not in ("Stem", "Other_i3rab"):
            continue
        role = r[ix["Syntactic_Role"]].strip()
        st["n"] += 1
        n = nisba(role)
        if n is None:
            st["unassigned"] += 1; unk[role] += 1
            continue
        by[n] += 1
        key = (r[ix["Sura_No"]], r[ix["Verse_No"]])
        if role.startswith(("مبتدأ", "اسم حرف ناسخ", "اسم فعل ناسخ", "اسم لا النافية")):
            per_ayah[key + ("مسند إليه اسمي",)] += 1
        elif role.startswith(("خبر",)):
            per_ayah[key + ("مسند اسمي",)] += 1
        elif role.startswith(("فاعل", "نائب فاعل")):
            per_ayah[key + ("مسند إليه فعلي",)] += 1
        elif role.startswith(("فعل",)):
            per_ayah[key + ("مسند فعلي",)] += 1
    ayat = {k[:2] for k in per_ayah}
    heads = sum((per_ayah[a + ("مسند فعلي",)] + per_ayah[a + ("مسند اسمي",)]) >= 1 for a in ayat)
    res = {"stat": dict(st), "assigned_pct": round(100 * (st["n"] - st["unassigned"]) / st["n"], 3),
           "by_nisba": dict(by.most_common()), "unassigned_top": unk.most_common(12),
           "ayat_with_isnad": len(ayat), "ayat_with_a_head": heads}
    json.dump(res, open("nisab.json", "w"), ensure_ascii=False, indent=1)
    print(json.dumps(res, ensure_ascii=False))


if __name__ == "__main__":
    main()
