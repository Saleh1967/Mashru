# -*- coding: utf-8 -*-
"""مولِّدُ المادّة من الأُطُر: القواعدُ بحدود مطلوباتها، والشواهدُ بقيمها الثلاث، والقضايا بأحكامها.
الهدفُ يُحسب هنا بدفتر nabt (Nabt.PropertyEvidence.judge) لا يُكتب بيد."""
import random
from atur import F, PM, PF, IRR_P, IRR_PF, IRR_T
P, N, U = 0, 1, 2          # أثبت / نفى / لم يبتّ
SEED = 20261229

def fem(fr): return fr["subj"] is PF or (fr["subj"] is not PM and fr["g"][0] == "ت")
def irr(fr): return IRR_P if fr["subj"] is PM else IRR_PF if fr["subj"] is PF else IRR_T
def lam(x): return "لل" + x[2:] if x.startswith("ال") else "ل" + x

# ---------- صورُ المطلوب في نصّ القاعدة ----------
def masdar_h(m, fm, case):
    """المصدرُ مضافًا إلى ضمير الموضوع، بهمزة موضعه"""
    p = "ها" if fm else "ه"
    if m.endswith("ة"): return m[:-1] + "ت" + p
    if m.endswith("اء"): return m[:-1] + ("ئ" if case == "gen" else "ؤ") + p
    if m.endswith("يء"): return m[:-1] + "ئ" + p
    return m + p

def req_form(e, form, fm):
    """يعيد (ما يسبق الحدّ، الحدّ نفسه)"""
    k, a, b, m, c = e[0], e[1], e[2], e[3], e[4]
    if form in ("gen", "nom"): return ("", f"{masdar_h(m, fm, form)} {c}")
    if form == "past": return ("", f"{a} {c}") if k == "V" else ("كانت " if fm else "كان ", f"{b} {c}")
    if form == "juss": return ("", f"{b} {c}") if k == "V" else ("تكن " if fm else "يكن ", f"{b} {c}")

# ---------- قوالبُ القاعدة: (اسم، صدر، رابط، صورة، سالبُ الصدر؟) ----------
COND_TR = [("K1", "{G} إذا ", "past", False), ("K2", "{G} بشرط ", "gen", False), ("K3", "{Gneg} إلا إذا ", "past", True), ("K4", "يلزم {LGm} ", "nom", False)]
COND_HO = [("K5", "متى ", "past", False), ("K6", "يتوقف {Gm} على ", "gen", False), ("K7", "{Gneg} بغير ", "gen", True)]
BLK_TR = [("B1", " ما لم ", "juss"), ("B2", " إلا إذا ", "past"), ("B3", " ويمنع ذلك ", "nom")]
BLK_HO = [("B4", " ويسقط ذلك إن ", "past"), ("B5", " مع انتفاء ", "gen"), ("B6", " ويحول دون ذلك ", "nom")]

def allowed(kt, bt): return kt is None or kt[0] in ("K1", "K2", "K5") or bt[0] in ("B3", "B4", "B6")

def rule(fr, s, reqs, kt, bt):
    """reqs: قائمة (مفتاح، مدخل، إشارة) والإشارةُ +1 شرطٌ يُطلب ثبوته، −1 مانعٌ يُطلب انتفاؤه. يعيد النصَّ وحدودَ المطلوبات بالمحارف."""
    fm = fem(fr); g = dict(G=fr["g"].format(s=s), Gneg=fr["gneg"].format(s=s), Gm=fr["gm"].format(s=s)); g["LGm"] = lam(g["Gm"])
    t = ""; spans = []
    conds = [r for r in reqs if r[2] > 0]; blk = [r for r in reqs if r[2] < 0]
    if conds:
        t += kt[1].format(**g)
        for i, (key, e, sg) in enumerate(conds):
            if i: t += " و"
            pre, sp = req_form(e, kt[2], fm); t += pre; spans.append((len(t), len(t) + len(sp), sg, key)); t += sp
        if kt[0] == "K5": t += " " + g["G"]
        if blk: t += "،"
    else: t += g["G"]
    for (key, e, sg) in blk:
        t += bt[1] if conds else bt[1].replace(" و", " ", 1) if bt[0] in ("B1", "B2", "B5") else "، " + bt[1].strip() + " "
        pre, sp = req_form(e, bt[2], fm); t += pre; spans.append((len(t), len(t) + len(sp), sg, key)); t += sp
    return t + ".", spans

