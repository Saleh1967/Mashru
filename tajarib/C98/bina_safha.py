# -*- coding: utf-8 -*-
"""يبني safha/index.html وsafha/qadaya.json من مخرجات الشبكة كما خرجت: كلُّ قضايا الاختبار الثالث، وأخطاؤها معها. لا رقمَ يُكتب بيدٍ هنا."""
import json, os, numpy as np
from mushtarak import *
rj = lambda f: json.load(open(f, encoding="utf8")); r3 = lambda n: [json.loads(l) for l in open(f"maddah3/{n}.jsonl", encoding="utf8")]
Z = np.load("awzan_c98c.npz"); Q = Qiraa2.load(Z); C = {}
for k, f in (("c_case_keys", "c_cases"), ("c_case2_keys", "c_cases2")): X = np.load(f"feat/{f}.npz")["X"]; X = X.reshape(len(X), -1).astype(np.float64); m, _ = Q.parts(X); C.update({tuple(x): (p, float(a)) for x, p, a in zip(rj(f"feat/{k}.json"), Q.proba(X), m)})
AT = {tuple(json.loads(k)): v for k, v in rj("feat/athar.json").items()}; rn = lambda v: [round(float(x), 3) for x in v]; out = []
for c, r in zip(r3("cases_test"), rj("feat/c_pred_names.json")["test"]):
    nm = [x[0] for x in r]; sg = [x[1] for x in r]; sp = []; p = 0
    for n, g in r: a = c["rule"].find(n, p); assert a >= 0, (n, c["rule"]); sp.append([a, a + len(n), g]); p = a + len(n)
    rows = []; cells = []
    for n in nm:
        row = []
        for e in c["ev"]:
            if not ittihad(c["s"], e): row.append(dict(y=U, g=1)); continue
            pj, m = C[(n, c["s"], e)]; d = dict(y=int(pj.argmax()), p=rn(pj), m=round(m, 3)); at = AT.get((n, c["s"], e))
            if at: d["h"] = {j: [round(v[0], 2), round(v[1], 2), round(v[2], 2), round(v[3], 2)] for j, v in at.items()}
            row.append(d)
        rows.append(row); cells.append([x["y"] for x in row])
    v, mis, rej, con = judge(sg, cells) if nm else (None, [], [], []); G = lambda ix: [c["names"][i] for i in ix]; gm = [("انتفاء " if (c["verdict"], c["signs"][i]) in (("missing", -1), ("blocked", 1)) else "") + f"«{c['names'][i]}»" for i in {"missing": c["missing"], "blocked": c["rejected"], "conflict": c["conflict"], "eligible": []}[c["verdict"]]]; okb = [tuple(x) for x in r] == list(zip(c["names"], c["signs"])); ok = v == c["verdict"] and (v != "missing" or sorted(nm[i] for i in mis) == sorted(G(c["missing"]))); why = ""
    if not ok:
        bad = [(i, j) for i in range(len(nm)) for j in range(len(c["ev"])) if okb and cells[i][j] != c["cells"][i][j]]
        why = ("قُرئ " + "، و".join(f"الشاهدُ {j+1} على «{nm[i]}»: «{NAMES[cells[i][j]]}»، والصوابُ «{NAMES[c['cells'][i][j]]}»" for i, j in bad[:2]) + ".") if okb else "لم تُقرأ حدودُ المطلوبات في القاعدة حرفًا حرفًا."
    out.append(dict(id=c["id"], s=c["s"], rule=c["rule"], ev=c["ev"], nm=nm, sg=sg, sp=sp, r=rows, gv=c["verdict"], gm=gm, ok=int(ok), why=why))
