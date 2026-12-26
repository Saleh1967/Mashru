"""آلةُ المقاطع الستّة (مرآةٌ لـ AwzanIstiqra.lean) وخريطةُ أصناف القانون إليها.
الحالات: 0 بداية، 1/2/3 بعد cv بفتحة/ضمّة/كسرة، 4 cvv، 5 cvc، 6 cvvc، 7 cvcc، 8 cvvcc، 9 باطل."""
import json, hashlib
LAW = "/home/claude/sonaiso/nabt/src/nabt/data/law.json"
assert hashlib.sha256(open(LAW, "rb").read()).hexdigest().startswith("14e32ae2")
law = json.load(open(LAW)); TR = [[e[0] for e in r] for r in law["transitions"]]
cert = json.load(open("/home/claude/awzan/qanun_classes.json"))
kap, rep, DEAD = cert["cls_table"], cert["rep"], cert["dead_class"]
QT = [[kap[TR[rep[k]][a]] for a in range(116)] for k in range(54)]
FINAL = [bool(law["final_wasl"][rep[k]]) for k in range(54)]
MADD = {0: 3, 1: 107, 2: 111}
NAMES = {1: "cv", 2: "cv", 3: "cv", 4: "cvv", 5: "cvc", 6: "cvvc", 7: "cvcc", 8: "cvvcc"}


def dS(q, a):
    if q == 9:
        return 9
    if a % 4 < 3:
        return 1 + a % 4
    if q == 0:
        return 9
    if q in (1, 2, 3):
        return 4 if a == MADD[q - 1] else (9 if a == 3 else 5)
    if q in (4, 5, 6):
        return 9 if a == 3 else q + 2
    return 9


def runS(w, q=0):
    for a in w:
        q = dS(q, a)
    return q


def syl_types(w):
    """أنواعُ المقاطع مقروءةً من الآلة: حالتُها قبل كلّ خانةٍ متحرّكة (عدا الأولى) وفي الآخر."""
    out, q = [], 0
    for a in w:
        if a % 4 < 3 and q not in (0, 9):
            out.append(NAMES[q])
        q = dS(q, a)
    if q in NAMES:
        out.append(NAMES[q])
    return out, q


def phi_of_raw(s):
    if s == 0: return 0
    if s in (1, 2, 3): return s
    if s == 4: return 4
    if 6 <= s <= 34: return 6
    if 67 <= s <= 95: return 5
    return 9


if __name__ == "__main__":
    PHI = [phi_of_raw(rep[k]) for k in range(54)]
    PHI[DEAD] = 9
    sim = all(QT[k][a] == DEAD or PHI[QT[k][a]] == dS(PHI[k], a) for k in range(54) for a in range(116) if k != DEAD)
    print("phi:", PHI)
    print("simulation holds:", sim, "| live classes map into 0..6:", all(PHI[k] <= 6 for k in range(54) if k != DEAD),
          "| start→0:", PHI[kap[0]] == 0, "| final classes map into 1..6:", all(1 <= PHI[k] <= 6 for k in range(54) if FINAL[k] and k != DEAD))
    json.dump({"phi": PHI, "final": FINAL}, open("phi.json", "w"))
