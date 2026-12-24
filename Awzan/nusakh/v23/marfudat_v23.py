"""قناةُ الرفض (v23، R في PREREG_v23.md): سجلُّ «خارج القانون» — كلُّ كلمةٍ موسومةٍ في MASAQ ذهبُها خارج مرشَّحات علامتها
(بأداة v21 نفسِها: `alama`، `dhahab`، `muhadhat`، `MURASHSHAH`)، مجموعةً بالنمط (علامة ← ذهب) بعددها على الكلّ وعلى المحجوب
(السورُ التي يقبل رقمُها القسمةَ على 5) وأمثلةٍ بمواضعها؛ وفي كلّ نمطٍ عدُّ ما آخرُه نونٌ بعد واوٍ أو ياءٍ أو ألف (تنبّؤ ب).
ما في هذا السجلّ لا يبلغه وزنٌ بالقناع (`marfud_la_yublagh`)، فهو شاهدُ مراجعةٍ للجدول لا خطأٌ مكتوم.
يُشغَّل: python3 -I marfudat_v23.py  (يكتب marfudat_v23.json)"""
import collections, hashlib, importlib.util, json, os, re, sys

D = os.path.dirname(os.path.abspath(__file__))
V21 = os.path.join(os.path.dirname(D), "v21", "tadrib_v21.py")
OUT = os.path.join(D, "marfudat_v23.json")
AMTHILA = 8


def v21():
    spec = importlib.util.spec_from_file_location("tadrib_v21", V21)
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m


def huruf(w, T):
    """حروفُ الصورة بلا حركاتٍ ولا علاماتٍ قرآنيّة."""
    return [c for c in T.ANNOT.sub("", w) if c not in T.DIAC]


def nun_baad_madd(w, T):
    h = huruf(w, T)
    return len(h) >= 2 and h[-1] == "ن" and h[-2] in "اوىي"


def main():
    T = v21()
    rows, lines = T.load()
    ayat, gold, st = T.muhadhat(rows, lines)
    anmat = collections.OrderedDict()
    kull = mahjub = 0
    for (i, j), g in sorted(gold.items()):
        sura, aya = ayat[i][0]
        w = ayat[i][1][j]
        a = T.alama(w)
        if g in T.MURASHSHAH[a]:
            continue
        kull += 1
        mh = sura % 5 == 0
        mahjub += mh
        k = (a, T.HALAT[g])
        e = anmat.setdefault(k, {"alama": a, "dhahab": T.HALAT[g], "kull": 0, "mahjub": 0, "nun_baad_madd": 0, "amthila": []})
        e["kull"] += 1
        e["mahjub"] += mh
        e["nun_baad_madd"] += nun_baad_madd(w, T)
        if len(e["amthila"]) < AMTHILA:
            e["amthila"].append({"sura": sura, "aya": aya, "j": j, "kalima": T.ANNOT.sub("", w)})
    out = {
        "basmat": {"MASAQ": T.MASAQ_SHA, "mushaf": T.CORPUS_SHA},
        "muhadhat": st,
        "kalimat_mawsuma": len(gold),
        "kharij_alqanun": {"kull": kull, "mahjub": mahjub},
        "anmat": sorted(anmat.values(), key=lambda e: -e["kull"]),
        "jazm": {"kull": sum(e["kull"] for e in anmat.values() if e["dhahab"] == "jazm"),
                 "mahjub": sum(e["mahjub"] for e in anmat.values() if e["dhahab"] == "jazm")},
        "raf_fatha_kasra": {"kull": sum(e["kull"] for e in anmat.values() if e["dhahab"] == "raf" and e["alama"] in ("fatha", "kasra")),
                            "nun_baad_madd": sum(e["nun_baad_madd"] for e in anmat.values() if e["dhahab"] == "raf" and e["alama"] in ("fatha", "kasra"))},
    }
    json.dump(out, open(OUT, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print(json.dumps({k: v for k, v in out.items() if k != "anmat"}, ensure_ascii=False, indent=1))
    for e in out["anmat"]:
        print(e["alama"], "←", e["dhahab"], e["kull"], e["mahjub"], "نون بعد مدّ:", e["nun_baad_madd"],
              " ".join(x["kalima"] for x in e["amthila"][:5]))
    return out


if __name__ == "__main__":
    main()
