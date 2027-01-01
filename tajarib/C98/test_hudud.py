# -*- coding: utf-8 -*-
"""فكُّ الحدود وأنصبةُ الكلمات: توقّعاتٌ مكتوبةٌ بيدٍ قبل التشغيل، وثلاثُ طفراتٍ يجب أن تُقتل."""
import numpy as np, mushtarak as M
O, Bc, Ic, Bm, Im = range(5)
def E(tags, soft={}):
    """احتمالاتٌ مصطنعة: 0.9 للوسم، و soft[i]=(وسمٌ مزاحم، احتمالُه)"""
    L = np.full((len(tags), 5), .02)
    for i, t in enumerate(tags): L[i, t] = .9
    for i, (t, p) in soft.items(): L[i] = .02; L[i, t] = p; L[i, tags[i]] = .94 - p
    return np.log(L / L.sum(1, keepdims=True))
t1 = "لا يحصل سامي على القرض إلا إذا قدم كفيلا وسدد ديونه القديمة ما لم يتعثر في السداد."
g1 = [O] * 7 + [Bc, Ic, Bc, Ic, Ic, O, O, Bm, Im, Im]; w1 = [("قدم كفيلا", 1), ("سدد ديونه القديمة", 1), ("يتعثر في السداد", -1)]
L1 = E(g1, {8: (Bc, .55)})                                   # «كفيلا» يميل إلى بدء مطلوبٍ جديد بلا عاطف: القيدُ يمنعه
t2 = "زراعة الحقل مرهونة بحرثه قبل المطر ونيله السماد."; g2 = [O, O, O, Bc, Ic, Ic, Bc, Ic]; w2 = [("حرثه قبل المطر", 1), ("نيله السماد", 1)]; h2 = [False] * 3 + [True] + [False] * 4
t3 = "يلزم بيعها كتبا."; g3 = [O, Bc, Ic]; w3 = [("بيعها كتبا", 1)]          # باءٌ من أصل الكلمة لا تُنزع
def run(fk, strip=True): return [M.asma(t1, fk(L1, t1.split(" ")), [False] * 17), M.asma(t2, fk(E(g2), t2.split(" ")), h2 if strip else [False] * 8), M.asma(t3, fk(E(g3), t3.split(" ")), [False] * 3)]
W = [w1, w2, w3]; assert run(M.fakk) == W, run(M.fakk); print("الحدود: 3 من 3 كما كُتبت باليد")
assert M.fakk(E([Ic, Ic, O]), ["ا", "ب", "ج"])[0] not in (Ic, Im); print("لا يبدأ التتابعُ بـI")
m1 = run(lambda L, w: M.viterbi(L)); print("R1 إسقاطُ قيد العاطف:", "مقتولة" if m1 != W else "نجت!"); assert m1 != W
m2 = run(M.fakk, strip=False); print("R2 إهمالُ خليّة الحرف المتّصل:", "مقتولة" if m2 != W else "نجت!"); assert m2 != W
# الأنصبة
r = np.random.default_rng(0); d = 7; q = M.Qari(r.normal(size=(3, 2 * d)), r.normal(size=3), r.normal(size=2 * d), r.uniform(.5, 2, 2 * d)); last, T = r.normal(size=d), r.normal(size=(5, d)); a, tk = q.nasib(last, T); lg = q.logits(np.r_[last, T.mean(0)][None])[0]
assert abs(q.b + a + tk.sum(0) - lg).max() < 1e-12; print("مجموعُ الأنصبة = المنطق (خطأ", f"{abs(q.b + a + tk.sum(0) - lg).max():.1e})")
bad = abs(q.b + a + tk[1:].sum(0) - lg).max(); print("R3 إسقاطُ كلمةٍ من المجموع:", "مقتولة" if bad > 1e-6 else "نجت!"); assert bad > 1e-6
# القراءةُ المشتركة: احتمالاتٌ موجبةٌ مجموعُها 1، وصلةٌ معدومةٌ تعني «لم يبتّ»
Qa = M.Qiraa2(M.Qari(np.array([[-1.] * 2, [1.] * 2]) * 50, np.array([50., -50.]), np.zeros(2), np.ones(2)), M.Qari(np.array([[9., 0], [0, 9.], [0, 0]]), np.zeros(3), np.zeros(2), np.ones(2))); p = Qa.proba(np.array([[0., 0.], [3., 0.], [0., 3.]])); assert abs(p.sum(1) - 1).max() < 1e-12 and p.argmax(1).tolist() == [2, 0, 1]; print("القراءةُ المشتركة: لا صلة ← لم يبتّ، ثمّ أثبت، ثمّ نفى")
