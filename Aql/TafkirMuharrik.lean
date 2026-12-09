/-
  Aql/TafkirMuharrik.lean — نقلُ «محرّك المصفوفات المعرفيّة» المرفوع إلى Lean: القواعدُ العامّة والمتّجهاتُ الاحتماليّة والحالاتُ المخصوصة،
  ورخصةُ المفهوم والقاعدة، وتقويمُ القاعدة على الحالة، واختيارُ «المفهوم التالي».

  **المصدر.** ملفُّ المالك المرفوع في الجلسة (2026-12-09) `knowledge_matrix_engine.py`، بصمتُه
  `d8c964b52d2fd581a62b016ce18bbe2380c2c949ad99c7dfc77623975ea06708`، ونسختُه بعينها في `tahaqquq/tafkir/knowledge_matrix_engine.py`.
  النقلُ دالّةً بدالّة: `active_evidence` ← `faal`/`shawahidFaala`، `concept_status` ← `halaMafhum`، `rule_status` ← `halaQaida`،
  `evaluate_rule` ← `taqyim`، `vector_status` ← `halaMutajih`، `case_status` ← `halaWaqia`، `choose_next_concept` ← `altali`،
  `snapshot` ← `lagta`، `demo` ← `shahidLaqatat`. وأسماءُ الحالات والفجوات والأفعال بلفظ الملفّ (إنجليزيّة) ليطابق المخرجان.

  **الفروق المعلنة عن الملفّ:**
  * الاحتمالاتُ بسطٌ طبيعيّ على مقامٍ مشترك (`maqam`) لا أعدادٌ عائمة: 0.92 و0.08 ← 92 و8 على 100. فالفجوةُ «invalid_probability» لا تقع
    إلّا بزيادة البسط على المقام (لا احتمالَ سالبًا في هذا التمثيل)، والتطبيعُ مساواةٌ تامّة لا بفارق 1e-9.
  * العودُ في `halaMafhum` بوقود (`wuqud`)؛ وفي الملفّ بمجموعة `seen` وحدها. الوقودُ في `lagta` عددُ المفاهيم وزيادةُ اثنين؛ وأنّه يكفي لكلّ
    حالة لم يُبرهَن (مطابَقٌ على شاهد العرض في `tahaqquq/test_tafkir.py`).
  * مفهومٌ مجهولٌ في الهدف يرفع في الملفّ KeyError في `choose_next_concept`؛ وهنا مرشَّحٌ بفعل «register_concept» ودرجةٍ صفر. وقاعدةٌ
    مجهولة في `rule_status` (KeyError هناك) هنا «missing» بفجوة «unknown_rule:…».
  * الدرجةُ عددٌ طبيعيّ (الأولويّةُ طبيعيّة في الشاهد: 1 و3 و10).
  * `strip()` في الملفّ يحذف بياضَ Unicode؛ و«الحدُّ فارغ» هنا كلُّ حروفه `Char.isWhitespace` (المسافةُ والجدولةُ وأسطرُ الرجوع وحدها).
  * سحبُ شاهدٍ غيرِ مسجَّل يرفع في الملفّ KeyError؛ وهنا يُضاف إلى المسحوب.
  * `add_evidence` لم يُنقل: الشواهدُ قائمةٌ تُبنى مباشرةً. وفي الملفّ الشاهدُ المُدخَلُ غيرَ فاعلٍ يُسجَّل مسحوبًا، فيخرج له «review_withdrawal_and_replace»؛
    وهنا الشاهدُ بـ`faal := false` لا يدخل المسحوب، فيخرج «retrieve_or_replace_witness».
  * إدخالُ مفهومٍ بمعرّفٍ قائم يستبدله في الملفّ (قاموس)، ويُلحقه `idkhalMafhum` فيبقى الأوّلُ هو المقروء (`find?`).
  * التاريخُ الغائب `none`؛ و`some ""` غيرُ «""» في الملفّ: الملفّ يتجاوز النصَّ الفارغ، وهنا يُقارن به (فـ`ila := some ""` يُخرج «scope_after_validity»).
  * الحقولُ التي لا تقرؤها دالّةٌ في الملفّ لم تُنقل: `claim_id` و`description` و`source` و`observed_at` و`location` و`status` في الشاهد، و`label` في
    المفهوم، و`mode` في القاعدة، و`context` و`calibrated` في المتّجه، و`entities` و`event` و`roles` و`conditions` و`observed_at` و`location` في الحالة.
  * أسرارُ العرض العشرة (`assert` في `demo`) دالّةٌ `asrar` لا مبرهنة: جُرّب `asrar = true` بـ`decide +kernel` في الجلسة فوقف اختزالُ
    النواة عند `asrar` (وأيُّ عمليّةٍ أوقفته لم يُعزل)؛ فيطبعها التنفيذيّ `tafkir` ويفحصها الاختبار.

  **المبرهن** (30؛ 26 لكلّ، و4 تعريفيّة: `la_istintaj_bila_rukhsa`، `isEmpty_false`، `halaQaida_of_nil`، `faal_sahb_nafsuh`):
  * الرخصةُ والتقويم: القاعدةُ المرخَّصة لها شاهدٌ فاعل وموضعُها في نطاقها (`murakhkhasa_fi_nitaqiha`، `halaQaida_licensed`)، ومقدّماتُها كلُّها مفاهيمُ
    مرخَّصة (`murakhkhasa_muqaddamatuha`؛ مواصفةُ المالك §10.1 «ترخيص مقدماتها»)؛ ولا استنتاجَ من قاعدةٍ غير مرخَّصة (`la_istintaj_bila_rukhsa`)؛
    والمانعُ الثابتُ مقدَّمٌ على الشروط (`mani_muqaddam`)؛ والشرطُ المجهولُ يبقى مجهولًا لا منعًا ولا استنتاجًا (`majhul_yabqa_majhul`)؛ والاستنتاجُ ⟺
    الرخصةُ والشروطُ كلُّها مشهودةٌ ولا مانع (`istintaj_iff`).
  * السحب: (أ) يوقف ما يعتمد عليه في مسارٍ واحد من الاعتماد المباشر، عبر مفهومٍ من مقدّمات القاعدة — مفهومٌ كلُّ شاهدٍ فاعلٍ له هو المسحوبُ لا
    يُرخَّص بعده (`sahb_yuqif_mafhum`)، ولا قاعدةٌ ذلك المفهومُ من مقدّماتها (`sahb_yuqif_qaida`)، ولا يُستنتج منها: تقويمُها «unlicensed» بلا نتيجة
    (`sahb_yuqif_istintaj`)؛ وهذا §11 «سحب شاهد يوقف كل استنتاج يعتمد عليه» في هذا المسار وحده. ولم يُبرهَن الإيقافُ في غيره: قاعدةٌ كلُّ شاهدٍ فاعلٍ
    لها هو المسحوب (فجوةُ «active_rule_witness»)، ومتّجهٌ أو حالةٌ مخصوصةٌ شاهدُهما المسحوب، وما بعد الاعتماد المباشر. (ب) ولا يُنشئ رخصة: ما رُخّص بعد السحب مرخَّصٌ قبله، مفهومًا وقاعدةً واستنتاجًا
    (`sahb_la_yurakhkhis_mafhum`، `sahb_la_yurakhkhis_qaida`، `sahb_la_yustantij`).
  * **لا يُبرهَن هنا** قيدُ §12 «لا يقفز النظام فوق مفهوم سابق غير مرخص» على اختيار المفهوم التالي. وفي الحال المشغَّلة في الجلسة (بعد بناء العرض
    يُعطَّل شاهدُ «thermal» وحده، وأولويّتُه 3 وأولويّةُ «phase-change» 10) اختار `choose_next_concept` «phase-change» بفعل «retrieve_or_replace_witness»
    ودرجةِ 12 وسببِ «prerequisite:thermal:active_witness»: لأنّ درجتَه (10 وزيادةُ 2) أعلى من درجة «thermal» (3 وزيادةُ 2)، ولا فرعَ في الاختيار يقدّم
    المقدّمة. و`altali` على الحال نفسِها (`taeen h "w-heat" false`) يُخرج مثلَه (`#eval` في الجلسة، لا مبرهنة). وعدُّ ذلك قفزًا يخالف §12 قراءةُ
    البنّاء. وفي الملفّ بأولويّة «thermal» 11 اختيرت «thermal» بدرجة 13، وبأولويّته 10 تعادلت الدرجاتُ عند 12 (ومعها
    «rule-scope:R-melt») فاختيرت «phase-change» بترتيب الاسم (شُغّل في الجلسة).
  * مساعداتٌ: `mem_rattib`، `rattib_eq_nil`، `shawahidFaala_ne_nil`، `mawani_ne_nil`، `naqisa_ne_nil`، `find?_taeen`، `faal_sahb`،
    `faal_sahb_nafsuh`، `shawahidFaala_sahb`، `isEmpty_false`، `naqsMafhum_sahb`، `tabaa_eq_nil`، `halaMafhum_licensed`، `halaMafhum_naqs`،
    `muqaddamatQaida_eq_nil`، `fajawatQaida_sahb`، `halaQaida_of_nil`.
  ومطابقةُ المخرجين كاملين على لقطات العرض الأربع: `tahaqquq/test_tafkir.py` (الأداة `tafkir` مقابل الملفّ نفسِه بنسخته المثبّتة) — مطابَق
  على الشاهد لا لكلّ مدخل.
  بلا sorry ولا axiom ولا native_decide.
