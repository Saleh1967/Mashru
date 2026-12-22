"""يولّد شجرةَ المخصّص: (عقدة، أبوها) من عُقَد `gen_mukhassas`، إلى `shajara.tsv` وإلى `AwzanJinsShajara.lean` (جدولٌ وdecide).

كلُّ عقدةٍ أبوها عقدةُ آخر كتابٍ قبلها (`is_book`)، والكتابُ أبوه 0، وما قبل أوّل كتابٍ أبوه 0."""
import sys
sys.path.insert(0, "/home/claude/awzan12")
import madakhil as K


def rows(ns):
    out, cur = [], 0
    for nd in ns:
        if K.G.is_book(nd["title"]):
            out.append((nd["id"], 0))
            cur = nd["id"]
        else:
            out.append((nd["id"], cur))
    return out


if __name__ == "__main__":
    R = rows(K.nodes())
    open("/home/claude/awzan12/shajara.tsv", "w").write("".join(f"{a}\t{b}\n" for a, b in R))
    print(len(R), "عقدة")
