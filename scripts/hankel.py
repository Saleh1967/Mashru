"""مصفوفةُ هانكل المرخَّصة: مقابلةُ صندوقٍ أسود (نموذج) بقانون Mashru.

الصندوقُ دالّةٌ `f : كلمة ← True | False | None` (الكلمةُ قائمةُ رموز: الخاناتُ 0..115، والحدُّ 116 في لغة الجملة؛ و`None` امتناعٌ عن
الحكم). والقانونُ من ثنائيّ Lean `hankel` (`Qari/Hankel.lean`): كلماتُ الجدول K ولواحقُ الفصل S (`hankel jadwal`)، وصنفُ كلّ كلمةٍ
وقبولُها (`hankel hukm`) — والصنفُ صفُّ هانكل بـ`Nizam.Hankel.Jadwal.saff_iff`.

المصفوفة: البوادئُ P = K ومعها كلُّ كلمةٍ من K زيد عليها رمز (`bawadi`)، والأعمدةُ S. صفُّ البادئة u عند f هو `(f(u+v) لكلّ v في S)`.
المقابلة (`qarin`) تُخرج:
  khilaf      عددُ الخانات التي يخالف فيها f القانون (من |P|·|S|)، وأوّلُها.
  fasl_zaid   أزواجُ بوادئَ من صنفٍ واحد في القانون وصفّاها عند f مختلفان؛ ولكلٍّ اللاحقةُ والكلمةُ التي يخالف فيها f القانون
              (وجودُها مبرهن: `Nizam.Hankel.fasl_zaid_khilaf`).
  damj_naqis  أزواجُ بوادئَ من صنفين في القانون وصفّاهما عند f واحد؛ ولكلٍّ لاحقةٌ من S تفرّق في القانون والكلمةُ التي يخالف فيها f
              القانون (وجودُ اللاحقة في S مبرهن بفحص الجدول `shartFasl`، والشاهدُ بـ`Nizam.Hankel.damj_shahid`).
  hukm        «مطابق» إن لم تخالف خانة، و«مخالف» إن خالفت خانةٌ حكم فيها، و«لا حكم» إن امتنع الصندوقُ في خانةٍ ولم يخالف في غيرها.
«مطابق» حكمٌ على خانات المصفوفة وحدها، لا على اللغة: نموذجٌ يوافق القانونَ فيها قد يخالفه في كلمةٍ أطول.

الاستعمال عرضًا: python3 -I scripts/hankel.py <W|L|J> [qanun|bila_tajawur]   (صندوقان من مرآة القانون في `scripts/bina_hankel.py`)
"""
import os
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
THUNAI = os.path.join(ROOT, ".lake", "build", "bin", "hankel")
ABJAD = {"W": 116, "L": 116, "J": 117}


def nass(u):
    return ",".join(str(a) for a in u)


def jadwal(lugha, thunai=THUNAI):
    """(عددُ المبلوغ، كلماتُ الجدول، لواحقُ الفصل) من ثنائيّ Lean."""
    r = subprocess.run([thunai, "jadwal", lugha], capture_output=True, text=True, check=True)
    mablugh, K, S = None, [], []
    for satr in r.stdout.split("\n"):
        if not satr:
            continue
        raya, _, qima = satr.partition("\t")
        if raya == "mablugh":
            mablugh = int(qima)
        else:
            (K if raya == "K" else S).append([int(x) for x in qima.split(",") if x])
    return mablugh, K, S


def hukm_qanun(lugha, kalimat, thunai=THUNAI):
    """لكلّ كلمة (صنفُ حالتها، قبولُها) من ثنائيّ Lean."""
    r = subprocess.run([thunai, "hukm", lugha], input="".join(nass(u) + "\n" for u in kalimat),
                       capture_output=True, text=True, check=True)
    out = []
    for satr in r.stdout.split("\n"):
        if satr:
            s, q = satr.split("\t")
            out.append((int(s), q == "1"))
    if len(out) != len(kalimat):
        raise RuntimeError("hankel hukm: عددُ الأسطر لا يطابق عددَ الكلمات")
    return out


def bawadi(K, abjad):
    """كلماتُ الجدول، ثمّ كلٌّ منها مزيدًا عليه رمز؛ بلا تكرار وبالترتيب."""
    P, ruiya = [], set()
    for u in list(K) + [k + [a] for k in K for a in range(abjad)]:
        t = tuple(u)
        if t not in ruiya:
            ruiya.add(t)
            P.append(list(u))
    return P


