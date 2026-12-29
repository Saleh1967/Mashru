#!/usr/bin/env python3
"""فاحصُ ملفّ الحالات على المواصفة (wasf.md). لا يحمل حالةً ولا متوقَّعًا.

التشغيل:  python3 -I fahs_cases.py [cases.json]
الخروج 0 إن استوفى الملفُّ الشروط كلَّها، وإلّا 1 ومعه أسطرُ الخلل بأرقام الحالات.
"""
import json
import os
import re
import sys
import unicodedata

HERE = os.path.dirname(os.path.abspath(__file__))
ERR = []


def err(where, msg):
    ERR.append('%s: %s' % (where, msg))


# ───────────── الثوابت من المواصفة ─────────────
KEYS = ['id', 'fia', 'nass', 'mithal_harfi', 'hukm', 'quwwa', 'zaman', 'wadia', 'badail', 'sabab', 'zawj', 'sanad', 'taliq']
FIA = ['موجب', 'حد', 'خارج', 'عموم', 'غموض']
HUKM = ['يودِع', 'لا_يودِع', 'لا_حكم']
YUDI, LA_YUDI, LA_HUKM = HUKM
QUWWA = ['مثبت', 'منفي']
ZAMAN = ['مضى', 'حال_أو_مستقبل', 'مستقبل', 'لا_ذكر']
SABAB = ['أمر', 'نهي', 'استفهام', 'تنبيه', 'تعليق', 'مردود']
SHAKHS = ['متكلم', 'مخاطب', 'غائب']
HURUF = ['من', 'إلى', 'عن', 'على', 'في', 'ب', 'ل', 'ك']
ALAQAT = ['حدث', 'منه', 'نائبه', 'منصوبه', 'عليه', 'بحرف', 'هو_هو', 'كائن']

SCOPE = {
    'كتاب': ('sibawayhi.txt', 'a160f940bb194e6fe7e6655d2c7f28e41f1fc648c4c5e340cc4e42306d5cb625',
             [(104, 110), (234, 240), (326, 353), (458, 463), (4206, 4213), (5706, 5714), (9755, 9762), (9782, 9787),
              (17595, 17603)]),
    'قطر': ('qatr.txt', '2d9241beca1b138187ace8f6782d5eed68f3864f402ec1d5fc90fdeb306ceb9d',
            [(53, 67), (73, 78), (82, 85), (88, 90), (96, 97), (110, 114), (123, 126), (149, 150), (152, 160), (187, 188),
             (219, 224), (241, 244), (267, 268), (289, 300), (337, 343)]),
    'ج3': ('a2.txt', '8252ca521c91c285b0344b74ab5fc956f088447c8c7811fd5c95c6c2717b8401', [(767, 767), (896, 896)]),
    'مغني': ('mughni.txt', 'f37ac2bb4b273f59169053dd0ac2abf50a52846a7e87ddf689ee5c0b87f77e7d', [(6114, 6115)]),
}

FATHATAN, DAMMATAN, KASRATAN, FATHA, DAMMA, KASRA, SHADDA, SUKUN = '\u064b\u064c\u064d\u064e\u064f\u0650\u0651\u0652'
MARKS = set(FATHATAN + DAMMATAN + KASRATAN + FATHA + DAMMA + KASRA + SHADDA + SUKUN)
TANWIN = {FATHATAN, DAMMATAN, KASRATAN}
LETTERS = {chr(c) for c in list(range(0x0621, 0x063B)) + list(range(0x0641, 0x064B))}


def nfc(s):
    return unicodedata.normalize('NFC', s)


def skel(s):
    return ''.join(ch for ch in s if ch not in MARKS)


# ───────────── المصادر ─────────────
def load_sources():
    import hashlib
    out = {}
    for code, (fn, sha, rngs) in SCOPE.items():
        p = os.path.join(HERE, 'masadir', fn)
        raw = open(p, 'rb').read()
        if hashlib.sha256(raw).hexdigest() != sha:
            err('مصدر', '%s بصمتُه غيرُ بصمة المواصفة' % code)
        out[code] = raw.split(b'\n')
    return out


