"""يولّد AwzanQT.lean: جدولُ انتقال الأصناف مرصوصًا في عددٍ واحد (6 بتّات للمدخل). بياناتٌ لا برهان؛ شاهدُها qT_ok."""
import json, hashlib
LAW = "/home/claude/sonaiso/nabt/src/nabt/data/law.json"
sha = hashlib.sha256(open(LAW, "rb").read()).hexdigest()
law = json.load(open(LAW)); T = [[e[0] for e in r] for r in law["transitions"]]
cert = json.load(open("/home/claude/awzan/qanun_classes.json"))
kap, rep = cert["cls_table"], cert["rep"]
rows = []
for k in range(54):
    r = 0
    for a in range(116):
        r |= kap[T[rep[k]][a]] << (6 * a)
    rows.append(r)
src = (f"/-! مولَّدٌ بـ`gen_qt.py` من law.json (SHA-256 {sha}) ومن أصناف `qanun_classes.json`.\n"
       "انتقالُ الأصناف صفًّا صفًّا: الصفُّ k عددٌ، ومدخلُ الخانة a في بتّاته 6·a … 6·a+5. بياناتٌ لا برهان؛ يشهد عليها `qT_ok`. -/\n"
       "namespace AwzanQT\n"
       "def rows : List Nat := [\n" + ",\n".join("  " + hex(r) for r in rows) + "]\n"
       "end AwzanQT\n")
open("/home/claude/awzan/lean/AwzanQT.lean", "w").write(src)
# قائمةُ الالتقاء الممتنع بعد cvc بترتيب Lean: الإقفالُ b تصاعديًّا ثمّ البدايةُ c
kapT = lambda k, a: kap[T[rep[k]][a]]
dead = cert["dead_class"]
dom = lambda c, k: k != dead and kapT(k, 4 * c) != dead
codas = [b for b in range(116) if b % 4 == 3 and b != 3]
forb = [(b // 4, c) for b in codas for c in range(1, 29) if not dom(c, kapT(1, b))]
print(len(forb)); print("[" + ", ".join(f"({x}, {y})" for x, y in forb) + "]")
