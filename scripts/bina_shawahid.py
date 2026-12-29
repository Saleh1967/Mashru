"""يبني «شواهد مبرهنات المفرد والأوزان» (shawahid_mufrad.tsv) بايتًا، ومنه `Jisr/MufradShawahid.lean`: لكلّ مبرهنةٍ عامّةٍ في
`Jisr/TanahiMufrad.lean` و`Jisr/AwzanJami.lean` شاهدٌ منقولٌ بموضعه، وقضيّتُها عليه في Lean.

الطلب: قولُ المالك في الجلسة 2026-12-28 (00:07 بتوقيت عمّان): «ابحث عن شواهد لكل مبرهنة واودع الشاهد واختمه بتفويض من انا المالك».

النوع: «نقل» (النصُّ يقول الحكمَ أو مقدّمتَه)، أو «حدّ» (النصُّ يعطي قيمةَ معاملٍ في القضيّة وحدها: السبعة)، أو «دعوى» (النصُّ يدّعي
الاستقصاء، والمبرهنةُ تقول بمَ يثبت وبمَ يسقط)، أو «مثال» (لفظٌ مشهودٌ تُطبَّق عليه المبرهنة؛ وآخرُه في القضيّة مرسَلٌ أحيانًا كما في الأشكال).
ونصُّ السبعة في الكتاب عن بنات الثلاثة، وفي الألفيّة عن الاسم؛ واستعمالُه حدًّا لكلّ مرخَّصٍ تعيينُ البنّاء. والشاهدُ يوضح ولا يبرهن: سندُ
المبرهنة برهانُها، والشاهدُ الواحد لا يرفعها ولا يغني عنها.

التشغيل: python3 -I scripts/bina_shawahid.py <مجلّد المودَعات> [--lean]
"""
import hashlib, json, os, re, sys

JADHR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(JADHR, "scripts"))
import bina_awzan as B

QAC = "quranic-corpus-morphology-0.4.txt"
KT, AL, QT = B.KT, B.AL, B.QT
MILAFAT = ["Jisr/TanahiMufrad.lean", "Jisr/AwzanJami.lean"]
OUT = "shawahid_mufrad.tsv"

# الألفاظُ المشهودة: الاسمُ ← (المصدر، الموضع، النصّ). والخلايا في القضيّة.
KATABA = ("كَتَبَ", QAC, "2:187:28:1", "kataba")
DARABA = ("ضَرَبَ", QAC, "14:24:4:1", "Daraba")
SAKATA = ("سَكَتَ", QAC, "7:154:2:1", "sakata")
KATIB = ("كَاتِبٌ", QAC, "2:282:17:1", "kaAtibN")
QITMIR = ("قِطْمِيرٍ", QAC, "35:13:28:1", "qiTomiyrK")
JAMAL = ("جَمَلُ", QAC, "7:40:17:2", "jamalu")
RAJUL = ("رَجُلٌ", QAC, "2:282:60:2", "rajulN")
SABAA = ("سبعة أحرف", KT, "18480", "أكثر ما تبلغ بالزيادة سبعة أحرف وهي أقصى الغاية")
SABAA_A = ("سبعا عدا", AL, "1174", "وإن يزد فيه فما سبعا عدا")
JAWAZ = ("فما جاوز هذه الأمثلة", KT, "19154", "فما جاوز هذه الأمثلة فليس من كلام العرب")
LA_NALAM = ("إلا وقد ذكرناه", KT, "19331", "ولا نعلم أنه جاء شيء من الأسماء والوصف مزيدا وغير مزيد إلا وقد ذكرناه")
ASHARA = ("عشرة أحرف", KT, "18541", "وهي عشرة أحرف فالهمزة تزاد")
LAYSA = ("ليس في الأسماء والصفات", KT, "18640", "ليس في الأسماء والصفات فعل ولا يكون إلا في الفعل وليس في الكلام فعل")

F3 = "[.asl 0 0, .asl 1 0, .asl 2 0]"
FAIL = "[.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 1]"
KTB, DRB = "[8, 18, 26]", "[12, 15, 26]"
S5, W5, T5 = "sawabiqShahid", "awzanShahid", "lawahiqShahid"