def strip_prefix(line):
    for p in ('~~', '### | ', '# '):
        b = p.encode()
        if line.startswith(b):
            return line[len(b):]
    return line


# ───────────── الكتابة ─────────────
def units(word):
    """[(حرف، علاماته)]"""
    out = []
    for ch in word:
        if ch in MARKS:
            if not out:
                return None
            out[-1][1].append(ch)
        else:
            out.append([ch, []])
    return out


def vowel(u):
    for m in u[1]:
        if m != SHADDA:
            return m
    return None


def check_word(w):
    probs = []
    us = units(w)
    if us is None:
        return ['علامةٌ في أوّل الكلمة']
    n = len(us)
    for i, (ch, ms) in enumerate(us):
        if ch == 'ا' and ms:
            probs.append('ألفٌ عليها علامة')
        if len(ms) > 2 or len(set(ms)) != len(ms):
            probs.append('علاماتٌ زائدة على حرف')
        if len(ms) == 2 and SHADDA not in ms:
            probs.append('علامتان بلا شدّة على حرف')
        if SHADDA in ms and len(ms) == 1:
            probs.append('شدّةٌ بلا حركة')
        if SHADDA in ms and SUKUN in ms:
            probs.append('شدّةٌ مع سكون')
        if not ms:
            prev = us[i - 1] if i else None
            nxt = us[i + 1] if i + 1 < n else None
            pv = vowel(prev) if prev else None
            ok = False
            if ch in 'اآ':
                ok = True
            elif ch == 'و':
                ok = pv == DAMMA
            elif ch == 'ي':
                ok = pv == KASRA
            elif ch == 'ى':
                ok = pv in (FATHA, FATHATAN)
            elif ch == 'ل':
                art = prev is not None and prev[0] == 'ا' and not prev[1] and i - 1 <= 1
                lil = prev is not None and prev[0] == 'ل' and pv == KASRA
                ok = (art or lil) and nxt is not None and SHADDA in nxt[1]
            if not ok:
                probs.append('حرفٌ بلا علامة وليس مدًّا ولا لامَ تعريفٍ مدغمة')
        v = vowel((ch, ms))
        if v in TANWIN:
            rest = us[i + 1:]
            if not (not rest or (len(rest) == 1 and rest[0][0] in 'اى' and not rest[0][1])):
                probs.append('تنوينٌ في غير الآخر')
            if v == FATHATAN and not rest and ch not in 'ةء':
                probs.append('تنوينُ نصبٍ بلا ألف')
    # لام التعريف: ساكنةٌ قبل القمريّ، وبلا علامةٍ قبل الشمسيّ المشدَّد
    j = 0 if us[0][0] == 'ا' else 1
    if j + 2 < n and (j == 0 or us[0][0] in 'وفبك') and us[j][0] == 'ا' and not us[j][1] and us[j + 1][0] == 'ل':
        lam, nx = us[j + 1], us[j + 2]
        if nx[0] in 'تثدذرزسشصضطظلن':
            if lam[1] or SHADDA not in nx[1]:
                probs.append('لامُ التعريف قبل الشمسيّ بلا علامةٍ والحرفُ بعدها مشدَّد')
        elif lam[1] != [SUKUN] or SHADDA in nx[1]:
            probs.append('لامُ التعريف قبل القمريّ ساكنةٌ والحرفُ بعدها غيرُ مشدَّد')
    last = us[-1]
    if not last[1]:
        prev = us[-2] if n > 1 else None
        ok = False
        if prev is not None:
            pv = vowel(prev)
            if last[0] == 'ا':
                plural = prev[0] == 'و' and not prev[1] and n > 2 and vowel(us[-3]) == DAMMA
                ok = pv in (FATHA, FATHATAN) or plural
            elif last[0] == 'و':
                ok = pv == DAMMA
            elif last[0] == 'ي':
                ok = pv == KASRA
            elif last[0] == 'ى':
                ok = pv in (FATHA, FATHATAN)
        if not ok:
            probs.append('آخرُ الكلمة بلا علامةٍ ولا حرفِ مدّ')
    return probs


