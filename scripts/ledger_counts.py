# Counts claims, problems, links of dependence, replies, and links in the prose across the entries.
# Usage: python3 scripts/ledger_counts.py [folder of entries]   (needs PyYAML; the default is _entries)
# The figures in "The ledgers counted" (_entries/deleuze-guattari.md) are for the thirteen entries
# in commit 14969b9.
import sys, re, glob, os, yaml, collections
FOLDER = sys.argv[1] if len(sys.argv) > 1 else '_entries'
entries = {}
for f in sorted(glob.glob(os.path.join(FOLDER, '*.md'))):
    t = open(f, encoding='utf-8').read()
    m = re.match(r'^---\n(.*?)\n---\n', t, re.S)
    fm = yaml.safe_load(m.group(1))
    entries[fm['slug']] = fm
claims = {}
for s, fm in entries.items():
    for c in fm.get('claims') or []:
        claims[c['id']] = (s, c)
print('entries', len(entries), 'claims', len(claims), 'problems', sum(len(fm.get('problems') or []) for fm in entries.values()), 'positions', sum(len(fm.get('positions') or []) for fm in entries.values()))
edges = []
missing = []
for cid, (s, c) in claims.items():
    for d in c.get('depends_on') or []:
        if d in claims: edges.append((cid, d))
        else: missing.append((cid, d))
print('dependency edges', len(edges), 'missing targets', missing[:10])
within = sum(1 for a, b in edges if claims[a][0] == claims[b][0])
print('within entry', within, 'across entries', len(edges) - within)
out = collections.defaultdict(set); inn = collections.defaultdict(set)
for a, b in edges: out[a].add(b); inn[b].add(a)
nodeps = [c for c in claims if not out[c]]
unused = [c for c in claims if not inn[c]]
isolated = [c for c in claims if not out[c] and not inn[c]]
print('claims with no dependencies', len(nodeps), 'claims nothing depends on', len(unused), 'isolated', len(isolated))
multi = [c for c in claims if len(out[c]) > 1]
print('claims with more than one dependency', len(multi))
# cycles: Tarjan SCC
sys.setrecursionlimit(10000)
index = {}; low = {}; stack = []; on = set(); sccs = []; i = [0]
def strong(v):
    index[v] = low[v] = i[0]; i[0] += 1; stack.append(v); on.add(v)
    for w in out[v]:
        if w not in index: strong(w); low[v] = min(low[v], low[w])
        elif w in on: low[v] = min(low[v], index[w])
    if low[v] == index[v]:
        comp = []
        while True:
            w = stack.pop(); on.discard(w); comp.append(w)
            if w == v: break
        sccs.append(comp)
for v in claims:
    if v not in index: strong(v)
big = [c for c in sccs if len(c) > 1]
print('strongly connected components with more than one claim:', big)
# entry-level graph
eg = collections.defaultdict(set)
for a, b in edges:
    sa, sb = claims[a][0], claims[b][0]
    if sa != sb: eg[sa].add(sb)
for s in entries: print(s, '->', sorted(eg[s]))
# entry-level cycles
idx = {}; lw = {}; st = []; ons = set(); comps = []; j = [0]
def strong2(v):
    idx[v] = lw[v] = j[0]; j[0] += 1; st.append(v); ons.add(v)
    for w in eg[v]:
        if w not in idx: strong2(w); lw[v] = min(lw[v], lw[w])
        elif w in ons: lw[v] = min(lw[v], idx[w])
    if lw[v] == idx[v]:
        comp = []
        while True:
            w = st.pop(); ons.discard(w); comp.append(w)
            if w == v: break
        comps.append(comp)
for v in entries:
    if v not in idx: strong2(v)
print('entry-level strongly connected components:', [c for c in comps if len(c) > 1])
# weakly connected components among claims
par = {c: c for c in claims}
def find(x):
    while par[x] != x: par[x] = par[par[x]]; x = par[x]
    return x
for a, b in edges: par[find(a)] = find(b)
wc = collections.Counter(find(c) for c in claims)
sizes = sorted(wc.values(), reverse=True)
print('weak components', len(wc), 'sizes', sizes[:10])
# most depended on
print('most depended on:', sorted(((len(inn[c]), c) for c in claims), reverse=True)[:10])
# related links between entries
rel = {s: set(fm.get('related') or []) for s, fm in entries.items()}
asym = [(a, b) for a in rel for b in rel[a] if b in rel and a not in rel[b]]
print('related links', sum(len(v) for v in rel.values()), 'one-way related', len(asym))
# links in prose between entries
link = collections.Counter()
for f in sorted(glob.glob(os.path.join(FOLDER, '*.md'))):
    s = os.path.basename(f)[:-3]
    t = open(f, encoding='utf-8').read()
    for m in re.finditer(r'\]\(([a-z\-]+)(#[a-z0-9\-]+)?\)', t):
        if m.group(1) in entries and m.group(1) != s: link[(s, m.group(1))] += 1
print('prose links between entries', sum(link.values()), 'ordered pairs', len(link), 'of', len(entries) * (len(entries) - 1))
both = sum(1 for (a, b) in link if (b, a) in link)
print('pairs linked both ways', both // 2)
# objections count
print('unanswered objections listed', sum(len(c.get('objections') or []) for _, c in claims.values()))
print('levels', collections.Counter(c['level'] for _, c in claims.values()))
replies = collections.Counter((p.get('reply') or '').split(' ')[0] for fm in entries.values() for p in fm.get('positions') or [])
print('reply verbs', replies)