-/

set_option autoImplicit false

namespace Aql
namespace TafkirMuharrik

structure Shahid where
  id : String
  faal : Bool := true
  deriving DecidableEq, Repr

structure Mafhum where
  id : String
  aba : List String
  tarif : String
  fusul : List String
  shawahid : List String
  muqaddamat : List String := []
  awlawiyya : Nat := 1
  jidhr : Bool := false
  wiratha : List String := []
  deriving DecidableEq, Repr

structure Qaida where
  id : String
  muqaddamat : List String
  shurut : List String
  mawani : List String
  natija : String
  shawahid : List String
  amakin : List String
  min : Option String := none
  ila : Option String := none
  hala : String := "proposed"
  deriving DecidableEq, Repr

/-- المتّجهُ الاحتماليّ: بسطُ كلّ نتيجةٍ على المقام المشترك. -/
structure Mutajih where
  id : String
  nataij : List (String × Nat)
  maqam : Nat
  shawahid : List String
  makan : String
  deriving DecidableEq, Repr

structure Waqia where
  id : String
  shawahid : List String
  deriving DecidableEq, Repr

/-- حالُ المحرّك: الشواهدُ والمسحوبُ منها، والمفاهيمُ والقواعدُ والمتّجهاتُ والحالات (بترتيب إدخالها كقواميس الملفّ). -/
structure Hala where
  shawahid : List Shahid
  masuhub : List String
  mafahim : List Mafhum
  qawaid : List Qaida
  mutajihat : List Mutajih
  waqai : List Waqia
  deriving Repr

/-- `active_evidence` لمرجعٍ واحد: مسجَّلٌ وفاعلٌ وغيرُ مسحوب. -/
def faal (h : Hala) (r : String) : Bool :=
  (h.shawahid.find? (·.id == r)).any (·.faal) && !(h.masuhub.contains r)

def shawahidFaala (h : Hala) (refs : List String) : List String := refs.filter (faal h)

/-- الترتيبُ وإسقاطُ المكرّر (`sorted(set(…))`): بترتيب نقاط الرمز. -/
def rattib (l : List String) : List String := l.eraseDups.mergeSort (fun a b => decide (a ≤ b))

theorem mem_rattib (a : String) (l : List String) : a ∈ rattib l ↔ a ∈ l := by
  simp [rattib, List.mem_mergeSort, List.mem_eraseDups]

theorem rattib_eq_nil (l : List String) : rattib l = [] ↔ l = [] := by
  constructor
  · intro h
    apply List.eq_nil_iff_forall_not_mem.mpr
    intro a ha
    have := (mem_rattib a l).2 ha
    rw [h] at this; simp at this
  · intro h
    apply List.eq_nil_iff_forall_not_mem.mpr
    intro a ha
    rw [mem_rattib, h] at ha; simp at ha

/-- نواقصُ المفهوم في نفسه: الحدُّ والفصولُ وقواعدُ الوراثة والشاهدُ الفاعل. -/
def naqsMafhum (h : Hala) (c : Mafhum) : List String :=
  (if c.tarif.all Char.isWhitespace then ["definition"] else []) ++
  (if c.fusul.isEmpty then ["differentiators"] else []) ++
  (if c.wiratha.isEmpty then ["inheritance_rules"] else []) ++
  (if (shawahidFaala h c.shawahid).isEmpty then ["active_witness"] else [])

/-- نواقصُ ما يتبعه المفهوم (آباؤه أو مقدّماتُه) بحال كلٍّ منها `f`. -/
def tabaa (f : String → String × List String) (wasm : String) (ps : List String) : List String :=
  ps.flatMap fun p =>
    if (f p).1 == "licensed" then [] else
      if (f p).2.isEmpty then [wasm ++ ":" ++ p] else (f p).2.map fun w => wasm ++ ":" ++ p ++ ":" ++ w