# (المبرهنة، النوع، الشاهد، القضيّةُ وبرهانُها منها)
SHAWAHID = [
    ("mem_kull", "مثال", KATABA, "[32, 72, 104] ∈ kull 3 := (mem_kull 3 _).2 (by decide)"),
    ("tul_le_sum", "مثال", KATABA, "([32, 72, 104] : List Nat).length ≤ ([[32, 72, 104], [48, 60, 104]].map List.length).sum := tul_le_sum _ _ (by simp)"),
    ("tanahi_iff_hadd", "حدّ", SABAA, "∃ L : List (List Nat), ∀ l, (l.length ≤ 7 ∧ ∀ a ∈ l, a < 116) → l ∈ L := (tanahi_iff_hadd _ fun _ h => h.2).2 ⟨7, fun _ h => h.1⟩"),
    ("run_mukarrar", "مثال", KATABA, "run 1 (mukarrar [32, 72, 104] 5) = 1 := run_mukarrar _ (by decide) 5"),
    ("takrar_hudud", "مثال", DARABA, "Hudud (mukarrar [48, 60, 104] 3) := takrar_hudud _ (by decide) (by decide) (by decide) 2"),
    ("mukarrar_tul", "مثال", KATABA, "(mukarrar [32, 72, 104] 4).length = 12 := mukarrar_tul _ 4"),
    ("kataba_takrar", "مثال", KATABA, "Hudud (mukarrar [32, 72, 104] 3) := kataba_takrar 2"),
    ("murakhkhas_ghayr_mutanahi", "حدّ", SABAA, "¬ ∀ l, TanahiMufrad.Murakhkhas l → l ∈ murakhkhasHatta 7 := fun h => murakhkhas_ghayr_mutanahi ⟨_, h⟩"),
    ("halat_97", "مثال", KATIB, "run 0 [32, 11, 74, 105] < 97 := halat_97 _"),
    ("mem_murakhkhasHatta", "مثال", KATIB, "[32, 11, 74, 105] ∈ murakhkhasHatta 7 := (mem_murakhkhasHatta 7 _).2 ⟨⟨by decide, by decide⟩, by decide⟩"),
    ("ala_run", "مثال", KATABA, "ala.run 0 [32, 72, 104] = run 0 [32, 72, 104] := ala_run _ 0"),
    ("adad_ala", "حدّ", SABAA, "Jisr.Intrubiya.lenCount ala ((List.finRange 116).map fun a => Nabt.Law.toSlge a.val) 7 0 = Jisr.Intrubiya.lenCount (Nabt.Law.machine false) Nabt.Law.alphabet 7 0 := adad_ala 7 0 (by decide)"),
    ("tabdil_116", "مثال", KATABA, "32 ∈ (List.finRange 116).map fun a => Nabt.Law.toSlge a.val := tabdil_116.mem_iff.2 (by simp)"),
    ("adad_tul", "حدّ", SABAA, "((Jisr.Intrubiya.exactWords (List.range 116) 7).filter fun l => Fwaqf (run 0 l)).length = Jisr.Intrubiya.lawCount false 7 := adad_tul 7"),
    ("adad_hatta", "حدّ", SABAA, "(murakhkhasHatta 7).length = ((List.range 8).map (Jisr.Intrubiya.lawCount false)).sum := adad_hatta 7"),
    ("adad_sabaa", "حدّ", SABAA_A, "(murakhkhasHatta 7).length = 131601964847472 := adad_sabaa.2"),
    ("mem_judhur", "مثال", KATABA, f"{KTB} ∈ judhur 3 := (mem_judhur 3 _).2 (by decide)"),
    ("mem_tawlid", "مثال", DARABA, f"[48, 60, 104] ∈ tawlid {S5} {W5} 3 {T5} := (mem_tawlid ..).2 ⟨[], by decide, {F3}, by decide, {DRB}, (mem_judhur 3 _).2 (by decide), [], by decide, rfl⟩"),
    ("adad_tawlid", "مثال", DARABA, f"(tawlid [[]] [{F3}] 3 [[]]).length = 24389 := (adad_tawlid ..).trans (by decide)"),
    ("kalima_majal", "مثال", KATIB, f"∀ a ∈ kalima [] {FAIL} {KTB} [], a < 116 := kalima_majal _ _ _ _ (by simp) (by simp) (by decide)"),
    ("aslMin_imla", "مثال", KATIB, f"aslMin 1 {FAIL} [32, 11, 74, 105] = 18 := aslMin_imla {KTB} 1 {FAIL} ⟨2, by decide⟩"),
    ("jidhrMin_imla", "مثال", DARABA, f"jidhrMin 3 {F3} [48, 60, 104] = {DRB} := jidhrMin_imla 3 {F3} (awzanShahid_tamm _ (by decide)) {DRB} rfl"),
    ("istirja_iff", "مثال", DARABA, f"([], {F3}, {DRB}, []) ∈ istirja {S5} {W5} 3 {T5} [48, 60, 104] := (istirja_iff _ _ 3 _ awzanShahid_tamm ..).2 ⟨by decide, by decide, (mem_judhur 3 _).2 (by decide), by decide, rfl⟩"),
    ("muwallad_iff", "مثال", SAKATA, f"[80, 32, 72] ∈ tawlid {S5} {W5} 3 {T5} := (muwallad_iff _ _ 3 _ awzanShahid_tamm _).2 (by decide +kernel)"),
    ("tatabbu", "مثال", KATIB, f"(nasab [] {FAIL} []).map (qimaNasab {KTB}) = [32, 11, 74, 105] := tatabbu [] {FAIL} {KTB} []"),
    ("khanat_adad", "مثال", KATIB, "(khanat 3).length = 128 := khanat_adad 3"),
    ("mem_khanat", "مثال", KATIB, "Khana.asl 2 1 ∈ khanat 3 := (mem_khanat 3 _).2 (by rintro i h ⟨⟩; decide)"),
    ("mem_anmat", "مثال", KATIB, f"{FAIL} ∈ anmat 3 7 := (mem_anmat 3 7 _).2 ⟨by decide, by intro i h hm; simp at hm; omega⟩"),
    ("adad_anmat", "حدّ", SABAA, "(anmat 3 7).length = 567382630219905 := (adad_anmat 3 7).trans (by decide +kernel)"),
    ("ghilaf", "مثال", DARABA, f"∀ x ∈ tawlid [[]] [{F3}] 3 [[]], x ∈ tawlid [[]] (anmat 3 7) 3 [[]] := ghilaf _ _ 3 7 _ (by intro w hw; simp at hw; subst hw; exact ⟨by decide, by intro i h hm; simp at hm; omega⟩)"),
    ("thabat_iff", "دعوى", LA_NALAM, f"¬ ∀ x, x ∈ [[48, 60, 104], [32, 11, 74, 105]] → x ∈ tawlid {S5} {W5} 3 {T5} := fun h => (thabat_iff {S5} {W5} 3 {T5} awzanShahid_tamm _).1 h ⟨[32, 11, 74, 105], by simp, by decide +kernel⟩"),
    ("lawasiq_muntahiya", "نقل", ASHARA, "(lawasiq 2).length = 1641 := (lawasiq_muntahiya 2).2.trans (by decide)"),
    ("jami_mufrad", "مثال", DARABA, f"[48, 60, 104] ∈ mufradat {S5} {W5} 3 {T5} := ((jami_mufrad _ _ 3 _ awzanShahid_tamm (by decide) (by decide)).1 _).2 ⟨⟨by decide, by decide⟩, by decide +kernel⟩"),
    ("qisma", "مثال", KATABA, "Mustamal [[32, 72, 104]] [32, 72, 104] ∨ Muhmal [[32, 72, 104]] [32, 72, 104] := (qisma _ _ ⟨by decide, by decide⟩).2"),
    ("adad_ihmal", "حدّ", SABAA, "((murakhkhasHatta 7).filter fun x => decide (x ∈ [[32, 72, 104]])).length + ((murakhkhasHatta 7).filter fun x => !decide (x ∈ [[32, 72, 104]])).length = (murakhkhasHatta 7).length := adad_ihmal _ 7"),
    ("ihmal_yanqus", "مثال", SAKATA, "Muhmal [[32, 72, 104]] [80, 32, 72] := ihmal_yanqus _ [[32, 72, 104], [48, 60, 104]] (by simp) _ ⟨⟨by decide, by decide⟩, by decide⟩"),
    ("muhmal_abadan", "مثال", KATABA, "∃ x, Muhmal [[32, 72, 104], [48, 60, 104]] x := muhmal_abadan _"),
    ("ihmal_nisbi", "مثال", SAKATA, "Mustamal [[80, 32, 72], [32, 72, 104]] [80, 32, 72] := ihmal_nisbi [[32, 72, 104]] _ ⟨⟨by decide, by decide⟩, by decide⟩"),
    ("ihmal_mutlaq_iff", "مثال", SAKATA, "¬ ∀ x, Muhmal [[32, 72, 104]] x → ¬ (x = [32, 72, 104] ∨ x = [80, 32, 72]) := fun h => h [80, 32, 72] ⟨⟨by decide, by decide⟩, by decide⟩ (Or.inr rfl)"),
    ("awzanShahid_tamm", "مثال", KATABA, f"Tamm 3 {F3} := awzanShahid_tamm _ (by decide)"),
    ("shahid_mufrad", "مثال", KATABA, f"istirja {S5} {W5} 3 {T5} [32, 72, 104] = [([], {F3}, {KTB}, [])] := shahid_mufrad.2.2.1"),
    # الأوزان
    ("shaklKull_mem", "مثال", JAMAL, "∃ s ∈ jadwal, s.usul = 3 ∧ biakhir 3 s.wazn = [.asl 0 0, .asl 1 0, .asl 2 3] := shaklKull_mem 3 [[.asl 0 0, .asl 1 0, .asl 2 3]] [3] (by decide) _ (by simp)"),
    ("sulb_min_jadwal", "مثال", RAJUL, "∃ s ∈ jadwal, s.usul = 3 ∧ biakhir 3 s.wazn = [.asl 0 0, .asl 1 1, .asl 2 3] := sulb_min_jadwal.2 3 (by decide) _ (by decide +kernel)"),
    ("tammB_iff", "مثال", KATIB, f"Tamm 3 {FAIL} := (tammB_iff 3 _).1 (by decide)"),
    ("awzan_salima", "نقل", SABAA, f"salimB 3 {FAIL} = true := awzan_salima 3 (by decide) _ (by decide +kernel)"),
    ("awzan_tamm", "مثال", QITMIR, "Tamm 4 [.asl 0 2, .asl 1 3, .asl 2 2, .zaid 11 3, .asl 3 2] := awzan_tamm (by decide) _ (by decide +kernel)"),
    ("awzan_fi_ghilaf", "مثال", QITMIR, "[.asl 0 2, .asl 1 3, .asl 2 2, .zaid 11 3, .asl 3 2] ∈ anmat 4 7 := awzan_fi_ghilaf (by decide) _ (by decide +kernel)"),
    ("lawahiq_majal", "مثال", ("ون في الزيدون", QT, "82", "وجمع المذكر السالم كالزيدون فيرفع بالواو"), "∀ a ∈ [115, 56], a < 116 := lawahiq_majal _ (by decide +kernel)"),
    ("adad_awzan", "مثال", JAMAL, "jadwal.length = 682 := adad_awzan.1"),
    ("adad_mushtaqqat", "مثال", QITMIR, "[3, 4, 5].map (fun k => (tawlid [[]] (awzan k) k lawahiqKhalaya).length) = [3695811504, 22655624992, 56856905028] := adad_mushtaqqat"),
    ("istirja_awzan", "مثال", QITMIR, "([], [.asl 0 2, .asl 1 3, .asl 2 2, .zaid 11 3, .asl 3 2], [7, 16, 27, 15], []) ∈ istirja [[]] (awzan 4) 4 lawahiqKhalaya [30, 67, 110, 47, 62] := (istirja_awzan (by decide) ..).2 ⟨by decide +kernel, (mem_judhur 4 _).2 (by decide), by simp [lawahiqKhalaya], rfl⟩"),
    ("jami_awzan", "مثال", QITMIR, "[30, 67, 110, 47, 62] ∈ mufradat [[]] (awzan 4) 4 lawahiqKhalaya := (jami_awzan (by decide) _).2 ⟨⟨by decide, by decide⟩, List.ne_nil_of_mem ((istirja_awzan (by decide) _ [7, 16, 27, 15] [] [.asl 0 2, .asl 1 3, .asl 2 2, .zaid 11 3, .asl 3 2]).2 ⟨by decide +kernel, (mem_judhur 4 _).2 (by decide), by simp [lawahiqKhalaya], rfl⟩)⟩"),
    ("tuwafiq_imla", "مثال", KATIB, f"tuwafiq {FAIL} [32, 11, 74, 105] = true := tuwafiq_imla {KTB} {FAIL}"),
    ("wahid_awzan", "مثال", RAJUL, "wahidB 3 sulb3_0 sulb3_1 = true := wahid_awzan 3 (by decide) _ (by simp [qita, sulbQ3]) _ (by simp [qita, sulbQ3])"),
    ("ashkal_tamm", "مثال", JAMAL, "tammB 3 [.asl 0 0, .asl 1 0, .asl 2 3] = true := ashkal_tamm 3 (by decide) _ (by decide +kernel)"),
    ("hadhf_yusqit", "مثال", DARABA, "[48, 60, 107] ∉ tawlid [[]] ((ashkal 3).filter fun w' => decide (w' ≠ [.asl 0 0, .asl 1 0, .asl 2 3])) 3 [[]] := (hadhf_yusqit (by decide) [.asl 0 0, .asl 1 0, .asl 2 3] (by decide +kernel)).2"),
    ("kifaya_iff", "مثال", QITMIR, "∀ x, x = [30, 67, 110, 47, 62] → x ∈ tawlid [[]] (awzan 4) 4 lawahiqKhalaya := (kifaya_iff (by decide) _).2 (by rintro ⟨_, rfl, h⟩; exact List.ne_nil_of_mem ((istirja_awzan (by decide) _ [7, 16, 27, 15] [] [.asl 0 2, .asl 1 3, .asl 2 2, .zaid 11 3, .asl 3 2]).2 ⟨by decide +kernel, (mem_judhur 4 _).2 (by decide), by simp [lawahiqKhalaya], rfl⟩) h)"),
    ("mutadarrija", "مثال", KATIB, f"_root_.Qaida.Mutadarrija (qaidaOf {FAIL} {KTB} []) rutba := mutadarrija _ _ _"),
    ("murakhkhas_iff", "مثال", KATIB, f"_root_.Qaida.Murakhkhas (qaidaOf {FAIL} {KTB} []) (Asl 3) (.mufrad [32, 11, 74, 105]) := (murakhkhas_iff 3 {FAIL} {KTB} []).2 ⟨by decide +kernel, (mem_judhur 3 _).2 (by decide), by simp [lawahiqKhalaya], by decide, by decide⟩"),
    ("murakhkhas_mufrad_iff", "مثال", KATIB, f"[32, 11, 74, 105] ∈ mufradat [[]] (awzan 3) 3 lawahiqKhalaya := (murakhkhas_mufrad_iff 3 _).2 ⟨{FAIL}, {KTB}, [], rfl, (murakhkhas_iff 3 {FAIL} {KTB} []).2 ⟨by decide +kernel, (mem_judhur 3 _).2 (by decide), by simp [lawahiqKhalaya], by decide, by decide⟩⟩"),
    ("mujarrad_ashara", "نقل", LAYSA, "[Khana.asl 0 2, .asl 1 1, .asl 2 1] ∉ (jadwalQ.flatMap fun q => q.filter (·.bab == 0)).map (·.wazn) := fun h => (mujarrad_ashara 2 (by decide) 1 (by decide)).1 h (Or.inl ⟨rfl, rfl⟩)"),
    ("kull_murakhkhas", "مثال", DARABA, "Fwaqf (run 0 [48, 60, 104]) = true := kull_murakhkhas ⟨459, 20, 3, 3, [.asl 0 0, .asl 1 0, .asl 2 0]⟩ (List.mem_flatten.2 ⟨qita7, by simp [jadwalQ], by decide⟩)"),
    ("shahid_katiban", "مثال", ("ان في الزيدان", QT, "82", "والمثنى كالزيدان فيرفع بالألف"), "([], [.asl 0 0, .zaid 2 3, .asl 1 2, .asl 2 0], [8, 18, 26], [11, 58]) ∈ istirja [[]] (awzan 3) 3 lawahiqKhalaya [32, 11, 74, 104, 11, 58] := shahid_katiban.1"),
]


