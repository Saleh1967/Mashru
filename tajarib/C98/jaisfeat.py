"""Frozen-JAIS feature extraction. Reads hidden states; never writes weights."""
import os,time,warnings,hashlib,json
warnings.filterwarnings("ignore"); os.environ.setdefault("TRANSFORMERS_VERBOSITY","error")
import numpy as np, torch
from transformers import AutoTokenizer, AutoModelForCausalLM
import logging; logging.disable(logging.ERROR)
P=os.environ.get("C98_JAIS","/home/claude/models/jais3-0.9b")
class Jais:
    def __init__(self,path=P,layers=None,random_init=False,seed=0):
        torch.set_num_threads(2)
        self.tok=AutoTokenizer.from_pretrained(path)
        if random_init:
            from transformers import AutoConfig
            cfg=AutoConfig.from_pretrained(path,trust_remote_code=True); torch.manual_seed(seed)
            self.m=AutoModelForCausalLM.from_config(cfg,trust_remote_code=True,dtype=torch.float32).eval()
        else:
            self.m=AutoModelForCausalLM.from_pretrained(path,dtype=torch.float32,trust_remote_code=True,attn_implementation="sdpa").eval()
        for p in self.m.parameters(): p.requires_grad_(False)
        self.layers=list(layers) if layers else list(range(1,29))
        self.top=max(self.layers)
        # depth above the last layer we read is never executed
        self.m.model.layers=self.m.model.layers[:self.top]
        self.m.model.config.num_hidden_layers=self.top
        self.hs={}
        for i,l in enumerate(self.m.model.layers):
            if i+1 in self.layers: l.register_forward_hook(self._hook(i+1))
        self.bos=self.tok.convert_tokens_to_ids("<|begin_of_text|>"); self.pad=self.tok.convert_tokens_to_ids("<|endoftext|>")
    def _hook(self,i):
        def f(mod,inp,out): self.hs[i]=(out[0] if isinstance(out,tuple) else out)
        return f
    def encode_segments(self,segs):
        """segs: list of strings; returns ids and the token span of every segment"""
        ids=[self.bos]; spans=[]
        for s in segs:
            t=self.tok(s,add_special_tokens=False)["input_ids"]; spans.append((len(ids),len(ids)+len(t))); ids+=t
        return ids,spans
    @torch.inference_mode()
    def forward(self,batch_ids):
        T=max(map(len,batch_ids)); x=torch.full((len(batch_ids),T),self.pad); a=torch.zeros((len(batch_ids),T),dtype=torch.long)
        for i,r in enumerate(batch_ids): x[i,:len(r)]=torch.tensor(r); a[i,:len(r)]=1   # right padding; causal mask keeps the prefix unaffected
        self.hs.clear(); self.m.model(input_ids=x,attention_mask=a,use_cache=False)
        return self.hs
