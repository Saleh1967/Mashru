import Nizam.ThunaiWahid

/-!
# الأداة `thunai`: ثنائيٌّ واحدٌ ← نصُّه وحكمُه وما يودِعه

`thunai <ملفّ>`: ثنائيٌّ في كلّ سطرٍ بالرمزين 0 و1 (بتّاتُ بايتات UTF-8، ثمانيةٌ لكلّ بايت: `Nizam.IdaaTaghyir.thunai`)؛ ولكلٍّ سطرٌ بحقوله مفصولةً بجدولة:
الثنائيّ، والنصُّ أو «-»، وحكمُ القانون، وحكمُ الإيداع، وعددُ ما يودِعه الثنائيُّ بالترخيص (`waqiaWahid`) على أصولٍ باسم الملفّ ورقم السطر.
والحسابُ `Nizam.ThunaiWahid.tafsir` و`waqiaWahid` بعينهما، لا حسابٌ آخر.

حدُّه: يقرأ ما كان 0 و1 وحدهما (غيرُه يُردّ بخروج 2 باسم سطره، ولا يُطبع شيءٌ قبله)؛ وما ليس بتّاتِ نصٍّ في UTF-8 يخرج بلا نصّ؛ والحكمُ حكمُ القانون الصوتيّ لا صحّةُ النحو (انظر رأس `Nizam/ThunaiWahid.lean`).
-/

open Nizam Nizam.ThunaiWahid Nizam.IdaaTaghyir

def kitabatKhalal : Dal.Khalal → String
  | .mayyita i => s!"ميتة:{i}" | .laTusal i => s!"لا_توصل:{i}" | .laHukm i => s!"لا_حكم:{i}" | .farigha => "فارغة"

def kitabatHukmNass : HukmNass → String
  | .laKhalaya .ghayrMaqrua => "لا_خلايا:غير_مقروء"
  | .laKhalaya (.khalalTarkib k) => "لا_خلايا:" ++ kitabatKhalal k
  | .hukm (.maqbul _) => "مقبول"
  | .hukm (.naqis _) => "ناقص"
  | .hukm (.mardud i _) => s!"مردود:{i}"

def kitabatZaman : IdaaNass.Zaman → String
  | .mada => "مضى" | .halAwMustaqbal => "حال_أو_مستقبل" | .mustaqbal => "مستقبل" | .laDhikr => "لا_ذكر"

def kitabatIdaa : IdaaNass.Hukm → String
  | .yudi q z _ => s!"يودِع:{match q with | .muthbat => "مثبت" | .manfi => "منفي"}:{kitabatZaman z}"
  | .laYudi s => "لا_يودِع:" ++ match s with
    | .amr => "أمر" | .nahy => "نهي" | .istifham => "استفهام" | .tanbih => "تنبيه" | .taliq => "تعليق" | .mardud => "مردود"
  | .laHukm => "لا_حكم"

/-- السطرُ ثنائيٌّ إن كان 0 و1 وحدهما (وغيرُ فارغ). -/
def qiraThunai (s : String) : Option (List Bool) :=
  if !s.isEmpty && s.toList.all fun c => c == '0' || c == '1' then some (s.toList.map (· == '1')) else none

/-- حقولُ السطر: الثنائيّ، والنصّ، وحكمُ القانون، وحكمُ الإيداع، وعددُ ما يودِعه. -/
def hukmSatr (masdar : String) (n : Nat) (s : String) (bs : List Bool) : String :=
  match tafsir bs with
  | .laNass => "\t".intercalate [s, "-", "لا_نص", "-", "0"]
  | .nass t k d =>
    "\t".intercalate [s, String.ofList t, kitabatHukmNass k, kitabatIdaa d,
      toString (waqiaWahid (T := Empty) (K := String) ⟨masdar, n⟩ bs).length]

def main (args : List String) : IO UInt32 := do
  match args with
  | [path] =>
    let nass ← IO.FS.readFile path
    let asatir := (nass.splitOn "\n").filter (!·.isEmpty)
    let mut m : Array (String × List Bool) := #[]
    for s in asatir do
      match qiraThunai s with
      | some bs => m := m.push (s, bs)
      | none =>
        IO.eprintln s!"thunai: سطرٌ ليس ثنائيًّا (٠ و١ وحدهما): {s.take 40}"
        return 2
    for ((s, bs), i) in m.toList.zipIdx do
      IO.println (hukmSatr path (i + 1) s bs)
    return 0
  | _ =>
    IO.eprintln "الاستعمال: thunai <ملفّ>"
    return 2