N = rj("natija_c1.json"); assert sum(x["pred"] == y["gold"] for x, y in zip(N["cases"], N["cases"])) == N["raw"]["verdict"]["k"]; print("قضايا", len(out), "صائبةٌ حكمًا وأسماءً", sum(x["ok"] for x in out), "وفي النتيجة", N["raw"]["right_when_decided"]["k"]); assert sum(x["ok"] for x in out) == N["raw"]["right_when_decided"]["k"]
B, A = rj("natija_b1.json"), rj("natija_1.json"); T = rj("tafsir.json"); f = lambda d: f"{d['k']} من {d['n']}"; best = max([N["direct"]["linear"]] + N["direct"]["mlp"], key=lambda r: r["verdict"]["k"])["verdict"]
H = lambda t, d, th, n, ok: dict(t=t, r=f"{round(100 * d['p'])}%", p=d["p"], th=th, n=f"{f(d)}. {n}", ok=int(ok))
hyp = [H("الحكمُ من نصّ القاعدة والشواهد", N["raw"]["verdict"], round(best["p"] + .10, 4), f"أحسنُ رأسٍ مباشرٍ معتمٍ على جيس نفسِه: {f(best)}. وقراءةٌ بقائمة كلماتٍ كُتبت باليد: {f(N['hand_cues_raw']['verdict'])}.", N["ahkam"]["H2c"]),
       H("قراءةُ الشاهد الواحد على المطلوب الواحد", N["reading"]["network"], .90, f"السطحُ بلا جيس: {f(N['reading']['surface_tfidf'])}.", N["ahkam"]["H1c"]),
       H("ما تنطق به الحراسة", N["raw_guarded"]["decided"], .40, f"وفيه {N['raw_guarded']['false_license']['k']} ترخيصٍ خاطئ من {N['raw_guarded']['false_license']['n']}، وهو صوابٌ تامّ في {f(N['raw_guarded']['right_when_decided'])}.", N["ahkam"]["H4c"]),
       H("قالت «ناقص» حيث ينقص شيء", N["raw"]["missing_said"], None, "وصفٌ لم تُسجَّل له عتبة.", 1),
       H("سمّت الناقصَ حرفًا حرفًا", N["raw"]["missing_named"], .70, f"سقط. وبالمطلوبات معطاةً لا مقروءة: {f(N['given_bounds']['missing_named'])}. والرأسُ المعتم: {f(max([N['direct']['linear']] + N['direct']['mlp'], key=lambda r: r['missing_named']['k'])['missing_named'])}.", N["ahkam"]["H3c"]),
       H("حدودُ المطلوبات في صيغٍ لم تُر", N["bounds"]["unseen"], .80, "سقط، وأكثرُه باءٌ متّصلةٌ بقيت في أوّل الاسم.", N["ahkam"]["H5c"]),
       H("القسمُ على شجرة Mashru بأسماءٍ مخترَعة", B["qism2"]["verdict"], .70, f"سقط بسؤالين (الجولة الثانية). ترخيصٌ خاطئ: {B['qism2']['false_license']['k']} من {B['qism2']['false_license']['n']}.", B["ahkam"]["H6b"]),
       H("استدلالٌ عربيٌّ عامّ، XNLI الرسميّ", A["H8"]["jais"], .62, f"سقط (الجولة الأولى). السطحُ: {round(100 * A['H8']['surface']['p'])}%.", A["ahkam"]["H8"])]
end = [dict(h="ما بُرهن في Lean", l=[["shabaka_hiya_alqadi", "طبقةُ العتبة هي حكمُ دفتر nabt بعينه، لكلّ قارئٍ وكلّ عددٍ من المطلوبات والشواهد."], ["naqs_lazim", "كلُّ إكمالٍ يُرخِّص لا بدّ أن يأتي بالناقص الذي سُمّي."], ["naqs_kafi", "ويكفيه أن يأتي به، إن لم يأتِ معه قادح."], ["khata_muayyan", "إن صحّت المطلوباتُ وأخطأ الحكم، فالخطأ في خليّةٍ مقروءةٍ بعينها، لا في الحساب."], ["hirasa_salima", "ما تنطق به الحراسةُ هو حكمُ المرجع ما دامت قيمُه داخل مجموعات الخلايا."]]),
       dict(h="ما بقي", l=[["", "جيس هنا هو Jais-3-0.9B لا 7B. ودفترُ 7B جاهزٌ ولم يُشغَّل."], ["", "داخلُ جيس (الطبقات 1 إلى 16) ما زال معتمًا. الذي تغيّر أنّه لا يملك إلّا أن يجيب عن زوجٍ واحدٍ بكلمة."], ["", f"أنصبةُ الكلمات في الخلايا الخطّيّة لم تصدق تعليلًا: حذفُ أعلاها قلب القراءة في {T['flips_top']} من {T['n']}، وحذفُ كلمةٍ عشوائيّة قلبها في {T['flips_random']}. فالذي تراه هنا أثرُ الحذف نفسِه."], ["", "القضايا كلُّها كتبها البنّاء، ومحجوبةٌ عن التدريب. ليست مرجعًا مستقلًّا."], ["", "لا اعتماد: adoption_authorized=false."]])]
D = dict(th=round(1 - float(Z["qhat"]), 6), cases=[x for x in out if x["nm"]], mh=f"أصابت الحكمَ في {f(N['raw']['verdict'])}، وسمّت الناقصَ تمامًا في {f(N['raw']['missing_named'])}", mp="على ستّة عشر بابًا لم ترها في التدريب، ونصفُ صيغها جديد. العلامةُ على كلّ شريطٍ هي العتبةُ التي كُتبت قبل التشغيل، والأحمرُ ما سقط دونها.", hyp=hyp, end=end)
json.dump(D, open("safha/qadaya.json", "w", encoding="utf8"), ensure_ascii=False, separators=(",", ":")); open("safha/index.html", "w", encoding="utf8").write(open("safha/qalib.html", encoding="utf8").read()); print(os.path.getsize("safha/qadaya.json"), "بايت"); [print(h["ok"], h["t"], h["r"], h["th"], h["n"]) for h in hyp]