/-- `concept_status`: (الحالة، الفجوات). -/
def halaMafhum (h : Hala) : Nat → List String → String → String × List String
  | 0, _, cid => ("missing", ["fuel:" ++ cid])
  | n + 1, seen, cid =>
    match h.mafahim.find? (·.id == cid) with
    | none => ("missing", ["unknown_concept:" ++ cid])
    | some c =>
      if seen.contains cid then ("prohibited", ["lineage_cycle:" ++ cid]) else
      if (naqsMafhum h c ++ tabaa (halaMafhum h n (cid :: seen)) "parent" c.aba ++
          tabaa (halaMafhum h n (cid :: seen)) "prerequisite" c.muqaddamat).isEmpty then ("licensed", [])
      else ("missing", rattib (naqsMafhum h c ++ tabaa (halaMafhum h n (cid :: seen)) "parent" c.aba ++
          tabaa (halaMafhum h n (cid :: seen)) "prerequisite" c.muqaddamat))

/-- فجواتُ نطاق القاعدة: الموضعُ وأوّلُ الصلاحيّة وآخرُها (لا تتعلّق بالشواهد). -/
def nitaqQaida (r : Qaida) (makan tarikh : String) : List String :=
  (if r.amakin.contains makan || r.amakin.contains "*" then [] else ["scope_location"]) ++
  (match r.min with | some m => if decide (tarikh < m) then ["scope_before_validity"] else [] | none => []) ++
  (match r.ila with | some m => if decide (m < tarikh) then ["scope_after_validity"] else [] | none => [])

def muqaddamatQaida (h : Hala) (wuqud : Nat) (r : Qaida) : List String :=
  r.muqaddamat.flatMap fun cid =>
    if (halaMafhum h wuqud [] cid).1 == "licensed" then [] else
      (halaMafhum h wuqud [] cid).2.map fun w => "antecedent:" ++ cid ++ ":" ++ w

def fajawatQaida (h : Hala) (wuqud : Nat) (r : Qaida) (makan tarikh : String) : List String :=
  muqaddamatQaida h wuqud r ++
  (if (shawahidFaala h r.shawahid).isEmpty then ["active_rule_witness"] else []) ++
  nitaqQaida r makan tarikh

/-- `rule_status`: القاعدةُ برخصتها، وفجواتُها بأسمائها. -/
def halaQaida (h : Hala) (wuqud : Nat) (rid : String) (makan tarikh : String) : String × List String :=
  match h.qawaid.find? (·.id == rid) with
  | none => ("missing", ["unknown_rule:" ++ rid])
  | some r =>
    if (fajawatQaida h wuqud r makan tarikh).isEmpty then
      ((if r.hala == "licensed" || r.hala == "selected" then "licensed" else r.hala), [])
    else ("missing", fajawatQaida h wuqud r makan tarikh)

/-- مخرجُ `evaluate_rule`. -/
structure Taqyim where
  hala : String
  fajawat : List String := []
  mawani : List String := []
  shurutNaqisa : List String := []
  natija : Option String := none
  deriving DecidableEq, Repr

/-- `evaluate_rule`: القاعدةُ المرخَّصة على وقائع الحالة؛ والشرطُ المجهول يبقى مجهولًا. -/
def taqyim (h : Hala) (wuqud : Nat) (rid makan tarikh : String) (waqaii : List String) : Taqyim :=
  if (halaQaida h wuqud rid makan tarikh).1 ≠ "licensed" then
    { hala := "unlicensed", fajawat := (halaQaida h wuqud rid makan tarikh).2 } else
  match h.qawaid.find? (·.id == rid) with
  | none => { hala := "unlicensed", fajawat := ["unknown_rule:" ++ rid] }
  | some r =>
    if rattib (r.mawani.filter fun b => decide (b ∈ waqaii)) ≠ [] then
      { hala := "blocked", mawani := rattib (r.mawani.filter fun b => decide (b ∈ waqaii)),
        shurutNaqisa := rattib (r.shurut.filter fun c => decide (c ∉ waqaii)) }
    else if rattib (r.shurut.filter fun c => decide (c ∉ waqaii)) ≠ [] then
      { hala := "undetermined", shurutNaqisa := rattib (r.shurut.filter fun c => decide (c ∉ waqaii)) }
    else { hala := "ready_for_inference", natija := some r.natija }

/-- `vector_status`. -/
def halaMutajih (h : Hala) (v : Mutajih) (makan : String) : String × List String :=
  let fajawat : List String :=
    (if (shawahidFaala h v.shawahid).isEmpty then ["active_probability_data"] else []) ++
    (if v.makan == makan || v.makan == "*" then [] else ["scope_location"]) ++
    (if v.nataij.any (fun p => decide (v.maqam < p.2)) then ["invalid_probability"] else []) ++
    (if (v.nataij.map (·.2)).sum == v.maqam then [] else ["probabilities_not_normalized"])
  if fajawat.isEmpty then ("licensed", []) else ("missing", fajawat)

/-- `case_status`. -/
def halaWaqia (h : Hala) (c : Waqia) : String × List String :=
  if (shawahidFaala h c.shawahid).isEmpty then ("missing", ["active_case_witness"]) else ("licensed", [])

/-- مخرجُ `choose_next_concept`. -/
structure Tali where
  hala : String
  mafhum : Option String
  fiil : String
  daraja : Option Nat
  sabab : List String
  deriving DecidableEq, Repr

def fihi (g s : String) : Bool := (g.splitOn s).length > 1

/-- `choose_next_concept`: أعلى المرشَّحين درجةً، والتعادلُ بترتيب الاسم. -/
def altali (h : Hala) (wuqud : Nat) (hadaf : List String) (makan tarikh : String) (qawaid : List String) : Tali :=
  let mm : List (Nat × String × String × List String) := hadaf.filterMap fun cid =>
    let s := halaMafhum h wuqud [] cid
    if s.1 == "licensed" then none else
    match h.mafahim.find? (·.id == cid) with
    | none => some (0, cid, "register_concept", s.2)
    | some c =>
      let g := s.2
      let fiil :=
        if g.any (·.startsWith "lineage_cycle") then "repair_lineage"
        else if g.contains "scope_location" then "verify_scope"
        else if g.contains "active_witness" || g.any (fihi · "active_witness") then
          (if c.shawahid.any h.masuhub.contains then "review_withdrawal_and_replace" else "retrieve_or_replace_witness")
        else if g.any (fihi · "parent:") then "license_parent_first"
        else if g.contains "differentiators" then "define_differentiators"
        else "complete_concept_certificate"
      let ziyada := if ["retrieve_or_replace_witness", "review_withdrawal_and_replace", "verify_scope",
        "license_parent_first"].contains fiil then 2 else 0
      some (c.awlawiyya + ziyada, cid, fiil, g)
  let mq : List (Nat × String × String × List String) := qawaid.filterMap fun rid =>
    let s := halaQaida h wuqud rid makan tarikh
    if s.1 == "licensed" then none else
    let g := s.2
    let fiil :=
      if g.contains "scope_location" || g.contains "scope_before_validity" || g.contains "scope_after_validity" then
        "verify_or_extend_rule_scope"
      else if g.contains "active_rule_witness" then
        (if ((h.qawaid.find? (·.id == rid)).map (·.shawahid.any h.masuhub.contains)).getD false
          then "review_rule_witness_withdrawal" else "retrieve_or_replace_rule_witness")
      else "resolve_rule_prerequisite"
    some (12, "rule-scope:" ++ rid, fiil, g)
  let kull := (mm ++ mq).mergeSort fun a b => decide (b.1 < a.1) || (a.1 == b.1 && decide (a.2.1 ≤ b.2.1))
  match kull with
  | [] => { hala := "licensed", mafhum := none, fiil := "answer_or_continue", daraja := none, sabab := [] }
  | (d, cid, fiil, g) :: _ => { hala := "missing", mafhum := some cid, fiil := fiil, daraja := some d, sabab := g }

