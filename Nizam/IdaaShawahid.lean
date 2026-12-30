import Nizam.IdaaTaghyir

/-!
# شواهدُ ما تودِعه الجملة: من نصّها المشكول إلى تغييرها

كلُّ شاهدٍ جملةٌ بنصّها، يحسبها `idaa` من محارفها داخلَ النواة (`decide +kernel`)؛ وسائرُ العلاقات والأسباب في حالات الضابط (`Nizam/IdaaQiyas.lean`):

1. **النفيُ على مثال سيبويه** (`shahid_nafy_madi`، `shahid_nafy_mudari`): الجملةُ ونفيُها بأطرافٍ واحدة، وقوّتان، في زمنين كما قابلهما (الكتاب س9783–9787):
   «إذا قال فعل فإن نفيه لم يفعل وإذا قال قد فعل فإن نفيه لما يفعل»، و«سوف يفعل فإن نفيه لن يفعل»؛ و«لا يفعل» لما «لم يكن الفعل واقعا».
   والجملُ على مثاله لا جملُه، و«ما» خارجَ النطاق.
2. **الترتيبُ لا يغيّر الأطراف** (`shahid_tartib`): الكتاب س333 «ضرب عبد الله زيدا» وس435 «ضرب زيدا عبد الله».
3. **والخلايا وحدها لا تكفي** (`khalaya_la_takfi`): لا دالّةَ في خلايا الكلمات تُخرج المودَع؛ جملتان خلاياهما واحدةٌ وحكماهما اثنان، بعلامة التنوين (`shahid_kitaba`).
4. **وما ليس في اللفظ موقوفٌ على شاهده** (`shahid_taliq`): في «ضَرَبَ عَبْدُ اللَّهِ زَيْدًا» أنّ الفعل وقع على الكلمة الرابعة لا يُستنتج من نصبها ومعه لزومُه العرضيّ في الأصول، حتّى يُودَع
   شاهدُ سياقه؛ ومعه يصير تغييرًا.
5. **والتناقضُ بشاهد تعيين** (`shahid_tayin`): «كَتَبَ زَيْدٌ» و«لَمْ يَكْتُبْ زَيْدٌ» لا يُعلم من لفظهما أنّهما في حدثٍ واحد؛ وبشاهدٍ أنّ أطراف الثانية أطرافُ الأولى لا يجتمعان.
6. **وثنائيٌّ لا نصَّ له** (`shahid_ghayr_nass`): بتٌّ واحد، وبايتان ليسا UTF-8.

المبرهناتُ 8 على الشاهد؛ و`khalaya_la_takfi` و`shahid_taliq` و`shahid_tayin` بـ`decide` ثمّ نقلٍ بمبرهنةٍ أخرى، خارجَ حرف المعيار.
-/

namespace Nizam.IdaaTaghyir

set_option autoImplicit false

open _root_.Qaida Nizam.TaghyirMarifi Nizam.TaghyirBurhan Nizam.IdaaNass

/-! ## ١. النفي على مثال سيبويه -/

/-- «فعل» و«لم يفعل»، و«قد فعل» و«لما يفعل»: مضى فيهما، والحدثُ ومن هو منه بأعيانهما. -/
theorem shahid_nafy_madi :
    idaa "كَتَبَ زَيْدٌ".toList = .yudi .muthbat .mada [.hadath 1, .minhu (.kalima 2)] ∧
    idaa "لَمْ يَكْتُبْ زَيْدٌ".toList = .yudi .manfi .mada [.hadath 2, .minhu (.kalima 3)] ∧
    idaa "قَدْ كَتَبَ زَيْدٌ".toList = .yudi .muthbat .mada [.hadath 2, .minhu (.kalima 3)] ∧
    idaa "لَمَّا يَكْتُبْ زَيْدٌ".toList = .yudi .manfi .mada [.hadath 2, .minhu (.kalima 3)] := by
  decide +kernel

/-- و«يفعل» و«لا يفعل»، و«سوف يفعل» و«لن يفعل». -/
theorem shahid_nafy_mudari :
    idaa "يَكْتُبُ زَيْدٌ".toList = .yudi .muthbat .halAwMustaqbal [.hadath 1, .minhu (.kalima 2)] ∧
    idaa "لَا يَكْتُبُ زَيْدٌ".toList = .yudi .manfi .mustaqbal [.hadath 2, .minhu (.kalima 3)] ∧
    idaa "سَوْفَ يَكْتُبُ زَيْدٌ".toList = .yudi .muthbat .mustaqbal [.hadath 2, .minhu (.kalima 3)] ∧
    idaa "لَنْ يَكْتُبَ زَيْدٌ".toList = .yudi .manfi .mustaqbal [.hadath 2, .minhu (.kalima 3)] := by
  decide +kernel

/-! ## ٢. الترتيب -/

/-- الفعلُ من المضاف، والمنصوبُ منصوب، قُدّم أو أُخّر. -/
theorem shahid_tartib :
    idaa "ضَرَبَ عَبْدُ اللَّهِ زَيْدًا".toList = .yudi .muthbat .mada [.hadath 1, .minhu (.mudaf 2 3), .mansubuhu (.kalima 4)] ∧
    idaa "ضَرَبَ زَيْدًا عَبْدُ اللَّهِ".toList = .yudi .muthbat .mada [.hadath 1, .minhu (.mudaf 3 4), .mansubuhu (.kalima 2)] := by
  decide +kernel

