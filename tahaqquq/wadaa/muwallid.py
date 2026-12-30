"""مولِّداتُ `test_wadaa.py`: كلماتٌ وجملٌ مشكولةٌ تُبنى من تحليلها، ومعها ما تودِعه بالبناء. كتبها البنّاءُ بقواعد التصريف والإعراب، ولا تقرأ شفرةَ Lean ولا جداولَه.

- `afal()`: تصريفُ مئة بناءٍ من خمسةٍ وثلاثين جذرًا (السالمُ والمثالُ والمهموزُ والأجوفُ والمضعَّف، المجرَّدُ وثمانيةٌ من المزيد) ماضيًا ومضارعًا وأمرًا، معلومًا ومجهولًا؛ والمتوقَّعُ من الكلمة
  وحدها ما اتّفقت عليه وجوهُها المولَّدةُ هنا كلُّها (`jamia`). ومجهولُ الأجوف قبل الساكن («بُعْتُ») لا يُولَّد: يُجتنب للّبس (الألفية س337).
- `asma()`: أسماءٌ من أوزانٍ شتّى في اثني عشر قالبًا.
- `jumal(n, bizra)`: جملٌ من ستّ كلماتٍ فأقلّ على أشكال المواصفة، ببذرةٍ ثابتة؛ ولا تعتمد إلّا `Random.random` (تتابعُه لبذرته ثابتٌ بين إصدارات بايثون). وما تعدّدت وجوهُ فعله في موضعه
  من الجذور المولَّدة هنا لا يُولَّد (`wujuh`).
"""
import random

A, U, I, O, SH = 'َ', 'ُ', 'ِ', 'ْ', 'ّ'
AN, UN, IN = 'ً', 'ٌ', 'ٍ'

# ------------------------------------------------------------------ الأفعال
# الفعلُ جذوعُه، كلُّ جذعٍ قبل حركةٍ وقبل ساكن: الماضي (0، 1) ومجهولُه (2، 3)، وحركةُ سابقة المضارع (4)، والمضارعُ (5، 6) ومجهولُه (7، 8)، والأمرُ (9) وجذعاه (10، 11)


def wahid(m, M, h, d, D, a):
    """ما جذعُه واحدٌ قبل الحركة والساكن."""
    return m, m, M, M, h, d, d, D, D, a + O, a, a


def salim(r, bab, vp=None, vm=None):
    a, b, c = r
    w = a + O if a != 'و' else 'و'
    if bab == 'I' and vm is None:                               # المثالُ بحذف فائه: «يَعِدُ»، «يَضَعُ»
        return wahid(a + A + b + A + c, a + U + b + I + c, A, b + vp + c, w + b + A + c, b + vp + c)
    if bab == 'I':
        return wahid(a + A + b + vp + c, a + U + b + I + c, A, a + O + b + vm + c, w + b + A + c, 'ا' + a + O + b + vm + c)
    if bab == 'II':
        return wahid(a + A + b + SH + A + c, a + U + b + SH + I + c, U, a + A + b + SH + I + c, a + A + b + SH + A + c, a + A + b + SH + I + c)
    if bab == 'III':
        return wahid(a + A + 'ا' + b + A + c, a + U + 'و' + b + I + c, U, a + A + 'ا' + b + I + c, a + A + 'ا' + b + A + c, a + A + 'ا' + b + I + c)
    if bab == 'IV':
        return wahid('أ' + A + a + O + b + A + c, 'أ' + U + w + b + I + c, U, w + b + I + c, w + b + A + c, 'أ' + A + a + O + b + I + c)
    if bab in ('V', 'VI'):
        x = 'ت' + A + a + A + (b + SH if bab == 'V' else 'ا' + b) + A + c
        return wahid(x, 'ت' + U + a + U + (b + SH if bab == 'V' else 'و' + b) + I + c, A, x, x, x)
    p = {'VII': 'ن' + O + a, 'VIII': a + O + 'ت', 'X': 'س' + O + 'ت'}[bab]
    y = a + O + b if bab == 'X' else b
    return wahid('ا' + p + A + y + A + c, 'ا' + p + U + y + I + c, A, p + A + y + I + c, p + A + y + A + c, 'ا' + p + A + y + I + c)