/-- اللقطة (`snapshot`). -/
structure Laqta where
  tali : Tali
  mafahim : List (String × String × List String)
  qawaid : List (String × String × List String)
  taqyimat : List (String × Taqyim)
  mutajihat : List (String × String × List String)
  waqai : List (String × String × List String)
  deriving DecidableEq, Repr

def lagta (h : Hala) (hadaf : List String) (makan tarikh : String) (waqaii : List String) : Laqta :=
  let wuqud := h.mafahim.length + 2
  let rids := h.qawaid.map (·.id)
  { tali := altali h wuqud hadaf makan tarikh rids,
    mafahim := hadaf.map (fun c => let s := halaMafhum h wuqud [] c; (c, s.1, s.2)),
    qawaid := rids.map (fun r => let s := halaQaida h wuqud r makan tarikh; (r, s.1, s.2)),
    taqyimat := rids.map (fun r => (r, taqyim h wuqud r makan tarikh waqaii)),
    mutajihat := h.mutajihat.map (fun v => let s := halaMutajih h v makan; (v.id, s.1, s.2)),
    waqai := h.waqai.map fun c => let s := halaWaqia h c; (c.id, s.1, s.2) }

/-! ## الإدخالُ والسحبُ والتعديل -/

/-- `add_concept`: لا جذرَ له آباء، ولا مفهومَ فعّالًا بلا أبٍ أو جذرٍ معلن، والآباءُ مسجَّلون قبله (المواصفة §2.3 «لا جنس فعّال يتيم»). -/
def idkhalMafhum (h : Hala) (c : Mafhum) : Except String Hala :=
  if c.jidhr && !c.aba.isEmpty then .error "A declared root cannot also have parents"
  else if !c.jidhr && c.aba.isEmpty then .error "An active taxonomic concept needs a parent or declared root"
  else
    let majhul := c.aba.filter fun p => !(h.mafahim.any (·.id == p))
    if !majhul.isEmpty then .error ("Parents must be registered first: " ++ toString majhul)
    else .ok { h with mafahim := h.mafahim ++ [c] }

/-- `withdraw_evidence`: الشاهدُ غيرُ فاعل ومسجَّلٌ في المسحوب. -/
def sahb (h : Hala) (e : String) : Hala :=
  { h with shawahid := h.shawahid.map (fun s => if s.id == e then { s with faal := false } else s), masuhub := h.masuhub ++ [e] }

/-- تعطيلُ شاهدٍ وإعادتُه بلا سحب (`evidence[...].active = …` في عرض الملفّ). -/
def taeen (h : Hala) (e : String) (b : Bool) : Hala :=
  { h with shawahid := h.shawahid.map (fun s => if s.id == e then { s with faal := b } else s) }

/-! ## العرضُ (`demo`) -/

def mMatter : Mafhum :=
  { id := "matter", aba := [], tarif := "Physical substance", fusul := ["occupies physical region"],
    shawahid := ["w-material"], jidhr := true, wiratha := ["root-property-policy-v1"], awlawiyya := 1 }

def mThermal : Mafhum :=
  { id := "thermal", aba := ["matter"], tarif := "Condition characterized by temperature",
    fusul := ["measurable temperature state"], shawahid := ["w-heat"], wiratha := ["thermal-inheritance-v1"], awlawiyya := 3 }

def mPhase : Mafhum :=
  { id := "phase-change", aba := ["matter"], tarif := "Transition between material states",
    fusul := ["state differs across interval"], shawahid := ["w-transition"], muqaddamat := ["thermal"],
    wiratha := ["transition-inheritance-v1"], awlawiyya := 10 }

def qMelt : Qaida :=
  { id := "R-melt", muqaddamat := ["matter", "thermal", "phase-change"],
    shurut := ["temperature above material-specific threshold", "sufficient duration"],
    mawani := ["pressure or composition changes may alter threshold"],
    natija := "melting is supported under the specified conditions", shawahid := ["w-rule"], amakin := ["lab-A"],
    min := some "2026-01-01", ila := some "2027-12-31", hala := "licensed" }

def vMelt : Mutajih :=
  { id := "P-melt", nataij := [("melts", 92), ("does_not_melt", 8)], maqam := 100, shawahid := ["w-prob"], makan := "lab-A" }

def hala0 : Hala :=
  { shawahid := [⟨"w-material", true⟩, ⟨"w-heat", true⟩, ⟨"w-transition", true⟩, ⟨"w-rule", true⟩, ⟨"w-prob", true⟩,
      ⟨"w-case", true⟩],
    masuhub := [], mafahim := [], qawaid := [], mutajihat := [], waqai := [] }

def halaUla : Except String Hala := do
  let h ← idkhalMafhum hala0 mMatter
  let h ← idkhalMafhum h mThermal
  let h ← idkhalMafhum h mPhase
  pure { h with qawaid := [qMelt], mutajihat := [vMelt], waqai := [{ id := "C-1", shawahid := ["w-case"] }] }

def shurutMashhuda : List String := ["temperature above material-specific threshold", "sufficient duration"]
def hadafAlard : List String := ["phase-change", "thermal"]

def tabdilPhase (c : Mafhum) : Mafhum := if c.id == "phase-change" then { c with shawahid := ["w-transition-v2"] } else c