def qarin(f, lugha, thunai=THUNAI, hadd_shawahid=20, jumlatan=False):
    """المقابلة. وبـ`jumlatan=True` الصندوقُ يأخذ قائمةَ كلماتٍ ويردّ قائمةَ أحكامها (للشبكات)."""
    mablugh, K, S = jadwal(lugha, thunai)
    P = bawadi(K, ABJAD[lugha])
    khanat = [u + v for u in P for v in S]
    qanun = hukm_qanun(lugha, khanat, thunai)
    asnaf = [s for s, _ in hukm_qanun(lugha, P, thunai)]
    n = len(S)
    saffQ = [tuple(q for _, q in qanun[i * n:(i + 1) * n]) for i in range(len(P))]
    ahkam = list(f(khanat)) if jumlatan else [f(w) for w in khanat]
    saffF = [tuple(ahkam[i * n:(i + 1) * n]) for i in range(len(P))]
    khilaf, imtina, awwal = 0, 0, None
    for i in range(len(P)):
        for j in range(n):
            x = saffF[i][j]
            if x is None:
                imtina += 1
            elif x != saffQ[i][j]:
                khilaf += 1
                if awwal is None:
                    awwal = P[i] + S[j]

    def shahid(i, i2, j):
        """الكلمةُ التي يخالف فيها f القانون، من كلمتَي اللاحقة j على البادئتين؛ أو None إن امتنع فيهما."""
        for k in (i, i2):
            if saffF[k][j] is not None and saffF[k][j] != saffQ[k][j]:
                return P[k] + S[j]
        return None

    # فصلٌ زائد: في كلّ صنفٍ من القانون، أوّلُ بادئةٍ لكلّ صفٍّ عند f يخالف صفَّ أوّل بادئةٍ في الصنف.
    awwalSinf, fasl = {}, []
    for i, c in enumerate(asnaf):
        if c not in awwalSinf:
            awwalSinf[c] = {saffF[i]: i}
        elif saffF[i] not in awwalSinf[c]:
            i0 = next(iter(awwalSinf[c].values()))
            awwalSinf[c][saffF[i]] = i
            j = next(j for j in range(n) if saffF[i0][j] != saffF[i][j])
            fasl.append({"sinf": c, "u": P[i0], "u2": P[i], "v": S[j], "shahid": shahid(i0, i, j)})
    # دمجٌ ناقص: صفٌّ واحد عند f لبادئتين من صنفين.
    awwalSaff, damj, ruiya = {}, [], set()
    for i, c in enumerate(asnaf):
        i0 = awwalSaff.setdefault(saffF[i], i)
        c0 = asnaf[i0]
        if c0 != c and (c0, c) not in ruiya:
            ruiya.add((c0, c))
            j = next((j for j in range(n) if saffQ[i0][j] != saffQ[i][j]), None)
            damj.append({"sinfan": [c0, c], "u": P[i0], "u2": P[i], "v": None if j is None else S[j],
                         "shahid": None if j is None else shahid(i0, i, j)})
    hukm = "مخالف" if khilaf else ("لا حكم" if imtina else "مطابق")
    return {"lugha": lugha, "bawadi": len(P), "lawahiq": n, "khanat": len(P) * n, "mablugh": mablugh,
            "sufuf_qanun": len(set(saffQ)), "asnaf_qanun": len(set(asnaf)), "sufuf_namudhaj": len(set(saffF)),
            "khilaf": khilaf, "imtina": imtina, "awwal_khilaf": awwal,
            "fasl_zaid": len(fasl), "damj_naqis": len(damj),
            "shawahid_fasl": fasl[:hadd_shawahid], "shawahid_damj": damj[:hadd_shawahid], "hukm": hukm}


def sunduq_miraa(lugha, tajawur=True):
    """صندوقٌ من مرآة القانون في `bina_hankel.py`؛ وبـ`tajawur=False` بلا قيد تجاور المخارج."""
    sys.path.insert(0, os.path.join(ROOT, "scripts"))
    import bina_hankel as b
    sizes = b.makharij()
    if not tajawur:
        sizes = [1] * 29
    T = [[b.delta(q, a, sizes) for a in range(117)] for q in range(97)]
    A = ABJAD[lugha]
    qabul = (lambda q: 1 <= q <= 34 or 67 <= q < 96) if lugha == "L" else (lambda q: 1 <= q <= 36 or 67 <= q < 96)

    def f(u):
        q = 0
        for a in u:
            q = T[q][a] if a < A else 96
        return qabul(q)
    return f


def main():
    if len(sys.argv) < 2 or sys.argv[1] not in ABJAD:
        print(__doc__)
        return 2
    naw = sys.argv[2] if len(sys.argv) > 2 else "qanun"
    r = qarin(sunduq_miraa(sys.argv[1], tajawur=(naw != "bila_tajawur")), sys.argv[1], hadd_shawahid=3)
    for k, v in r.items():
        print(f"{k}\t{v}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
