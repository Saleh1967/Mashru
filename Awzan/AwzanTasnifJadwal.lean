/-
  AwzanTasnifJadwal.lean — مولَّدٌ بـ `jadwal_lean.py` من مخرج `tasnif.py` (PREREG_v16.md ب). لا يُحرَّر باليد.

  * **المرتبتان الأوليان** من شجرة الأصناف لكلّ مصدر: (رقم، أب، بادئةٌ بالرموز).
    `salim`: الأبُ أصغرُ رقمًا، وصنفُ الفئة أبوه الجذر، وأبو صنف القسم صنفُ فئته بعينه.
    `bila_tikrar`: لا يتكرّر صنف، فالإخوةُ يفترقون بفصل.
    `la_khamis`: لا قسمَ للذات خارج الخمسة (جماد، نبات، حيوان، إنسان، جزء).
  * **شواهدُ الألفاظ**: سلالاتُ لفظٍ بالرموز، وعمقُ تعيينه ومعيَّنُه كما حسبهما `tasnif.py`، تعيد حسابَهما تعريفاتُ
    `AwzanTasnif` نفسُها (`decide`).

  الوسم: مبرهنٌ على الشاهد.
-/
import Awzan.AwzanTasnif

set_option autoImplicit false
set_option maxRecDepth 100000

namespace AwzanTasnifJadwal
open AwzanTasnif

def q (n : Nat) : Qima := .qima n
def L : Qima := .laHukm

def salim (T : List (Nat × Nat × List Nat)) : Bool :=
  T.all fun r => r.2.1 < r.1 &&
    ((r.2.2.length == 1 && r.2.1 == 0) ||
     (r.2.2.length == 2 && T.any fun p => p.1 == r.2.1 && p.2.2 == r.2.2.take 1))

def bila_tikrar : List (List Nat) → Bool
  | [] => true
  | x :: xs => !xs.contains x && bila_tikrar xs

def la_khamis (T : List (Nat × Nat × List Nat)) : Bool :=
  T.all fun r => match r.2.2 with
    | [1, c] => [1, 2, 3, 4, 5].contains c
    | _ => true

/-- المرتبتان الأوليان للمصدر «tayy» (48 صنفًا). -/
def asnafTayy : List (Nat × Nat × List Nat) := [
  (1, 0, [3]),
  (2, 0, [1]),
  (3, 0, [2]),
  (4, 1, [3, 129]),
  (5, 1, [3, 130]),
  (6, 1, [3, 131]),
  (7, 1, [3, 132]),
  (8, 1, [3, 133]),
  (9, 1, [3, 134]),
  (10, 1, [3, 135]),
  (11, 1, [3, 136]),
  (12, 1, [3, 137]),
  (13, 1, [3, 138]),
  (14, 1, [3, 139]),
  (15, 1, [3, 140]),
  (16, 1, [3, 141]),
  (17, 1, [3, 142]),
  (18, 1, [3, 143]),
  (19, 2, [1, 4]),
  (20, 2, [1, 5]),
  (21, 2, [1, 1]),
  (22, 2, [1, 3]),
  (23, 2, [1, 2]),
  (24, 3, [2, 103]),
  (25, 3, [2, 104]),
  (26, 3, [2, 105]),
  (27, 3, [2, 106]),
  (28, 3, [2, 107]),
  (29, 3, [2, 108]),
  (30, 3, [2, 109]),
  (31, 3, [2, 110]),
  (32, 3, [2, 111]),
  (33, 3, [2, 112]),
  (34, 3, [2, 113]),
  (35, 3, [2, 114]),
  (36, 3, [2, 115]),
  (37, 3, [2, 116]),
  (38, 3, [2, 117]),
  (39, 3, [2, 118]),
  (40, 3, [2, 119]),
  (41, 3, [2, 120]),
  (42, 3, [2, 121]),
  (43, 3, [2, 123]),
  (44, 3, [2, 124]),
  (45, 3, [2, 125]),
  (46, 3, [2, 126]),
  (47, 3, [2, 127]),
  (48, 3, [2, 128])]

theorem salim_tayy : salim asnafTayy = true := by decide
theorem bila_tikrar_tayy : bila_tikrar (asnafTayy.map (·.2.2)) = true := by decide
theorem la_khamis_tayy : la_khamis asnafTayy = true := by decide

