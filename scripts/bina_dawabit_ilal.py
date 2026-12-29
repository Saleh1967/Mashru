"""مولِّدُ ضابط «من الأصل إلى الصورة» وشواهد البنّاء (Jisr/IlalIdgham.lean).

python3 -I scripts/bina_dawabit_ilal.py [--check]
- من tahaqquq/dawabit/ilal/cases.json (المجمَّد): Jisr/IlalDawabit.lean، الحالاتُ خلايا وخانات.
- من tahaqquq/ilal_amthila.txt: Jisr/IlalShawahid.lean، أمثلةُ البنّاء (ليست ضابطًا).
الكتابةُ كتابةُ wasf.md: كلُّ حرفٍ بحركته، والمدُّ بلا علامة، وهمزةُ الوصل ألفٌ بحركتها، و«آ» همزةٌ وألف، والألفُ بعد واو الجماعة لا تُنطق.
"""
import json
import pathlib
import sys

JADHR = pathlib.Path(__file__).resolve().parent.parent
H = ['ء', 'ه', 'ا', 'ع', 'ح', 'غ', 'خ', 'ق', 'ك', 'ج', 'ش', 'ي', 'ض', 'ل', 'ن', 'ر', 'ط', 'د', 'ت', 'ز', 'س', 'ص', 'ظ', 'ذ', 'ث', 'ف', 'ب', 'م', 'و']
HAR = {'\u064e': 0, '\u064f': 1, '\u0650': 2, '\u0652': 3}
SHADDA = '\u0651'
FAL = {'ف': 0, 'ع': 1, 'ل': 2}


def khalaya(s):
    """نصٌّ بكتابة المواصفة ← أزواجُ (حامل، حالة)؛ وما خالفها ValueError باسمه."""
    toks, i = [], 0
    while i < len(s):
        c, m = s[i], ''
        i += 1
        while i < len(s) and (s[i] in HAR or s[i] == SHADDA):
            m += s[i]
            i += 1
        toks.append((c, m))
    out = []
    for k, (c, m) in enumerate(toks):
        h = [HAR[x] for x in m if x in HAR]
        sh = SHADDA in m
        if len(h) > 1:
            raise ValueError(f"علامتان: {s}")
        if c == 'آ':
            out += [(0, 0), (2, 3)]
            continue
        c = 'ء' if c in 'أإؤئء' else 'ا' if c == 'ى' else 'ت' if c == 'ة' else c
        if c == 'ا':
            if h:
                out.append((0, h[0]))
            elif not (k and k == len(toks) - 1 and toks[k - 1][0] == 'و' and '\u0652' in toks[k - 1][1] + '\u0652'
                      and not any(x in toks[k - 1][1] for x in '\u064e\u064f\u0650')):
                out.append((2, 3))
            continue
        if not h:
            if c in 'وي' and not sh:
                h = [3]
            elif s == 'ة':  # اللاحقةُ «ة» وحدها: بضمّة الإعراب
                h = [1]
            else:
                raise ValueError(f"بلا حركة: {s}")
        if c not in H:
            raise ValueError(f"حرف: {s}")
        if sh:
            out.append((H.index(c), 3))
        out.append((H.index(c), h[0]))
    return out


def lafz(s):
    return "[" + ", ".join(str(4 * c + h) for c, h in khalaya(s)) + "]"


def khanat(w):
    return "[" + ", ".join(f".asl {FAL[H[c]]} {h}" if H[c] in FAL else f".zaid {c} {h}" for c, h in khalaya(w)) + "]"


def jidhr(j):
    return "[" + ", ".join(str(H.index(x)) for x in j.split()) + "]"


