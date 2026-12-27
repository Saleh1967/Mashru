"""جسرا التوريث والترقيع وإغلاقُ سلّم SLGE (Nizam/JisrTawrith.lean، والأداةُ `jabr --iqfal`، وليفُ المبرهنات `tahaqquq/lif_mubarhanat.py`).

**وسمُ التوقّعات.** كتبها البنّاءُ باليد: (١) بتّاتُ الأرقام بالحساب (32 = 0100000، 72 = 1001000، 104 = 1101000، 106 = 1101010،
59 = 0111011، 75 = 1001011)، والحاملُ والحالةُ بقسمة الرقم على 4، ومخرجُ الحامل من جدول المخارج (`SLGE.makharijSizes`:
[3,2,2,1,1,3,1,1,1,1,3,3,3,1,3]) بعدّ مجاميعه؛ وأحكامُ «كَتَبَ» و«بِنْتْ» و«كَتَبَ بِنْتْ» هي شواهدُ `shahid_kalima` و`shahid_jumla`
في Nizam/JabrTadriji.lean (مبرهنةٌ قبل الأداة)؛ **وصيغةُ الأسطر (الأعمدةُ والفواصل) كُتبت بعد أن رأى البنّاءُ مخرجَ الأداة**، حارسُ تراجع.
(٢) الليفُ المباشر لكلّ مبرهنةٍ من الثلاث عشرة قُرئ من نصّ برهانها في Nizam/JisrTawrith.lean (أسماءُ المبرهنات التي يستدعيها)، لا من
مخرج الأداة؛ والليفُ الكامل لـ`jisr_amud` من براهين `nazil_murakhkhas` و`nazil_mani` و`rukhsa_P_iff` و`rukhsa_N_iff` في Nizam/JabrTadriji.lean
(قُرئت في الجلسة). وعددُ الفروض من عبارة كلّ مبرهنة. والقطعةُ بنيةٌ على أحكامٍ قائمة لا ضابطَ مجمَّدَ لها (عدُّها خارج البند 2أ قراءةُ
البنّاء تنتظر إمضاءَ المالك).

١. `jabr --iqfal 32,72,104 106,59,75`: لكلّ خانةٍ بتّاتُها وفكُّها ورقمُ حاملها وحالتها ومخرجُه وترخيصُ الطبقتين، ثمّ سطرا الكلمتين وسطرُ
   الجملة بنصّها (كلُّها مرخَّصة).
٢. خانةٌ ليست دون 116 (116 = 29×4): بتّاتُها `خارج_116` وفكُّها `-` والحاملُ 29 والمخرجُ 15 ممتنعان؛ والكلمةُ بلا تقطيع فالجملةُ «لا حكم».
٣. الاستعمالُ الخاطئ (بلا كلمات، أو خلايا ليست أعدادًا) يخرج 2 بلا سطرٍ في المخرج.
٤. الليفُ (من بيئة Lean على `Nizam.JisrTawrith`): الليفُ المباشر لكلّ مبرهنةٍ من الثلاث عشرة هو ما يستدعيه برهانُها بعينه، وعددُ فروضها
   من عبارتها؛ والليفُ الكامل لـ`jisr_amud` عشرٌ بأسمائها؛ **وجسرا التوريث والترقيع مستقلّان:** لا شيءَ من `Madlul.NaqsWiratha` في ليف
   `bridge_no_inheritance` ولا من `Nizam.JabrTadriji` في ليف `bridge_no_patch`.
٥. الملفُّ فيه ثلاثَ عشرةَ مبرهنةً عامّة بأسمائها، ولكلٍّ سطرُ `#print axioms` في Audit.lean (فحصُ نصٍّ، بلا طفرة).

الطفرات (`tahaqquq/tafrat.json`) P1960–P1967، وقاتلُها من سجلّ `python3 -I tahaqquq/tafrat_juz.py . P1960… P1967` على `f22b694` (الاختباراتُ فيه 76؛
قُتلت 8 من 8): P1960–P1963 (أربعٌ على `Nizam/JisrTawrith.lean`: قانونُ الانقطاع «≠ P»، والمحلّيّةُ بـ«<»، وحدُّ الخانة 115، وثنائيّةُ الجملة بـ«U»)
قتلها `lake build (Nizam/JisrTawrith.lean)`؛ وP1964–P1965 (اثنتان على `Qari/Jabr.lean`: قلبُ الحامل والحالة في ترخيص الخانة، وقلبُ البتّات) وP1966–P1967
(اثنتان على `tahaqquq/lif_mubarhanat.py`: عدُّ كلّ متغيّرٍ فرضًا، وعدُّ التعريفات مبرهنات) قتلها هذا الاختبار. ولا يُعزل فحصُ كلٍّ من الأربع وحده
(سجلُّ `tafrat_juz.py` يسمّي الاختبارَ لا القسم)، معلَن؛ وطفرتا الأداة يقتلهما ١ و٢ معًا، وطفرتا الليف يقتلهما ٤. وP1968 (سطرُ الجملة بلا تقطيعٍ في
`--iqfal` «ممتنع»؛ سطرُه كُتب بغير صيغة سطر `--khalaya` لأنّ البوّابة ٤ب ردّت نصَّ P1771 واقعًا مرّتين) قتلها هذا الاختبار (٢) على الشجرة بعد `a259adc`
(قُتلت 2 من 2 مع P1771 التي قتلها `test_jabr.py`).
التشغيل: python3 -I tahaqquq/test_jisr_tawrith.py
"""
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "tahaqquq"))
import lif_mubarhanat as L  # noqa: E402