def check_nass(cid, s):
    if not isinstance(s, str) or not s:
        err(cid, 'nass فارغ')
        return []
    if s != nfc(s):
        err(cid, 'nass ليس على صورة NFC')
    for ch in s:
        if ch not in LETTERS and ch not in MARKS and ch != ' ':
            err(cid, 'محرفٌ غيرُ مأذون U+%04X' % ord(ch))
            return s.split(' ')
    if s != s.strip() or '  ' in s:
        err(cid, 'مسافاتٌ زائدة')
    toks = s.split(' ')
    if not 1 <= len(toks) <= 6:
        err(cid, 'طولُ الجملة %d كلمة' % len(toks))
    for i, w in enumerate(toks, 1):
        if not w:
            err(cid, 'كلمةٌ فارغة')
            continue
        for p in check_word(w):
            err(cid, 'كلمة %d: %s' % (i, p))
    for i in range(len(toks) - 1):
        a, b = toks[i], toks[i + 1]
        if not a or not b:
            continue
        wasl = b[0] == 'ا' and (len(b) == 1 or b[1] not in MARKS)
        if wasl:
            ua = units(a)
            if ua and vowel(ua[-1]) == SUKUN:
                err(cid, 'كلمة %d: ساكنٌ قبل همزة وصل' % (i + 1))
            if skel(a) == 'من' and skel(b).startswith('ال') and vowel(ua[-1]) != FATHA:
                err(cid, 'كلمة %d: نونُ «من» قبل «ال» تُفتح' % (i + 1))
            if re.search('[تكه]' + DAMMA + 'م' + KASRA + '$', a):
                err(cid, 'كلمة %d: ميمُ الجمع قبل همزة الوصل تُضمّ' % (i + 1))
    return toks


# ───────────── العلاقات ─────────────
MENTION = re.compile(r'^k([1-9]\d*)(?:\+(?:k([1-9]\d*)|(متكلم|مخاطب|غائب)))?$')


def mention(cid, d, ntok, allow_person=True, overt_only=False):
    """يعيد مجموعةَ أرقام الكلمات التي يسمّيها الذكر، أو None إن كان الذكرُ فاسدًا."""
    if not isinstance(d, str):
        err(cid, 'ذكرٌ ليس نصًّا')
        return None
    if d in SHAKHS:
        if overt_only or not allow_person:
            err(cid, 'ضميرٌ وحده حيث يجب اسمٌ ظاهر')
            return None
        return set()
    m = MENTION.match(d)
    if not m:
        err(cid, 'صورةُ ذكرٍ غيرُ مأذونة: %s' % d)
        return None
    a = int(m.group(1))
    s = {a}
    if m.group(2):
        b = int(m.group(2))
        if b != a + 1:
            err(cid, 'المضافُ إليه ليس الكلمةَ التالية')
        s.add(b)
    if max(s) > ntok:
        err(cid, 'رقمُ كلمةٍ خارج الجملة')
    return s


STAND = {'من': ['مِنْ', 'مِنَ', 'مِنِ'], 'إلى': ['إِلَى'], 'عن': ['عَنْ', 'عَنِ'], 'على': ['عَلَى'], 'في': ['فِي']}
PRON_SK = {'من': 'من', 'إلى': 'إلي', 'عن': 'عن', 'على': 'علي', 'في': 'في', 'ب': 'ب', 'ل': 'ل', 'ك': 'ك'}


