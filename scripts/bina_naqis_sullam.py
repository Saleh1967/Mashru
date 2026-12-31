"""سلّمُ المرفق الخماسيّ على «المفهوم الناقص»: من الجدول المنقول إلى `Nizam/NaqisSullam.lean`.

سندُه طلبُ المالك في الجلسة (2026-12-31، 11:06 بتوقيت عمّان؛ لفظُه من ملخّص الجلسة بعد ضغطها) ومعه مرفقٌ «نبت • ما قبل وعلاقته بما بعد»
(`SLGE_Matrices_AR.html`، خارج المستودع وغيرُ مودَع). المُدخَلُ منه ما في `<script id="store">`: الذرّاتُ الخمسُ والثلاثون (`words`) والحيّةُ منها (`start`)
وصيغُ المراحل مسطَّحةً مسارات (`formula`) وعناوينُها (`labels`). ويُنقل إلى `tahaqquq/naqis_sullam.tsv` ببصمة المرفق (sha256) ثمّ يولَّد منه ملفُّ Lean؛
ولا يُحرَّر `Nizam/NaqisSullam.lean` يدويًّا.

والتوقّعاتُ في Lean تُحسب هنا **بتعريف المرفق** (الباقي من كلّ مسارٍ بعد طرح الحيّ ثمّ حذفُ ما يحوي أصغرَ منه) لا بـ`baqi`؛
فيتحقّق Lean أنّ `baqi` يعطي ما يعطيه تعريفُ المرفق على هذه الصيغ (والمبرهنةُ العامّة `mem_baqi_masarat` تصل بينهما لكلّ صيغة).

التشغيل: python3 -I scripts/bina_naqis_sullam.py [--murfaq <SLGE_Matrices_AR.html>] [--check]
  بلا وسيط: يولّد Nizam/NaqisSullam.lean من tahaqquq/naqis_sullam.tsv.
  --murfaq: يعيد استخراج الجدول من المرفق أوّلًا (ويكتبه ببصمته).
  --check: لا يكتب؛ يخرج 1 إن اختلف الملفُّ عن المولَّد.
"""
import hashlib
import json
import os
import re
import sys

JADHR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
JADWAL = os.path.join(JADHR, "tahaqquq", "naqis_sullam.tsv")
LEAN = os.path.join(JADHR, "Nizam", "NaqisSullam.lean")

# الأحوال: (الاسم، الذرّاتُ المسحوبة، المضافة، المحجوبة). وهي لقطاتُ المرفق الخمس ومعها حالٌ سادسة منّي (محجوبة).
AHWAL = [
    ("nafs", (), (), ()),
    ("token1", ("token1",), (), ()),
    ("sensor", ("sensor",), (), ()),
    ("proof", ("proof",), (), ()),
    ("token1_wa_direct", ("token1",), ("direct",), ()),
    ("token1_mahjub", ("token1",), (), ("token1",)),
]


def istikhraj(html):
    """الجدولُ من المرفق: محتوى `<script type="application/json" id="store">`."""
    m = re.search(rb'<script type="application/json" id="store">(.*?)</script>', html, re.S)
    if not m:
        raise SystemExit("bina_naqis_sullam: لا <script id=store> في المرفق")
    return json.loads(m.group(1).decode("utf-8"))


def kitaba_jadwal(store, basma):
    for k in ("words", "start", "formula", "labels"):
        if k not in store:
            raise SystemExit(f"bina_naqis_sullam: ينقص المرفقَ الحقل {k}")
    kam = ["# نصُّ المرفق «نبت • ما قبل وعلاقته بما بعد» (SLGE_Matrices_AR.html)، منقولٌ من <script id=store> بـ scripts/bina_naqis_sullam.py؛ المرفقُ خارج المستودع وغيرُ مودَع",
           f"# بصمةُ المرفق (sha256): {basma}",
           "# atom⇥اسمٌ⇥وصف (ترتيبُها رقمُ الذرّة) | live⇥الأسماء (ما عدا ذلك غيرُ حيّ) | formula⇥اسمٌ⇥مسارٌ (ذرّاتٌ بفواصل؛ والصيغةُ فصلُ مساراتها)⇥عنوان"]
    out = list(kam)
    for name, desc in store["words"].items():
        out.append(f"atom\t{name}\t{desc}")
    out.append("live\t" + ",".join(store["start"]))
    for name, paths in store["formula"].items():
        for p in paths:
            out.append(f"formula\t{name}\t{','.join(p)}\t{store['labels'].get(name, '')}")
    return "\n".join(out) + "\n"


