# -*- coding: utf-8 -*-
"""يبني دفتر Colab لـJais-3-7B من ملفّات التجربة نفسِها. الشيفرةُ والمادّةُ مضمَّنتان ببصمتهما؛ وXNLI وar_mnli/ar_fever تُجلب من مصدرها بمراجعتها ولا تُضمَّن."""
import json, base64, zlib, hashlib, os, io, tarfile
FILES = ["PREREG_C98.md", "PREREG_C98b.md", "PREREG_C98c.md", "atur.py", "atur2.py", "atur3.py", "atur4.py", "tawlid.py", "tawlid2.py", "bina_maddah.py", "bina2.py", "bina3.py", "bina_kharij.py", "bina_qism2.py", "mushtarak.py", "tadrib_b.py", "tadrib_c.py", "qiyas_c.py", "tashghil_7b.py",
         "test_tabaqa.py", "test_hirasa.py", "lean/Nizam/ShabakaShaffafa.lean", "lean/Nizam/HirasaMajmuat.lean", "lean/Nabt/PropertyEvidence.lean", "lean/Audit.lean", "lean/AUDIT_OUTPUT.txt"]
FILES += sorted("maddah/" + f for f in os.listdir("maddah") if not f.startswith(("nli_", "xnli_"))) + sorted(f"{d}/{f}" for d in ("maddah2", "maddah3") for f in os.listdir(d))
D = {f: open(f, "rb").read() for f in FILES}
blob = zlib.compress(json.dumps({k: base64.b64encode(v).decode() for k, v in D.items()}).encode(), 9); H = hashlib.sha256(blob).hexdigest(); b64 = base64.b64encode(blob).decode()
md = lambda s: dict(cell_type="markdown", metadata={}, source=s.strip("\n").splitlines(True))
code = lambda s: dict(cell_type="code", metadata={}, execution_count=None, outputs=[], source=s.strip("\n").splitlines(True))
cells = [md("""
# C98c على Jais-3-7B: شبكةٌ شفّافة فوق عمودٍ مجمَّد

**ما يفعله.** يجمّد جيس 7B كلَّه، ويدرّب فوقه خلايا مسمّاة: «في المطلوب نفسِه؟» ثمّ «أثبت / نفى / لم يبتّ» لكلّ (مطلوب × شاهد)، وخلايا حدود المطلوبات في نصّ القاعدة. ثمّ تحسب طبقةُ العتبة (المبرهنة في Lean) الحكمَ و**المفهومَ الناقص باسمه**.

**ما لا يفعله.** لا يغيّر وزنًا واحدًا من جيس (تُطبع البصمةُ قبل وبعد)، ولا يعتمد شيئًا: `adoption_authorized=false`.

**لماذا لا يقع في خطإ C2.** نفدت ذاكرةُ C2 داخل `prepare_model_for_kbit_training` عند طلب 3.82 GiB، وهي بعينها 250624 × 4096 × 4 بايت: مصفوفةُ التضمين مرفوعةً إلى fp32. العمودُ المجمَّد لا يحتاجها، فلا تُستدعى هنا.

**التشغيل.** بطاقةُ T4 تكفي بالحساب (نحو 7.3 GiB عند التحميل من 14.56)، ولم أشغّله على بطاقة. شغّل الخلايا بالترتيب. مادّةُ الاختبار لا تُستخرج إلّا بعد اختيار الطبقة والخلايا على المعايرة، والقياسُ مرّةٌ واحدة في `natija_c1.json`.
العتباتُ عتباتُ `PREREG_C98c.md` نفسُها، والمادّةُ مادّةُ 0.9B نفسُها؛ فالمقارنةُ بين الحجمين على شيءٍ واحد.
"""), code("""
%pip install -q transformers==5.15.0 bitsandbytes==0.51.0 accelerate==1.16.0 tokenizers==0.22.2 safetensors==0.8.0
import torch; assert torch.cuda.is_available(), 'اختر GPU من Runtime ← Change runtime type'
print(torch.cuda.get_device_name(0), round(torch.cuda.get_device_properties(0).total_memory / 2**30, 2), 'GiB')
"""), code(f"""
import base64, hashlib, json, os, zlib
PAYLOAD = '''{b64}'''
blob = base64.b64decode(PAYLOAD); assert hashlib.sha256(blob).hexdigest() == '{H}', 'الحزمة تغيّرت؛ قف.'
os.makedirs('/content/c98', exist_ok=True); os.chdir('/content/c98')
for name, b in json.loads(zlib.decompress(blob)).items():
    os.makedirs(os.path.dirname(name) or '.', exist_ok=True); open(name, 'wb').write(base64.b64decode(b))
M = json.load(open('maddah/manifest.json', encoding='utf8'))
for k, v in M['files'].items():
    if not k.startswith(('nli_', 'xnli_')): assert hashlib.sha256(open(f'maddah/{{k}}.jsonl', 'rb').read()).hexdigest() == v['sha256'], k
for d in ('maddah2', 'maddah3'):
    for k, v in json.load(open(f'{{d}}/manifest.json', encoding='utf8'))['files'].items(): assert hashlib.sha256(open(f'{{d}}/{{k}}.jsonl', 'rb').read()).hexdigest() == v['sha256'], k
print('الحزمة سليمة:', '{H}'[:16], '| الملفّات:', len(os.listdir('maddah')))
"""), code("""
# مادّةُ الاستدلال العامّ من مصدرها بمراجعتها، ثمّ تُبنى وتُطابَق بصمتُها مع ما استُعمل على 0.9B
from huggingface_hub import hf_hub_download
import shutil
SRC = {
 'ar_mnli.parquet': ('MoritzLaurer/multilingual-NLI-26lang-2mil7', '510a233972a0d7ff0f767d82f46e046832c10538', 'data/ar_mnli-00000-of-00001-13deaea9065575d9.parquet', 'dfb920cdabe9728ba92cf3328b60163b81eed30c311e67911a643ca71504b75a'),
 'ar_fever.parquet': ('MoritzLaurer/multilingual-NLI-26lang-2mil7', '510a233972a0d7ff0f767d82f46e046832c10538', 'data/ar_fever-00000-of-00001-75e864b8c1cf8d17.parquet', 'd6d15d84e470de3da3d0d7fcef77ef380e71a5ae52c6790c44bc4d612b96665d'),
 'xnli_ar_validation.parquet': ('facebook/xnli', 'b8dd5d7af51114dbda02c0e3f6133f332186418e', 'ar/validation-00000-of-00001.parquet', '8df098db4682a6a97dc4a08be518b60e58112f0e32df2d4c4c933e34db577cd3'),
 'xnli_ar_test.parquet': ('facebook/xnli', 'b8dd5d7af51114dbda02c0e3f6133f332186418e', 'ar/test-00000-of-00001.parquet', '89521231aa5f8404c46fcc5d421a9453819ca48bb99590680fa31fb8c82cf8bd'),
}
os.makedirs('hf', exist_ok=True)
for f, (repo, rev, path, sha) in SRC.items():
    shutil.copy(hf_hub_download(repo, path, repo_type='dataset', revision=rev), f'hf/{f}'); assert hashlib.sha256(open(f'hf/{f}', 'rb').read()).hexdigest() == sha, f
os.environ['C98_HF'] = 'hf/'; os.environ['C98_MADDAH'] = 'maddah'
import bina_kharij as K
for name, rows in zip(('nli_train', 'xnli_val', 'xnli_test'), K.nli()): assert K.dump(name, rows)['sha256'] == M['files'][name]['sha256'], name
print('طابقت البصماتُ كلُّها.')
"""), code("""
from huggingface_hub import snapshot_download
REPO, REV = 'inception42/Jais-3-7B', '8dcd83ac9a089addab16c2b29f4ed3f57ed6a558'       # مراجعةُ C0 وC1 وC2 نفسُها
SNAP = snapshot_download(REPO, revision=REV, max_workers=2); assert os.path.basename(SNAP) == REV
cfg = json.load(open(f'{SNAP}/config.json')); print({k: cfg[k] for k in ('hidden_size', 'num_hidden_layers', 'vocab_size', 'dtype')})
"""), code("""
# مادّةُ التدريب والمعايرة من الطبقات 16 و20 و24، ثمّ تدريبُ الخلايا على كلٍّ منها، ثمّ اختيارُ الطبقة على المعايرة، ثمّ استخراجُ الاختبار وقياسُه مرّةً
!python tashghil_7b.py --path "$SNAP" --quant 4bit --layers 16,20,24 --batch 48
"""), code("""
# حفظُ النتيجة في Drive (اختياريّ)
from google.colab import drive; drive.mount('/content/drive')
from datetime import datetime
OUT = f"/content/drive/My Drive/NABT65_experiments/C98_JAIS7B/{datetime.now():%Y%m%d_%H%M}"; os.makedirs(OUT)
for f in ('natija_c1.json', 'tadrib_c.json', 'awzan_c98c.npz', 'PREREG_C98c.md', 'feat/body_hash.json'): shutil.copy(f, OUT)
print(OUT, os.listdir(OUT))
""")]
nb = dict(cells=cells, metadata=dict(accelerator="GPU", colab=dict(name="C98_JAIS7B.ipynb", provenance=[], gpuType="T4"), kernelspec=dict(display_name="Python 3", name="python3"), language_info=dict(name="python")), nbformat=4, nbformat_minor=0)
json.dump(nb, open("C98_JAIS7B.ipynb", "w", encoding="utf8"), ensure_ascii=False, indent=1); print("C98_JAIS7B.ipynb", os.path.getsize("C98_JAIS7B.ipynb"), "حزمة", H[:16], "ملفّات", len(FILES))