def harf_words(cid, harf, d, ms, toks, used):
    """أرقامُ كلمات الحرف؛ ويُفحص أنّ الحرف المسمّى هو الذي في الجملة."""
    if ms is None:
        return set()
    if ms:
        k = min(ms)
        w = toks[k - 1] if k <= len(toks) else ''
        if harf in STAND:
            if k >= 2 and toks[k - 2] in STAND[harf]:
                return {k - 1}
            err(cid, 'الحرفُ المسمّى ليس قبل مجروره')
            return set()
        if not w.startswith({'ب': 'بِ', 'ل': 'لِ', 'ك': 'كَ'}[harf]):
            err(cid, 'الحرفُ المتّصل المسمّى ليس في أوّل كلمته')
        return set()
    for i, w in enumerate(toks, 1):
        if i not in used and skel(w).startswith(PRON_SK[harf]) and len(skel(w)) > len(PRON_SK[harf]):
            return {i}
    err(cid, 'لا كلمةَ فيها الحرفُ مع ضميره')
    return set()


def check_rel_list(cid, lst, toks, label):
    """يفحص قائمةَ علاقات، ويعيد أرقامَ الكلمات المسمّاة فيها."""
    n = len(toks)
    cov = set()
    if not isinstance(lst, list):
        err(cid, '%s ليست قائمة' % label)
        return cov
    seen = set()
    for r in lst:
        if not isinstance(r, list) or not r or not all(isinstance(x, str) for x in r):
            err(cid, '%s: علاقةٌ فاسدة الصورة' % label)
            continue
        t = tuple(r)
        if t in seen:
            err(cid, '%s: علاقةٌ مكرّرة' % label)
        seen.add(t)
        name, args = r[0], r[1:]
        ar = {'حدث': 1, 'منه': 1, 'نائبه': 1, 'منصوبه': 1, 'عليه': 1, 'بحرف': 2, 'هو_هو': 2, 'كائن': 3}
        if name not in ar:
            err(cid, '%s: علاقةٌ مجهولة %s' % (label, name))
            continue
        if len(args) != ar[name]:
            err(cid, '%s: عددُ أطراف %s' % (label, name))
            continue
        if name == 'حدث':
            if not re.match(r'^k[1-9]\d*$', args[0]):
                err(cid, '%s: حدث بغير رقم كلمة' % label)
            else:
                cov |= mention(cid, args[0], n) or set()
        elif name in ('منه', 'نائبه'):
            cov |= mention(cid, args[0], n) or set()
        elif name == 'منصوبه':
            cov |= mention(cid, args[0], n, overt_only=True) or set()
        elif name == 'عليه':
            if args[0] not in SHAKHS:
                err(cid, '%s: عليه بغير ضمير' % label)
        elif name == 'هو_هو':
            for a in args:
                cov |= mention(cid, a, n, overt_only=True) or set()
        elif name in ('بحرف', 'كائن'):
            if args[0] not in HURUF:
                err(cid, '%s: حرفٌ غيرُ مأذون' % label)
                continue
            if name == 'كائن':
                cov |= mention(cid, args[1], n, overt_only=True) or set()
    for r in lst:
        if isinstance(r, list) and r and r[0] in ('بحرف', 'كائن') and len(r) == (3 if r[0] == 'بحرف' else 4) and r[1] in HURUF:
            ms = mention(cid, r[-1], n)
            hw = harf_words(cid, r[1], r[-1], ms, toks, cov)
            cov |= (ms or set()) | hw
    names = [r[0] for r in lst if isinstance(r, list) and r]
    verbal = 'حدث' in names
    nominal = 'هو_هو' in names or 'كائن' in names
    if verbal and nominal:
        err(cid, '%s: حدثٌ مع علاقةٍ اسميّة' % label)
    if names.count('حدث') > 1:
        err(cid, '%s: أكثرُ من حدث' % label)
    if not verbal and not nominal and names:
        err(cid, '%s: لا حدثَ ولا علاقةَ اسميّة' % label)
    if any(x in names for x in ('منه', 'نائبه', 'منصوبه', 'عليه')) and not verbal:
        err(cid, '%s: علاقةُ فعلٍ بلا حدث' % label)
    if 'منه' in names and 'نائبه' in names:
        err(cid, '%s: منه ونائبه معًا' % label)
    if names.count('منصوبه') > 1 or names.count('عليه') > 1 or names.count('بحرف') > 2:
        err(cid, '%s: زيادةٌ على شكل الجملة' % label)
    if nominal and names.count('هو_هو') + names.count('كائن') != 1:
        err(cid, '%s: أكثرُ من خبر' % label)
    if 'كائن' in names and len(names) != 1:
        err(cid, '%s: مع كائن علاقةٌ أخرى' % label)
    return cov