# أمثلةٌ قضيّتُها في جذر الشاهد أو وزنه لا في خلاياه؛ وما سواها من ألفاظ القرآن يُفحص أنّ خلاياه في قضيّته
BILA_LAFZ = {"mem_judhur", "kalima_majal", "adad_mushtaqqat", "mutadarrija"}


def asma():
    """المبرهناتُ العامّة في الملفّين، بترتيبها."""
    o = []
    for m in MILAFAT:
        o += re.findall(r"^theorem (\S+)", open(os.path.join(JADHR, m), encoding="utf-8").read(), re.M)
    return o


def fahs(d):
    khata = []
    a, b = asma(), [x[0] for x in SHAWAHID]
    if sorted(a) != sorted(b):
        khata.append(f"مبرهناتٌ بلا شاهد {sorted(set(a) - set(b))}، وشواهدُ بلا مبرهنة {sorted(set(b) - set(a))}")
    nusus = {}
    for n, naw, (lafz, m, mawdi, nass), q in SHAWAHID:
        p = os.path.join(d, m)
        if not os.path.exists(p):
            khata.append(f"{n}: المصدر {m} غائب")
            continue
        if m not in nusus:
            nusus[m] = open(p, encoding="utf-8").read().split("\n")
        L = nusus[m]
        if m == QAC:
            import qiyas_awzan as Q
            kh = Q.khalaya(nass)[:-1]
            if naw == "مثال" and "[" + ", ".join(str(4 * c + h) for c, h in kh) + ", " not in q and re.search(r"\[\d+, \d+", q) and n not in BILA_LAFZ:
                khata.append(f"{n}: القضيّةُ ليس فيها خلايا «{lafz}»")
            if f"({mawdi})\t{nass}\t" not in "\n".join(L[56:]):
                khata.append(f"{n}: {mawdi} ليس فيه {nass}")
        else:
            s = int(mawdi)
            t = B.haykal(re.sub(r"\s+", " ", re.sub(r"PageV\d+P\d+|ms\d+|\.\.\.", "", " ".join(re.sub(r"^(~~|# )", "", x) for x in L[s - 1:s + 3]))))
            if B.haykal(nass) not in t:
                khata.append(f"{n}: س{mawdi} ليس فيه «{nass}»")
    return khata