def ajwaf(r, bab, v=None):
    a, _, c = r
    if bab == 'I':
        t, x = {U: ('و', U), I: ('ي', I), A: ('ا', I)}[v]         # عينُ مضارعه، وحركةُ فائه في «قُلْتُ» و«بِعْتُ» و«خِفْتُ»
        return a + A + 'ا' + c, a + x + c, a + I + 'ي' + c, None, A, a + v + t + c, a + v + c, a + A + 'ا' + c, a + A + c, a + v + c + O, a + v + t + c, a + v + c
    if bab in ('IV', 'X'):
        p, h, q = ('أ' + A, U, '') if bab == 'IV' else ('اس' + O + 'ت' + A, A, 'س' + O + 'ت' + A)
        x, M = p + a + I + 'ي' + c, p[:-1] + U + a + I
        return p + a + A + 'ا' + c, p + a + A + c, M + 'ي' + c, M + c, h, q + a + I + 'ي' + c, q + a + I + c, q + a + A + 'ا' + c, q + a + A + c, p + a + I + c + O, x, p + a + I + c
    if bab in ('VII', 'VIII'):
        p = 'ن' + O + a if bab == 'VII' else a + O + 'ت'
        x, xs = p + A + 'ا' + c, p + A + c
        return 'ا' + x, 'ا' + xs, 'ا' + p + I + 'ي' + c if bab == 'VIII' else None, None, A, x, xs, None, None, 'ا' + xs + O, 'ا' + x, 'ا' + xs
    return salim(r, bab)


def mudaaf(r, bab, v=None):
    a, b, _ = r
    if bab == 'I':
        x = a + v + b + SH
        return a + A + b + SH, a + A + b + A + b, a + U + b + SH, a + U + b + I + b, A, x, a + O + b + v + b, a + A + b + SH, a + O + b + A + b, x + A, x, 'ا' + a + O + b + v + b
    if bab == 'IV':
        p = 'أ' + A + a
        return p + A + b + SH, p + O + b + A + b, 'أ' + U + a + I + b + SH, 'أ' + U + a + O + b + I + b, U, a + I + b + SH, a + O + b + I + b, a + A + b + SH, a + O + b + A + b, p + I + b + SH + A, p + I + b + SH, p + O + b + I + b
    if bab == 'X':
        p = 'س' + O + 'ت' + A + a
        return 'ا' + p + A + b + SH, 'ا' + p + O + b + A + b, 'اس' + O + 'ت' + U + a + I + b + SH, None, A, p + I + b + SH, None, p + A + b + SH, None, 'ا' + p + I + b + SH + A, 'ا' + p + I + b + SH, None
    if bab in ('VII', 'VIII'):
        p = 'ن' + O + a if bab == 'VII' else a + O + 'ت'
        x = p + A + b + SH
        return 'ا' + x, 'ا' + p + A + b + A + b, 'ا' + p + U + b + SH if bab == 'VIII' else None, None, A, x, None, None, None, 'ا' + x + A, 'ا' + x, None
    return salim(r, bab)


MUJARRAD = [('كتب', A, U), ('ضرب', A, I), ('ذهب', A, A), ('علم', I, A), ('كرم', U, U), ('جلس', A, I), ('سءل', A, A), ('قرء', A, A), ('خرج', A, U), ('سمع', I, A), ('قتل', A, U), ('شرب', I, A), ('دخل', A, U),
            ('وعد', I, None), ('وضع', A, None), ('وجد', I, None)]
MAZID = {'كتب': 'II III VI VIII X', 'كرم': 'II IV V', 'علم': 'II IV V X', 'قتل': 'II III VI VIII', 'طلق': 'II IV VII', 'خرج': 'II IV V X', 'كسر': 'II V VII', 'جمع': 'II III IV V VIII', 'وصل': 'II III IV V VI'}
AJWAF = {'قول': (U, 'III'), 'قوم': (U, 'II III IV X'), 'بيع': (I, 'III'), 'سير': (I, ''), 'خوف': (A, 'II IV'), 'نوم': (A, ''), 'عود': (U, 'II IV X'), 'خير': (I, 'II VIII'), 'قود': (U, 'VII VIII')}
MUDAAF = {'ردد': (U, 'II V VIII X'), 'مرر': (U, 'IV X'), 'عدد': (U, 'II IV VIII X'), 'شدد': (U, 'II V VIII'), 'حبب': (I, 'II IV V X'), 'ضمم': (U, 'VII')}
ABNIYA = {**{(r, 'I'): salim(r, 'I', vp, vm) for r, vp, vm in MUJARRAD}, **{(r, b): salim(r, b) for r, l in MAZID.items() for b in l.split()},
          **{(r, b): f(r, b, v) for f, l in ((ajwaf, AJWAF), (mudaaf, MUDAAF)) for r, (v, bs) in l.items() for b in ['I'] + bs.split()}}

