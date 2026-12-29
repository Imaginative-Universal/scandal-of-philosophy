import itertools
# Which placements of three alternatives on a line allow a majority cycle under the wording of Q6.
# "strict" reads "the voter prefers the one nearer to it" as requiring that one of the two be nearer.
A='xyz'
def admissible(r,pos,strict):
    p=r[0]
    for a,b in itertools.combinations(r[1:],2):
        da,db=pos[a]-pos[p],pos[b]-pos[p]
        if da*db>0:  # same side, both off the peak's point
            if abs(da)==abs(db):
                if strict: return False
            else:
                near,far=(a,b) if abs(da)<abs(db) else (b,a)
                if r.index(near)>r.index(far): return False
    return True
def cyc(profile):
    def beats(a,b): return sum(r.index(a)<r.index(b) for r in profile)*2>len(profile)
    return any(beats(a,b) and beats(b,c) and beats(c,a) for a,b,c in itertools.permutations(A,3))
seen={}
for ps in itertools.product(range(3),repeat=3):
    pos=dict(zip(A,ps))
    shape=tuple(sorted([list(ps).count(v) for v in set(ps)],reverse=True))
    for strict in (False,True):
        adm=[r for r in itertools.permutations(A) if admissible(r,pos,strict)]
        c=any(cyc(pr) for n in (3,5) for pr in itertools.combinations_with_replacement(adm,n))
        seen.setdefault((shape,strict),set()).add((len(adm),c))
for k,v in sorted(seen.items()): print('points occupied (sizes)',k[0],'| strict reading of "the one nearer"' if k[1] else '| lenient reading','| (admissible rankings, cycle possible):',sorted(v))