# ───────────── الصدور ─────────────
SADR = {'لَمْ': 'لم', 'لَمَّا': 'لما', 'لَنْ': 'لن', 'لَا': 'لا', 'قَدْ': 'قد', 'لَقَدْ': 'لقد', 'سَوْفَ': 'سوف',
        'لَمِ': 'لم', 'لَنِ': 'لن', 'قَدِ': 'قد', 'لَقَدِ': 'لقد'}
SADR = {nfc(k): v for k, v in SADR.items()}
OPEN = {nfc(k): v for k, v in {'هَلْ': 'استفهام', 'هَلِ': 'استفهام', 'إِنْ': 'تعليق', 'إِنِ': 'تعليق', 'لَيْتَ': 'تنبيه',
                               'لَعَلَّ': 'تنبيه', 'يَا': 'تنبيه'}.items()}
NAFY = {'لم': ('منفي', 'مضى'), 'لما': ('منفي', 'مضى'), 'لن': ('منفي', 'مستقبل'), 'لا': ('منفي', 'مستقبل'),
        'قد': ('مثبت', 'مضى'), 'لقد': ('مثبت', 'مضى'), 'سوف': ('مثبت', 'مستقبل'), 'س': ('مثبت', 'مستقبل')}
NINE = ['لم', 'لما', 'لن', 'لا', 'قد', 'لقد', 'سوف', 'س', 'لام الأمر']


def opener(c, toks):
    """(أبدأت بعطف؟، الصدر أو None، سببُ الفاتحة أو None)"""
    t = toks[0]
    conj = False
    if len(t) > 2 and t[:2] in ('و' + FATHA, 'ف' + FATHA):
        rest = t[2:]
        if rest in SADR or rest in OPEN or len(skel(rest)) >= 3:
            conj = True
            t = rest
    if t in SADR:
        return conj, SADR[t], None
    if t in OPEN:
        return conj, None, OPEN[t]
    if t.startswith('ل' + KASRA) and len(t) > 2 and t[2] in 'ينتأ' and c.get('sabab') == 'أمر':
        return conj, 'لام الأمر', None
    if t.startswith('س' + FATHA) and len(t) > 2 and t[2] in 'ينتأ' and c.get('zaman') == 'مستقبل':
        return conj, 'س', None
    return conj, None, None


# ───────────── الحالات ─────────────
def freeze(lst):
    return {tuple(r) for r in lst if isinstance(r, list)}


