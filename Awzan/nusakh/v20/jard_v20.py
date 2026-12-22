"""جردُ طلب المالك (v20) على الوحدات آليًّا: لكلّ بندٍ ألفاظُه، والوحداتُ التي تذكرها في A116 وفي أوزان، وعددُ مبرهناتها،
وهل الوحدةُ مسجّلةٌ في CLAUDE.md. الجردُ حضورُ لفظٍ ومبرهنات، لا حكمٌ بأنّ البندَ مكتمل."""
from __future__ import annotations

import glob
import json
import os
import re

A116 = "/home/claude/saleh1967/alghanem/formal/a116/A116"
AWZ = ["/home/claude/awzan/lean", "/home/claude/awzan21/lean"]
CLAUDE = "/home/claude/saleh1967/alghanem/CLAUDE.md"

BUNUD = [
    ("اكتمالُ اللفظ المفرد من 116", ["كلُّ لفظ", "kull_lafz", "kull_jumla"]),
    ("الأجناسُ وسلالاتُها وسلاسلُها وأنواعُها وفصائلُها", ["سلالة", "سلالات", "فصيلة", "فصائل", "الجنس"]),
    ("القابليّاتُ والخواصّ والصفات", ["قابليّة", "القابليّات", "خاصّة", "الخواصّ"]),
    ("المصدرُ والمشتقّات (فاعل، مفعول، زمان، مكان، آلة)", ["اسم الفاعل", "اسمُ الفاعل", "اسم المفعول", "اسمُ المفعول", "اسم الآلة", "اسمُ الآلة", "المصدر"]),
    ("الضمائرُ والإشارةُ والموصولُ والاستفهامُ والمبنيّات", ["ضمير", "الإشارة", "موصول", "استفهام"]),
    ("ظرفا الزمان والمكان", ["ظرف"]),
    ("الماضي وأوزانُه والمضارعُ والأمرُ والمجهولُ والمجرّدُ والمزيد", ["فَعَلَ", "المضارع", "الأمر", "المجهول", "المزيد"]),
    ("الجامدُ والمشتقّ والأعجميُّ والممنوعُ من الصرف والأعلام", ["جامد", "أعجمي", "العجمة", "الممنوع", "ممنوع", "العلم"]),
    ("التذكيرُ والتأنيث", ["التأنيث", "مؤنّث", "مذكّر"]),
    ("العددُ والعدُّ والمعدود", ["المعدود", "معدود"]),
    ("المعرفةُ والنكرة", ["نكرة", "النكرة"]),
    ("دلالاتُ المطابقة والتضمّن والالتزام من المعاجم", ["المطابقة", "التضمّن", "الالتزام"]),
    ("الكلّيُّ والجزئيّ والمتواطئ والمتباين والمشكّك والمترادف", ["كلّيّ", "جزئيّ", "متواطئ", "متباين", "مشكّك", "مترادف", "ترادف"]),
    ("المنقولُ والحقائقُ الثلاث", ["منقول", "لغويّة", "شرعيّة", "عرفيّة", "الاصطلاح"]),
    ("العواملُ المئة", ["العوامل المائة", "العواملُ المائة", "العوامل المئة", "Awamil"]),
    ("أنماطُ الجملة الاسميّة والفعليّة وشبه الجملة", ["الجملة الاسميّة", "الجملةُ الاسميّة", "شبه الجملة", "شبهُ الجملة"]),
]


def jarrid(t):
    """يُنزع التشكيلُ (والشدّة) من النصّ واللفظ قبل البحث، فلا يفوت «مشكك» إن كُتب بلا شدّة."""
    return re.sub("[\u064b-\u0652]", "", t)


def files():
    out = sorted(glob.glob(os.path.join(A116, "*.lean")))
    for d in AWZ:
        out += sorted(f for f in glob.glob(os.path.join(d, "Awzan*.lean")))
    return out


def main():
    reg = open(CLAUDE, encoding="utf-8").read()
    F = {f: jarrid(open(f, encoding="utf-8").read()) for f in files()}
    B = [(b, list(dict.fromkeys(jarrid(t) for t in ts))) for b, ts in BUNUD]
    rows = []
    for bund, terms in B:
        hits = []
        for f, txt in F.items():
            n = sum(txt.count(t) for t in terms)
            if n:
                mod = os.path.basename(f)[:-5]
                hits.append({"wahda": ("A116." if f.startswith(A116) else "") + mod, "dhikr": n,
                             "mubarhanat": len(re.findall(r"^theorem ", txt, re.M)),
                             "fi_sijill": (f"A116.{mod}" in reg or f"`{mod}`" in reg) if f.startswith(A116) else None})
        hits.sort(key=lambda h: -h["dhikr"])
        per = {t: sum(1 for txt in F.values() if t in txt) for t in terms}
        rows.append({"band": bund, "wahdat": hits[:6], "adad_wahdat": len(hits), "kull_lafz": per})
    json.dump(rows, open("/home/claude/awzan21/jard_v20.json", "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    for r in rows:
        top = "، ".join(f"{h['wahda']} ({h['mubarhanat']})" for h in r["wahdat"][:4]) or "—"
        zero = [t for t, n in r["kull_lafz"].items() if n == 0]
        print(f"{r['band']}: {r['adad_wahdat']} وحدة | {top}" + (f" | لا وحدةَ تذكر: {'، '.join(zero)}" if zero else ""))


if __name__ == "__main__":
    main()
