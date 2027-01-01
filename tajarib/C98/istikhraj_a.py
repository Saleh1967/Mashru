import json, sys
from istikhraj import *
J = Jais(layers=[LAY]); R = [json.loads(l) for l in open("maddah2/akhbar_train.jsonl", encoding="utf8")]
run_pairs(J, "akhbar", [(x["span"], x["s"], x["ev"]) for x in R])