JABR = os.path.join(ROOT, ".lake", "build", "bin", "jabr")
JT = "Nizam.JisrTawrith."
JB = "Nizam.JabrTadriji."
NW = "Madlul.NaqsWiratha."

# ٤. الليفُ المباشر من نصّ البراهين، وعددُ الفروض من العبارات.
LIF = {
    "wa_U": (1, set()),
    "kull_U": (2, {JB + "kull_P", JB + "kull_N"}),
    "inqita_yasad": (3, {JT + "kull_U", JT + "wa_U"}),
    "inqita_la_yurakhkhas": (1, {JB + "rukhsa_P_iff"}),
    "bridge_no_inheritance": (0, {JB + "rukhsa_N_iff", JT + "inqita_yasad", JB + "rukhsa_mahalli", JB + "rukhsa_P_iff"}),
    "jisr_amud": (0, {JB + "nazil_murakhkhas", JB + "nazil_mani"}),
    "iqfal_qubul": (0, {JB + "mem_qubul"}),
    "bridge_no_patch": (0, {NW + "hifz_kharij", NW + "la_tasarrub", NW + "la_ikhtira"}),
    "naqs_yasad": (1, {NW + "naqs_qat"}),
    "naqs_la_yusqat_illa_bi_malik": (2, {NW + "naqs_qat"}),
    "khaliya_bitat": (1, {JB + "rukhsa_khaliya", JB + "rukhsa_P_iff", "SLGE.cell_range", "SLGE.cell_dec_enc",
                          "Nizam.Bitat.khaliya7_length", "Nizam.Bitat.minBitat7_khaliya7"}),
    "maqta_khalaya": (1, {JB + "rukhsa_maqta_P", JB + "rukhsa_P_iff", "SLGE.syl_dec_enc"}),
    "iqfal_slge": (0, {JB + "rukhsa_P_iff", JB + "ite_P", JB + "thunaiya", JB + "rukhsa_kalima", JT + "maqta_khalaya", JT + "khaliya_bitat"}),
}
# الليفُ الكامل لـjisr_amud: ما يستدعيه nazil_murakhkhas (rukhsa_P_iff، wujud، ghayr_khali) وnazil_mani (rukhsa_N_iff)،
# وrukhsa_P_iff (Phi.wa_P، kull_P) وrukhsa_N_iff (Phi.wa_N، kull_N).
JISR_AMUD_KAMIL = {JB + "nazil_murakhkhas", JB + "nazil_mani", JB + "rukhsa_P_iff", JB + "rukhsa_N_iff", JB + "wujud",
                   JB + "ghayr_khali", JB + "kull_P", JB + "kull_N", "Nizam.Phi.wa_P", "Nizam.Phi.wa_N"}


def jabr(*args):
    r = subprocess.run([JABR, *args], capture_output=True, text=True, timeout=600)
    return r.returncode, r.stdout


