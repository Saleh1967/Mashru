"""قياسُ كفاية الجدول الجامع للأوزان على جذوع القرآن (QAC 0.4 المختوم): هل يولّد الجدولُ كلَّ جذعٍ مشهودٍ من جذره؟

القاعدةُ في hawkama/قياس_الأوزان.md، وهي حاكمةٌ على هذا السكربت. الآياتُ شطران بالبذرة 20261228: «أ» للنظر والإكمال، و«ب» للتأكيد.
التشغيل: python3 -I scripts/qiyas_awzan.py <مجلّد المودَعات> أ|ب [--khilaf]
"""
import hashlib, os, random, re, sys

JADHR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(JADHR, "scripts"))
import bina_awzan as B

QAC = "quranic-corpus-morphology-0.4.txt"
BASMA = "a1d12923"
BADHRA = 20261228
BW = dict(zip("'|>&<}#AbptvjHxd*rzs$SDTZEgfqklmnhwyY{`", "ءءءءءءءابتتثجحخدذرزسشصضطظعغفقكلمنهوياءا"))
HR = {"a": 0, "u": 1, "i": 2, "o": 3, "F": 0, "N": 1, "K": 2}
H = B.H
W, Y, HMZ = H["و"], H["ي"], H["ء"]
MURSAL = 9
# اللواحقُ من الجدول نفسِه، ومعها «لا لاحقة»
LAWAHIQ = [[]] + [[(c, h) for _, c, h in x[8]] for x in B.lawahiq()]


def khalaya(f):
    """خلايا الجذع: (الحامل، الحالة). الشدّةُ أوّلَ الجذع إدغامُ ما قبله فلا تُعدّ."""
    f = re.sub(r"FA$|(?<=w)[~^]*A@?$", lambda m: "F" if m[0][0] == "F" else m[0].split("A")[0], f)   # ألفُ التنوين وألفُ الجماعة رسمٌ لا خليّة
    o = []
    for i, c in enumerate(f):
        if c == "{":                      # همزةُ الوصل: حركتُها لا يكتبها الرسم
            o.append([HMZ, MURSAL, False])
        elif c == "Y" and f[i + 1:i + 2] in tuple("~auiNK"):   # ى مشدَّدةٌ أو محرّكة: ياءٌ في رسم المرجع
            o.append([Y, 3, False])
        elif c in BW:
            o.append([H[BW[c]], 3, False])
        elif c in HR and o:
            o[-1][1] = HR[c]
        elif c == "~" and len(o) > 1:
            o[-1][2] = True
    return [x for c, h, sh in o for x in ([(c, 3)] if sh else []) + [(c, h)]]


def jidhr(r):
    return [HMZ if c == "A" else H[BW[c]] for c in r]


def tabaqa(j):
    if len(j) != 3:
        return f"أصولُه {len(j)}"
    if set(j) & {W, Y}:
        return "معتلّ"
    if j[1] == j[2]:
        return "مضعَّف"
    return "مهموز" if HMZ in j else "سالم"


def ahjiba(x, j, jadwal):
    """أرقامُ الصفوف التي تولّد الجذعَ من جذره: خانةً خانة، وحالةُ آخر الوزن مرسَلة، ثمّ لاحقة."""
    out = []
    for i, (u, kh) in enumerate(jadwal, 1):
        n = len(kh)
        if u != len(j) or n > len(x):
            continue
        baq = x[n:]
        if not any(len(t) == len(baq) and all(a[0] == b[0] and (k == len(t) - 1 or a[1] == b[1]) for k, (a, b) in enumerate(zip(t, baq))) for t in LAWAHIQ):
            continue
        if all((j[c] if t == "a" else c) == x[k][0] and (k == n - 1 or h == x[k][1] or x[k][1] == MURSAL) for k, (t, c, h) in enumerate(kh)):
            out.append(i)
    return out


def shatr(ayat, ism):
    l = sorted(ayat)
    random.Random(BADHRA).shuffle(l)
    n = len(l) // 2
    return set(l[:n] if ism == "أ" else l[n:])


def judhuu(d):
    b = open(os.path.join(d, QAC), "rb").read()
    if not hashlib.sha256(b).hexdigest().startswith(BASMA):
        raise SystemExit("مرفوض: بصمةُ QAC")
    r = []
    for l in b.decode("utf-8").splitlines():
        m = re.match(r"\((\d+):(\d+):(\d+):(\d+)\)\t(\S+)\t(\S+)\tSTEM\|(\S+)", l)
        if m and "ROOT:" in m[7]:
            root = re.search(r"ROOT:([^|]+)", m[7])[1]
            r.append(((int(m[1]), int(m[2])), f"{m[1]}:{m[2]}:{m[3]}", m[5], root, m[6]))
    return r


def qis(d, ism, jadwal):
    s = judhuu(d)
    ayat = shatr({a for a, *_ in s}, ism)
    anwa = {}
    for a, mw, f, root, tag in s:
        if a in ayat:
            anwa.setdefault((root, tuple(khalaya(f)[:-1]), khalaya(f)[-1][0]), []).append((mw, f, tag))
    nat = {}
    for (root, x0, akh), mw in anwa.items():
        j = jidhr(root)
        x = list(x0) + [(akh, 3)]
        nat[(root, x0, akh)] = (tabaqa(j), ahjiba(x, j, jadwal), mw)
    return len(ayat), nat


def main(a):
    if len(a) < 2 or a[1] not in ("أ", "ب"):
        print(__doc__, file=sys.stderr)
        return 2
    jadwal = [(r[1], r[8]) for r in B.sufuf()]
    n, nat = qis(a[0], a[1], jadwal)
    print(f"الشطر «{a[1]}»: {n} آية، والجدول {len(jadwal)} صفًّا")
    for t in sorted({v[0] for v in nat.values()}):
        v = [x for x in nat.values() if x[0] == t]
        g = [x for x in v if x[1]]
        print(f"{t}\tجذوعٌ متمايزة {len(g)} من {len(v)} ({100 * len(g) / len(v):.2f}%)\tورودًا {sum(len(x[2]) for x in g)} من {sum(len(x[2]) for x in v)}")
    print("صفوفٌ شُهد لها (سالم):", len({i for x in nat.values() if x[0] == "سالم" for i in x[1]}))
    if "--khilaf" in a:
        for (root, *_), (t, g, mw) in sorted(nat.items(), key=lambda z: (z[0][0], str(z))):
            if t == "سالم" and not g:
                print("خلاف", root, *mw[0], len(mw), sep="\t")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
