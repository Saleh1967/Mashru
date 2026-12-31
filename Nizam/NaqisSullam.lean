import Nizam.Naqis

/-!
# سلّمُ المرفق الخماسيّ على «المفهوم الناقص» (مولَّدٌ بـ `scripts/bina_naqis_sullam.py`؛ لا يُحرَّر يدويًّا)

**المُدخَل.** جدولُ `tahaqquq/naqis_sullam.tsv`: نصُّ المرفق «نبت • ما قبل وعلاقته بما بعد» (`SLGE_Matrices_AR.html` — خارجَ المستودع وغيرَ مودَع) منقولًا ببصمته
`87027c85fe7672591174253647df6f8b27c6c13c41a548e7a8845fd9799c2cea`: خمسٌ وثلاثون ذرّةً (شواهد)، وصيغُ المراحل الاثنتا عشرة مسطَّحةً مسارات. فهذا الملفُّ مدخلٌ معلَن من مرفق المالك، لا مودَعٌ مختوم.

**ما يُبرهَن (على الشاهد: `decide` على هذه الصيغ).** لكلّ حالٍ من الأحوال الستّ عند هذا السلّم: متبقّي كلّ صيغةٍ بـ`Nizam.Baqi.baqi` هو بالضبط ما توقّعه
**تعريفُ المرفق** (الباقي من كلّ مسارٍ بعد طرح الحيّ، ثمّ الأدنى) — والتوقّعُ يحسبه المولِّدُ بذلك التعريف لا بـ`baqi`. والحالاتُ الخمسُ الأولى لقطاتُ المرفق
(لا تغيير؛ سحبُ `token1`؛ سحبُ `sensor`؛ سحبُ `proof`؛ سحبُ `token1` مع إضافة `direct`)، والسادسةُ إضافتي: `token1` مسحوبةٌ **ومحجوبة** (منفيّة)، فتصير كلُّ صيغةٍ تحويها «ممتنعة» لا «ناقصة»
(المرفق: «لا يجوز التعامل مع الدليل المخالف على أنه مجرد نقص»)، ويبقى لـ`verified` مسارُه الأوّل وحدَه.

**لا يُدّعى:** أنّ الذرّاتِ شواهدُ حقيقيّةٌ في الواقع (أسماءٌ منقولةٌ من المرفق)؛ ولا أنّ الصيغَ المسطَّحةَ هي تركيبُ المراحل (المرفقُ يسطّحها، والوراثةُ الكسريّةُ فيها شاهدٌ:
`shahid_wirath` على أزواجٍ يحسبها المولِّد)؛ ولا ما في المرفق من عدّاداتٍ وعتبات (تعلُّم الأوزان) — لم تُبنَ هنا.
-/

namespace Nizam
namespace Naqis
namespace Sullam

open Nizam.Baqi

/-- ذرّاتُ المرفق بترتيب `words` فيه: الفهرسُ رقمُ الذرّة. -/
def dharrat : List String := ["clock", "definition", "prior", "middle", "proof", "frame", "sensor", "direct", "version", "schema", "bytes1", "token1", "parse1", "temporal1", "syn1", "direct_read1", "same1", "agrees1", "bytes2", "token2", "parse2", "temporal2", "syn2", "direct_read2", "same2", "agrees2", "law.t_prior", "law.sib_relation", "law.qatr_link", "law.L048", "law.s_word", "law.j_inference", "law.t_correspond", "law.s_concept", "law.j_universal"]

/-- أسماءُ صيغ المراحل بترتيبها في المرفق (فهرسُها فهرسُ `masarat` و`qanun`). -/
def asma : List String := ["form1", "form2", "abstract", "read1", "read2", "said1", "said2", "fact1", "fact2", "implied", "verified"]

/-- الذرّاتُ الحيّةُ في اللقطة الأولى (`start` في المرفق): قناعُها. -/
def hayya : Nat := 34359738239

/-- مساراتُ كلّ صيغةٍ (أرقامَ ذرّات): الصيغةُ فصلُ مساراتها. -/
def masarat : List (List (List Nat)) :=
  [ [[10, 12, 11]]  -- form1
  , [[18, 20, 19]]  -- form2
  , [[0, 1, 26, 2, 9, 8]]  -- abstract
  , [[10, 0, 1, 5, 29, 28, 30, 27, 26, 12, 2, 9, 14, 13, 11, 8]]  -- read1
  , [[18, 0, 1, 5, 29, 28, 30, 27, 26, 20, 2, 9, 22, 21, 19, 8]]  -- read2
  , [[10, 0, 1, 15, 5, 29, 31, 28, 30, 27, 26, 12, 2, 9, 14, 13, 11, 8]]  -- said1
  , [[18, 0, 1, 23, 5, 29, 31, 28, 30, 27, 26, 20, 2, 9, 22, 21, 19, 8]]  -- said2
  , [[17, 10, 0, 1, 15, 5, 29, 31, 28, 33, 30, 27, 32, 26, 12, 2, 16, 9, 6, 14, 13, 11, 8]]  -- fact1
  , [[25, 18, 0, 1, 23, 5, 29, 31, 28, 33, 30, 27, 32, 26, 20, 2, 24, 9, 6, 22, 21, 19, 8]]  -- fact2
  , [[10, 18, 0, 1, 15, 23, 5, 29, 31, 34, 28, 30, 27, 26, 3, 12, 20, 2, 4, 9, 14, 22, 13, 21, 11, 19, 8]]  -- implied
  , [[0, 7, 5], [17, 25, 10, 18, 0, 1, 15, 23, 5, 29, 31, 34, 28, 33, 30, 27, 32, 26, 3, 12, 20, 2, 4, 16, 24, 9, 6, 14, 22, 13, 21, 11, 19, 8]]  -- verified
  ]