# لواحقُ الماضي: اللاحقة، وأساكنٌ ما قبلها، والشخص
MADI = {'هو': (A, 0, 'غائب'), 'هي': (A + 'ت' + O, 0, 'غائب'), 'هما': (A + 'ا', 0, 'غائب'), 'هما2': (A + 'ت' + A + 'ا', 0, 'غائب'), 'هم': (U + 'و', 0, 'غائب'), 'هنّ': (O + 'ن' + A, 1, 'غائب'), 'أنتَ': (O + 'ت' + A, 1, 'مخاطب'),
        'أنتِ': (O + 'ت' + I, 1, 'مخاطب'), 'أنتما': (O + 'ت' + U + 'م' + A + 'ا', 1, 'مخاطب'), 'أنتم': (O + 'ت' + U + 'م' + O, 1, 'مخاطب'), 'أنتنّ': (O + 'ت' + U + 'ن' + SH + A, 1, 'مخاطب'), 'أنا': (O + 'ت' + U, 1, 'متكلم'), 'نحن': (O + 'ن' + A + 'ا', 1, 'متكلم')}
# سوابقُ المضارع ولواحقُه («» ما يُعرب بالحركة)، وأساكنٌ ما قبلها؛ والتاءُ للغائبة وللمخاطب
MUDARI = {'هو': ('ي', '', 0, 'غائب'), 'هي': ('ت', '', 0, 'غائب'), 'أنتَ': ('ت', '', 0, 'مخاطب'), 'أنا': ('أ', '', 0, 'متكلم'), 'نحن': ('ن', '', 0, 'متكلم'), 'هما': ('ي', A + 'ا', 0, 'غائب'), 'هما2': ('ت', A + 'ا', 0, 'غائب'), 'أنتما': ('ت', A + 'ا', 0, 'مخاطب'),
          'هم': ('ي', U + 'و', 0, 'غائب'), 'أنتم': ('ت', U + 'و', 0, 'مخاطب'), 'أنتِ': ('ت', I + 'ي', 0, 'مخاطب'), 'هنّ': ('ي', O + 'ن' + A, 1, 'غائب'), 'أنتنّ': ('ت', O + 'ن' + A, 1, 'مخاطب')}
RAF, NASB, JARR, JAZM = 0, 1, 2, 3
HARAKA, TANWIN = (U, A, I, O), (UN, AN, IN)


def madi(t, p, maj):
    """جذعُ الماضي ولاحقتُه وشخصُه، أو لا شيء."""
    x, s, sh = MADI[p]
    j = t[2 * maj + s]
    return j and (j, x, sh)


def mudari(t, p, maj, h):
    """المضارعُ بإعرابه؛ والمضعَّفُ المجزومُ بحركةٍ («لَمْ يَرُدَّ»)."""
    s, x, sakin, sh = MUDARI[p]
    f, k = t[5 + 2 * maj], t[6 + 2 * maj]
    j = f
    if sakin:
        j = k
    elif x == '':
        x = HARAKA[h]
        if h == JAZM:
            j, x = (f, A) if f and f.endswith(SH) else (k, O)
    elif h == RAF:
        x += 'ن' + (I if x == A + 'ا' else A)
    return j and (s + (U if maj else t[4]) + j, x, sh)


def kalima(j, x):
    return j + x + ('ا' if x.endswith(U + 'و') else '')


def amr(t):
    yield t[9]
    if t[9].endswith(O) and not t[0].startswith('ان'):          # «ليس في الكلام انفعلته» (الكتاب س16662)
        yield t[9] + 'ن' + A + 'ا'                              # بضمير المتكلّمين
    for x, s in ((I + 'ي', 0), (A + 'ا', 0), (U + 'وا', 0), (O + 'ن' + A, 1)):
        if t[10 + s]:
            yield t[10 + s] + x


def jamia(l):
    """ما اتّفقت عليه الوجوه: طلبٌ كلُّها، أو خبرٌ زمنُه واحدٌ بما اشتركت فيه؛ وإلّا فلا حكم."""
    if l == {'أمر'}:
        return 'لا_يودِع أمر'
    if 'أمر' in l or len({z for z, _, _ in l}) != 1:
        return 'لا_حكم'
    return f'مثبت {min(l)[0]}: حدث k1' + (f'؛ {"نائبه" if min(l)[1] else "منه"} {min(l)[2]}' if len(l) == 1 else '')