def fahs_iqfal(fails):
    code, out = jabr("--iqfal", "32,72,104", "106,59,75")
    want = [
        "khaliya\t1\t1\t32\t0100000\t32\t8,0\t4,0\tمرخَّص\tمرخَّص",
        "khaliya\t1\t2\t72\t1001000\t72\t18,0\t10,2\tمرخَّص\tمرخَّص",
        "khaliya\t1\t3\t104\t1101000\t104\t26,0\t14,0\tمرخَّص\tمرخَّص",
        "kalima\t1\t32,72,104\t(0,24,0,0) (0,54,0,0) (0,78,0,0)\tمرخَّص مرخَّص مرخَّص\tمرخَّص مرخَّص مرخَّص\tمرخَّص",
        "khaliya\t2\t1\t106\t1101010\t106\t26,2\t14,0\tمرخَّص\tمرخَّص",
        "khaliya\t2\t2\t59\t0111011\t59\t14,3\t8,0\tمرخَّص\tمرخَّص",
        "khaliya\t2\t3\t75\t1001011\t75\t18,3\t10,2\tمرخَّص\tمرخَّص",
        "kalima\t2\t106,59,75\t(4,80,13,18)\tمرخَّص مرخَّص مرخَّص\tمرخَّص\tمرخَّص",
        "jumla\tمرخَّص",
    ]
    if code != 0 or out.splitlines() != want:
        fails.append("١ مخرجُ --iqfal على «كَتَبَ بِنْتْ» غيرُ المتوقَّع:\n" + out)
    code, out = jabr("--iqfal", "116,59,75")
    want = [
        "khaliya\t1\t1\t116\tخارج_116\t-\t29,0\t15,0\tممتنع\tممتنع",
        "khaliya\t1\t2\t59\t0111011\t59\t14,3\t8,0\tمرخَّص\tمرخَّص",
        "khaliya\t1\t3\t75\t1001011\t75\t18,3\t10,2\tمرخَّص\tمرخَّص",
        "kalima\t1\t116,59,75\tlaTaqti",
        "jumla\tلا حكم\tkalimaBilaTaqti",
    ]
    if code != 0 or out.splitlines() != want:
        fails.append("٢ مخرجُ --iqfal على خانةٍ ليست دون 116 غيرُ المتوقَّع:\n" + out)
    for args in (["--iqfal"], ["--iqfal", "3x"], ["--iqfal", "32,72", "a,b"]):
        code, out = jabr(*args)
        if code != 2 or out != "":
            fails.append(f"٣ الاستعمالُ الخاطئ {args}: الخروجُ {code} والمخرجُ {out!r}")


def fahs_lif(fails):
    try:
        jadwal = L.istikhraj(["Nizam.JisrTawrith"])
    except RuntimeError as e:
        fails.append("٤ " + str(e))
        return 0
    kamil = L.lif_kamil(jadwal)
    for ism, (nh, deps) in LIF.items():
        k = JT + ism
        if k not in jadwal:
            fails.append(f"٤ {ism} ليست في الجدول")
            continue
        w, nh2, d2 = jadwal[k]
        if nh2 != nh:
            fails.append(f"٤ فروضُ {ism}: {nh2} والمتوقَّع {nh}")
        if set(d2) != deps:
            fails.append(f"٤ ليفُ {ism} المباشر: زائد {sorted(set(d2) - deps)}، ناقص {sorted(deps - set(d2))}")
    if kamil.get(JT + "jisr_amud") != JISR_AMUD_KAMIL:
        fails.append(f"٤ الليفُ الكامل لـjisr_amud: {sorted(kamil.get(JT + 'jisr_amud', set()))}")
    for ism, ghayr in (("bridge_no_inheritance", NW), ("bridge_no_patch", JB)):
        bad = sorted(x for x in kamil.get(JT + ism, set()) if x.startswith(ghayr))
        if bad:
            fails.append(f"٤ ليفُ {ism} يستعمل {bad}")
    return len(jadwal)


def fahs_nass(fails):
    src = open(os.path.join(ROOT, "Nizam", "JisrTawrith.lean"), encoding="utf-8").read()
    asma = re.findall(r"^theorem (\S+)", src, re.M)
    if sorted(asma) != sorted(LIF):
        fails.append(f"٥ مبرهناتُ الملفّ {sorted(asma)} لا تطابق القائمة")
    audit = open(os.path.join(ROOT, "Audit.lean"), encoding="utf-8").read()
    for ism in LIF:
        if f"#print axioms {JT}{ism}\n" not in audit:
            fails.append(f"٥ لا سطرَ في Audit.lean لـ{ism}")


def main():
    fails = []
    if not os.path.exists(JABR):
        print("jabr غيرُ مبنيّ: lake build jabr")
        return 1
    fahs_iqfal(fails)
    n = fahs_lif(fails)
    fahs_nass(fails)
    if fails:
        print("\n".join(fails))
        print(f"جسرُ التوريث: فشل {len(fails)}")
        return 1
    print(f"جسرُ التوريث: --iqfal على «كَتَبَ بِنْتْ» و116، وليفُ 13 مبرهنةٍ من بيئة Lean ({n} مبرهنةً في البيئة)، والمبرهناتُ في Audit.lean: 0 فشل")
    return 0


if __name__ == "__main__":
    sys.exit(main())