/-- صيغُ المراحل `Sigha` من مساراتها. -/
def qanun : List Sigha := masarat.map sighaOf

/-- تماثلُ قائمتين مجموعتَين (بلا نظرٍ إلى الترتيب والتكرار). -/
def tamathul (a b : List Nat) : Bool := a.all (fun x => b.contains x) && b.all (fun x => a.contains x)

theorem tamathul_iff {a b : List Nat} : tamathul a b = true ↔ ∀ x, x ∈ a ↔ x ∈ b := by
  unfold tamathul
  simp only [Bool.and_eq_true, List.all_eq_true, List.contains_iff_mem]
  constructor
  · rintro ⟨h1, h2⟩ x
    exact ⟨h1 x, h2 x⟩
  · intro h
    exact ⟨fun x hx => (h x).1 hx, fun x hx => (h x).2 hx⟩

/-- حكمُ حالٍ: متبقّي كلّ صيغةٍ يماثل توقّعَها. -/
def hakam (K D : Nat) (tab : List (List Nat)) : Bool :=
  (qanun.zip tab).all fun (f, e) => tamathul (baqi K D f) e

theorem hakam_sahih {K D : Nat} {tab : List (List Nat)} (h : hakam K D tab = true) :
    ∀ f e, (f, e) ∈ qanun.zip tab → ∀ x, x ∈ baqi K D f ↔ x ∈ e := by
  intro f e hfe
  unfold hakam at h
  rw [List.all_eq_true] at h
  exact tamathul_iff.1 (h (f, e) hfe)

/-- الحال `nafs`: مسحوبٌ [—]، مضافٌ [—]، محجوبٌ [—]. توقّعُ كلّ صيغةٍ (أقنعةُ إصلاحاتها) بتعريف المرفق. -/
def k_nafs : Nat := 34359738239
def d_nafs : Nat := 0
def tab_nafs : List (List Nat) :=
  [ [0]  -- form1
  , [0]  -- form2
  , [0]  -- abstract
  , [0]  -- read1
  , [0]  -- read2
  , [0]  -- said1
  , [0]  -- said2
  , [0]  -- fact1
  , [0]  -- fact2
  , [0]  -- implied
  , [0]  -- verified
  ]

theorem shahid_nafs :
    ∀ f e, (f, e) ∈ qanun.zip tab_nafs → ∀ x, x ∈ baqi k_nafs d_nafs f ↔ x ∈ e :=
  hakam_sahih (by decide)

/-- الحال `token1`: مسحوبٌ [token1]، مضافٌ [—]، محجوبٌ [—]. توقّعُ كلّ صيغةٍ (أقنعةُ إصلاحاتها) بتعريف المرفق. -/
def k_token1 : Nat := 34359736191
def d_token1 : Nat := 0
def tab_token1 : List (List Nat) :=
  [ [2048]  -- form1
  , [0]  -- form2
  , [0]  -- abstract
  , [2048]  -- read1
  , [0]  -- read2
  , [2048]  -- said1
  , [0]  -- said2
  , [2048]  -- fact1
  , [0]  -- fact2
  , [2048]  -- implied
  , [128, 2048]  -- verified
  ]

theorem shahid_token1 :
    ∀ f e, (f, e) ∈ qanun.zip tab_token1 → ∀ x, x ∈ baqi k_token1 d_token1 f ↔ x ∈ e :=
  hakam_sahih (by decide)

/-- الحال `sensor`: مسحوبٌ [sensor]، مضافٌ [—]، محجوبٌ [—]. توقّعُ كلّ صيغةٍ (أقنعةُ إصلاحاتها) بتعريف المرفق. -/
def k_sensor : Nat := 34359738175
def d_sensor : Nat := 0
def tab_sensor : List (List Nat) :=
  [ [0]  -- form1
  , [0]  -- form2
  , [0]  -- abstract
  , [0]  -- read1
  , [0]  -- read2
  , [0]  -- said1
  , [0]  -- said2
  , [64]  -- fact1
  , [64]  -- fact2
  , [0]  -- implied
  , [128, 64]  -- verified
  ]