/-- شاهد «آخر» (tayy): 6 سلالة، وعمقُ تعيينه 0. -/
def s_tayy_0 : Silala := [q 2, q 111, q 5, q 714, q 2]
def L_tayy_0 : List Silala := [[q 2, q 111, q 7, q 1151, q 2], [q 2, q 111, q 17, q 1426, q 2], [q 1, q 1, q 5, q 714, q 2], [q 1, q 1, q 7, q 1151, q 2], [q 1, q 1, q 17, q 1426, q 2]]
theorem umq_tayy_0 : umq s_tayy_0 L_tayy_0 = 0 := by decide
theorem muayyan_tayy_0 : mushtarak s_tayy_0 L_tayy_0 = [] := by decide

/-- شاهد «آب» (tayy): 6 سلالة، وعمقُ تعيينه 1. -/
def s_tayy_1 : Silala := [q 3, q 130, q 5, q 817, q 1]
def L_tayy_1 : List Silala := [[q 3, q 130, q 17, q 1520, q 1], [q 3, q 130, q 17, q 1711, q 1], [q 3, q 138, q 5, q 817, q 1], [q 3, q 138, q 17, q 1520, q 1], [q 3, q 138, q 17, q 1711, q 1]]
theorem umq_tayy_1 : umq s_tayy_1 L_tayy_1 = 1 := by decide
theorem muayyan_tayy_1 : mushtarak s_tayy_1 L_tayy_1 = [q 3] := by decide

/-- شاهد «أب» (tayy): 10 سلالة، وعمقُ تعيينه 2. -/
def s_tayy_2 : Silala := [q 1, q 4, q 12, q 237, q 8]
def L_tayy_2 : List Silala := [[q 1, q 4, q 9, q 527, q 8], [q 1, q 4, q 17, q 1503, q 8], [q 1, q 4, q 17, q 1515, q 8], [q 1, q 4, q 17, q 1611, q 8], [q 1, q 4, q 12, q 237, q 8], [q 1, q 4, q 9, q 527, q 8], [q 1, q 4, q 17, q 1503, q 8], [q 1, q 4, q 17, q 1515, q 8], [q 1, q 4, q 17, q 1611, q 8]]
theorem umq_tayy_2 : umq s_tayy_2 L_tayy_2 = 2 := by decide
theorem muayyan_tayy_2 : mushtarak s_tayy_2 L_tayy_2 = [q 1, q 4] := by decide

/-- شاهد «أذعن» (tayy): 2 سلالة، وعمقُ تعيينه 3. -/
def s_tayy_3 : Silala := [q 3, q 133, q 17, q 1633, q 93]
def L_tayy_3 : List Silala := [[q 3, q 133, q 17, q 1634, q 93]]
theorem umq_tayy_3 : umq s_tayy_3 L_tayy_3 = 3 := by decide
theorem muayyan_tayy_3 : mushtarak s_tayy_3 L_tayy_3 = [q 3, q 133, q 17] := by decide

/-- شاهد «آزر» (tayy): 1 سلالة، وعمقُ تعيينه 5. -/
def s_tayy_5 : Silala := [q 3, q 141, q 7, q 1309, q 4]
def L_tayy_5 : List Silala := []
theorem umq_tayy_5 : umq s_tayy_5 L_tayy_5 = 5 := by decide
theorem muayyan_tayy_5 : mushtarak s_tayy_5 L_tayy_5 = [q 3, q 141, q 7, q 1309, q 4] := by decide

