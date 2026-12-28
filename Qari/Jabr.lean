import Nizam.JabrTadriji
import Jisr.MabniJabr

/-!
# أداةُ الجبر التدريجيّ (`jabr`)

تطبع ترخيصَ سلّم SLGE في `Nizam/JabrTadriji.lean` على كلّ طبقة، ليقابله `tahaqquq/test_jabr.py` بتوقّعاتٍ يدويّة.

- `jabr --khalaya <كلمة>...`: كلُّ كلمةٍ خلاياها أعدادًا عشريّةً مفصولةً بفاصلة (أربعةُ أضعاف الحامل والحالة). لكلّ كلمةٍ سطر:
  `kalima⇥i⇥الخلايا⇥مقاطعُها⇥ترخيصُ الخانات⇥ترخيصُ المقاطع⇥ترخيصُ الكلمة`؛ وإن لم يقطّعها `Dal.qatta`:
  `kalima⇥i⇥الخلايا⇥laTaqti`. ثمّ سطرُ الجملة `jumla⇥ترخيصُها`؛ وإن فيها كلمةٌ بلا تقطيعٍ فلا تُبنى وحدةً، وسطرُها
  `jumla⇥لا حكم⇥kalimaBilaTaqti`.
- `jabr --lasq <L> <a> <b> <حد>...`: لصقُ الشاهد ‎[a، b)‎ بحدود الطبقة (والصفرُ وL حدّان أبدًا): `lasq⇥يسارُه⇥يمينُه`؛
  ولا يُقبل إلّا a ≤ b ≤ L، وهو فرضُ مبرهنات اللصق.
- `jabr --mabni <لفظ> <واقعة>... [--iqtirah <صنف> [<علامة>]]`: الجبرُ المرخَّص المتدرّج لتوليد المبنيّ (`Jisr/MabniJabr.lean`) على
  تحليلٍ يُعطى: الوقائعُ `fia:<harf|ismMutamakkin|ghayrMutamakkin|zarfQablBad>`، `qalib:<madi|amr|mudari>`،
  `lahiqa:<bila|wawJamaa|damirRafMutaharrik|niswa|tawkidMubashir|alifIthnayn|yaMukhataba>`، `bunya:<sahih|mutall>`،
  `mawqi:<nidaMufradMarifa|ismLaNafiya|qatIdafa>`. المخرج: `wad⇥<لفظ>⇥<علاماتُ وضعه المعجميّ أو ->`، ثمّ لكلّ ادّعاءٍ قبله
  الفاحص `maqbul⇥<القضيّة>⇥<سلسلتُه>`، ثمّ `hukm⇥<murab|mabni|laHukm>⇥<نوعُ البناء أو ->⇥<العلاماتُ المرخَّصة أو ->`، وبالاقتراح
  `iqtirah⇥<صنف>⇥<علامة أو ->⇥<مرخَّص|ممتنع|لا حكم>`. والموضعُ ووضعُ السطح وتحقيقُ العلامة ثابتةٌ هنا (بلا عامل، وصل، ظاهرة)،
  ولا يقرؤها الحكم (`hukm_mawdi`، `hukm_wad`، `hukm_tahqiq`).
- الاستعمالُ الخاطئ (وسيطٌ ليس عددًا، أو شاهدٌ خارج الطبقة، أو واقعةٌ أو صنفٌ أو علامةٌ لا تُعرف) يخرج 2 بلا سطرٍ في المخرج:
  تُقرأ الوسائطُ كلُّها قبل أيّ طباعة.
-/

open Nizam.Phi
open Nizam.JabrTadriji

def ismK3 : K3 → String
  | .P => "مرخَّص"
  | .N => "ممتنع"
  | .U => "لا حكم"

def qiraAdad (s : String) : Option (List Nat) :=
  (s.splitOn ",").mapM String.toNat?

def maqtaNass (x : SLGE.Syl) : String := s!"({x.1},{x.2.1},{x.2.2.1},{x.2.2.2})"

def kalimaSatr (i : Nat) (l : List Nat) : IO (Option (List SLGE.Syl)) := do
  let kh := ",".intercalate (l.map toString)
  match Dal.qatta l with
  | none =>
    IO.println s!"kalima\t{i}\t{kh}\tlaTaqti"
    return none
  | some w =>
    let r1 := " ".intercalate (l.map fun a => ismK3 (rukhsa slge 1 ((a / 4, a % 4) : Nat × Nat)))
    let r2 := " ".intercalate (w.map fun x => ismK3 (rukhsa slge 2 x))
    let ms := " ".intercalate (w.map maqtaNass)
    IO.println s!"kalima\t{i}\t{kh}\t{ms}\t{r1}\t{r2}\t{ismK3 (rukhsa slge 3 w)}"
    return some w