def qiraa_jadwal(path=JADWAL):
    basma = None
    dharrat, desc, hayya, siyagh = [], {}, [], {}
    ordr = []
    for ln in open(path, encoding="utf-8").read().split("\n"):
        if not ln:
            continue
        if ln.startswith("#"):
            m = re.match(r"# بصمةُ المرفق \(sha256\): ([0-9a-f]{64})$", ln)
            if m:
                basma = m.group(1)
            continue
        f = ln.split("\t")
        if f[0] == "atom":
            dharrat.append(f[1])
            desc[f[1]] = f[2]
        elif f[0] == "live":
            hayya = f[1].split(",") if f[1] else []
        elif f[0] == "formula":
            if f[1] not in siyagh:
                siyagh[f[1]] = {"masarat": [], "unwan": f[3]}
                ordr.append(f[1])
            siyagh[f[1]]["masarat"].append(f[2].split(","))
        else:
            raise SystemExit(f"bina_naqis_sullam: سطرٌ مجهول في الجدول: {ln[:40]}")
    return {"basma": basma, "dharrat": dharrat, "desc": desc, "hayya": hayya, "siyagh": siyagh, "tartib": ordr}


def islah(masarat, hayy):
    """تعريفُ المرفق: الباقي من كلّ مسارٍ بعد طرح الحيّ، ثمّ تُحذف كلُّ بقيّةٍ تحوي أصغرَ منها (والمكرَّرةُ تبقى مرّةً)."""
    res = [frozenset(p) - hayy for p in masarat]
    res = [r for r in res if not any(o < r for o in res)]
    out = []
    for r in res:
        if r not in out:
            out.append(r)
    return out


def hal(fx, wahid):
    """الذرّاتُ الحيّةُ والمحجوبة في حالٍ: (حيّ، محجوب)."""
    _, sahb, zid, mahjub = wahid
    hayy = (set(fx["hayya"]) - set(sahb)) | set(zid)
    return hayy, set(mahjub)


def tawaqqu(fx, wahid):
    """توقّعُ كلّ صيغةٍ في حالٍ: قائمةُ إصلاحاتٍ (قناع) بترتيب الذرّات؛ والمنفيُّ يُسقط كلَّ إصلاحٍ يمسّه."""
    hayy, mahjub = hal(fx, wahid)
    idx = {n: i for i, n in enumerate(fx["dharrat"])}
    out = []
    for name in fx["tartib"]:
        rs = islah([frozenset(p) for p in fx["siyagh"][name]["masarat"]], frozenset(hayy))
        rs = [r for r in rs if not (r & mahjub)]
        # المنفيُّ يمنع الذرّةَ لا المسار: بقيّةٌ تمسّه تسقط، فيبقى ما لا يمسّه (ثمّ الأدنى بين الباقي)
        rs = [r for r in rs if not any(o < r for o in rs)]
        out.append([sum(1 << idx[a] for a in r) for r in rs])
    return out


def qina(fx, asma):
    idx = {n: i for i, n in enumerate(fx["dharrat"])}
    return sum(1 << idx[a] for a in asma)


def azwaj_wirath(fx):
    """أزواجُ (أب، ابن) من الصيغ ذات المسار الواحد حيث مسارُ الأب جزءٌ من مسار الابن."""
    wahid = [n for n in fx["tartib"] if len(fx["siyagh"][n]["masarat"]) == 1]
    idx = {n: i for i, n in enumerate(fx["tartib"])}
    out = []
    for a in wahid:
        for b in wahid:
            if a != b and set(fx["siyagh"][a]["masarat"][0]) <= set(fx["siyagh"][b]["masarat"][0]):
                out.append((idx[a], idx[b]))
    return out


def lst(xs):
    return "[" + ", ".join(str(x) for x in xs) + "]"


