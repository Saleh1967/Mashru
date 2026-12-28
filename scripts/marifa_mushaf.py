"""كم كلمةً من نصّ المصحف المودَع تبلغ نطاقَ البرهان، وماذا يحكم القانونُ فيها؟ (عدُّ أداةٍ وصفيّ على مادّةٍ مكشوفة، لا «مقيس»)

المدخل: `quran-simple-enhanced.txt` المختوم في `mudaat/sijill.json` (تُفحص بصمتُه أوّلًا). والطريق: الأداةُ `tahsil` تحوّل كلَّ آيةٍ إلى مقاطعَ
وكلماتٍ بخلاياها، والأداةُ `marifa` (`malaf`) تحكم في خلايا كلّ كلمةٍ وحدَها بقانون الدالّ. فالكلمةُ إمّا:
- علامةٌ في المودَع ليست كلمة (`<sel>`)؛ أو غيرُ محوَّلةٍ باسم قاعدتها المعلَّقة؛ أو محوَّلةٌ يقبلها القانون؛ أو محوَّلةٌ يردّها باسم سببه.
والكلمةُ هنا مفردةٌ مبتدأٌ بها، فلا يُحكم في وصلها بما قبلها. ولا يُفرّق السكربتُ بين ردٍّ سببُه تحويلُ الرسم وردٍّ سببُه القانون: يطبع الألفاظَ
بأسبابها ليُقرأ ذلك منها.

التشغيل (بعد lake build): python3 -I scripts/marifa_mushaf.py <quran-simple-enhanced.txt>
الخروج: 0 بعد العدّ، و2 باسم السبب (مُدخَلٌ ناقص، أو بصمةٌ تخالف السجلّ، أو أداةٌ لم تُبنَ).
"""
import collections
import hashlib
import json
import pathlib
import subprocess
import sys
import tempfile

JADHR = pathlib.Path(__file__).resolve().parent.parent
BIN = JADHR / ".lake" / "build" / "bin"
MILAF = "quran-simple-enhanced.txt"


def khata(s):
    print("خطأ: " + s, file=sys.stderr)
    return 2


def basma_makhtuma():
    s = json.loads((JADHR / "mudaat" / "sijill.json").read_text(encoding="utf-8"))["sijill"]
    return [q["sha256"] for q in s if q.get("milaf") == MILAF and q.get("hala") == "مختوم"]


def ihsa(ayat):
    """العدُّ على آياتٍ {مفتاح: نصّ}: (كلمات، علامات، مقبول، {سبب: ألفاظُ ما لم يتحوّل}، {حكم: ألفاظُ ما رُدّ})."""
    with tempfile.TemporaryDirectory() as d:
        d = pathlib.Path(d)
        (d / "a.tsv").write_text("".join(f"{k}\t{' '.join(str(ord(c)) for c in t)}\n" for k, t in ayat.items()), encoding="utf-8")
        p = subprocess.run([str(BIN / "tahsil"), str(d / "a.tsv")], capture_output=True, text=True, check=True)
        maqati, kalimat = collections.defaultdict(list), []
        for l in p.stdout.splitlines():
            q = l.split("\t")
            if q[1] == "M":
                maqati[q[0]].append((int(q[3]), int(q[4]), q[5], q[7]))
            elif q[1] == "K":
                kalimat.append((q[0], int(q[2]), int(q[3]), q[4] == "1", q[5]))
        suwar = sorted({k[4] for k in kalimat if k[3]})
        (d / "b.txt").write_text("".join(f"jumla {k}\n" for k in suwar), encoding="utf-8")
        p = subprocess.run([str(BIN / "marifa"), "malaf", str(d / "b.txt")], capture_output=True, text=True, check=True)
        hukm = {k: l.split("\t")[1:] for k, l in zip(suwar, p.stdout.splitlines(), strict=True)}
    alamat, maqbul = 0, 0
    muallaq, marfud = collections.defaultdict(collections.Counter), collections.defaultdict(collections.Counter)
    for aya, a, b, tamm, khalaya in kalimat:
        lafz = ayat[aya][a:b]
        if lafz == "<sel>":
            alamat += 1
        elif not tamm:
            muallaq["، ".join(sorted({m[3] for m in maqati[aya] if a <= m[0] and m[1] <= b and m[2] in "PF"}))][lafz] += 1
        elif hukm[khalaya][0] == "maqbul":
            maqbul += 1
        else:  # المردودُ بأسبابه (بلا خانته)، والناقصُ لو وقع بحكمه
            marfud[hukm[khalaya][2] if hukm[khalaya][0] == "mardud" else hukm[khalaya][0]][lafz] += 1
    return len(kalimat) - alamat, alamat, maqbul, muallaq, marfud


def main(argv):
    if len(argv) != 2:
        return khata("الاستعمال: python3 -I scripts/marifa_mushaf.py <quran-simple-enhanced.txt>")
    for a in ("tahsil", "marifa"):
        if not (BIN / a).exists():
            return khata(f"الأداة {a} غيرُ مبنيّة: lake build")
    bayt = pathlib.Path(argv[1]).read_bytes()
    if hashlib.sha256(bayt).hexdigest() not in basma_makhtuma():
        return khata("بصمةُ الملفّ ليست بصمةَ المودَع المختوم")
    ayat = {str(i): satr.split("|")[-1] for i, satr in enumerate(bayt.decode("utf-8").splitlines(), 1) if satr and not satr.startswith("#")}
    adad, alamat, maqbul, muallaq, marfud = ihsa(ayat)
    n_muallaq = sum(sum(c.values()) for c in muallaq.values())
    n_marfud = sum(sum(c.values()) for c in marfud.values())
    print(f"الكلمات\t{adad}\t(وعلاماتُ <sel>\t{alamat})")
    print(f"محوَّلةٌ إلى خلايا\t{maqbul + n_marfud}\nغيرُ محوَّلة\t{n_muallaq}\nيقبلها القانون\t{maqbul}\nيردّها\t{n_marfud}")
    for asl, d in (("غيرُ محوَّلة", muallaq), ("يردّها", marfud)):
        for ism, c in sorted(d.items(), key=lambda x: -sum(x[1].values())):
            print(f"{asl}\t{sum(c.values())}\t{ism}\t" + " ".join(f"{w}×{n}" for w, n in c.most_common()))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
