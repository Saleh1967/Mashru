#!/usr/bin/env python3
"""فاحصُ cases.json: python3 -I fahs_cases.py <مجلّد المصدرين> [ملفّ الحالات]"""
import sys, os, re, json, hashlib
from collections import Counter
SHA = {'ألفية': ('alfiyya.txt', '13b351a0a02d9060fdedbb5db568544718eb4e89bef323f5572b8a26c0921ca0'),
       'كتاب': ('sibawayhi.txt', 'a160f940bb194e6fe7e6655d2c7f28e41f1fc648c4c5e340cc4e42306d5cb625')}
NITAQ = {'ألفية': [(1204, 1286)],
         'كتاب': [(18566, 18620), (19765, 20262), (20479, 20584), (20996, 21062), (21640, 21790)]}
FIA = {'نص': 20, 'عموم': 20, 'استثناء': 8, 'سالم': 5, 'وجهان': 4, 'شاذ': 3}
KEYS = ['id', 'fia', 'jidhr', 'wazn', 'lahiqa', 'sinf', 'suwar', 'qaida', 'mithal_harfi', 'sanad', 'taliq']
F, D, K, S, SH = '\u064e', '\u064f', '\u0650', '\u0652', '\u0651'
MARKS = F + D + K + S + SH
LET = 'ءأإؤئآابةتثجحخدذرزسشصضطظعغفقكلمنهوىي'
JID = 'ءبتثجحخدذرزسشصضطظعغفقكلمنهوي'
# اللاحقة ← حركةُ آخر الوزن قبلها
LAH = {'تُ': S, 'تَ': S, 'تِ': S, 'نَا': S, 'نَ': S, 'ا': F, 'وا': D, 'ي': K, 'تْ': F, 'ة': F}
SK = re.compile('[' + MARKS + ']')

def load(d):
    out = {}
    for m, (fn, sha) in SHA.items():
        b = open(os.path.join(d, fn), 'rb').read()
        if hashlib.sha256(b).hexdigest() != sha:
            raise SystemExit('بصمة المصدر: ' + fn)
        out[m] = b.decode('utf-8').split('\n')
    return out

def satr(src, m, n):
    l = src[m][n - 1]
    return l[2:] if l[:2] in ('# ', '~~') else l

def harfi(c, src):
    """إحدى الصور مجرّدةً كلمةٌ تامّةٌ في سطرٍ من أسطر السند، وتُقبل قبلها واوٌ أو فاءٌ أو لامٌ أو كافٌ وأل."""
    for s in c['sanad']:
        words = satr(src, s['masdar'], s['satr']).split()
        for f in c['suwar']:
            if any(re.fullmatch('[وفلك]?(ال)?' + re.escape(SK.sub('', f)), w) for w in words):
                return True
    return False

def clusters(w):
    return re.findall('([' + LET + '])([' + MARKS + ']*)', w)

def shakl(w):
    """خللُ كتابة الصورة أو الوزن، أو None"""
    cl = clusters(w)
    if ''.join(a + b for a, b in cl) != w or not cl:
        return 'حرفٌ خارج الأبجديّة'
    last = len(cl) - 1
    for i, (a, m) in enumerate(cl):
        prev = cl[i - 1][1][-1:] if i else ''
        if m not in ('', F, D, K, S, SH + F, SH + D, SH + K):
            return 'علامةٌ أو ترتيبُها عند ' + a
        if a == 'ا':
            if i == 0:
                if m not in (K, D, F): return 'همزةُ وصلٍ بلا حركة'
            elif m: return 'ألفٌ بعلامة'
            elif i == last and i > 1 and cl[i - 1][0] == 'و' and prev in ('', S): pass
            elif prev != F: return 'ألفٌ بعد غير فتح'
        elif a == 'ى':
            if m or i != last or prev != F: return 'مقصورةٌ في غير موضعها'
        elif a == 'آ':
            if m: return 'مدّةٌ بعلامة'
        elif a == 'و' and prev == D and m in ('', S):
            if m == S: return 'واوُ مدٍّ بسكون'
        elif a == 'ي' and prev == K and m in ('', S):
            if m == S: return 'ياءُ مدٍّ بسكون'
        elif not m:
            return 'حرفٌ بلا علامة: ' + a
        elif a == 'ة' and i != last:
            return 'تاءٌ مربوطةٌ في الحشو'
    return None

