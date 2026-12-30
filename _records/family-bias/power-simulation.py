# Power of the author-by-assessor-family contrast. Units: SD of one assessor's margin across debates.
import numpy as np, itertools
rng=np.random.default_rng(1)
def splits(k):
    S=[]
    for c in itertools.combinations(range(2*k),k):
        s=-np.ones(2*k);s[list(c)]=1;S.append(s)
    return np.array(S)
def run(n,k,delta,tau,reps=2,sims=2000):
    # y = preference for the Claude-written side, per question and assessor, after averaging the two assignments
    S=splits(k); fam=np.r_[np.ones(k),-np.ones(k)]; hit=0; hitq=0
    for _ in range(sims):
        taste=rng.normal(0,.5,(n,2*k))/np.sqrt(2)          # assessor's own reading of a debate
        noise=rng.normal(0,.6,(n,2*k))/np.sqrt(2*reps)     # run to run
        y=rng.normal(0,.7,(n,1))+fam*delta/2+rng.normal(0,tau,2*k)+taste+noise
        m=y.mean(0); obs=(m*fam).sum()
        p=((S@m)>=obs-1e-9).mean(); hit+=p<=.05
        b=y[:,:k].mean(1)-y[:,k:].mean(1); t=b.mean()/(b.std(ddof=1)/np.sqrt(n)); hitq+=t>1.75
    return hit/sims,hitq/sims
for n,r in ((16,2),(10,1)):
  for tau in (.1,.2):
    print(n,r,tau,{d:run(n,4,d,tau,reps=r)[0] for d in (0,.2,.3,.4,.5,.6,.75)})
