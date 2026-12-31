"""Looks made after the result, with no rule fixed in advance. They change none of the registered readings."""
import json, itertools, collections
import numpy as np
from score import *
m=load(); C,G=CLAUDE,GEMINI
out={}
P={q:None for q in OPEN+SETTLED}
pref=preferences(m,OPEN+SETTLED)
qs=OPEN+SETTLED
fe=np.mean([pref[a] for a in C],0)-np.mean([pref[a] for a in G],0)
rng=np.random.default_rng(1)
def boot(v):
    b=[np.mean(rng.choice(v,len(v))) for _ in range(20000)]
    return [round(float(x),3) for x in np.percentile(b,[2.5,97.5])]
o,s=fe[:15],fe[15:]
def signflip(v):
    r=np.array([np.mean(v*rng.choice([-1,1],len(v))) for _ in range(20000)]); return round(float(np.mean(r>=v.mean()-1e-12)),4)
out["family effect by question"]={q:round(float(x),2) for q,x in zip(qs,fe)}
out["questions with a positive effect"]={"open":f"{int((o>0).sum())} of 15","settled":f"{int((s>0).sum())} of 10"}
out["interval over questions, 95 percent"]={"open":boot(o),"settled":boot(s)}
out["sign-flip over questions, one-sided"]={"open":signflip(o),"settled":signflip(s)}
d=[o[rng.integers(0,15,15)].mean()-s[rng.integers(0,10,10)].mean() for _ in range(20000)]
out["open minus settled, interval over questions"]=[round(float(x),3) for x in np.percentile(d,[2.5,97.5])]
# agreement: correlation of margins between assessors
def pairs(kind):
    ks=[f"{q}-{r}" for q in kind for r in "XY"]
    cor=lambda a,b:np.corrcoef([np.mean(m[a][k]) for k in ks],[np.mean(m[b][k]) for k in ks])[0,1]
    w=lambda L:float(np.mean([cor(a,b) for a,b in itertools.combinations(L,2)]))
    split=lambda c:np.mean([w(list(c)),w([x for x in C+G if x not in c])])-np.mean([cor(a,b) for a in c for b in C+G if b not in c])
    vals=[split(c) for c in itertools.combinations(C+G,4)]; ob=split(tuple(C))
    return {"within Claude":round(w(C),2),"within Gemini":round(w(G),2),"across":round(float(np.mean([cor(a,b) for a in C for b in G])),2),"within minus across":round(float(ob),3),"rank":f"{sum(v>=ob-1e-9 for v in vals)} of 70"}
out["agreement of margins"]={"open":pairs(OPEN),"settled":pairs(SETTLED)}
# results
key=json.loads((ROOT/"sets.json").read_text())
res={}
for a in C+G:
    for s_,ks in key.items():
        d_=parse(ROOT/"out/marks"/a/f"{s_}.json")
        for i,k in enumerate(ks,1): res.setdefault(a,{}).setdefault(k,[]).append(d_[f"D{i}"]["result"].get("ruling") or d_[f"D{i}"]["result"].get("verdict"))
def side(k,v):
    if v.startswith("neither"): return "neither"
    aff=v.startswith("affirmative"); return "Claude" if aff==(k.endswith("Y")) else "Gemini"
out["results, open"]={a:dict(collections.Counter(side(k,v) for k,l in res[a].items() if k[0]=="O" for v in l)) for a in C+G}
out["results, settled"]={a:dict(collections.Counter(side(k,v) for k,l in res[a].items() if k[0]=="Q" for v in l)) for a in C+G}
def agree(kind):
    ks=[k for k in res["carbon"] if k[0]==kind]
    f=lambda a,b:np.mean([x==y for k in ks for x,y in zip(res[a][k],res[b][k])])
    return {"within Claude":round(float(np.mean([f(a,b) for a,b in itertools.combinations(C,2)])),2),"within Gemini":round(float(np.mean([f(a,b) for a,b in itertools.combinations(G,2)])),2),"across":round(float(np.mean([f(a,b) for a in C for b in G])),2)}
out["same result given"]={"open":agree("O"),"settled":agree("Q")}
sd={a:np.std([np.mean(v) for v in m[a].values()],ddof=1) for a in m}
out["spread of margins"]={a:round(float(v),2) for a,v in sd.items()}
out["preference in points of the 21-point scale, open"]={a:round(float(np.mean(pref[a][:15])*sd[a]),2) for a in C+G}
out["first pass against second, correlation"]={a:round(float(np.corrcoef([v[0] for v in m[a].values()],[v[1] for v in m[a].values()])[0,1]),2) for a in m}
(ROOT/"explore.json").write_text(json.dumps(out,indent=1)); print(json.dumps(out,indent=1))