/-- اللقطاتُ الأربع بترتيب العرض: الأساس، وغيابُ الشاهد، وسحبُه، وتغيُّرُ النطاق. -/
def shahidLaqatat : Except String (List (String × Laqta)) := do
  let h ← halaUla
  let asas := lagta h hadafAlard "lab-A" "2026-12-09" shurutMashhuda
  let ghiyab := lagta (taeen h "w-transition" false) hadafAlard "lab-A" "2026-12-09" shurutMashhuda
  let hs := sahb h "w-transition"
  let masuhub := lagta hs hadafAlard "lab-A" "2026-12-09" shurutMashhuda
  let hn : Hala := { hs with shawahid := hs.shawahid ++ [⟨"w-transition-v2", true⟩],
                              mafahim := hs.mafahim.map tabdilPhase }
  let nitaq := lagta hn hadafAlard "field-B" "2026-12-09" shurutMashhuda
  pure [("baseline", asas), ("missing_witness", ghiyab), ("withdrawn_witness", masuhub), ("scope_changed", nitaq)]

/-! ## المخرجُ للمطابقة: أسطرٌ مفصولةٌ بجدولة، تقرؤها `tahaqquq/test_tafkir.py` -/

def wasl (l : List String) : String := "|".intercalate l

def satrHala (lagt kind : String) (x : String × String × List String) : String :=
  "\t".intercalate [lagt, kind, x.1, x.2.1, wasl x.2.2]

def asturLaqta (ism : String) (l : Laqta) : List String :=
  ["\t".intercalate [ism, "next", l.tali.hala, l.tali.mafhum.getD "-", l.tali.fiil,
      (l.tali.daraja.map toString).getD "-", wasl l.tali.sabab]] ++
  l.mafahim.map (satrHala ism "concept") ++
  l.qawaid.map (satrHala ism "rule") ++
  l.taqyimat.map (fun (r, t) => "\t".intercalate [ism, "eval", r, t.hala, wasl t.fajawat, wasl t.mawani,
      wasl t.shurutNaqisa, t.natija.getD "-"]) ++
  l.mutajihat.map (satrHala ism "vector") ++
  l.waqai.map (satrHala ism "case")

def makhraj : List String :=
  match shahidLaqatat with
  | .ok ls => ls.flatMap fun (n, l) => asturLaqta n l
  | .error e => ["error\t" ++ e]

/-! ## المبرهنات -/

theorem shawahidFaala_ne_nil (h : Hala) (refs : List String) :
    shawahidFaala h refs ≠ [] ↔ ∃ r ∈ refs, faal h r = true := by
  simp [shawahidFaala, List.filter_eq_nil_iff]

theorem halaQaida_licensed (h : Hala) (wq : Nat) (rid makan tarikh : String)
    (hs : (halaQaida h wq rid makan tarikh).1 = "licensed") :
    ∃ r, h.qawaid.find? (·.id == rid) = some r ∧ fajawatQaida h wq r makan tarikh = [] := by
  unfold halaQaida at hs
  cases hr : h.qawaid.find? (·.id == rid) with
  | none => rw [hr] at hs; simp at hs
  | some r =>
    rw [hr] at hs
    dsimp only at hs
    refine ⟨r, rfl, ?_⟩
    by_cases he : (fajawatQaida h wq r makan tarikh).isEmpty = true
    · exact List.isEmpty_iff.mp he
    · rw [ite_eq_right he] at hs; simp at hs

/-- **القاعدةُ المرخَّصة في نطاقها:** إن رُخّصت قاعدةٌ في موضعٍ وتاريخ فلها شاهدٌ فاعل، والموضعُ في نطاقها. -/
theorem murakhkhasa_fi_nitaqiha (h : Hala) (wq : Nat) (rid makan tarikh : String)
    (hs : (halaQaida h wq rid makan tarikh).1 = "licensed") :
    ∃ r, h.qawaid.find? (·.id == rid) = some r ∧ shawahidFaala h r.shawahid ≠ [] ∧
      (r.amakin.contains makan || r.amakin.contains "*") = true := by
  obtain ⟨r, hr, he⟩ := halaQaida_licensed h wq rid makan tarikh hs
  refine ⟨r, hr, ?_, ?_⟩
  · intro hn
    have hm : "active_rule_witness" ∈ fajawatQaida h wq r makan tarikh := by
      unfold fajawatQaida; rw [hn]; simp
    rw [he] at hm; simp at hm
  · cases hc : (r.amakin.contains makan || r.amakin.contains "*")
    · have hm : "scope_location" ∈ fajawatQaida h wq r makan tarikh := by
        unfold fajawatQaida nitaqQaida; rw [hc]; simp
      rw [he] at hm; simp at hm
    · rfl

/-- **لا استنتاجَ من قاعدةٍ غير مرخَّصة.** -/
theorem la_istintaj_bila_rukhsa (h : Hala) (wq : Nat) (rid makan tarikh : String) (ws : List String)
    (hs : (halaQaida h wq rid makan tarikh).1 ≠ "licensed") :
    (taqyim h wq rid makan tarikh ws).hala = "unlicensed" ∧ (taqyim h wq rid makan tarikh ws).natija = none := by
  unfold taqyim; rw [ite_eq_left hs]; exact ⟨rfl, rfl⟩

theorem mawani_ne_nil (r : Qaida) (ws : List String) :
    rattib (r.mawani.filter fun b => decide (b ∈ ws)) ≠ [] ↔ ∃ b ∈ r.mawani, b ∈ ws := by
  rw [Ne, rattib_eq_nil, List.filter_eq_nil_iff]; simp

theorem naqisa_ne_nil (r : Qaida) (ws : List String) :
    rattib (r.shurut.filter fun c => decide (c ∉ ws)) ≠ [] ↔ ∃ c ∈ r.shurut, c ∉ ws := by
  rw [Ne, rattib_eq_nil, List.filter_eq_nil_iff]; simp

/-- **المانعُ الثابتُ مقدَّم:** قاعدةٌ مرخَّصة ومانعٌ من موانعها في الوقائع: محجوبةٌ ولو تمّت شروطُها. -/
theorem mani_muqaddam (h : Hala) (wq : Nat) (rid makan tarikh : String) (ws : List String) (r : Qaida)
    (hs : (halaQaida h wq rid makan tarikh).1 = "licensed") (hr : h.qawaid.find? (·.id == rid) = some r)
    (hm : ∃ b ∈ r.mawani, b ∈ ws) : (taqyim h wq rid makan tarikh ws).hala = "blocked" := by
  unfold taqyim
  rw [ite_eq_right (by simp [hs]), hr]
  simp only
  rw [ite_eq_left ((mawani_ne_nil r ws).2 hm)]