def afal():
    j = {}
    for t in ABNIYA.values():
        for maj in (0, 1):
            for z, x in [('مضى', madi(t, p, maj)) for p in MADI] + [('حال_أو_مستقبل', mudari(t, p, maj, RAF)) for p in MUDARI]:
                if x:
                    j.setdefault(kalima(*x[:2]), set()).add((z, maj, x[2]))
        for w in amr(t):
            j.setdefault(w, set()).add('أمر')
    return [(w, jamia(l)) for w, l in j.items()]


# ------------------------------------------------------------------ الأسماء
SHAMSIYYA = set('تثدذرزسشصضطظلن')
ASMA = """رَجُل وَلَد كِتَاب بَاب بَيْت قَلَم طِفْل طَالِب مُعَلِّم مَلِك عَالِم كَاتِب شَاعِر تَاجِر طَبِيب صَدِيق عَدُوّ نَبِيّ وَلِيّ صَبِيّ ذَكِيّ قَوِيّ غَنِيّ عَرَبِيّ كُرْسِيّ شَقِيّ مَدْرَسَة
شَجَرَة مَدِينَة قَرْيَة امْرَأَة بِنْت أُخْت يَد شَمْس قَمَر نَجْم سَمَاء مَاء هَوَاء دَوَاء بِنَاء شَيْء ضَوْء جُزْء بِئْر رَأْس فَأْس ذِئْب سُؤَال مَسْأَلَة رِسَالَة قِرَاءَة كِتَابَة عِلْم ظُلْم عَدْل نُور نَار
دَار مَال حَال طَرِيق جَبَل بَحْر نَهْر سُوق مَسْجِد مَكْتَب مَلْعَب مَطْبَخ مِفْتَاح مِصْبَاح مِنْدِيل عُصْفُور غُرَاب أَسَد كَلْب قِطّ فَرَس جَمَل نَاقَة طَائِر قَائِد سَائِق زَائِر جَائِزَة حَائِط مُهَنْدِس
مُدِير مُسَافِر مُجْتَهِد مُسْتَشْفَع مُسْتَعْمَل مَقْتُول مَكْتُوب مَبِيع مَقُول قَوْل بَيْع نَوْم صَوْم خَوْف سَيْف ضَيْف لَيْل يَوْم عَام شَهْر سَاعَة أُسْتَاذ إِنْسَان حَيَوَان شَيْطَان سُلْطَان بُسْتَان حَقّ رَبّ حُبّ
سِرّ ظِلّ حَدّ خَطّ جَدّ عَمّ أُمّ أَب جِسْم اسْم ابْن دَلْو ظَبْي جَرْو سَعْي رَأْي وَعْي نَحْو لَهْو عَفْو كَرِيم جَمِيل كَبِير صَغِير طَوِيل قَصِير جَدِيد قَدِيم شَدِيد خَفِيف ثَقِيل حَسَن صَعْب سَهْل حُلْو مُرّ
حَارّ بَارِد وَاسِع ضَيِّق طَيِّب مَيِّت سَيِّد جَيِّد عَطْشَان إِكْرَام اجْتِمَاع انْطِلَاق اسْتِغْفَار تَعْلِيم تَعَلُّم تَقَاتُل قِتَال مُقَاتَلَة مَوْعِد مَوْضِع مِيزَان مِيلَاد مِيعَاد كَبْش تُفَّاح رُمَّان خَبَّاز
نَجَّار حَدَّاد عُمَّال تُجَّار كُتَّاب رِجَال أَوْلَاد كُتُب بُيُوت أَقْلَام قُلُوب نُجُوم طُلَّاب حِجَارَة إِخْوَة فِتْيَة أَطِبَّة حُزْن فَرَح غَضَب صَبْر شُكْر حَمْد سَلَام كَلَام خُبْز لَبَن عَسَل دِرْهَم دِينَار
بُرْقُع سَفَرْجَل قِرْطَاس قِنْدِيل عَنْكَبُوت""".split()
AALAM = "زَيْد هِنْد بَكْر خَالِد سَعْد قَيْس مُحَمَّد عَلِيّ سَعِيد جَعْفَر".split()


def al(w):
    """المعرَّف: اللامُ مدغمةً في حروفها، ومكسورةً قبل همزة الوصل."""
    return 'ال' + I + w if w[0] == 'ا' else 'ال' + w[0] + SH + w[1:] if w[0] in SHAMSIYYA else 'ال' + O + w