/-- المرتبتان الأوليان للمصدر «lane» (48 صنفًا). -/
def asnafLane : List (Nat × Nat × List Nat) := [
  (1, 0, [3]),
  (2, 0, [1]),
  (3, 0, [2]),
  (4, 1, [3, 129]),
  (5, 1, [3, 130]),
  (6, 1, [3, 131]),
  (7, 1, [3, 132]),
  (8, 1, [3, 133]),
  (9, 1, [3, 134]),
  (10, 1, [3, 135]),
  (11, 1, [3, 136]),
  (12, 1, [3, 137]),
  (13, 1, [3, 138]),
  (14, 1, [3, 139]),
  (15, 1, [3, 140]),
  (16, 1, [3, 141]),
  (17, 1, [3, 142]),
  (18, 1, [3, 143]),
  (19, 2, [1, 4]),
  (20, 2, [1, 5]),
  (21, 2, [1, 1]),
  (22, 2, [1, 3]),
  (23, 2, [1, 2]),
  (24, 3, [2, 103]),
  (25, 3, [2, 104]),
  (26, 3, [2, 105]),
  (27, 3, [2, 106]),
  (28, 3, [2, 107]),
  (29, 3, [2, 108]),
  (30, 3, [2, 109]),
  (31, 3, [2, 110]),
  (32, 3, [2, 111]),
  (33, 3, [2, 112]),
  (34, 3, [2, 113]),
  (35, 3, [2, 114]),
  (36, 3, [2, 115]),
  (37, 3, [2, 116]),
  (38, 3, [2, 117]),
  (39, 3, [2, 118]),
  (40, 3, [2, 119]),
  (41, 3, [2, 120]),
  (42, 3, [2, 121]),
  (43, 3, [2, 123]),
  (44, 3, [2, 124]),
  (45, 3, [2, 125]),
  (46, 3, [2, 126]),
  (47, 3, [2, 127]),
  (48, 3, [2, 128])]

theorem salim_lane : salim asnafLane = true := by decide
theorem bila_tikrar_lane : bila_tikrar (asnafLane.map (·.2.2)) = true := by decide
theorem la_khamis_lane : la_khamis asnafLane = true := by decide

/-- شاهد «آخر» (lane): 6 سلالة، وعمقُ تعيينه 0. -/
def s_lane_0 : Silala := [q 2, q 111, q 5, q 714, q 2]
def L_lane_0 : List Silala := [[q 2, q 111, q 7, q 1151, q 2], [q 2, q 111, q 17, q 1426, q 2], [q 1, q 1, q 5, q 714, q 2], [q 1, q 1, q 7, q 1151, q 2], [q 1, q 1, q 17, q 1426, q 2]]
theorem umq_lane_0 : umq s_lane_0 L_lane_0 = 0 := by decide
theorem muayyan_lane_0 : mushtarak s_lane_0 L_lane_0 = [] := by decide

/-- شاهد «آب» (lane): 6 سلالة، وعمقُ تعيينه 1. -/
def s_lane_1 : Silala := [q 3, q 130, q 5, q 817, q 1]
def L_lane_1 : List Silala := [[q 3, q 130, q 17, q 1520, q 1], [q 3, q 130, q 17, q 1711, q 1], [q 3, q 138, q 5, q 817, q 1], [q 3, q 138, q 17, q 1520, q 1], [q 3, q 138, q 17, q 1711, q 1]]
theorem umq_lane_1 : umq s_lane_1 L_lane_1 = 1 := by decide
theorem muayyan_lane_1 : mushtarak s_lane_1 L_lane_1 = [q 3] := by decide

/-- شاهد «أبرد» (lane): 3 سلالة، وعمقُ تعيينه 2. -/
def s_lane_2 : Silala := [q 3, q 135, q 1, q 935, q 4]
def L_lane_2 : List Silala := [[q 3, q 135, q 4, q 1129, q 4], [q 3, q 135, q 7, q 1157, q 4]]
theorem umq_lane_2 : umq s_lane_2 L_lane_2 = 2 := by decide
theorem muayyan_lane_2 : mushtarak s_lane_2 L_lane_2 = [q 3, q 135] := by decide

/-- شاهد «أذل» (lane): 4 سلالة، وعمقُ تعيينه 3. -/
def s_lane_3 : Silala := [q 3, q 137, q 17, q 1466, q 19]
def L_lane_3 : List Silala := [[q 3, q 137, q 17, q 1618, q 19], [q 3, q 137, q 17, q 1466, q 19], [q 3, q 137, q 17, q 1618, q 19]]
theorem umq_lane_3 : umq s_lane_3 L_lane_3 = 3 := by decide
theorem muayyan_lane_3 : mushtarak s_lane_3 L_lane_3 = [q 3, q 137, q 17] := by decide

/-- شاهد «أبصر» (lane): 1 سلالة، وعمقُ تعيينه 5. -/
def s_lane_5 : Silala := [q 3, q 139, q 17, q 1528, q 5]
def L_lane_5 : List Silala := []
theorem umq_lane_5 : umq s_lane_5 L_lane_5 = 5 := by decide
theorem muayyan_lane_5 : mushtarak s_lane_5 L_lane_5 = [q 3, q 139, q 17, q 1528, q 5] := by decide

end AwzanTasnifJadwal