/-! ## المبنيّ -/

open Jisr.MabniJabr in
def qiraaQawl (s : String) : Option Qawl :=
  match s with
  | "fia:harf" => some (.fia .harf)
  | "fia:ismMutamakkin" => some (.fia .ismMutamakkin)
  | "fia:ghayrMutamakkin" => some (.fia .ghayrMutamakkin)
  | "fia:zarfQablBad" => some (.fia .zarfQablBad)
  | "qalib:madi" => some (.qalib .madi)
  | "qalib:amr" => some (.qalib .amr)
  | "qalib:mudari" => some (.qalib .mudari)
  | "lahiqa:bila" => some (.lahiqa .bila)
  | "lahiqa:wawJamaa" => some (.lahiqa .wawJamaa)
  | "lahiqa:damirRafMutaharrik" => some (.lahiqa .damirRafMutaharrik)
  | "lahiqa:niswa" => some (.lahiqa .niswa)
  | "lahiqa:tawkidMubashir" => some (.lahiqa .tawkidMubashir)
  | "lahiqa:alifIthnayn" => some (.lahiqa .alifIthnayn)
  | "lahiqa:yaMukhataba" => some (.lahiqa .yaMukhataba)
  | "bunya:sahih" => some (.bunya .sahih)
  | "bunya:mutall" => some (.bunya .mutall)
  | "mawqi:nidaMufradMarifa" => some (.mawqi .nidaMufradMarifa)
  | "mawqi:ismLaNafiya" => some (.mawqi .ismLaNafiya)
  | "mawqi:qatIdafa" => some (.mawqi .qatIdafa)
  | _ => none

def alamaNass : Jisr.MajariKalim.Alama → String
  | .damma => "damma" | .fatha => "fatha" | .kasra => "kasra" | .sukun => "sukun" | .alif => "alif"
  | .waw => "waw" | .ya => "ya" | .thubutNun => "thubutNun" | .hadhfNun => "hadhfNun" | .hadhfAkhir => "hadhfAkhir"

def qiraaAlama (s : String) : Option Jisr.MajariKalim.Alama :=
  [Jisr.MajariKalim.Alama.damma, .fatha, .kasra, .sukun, .alif, .waw, .ya, .thubutNun, .hadhfNun, .hadhfAkhir].find?
    fun a => alamaNass a == s

open Jisr.MabniJabr in
def sinfNass : Sinf → String
  | .murab => "murab" | .mabni => "mabni" | .laHukm => "laHukm"

open Jisr.MabniJabr in
def qiraaSinf (s : String) : Option Sinf :=
  [Sinf.murab, .mabni, .laHukm].find? fun x => sinfNass x == s

open Jisr.MabniJabr in
def nawNass : NawBina → String
  | .mujami => "mujami" | .sigha => "sigha" | .ittisal => "ittisal" | .tarkibi => "tarkibi"

open Jisr.MabniJabr in
def qawlNass : Qawl → String
  | .fia .harf => "fia:harf" | .fia .ismMutamakkin => "fia:ismMutamakkin"
  | .fia .ghayrMutamakkin => "fia:ghayrMutamakkin" | .fia .zarfQablBad => "fia:zarfQablBad"
  | .qalib .madi => "qalib:madi" | .qalib .amr => "qalib:amr" | .qalib .mudari => "qalib:mudari"
  | .lahiqa .bila => "lahiqa:bila" | .lahiqa .wawJamaa => "lahiqa:wawJamaa"
  | .lahiqa .damirRafMutaharrik => "lahiqa:damirRafMutaharrik" | .lahiqa .niswa => "lahiqa:niswa"
  | .lahiqa .tawkidMubashir => "lahiqa:tawkidMubashir" | .lahiqa .alifIthnayn => "lahiqa:alifIthnayn"
  | .lahiqa .yaMukhataba => "lahiqa:yaMukhataba"
  | .bunya .sahih => "bunya:sahih" | .bunya .mutall => "bunya:mutall"
  | .mawqi .nidaMufradMarifa => "mawqi:nidaMufradMarifa" | .mawqi .ismLaNafiya => "mawqi:ismLaNafiya"
  | .mawqi .qatIdafa => "mawqi:qatIdafa"
  | .wadMujami a => s!"wad:{alamaNass a}"
  | .murabAsl => "murabAsl"
  | .bina n none => s!"bina:{nawNass n}:-"
  | .bina n (some a) => s!"bina:{nawNass n}:{alamaNass a}"

open Jisr.MabniJabr in
def khatwaNass : Qaida.KhatwaM Qawl → String
  | .asl p => s!"asl({qawlNass p})"
  | .qanun r => s!"qanun({r.ism})"

