"""مرآةٌ نصّيّة للقانون كما في `AwzanQanun.rawStep` و`AwzanQawanin.rawStepC` (بترتيب SLGE، 117 رمزًا)."""
TO_SLGE_CARRIER = [2,26,18,24,9,4,6,17,23,15,19,20,10,21,12,16,22,3,5,25,7,8,13,27,14,1,28,11,0]
GROUPS = [0,0,0,1,1,2,2,3,4,5,5,5,6,7,8,9,10,10,10,11,11,11,12,12,12,13,14,14,14]
FASL = 116
DEAD = 96

def to_slge(a): return 4 * TO_SLGE_CARRIER[a // 4] + a % 4
def group(c): return GROUPS[c] if c < len(GROUPS) else 15
def weak(c): return c in (2, 11, 28)
def conflict(k, m): return group(k) == group(m) and k != m and not weak(k) and not weak(m)
def madd_of(h): return [2, 28, 11][h] if h < 3 else 2

def raw_step_f(q, a):
    if q >= 96 or a >= 117: return 96
    if a == 116:
        if (1 <= q <= 4) or q >= 67: return 37
        return q + 32 if 6 <= q < 35 else 96
    if a // 4 == 2 and (a % 4 < 3 or q != 1): return 96
    if a % 4 < 3:
        if q <= 4 or q == 37: return 1 + a % 4
        if 6 <= q < 35: return 1 + a % 4 if a // 4 == q - 6 else 96
        if 38 <= q < 67: return 1 + a % 4 if a // 4 == q - 38 else 96
        if q >= 67: return 1 + a % 4
        return 96
    if 1 <= q <= 3: return 4 if a // 4 == madd_of(q - 1) else 67 + a // 4
    if q == 4: return 6 + a // 4
    if q >= 67: return 35
    if 6 <= q < 35: return 36
    return 96

def mask_branch(q, a): return 67 <= q < 96 and a < 116 and a % 4 < 3 and a // 4 != 2

def raw_step_c(cf, q, a):
    return 96 if (mask_branch(q, a) and cf(q - 67, a // 4)) else raw_step_f(q, a)

def run_c(cf, q, w):
    for a in w: q = raw_step_c(cf, q, a)
    return q

def final_wasl(q): return (1 <= q <= 34) or (67 <= q < 96)
def final_waqf(q): return final_wasl(q) or q in (35, 36)