def fahs(C, src):
    E = []
    def e(c, t): E.append('%s: %s' % (c.get('id', '?') if isinstance(c, dict) else '?', t))
    if not isinstance(C, list): return ['ليس قائمة']
    if not 70 <= len(C) <= 90: E.append('العدد %d' % len(C))
    ids, asl = set(), set()
    for c in C:
        if not isinstance(c, dict) or list(c) != KEYS: e(c, 'الحقول'); continue
        if not re.fullmatch(r'A\d{2,}', str(c['id'])) or c['id'] in ids: e(c, 'المعرّف')
        ids.add(c['id'])
        if c['fia'] not in FIA: e(c, 'الفئة')
        j = c['jidhr'].split(' ')
        if len(j) != 3 or any(len(x) != 1 or x not in JID for x in j): e(c, 'الجذر')
        w, bare = c['wazn'], SK.sub('', c['wazn'])
        if [x for x in bare if x in 'فعل'] != list('فعل') and not (bare.count('ف') == bare.count('ع') == bare.count('ل') == 1): e(c, 'الوزن')
        t = shakl(w)
        if t: e(c, 'كتابة الوزن: ' + t)
        if c['lahiqa'] != '':
            if c['lahiqa'] not in LAH: e(c, 'اللاحقة')
            elif not w.endswith(LAH[c['lahiqa']]): e(c, 'آخرُ الوزن قبل اللاحقة')
            if (c['lahiqa'] == 'ة') != (c['sinf'] == 'اسم'): e(c, 'لاحقةٌ لا تلائم الصنف')
        if c['sinf'] not in ('فعل', 'اسم'): e(c, 'الصنف')
        if c['sinf'] == 'اسم' and not c['lahiqa'] and not w.endswith(D): e(c, 'الاسم بغير ضمّة')
        k = (c['jidhr'], w, c['lahiqa'])
        if k in asl: e(c, 'أصلٌ مكرّر')
        asl.add(k)
        su = c['suwar']
        if not isinstance(su, list) or not su or len(set(su)) != len(su): e(c, 'الصور'); continue
        if su != ['لا_حكم']:
            for f in su:
                t = shakl(f)
                if t: e(c, 'كتابة الصورة: ' + t)
                if c['sinf'] == 'اسم' and not (f.endswith(D) or f[-1] in 'اىي'): e(c, 'صورةُ الاسم بغير ضمّة')
        if c['fia'] == 'وجهان' and len(su) < 2: e(c, 'وجهان بصورةٍ واحدة')
        if c['fia'] in ('سالم', 'شاذ') and len(su) != 1: e(c, 'صورةٌ واحدة لازمة')
        if c['fia'] == 'سالم':
            if c['qaida'] is not None or c['sanad'] != [] or c['mithal_harfi']: e(c, 'سالمٌ بسندٍ أو حكم')
            if su[0] != ''.join({'ف': j[0], 'ع': j[1], 'ل': j[2]}.get(x, x) for x in w + c['lahiqa']).replace('ءَ', 'أَ'): e(c, 'سالمٌ غيرُ أصله')
        else:
            if type(c['qaida']) is not int or not 1 <= c['qaida'] <= 13: e(c, 'الحكم')
            if not c['sanad']: e(c, 'بلا سند')
        ok = True
        for s in c['sanad']:
            if list(s) != ['masdar', 'satr', 'nass'] or s['masdar'] not in NITAQ or type(s['satr']) is not int: e(c, 'حقول السند'); ok = False; continue
            if not any(a <= s['satr'] <= b for a, b in NITAQ[s['masdar']]): e(c, 'سطرٌ خارج النطاق %d' % s['satr']); ok = False; continue
            if not s['nass'].strip() or '\n' in s['nass'] or s['nass'] not in satr(src, s['masdar'], s['satr']): e(c, 'نصٌّ ليس في سطره %d' % s['satr'])
        if type(c['mithal_harfi']) is not bool or (ok and c['mithal_harfi'] != harfi(c, src)): e(c, 'mithal_harfi')
        if not isinstance(c['taliq'], str) or not c['taliq'].strip() or '\n' in c['taliq']: e(c, 'التعليق')
    n = Counter(c.get('fia') for c in C if isinstance(c, dict))
    q = Counter(c.get('qaida') for c in C if isinstance(c, dict))
    E += ['فئةُ %s: %d < %d' % (f, n[f], m) for f, m in FIA.items() if n[f] < m]
    E += ['حكمُ %d: %d < 3' % (i, q[i]) for i in range(1, 14) if q[i] < 3]
    return E

def main():
    if len(sys.argv) not in (2, 3): raise SystemExit('الاستعمال: fahs_cases.py <مجلّد المصدرين> [ملفّ]')
    p = sys.argv[2] if len(sys.argv) == 3 else os.path.join(os.path.dirname(os.path.abspath(__file__)), 'cases.json')
    src = load(sys.argv[1])
    C = json.load(open(p, encoding='utf-8'))
    E = fahs(C, src)
    for x in E: print('خلل:', x)
    if E: sys.exit(1)
    print('صحيح:', len(C), dict(Counter(c['fia'] for c in C)), {k: v for k, v in sorted(Counter(c['qaida'] or 0 for c in C).items())},
          'harfi', sum(c['mithal_harfi'] for c in C), 'la_hukm', sum(c['suwar'] == ['لا_حكم'] for c in C))

if __name__ == '__main__': main()