def munawwan(w, h):
    if h != NASB:
        return w + TANWIN[h]
    return (w[:-1] + 'ئ' if w == 'شَيْء' else w) + AN + ('' if w.endswith(('ة', 'اء')) else 'ا')


def mudaf(w, h):
    """قبل ضميرٍ متّصل."""
    return maqad((w[:-1] + 'ت' if w.endswith('ة') else w) + HARAKA[h])


def maqad(x):
    """مقعدُ الهمزة في الحشو: «سَمَاؤُهُ»، «سَمَائِهِ»، «شَيْئُهُ»؛ والمفتوحةُ بعد الألف «ء». وعلى آخر الكلمة تبقى كما هي."""
    i = x.find('ء')
    if i < 0 or i + 2 >= len(x):
        return x
    return x[:i] + ({U: 'ؤ', I: 'ئ'}.get(x[i + 1], 'ء') if x[i - 1] == 'ا' else 'ئ' if x[i - 2:i] == 'ي' + O else 'ء') + x[i + 1:]


def asma():
    """كلُّ اسمٍ في قوالبه؛ والأعلامُ في المنوَّن وحده، وهمزةُ الوصل في غير «ال»."""
    for w in ASMA + AALAM:
        if w in ASMA:
            if w[0] != 'ا':
                yield f'خَرَجَ {al(w)}{U}', 'مثبت مضى: حدث k1؛ منه k2'
                yield f'ذَهَبَ الْوَلَدُ إِلَى {al(w)}{I}', 'مثبت مضى: حدث k1؛ منه k2؛ بحرف إلى k4'
                yield f'{al(w)}{U} فِي الْبَيْتِ', 'مثبت لا_ذكر: كائن في k1 k3'
            y = (w[:-1] + 'ت' if w.endswith('ة') else w) + I + 'ي'
            yield f'الْوَلَدُ {w}{UN}', 'مثبت لا_ذكر: هو_هو k1 k2'
            yield f'خَرَجَ {(w[:-1] + "ت" if w.endswith("ة") else w) + U} الْوَلَدِ', 'مثبت مضى: حدث k1؛ منه k2+k3'
            yield f'{maqad(mudaf(w, RAF) + "ه" + U)} قَائِمٌ', 'مثبت لا_ذكر: هو_هو k1+غائب k2'
            yield f'ضَرَبَ الْوَلَدُ {maqad(mudaf(w, NASB) + "ك" + A)}', 'مثبت مضى: حدث k1؛ منه k2؛ منصوبه k3+مخاطب'
            yield f'{maqad(y)} جَمِيلٌ', 'مثبت لا_ذكر: هو_هو k1+متكلم k2'
            yield f'ذَهَبَ {maqad(y)} إِلَى الْبَيْتِ', 'مثبت مضى: حدث k1؛ بحرف إلى k4'           # حالتُه مقدَّرة: مرفوعٌ أو منصوب
        yield f'خَرَجَ {w}{UN}', 'مثبت مضى: حدث k1؛ منه k2'
        yield f'ضَرَبَ الْوَلَدُ {munawwan(w, NASB)}', 'مثبت مضى: حدث k1؛ منه k2؛ منصوبه k3'
        yield f'مَرَّ الْوَلَدُ بِ{w}{IN}', 'مثبت مضى: حدث k1؛ منه k2؛ بحرف ب k3'


# ------------------------------------------------------------------ الجمل
SALIM = set('طَالِب مُعَلِّم مُهَنْدِس مُسْلِم كَاتِب عَالِم قَائِد سَائِق مُدِير مُسَافِر مُجْتَهِد'.split())       # يُجمع بالواو والنون
SIFAT = 'قَائِم كَرِيم جَمِيل كَبِير صَغِير طَوِيل جَدِيد قَوِيّ وَاسِع مُجْتَهِد حَسَن صَعْب سَهْل بَعِيد قَرِيب غَائِب حَاضِر ذَكِيّ شَدِيد مَشْهُور مَكْتُوب جَالِس عَالِم وَاقِف نَائِم'.split()
MAJMUA = set('رِجَال أَوْلَاد كُتُب بُيُوت أَقْلَام قُلُوب نُجُوم طُلَّاب عُمَّال تُجَّار كُتَّاب حِجَارَة إِخْوَة فِتْيَة أَطِبَّة شَيْء'.split())                       # لا تُثنّى هنا
# أسماءُ الجمل من أسماء القوالب، بلا ما أوّلُه همزةُ وصل، والأبِ (من الستّة)، والمصادرِ والصفات التي يُشبه لفظُها فعلًا
ISM = [w for w in ASMA if w[0] != 'ا' and w not in ('أَب', 'عَطْشَان', 'يَوْم')]
# الضمائرُ المتّصلة: بعد غير الكسر، وبعد الكسر والياء، وشخصُها
DAMAIR = [('هُ', 'هِ', 'غائب'), ('هَا', 'هَا', 'غائب'), ('هُمْ', 'هِمْ', 'غائب'), ('هُمَا', 'هِمَا', 'غائب'), ('هُنَّ', 'هِنَّ', 'غائب'), ('كَ', 'كَ', 'مخاطب'), ('كِ', 'كِ', 'مخاطب'), ('كُمْ', 'كُمْ', 'مخاطب'), ('كُمَا', 'كُمَا', 'مخاطب'), ('كُنَّ', 'كُنَّ', 'مخاطب'),
          ('نَا', 'نَا', 'متكلم')]