theorem shahid_sensor :
    ∀ f e, (f, e) ∈ qanun.zip tab_sensor → ∀ x, x ∈ baqi k_sensor d_sensor f ↔ x ∈ e :=
  hakam_sahih (by decide)

/-- الحال `proof`: مسحوبٌ [proof]، مضافٌ [—]، محجوبٌ [—]. توقّعُ كلّ صيغةٍ (أقنعةُ إصلاحاتها) بتعريف المرفق. -/
def k_proof : Nat := 34359738223
def d_proof : Nat := 0
def tab_proof : List (List Nat) :=
  [ [0]  -- form1
  , [0]  -- form2
  , [0]  -- abstract
  , [0]  -- read1
  , [0]  -- read2
  , [0]  -- said1
  , [0]  -- said2
  , [0]  -- fact1
  , [0]  -- fact2
  , [16]  -- implied
  , [128, 16]  -- verified
  ]

theorem shahid_proof :
    ∀ f e, (f, e) ∈ qanun.zip tab_proof → ∀ x, x ∈ baqi k_proof d_proof f ↔ x ∈ e :=
  hakam_sahih (by decide)

/-- الحال `token1_wa_direct`: مسحوبٌ [token1]، مضافٌ [direct]، محجوبٌ [—]. توقّعُ كلّ صيغةٍ (أقنعةُ إصلاحاتها) بتعريف المرفق. -/
def k_token1_wa_direct : Nat := 34359736319
def d_token1_wa_direct : Nat := 0
def tab_token1_wa_direct : List (List Nat) :=
  [ [2048]  -- form1
  , [0]  -- form2
  , [0]  -- abstract
  , [2048]  -- read1
  , [0]  -- read2
  , [2048]  -- said1
  , [0]  -- said2
  , [2048]  -- fact1
  , [0]  -- fact2
  , [2048]  -- implied
  , [0]  -- verified
  ]

theorem shahid_token1_wa_direct :
    ∀ f e, (f, e) ∈ qanun.zip tab_token1_wa_direct → ∀ x, x ∈ baqi k_token1_wa_direct d_token1_wa_direct f ↔ x ∈ e :=
  hakam_sahih (by decide)

/-- الحال `token1_mahjub`: مسحوبٌ [token1]، مضافٌ [—]، محجوبٌ [token1]. توقّعُ كلّ صيغةٍ (أقنعةُ إصلاحاتها) بتعريف المرفق. -/
def k_token1_mahjub : Nat := 34359736191
def d_token1_mahjub : Nat := 2048
def tab_token1_mahjub : List (List Nat) :=
  [ []  -- form1
  , [0]  -- form2
  , [0]  -- abstract
  , []  -- read1
  , [0]  -- read2
  , []  -- said1
  , [0]  -- said2
  , []  -- fact1
  , [0]  -- fact2
  , []  -- implied
  , [128]  -- verified
  ]

theorem shahid_token1_mahjub :
    ∀ f e, (f, e) ∈ qanun.zip tab_token1_mahjub → ∀ x, x ∈ baqi k_token1_mahjub d_token1_mahjub f ↔ x ∈ e :=
  hakam_sahih (by decide)

/-- أزواجُ (أب، ابن) من الصيغ ذات المسار الواحد حيث مسارُ الأب جزءٌ من مسار الابن (يحسبها المولِّد من الجدول). -/
def azwajWirath : List (Nat × Nat) := [(0, 3), (0, 5), (0, 7), (0, 9), (1, 4), (1, 6), (1, 8), (1, 9), (2, 3), (2, 4), (2, 5), (2, 6), (2, 7), (2, 8), (2, 9), (3, 5), (3, 7), (3, 9), (4, 6), (4, 8), (4, 9), (5, 7), (5, 9), (6, 8), (6, 9)]

/-- مسارُ صيغةٍ ذات مسارٍ واحد. -/
def masarWahid (i : Nat) : List Nat := ((masarat.getD i []).headD [])

/-- **الوراثةُ الكسريّة على شواهد المرفق:** مسارُ الابن يحمل مسارَ أبيه في كلّ زوجٍ؛ ومنه (`wirath_ikmal`) اكتمالُ الابن يستلزم اكتمالَ الأب. -/
theorem shahid_wirath :
    azwajWirath.all (fun (p : Nat × Nat) => dimn (maskOf (masarWahid p.1)) (maskOf (masarWahid p.2))) = true := by
  decide

/-- رجوعُ الذرّة المسحوبة يعيد اللقطةَ الأولى (فالخطوةُ `istikmal_tamm` تُعيد المتبقّيَ إلى `[∅]`). -/
theorem shahid_istirja : qat (1 <<< 11) hayya ||| (1 <<< 11) = hayya := by decide

end Sullam
end Naqis
end Nizam