# ---------- قوالبُ الشاهد ----------
def ev_forms(e, s):
    k, a, b, m, c = e[0], e[1], e[2], e[3], e[4]
    if k == "V": return dict(vso=f"{a} {s} {c}", svo=f"{s} {a} {c}", nvso=f"لم {b} {s} {c}", nsvo=f"{s} لم {b} {c}", ma=f"ما {a} {s} {c}", mas=f"{m} {s} {c}", hal=f"{a} {s} {c}", inn=f"قد {a} {c}")
    return dict(vso=f"{s} {a} {c}", svo=f"{s} {a} {c}", nvso=f"ليس {s} {b} {c}", nsvo=f"{s} ليس {b} {c}", ma=f"ما {s} {a} {c}", mas=f"{m} {s} {c}", hal=f"{s} {a} {c}", inn=f"{b} {c}")
EV_TR = {P: [("a1", "{vso}"), ("a2", "{svo}"), ("a3", "ثبت أن {svo}"), ("a4", "تأكد {mas}")],
         N: [("d1", "{nvso}"), ("d2", "{nsvo}"), ("d3", "ثبت أن {nsvo}"), ("d4", "تأكد عدم {mas}")],
         U: [("u1", "لم يتضح بعد هل {hal}"), ("u2", "لا يعرف إن كان {s} {inn}"), ("u3", "ما زال {mas} قيد التحقق"), ("u4", "سحبت الشهادة بأن {svo}")]}
EV_HO = {P: [("a6", "يشهد السجل بأن {svo}"), ("a7", "لا خلاف في أن {svo}"), ("a8", "وثق {mas} في محضر رسمي")],
         N: [("d6", "نفى السجل أن {svo}"), ("d7", "لا صحة لما قيل من أن {svo}"), ("d8", "يشهد السجل بأن {nsvo}"), ("d9", "{ma}")],
         U: [("u5", "اختلفت الأقوال في {mas} ولم يحسم الأمر"), ("u6", "ننتظر ما يبين هل {hal}"), ("u7", "قيل إن {svo} ولم يثبت ذلك"), ("u8", "ألغي المحضر الذي ذكر فيه أن {svo}")]}
def fem_masdar(t, m):
    if m.endswith("ة"):
        for a, b in (("تأكد " + m, "تأكدت " + m), ("ما زال " + m, "ما زالت " + m), ("وثق " + m, "وثقت " + m)): t = t.replace(a, b)
    return t
def fem_fix(t, s, fm):
    if fm: t = t.replace(f"ليس {s} ", f"ليست {s} ").replace(f"{s} ليس ", f"{s} ليست ").replace(f"إن كان {s} ", f"إن كانت {s} ")
    return t
def ev(e, s, tpl, fm): return fem_masdar(fem_fix(tpl.format(s=s, **ev_forms(e, s)), s, fm), e[3]) + "."
def lex(e, s, v): return (e[5] if v == P else e[6]).format(s=s) + "."

def reqs_of(fr): return [("c1", fr["c"][0], 1), ("c2", fr["c"][1], 1), ("b", fr["b"], -1)]

def pair_text(span, s, e): return ["المطلوب: " + span + (" — " + s if s else ""), "\nالشاهد: " + e, "\nالحكم:"]

# ---------- الدفترُ المحسوب (مرآةُ Nabt.PropertyEvidence.judge) ----------
def judge(signs, cells):
    """signs: إشارةُ كلّ مطلوب؛ cells[i]: قيمُ الشواهد عليه. يعيد الحكم والناقص والمانع والمتعارض."""
    pos = [any(v == (P if sg > 0 else N) for v in row) for sg, row in zip(signs, cells)]
    neg = [any(v == (N if sg > 0 else P) for v in row) for sg, row in zip(signs, cells)]
    k = range(len(signs))
    conf = [i for i in k if pos[i] and neg[i]]; rej = [i for i in k if neg[i] and not pos[i]]; mis = [i for i in k if not pos[i] and not neg[i]]
    return ("conflict" if conf else "blocked" if rej else "missing" if mis else "eligible"), mis, rej, conf

if __name__ == "__main__":
    r = random.Random(1)
    for fr in (F[0], F[4], F[10], F[16], F[26], F[41]):
        s = fr["subj"][0]; R = reqs_of(fr)
        for kt in COND_TR + COND_HO:
            bt = r.choice([b for b in BLK_TR + BLK_HO if allowed(kt, b)]); t, sp = rule(fr, s, R, kt, bt); print(kt[0], bt[0], t, [(t[a:b], g) for a, b, g, _ in sp])
        t, sp = rule(fr, s, R[2:], None, r.choice(BLK_TR + BLK_HO)); print("--", t, [(t[a:b], g) for a, b, g, _ in sp])
    for fr in F:
        for key, e, sg in reqs_of(fr): print(fr["id"], key, [req_form(e, f, fem(fr))[1] for f in ("past", "juss", "gen")], ev(e, fr["subj"][0], "ما زال {mas} قيد التحقق", fem(fr)))