def lean_nass(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def tawlid(fx):
    idx = {n: i for i, n in enumerate(fx["dharrat"])}
    L = []
    w = L.append
    w("import Nizam.Naqis")
    w("")
    w("/-!")
    w("# سلّمُ المرفق الخماسيّ على «المفهوم الناقص» (مولَّدٌ بـ `scripts/bina_naqis_sullam.py`؛ لا يُحرَّر يدويًّا)")
    w("")
    w("**المُدخَل.** جدولُ `tahaqquq/naqis_sullam.tsv`: نصُّ المرفق «نبت • ما قبل وعلاقته بما بعد» (`SLGE_Matrices_AR.html` — خارجَ المستودع وغيرَ مودَع) منقولًا ببصمته")
    w(f"`{fx['basma']}`: خمسٌ وثلاثون ذرّةً (شواهد)، وصيغُ المراحل الاثنتا عشرة مسطَّحةً مسارات. فهذا الملفُّ مدخلٌ معلَن من مرفق المالك، لا مودَعٌ مختوم.")
    w("")
    w("**ما يُبرهَن (على الشاهد: `decide` على هذه الصيغ).** لكلّ حالٍ من الأحوال الستّ عند هذا السلّم: متبقّي كلّ صيغةٍ بـ`Nizam.Baqi.baqi` هو بالضبط ما توقّعه")
    w("**تعريفُ المرفق** (الباقي من كلّ مسارٍ بعد طرح الحيّ، ثمّ الأدنى) — والتوقّعُ يحسبه المولِّدُ بذلك التعريف لا بـ`baqi`. والحالاتُ الخمسُ الأولى لقطاتُ المرفق")
    w("(لا تغيير؛ سحبُ `token1`؛ سحبُ `sensor`؛ سحبُ `proof`؛ سحبُ `token1` مع إضافة `direct`)، والسادسةُ إضافتي: `token1` مسحوبةٌ **ومحجوبة** (منفيّة)، فتصير كلُّ صيغةٍ تحويها «ممتنعة» لا «ناقصة»")
    w("(المرفق: «لا يجوز التعامل مع الدليل المخالف على أنه مجرد نقص»)، ويبقى لـ`verified` مسارُه الأوّل وحدَه.")
    w("")
    w("**لا يُدّعى:** أنّ الذرّاتِ شواهدُ حقيقيّةٌ في الواقع (أسماءٌ منقولةٌ من المرفق)؛ ولا أنّ الصيغَ المسطَّحةَ هي تركيبُ المراحل (المرفقُ يسطّحها، والوراثةُ الكسريّةُ فيها شاهدٌ:")
    w("`shahid_wirath` على أزواجٍ يحسبها المولِّد)؛ ولا ما في المرفق من عدّاداتٍ وعتبات (تعلُّم الأوزان) — لم تُبنَ هنا.")
    w("-/")
    w("")
    w("namespace Nizam")
    w("namespace Naqis")
    w("namespace Sullam")
    w("")
    w("open Nizam.Baqi")
    w("")
    w("/-- ذرّاتُ المرفق بترتيب `words` فيه: الفهرسُ رقمُ الذرّة. -/")
    w("def dharrat : List String := [" + ", ".join(lean_nass(a) for a in fx["dharrat"]) + "]")
    w("")
    w("/-- أسماءُ صيغ المراحل بترتيبها في المرفق (فهرسُها فهرسُ `masarat` و`qanun`). -/")
    w("def asma : List String := [" + ", ".join(lean_nass(n) for n in fx["tartib"]) + "]")
    w("")
    w("/-- الذرّاتُ الحيّةُ في اللقطة الأولى (`start` في المرفق): قناعُها. -/")
    w(f"def hayya : Nat := {qina(fx, fx['hayya'])}")
    w("")
    w("/-- مساراتُ كلّ صيغةٍ (أرقامَ ذرّات): الصيغةُ فصلُ مساراتها. -/")
    w("def masarat : List (List (List Nat)) :=")
    for i, n in enumerate(fx["tartib"]):
        ps = [[idx[a] for a in p] for p in fx["siyagh"][n]["masarat"]]
        w(("  [ " if i == 0 else "  , ") + lst([lst(p) for p in ps]) + f"  -- {n}")
    w("  ]")
    w("")
    w("/-- صيغُ المراحل `Sigha` من مساراتها. -/")
    w("def qanun : List Sigha := masarat.map sighaOf")
    w("")
    w("/-- تماثلُ قائمتين مجموعتَين (بلا نظرٍ إلى الترتيب والتكرار). -/")
    w("def tamathul (a b : List Nat) : Bool := a.all (fun x => b.contains x) && b.all (fun x => a.contains x)")
    w("")
    w("theorem tamathul_iff {a b : List Nat} : tamathul a b = true ↔ ∀ x, x ∈ a ↔ x ∈ b := by")
    w("  unfold tamathul")
    w("  simp only [Bool.and_eq_true, List.all_eq_true, List.contains_iff_mem]")
    w("  constructor")
    w("  · rintro ⟨h1, h2⟩ x")
    w("    exact ⟨h1 x, h2 x⟩")
    w("  · intro h")
    w("    exact ⟨fun x hx => (h x).1 hx, fun x hx => (h x).2 hx⟩")
    w("")
    w("/-- حكمُ حالٍ: متبقّي كلّ صيغةٍ يماثل توقّعَها. -/")
    w("def hakam (K D : Nat) (tab : List (List Nat)) : Bool :=")
    w("  (qanun.zip tab).all fun (f, e) => tamathul (baqi K D f) e")
    w("")
    w("theorem hakam_sahih {K D : Nat} {tab : List (List Nat)} (h : hakam K D tab = true) :")
    w("    ∀ f e, (f, e) ∈ qanun.zip tab → ∀ x, x ∈ baqi K D f ↔ x ∈ e := by")
    w("  intro f e hfe")
    w("  unfold hakam at h")
    w("  rw [List.all_eq_true] at h")
    w("  exact tamathul_iff.1 (h (f, e) hfe)")
    w("")
    for wahid in AHWAL:
        nm = wahid[0]
        hayy, mahjub = hal(fx, wahid)
        K = qina(fx, hayy)
        D = qina(fx, mahjub)
        tab = tawaqqu(fx, wahid)
        sahb = ", ".join(wahid[1]) or "—"
        zid = ", ".join(wahid[2]) or "—"
        mah = ", ".join(wahid[3]) or "—"
        w(f"/-- الحال `{nm}`: مسحوبٌ [{sahb}]، مضافٌ [{zid}]، محجوبٌ [{mah}]. توقّعُ كلّ صيغةٍ (أقنعةُ إصلاحاتها) بتعريف المرفق. -/")
        w(f"def k_{nm} : Nat := {K}")
        w(f"def d_{nm} : Nat := {D}")
        w(f"def tab_{nm} : List (List Nat) :=")
        for i, (n, t) in enumerate(zip(fx["tartib"], tab)):
            w(("  [ " if i == 0 else "  , ") + lst(t) + f"  -- {n}")
        w("  ]")
        w("")
        w(f"theorem shahid_{nm} :")
        w(f"    ∀ f e, (f, e) ∈ qanun.zip tab_{nm} → ∀ x, x ∈ baqi k_{nm} d_{nm} f ↔ x ∈ e :=")
        w(f"  hakam_sahih (by decide)")
        w("")
    # الوراثة
    az = azwaj_wirath(fx)
    w("/-- أزواجُ (أب، ابن) من الصيغ ذات المسار الواحد حيث مسارُ الأب جزءٌ من مسار الابن (يحسبها المولِّد من الجدول). -/")
    w("def azwajWirath : List (Nat × Nat) := " + "[" + ", ".join(f"({a}, {b})" for a, b in az) + "]")
    w("")
    w("/-- مسارُ صيغةٍ ذات مسارٍ واحد. -/")
    w("def masarWahid (i : Nat) : List Nat := ((masarat.getD i []).headD [])")
    w("")
    w("/-- **الوراثةُ الكسريّة على شواهد المرفق:** مسارُ الابن يحمل مسارَ أبيه في كلّ زوجٍ؛ ومنه (`wirath_ikmal`) اكتمالُ الابن يستلزم اكتمالَ الأب. -/")
    w("theorem shahid_wirath :")
    w("    azwajWirath.all (fun (p : Nat × Nat) => dimn (maskOf (masarWahid p.1)) (maskOf (masarWahid p.2))) = true := by")
    w("  decide")
    w("")
    ti = idx["token1"]
    w("/-- رجوعُ الذرّة المسحوبة يعيد اللقطةَ الأولى (فالخطوةُ `istikmal_tamm` تُعيد المتبقّيَ إلى `[∅]`). -/")
    w(f"theorem shahid_istirja : qat (1 <<< {ti}) hayya ||| (1 <<< {ti}) = hayya := by decide")
    w("")
    w("end Sullam")
    w("end Naqis")
    w("end Nizam")
    return "\n".join(L) + "\n"


def main(args):
    fahs = "--check" in args
    if "--murfaq" in args:
        i = args.index("--murfaq")
        html = open(args[i + 1], "rb").read()
        basma = hashlib.sha256(html).hexdigest()
        nass = kitaba_jadwal(istikhraj(html), basma)
        if fahs:
            if open(JADWAL, encoding="utf-8").read() != nass:
                print("الجدول المنقول لا يطابق المرفق")
                return 1
        else:
            open(JADWAL, "w", encoding="utf-8").write(nass)
    fx = qiraa_jadwal()
    nass = tawlid(fx)
    if fahs:
        if not os.path.exists(LEAN) or open(LEAN, encoding="utf-8").read() != nass:
            print("Nizam/NaqisSullam.lean لا يطابق المولَّد: شغّل python3 -I scripts/bina_naqis_sullam.py")
            return 1
        return 0
    open(LEAN, "w", encoding="utf-8").write(nass)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
