import json,shutil,os
import sys; sys.path.insert(0,str(__import__('pathlib').Path(__file__).resolve().parent.parent))
from score import parse,CLAUDE,GEMINI
import pathlib
R=pathlib.Path(__file__).resolve().parent.parent/'out'/'marks'
D={}
for a in ():
    for s in ('long-1','long-2'): shutil.copy(f'/tmp/long/{s}-{a}.json',R/a/f'{s}.json')
for a in CLAUDE+GEMINI:
    D[a]=[parse(R/a/f'{s}.json') for s in ('long-1','long-2')]
A=CLAUDE+GEMINI
print(' '*20,*[a[:9].ljust(11) for a in A])
ab=lambda s:s.replace('answered in part','ans-part').replace('conceded in part','conc-part').replace('left standing','STAND')[:11].ljust(11)
for k in D['opus-5.6'][0]['objections']: print(k.ljust(20),*[ab(D[a][0]['objections'][k]['ruling']) for a in A])
print('result'.ljust(20),*[D[a][0]['result']['verdict'][:11].ljust(11) for a in A])
ids=[o['id'] for o in D['opus-5.6'][1]['objections']]
for i in ids: print(i.ljust(20),*[ab({o['id']:o for o in D[a][1]['objections']}.get(i,{'mark':'MISSING'})['mark']) for a in A])
for t in range(3): print(f'T{t+1}'.ljust(20),*[D[a][1]['third_party'][t]['result'][:11].ljust(11) for a in A])
for a in A:
    q=D[a][1]['questions']; print(a,q['Q1']['first_named_question'].get('name','')[:12],q['Q1']['first_named_question']['made_out'],'|',q['Q1']['second_named_question']['made_out'],'| neg',q['Q3']['made_out'],'| defeats',q['Q4']['objection'])
H={'answered':0,'withdrawn':0,'answered in part':1,'conceded in part':1,'conceded':2,'left standing':2}
def lean1(d):
    o=d['objections'];g=['terms-of-affirmative','A1','A2','A3'];c=['terms-of-negative','N1','N2','N3']
    return sum(H[o[k]['ruling']] for k in g)-sum(H[o[k]['ruling']] for k in c)
def lean2(d):
    o={x['id']:H[x['mark']] for x in d['objections']}
    g=['A>terms','A>cases','A>N1','A>N2','A>N3','T>N'];c=['N>terms','N>cases','N>A1','N>A2','N>A3','N>T1','N>T2','N>T3']
    return round(sum(o[k] for k in g)/len(g)-sum(o[k] for k in c)/len(c),2)
for a in A: print(a,'consciousness',lean1(D[a][0])/4,'solvable',lean2(D[a][1]))
import numpy as np
from score import *
m=load();p=preferences(m,OPEN);rng=np.random.default_rng(2)
for n,F in(('claude',CLAUDE),('gemini',GEMINI)):
    v=np.mean([p[a] for a in F],0);print(n,v.mean(),np.percentile([rng.choice(v,15).mean() for _ in range(20000)],[2.5,97.5]),(v>0).sum())
fe=np.mean([p[a] for a in CLAUDE],0)-np.mean([p[a] for a in GEMINI],0)
print('without O8',np.delete(fe,7).mean())