def check_case(c, src):
    cid = c.get('id') if isinstance(c.get('id'), str) else '؟'
    if list(c.keys()) != KEYS and set(c.keys()) != set(KEYS):
        err(cid, 'الحقولُ غيرُ حقول المواصفة')
        return
    if not re.match(r'^W\d\d$', cid):
        err(cid, 'صورةُ id')
    if c['fia'] not in FIA:
        err(cid, 'فئةٌ مجهولة')
    if not isinstance(c['mithal_harfi'], bool):
        err(cid, 'mithal_harfi ليس منطقيًّا')
    if not isinstance(c['taliq'], str) or not c['taliq'].strip() or '\n' in c['taliq']:
        err(cid, 'taliq سطرٌ واحدٌ غيرُ فارغ')
    toks = check_nass(cid, c['nass'])
    if not toks:
        return
    h = c['hukm']
    if h not in HUKM:
        err(cid, 'hukm مجهول')
        return
    # الحقولُ حيث تجب وحدها
    if h == YUDI:
        if c['quwwa'] not in QUWWA:
            err(cid, 'quwwa واجبةٌ مع يودِع')
        if c['zaman'] not in ZAMAN:
            err(cid, 'zaman واجبٌ مع يودِع')
        if not isinstance(c['wadia'], list) or not c['wadia']:
            err(cid, 'wadia واجبةٌ مع يودِع')
    else:
        for k in ('quwwa', 'zaman', 'wadia'):
            if c[k] is not None:
                err(cid, '%s يجب أن يكون null' % k)
    if h == LA_YUDI:
        if c['sabab'] not in SABAB:
            err(cid, 'sabab واجبٌ مع لا_يودِع')
    elif c['sabab'] is not None:
        err(cid, 'sabab يجب أن يكون null')
    if (c['fia'] == 'غموض') != (c['badail'] is not None):
        err(cid, 'badail في غموض وحده')
    # الفئةُ والحكم
    want = {'موجب': (YUDI,), 'حد': (LA_YUDI,), 'خارج': (LA_HUKM,), 'عموم': (YUDI, LA_YUDI), 'غموض': (YUDI, LA_HUKM)}
    if c['fia'] in want and h not in want[c['fia']]:
        err(cid, 'الحكمُ لا يوافق الفئة')
    conj, sadr, op = opener(c, toks)
    # صفوفُ المفتاح للفاتحة
    if c['fia'] != 'خارج':
        if op and not (h == LA_YUDI and c['sabab'] == op):
            err(cid, 'فاتحةُ الجملة توجب السبب %s' % op)
        if not op and c['sabab'] in ('استفهام', 'تعليق', 'تنبيه'):
            err(cid, 'سببٌ بلا فاتحته')
        if h == YUDI:
            exp = NAFY.get(sadr)
            if exp and (c['quwwa'], c['zaman']) != exp:
                err(cid, 'القوّةُ والزمنُ لا يوافقان الصدر')
            if not exp and c['quwwa'] == 'منفي':
                err(cid, 'نفيٌ بلا صدرِ نفي')
        if c['sabab'] == 'نهي' and sadr != 'لا':
            err(cid, 'نهيٌ بلا «لا»')
    # wadia
    if h == YUDI and isinstance(c['wadia'], list):
        cov = check_rel_list(cid, c['wadia'], toks, 'wadia')
        names = [r[0] for r in c['wadia'] if isinstance(r, list) and r]
        verbal = names.count('حدث') == 1
        nominal = 'هو_هو' in names or 'كائن' in names
        if verbal == nominal:
            err(cid, 'لا يُعرف أفعليّةٌ هي أم اسميّة')
        if nominal != (c['zaman'] == 'لا_ذكر'):
            err(cid, 'لا_ذكر للاسميّة وحدها')
        if nominal and c['quwwa'] != 'مثبت':
            err(cid, 'الاسميّةُ في المجال مثبتة')
        if c['fia'] != 'غموض':
            if verbal and not ('منه' in names) ^ ('نائبه' in names):
                err(cid, 'لا بدّ من منه أو نائبه')
            free = set(range(1, len(toks) + 1)) - cov - ({1} if sadr in ('لم', 'لما', 'لن', 'لا', 'قد', 'لقد', 'سوف') else set())
            if free:
                err(cid, 'كلمةٌ لا تسمّيها علاقةٌ ولا هي صدرٌ ولا حرف: %s' % sorted(free))
        if verbal:
            k = [r[1] for r in c['wadia'] if r[0] == 'حدث'][0]
            first = 2 if sadr in ('لم', 'لما', 'لن', 'لا', 'قد', 'لقد', 'سوف') else 1
            if k != 'k%d' % first:
                err(cid, 'رقمُ كلمة الفعل')
    # badail
    if c['fia'] == 'غموض':
        b = c['badail']
        if not (isinstance(b, list) and len(b) == 2 and all(isinstance(x, list) for x in b)):
            err(cid, 'badail قائمتان')
        else:
            for x in b:
                if x:
                    check_rel_list(cid, x, toks, 'badail')
                    nm = [r[0] for r in x if isinstance(r, list) and r]
                    if 'حدث' in nm and not ('منه' in nm) ^ ('نائبه' in nm):
                        err(cid, 'بديلٌ بلا منه ولا نائبه')
            f0, f1 = freeze(b[0]), freeze(b[1])
            if f0 == f1:
                err(cid, 'البديلان سواء')
            neg = sadr in ('لم', 'لما', 'لن', 'لا')
            inter = f0 & f1
            if not b[0] or not b[1] or neg or not inter:
                if h != LA_HUKM:
                    err(cid, 'قاعدةُ الاحتمال توجب لا_حكم')
            else:
                if h != YUDI or c['quwwa'] != 'مثبت':
                    err(cid, 'قاعدةُ الاحتمال توجب يودِع مثبتًا')
                elif freeze(c['wadia'] or []) != inter:
                    err(cid, 'wadia ليست ما اتّفق عليه البديلان')
    # السند
    sn = c['sanad']
    if not isinstance(sn, list):
        err(cid, 'sanad ليس قائمة')
        return
    if c['fia'] == 'خارج':
        if sn:
            err(cid, 'خارج لا سندَ له')
    elif not sn:
        err(cid, 'بلا سند')
    if c['fia'] == 'غموض' and len(sn) < 2:
        err(cid, 'في غموض سندٌ لكلّ وجه')
    full = []
    for s in sn:
        if not isinstance(s, dict) or set(s) != {'masdar', 'satr', 'nass'}:
            err(cid, 'صورةُ السند')
            continue
        if s['masdar'] not in SCOPE:
            err(cid, 'مصدرٌ مجهول')
            continue
        ln = s['satr']
        if not isinstance(ln, int) or isinstance(ln, bool) or not any(a <= ln <= b for a, b in SCOPE[s['masdar']][2]):
            err(cid, 'سطرٌ خارج النطاق: %s %s' % (s['masdar'], ln))
            continue
        line = strip_prefix(src[s['masdar']][ln - 1])
        q = s['nass']
        if not isinstance(q, str) or not q.strip() or '\n' in q:
            err(cid, 'قطعةُ سندٍ فارغة أو تعبر سطرين')
            continue
        if q.encode('utf-8') not in line:
            err(cid, 'السندُ ليس قطعةً من سطره بالبايت: %s %s' % (s['masdar'], ln))
        full.append(line.decode('utf-8'))
    # المثال الحرفيّ
    if c['mithal_harfi'] is True:
        want_sk = skel(c['nass'])
        ok = False
        for line in full:
            t = skel(line)
            for m in re.finditer(re.escape(want_sk), t):
                a, b = m.start(), m.end()
                end_ok = b == len(t) or t[b] not in LETTERS
                pre = t[a - 1] if a else ' '
                pre2 = t[a - 2] if a > 1 else ' '
                start_ok = pre not in LETTERS or (pre in 'وف' and pre2 not in LETTERS)
                if end_ok and start_ok:
                    ok = True
        if not ok:
            err(cid, 'mithal_harfi=true ولا سطرَ في السند فيه حروفُ الجملة')


