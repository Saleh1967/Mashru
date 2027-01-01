# -*- coding: utf-8 -*-
"""قوالبُ الجولة الثانية. كلُّ قوالب الجولة الأولى (التدريبُ والمحجوبُ معًا) صارت تدريبًا، وزِيد عليها؛ والمحجوبُ للاختبار الثاني قوالبُ لم تَرد في الأولى أصلًا."""
import random
import tawlid as T
from tawlid import P, N, U, fem, irr, lam, judge, reqs_of, ev_forms, fem_fix, lex
SEED2 = 20261230
def masdar_h(m, fm, case):
    p = "ها" if fm else "ه"
    if case == "acc" and m.endswith("اء"): return m + p            # استيفاءه
    return T.masdar_h(m, fm, "gen" if case == "acc" else case)
def req_form(e, form, fm):
    if form in ("gen", "nom", "acc"): return "", f"{masdar_h(e[3], fm, form)} {e[4]}"
    return T.req_form(e, form, fm)
# (اسم، صدر، صورة، سالبُ الصدر؟، ذيلٌ بعد الشروط)
C_TR = [("K1", "{G} إذا ", "past", 0, ""), ("K2", "{G} بشرط ", "gen", 0, ""), ("K3", "{Gneg} إلا إذا ", "past", 1, ""), ("K4", "يلزم {LGm} ", "nom", 0, ""), ("K5", "متى ", "past", 0, " {G}"),
        ("K6", "يتوقف {Gm} على ", "gen", 0, ""), ("K7", "{Gneg} بغير ", "gen", 1, ""), ("K8", "من شروط {Gm} ", "nom", 0, ""), ("K9", "إذا ", "past", 0, " جاز {Gm}"), ("K10", "{Gm} {marhun} ب", "gen", 0, ""),
        ("K11", "لا بد {LGm} من ", "gen", 0, ""), ("K12", "يشترط {LGm} ", "nom", 0, ""), ("K13", "لا يجوز {Gm} قبل ", "gen", 1, ""), ("K14", "{G} بعد ", "gen", 0, ""), ("K20", "{KULL}", "past", 0, "{KULL2}")]
C_HO = [("K15", "يستلزم {Gm} ", "acc", 0, ""), ("K16", "لا سبيل إلى {Gm} إلا ب", "gen", 1, ""), ("K17", "إن ", "past", 0, " صح {Gm}"), ("K18", "{Gm} {muallaq} على ", "gen", 0, ""), ("K21", "{ILLA}", "past", 1, "{ILLA2}")]
B_TR = [("B1", " ما لم ", "juss"), ("B2", " إلا إذا ", "past"), ("B3", " ويمنع ذلك ", "nom"), ("B4", " ويسقط ذلك إن ", "past"), ("B5", " مع انتفاء ", "gen"), ("B6", " ويحول دون ذلك ", "nom"),
        ("B7", " ويبطل ذلك ب", "gen"), ("B8", " ولا يصح ذلك مع ", "gen"), ("B9", " ولا أثر لذلك إن ", "past"), ("B13", " إلا {man} ", "past")]
B_HO = [("B10", " وينتفي ذلك عند ", "gen"), ("B11", " ويعطل ذلك ", "nom"), ("B12", " ويمتنع ذلك إذا ", "past"), ("B14", " عدا {man} ", "past")]
SEP = {"B3", "B4", "B6", "B7", "B8", "B9", "B10", "B11", "B12"}        # مانعٌ بجملةٍ مستقلّة؛ يصحّ بعد كلّ صدر
FREE = {"K1", "K2", "K5", "K9", "K14", "K20"}                          # صدرٌ مثبتٌ يقبل «ما لم» و«إلّا إذا» و«مع انتفاء»
AMM = {"K20", "K21"}; AMB = {"B13", "B14"}                              # قاعدةٌ عامّة: «كلُّ من …»، «إلّا من …»
def allowed(kt, bt): return bt[0] not in AMB if kt is None else (kt[0] == "K20" if bt[0] in AMB else kt[0] in FREE or bt[0] in SEP)
def human(fr): return fr["subj"] is T.PM or fr["subj"] is T.PF
def amm(fr):
    """(صدرُ «كلُّ من» وذيلُه، صدرُ «إلّا من» وذيلُه أو None)"""
    noun = "من" if human(fr) else fr["subj"][0].split()[0][2:]; a, z = fr["g"].split("{s}"); an, zn = fr["gneg"].split("{s}")
    if an.endswith(" ل"): il = (an[:-1] + "إلا ل" + ("من" if human(fr) else "ما") + " ", zn)
    elif an.endswith((" في ", " ب")): il = None
    else: il = (an + "إلا " + ("من" if human(fr) else "ما") + " ", zn)
    return (a + "كل " + noun + " ", z), il