/-! ## ٣. الخلايا وحدها لا تكفي -/

/-- خلايا الكلمات واحدةٌ والحكمان مختلفان. -/
theorem shahid_kitaba :
    (alfaz "كَتَبَ زَيْدٌ".toList).map (·.w) = (alfaz "كَتَبَ زَيْدُنْ".toList).map (·.w) ∧
      idaa "كَتَبَ زَيْدٌ".toList ≠ idaa "كَتَبَ زَيْدُنْ".toList := by
  decide +kernel

/-- **فلا دالّةَ في خلايا الكلمات تُخرج ما تودِعه الجملة.** -/
theorem khalaya_la_takfi : ¬ ∃ f : List Dal.Kalima → IdaaNass.Hukm, ∀ t, IdaaNass.idaa t = f ((alfaz t).map (·.w)) := by
  rintro ⟨f, hf⟩
  exact shahid_kitaba.2 (by rw [hf, hf, shahid_kitaba.1])

/-! ## ٤. ما ليس في اللفظ موقوفٌ على شاهده -/

/-- الواقعةُ «ضَرَبَ عَبْدُ اللَّهِ زَيْدًا» باسم موضعها. -/
def ismDarb : Ism := ⟨"شاهد", 1⟩

def nassDarb : List Char := "ضَرَبَ عَبْدُ اللَّهِ زَيْدًا".toList

/-- ما يودِعه لفظُها في المنصوب، والخاصّةُ التي ليست في اللفظ. -/
def mansubDarb : Khassa ⊕ String := .inl (.thabit .mada (.mansubuhu (.kalima 4)))
def waqaDarb : Khassa ⊕ String := .inr "وقع الفعلُ على الكلمة الرابعة"

/-- قاعدةٌ من قانونٍ واحد: لزومٌ عرضيٌّ بسياقه. -/
def qDarb : Qaida (Q Empty String) :=
  ⟨"shahid-0.1", [⟨"luzum", [.lahu .aradi (.inl ismDarb) mansubDarb, .luzum .aradi mansubDarb waqaDarb, .siyaq (.inl ismDarb)],
    .lahu .aradi (.inl ismDarb) waqaDarb⟩]⟩

/-- **بلا شاهد السياق لا تغييرَ فيها، وبه تصير تغييرًا.** -/
theorem shahid_taliq :
    ¬ taghyir qDarb (· ∈ [.luzum .aradi mansubDarb waqaDarb]) (· ∈ usul ismDarb nassDarb) (.lahu .aradi (.inl ismDarb) waqaDarb) ∧
    taghyir qDarb (· ∈ [.luzum .aradi mansubDarb waqaDarb, .siyaq (.inl ismDarb)]) (· ∈ usul ismDarb nassDarb) (.lahu .aradi (.inl ismDarb) waqaDarb) := by
  rw [← mem_taghyirL, ← mem_taghyirL]
  decide +kernel

/-! ## ٥. التعيين، والثنائيُّ بلا نصّ -/

/-- شاهدُ تعيينٍ برقم الكلمة: كلمةُ الثانية هي في الأولى الكلمةُ `g k`. -/
def naqlD (g : Nat → Nat) : Dhikr → Dhikr
  | .kalima k => .kalima (g k)
  | .mudaf k x => .mudaf (g k) (g x)
  | .mudafDamir k s => .mudafDamir (g k) s
  | .damir s => .damir s

def naqlA (g : Nat → Nat) : Alaqa → Alaqa
  | .hadath k => .hadath (g k)
  | .minhu d => .minhu (naqlD g d)
  | .naibuhu d => .naibuhu (naqlD g d)
  | .mansubuhu d => .mansubuhu (naqlD g d)
  | .alayhi s => .alayhi s
  | .biharf r d => .biharf r (naqlD g d)
  | .huwaHuwa m k => .huwaHuwa (naqlD g m) (naqlD g k)
  | .kain r m j => .kain r (naqlD g m) (naqlD g j)

/-- **«كَتَبَ زَيْدٌ» و«لَمْ يَكْتُبْ زَيْدٌ»** بشاهدٍ أنّ الكتابةَ هي الكتابةُ وزيدًا زيد: لا يجتمعان. -/
theorem shahid_tayin :
    ¬ ∃ I : Zaman → Alaqa → Prop, (∀ k ∈ khawass (idaa "كَتَبَ زَيْدٌ".toList), SidqK I k) ∧
      ∀ k ∈ khawass (idaa "لَمْ يَكْتُبْ زَيْدٌ".toList), SidqK I (k.naql (naqlA (· - 1))) :=
  (taarud_nass shahid_nafy_madi.1 shahid_nafy_madi.2.1 _).2 ⟨rfl, by decide⟩

/-- بتٌّ واحدٌ ليس نصًّا، وبايتا `C0 80` (صفرٌ مطوَّل) ليسا نصًّا. -/
theorem shahid_ghayr_nass : nassMin [true] = none ∧ nassMin (Bitat.bitat 8 0xC0 ++ Bitat.bitat 8 0x80) = none := by
  decide +kernel

end Nizam.IdaaTaghyir
