import json, re, collections
def load(names):
    seen={}; order={}
    for n in names:
        for i,it in enumerate(json.load(open(n+'.json'))):
            d=it.get('DOI')
            if d and d not in seen:
                seen[d]=it; order[d]=(n,i)
    return seen, order
def title(it): return ' '.join(it.get('title') or [''])
def year(it):
    try: return it['issued']['date-parts'][0][0]
    except Exception: return None
dead, dorder = load(['q_substantial_form','q_plurality_forms','q_unicity_form','q_unity_form'])
live, lorder = load(['q_external_world','q_skepticism_ew','q_scepticism_ew'])
R_dispute = re.compile(r"\b(unicity|unicité|unicità|plurality|pluralité|pluralità|pluralism|pluralist|unity|unité|einheit|vielheit|pluralidad|unicidad)\b[^.]{0,40}\b(substantial\s+forms?|forms?\s+substanti|formes?\s+substanti|forme\s+sostanzial|substantiellen?\s+form|formas?\s+su[b]?stancial)|\bplurality\s+of\s+(the\s+)?forms\b|\bpluralité\s+des\s+formes\b|\bunicity\s+of\s+(the\s+)?form\b|forma\s+corporeitatis|form\s+of\s+corporeity|\bde\s+gradu\s+formarum\b|\bunitate\s+formae\b", re.I)
R_frame = re.compile(r"\bsubstantial\s+forms?\b|\bformes?\s+substantielles?\b|\bforma\s+substantialis\b|\bsubstantielle[nr]?\s+form", re.I)
R_live = re.compile(r"\bexternal[- ]world\b", re.I)
R_live2 = re.compile(r"\bexternal[- ]world\b.*\b(s[ck]eptic|proof|prove|knowledge|know|reali|idealis|moore|kant|descartes|cartes|hinge|doubt)|\b(s[ck]eptic|proof|prove|knowledge|know|reali|idealis|moore|kant|descartes|cartes|hinge|doubt)\w*\b.*\bexternal[- ]world\b", re.I)
def rows(pool, order, rx):
    out=[]
    for d,it in pool.items():
        t=title(it)
        if rx.search(t): out.append((year(it), t, it.get('type'), (it.get('container-title') or [''])[0], d, order[d]))
    return sorted(out, key=lambda r:(r[0] or 0, r[1]))
dd=rows(dead,dorder,R_dispute); df=rows(dead,dorder,R_frame); ll=rows(live,lorder,R_live); l2=rows(live,lorder,R_live2)
print('pool sizes', len(dead), len(live))
print('dispute-specific titles', len(dd), '| framework titles (substantial form)', len(df), '| external world titles', len(ll), '| with skeptic/proof/knowledge terms', len(l2))
def bydec(r):
    c=collections.Counter(((y//10)*10 if y else None) for y,*_ in r); return dict(sorted(c.items(), key=lambda kv:(kv[0] or 0)))
print('dispute by decade', bydec(dd)); print('frame by decade', bydec(df)); print('live by decade', bydec(ll)); print('live2 by decade', bydec(l2))
# rank positions of matches: how deep in each query's ranking
for name,r in [('dispute',dd),('frame',df),('live',ll)]:
    pos=collections.Counter()
    for *_,(n,i) in r: pos[(n, i//500)]+=1
    print(name, sorted(pos.items()))
with open('dispute_titles.tsv','w') as f:
    for y,t,ty,c,d,_ in dd: f.write(f"{y}\t{ty}\t{t}\t{c}\t{d}\n")
with open('frame_titles.tsv','w') as f:
    for y,t,ty,c,d,_ in df: f.write(f"{y}\t{ty}\t{t}\t{c}\t{d}\n")
with open('live_titles.tsv','w') as f:
    for y,t,ty,c,d,_ in ll: f.write(f"{y}\t{ty}\t{t}\t{c}\t{d}\n")
