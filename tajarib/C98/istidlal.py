# -*- coding: utf-8 -*-
"""استعمالُ الشبكة على نصٍّ من عندك. مثال:
python istidlal.py --qaida "لا يحصل سامي على القرض إلا إذا قدم كفيلا وسدد ديونه القديمة، ويمنع ذلك تعثره في السداد." --mawdu سامي \\
  --shahid "جاء سامي بمن يكفله." --shahid "ثبت أن سامي ليس متعثرا في السداد."
وتُعطى المطلوباتُ باليد إن شئت بدل قراءتها من القاعدة: --matlub "+تقديمه كفيلا" --matlub "-تعثره في السداد"
جيس مجمَّد، يُسأل عن كلّ (مطلوب × شاهد) وحده. والحكمُ والناقصُ والحراسةُ بالحساب."""
import argparse, os, json, numpy as np, torch, warnings, logging; warnings.filterwarnings("ignore"); os.environ.setdefault("TRANSFORMERS_VERBOSITY", "error"); logging.disable(logging.ERROR)
from mushtarak import *
REPO, REV, LAY = "inception42/Jais-3-0.9B", "f60226d182719d74a6262d096f22d0ca277be7dd", 16
VN = dict(eligible="مرخَّص", missing="ناقص", blocked="محجوب", conflict="متعارض")
class Shabaka:
    def __init__(s, model=REPO, awzan="awzan_c98c.npz"):
        from transformers import AutoTokenizer, AutoModelForCausalLM
        kw = dict(trust_remote_code=True, **({} if os.path.isdir(model) else dict(revision=REV))); s.tok = AutoTokenizer.from_pretrained(model, **kw); m = AutoModelForCausalLM.from_pretrained(model, dtype=torch.float32, attn_implementation="sdpa", **kw).eval()
        m.model.layers = m.model.layers[:LAY]; m.model.config.num_hidden_layers = LAY; s.m = m.model; [p.requires_grad_(False) for p in m.parameters()]; s.h = {}; s.m.layers[LAY - 1].register_forward_hook(lambda a, b, o: s.h.__setitem__(0, o[0] if isinstance(o, tuple) else o))
        Z = np.load(awzan); s.q, s.hd, s.th = Qiraa2.load(Z), Hudud.load(Z), 1 - float(Z["qhat"]); s.bos = s.tok.convert_tokens_to_ids("<|begin_of_text|>")
    @torch.inference_mode()
    def run(s, ids): s.m(input_ids=torch.tensor([ids]), use_cache=False); return s.h[0][0].numpy().astype(np.float64)
    def matlubat(s, rule):
        pre = "القاعدة: " + rule + "\nالقاعدة نفسها: "; o = s.tok(pre + rule, add_special_tokens=False, return_offsets_mapping=True); H = s.run([s.bos] + o["input_ids"]); W = []; p = len(pre)
        for w in rule.split(" "): a, z = p, p + len(w); p = z + 1; W.append(max(i + 1 for i, (x, y) in enumerate(o["offset_mapping"]) if y > a and x < z and y > x))
        return s.hd.read([rule], H[W], [len(W)])[0]
    def zawj(s, n, sub, e):
        ids = [s.bos]; sp = []
        for x in ("المطلوب: " + n + (" — " + sub if sub else ""), "\nالشاهد: " + e, "\nالحكم:"): t = s.tok(x, add_special_tokens=False)["input_ids"]; sp.append((len(ids), len(ids) + len(t))); ids += t
        H = s.run(ids); a, z = sp[1]; x = np.r_[H[-1], H[a:z].mean(0)][None]; m, p = s.q.parts(x); return s.q.proba(x)[0], float(m[0]), p[0]
    def hukm(s, rule, sub, ev, matlub=None):
        R = matlub or s.matlubat(rule)
        if not R: return dict(matlubat=[], hukm=None, sabab="لم تُقرأ في القاعدة حدودُ مطلوب؛ أعطها باليد بـ--matlub")
        sg = [g for _, g in R]; C = [[None if not ittihad(sub, e) else s.zawj(n, sub, e) for e in ev] for n, _ in R]; val = [[U if c is None else int(c[0].argmax()) for c in r] for r in C]; v, mis, rej, con = judge(sg, val)
        qs = lambda p: [k for k in range(3) if p[k] >= s.th] or [0, 1, 2]; hv, hm = hirasa(sg, [[[U] if c is None else qs(c[0]) for c in r] for r in C]); nm = lambda ix, d=0: [("انتفاء " if sg[i] == d else "") + f"«{R[i][0]}»" for i in ix]      # الناقصُ من المانع هو انتفاؤه، والمحجوبُ به من الشرط انتفاؤه
        return dict(matlubat=[dict(ism=n, dawr="شرط" if g > 0 else "مانع") for n, g in R], jadwal=[["في موضوعٍ آخر" if c is None else (NAMES[y] if y != U else ("لم يبتّ" if c[1] >= .5 else "ليس في هذا المطلوب")) for c, y in zip(r, w)] for r, w in zip(C, val)], hukm=VN[v], naqis=nm(mis, -1) if v == "missing" else [], mahjub_bi=nm(rej, 1) if v == "blocked" else [], mutaarid=nm(con) if v == "conflict" else [], hirasa="تنطق: " + VN[hv] if hv else "تعلّق: خليّةٌ غيرُ محسومةٍ قد تغيّر الحكم")
if __name__ == "__main__":
    ap = argparse.ArgumentParser(); ap.add_argument("--model", default=REPO); ap.add_argument("--qaida", required=True); ap.add_argument("--mawdu", default=None); ap.add_argument("--shahid", action="append", default=[]); ap.add_argument("--matlub", action="append"); a = ap.parse_args()
    q = a.qaida if a.qaida.endswith(".") else a.qaida + "."; r = Shabaka(a.model).hukm(q, a.mawdu, a.shahid, [(m[1:].strip(), 1 if m[0] == "+" else -1) for m in a.matlub] if a.matlub else None)
    for i, m in enumerate(r["matlubat"]): print(f"{i+1}. [{m['dawr']}] {m['ism']}: " + "، ".join(f"ش{j+1} {x}" for j, x in enumerate(r["jadwal"][i])))
    print("الحكم:", r["hukm"], "| المفهومُ الناقص: " + "؛ ".join(r["naqis"]) if r.get("naqis") else "", "| محجوبٌ بـ: " + "؛ ".join(r["mahjub_bi"]) if r.get("mahjub_bi") else "", "| متعارض: " + "؛ ".join(r["mutaarid"]) if r.get("mutaarid") else "", r.get("sabab", "")); print("الحراسة:", r.get("hirasa", "—"))