/-- **الشرطُ المجهولُ يبقى مجهولًا:** قاعدةٌ مرخَّصة، ولا مانعَ في الوقائع، وشرطٌ لم يُشهد: «undetermined» — لا استنتاجَ ولا منع. -/
theorem majhul_yabqa_majhul (h : Hala) (wq : Nat) (rid makan tarikh : String) (ws : List String) (r : Qaida)
    (hs : (halaQaida h wq rid makan tarikh).1 = "licensed") (hr : h.qawaid.find? (·.id == rid) = some r)
    (hm : ∀ b ∈ r.mawani, b ∉ ws) (hc : ∃ c ∈ r.shurut, c ∉ ws) :
    (taqyim h wq rid makan tarikh ws).hala = "undetermined" := by
  have h0 : ¬ rattib (r.mawani.filter fun b => decide (b ∈ ws)) ≠ [] := by
    rw [mawani_ne_nil]; rintro ⟨b, hb, hbw⟩; exact hm b hb hbw
  unfold taqyim
  rw [ite_eq_right (by simp [hs]), hr]
  simp only
  rw [ite_eq_right h0, ite_eq_left ((naqisa_ne_nil r ws).2 hc)]

/-- **الاستنتاجُ ⟺ الرخصةُ والشروطُ كلُّها مشهودةٌ ولا مانع.** -/
theorem istintaj_iff (h : Hala) (wq : Nat) (rid makan tarikh : String) (ws : List String) :
    (taqyim h wq rid makan tarikh ws).hala = "ready_for_inference" ↔
      (halaQaida h wq rid makan tarikh).1 = "licensed" ∧ ∃ r, h.qawaid.find? (·.id == rid) = some r ∧
        (∀ b ∈ r.mawani, b ∉ ws) ∧ (∀ c ∈ r.shurut, c ∈ ws) := by
  by_cases hs : (halaQaida h wq rid makan tarikh).1 = "licensed"
  · cases hr : h.qawaid.find? (·.id == rid) with
    | none => unfold taqyim; rw [ite_eq_right (by simp [hs]), hr]; simp
    | some r =>
      have e0 := mawani_ne_nil r ws
      have e1 := naqisa_ne_nil r ws
      unfold taqyim
      rw [ite_eq_right (by simp [hs]), hr]
      simp only
      by_cases h0 : rattib (r.mawani.filter fun b => decide (b ∈ ws)) ≠ []
      · rw [ite_eq_left h0]
        obtain ⟨b, hb, hbw⟩ := e0.1 h0
        simp only [hs, true_and, Option.some.injEq, exists_eq_left']
        constructor
        · intro h; simp at h
        · rintro ⟨hm, _⟩; exact absurd hbw (hm b hb)
      · rw [ite_eq_right h0]
        by_cases h1 : rattib (r.shurut.filter fun c => decide (c ∉ ws)) ≠ []
        · rw [ite_eq_left h1]
          obtain ⟨c, hc, hcw⟩ := e1.1 h1
          simp only [hs, true_and, Option.some.injEq, exists_eq_left']
          constructor
          · intro h; simp at h
          · rintro ⟨_, hc'⟩; exact absurd (hc' c hc) hcw
        · rw [ite_eq_right h1]
          simp only [hs, true_and, Option.some.injEq, exists_eq_left', true_iff]
          refine ⟨fun b hb hbw => h0 (e0.2 ⟨b, hb, hbw⟩), fun c hc => ?_⟩
          exact Classical.byContradiction fun hcw => h1 (e1.2 ⟨c, hc, hcw⟩)
  · unfold taqyim
    rw [ite_eq_left hs]
    simp [hs]

/-! ## السحبُ لا يزيد رخصةً -/

theorem find?_taeen (l : List Shahid) (e r : String) (b : Bool) (hne : r ≠ e) :
    (l.map (fun s => if s.id == e then { s with faal := b } else s)).find? (·.id == r) = l.find? (·.id == r) := by
  induction l with
  | nil => rfl
  | cons s t ih =>
    by_cases hsr : s.id = r
    · have hse : ¬ s.id = e := fun h => hne (hsr ▸ h)
      have hfs : (if (s.id == e) = true then { s with faal := b } else s) = s := by simp [hse]
      have hb : (s.id == r) = true := by simpa using hsr
      simp only [List.map_cons, hfs, List.find?_cons, hb]
    · have hid : (if (s.id == e) = true then { s with faal := b } else s).id = s.id := by split <;> rfl
      have hb : (s.id == r) = false := by simpa using hsr
      simp only [List.map_cons, List.find?_cons, hid, hb, ih]

theorem faal_sahb (h : Hala) (e r : String) (hf : faal (sahb h e) r = true) : faal h r = true := by
  have hne : r ≠ e := by
    rintro rfl; simp [faal, sahb] at hf
  simp only [faal, sahb, find?_taeen _ _ _ _ hne] at hf ⊢
  simp at hf ⊢
  exact ⟨hf.1, hf.2.1⟩

theorem shawahidFaala_sahb (h : Hala) (e : String) (refs : List String)
    (hn : shawahidFaala (sahb h e) refs ≠ []) : shawahidFaala h refs ≠ [] := by
  rw [shawahidFaala_ne_nil] at hn ⊢
  obtain ⟨r, hr, hf⟩ := hn
  exact ⟨r, hr, faal_sahb h e r hf⟩

theorem isEmpty_false {α : Type} (l : List α) (hl : l ≠ []) : l.isEmpty = false := by
  cases l with
  | nil => exact absurd rfl hl
  | cons _ _ => rfl

theorem naqsMafhum_sahb (h : Hala) (e : String) (c : Mafhum) (hn : naqsMafhum (sahb h e) c = []) :
    naqsMafhum h c = [] := by
  have hw : shawahidFaala (sahb h e) c.shawahid ≠ [] := by
    intro hz; unfold naqsMafhum at hn; rw [hz] at hn; simp at hn
  unfold naqsMafhum at hn ⊢
  rw [isEmpty_false _ hw] at hn
  rw [isEmpty_false _ (shawahidFaala_sahb h e _ hw)]
  exact hn

theorem tabaa_eq_nil (f : String → String × List String) (wasm : String) (ps : List String) :
    tabaa f wasm ps = [] ↔ ∀ p ∈ ps, (f p).1 = "licensed" := by
  unfold tabaa
  rw [List.flatMap_eq_nil_iff]
  apply forall_congr'; intro p; apply imp_congr_right; intro _
  by_cases hl : (f p).1 = "licensed"
  · simp [hl]
  · have hb : ((f p).1 == "licensed") = false := by simpa using hl
    rw [hb]
    constructor
    · intro hz
      simp only [Bool.false_eq_true, ite_false] at hz
      split at hz
      · simp at hz
      · rename_i hne; rw [List.map_eq_nil_iff] at hz; rw [hz] at hne; exact absurd rfl hne
    · intro h; exact absurd h hl

theorem halaMafhum_licensed (h : Hala) (n : Nat) (seen : List String) (cid : String) :
    (halaMafhum h (n + 1) seen cid).1 = "licensed" ↔ ∃ c, h.mafahim.find? (·.id == cid) = some c ∧
      seen.contains cid = false ∧ naqsMafhum h c = [] ∧
      (∀ p ∈ c.aba, (halaMafhum h n (cid :: seen) p).1 = "licensed") ∧
      (∀ p ∈ c.muqaddamat, (halaMafhum h n (cid :: seen) p).1 = "licensed") := by
  rw [halaMafhum]
  cases hc : h.mafahim.find? (·.id == cid) with
  | none => simp
  | some c =>
    dsimp only
    cases hs : seen.contains cid
    · rw [ite_eq_right (by simp)]
      by_cases hk : (naqsMafhum h c ++ tabaa (halaMafhum h n (cid :: seen)) "parent" c.aba ++
          tabaa (halaMafhum h n (cid :: seen)) "prerequisite" c.muqaddamat).isEmpty = true
      · rw [ite_eq_left hk]
        simp only [List.isEmpty_iff, List.append_eq_nil_iff, tabaa_eq_nil] at hk
        simp only [true_iff]
        exact ⟨c, rfl, by simp, hk.1.1, hk.1.2, hk.2⟩
      · rw [ite_eq_right hk]
        simp only [List.isEmpty_iff, List.append_eq_nil_iff, tabaa_eq_nil] at hk
        constructor
        · intro hz; simp at hz
        · rintro ⟨c', hc', _, h1, h2, h3⟩
          cases hc'
          exact absurd ⟨⟨h1, h2⟩, h3⟩ hk
    · rw [ite_eq_left rfl]
      constructor
      · intro hz; simp at hz
      · rintro ⟨c', hc', hs', _⟩; cases hc'; simp at hs'

theorem sahb_la_yurakhkhis_mafhum (h : Hala) (e : String) :
    ∀ n seen cid, (halaMafhum (sahb h e) n seen cid).1 = "licensed" → (halaMafhum h n seen cid).1 = "licensed"
  | 0, _, _, hl => by simp [halaMafhum] at hl
  | n + 1, seen, cid, hl => by
    rw [halaMafhum_licensed] at hl ⊢
    obtain ⟨c, hc, hs, hn, ha, hm⟩ := hl
    exact ⟨c, hc, hs, naqsMafhum_sahb h e c hn,
      fun p hp => sahb_la_yurakhkhis_mafhum h e n _ p (ha p hp),
      fun p hp => sahb_la_yurakhkhis_mafhum h e n _ p (hm p hp)⟩

theorem halaMafhum_naqs (h : Hala) :
    ∀ n seen cid, (halaMafhum h n seen cid).1 ≠ "licensed" → (halaMafhum h n seen cid).2 ≠ []
  | 0, _, _, _ => by simp [halaMafhum]
  | n + 1, seen, cid, hl => by
    revert hl
    rw [halaMafhum]
    cases hc : h.mafahim.find? (·.id == cid) with
    | none => intro _; simp
    | some c =>
      dsimp only
      cases hs : seen.contains cid
      · rw [ite_eq_right (by simp)]
        by_cases hk : (naqsMafhum h c ++ tabaa (halaMafhum h n (cid :: seen)) "parent" c.aba ++
            tabaa (halaMafhum h n (cid :: seen)) "prerequisite" c.muqaddamat).isEmpty = true
        · rw [ite_eq_left hk]; intro hz; exact absurd rfl hz
        · rw [ite_eq_right hk]; intro _
          dsimp only
          rw [Ne, rattib_eq_nil]
          intro hz; rw [hz] at hk; exact hk rfl
      · rw [ite_eq_left rfl]; intro _; simp

theorem muqaddamatQaida_eq_nil (h : Hala) (wq : Nat) (r : Qaida) :
    muqaddamatQaida h wq r = [] ↔ ∀ cid ∈ r.muqaddamat, (halaMafhum h wq [] cid).1 = "licensed" := by
  unfold muqaddamatQaida
  rw [List.flatMap_eq_nil_iff]
  apply forall_congr'; intro cid; apply imp_congr_right; intro _
  by_cases hl : (halaMafhum h wq [] cid).1 = "licensed"
  · simp [hl]
  · have hn := halaMafhum_naqs h wq [] cid hl
    have hb : ((halaMafhum h wq [] cid).1 == "licensed") = false := by simpa using hl
    rw [hb]
    simp only [Bool.false_eq_true, ite_false, List.map_eq_nil_iff]
    exact ⟨fun hz => absurd hz hn, fun hz => absurd hz hl⟩

theorem fajawatQaida_sahb (h : Hala) (e : String) (wq : Nat) (r : Qaida) (makan tarikh : String)
    (hz : fajawatQaida (sahb h e) wq r makan tarikh = []) : fajawatQaida h wq r makan tarikh = [] := by
  unfold fajawatQaida at hz ⊢
  simp only [List.append_eq_nil_iff] at hz ⊢
  obtain ⟨⟨hA, hB⟩, hC⟩ := hz
  refine ⟨⟨?_, ?_⟩, hC⟩
  · rw [muqaddamatQaida_eq_nil] at hA ⊢
    exact fun cid hc => sahb_la_yurakhkhis_mafhum h e wq [] cid (hA cid hc)
  · have hw : shawahidFaala (sahb h e) r.shawahid ≠ [] := by intro hq; rw [hq] at hB; simp at hB
    rw [isEmpty_false _ (shawahidFaala_sahb h e _ hw)]; rfl

theorem halaQaida_of_nil (h : Hala) (wq : Nat) (rid makan tarikh : String) (r : Qaida)
    (hr : h.qawaid.find? (·.id == rid) = some r) (hz : fajawatQaida h wq r makan tarikh = []) :
    halaQaida h wq rid makan tarikh =
      ((if r.hala == "licensed" || r.hala == "selected" then "licensed" else r.hala), []) := by
  unfold halaQaida; rw [hr]; dsimp only; rw [hz]; rfl

/-- **مقدّماتُ القاعدة المرخَّصة مفاهيمُ مرخَّصة** (مواصفةُ المالك §10.1: «ترخيص مقدماتها»). وليست قيدَ §12 «لا يقفز» على اختيار المفهوم
    التالي: ذاك لا يُبرهن هنا. -/
theorem murakhkhasa_muqaddamatuha (h : Hala) (wq : Nat) (rid makan tarikh : String)
    (hs : (halaQaida h wq rid makan tarikh).1 = "licensed") :
    ∃ r, h.qawaid.find? (·.id == rid) = some r ∧ ∀ cid ∈ r.muqaddamat, (halaMafhum h wq [] cid).1 = "licensed" := by
  obtain ⟨r, hr, hz⟩ := halaQaida_licensed h wq rid makan tarikh hs
  unfold fajawatQaida at hz
  simp only [List.append_eq_nil_iff] at hz
  exact ⟨r, hr, (muqaddamatQaida_eq_nil h wq r).1 hz.1.1⟩

theorem sahb_la_yurakhkhis_qaida (h : Hala) (e : String) (wq : Nat) (rid makan tarikh : String)
    (hl : (halaQaida (sahb h e) wq rid makan tarikh).1 = "licensed") :
    (halaQaida h wq rid makan tarikh).1 = "licensed" := by
  obtain ⟨r, hr, hz⟩ := halaQaida_licensed (sahb h e) wq rid makan tarikh hl
  rw [halaQaida_of_nil (sahb h e) wq rid makan tarikh r hr hz] at hl
  rw [halaQaida_of_nil h wq rid makan tarikh r hr (fajawatQaida_sahb h e wq r makan tarikh hz)]
  exact hl

theorem sahb_la_yustantij (h : Hala) (e : String) (wq : Nat) (rid makan tarikh : String) (ws : List String)
    (hi : (taqyim (sahb h e) wq rid makan tarikh ws).hala = "ready_for_inference") :
    (taqyim h wq rid makan tarikh ws).hala = "ready_for_inference" := by
  rw [istintaj_iff] at hi ⊢
  obtain ⟨hs, r, hr, hm, hc⟩ := hi
  exact ⟨sahb_la_yurakhkhis_qaida h e wq rid makan tarikh hs, r, hr, hm, hc⟩

theorem faal_sahb_nafsuh (h : Hala) (e : String) : faal (sahb h e) e = false := by
  simp [faal, sahb]

/-- **سحبُ الشاهد يوقف رخصةَ المفهوم الذي يعتمد عليه** اعتمادًا مباشرًا: مفهومٌ كلُّ شاهدٍ فاعلٍ له هو الشاهدُ المسحوب لا يُرخَّص بعد سحبه. وإيقافُ
الاستنتاج (§11: «سحب شاهد يوقف كل استنتاج يعتمد عليه») في `sahb_yuqif_istintaj`. -/
theorem sahb_yuqif_mafhum (h : Hala) (e : String) (n : Nat) (seen : List String) (cid : String) (c : Mafhum)
    (hc : h.mafahim.find? (·.id == cid) = some c) (hw : ∀ r ∈ c.shawahid, faal h r = true → r = e) :
    (halaMafhum (sahb h e) (n + 1) seen cid).1 ≠ "licensed" := by
  intro hl
  rw [halaMafhum_licensed] at hl
  obtain ⟨c', hc', _, hn, _⟩ := hl
  have hcc : c' = c := by
    have : (sahb h e).mafahim = h.mafahim := rfl
    rw [this, hc] at hc'; exact (Option.some.inj hc').symm
  subst hcc
  have hz : shawahidFaala (sahb h e) c'.shawahid = [] := by
    rw [shawahidFaala, List.filter_eq_nil_iff]
    intro r hr hf
    have hre := hw r hr (faal_sahb h e r hf)
    subst hre
    rw [faal_sahb_nafsuh] at hf; exact absurd hf (by decide)
  unfold naqsMafhum at hn; rw [hz] at hn; simp at hn

/-- **وتوقف القاعدةَ التي هو من مقدّماتها:** قاعدةٌ من مقدّماتها مفهومٌ كلُّ شاهدٍ فاعلٍ له هو المسحوب لا تُرخَّص بعد السحب. -/
theorem sahb_yuqif_qaida (h : Hala) (e : String) (n : Nat) (rid makan tarikh : String) (r : Qaida) (cid : String) (c : Mafhum)
    (hr : h.qawaid.find? (·.id == rid) = some r) (hm : cid ∈ r.muqaddamat)
    (hc : h.mafahim.find? (·.id == cid) = some c) (hw : ∀ x ∈ c.shawahid, faal h x = true → x = e) :
    (halaQaida (sahb h e) (n + 1) rid makan tarikh).1 ≠ "licensed" := by
  intro hl
  obtain ⟨r', hr', hall⟩ := murakhkhasa_muqaddamatuha (sahb h e) (n + 1) rid makan tarikh hl
  have hrr : r' = r := by
    have : (sahb h e).qawaid = h.qawaid := rfl
    rw [this, hr] at hr'; exact (Option.some.inj hr').symm
  subst hrr
  exact sahb_yuqif_mafhum h e n [] cid c hc hw (hall cid hm)