JARR_MUNFASIL = {'مِنْ': ('من', 'مِنْهُ مِنْكَ مِنِّي مِنْهَا مِنْهُمْ مِنَّا'), 'إِلَى': ('إلى', 'إِلَيْهِ إِلَيْكَ إِلَيَّ إِلَيْهَا إِلَيْهِمْ إِلَيْنَا'), 'عَنْ': ('عن', 'عَنْهُ عَنْكَ عَنِّي عَنْهَا عَنْهُمْ عَنَّا'),
                 'عَلَى': ('على', 'عَلَيْهِ عَلَيْكَ عَلَيَّ عَلَيْهَا عَلَيْهِمْ عَلَيْنَا'), 'فِي': ('في', 'فِيهِ فِيكَ فِيَّ فِيهَا فِيهِمْ فِينَا')}
JARR_MUTTASIL = {'بِ': ('ب', 'بِهِ بِكَ بِي بِهَا بِهِمْ بِنَا'), 'لِ': ('ل', 'لَهُ لَكَ لِي لَهَا لَهُمْ لَنَا'), 'كَ': ('ك', '')}
SHAKHS = ('غائب', 'مخاطب', 'متكلم', 'غائب', 'غائب', 'متكلم')
# صدورُ الفعليّة: إعرابُ المضارع بعدها (وللماضي None)، والقوّة، والزمن
SUDUR = {'': (RAF, 'مثبت', 'حال_أو_مستقبل'), 'لَمْ': (JAZM, 'منفي', 'مضى'), 'لَمَّا': (JAZM, 'منفي', 'مضى'), 'لَنْ': (NASB, 'منفي', 'مستقبل'), 'لَا': (RAF, 'منفي', 'مستقبل'), 'لَا نهي': (JAZM, 'نهي', ''),
         'قَدْ': (None, 'مثبت', 'مضى'), 'لَقَدْ': (None, 'مثبت', 'مضى'), 'سَوْفَ': (RAF, 'مثبت', 'مستقبل'), 'سَ': (RAF, 'مثبت', 'مستقبل'), 'لِ': (JAZM, 'أمر', '')}


def wujuh():
    """لكلّ صدرٍ: كلُّ صورةٍ للفعل بعده ووجوهُها (المضارعُ في «لَا» مرفوعًا ومجزومًا معًا، وبلا صدرٍ الماضي والمضارعُ والأمر)."""
    m, h, a = {}, {RAF: {}, NASB: {}, JAZM: {}}, {}
    for b, t in ABNIYA.items():
        for maj in (0, 1):
            for p in MADI:
                x = madi(t, p, maj)
                if x:
                    m.setdefault(kalima(*x[:2]), set()).add((maj, p, 'مضى'))
            for i in h:
                for p in MUDARI:
                    x = mudari(t, p, maj, i)
                    if x:
                        h[i].setdefault(kalima(*x[:2]), set()).add((maj, p, i))
        for w in amr(t):
            a.setdefault(w, set()).add('أمر')
    d = lambda *l: {w: set().union(*(x.get(w, set()) for x in l)) for w in set().union(*l)}
    return {'': d(m, h[RAF], a), 'لَا': d(h[RAF], h[JAZM]), 'لَا نهي': d(h[RAF], h[JAZM]), 'قَدْ': m, 'لَقَدْ': m, 'لَنْ': h[NASB], 'سَوْفَ': h[RAF], 'سَ': h[RAF], 'لَمْ': h[JAZM], 'لَمَّا': h[JAZM], 'لِ': h[JAZM]}


