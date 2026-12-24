"""حذفُ القانون (v23، H في PREREG_v23.md): تدريبُ v21 نفسُه (`tadrib_v21.tadrib`، بلا تعديل) بقناعٍ وبلا قناع، والقياسُ بـ`qiyas` نفسِه،
على المودَع نفسِه والتقسيم نفسِه؛ فيُحفظ الرقمان قبلُ وبعدُ: «بقناع» يُقارَن بـ`tadrib_v21.json` المحفوظ، و«بلا قناع» الرقمُ الذي لم يكن
محفوظًا (v21 لا يكتبه). يُشغَّل: python3 -I hadhf_v23.py  (يكتب hadhf_v23.json؛ دقائق)"""
import importlib.util, json, os

import numpy as np

D = os.path.dirname(os.path.abspath(__file__))
V21D = os.path.join(os.path.dirname(D), "v21")
OUT = os.path.join(D, "hadhf_v23.json")


def v21():
    spec = importlib.util.spec_from_file_location("tadrib_v21", os.path.join(V21D, "tadrib_v21.py"))
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m


def main():
    T = v21()
    rows, lines = T.load()
    ayat, gold, st = T.muhadhat(rows, lines)
    allx = list(range(len(ayat)))
    tr = [i for i in allx if ayat[i][0][0] % 5 != 0]
    te = [i for i in allx if ayat[i][0][0] % 5 == 0]
    out = {"basmat": {"MASAQ": T.MASAQ_SHA, "mushaf": T.CORPUS_SHA}, "muhadhat": st, "dhahab": len(gold)}
    for ism, mask_on in (("bi_qina", True), ("bila_qina", False)):
        m_all = T.tadrib(ayat, allx, mask_on=mask_on)
        m_tr = T.tadrib(ayat, tr, mask_on=mask_on)
        e_all = T.qiyas(ayat, gold, m_all, allx)
        e_held = T.qiyas(ayat, gold, m_tr, te)
        e_held["ayat_tadrib"], e_held["ayat_qiyas"] = len(tr), len(te)
        out[ism] = {"E_all": e_all, "E_held": e_held, "A_all": np.round(m_all["A"], 3).tolist()}
        print(ism, json.dumps({"E_all": e_all, "E_held": e_held}, ensure_ascii=False))
    q = json.load(open(os.path.join(V21D, "tadrib_v21.json"), encoding="utf-8"))
    jr = json.loads(json.dumps(out["bi_qina"], ensure_ascii=False))   # الصفوفُ قوائمَ كما في الملفّ المحفوظ
    out["mutabaqa_v21"] = {k: jr[k] == q[k] for k in ("E_all", "E_held", "A_all")}
    print("مطابقة tadrib_v21.json:", out["mutabaqa_v21"])
    json.dump(out, open(OUT, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    return out


if __name__ == "__main__":
    main()