def alamatNass (l : List Jisr.MajariKalim.Alama) : String :=
  if l.isEmpty then "-" else " ".intercalate (l.map alamaNass)

open Jisr.MabniJabr in
def mabniMain (lafz : String) (haqaiq : List String) (iq : List String) : IO UInt32 := do
  -- تُقرأ الوسائطُ كلُّها قبل أيّ طباعة.
  match haqaiq.mapM qiraaQawl with
  | none =>
    IO.eprintln s!"واقعةٌ لا تُعرف: {" ".intercalate (haqaiq.filter fun s => (qiraaQawl s).isNone)}"
    return 2
  | some hs =>
    let iqt : Option (Option Iqtirah) :=
      match iq with
      | [] => some none
      | [s] => (qiraaSinf s).map fun x => some ⟨x, none⟩
      | [s, a] => match qiraaSinf s, qiraaAlama a with
        | some x, some y => some (some ⟨x, some y⟩)
        | _, _ => none
      | _ => none
    match iqt with
    | none =>
      IO.eprintln s!"اقتراحٌ لا يُعرف: {" ".intercalate iq}"
      return 2
    | some iqt =>
      let t := tahlil lafz hs
      IO.println s!"wad\t{lafz}\t{alamatNass (wadOf lafz)}"
      for c in maqbula t do
        IO.println s!"maqbul\t{qawlNass c.qawl}\t{" ".intercalate (c.silsila.map khatwaNass)}"
      let h := hukm t
      let naw := match h.naw with | some n => nawNass n | none => "-"
      IO.println s!"hukm\t{sinfNass h.sinf}\t{naw}\t{alamatNass h.alamat}"
      if let some q := iqt then
        let a := match q.alama with | some a => alamaNass a | none => "-"
        IO.println s!"iqtirah\t{sinfNass q.sinf}\t{a}\t{ismK3 (hukmIqtirah t q)}"
      return 0

def main (args : List String) : IO UInt32 := do
  match args with
  | "--mabni" :: lafz :: rest =>
    let haqaiq := rest.takeWhile (· != "--iqtirah")
    let iq := (rest.dropWhile (· != "--iqtirah")).drop 1
    if rest.contains "--iqtirah" ∧ iq.isEmpty then
      IO.eprintln "الاستعمال: jabr --mabni <لفظ> <واقعة>... [--iqtirah <صنف> [<علامة>]]"
      return 2
    mabniMain lafz haqaiq iq
  | "--khalaya" :: ws =>
    if ws.isEmpty then
      IO.eprintln "الاستعمال: jabr --khalaya <خلايا الكلمة مفصولةً بفاصلة>..."
      return 2
    -- تُقرأ الوسائطُ كلُّها قبل أيّ طباعة: لا يخرج سطرٌ لكلمةٍ ثمّ يُردّ ما بعدها.
    match ws.mapM qiraAdad with
    | none =>
      IO.eprintln s!"خلايا ليست أعدادًا: {" ".intercalate (ws.filter fun s => (qiraAdad s).isNone)}"
      return 2
    | some ls =>
      let mut kalimat : List (Option (List SLGE.Syl)) := []
      let mut i := 1
      for l in ls do
        let r ← kalimaSatr i l
        kalimat := kalimat ++ [r]
        i := i + 1
      match kalimat.mapM id with
      | some s => IO.println s!"jumla\t{ismK3 (rukhsa slge 4 s)}"
      | none => IO.println s!"jumla\t{ismK3 .U}\tkalimaBilaTaqti"
      return 0
  | "--lasq" :: L :: a :: b :: hs =>
    match L.toNat?, a.toNat?, b.toNat?, hs.mapM String.toNat? with
    | some L, some a, some b, some hs =>
      -- مبرهناتُ اللصق (`yamin_le`، `yamin_hadd`، `lasq_galois`) على شاهدٍ في الطبقة: a ≤ b ≤ L.
      if a ≤ b ∧ b ≤ L then
        let H : Nat → Bool := fun h => hs.contains h
        IO.println s!"lasq\t{yasar H a}\t{yamin H L b}"
        return 0
      else
        IO.eprintln s!"الشاهدُ ليس في الطبقة: يلزم a ≤ b ≤ L (a = {a}، b = {b}، L = {L})"
        return 2
    | _, _, _, _ =>
      IO.eprintln "الاستعمال: jabr --lasq <L> <a> <b> <حد>..."
      return 2
  | _ =>
    IO.eprintln "الاستعمال: jabr --khalaya <كلمة>... | jabr --lasq <L> <a> <b> <حد>... | jabr --mabni <لفظ> <واقعة>... [--iqtirah <صنف> [<علامة>]]"
    return 2