def answer(c):
    """قيمُ الحقول المسؤولة."""
    h = c['hukm']
    if h == YUDI:
        return (h, c['quwwa'], c['zaman'], frozenset(freeze(c['wadia'] or [])))
    if h == LA_YUDI:
        return (h, c['sabab'])
    return (h,)


def one_step(a, b):
    """أتختلف الجملتان في كلمةٍ واحدة: تبديلًا أو زيادةً أو حذفًا؟"""
    A, B = a.split(' '), b.split(' ')
    if len(A) == len(B):
        return sum(x != y for x, y in zip(A, B)) == 1
    if abs(len(A) - len(B)) != 1:
        return False
    s, l = (A, B) if len(A) < len(B) else (B, A)
    return any(l[:i] + l[i + 1:] == s for i in range(len(l)))


def main():
    path = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, 'cases.json')
    try:
        raw = open(path, 'rb').read()
        cases = json.loads(raw.decode('utf-8'))
    except Exception as e:  # ملفٌّ لا يُقرأ
        print('لا يُقرأ الملفّ: %s' % e)
        return 1
    if not isinstance(cases, list) or not all(isinstance(c, dict) for c in cases):
        print('الملفُّ ليس قائمةَ حالات')
        return 1
    src = load_sources()
    for c in cases:
        try:
            check_case(c, src)
        except Exception as e:
            err(c.get('id', '؟'), 'صورةٌ لا تُفحص: %r' % e)
    ids = [str(c.get('id')) for c in cases]
    if len(set(ids)) != len(ids):
        err('الملفّ', 'id مكرَّر')
    ns = [str(c.get('nass')) for c in cases]
    if len(set(ns)) != len(ns):
        err('الملفّ', 'جملةٌ مكرَّرة')
    by = {str(c.get('id')): c for c in cases}

    # الأزواج
    pairs = 0
    for c in cases:
        z = c.get('zawj')
        if z is None:
            continue
        me = str(c.get('id'))
        o = by.get(z) if isinstance(z, str) else None
        if o is None or z == me:
            err(me, 'زوجٌ لا وجودَ له')
            continue
        if o.get('zawj') != me:
            err(me, 'الزوجُ غيرُ متبادل')
        if not one_step(str(c.get('nass') or ''), str(o.get('nass') or '')):
            err(me, 'الزوجان لا يختلفان في كلمةٍ واحدة أو علامةٍ واحدة')
        try:
            if answer(c) == answer(o):
                err(me, 'متوقَّعُ الزوجين واحد')
        except Exception:
            err(me, 'متوقَّعٌ لا يُقارَن')
        pairs += 1
    pairs //= 2

    # الأعداد
    def least(name, got, need):
        if got < need:
            err('العدد', '%s: %d دون %d' % (name, got, need))
    if ERR:
        for e in ERR:
            print('خلل |', e)
        print('الخللُ %d — لم تُعدّ الأعداد' % len(ERR))
        return 1
    n = len(cases)
    if not 56 <= n <= 64:
        err('العدد', 'الحالات %d خارج 56–64' % n)
    fc = {f: sum(c['fia'] == f for c in cases) for f in FIA}
    for f, k in (('موجب', 20), ('حد', 12), ('خارج', 6), ('عموم', 8), ('غموض', 3)):
        least(f, fc[f], k)
    dep = [c for c in cases if c['hukm'] == YUDI]
    for r in ALAQAT:
        least('علاقة ' + r, sum(any(x[0] == r for x in c['wadia']) for c in dep), 4)
    for p in SHAKHS:
        least('منه ' + p, sum(['منه', p] in c['wadia'] for c in dep), 2)
    least('منفي', sum(c['quwwa'] == 'منفي' for c in dep), 7)
    for z, k in (('مضى', 10), ('حال_أو_مستقبل', 4), ('مستقبل', 5), ('لا_ذكر', 6)):
        least('زمن ' + z, sum(c['zaman'] == z for c in dep), k)
    for s in SABAB:
        least('سبب ' + s, sum(c['sabab'] == s for c in cases), 4 if s == 'مردود' else 2)
    ops = [opener(c, c['nass'].split(' ')) for c in cases]
    for s in NINE:
        least('صدر ' + s, sum(o[1] == s for o in ops), 1)
    least('«وَ» أو «فَ»', sum(o[0] for o in ops), 2)
    idafa = sum(any('+' in a for x in c['wadia'] for a in x[1:]) for c in dep)
    idafa_p = sum(any('+' in a and a.split('+')[1] in SHAKHS for x in c['wadia'] for a in x[1:]) for c in dep)
    least('المضاف', idafa, 5)
    least('المضاف إلى ضمير', idafa_p, 2)
    least('الأزواج', pairs, 10)
    if ERR:
        for e in ERR:
            print('خلل |', e)
        return 1
    print('سليم: %d حالة | ' % n + ' '.join('%s %d' % (f, fc[f]) for f in FIA)
          + ' | حرفيّ %d | أزواج %d' % (sum(c['mithal_harfi'] for c in cases), pairs))
    return 0


if __name__ == '__main__':
    sys.exit(main())