class Muwallid:
    def __init__(self, bizra):
        self.r = random.Random(bizra)
        self.wujuh = wujuh()

    def min(self, l):
        return l[int(self.r.random() * len(l))]

    def ihtimal(self, p):
        return self.r.random() < p

    def khalt(self, l):
        return [x for _, _, x in sorted((self.r.random(), i, x) for i, x in enumerate(l))]

    def ism(self, h, mufrad=False, harf='', naw=''):
        """تركيبٌ اسميٌّ بحالته (وقبله حرفُ جرٍّ متّصل): كلماتُه، وذكرُه بموضع أولاها."""
        naw = naw or self.min('ال ال ال نكرة نكرة علم مضاف مضاف نكرتان ضمير ضمير'.split())
        if naw == 'علم':
            return [harf + munawwan(self.min(AALAM), h)], lambda k: f'k{k}'
        w = self.min(ISM)
        n = 0 if mufrad or w in MAJMUA else self.min([0] * 8 + [1, 2])
        n = 0 if n == 2 and w not in SALIM else n
        mud = naw in ('مضاف', 'نكرتان', 'ضمير')
        x = muthanna_jam(w, h, n, mud) if n else mudaf(w, h) if naw == 'ضمير' else munawwan(w, h) if naw == 'نكرة' else w + HARAKA[h]
        if naw == 'ال':
            x = al(x)
            if harf == 'لِ':
                x = 'لِل' + x[3 if x[2] == 'ل' else 2:]
            else:
                x = harf + x
            return [x], lambda k: f'k{k}'
        if naw == 'نكرة':
            return [harf + x], lambda k: f'k{k}'
        if naw == 'ضمير':
            a, b, sh = self.min(DAMAIR)
            return [harf + maqad(x + (b if h == JARR or (n and h != RAF) else a))], lambda k: f'k{k}+{sh}'
        y = self.min(ISM)
        if naw == 'مضاف' and x.endswith(O):
            x = x[:-1] + I                                      # ياءُ المثنّى قبل همزة وصل: «وَلَدَيِ الرَّجُلِ»
        return [harf + x, al(y + I) if naw == 'مضاف' else munawwan(y, JARR)], lambda k: f'k{k}+k{k + 1}'

    def shibh(self, k):
        """جارٌّ ومجرورٌ من الكلمة k: كلماتُه، وعلاقتُه."""
        d = {**JARR_MUNFASIL, **JARR_MUTTASIL}
        j = self.min(list(d))
        ism, damair = d[j]
        if damair and self.ihtimal(0.2):
            i = int(self.r.random() * 6)
            return [damair.split()[i]], f'{ism} {SHAKHS[i]}'
        if j in JARR_MUTTASIL:
            l, dhikr = self.ism(JARR, harf=j)
            return l, f'{ism} {dhikr(k)}'
        l, dhikr = self.ism(JARR)
        return [j] + l, f'{ism} {dhikr(k + 1)}'

    def filiyya(self):
        sadr = self.min([''] * 6 + list(SUDUR)[1:])
        h, quwwa, zaman = SUDUR[sadr]
        t = ABNIYA[self.min(list(ABNIYA))]
        maj, zahir = self.ihtimal(0.2), self.ihtimal(0.6)
        madin = h is None or (sadr == '' and self.ihtimal(0.65))
        p = self.min(['هو', 'هو', 'هي']) if zahir else self.min(list(MADI if madin else MUDARI))
        x = madi(t, p, maj) if madin else mudari(t, p, maj, h)
        if not x or (sadr == 'لَا نهي' and x[2] == 'متكلم'):
            return None
        if madin:
            zaman = 'مضى'
        j, l, sh = x
        w = self.wujuh[sadr][kalima(j, l)]
        ta = {(maj, 'هي', h), (maj, 'أنتَ', h)}                 # التاءُ: للغائبة أو للمخاطب
        if len(w) > 1 and w != ta:
            return None
        if w == ta and not zahir:
            sh = ''
        dam = ''
        if not maj and self.ihtimal(0.25):
            a, b, dam = self.min(DAMAIR + [('نِي', 'نِي', 'متكلم')])
            if not zahir and dam == sh != 'غائب' or sh == '' and dam == 'مخاطب' or t[0].startswith('ان'):
                return None                                     # فاعلٌ ومفعولٌ واحدٌ مخاطبٌ أو متكلّم؛ والانفعالُ لا يتعدّى
            l = l[:-1] + U + 'و' if l.endswith('م' + O) else l
            w = j + l + (b if l.endswith((I, I + 'ي')) else a)
        else:
            w = kalima(j, l)
        k = 2
        if sadr in ('سَ', 'لِ'):
            ws, k = [sadr + w], 1
        else:
            ws = [sadr.split()[0], w] if sadr else [w]
            k = len(ws)
        al_ = [f'حدث k{k}'] + ([f'عليه {dam}'] if dam else [])
        faala = 'نائبه' if maj else 'منه'
        ajza = self.khalt((['فاعل'] if zahir else []) + (['منصوب'] if self.ihtimal(0.15 if maj else 0.4) else []) + ['جار'] * self.min([0, 0, 1, 1, 2]))
        if not zahir and sh and not (maj and p == 'هو' and 'جار' in ajza):          # المجهولُ بلا نائبٍ ظاهر: نائبُه ضميرٌ أو المجرور
            al_.append(f'{faala} {sh}')
        for a in ajza:
            n = len(ws) + 1
            if a == 'فاعل':
                y, d = self.ism(RAF, mufrad='منصوب' in ajza)
                al_.append(f'{faala} {d(n)}')
            elif a == 'منصوب':
                y, d = self.ism(NASB, mufrad='فاعل' in ajza)
                al_.append(f'منصوبه {d(n)}')
            else:
                y, d = self.shibh(n)
                al_.append(f'بحرف {d}')
            ws += y
        if quwwa in ('نهي', 'أمر'):
            return ws, f'لا_يودِع {quwwa}'
        if quwwa == 'منفي' and sh == '':
            return ws, 'لا_حكم'                                  # نفيان مختلفا التركيب
        return ws, f'{quwwa} {zaman}: ' + '؛ '.join(al_)

    def ismiyya(self):
        ws, m = self.ism(RAF, mufrad=True, naw=self.min('ال ال مضاف ضمير'.split()))
        n = len(ws) + 1
        if self.ihtimal(0.4):
            y, d = self.shibh(n)
            harf, dhikr = d.split()
            return ws + y, f'مثبت لا_ذكر: كائن {harf} {m(1)} {dhikr}'
        if self.ihtimal(0.6):
            y, d, naw = [self.min(SIFAT) + UN], lambda k: f'k{k}', 'نكرة'
        else:
            naw = self.min('نكرة مضاف ضمير نكرتان'.split())
            y, d = self.ism(RAF, mufrad=True, naw=naw)
        ws, al_ = ws + y, [f'هو_هو {m(1)} {d(n)}']
        if naw == 'نكرة' and self.ihtimal(0.35):
            y, d = self.shibh(len(ws) + 1)
            ws += y
            al_.append(f'بحرف {d}')
        return ws, 'مثبت لا_ذكر: ' + '؛ '.join(al_)

    def jumla(self):
        while True:
            x = self.ismiyya() if self.ihtimal(0.25) else self.filiyya()
            if x and len(x[0]) <= 6:
                ws, e = x
                if self.ihtimal(0.1) and ws[0][0] != 'ا':
                    ws[0] = self.min(['وَ', 'فَ']) + ws[0]
                return ' '.join(sila(ws)), e


def muthanna_jam(w, h, n, mud):
    """المثنّى (1) والجمعُ السالم (2) بحالته، وبلا نونه مضافًا."""
    x = w[:-1] + 'ت' if w.endswith('ة') else w
    if n == 1:
        return maqad(x + (A + 'ا' if h == RAF else A + 'ي' + O) + ('' if mud else 'ن' + I))
    return x + (U + 'و' if h == RAF else I + 'ي') + ('' if mud else 'ن' + A)


def sila(ws):
    """وصلُ الكلمات: الساكنُ قبل همزة الوصل يُكسر، ونونُ «مِنْ» قبل «ال» تُفتح، وميمُ الجمع تُضمّ."""
    out = []
    for w, n in zip(ws, ws[1:] + ['']):
        if n[:1] == 'ا' and w.endswith(O):
            w = w[:-1] + (A if w == 'مِنْ' and n[1] == 'ل' else U if w[:-1].endswith(('تُم', 'هُم', 'كُم', 'هِم')) else I)
        out.append(w)
    return out


def jumal(n, bizra):
    m, l = Muwallid(bizra), {}
    while len(l) < n:
        l.setdefault(*m.jumla())
    return list(l.items())