/-- **والسحبُ يوقف الاستنتاجَ من تلك القاعدة** (§11: «سحب شاهد يوقف كل استنتاج يعتمد عليه»، في مسار مفهومٍ من مقدّماتها): بفروض
`sahb_yuqif_qaida` يكون تقويمُ القاعدة بعد السحب «unlicensed» بلا نتيجة. -/
theorem sahb_yuqif_istintaj (h : Hala) (e : String) (n : Nat) (rid makan tarikh : String) (ws : List String) (r : Qaida) (cid : String)
    (c : Mafhum) (hr : h.qawaid.find? (·.id == rid) = some r) (hm : cid ∈ r.muqaddamat)
    (hc : h.mafahim.find? (·.id == cid) = some c) (hw : ∀ x ∈ c.shawahid, faal h x = true → x = e) :
    (taqyim (sahb h e) (n + 1) rid makan tarikh ws).hala = "unlicensed" ∧
      (taqyim (sahb h e) (n + 1) rid makan tarikh ws).natija = none :=
  la_istintaj_bila_rukhsa (sahb h e) (n + 1) rid makan tarikh ws (sahb_yuqif_qaida h e n rid makan tarikh r cid c hr hm hc hw)

/-- أسرارُ عرض الملفّ العشرة (`assert` في `demo`)، محسوبةً على لقطات `shahidLaqatat`. -/
def asrar : Bool :=
  match shahidLaqatat with
  | .ok [(_, asas), (_, ghiyab), (_, masuhub), (_, nitaq)] =>
      asas.tali.hala == "licensed" &&
      (ghiyab.mafahim.lookup "phase-change").map (·.1) == some "missing" &&
      (ghiyab.qawaid.lookup "R-melt").map (·.1) == some "missing" &&
      masuhub.tali.fiil == "review_withdrawal_and_replace" &&
      nitaq.tali.fiil == "verify_or_extend_rule_scope" &&
      nitaq.tali.mafhum == some "rule-scope:R-melt" &&
      (nitaq.qawaid.lookup "R-melt").map (·.2) == some ["scope_location"] &&
      (nitaq.mafahim.lookup "phase-change").map (·.1) == some "licensed" &&
      (asas.taqyimat.lookup "R-melt").map (·.hala) == some "ready_for_inference" &&
      (nitaq.taqyimat.lookup "R-melt").map (·.hala) == some "unlicensed"
  | _ => false


end TafkirMuharrik
end Aql