def dawabit(cases):
    fia = {"نص": "nass", "عموم": "umum", "استثناء": "istithna", "سالم": "salim", "وجهان": "wajhan", "شاذ": "shadh"}
    o = ["/-", "  Jisr/IlalDawabit.lean — مولَّدٌ بـ `python3 -I scripts/bina_dawabit_ilal.py` من tahaqquq/dawabit/ilal/cases.json. لا يُحرَّر يدويًّا.",
         "  الحالاتُ كتبها مؤلّفٌ مستقلٌّ إجرائيًّا، وجُمّدت قبل الشفرة.", "-/", "import Jisr.IlalIdgham", "", "namespace Jisr.IlalIdgham.Dabit", "",
         "open Jisr.TanahiMufrad", "", "inductive Fia | nass | umum | istithna | salim | wajhan | shadh", "deriving DecidableEq, Repr", "",
         "structure Hala where", "  id : String", "  fia : Fia", "  qaida : Nat", "  fil : Bool", "  wazn : List Khana", "  jidhr : List Nat",
         "  lahiqa : List Nat", "  /-- الصورُ المتوقَّعة؛ والفارغةُ «لا حكم». -/", "  suwar : List (List Nat)", "", "def halat : List Hala := ["]
    r = []
    for c in cases:
        s = [] if c["suwar"] == ["لا_حكم"] else [lafz(x) for x in c["suwar"]]
        r.append(f'  ⟨"{c["id"]}", .{fia[c["fia"]]}, {c["qaida"] or 0}, {"true" if c["sinf"] == "فعل" else "false"}, {khanat(c["wazn"])}, '
                 f'{jidhr(c["jidhr"])}, {lafz(c["lahiqa"]) if c["lahiqa"] else "[]"}, [{", ".join(s)}]⟩')
    return "\n".join(o) + "\n" + ",\n".join(r) + "]\n\nend Jisr.IlalIdgham.Dabit\n"


def shawahid(satr):
    o = ["/-", "  Jisr/IlalShawahid.lean — مولَّدٌ بـ `python3 -I scripts/bina_dawabit_ilal.py` من tahaqquq/ilal_amthila.txt. لا يُحرَّر يدويًّا.",
         "  أمثلةٌ كتبها البنّاء من المصدرين ومن معرفته، قبل قراءة حالات الضابط (إلّا ستّةً عُدّلت بعدها، مسمّاةً في الملفّ)؛ فهي شواهدُ الشفرة لا ضابطُها.", "-/", "import Jisr.IlalIdgham", "",
         "namespace Jisr.IlalIdgham", "", "/-- (فعل؟، الوزن، الجذر، اللاحقة، الصور كلُّها). -/",
         "def amthila : List (Bool × List Jisr.TanahiMufrad.Khana × List Nat × List Nat × List (List Nat)) := ["]
    r = []
    for l in satr:
        f, j, w, t, s = l.split('|')
        r.append(f'  ({"true" if f == "ف" else "false"}, {khanat(w)}, {jidhr(j)}, {lafz(t) if t else "[]"}, [{", ".join(lafz(x) for x in s.split("،"))}])'
                 f' /- {j}: {w}{"+" + t if t else ""} ← {s} -/')
    n = len(satr)
    return "\n".join(o) + "\n" + ",\n".join(r) + f"""]

/-- الصورُ المُخرَجة هي المكتوبة، لا تنقص ولا تزيد. -/
def sawa (a b : List (List Nat)) : Bool := a.all (b.contains ·) && b.all (a.contains ·)

/-- **الأمثلةُ كلُّها:** ما يُخرجه التحويلُ هو المكتوبُ بعينه، على {n} مثالًا. -/
theorem shawahid_amthila :
    amthila.length = {n} ∧ amthila.all (fun m => sawa ((suwar m.1 m.2.1 m.2.2.1 m.2.2.2.1).map (·.1)) m.2.2.2.2) = true := by
  decide +kernel

end Jisr.IlalIdgham
"""


def main():
    cases = json.loads((JADHR / "tahaqquq/dawabit/ilal/cases.json").read_text(encoding="utf-8"))
    satr = [l for l in (JADHR / "tahaqquq/ilal_amthila.txt").read_text(encoding="utf-8").split("\n") if l.strip() and l[0] != "#"]
    fashal = 0
    for p, t in ((JADHR / "Jisr/IlalDawabit.lean", dawabit(cases)), (JADHR / "Jisr/IlalShawahid.lean", shawahid(satr))):
        if "--check" in sys.argv:
            ok = p.exists() and p.read_text(encoding="utf-8") == t
            print(("مطابق " if ok else "FAIL ") + p.name)
            fashal += not ok
        else:
            p.write_text(t, encoding="utf-8")
    return 1 if fashal else 0


if __name__ == "__main__":
    sys.exit(main())