def tsv():
    return "\n".join(["raqm\tmubarhana\tnaw\tshahid\tmasdar\tmawdi\tnass\tqadiyya"] +
                     [f"{i}\t{n}\t{w}\t{l}\t{m}\t{p}\t{x}\t{q}" for i, (n, w, (l, m, p, x), q) in enumerate(SHAWAHID, 1)]) + "\n"


def lean():
    b = hashlib.sha256(tsv().encode()).hexdigest()
    o = [f'''/-
  Jisr/MufradShawahid.lean — مولَّدٌ بـ `python3 -I scripts/bina_shawahid.py <مجلّد المودَعات> --lean` من «شواهد مبرهنات المفرد والأوزان»
  (shawahid_mufrad.tsv، {b}). لا يُحرَّر يدويًّا.
  لكلّ مبرهنةٍ شاهدُها المنقول وقضيّتُها عليه يفحصها البناء. والشاهدُ مثالٌ لا برهان.
-/
import Jisr.AwzanJami

set_option autoImplicit false

namespace Jisr.MufradShawahid

open Jisr Jisr.TanahiMufrad Jisr.AwzanJami
open SLGE.Law (Fwaqf run)

/-- بصمةُ الجدول المودَع. -/
def basma : String := "{b}"
''']
    for i, (n, w, (l, m, p, x), q) in enumerate(SHAWAHID, 1):
        o.append(f"/-- {i}. `{n}` ({w}): {m} {p}: {x}. -/\nexample : {q}\n")
    o.append("end Jisr.MufradShawahid\n")
    return "\n".join(o)


def main(a):
    if not a or a[0].startswith("-") or a[1:] not in ([], ["--lean"]):
        print(__doc__, file=sys.stderr)
        return 2
    if a[1:] == ["--lean"]:
        sys.stdout.write(lean())
        return 0
    khata = fahs(a[0])
    for k in khata:
        print("مرفوض:", k, file=sys.stderr)
    if khata:
        return 1
    b = tsv().encode()
    for q in json.load(open(os.path.join(JADHR, "mudaat", "sijill.json"), encoding="utf-8"))["sijill"]:
        if q["milaf"] == OUT and q["hala"] == "مختوم" and q["sha256"] != hashlib.sha256(b).hexdigest():
            print("مرفوض: بصمةُ المبنيّ غيرُ المختومة", file=sys.stderr)
            return 1
    open(os.path.join(a[0], OUT), "wb").write(b)
    print(f"{OUT}: {len(SHAWAHID)} شاهدًا لـ{len(asma())} مبرهنة، {hashlib.sha256(b).hexdigest()}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