def rule(fr, s, reqs, kt, bt):
    fm = fem(fr); Gm = fr["gm"].format(s=s); ta = Gm.split(" ")[0].endswith("ة"); g = dict(G=fr["g"].format(s=s), Gneg=fr["gneg"].format(s=s), Gm=Gm, LGm=lam(Gm), marhun="مرهونة" if ta else "مرهون", muallaq="معلقة" if ta else "معلق", man="من" if human(fr) else "ما"); ku, il = amm(fr); g.update(KULL=ku[0], KULL2=ku[1], ILLA=il[0] if il else "", ILLA2=il[1] if il else "")
    t = ""; spans = []; conds = [r for r in reqs if r[2] > 0]; blk = [r for r in reqs if r[2] < 0]
    if conds:
        t += kt[1].format(**g)
        for i, (key, e, sg) in enumerate(conds):
            if i: t += " و"
            pre, sp = req_form(e, kt[2], fm); t += pre; spans.append((len(t), len(t) + len(sp), sg, key)); t += sp
        t += kt[4].format(**g)
        if blk: t += "،"
    else: t += g["G"]
    for key, e, sg in blk:
        t += (bt[1] if conds or bt[0] in ("B1", "B2", "B5") else "،" + bt[1]).format(**g)
        pre, sp = req_form(e, bt[2], fm); t += pre; spans.append((len(t), len(t) + len(sp), sg, key)); t += sp
    return t + ".", spans
E_TR = {P: T.EV_TR[P] + T.EV_HO[P] + [("a9", "تبين أن {svo}"), ("a10", "أقر الجميع بأن {svo}"), ("a11", "صح أن {svo}"), ("a12", "ليس صحيحا أن {nsvo}"), ("a13", "{svo} وهذا ثابت في الملف")],
        N: T.EV_TR[N] + T.EV_HO[N] + [("d10", "تبين أن {nsvo}"), ("d11", "ليس صحيحا أن {svo}"), ("d12", "من الخطأ القول إن {svo}"), ("d13", "كذب من زعم أن {svo}"), ("d14", "أنكر الشهود أن {svo}")],
        U: T.EV_TR[U] + T.EV_HO[U] + [("u9", "يقال إن {svo} ولا دليل على ذلك"), ("u10", "زعم بعضهم أن {svo} ثم رجع عن قوله"), ("u11", "طلب التحقق من {mas}"), ("u12", "شهادة من قال إن {svo} ملغاة"), ("u13", "لم يرد في الملف شيء عن {mas}")]}
E_HO = {P: [("a14", "أجمع الحاضرون على أن {svo}"), ("a15", "في الملف ما يثبت أن {svo}"), ("a16", "صدق من قال إن {svo}")],
        N: [("d15", "باطل ما نسب من أن {svo}"), ("d16", "أجمع الحاضرون على أن {nsvo}"), ("d17", "غير صحيح أن {svo}")],
        U: [("u14", "لا يدرى أحد هل {hal}"), ("u15", "لم يصل رد بشأن {mas}"), ("u16", "سقطت شهادة من قال إن {svo}"), ("u17", "ربما {svo} وربما كان ذلك وهما")]}
def fem_masdar(t, m):
    t = T.fem_masdar(t, m); return t
def ev(e, s, tpl, fm): return fem_masdar(fem_fix(tpl.format(s=s, **ev_forms(e, s)), s, fm), e[3]) + "."
if __name__ == "__main__":
    from atur2 import F2
    from atur import F
    r = random.Random(3)
    for fr in (F2[0], F2[2], F2[7], F2[13], F[5]):
        s = fr["subj"][0]; R = reqs_of(fr)
        for kt in C_TR[7:] + C_HO:
            bt = r.choice([b for b in B_TR[6:] + B_HO if allowed(kt, b)]); t, sp = rule(fr, s, R, kt, bt); print(kt[0], bt[0], t, [(t[a:b], g) for a, b, g, _ in sp])
    for fr in F2:
        s = fr["subj"][0]
        for key, e, sg in reqs_of(fr): print(fr["id"], key, "|", " / ".join(req_form(e, x, fem(fr))[1] for x in ("past", "juss", "gen", "nom", "acc")), "|", ev(e, s, r.choice(E_HO[N])[1], fem(fr)), "|", ev(e, s, r.choice(E_HO[U])[1], fem(fr)))
