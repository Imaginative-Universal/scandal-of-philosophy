// The map at /map/. Everything on it comes from assets/rhizome.json, which the build gathers
// from the entries (see _plugins/rhizome.rb).
//
// Each thing on the map has an inside: a smaller drawing of whatever it is connected with.
// Each connection has one too: the arguments and exchanges that make it. inside() below says
// what belongs in each, layout() arranges it in a circle of radius 1, and draw() paints a
// circle's contents once it is large enough on the screen. Nothing marks a deepest level, so
// a reader can go on zooming, and paths lead back to where they began.
(async () => {
  const $ = (id) => document.getElementById(id);
  const root = $('map'), canvas = $('map-canvas'), panel = $('map-panel'), trailBox = $('map-trail'), tip = $('map-tip');
  const ctx = canvas.getContext('2d');
  const base = (root.dataset.base || '').replace(/\/$/, '');
  let data;
  try {
    data = await (await fetch(root.dataset.src)).json();
  } catch {
    panel.replaceChildren(Object.assign(document.createElement('p'), { textContent: 'The map could not be loaded. Reload the page to try again.' }));
    return;
  }

  // ---------------------------------------------------------------- the things on the map

  // The entries' front matter has straight quotation marks; the site's pages set curly ones.
  const curly = (s) => s.replace(/(^|[\s([—–*])"/g, '$1“').replace(/"/g, '”').replace(/(^|[\s([—–*“])'/g, '$1‘').replace(/'/g, '’');
  const tidy = (v) => { for (const k in v) { if (typeof v[k] === 'string') v[k] = curly(v[k]); else if (v[k] && typeof v[k] === 'object') tidy(v[k]); } };
  tidy(data);
  // The entries cite one another's claims and questions by ID, which means nothing here, so show the label.
  const labelOf = new Map([...data.claims.map((c) => [c.id, c.g]), ...data.questions.map((v) => [v.id, v.g])]);
  const cited = (s) => s.replace(/\b[a-z][a-z-]*-[cq]\d+\b/g, (id) => (labelOf.get(id) ? `“${labelOf.get(id).replace(/“|”/g, (q) => (q === '“' ? '‘' : '’'))}”` : id));
  data.claims.forEach((c) => { c.t = cited(c.t); [...c.pr, ...c.ob].forEach((m) => { m.t = cited(m.t); }); });
  data.problems.forEach((q) => { q.t = cited(q.t); q.test = cited(q.test || ''); });
  data.questions.forEach((v) => { ['dt', 'cs', 'sd'].forEach((k) => { if (v[k]) v[k] = cited(v[k]); }); v.cn.forEach((m) => { m.t = cited(m.t); }); });

  const things = new Map(); // key -> { key, kind, text, short, ... }
  const add = (key, thing) => things.set(key, { key, ...thing });
  const plain = (s) => s.replace(/\*([^*]+)\*/g, '$1');
  const opening = (s) => { const w = plain(s).split(' '); return w.length > 11 ? w.slice(0, 10).join(' ').replace(/[,;:]$/, '') + '\u00a0…' : w.join(' '); };
  const E = (id) => 'e:' + id, P = (id) => 'p:' + id, C = (id) => 'c:' + id, G = (id) => 'g:' + id, V = (id) => 'v:' + id;

  const entryOf = new Map(data.entries.map((e) => [e.id, e]));
  data.entries.forEach((e) => add(E(e.id), { kind: 'entry', id: e.id, short: e.label, text: e.title, about: e.about, entry: e.id }));
  data.people.forEach((p) => add(P(p.id), { kind: 'person', id: p.id, short: p.name, text: p.full, n: p.n }));
  data.stances.forEach((s, i) => { s.key = 's:' + i; add(s.key, { kind: 'stance', short: s.t, text: s.t, entry: s.e, section: s.s, person: s.p, work: s.w, year: s.y, reply: s.r, answers: s.a, names: [...new Set([...s.a, ...s.m])] }); });
  data.claims.forEach((c) => {
    c.key = C(c.id);
    add(c.key, { kind: 'claim', id: c.id, short: c.g || opening(c.t), text: c.t, entry: c.e, section: c.s, level: c.l, status: c.st, withdrawn: !!c.x, proof: c.f, deps: c.d.map(C), names: c.p });
    c.parts = [];
    c.pr.forEach((m, i) => { const key = `m:${c.id}.${i}`; c.parts.push(key); add(key, { kind: 'premise', short: opening(m.t), text: m.t, entry: c.e, section: c.s, claim: c.key, names: m.p, cites: m.c.map(C) }); });
    c.ob.forEach((m, i) => { const key = `o:${c.id}.${i}`; c.parts.push(key); add(key, { kind: 'objection', short: opening(m.t), text: m.t, entry: c.e, section: c.s, claim: c.key, names: m.p, cites: m.c.map(C) }); });
  });
  data.problems.forEach((q) => { q.key = 'q:' + q.id; add(q.key, { kind: 'problem', id: q.id, short: opening(q.t), text: q.t, test: q.test, state: q.st, entry: q.e, names: q.p, bears: q.b.map(C) }); });
  data.passages.forEach((t, i) => { t.key = 't:' + i; add(t.key, { kind: 'passage', short: opening(t.t), text: t.t, entry: t.e, section: t.s, names: t.p, to: t.to }); });

  // A topic is a name under which several questions have been asked. Each question is a version
  // of it, with a date and with conditions. Undated ones come last.
  data.questions.sort((a, b) => (a.y ?? 9999) - (b.y ?? 9999));
  data.questions.forEach((v) => {
    v.key = V(v.id);
    const parts = v.cn.map((m) => `k:${v.id}.${m.n}`);
    add(v.key, { kind: 'version', id: v.id, short: v.g || opening(v.t), text: v.t, entry: v.e, year: v.y, when: v.wh, lasts: v.ps, topics: v.tp.map(G), names: v.p, parts });
    v.cn.forEach((m, i) => add(parts[i], { kind: 'condition', short: opening(m.t), text: m.t, entry: v.e, version: v.key, names: m.p, cites: m.c.map(C), denied: m.no.map(C) }));
  });
  data.topics = data.topics.filter((t) => data.questions.some((v) => v.tp.includes(t.id)));
  data.topics.forEach((t) => add(G(t.id), { kind: 'topic', id: t.id, short: t.name, text: t.name }));
  const versionsOf = (id) => data.questions.filter((v) => v.tp.includes(id));
  const LASTS = { lasting: 'still asked in the same sense', lapsed: 'no longer asked in the same sense', disputed: 'whether it is still the same question is disputed', unknown: 'it is not known whether it is still asked in the same sense' };

  const T = (key) => things.get(key);
  const claimOf = new Map(data.claims.map((c) => [c.key, c]));
  const dependents = new Map();
  data.claims.forEach((c) => T(c.key).deps.forEach((d) => dependents.set(d, [...(dependents.get(d) || []), c.key])));
  const namedIn = (c) => new Set([...c.p, ...c.pr.flatMap((m) => m.p)]);
  data.claims.forEach((c) => { c.names = namedIn(c); });
  const answering = (r) => /Reject|Critici|Answer|Correct/.test(r || '');
  const pairOf = (a, b) => (a < b ? a + '|' + b : b + '|' + a);
  const together = new Map(data.pairs.map(([a, b, n]) => [pairOf(a, b), n]));
  const replies = new Map(); // pair -> stances in which one answers the other
  data.stances.forEach((s) => s.a.forEach((b) => { const k = pairOf(s.p, b); replies.set(k, [...(replies.get(k) || []), s]); }));
  const entriesOf = (p) => new Set(data.stances.filter((s) => s.p === p).map((s) => s.e));

  // ------------------------------------------------------------ connections and insides

  // A connection is written "a~b". For claims, a is the one that rests on b.
  const ends = (key) => key.split('~');
  const isLink = (key) => key.includes('~');
  const by = (f) => (a, b) => f(b) - f(a);

  function collector(self) {
    const nodes = new Map(), links = new Map();
    const api = {
      node(key, weight = 1, place) { if (key !== self && T(key) && !nodes.has(key)) nodes.set(key, { key, weight, ...place }); return api; },
      link(a, b, n = 1, tone = '') {
        const known = (k) => nodes.has(k) || (k === self && !isLink(self)); // a thing may be tied to what surrounds it
        if (a === b || !known(a) || !known(b)) return api;
        const key = links.has(b + '~' + a) ? b + '~' + a : a + '~' + b, old = links.get(key);
        if (old) { old.n += n; old.tone ||= tone; } else links.set(key, { key, a: key === a + '~' + b ? a : b, b: key === a + '~' + b ? b : a, n, tone });
        return api;
      },
      has: (key) => nodes.has(key),
      size: () => nodes.size,
      done: () => ({ nodes: [...nodes.values()], links: [...links.values()] }),
    };
    return api;
  }
  const joinPeople = (box, people, least = 2) => people.forEach((a, i) => people.slice(i + 1).forEach((b) => {
    const k = pairOf(a, b), r = replies.get(k) || [], n = together.get(k) || 0;
    if (r.length || n >= least) box.link(P(a), P(b), r.length * 2 + n, r.some((s) => answering(s.r)) ? 'against' : '');
  }));
  const passagesWith = (test, most) => data.passages.filter(test).slice(0, most);

  const memo = new Map();
  function inside(key) {
    if (!memo.has(key)) memo.set(key, isLink(key) ? between(key) : around(key));
    return memo.get(key);
  }

  function around(key) {
    const box = collector(key);
    if (key === 'root') {
      data.entries.forEach((e) => box.node(E(e.id), 11));
      const people = data.people.filter((p) => entriesOf(p.id).size > 1 || p.n > 8).map((p) => p.id);
      people.forEach((p) => box.node(P(p), 0.7 + Math.min(7, T(P(p)).n / 16)));
      data.links.forEach(([a, b, n]) => { if (n > 3) box.link(E(a), E(b), n); });
      data.claims.forEach((c) => T(c.key).deps.forEach((d) => { if (T(d).entry !== c.e) box.link(E(c.e), E(T(d).entry), 2); }));
      data.stances.forEach((s) => box.link(P(s.p), E(s.e), 1));
      joinPeople(box, people, 3);
      data.topics.forEach((t) => box.node(G(t.id), 7));
      data.questions.forEach((v) => v.tp.forEach((g, i) => {
        box.link(G(g), E(v.e), 2);
        v.tp.slice(i + 1).forEach((h) => box.link(G(g), G(h), 2));
        new Set([...v.p, ...v.cn.flatMap((m) => m.p)]).forEach((p) => box.link(P(p), G(g), 1));
      }));
      return box.done();
    }
    const t = T(key);
    if (t.kind === 'topic') {
      timeline(versionsOf(t.id)).forEach(([v, at]) => box.node(v.key, 1, { at }));
    } else if (t.kind === 'version') {
      const v = data.questions.find((o) => o.key === key);
      // The conditions that give rise to a question sit below it, and what answers it sits above.
      t.parts.forEach((k) => box.node(k, 2.6, { y0: 0.6 }));
      const answers = data.claims.filter((c) => c.a.includes(t.id) && !c.x);
      answers.slice(0, 12).forEach((c) => box.node(c.key, 2, { y0: -0.6 }));
      t.parts.forEach((k) => [...T(k).cites, ...T(k).denied].forEach((c) => box.node(c, 2, { y0: 0 })));
      t.topics.forEach((g) => box.node(g, 1.6, { x0: 0.8, y0: -0.1 }));
      box.node(E(t.entry), 1.6, { x0: -0.8, y0: -0.1 });
      [...new Set([...t.names, ...v.cn.flatMap((m) => m.p)])].forEach((p) => box.node(P(p), 1));
      answers.forEach((c) => { box.link(c.key, key); c.d.forEach((d) => box.link(c.key, C(d))); });
      t.parts.forEach((k) => tieCondition(box, k));
      t.names.forEach((p) => box.link(P(p), key));
    } else if (t.kind === 'entry') {
      const claims = data.claims.filter((c) => c.e === t.id);
      claims.forEach((c) => box.node(c.key, 3));
      const people = [...new Set(data.stances.filter((s) => s.e === t.id).map((s) => s.p))];
      people.forEach((p) => box.node(P(p), 1.2));
      data.problems.filter((q) => q.e === t.id && !q.b.length).forEach((q) => box.node(q.key, 1));
      data.questions.filter((v) => v.e === t.id || claims.some((c) => c.a.includes(v.id))).forEach((v) => box.node(v.key, 2.6));
      claims.forEach((c) => {
        T(c.key).deps.forEach((d) => { if (T(d).entry !== t.id) box.node(E(T(d).entry), 1.8); });
        (dependents.get(c.key) || []).forEach((d) => { if (T(d).entry !== t.id) box.node(E(T(d).entry), 1.8); });
      });
      claims.forEach((c) => {
        T(c.key).deps.forEach((d) => (T(d).entry === t.id ? box.link(c.key, d, 2) : box.link(c.key, E(T(d).entry), 1)));
        (dependents.get(c.key) || []).forEach((d) => { if (T(d).entry !== t.id) box.link(E(T(d).entry), c.key, 1); });
        c.names.forEach((p) => box.link(P(p), c.key, 1));
        c.a.forEach((v) => box.link(c.key, V(v), 1));
      });
      data.questions.forEach((v) => [...v.p, ...v.cn.flatMap((m) => m.p)].forEach((p) => box.link(P(p), v.key)));
      joinPeople(box, people);
      data.links.forEach(([a, b, n]) => { if (a === t.id) box.link(key, E(b), n); if (b === t.id) box.link(key, E(a), n); });
    } else if (t.kind === 'person') {
      const own = data.stances.filter((s) => s.p === t.id), about = data.stances.filter((s) => s.a.includes(t.id));
      own.forEach((s) => box.node(s.key, 2.4));
      entriesOf(t.id).forEach((e) => box.node(E(e), 2));
      const others = new Map();
      data.people.forEach((p) => { const k = pairOf(p.id, t.id), n = (replies.get(k) || []).length * 3 + (together.get(k) || 0); if (n > 0 && p.id !== t.id) others.set(p.id, n); });
      [...others.keys()].sort(by((p) => others.get(p))).slice(0, 12).forEach((p) => box.node(P(p), 1 + Math.min(2, others.get(p) / 4)));
      about.slice(0, 8).forEach((s) => box.node(s.key, 1.5));
      data.questions.filter((v) => v.p.includes(t.id)).forEach((v) => { box.node(v.key, 1.8); box.link(key, v.key); box.link(v.key, E(v.e)); });
      const named = data.claims.filter((c) => c.p.includes(t.id) && !c.x);
      named.slice(0, own.length > 6 ? 3 : 8).forEach((c) => box.node(c.key, 1.6));
      if (box.size() < 6) passagesWith((x) => x.p.includes(t.id), 4).forEach((x) => box.node(x.key, 1.4));
      own.forEach((s) => { box.link(s.key, E(s.e)); s.a.forEach((b) => box.link(s.key, P(b), 2, answering(s.r) ? 'against' : '')); });
      about.forEach((s) => box.link(P(s.p), s.key, 1));
      others.forEach((n, p) => { const pair = replies.get(pairOf(p, t.id)) || []; box.link(key, P(p), n, pair.some((s) => answering(s.r)) ? 'against' : ''); });
      named.forEach((c) => box.link(c.key, E(c.e)));
      passagesWith((x) => box.has(x.key), 9).forEach((x) => { box.link(x.key, E(x.e)); x.p.forEach((p) => box.link(x.key, P(p))); });
    } else if (t.kind === 'claim') {
      const c = claimOf.get(key);
      // What the claim rests on sits below it, and what rests on it sits above.
      t.deps.forEach((d) => box.node(d, 2.2, { y0: 0.8 }));
      (dependents.get(key) || []).forEach((d) => box.node(d, 2.2, { y0: -0.8 }));
      c.parts.forEach((m) => box.node(m, 2.6, T(m).kind === 'premise' ? { y0: 0.45 } : { x0: 0.8, y0: -0.2 }));
      data.problems.filter((q) => q.b.includes(c.id)).forEach((q) => box.node(q.key, 1.8, { x0: -0.7, y0: -0.4 }));
      [...new Set([...c.names, ...c.ob.flatMap((m) => m.p)])].forEach((p) => box.node(P(p), 1.1));
      box.node(E(c.e), 1.6, { x0: -0.8, y0: -0.1 });
      c.a.forEach((v) => { box.node(V(v), 2.2, { x0: 0.6, y0: -0.6 }); box.link(key, V(v), 2); });
      data.questions.forEach((v) => T(v.key).parts.forEach((k) => {
        if (![...T(k).cites, ...T(k).denied].includes(key)) return;
        box.node(k, 2, { x0: 0.7, y0: 0.2 }).node(v.key, 1.8);
        box.link(key, k, 1, T(k).denied.includes(key) ? 'against' : ''); box.link(k, v.key);
      }));
      c.parts.forEach((m) => { T(m).names.forEach((p) => box.link(m, P(p), 1, T(m).kind === 'objection' ? 'against' : '')); T(m).cites.forEach((d) => box.link(m, d)); });
      t.deps.forEach((a) => t.deps.forEach((b) => { if (T(a).deps.includes(b)) box.link(a, b); }));
      t.deps.forEach((d) => box.link(key, d, 2));
      (dependents.get(key) || []).forEach((d) => box.link(d, key, 2));
      c.names.forEach((p) => { if (c.p.includes(p)) box.link(P(p), key); });
      data.problems.forEach((q) => { if (box.has(q.key)) q.b.forEach((d) => box.link(q.key, C(d))); });
    } else if (t.kind === 'condition') {
      box.node(t.version, 2.6).node(E(t.entry), 2);
      [...t.cites, ...t.denied].forEach((c) => box.node(c, 2.4));
      t.names.forEach((p) => box.node(P(p), 1.6));
      T(t.version).parts.forEach((k) => box.node(k, 1.8));
      tieCondition(box, key);
      T(t.version).parts.forEach((k) => tieCondition(box, k));
      joinPeople(box, t.names, 1);
      box.link(t.version, E(t.entry));
    } else {
      // A premise, an objection, a problem, a position, or a passage.
      box.node(E(t.entry), 2);
      if (t.claim) box.node(t.claim, 2.6);
      if (t.person) box.node(P(t.person), 2);
      (t.names || []).forEach((p) => box.node(P(p), 1.6));
      [...(t.cites || []), ...(t.bears || [])].forEach((c) => box.node(c, 2.2));
      (t.to || []).forEach((e) => box.node(E(e), 2));
      if (t.kind === 'stance') {
        data.stances.filter((s) => s.e === t.entry && s.s === t.section && s.key !== key).slice(0, 5).forEach((s) => box.node(s.key, 1.8).node(P(s.p), 1));
        passagesWith((x) => x.e === t.entry && x.p.includes(t.person), 3).forEach((x) => box.node(x.key, 1.8));
      }
      if (t.section) data.claims.filter((c) => c.e === t.entry && c.s === t.section).slice(0, 4).forEach((c) => box.node(c.key, 2));
      const people = [...(t.names || []), ...(t.person ? [t.person] : [])];
      const { nodes } = box.done();
      nodes.forEach(({ key: k }) => {
        const x = T(k);
        if (x.kind === 'stance') { box.link(P(x.person), k); x.answers.forEach((p) => box.link(k, P(p), 1, answering(x.reply) ? 'against' : '')); }
        if (x.kind === 'claim') { claimOf.get(k).names.forEach((p) => box.link(P(p), k)); x.deps.forEach((d) => box.link(k, d)); if (!people.length) box.link(k, E(x.entry)); }
        if (x.kind === 'passage') x.names.forEach((p) => box.link(k, P(p)));
      });
      joinPeople(box, people, 1);
      people.forEach((p) => box.link(P(p), E(t.entry)));
    }
    return box.done();
  }

  function tieCondition(box, k) {
    const t = T(k);
    box.link(t.version, k, 2);
    t.cites.forEach((c) => box.link(c, k));
    t.denied.forEach((c) => box.link(c, k, 2, 'against'));
    t.names.forEach((p) => box.link(P(p), k));
  }

  // Where a topic's questions go: around its name in order of date, clockwise from the lower left.
  // The gap at the bottom separates the last from the first.
  function timeline(list) {
    const step = list.length > 1 ? Math.min(90, 260 / (list.length - 1)) : 90, far = 0.66;
    const r = Math.min(0.29, far * Math.sin((step * Math.PI) / 360) * 0.86);
    return list.map((v, i) => { const turn = ((270 + (i - (list.length - 1) / 2) * step) * Math.PI) / 180; return [v, { x: far * Math.cos(turn), y: far * Math.sin(turn), r, turn }]; });
  }

  // What lies between two things. The two ends come first and sit at opposite sides.
  function between(key) {
    const [a, b] = ends(key), x = T(a), y = T(b), box = collector(key);
    box.node(a, 3, { fixed: -1 }).node(b, 3, { fixed: 1 });
    const kinds = [x.kind, y.kind].sort().join(' ');
    const person = x.kind === 'person' ? x : y.kind === 'person' ? y : null, other = person === x ? y : x;
    const show = (list, w = 2) => list.forEach((t) => box.node(t.key, w));
    const passages = (list) => { show(list, 2); list.forEach((t) => { box.link(a, t.key); box.link(t.key, b); }); };

    const topic = x.kind === 'topic' ? x : y.kind === 'topic' ? y : null, version = x.kind === 'version' ? x : y.kind === 'version' ? y : null;
    const against = (k, c) => (T(k).denied.includes(c) ? 'against' : '');
    if (topic) {
      // The questions under a topic that belong to the other end, or to both of two topics.
      const o = topic === x ? y : x;
      const about = (v) => (o.kind === 'topic' ? v.tp.includes(o.id) : o.kind === 'entry' ? v.e === o.id : o.kind === 'person' ? v.p.includes(o.id) || v.cn.some((m) => m.p.includes(o.id)) : false);
      versionsOf(topic.id).filter(about).forEach((v) => {
        box.node(v.key, 2.8); box.link(topic.key, v.key, 2);
        const parts = T(v.key).parts.filter((k) => o.kind === 'person' && T(k).names.includes(o.id));
        parts.forEach((k) => { box.node(k, 2); box.link(v.key, k); box.link(k, o.key); });
        if (!parts.length || v.p.includes(o.id)) box.link(v.key, o.key, 2);
        if (o.kind === 'entry') data.claims.filter((c) => c.e === o.id && c.a.includes(v.id)).slice(0, 5).forEach((c) => { box.node(c.key, 2); box.link(c.key, v.key); box.link(c.key, o.key); });
      });
    } else if (version) {
      const o = version === x ? y : x;
      if (o.kind === 'claim') {
        claimOf.get(o.key).parts.filter((m) => T(m).kind === 'premise').slice(0, 5).forEach((m) => { box.node(m, 2.2); box.link(o.key, m); box.link(m, version.key); });
      } else if (o.kind === 'entry') {
        data.claims.filter((c) => c.e === o.id && c.a.includes(version.id)).slice(0, 7).forEach((c) => { box.node(c.key, 2.2); box.link(c.key, version.key); box.link(c.key, o.key); });
      } else if (o.kind === 'condition') {
        [...o.cites, ...o.denied].forEach((c) => { box.node(c, 2.2); box.link(c, o.key, 1, against(o.key, c)); });
        o.names.forEach((p) => { box.node(P(p), 1.4); box.link(P(p), o.key); });
      }
      if (o.kind !== 'condition') version.parts.filter((k) => o.kind !== 'person' || T(k).names.includes(o.id)).forEach((k) => {
        box.node(k, 2.2); box.link(version.key, k);
        if (o.kind === 'person') box.link(k, o.key);
        if (o.kind === 'claim' && [...T(k).cites, ...T(k).denied].includes(o.key)) box.link(o.key, k, 2, against(k, o.key));
      });
    } else if (kinds === 'person person') {
      const pair = [...(replies.get(pairOf(x.id, y.id)) || [])];
      // Two entries may record the same reply, so each work's reply counts once.
      const same = (s) => `${s.p}|${s.w}|${s.r}`, list = [];
      pair.forEach((s) => { if (!list.some((o) => same(o) === same(s))) list.push(s); });
      pair.splice(0, pair.length, ...list);
      // The positions being answered: those the other holds in the same entry and section, or at least entry.
      pair.forEach((s) => {
        const who = s.p === x.id ? y.id : x.id, held = data.stances.filter((o) => o.p === who && o.e === s.e && !list.includes(o) && (o.y ?? 0) <= (s.y ?? 0));
        const best = held.find((o) => o.s === s.s) || held[held.length - 1];
        if (best && !list.some((o) => o.p === best.p && o.w === best.w)) list.push(best);
      });
      show(list.slice(0, 9), 2.4);
      list.forEach((s) => (s.p === x.id ? box.link(a, s.key, 1) : box.link(b, s.key, 1)));
      pair.forEach((s) => {
        const target = list.filter((o) => o.p !== s.p && (o.y ?? 0) <= (s.y ?? 0)).pop();
        const tone = answering(s.r) ? 'against' : '';
        if (target) box.link(s.key, target.key, 2, tone); else box.link(s.key, s.p === x.id ? b : a, 2, tone);
      });
      passages(passagesWith((t) => t.p.includes(x.id) && t.p.includes(y.id), 5));
      const claims = data.claims.filter((c) => !c.x && c.names.has(x.id) && c.names.has(y.id)).slice(0, 4);
      claims.forEach((c) => { box.node(c.key, 2.2); box.link(a, c.key); box.link(c.key, b); });
    } else if (kinds === 'entry entry') {
      data.claims.forEach((c) => T(c.key).deps.forEach((d) => {
        const e = E(c.e), f = E(T(d).entry);
        if ((e === a && f === b) || (e === b && f === a)) { box.node(c.key, 2.6).node(d, 2.6); box.link(e, c.key); box.link(c.key, d, 2); box.link(d, f); }
      }));
      data.claims.forEach((c) => c.a.forEach((id) => {
        const e = E(c.e), f = E(T(V(id)).entry);
        if ((e === a && f === b) || (e === b && f === a)) { box.node(c.key, 2.2).node(V(id), 2.6); box.link(e, c.key); box.link(c.key, V(id), 2); box.link(V(id), f); }
      }));
      const shared = data.people.filter((p) => { const s = entriesOf(p.id); return s.has(x.id) && s.has(y.id); }).sort(by((p) => p.n)).slice(0, 9);
      shared.forEach((p) => { box.node(P(p.id), 1.2); box.link(a, P(p.id)); box.link(P(p.id), b); });
      joinPeople(box, shared.map((p) => p.id));
      const say = passagesWith((t) => (t.e === x.id && t.to.includes(y.id)) || (t.e === y.id && t.to.includes(x.id)), 4);
      passages(say);
    } else if (kinds === 'entry person') {
      show(data.stances.filter((s) => s.p === person.id && s.e === other.id), 2.6);
      const claims = data.claims.filter((c) => c.e === other.id && !c.x && c.names.has(person.id)).slice(0, 7);
      show(claims, 2.2);
      data.stances.filter((s) => box.has(s.key)).forEach((s) => { box.link(P(person.id), s.key); box.link(s.key, E(other.id)); });
      claims.forEach((c) => { box.link(P(person.id), c.key); box.link(c.key, E(other.id)); });
      passages(passagesWith((t) => t.e === other.id && t.p.includes(person.id), 4));
    } else if (kinds === 'claim claim') {
      const upper = claimOf.get(a), lower = claimOf.get(b);
      const uses = upper.parts.filter((m) => T(m).kind === 'premise');
      const citing = uses.filter((m) => T(m).cites.includes(b));
      (citing.length ? citing : uses).forEach((m) => { box.node(m, 2.4); box.link(a, m); box.link(m, b); });
      lower.parts.filter((m) => T(m).kind === 'objection').slice(0, 4).forEach((m) => { box.node(m, 2); box.link(m, b, 1, 'against'); });
      [...upper.names].filter((p) => lower.names.has(p)).forEach((p) => { box.node(P(p), 1.2); box.link(a, P(p)); box.link(P(p), b); });
      data.problems.filter((q) => q.b.includes(upper.id) && q.b.includes(lower.id)).forEach((q) => { box.node(q.key, 1.8); box.link(q.key, a); box.link(q.key, b); });
    } else if (kinds === 'claim entry') {
      const c = x.kind === 'claim' ? x : y, e = c === x ? y : x;
      [...c.deps, ...(dependents.get(c.key) || [])].filter((d) => T(d).entry === e.id).forEach((d) => { box.node(d, 2.4); c.deps.includes(d) ? box.link(c.key, d, 2) : box.link(d, c.key, 2); box.link(d, e.key); });
      if (c.entry === e.id) passages(passagesWith((t) => t.e === e.id && t.s === c.section, 3));
    } else if (kinds === 'claim person') {
      const c = claimOf.get(other.key);
      c.parts.filter((m) => T(m).names.includes(person.id)).forEach((m) => { box.node(m, 2.4); box.link(P(person.id), m, 1, T(m).kind === 'objection' ? 'against' : ''); box.link(m, c.key); });
      data.stances.filter((s) => s.p === person.id && s.e === c.e).slice(0, 4).forEach((s) => { box.node(s.key, 2); box.link(P(person.id), s.key); box.link(s.key, c.key); });
      passages(passagesWith((t) => t.e === c.e && t.p.includes(person.id) && t.s === c.s, 2));
    } else if (person) {
      // A person and a premise, objection, position, passage, or problem.
      const e = other.entry;
      const list = data.stances.filter((s) => s.p === person.id && s.e === e && s.key !== other.key).slice(0, 3);
      list.forEach((s) => { box.node(s.key, 2); box.link(P(person.id), s.key); box.link(s.key, other.key); });
      const near = data.passages.filter((t) => t.key !== other.key && t.e === e && t.p.includes(person.id));
      const second = other.person && other.person !== person.id ? near.filter((t) => t.p.includes(other.person)) : [];
      passages((second.length ? second : near.filter((t) => t.s === other.section).concat(near)).filter((t, i, l) => l.indexOf(t) === i).slice(0, 2));
    } else {
      const c = [x, y].find((t) => t.kind === 'claim');
      if (c) claimOf.get(c.key).parts.filter((m) => m !== a && m !== b).slice(0, 5).forEach((m) => { box.node(m, 2); box.link(m, c.key, 1, T(m).kind === 'objection' ? 'against' : ''); });
      const s = [x, y].find((t) => t.person);
      if (s) passages(passagesWith((t) => t.e === s.entry && t.p.includes(s.person) && t.key !== a && t.key !== b, 3));
    }
    const out = box.done();
    return out.nodes.length > 2 ? out : { nodes: [], links: [] };
  }

  // ------------------------------------------------------------------------- arrangement

  function random(seed) {
    let h = 2166136261;
    for (const ch of seed) h = Math.imul(h ^ ch.charCodeAt(0), 16777619);
    return () => { h = Math.imul(h ^ (h >>> 15), 2246822507); h = Math.imul(h ^ (h >>> 13), 3266489909); return ((h ^= h >>> 16) >>> 0) / 4294967296; };
  }
  const HOLE = 0.3; // radius kept clear in the middle of a thing for its own words
  let aspect = 1;

  // Arranges the inside of a thing in a circle of radius 1 (the whole map: an oval).
  const layouts = new Map();
  function layout(key) {
    if (layouts.has(key)) return layouts.get(key);
    const { nodes, links } = inside(key), rnd = random(key), whole = key === 'root', link = isLink(key);
    const wide = whole ? aspect : 1, hole = whole || link ? 0 : HOLE;
    const total = nodes.reduce((s, n) => s + n.weight, 0) || 1;
    const share = whole ? 0.25 : link ? 0.36 : 0.34;
    const dots = nodes.map((n, i) => {
      const turn = i * 2.39996 + rnd() * 0.5, far = hole + (0.92 - hole) * Math.sqrt((i + 0.5) / nodes.length);
      const r = Math.min(link ? 0.23 : 0.26, Math.sqrt((share * wide * n.weight) / total));
      const d = { key: n.key, r, x: Math.cos(turn) * far * wide, y: Math.sin(turn) * far, x0: n.x0, y0: n.y0, vx: 0, vy: 0 };
      if (n.at) Object.assign(d, n.at, { still: true });
      else if (n.fixed) Object.assign(d, { r: 0.17, x: n.fixed * 0.8, y: 0, still: true });
      else if (n.y0 !== undefined) { d.x = (n.x0 ?? (rnd() - 0.5) * 1.2); d.y = n.y0 + (rnd() - 0.5) * 0.2; }
      return d;
    });
    const at = new Map(dots.map((d) => [d.key, d]));
    if (hole) at.set(key, { key, x: 0, y: 0, r: hole * 0.72, vx: 0, vy: 0 });
    const ties = links.map((l) => ({ ...l, A: at.get(l.a), B: at.get(l.b) }));
    const degree = new Map();
    ties.forEach((l) => [l.a, l.b].forEach((k) => degree.set(k, (degree.get(k) || 0) + 1)));
    const steps = 340, gap = whole ? 0.028 : 0.035;
    for (let s = 0; s < steps; s++) {
      const heat = 1 - s / steps;
      for (const l of ties) {
        if (l.a === key || l.b === key) continue;
        const dx = l.B.x - l.A.x, dy = l.B.y - l.A.y, d = Math.hypot(dx, dy) || 1e-6;
        const want = l.A.r + l.B.r + (whole ? 0.12 : 0.16);
        const f = ((d - want) / d) * 0.09 * heat * Math.min(1, 0.4 + l.n / 8) / Math.sqrt(Math.min(degree.get(l.a), degree.get(l.b)));
        l.A.vx += dx * f; l.A.vy += dy * f; l.B.vx -= dx * f; l.B.vy -= dy * f;
      }
      for (let i = 0; i < dots.length; i++) for (let j = i + 1; j < dots.length; j++) {
        const p = dots[i], q = dots[j], dx = q.x - p.x || 1e-4, dy = q.y - p.y || 1e-4, d = Math.hypot(dx, dy);
        const near = p.r + q.r + gap, push = (d < near ? ((near - d) / d) * 0.42 : 0) + (heat * 0.0011 * (whole ? 1.4 : 1)) / (d * d + 0.01) / d;
        p.vx -= dx * push; p.vy -= dy * push; q.vx += dx * push; q.vy += dy * push;
      }
      for (const p of dots) {
        if (p.still) { p.vx = p.vy = 0; continue; }
        if (p.y0 !== undefined) p.vy += (p.y0 * 0.85 - p.y) * 0.05 * heat;
        if (p.x0 !== undefined) p.vx += (p.x0 * 0.85 - p.x) * 0.05 * heat;
        p.x += p.vx * 0.7; p.y += p.vy * 0.7; p.vx *= 0.35; p.vy *= 0.35;
        const c = Math.hypot(p.x / wide, p.y) || 1e-6, most = 0.97 - p.r, least = hole + p.r;
        if (c > most) { p.x *= most / c; p.y *= most / c; } else if (hole && c < least) { p.x *= least / c; p.y *= least / c; }
      }
    }
    // The knot of a connection sits near its middle, bent away from whatever is in the way.
    const knots = ties.map((l) => {
      const dx = l.B.x - l.A.x, dy = l.B.y - l.A.y, d = Math.hypot(dx, dy) || 1e-6, ux = dx / d, uy = dy / d;
      const mid = (l.A.r + (d - l.B.r)) / 2, bend = (rnd() - 0.5) * 0.22 * d;
      const k = { x: l.A.x + ux * mid - uy * bend, y: l.A.y + uy * mid + ux * bend };
      const home = { ...k };
      return Object.assign(k, { home, ux, uy, l, open: inside(l.key).nodes.length > 0 });
    });
    for (let s = 0; s < 60; s++) for (const k of knots) {
      for (const p of dots) { if (p === k.l.A || p === k.l.B) continue; const dx = k.x - p.x, dy = k.y - p.y, d = Math.hypot(dx, dy) || 1e-6, near = p.r + 0.022; if (d < near) { k.x += (dx / d) * (near - d) * 0.5; k.y += (dy / d) * (near - d) * 0.5; } }
      if (hole) { const d = Math.hypot(k.x, k.y) || 1e-6; if (d < hole) { k.x *= hole / d; k.y *= hole / d; } }
      if (s % 2) for (const o of knots) { if (o === k) continue; const dx = k.x - o.x, dy = k.y - o.y, d = Math.hypot(dx, dy) || 1e-6; if (d < 0.034) { k.x += (dx / d) * (0.034 - d) * 0.4; k.y += (dy / d) * (0.034 - d) * 0.4; } }
      k.x += (k.home.x - k.x) * 0.04; k.y += (k.home.y - k.y) * 0.04;
    }
    for (const k of knots) {
      let room = Math.min(0.1, 0.99 - Math.hypot(k.x / wide, k.y));
      for (const p of dots) room = Math.min(room, Math.hypot(k.x - p.x, k.y - p.y) - p.r);
      for (const o of knots) if (o !== k) room = Math.min(room, Math.hypot(k.x - o.x, k.y - o.y) * 0.48);
      k.r = Math.max(0.0035, room * 0.85) * (k.l.n > 1 ? 1 : 0.8);
    }
    const out = {
      nodes: dots.map(({ key: k, x, y, r, turn }) => ({ key: k, x, y, r, turn })),
      links: knots.map((k) => ({ key: k.l.key, a: k.l.a, b: k.l.b, n: k.l.n, tone: k.l.tone, x: k.x, y: k.y, r: k.r, open: k.open })),
    };
    layouts.set(key, out);
    return out;
  }

  // One appearance of a thing. The same thing can appear in many places at once.
  let world;
  function place(key, up, x, y, r, turn) { return { key, up, x, y, r, turn, depth: up ? up.depth + 1 : 0, kids: null }; }
  function kids(it) {
    if (it.kids) return it.kids;
    const { nodes, links } = layout(it.key), cos = Math.cos(it.turn), sin = Math.sin(it.turn);
    const spin = (n) => [n.x * cos - n.y * sin, n.x * sin + n.y * cos];
    const list = nodes.map((n) => Object.assign(place(n.key, it, ...spin(n), n.r, 0), { bearing: n.turn })), at = new Map(list.map((n) => [n.key, n]));
    if (!isLink(it.key) && it.up) at.set(it.key, { key: it.key, x: 0, y: 0, r: HOLE * 0.72, hub: true });
    const ties = links.map((l) => {
      const A = at.get(l.a), B = at.get(l.b), k = place(l.key, it, ...spin(l), l.r, Math.atan2(B.y - A.y, B.x - A.x));
      return Object.assign(k, { A, B, n: l.n, tone: l.tone, open: l.open });
    });
    return (at.delete(it.key), it.kids = { nodes: list, links: ties, at });
  }
  const child = (it, key) => { const k = kids(it); return k.at.get(key) || k.links.find((l) => l.key === key || l.key === ends(key).reverse().join('~')); };

  // ----------------------------------------------------------------------------- camera

  // cam.in is the smallest thing whose circle covers the screen; x, y, and k (pixels to one
  // unit) are measured in that thing's own circle, so numbers stay small at any depth.
  const cam = { in: null, x: 0, y: 0, k: 1 };
  let W = 0, H = 0, S = 0, flight = null, dirty = true, grown = 0;
  const still = matchMedia('(prefers-reduced-motion: reduce)');
  const covers = (x, y, r) => Math.hypot(Math.abs(x) + W / 2, Math.abs(y) + H / 2) < r;

  function settle() {
    for (let i = 0; i < 60; i++) {
      const it = cam.in;
      if (it.up && !covers(-cam.x * cam.k, -cam.y * cam.k, cam.k)) { cam.x = it.x + cam.x * it.r; cam.y = it.y + cam.y * it.r; cam.k /= it.r; cam.in = it.up; continue; }
      const { nodes, links } = kids(it);
      const off = (n) => Math.hypot(n.x - cam.x, n.y - cam.y) / n.r;
      const next = [...nodes, ...links].filter((n) => n.r * cam.k > S && covers((n.x - cam.x) * cam.k, (n.y - cam.y) * cam.k, n.r * cam.k) && (!isLink(n.key) || n.open)).sort((a, b) => off(a) - off(b))[0];
      if (!next) break;
      cam.x = (cam.x - next.x) / next.r; cam.y = (cam.y - next.y) / next.r; cam.k *= next.r; cam.in = next;
    }
    if (!cam.in.up) {
      cam.k = Math.max(cam.k, S * 0.8);
      const mx = aspect * 1.1, my = 1.1;
      cam.x = Math.max(-mx, Math.min(mx, cam.x)); cam.y = Math.max(-my, Math.min(my, cam.y));
    }
    dirty = true;
  }
  const line = (it) => { const l = []; for (; it; it = it.up) l.unshift(it); return l; };
  // Position and scale of a thing's circle, measured in the circle of one of the things around it.
  function within(it, top) { let x = 0, y = 0, r = 1; for (; it !== top; it = it.up) { x = it.x + x * it.r; y = it.y + y * it.r; r *= it.r; } return { x, y, r }; }

  function fly(it, quick) {
    const a = line(cam.in), b = line(it);
    let i = 0; while (a[i + 1] && a[i + 1] === b[i + 1]) i++;
    const top = a[i], from = within(cam.in, top), to = within(it, top);
    const u0 = [from.x + cam.x * from.r, from.y + cam.y * from.r, W / (cam.k / from.r)];
    const u1 = it === world ? [0, 0, W / fitWhole()] : [to.x, to.y, (W * to.r) / (S * 0.97)];
    if (still.matches || quick) { flight = rest = null; Object.assign(cam, { in: top, x: u1[0], y: u1[1], k: W / u1[2] }); settle(); return wake(); }
    // The smooth path of van Wijk and Nuij (2003): it backs out, crosses, and goes in again.
    const rho = 1.3, dx = u1[0] - u0[0], dy = u1[1] - u0[1], d2 = dx * dx + dy * dy, d1 = Math.sqrt(d2);
    let path, length;
    if (d1 < 1e-9 * u0[2]) { length = Math.abs(Math.log(u1[2] / u0[2])) / rho; path = (s) => [u0[0] + dx * s, u0[1] + dy * s, u0[2] * Math.exp(Math.log(u1[2] / u0[2]) * s)]; }
    else {
      const b0 = (u1[2] ** 2 - u0[2] ** 2 + rho ** 4 * d2) / (2 * u0[2] * rho ** 2 * d1), b1 = (u1[2] ** 2 - u0[2] ** 2 - rho ** 4 * d2) / (2 * u1[2] * rho ** 2 * d1);
      const r0 = -Math.asinh(b0), r1 = -Math.asinh(b1);
      length = (r1 - r0) / rho;
      path = (s) => { const t = s * length, c = Math.cosh(r0), u = (u0[2] / (rho ** 2 * d1)) * (c * Math.tanh(rho * t + r0) - Math.sinh(r0)); return [u0[0] + u * dx, u0[1] + u * dy, (u0[2] * c) / Math.cosh(rho * t + r0)]; };
    }
    rest = null;
    flight = { top, path, start: performance.now(), time: Math.min(3000, 600 + length * 460), end: u1 };
    wake();
  }
  const fitWhole = () => Math.min(W / 2 / aspect, H / 2) * (W < 600 ? 0.92 : 0.99);
  // Slow at both ends: gentle to leave, gentler to arrive.
  const glideCurve = (t) => (t < 0.4 ? 0.4 * (t / 0.4) ** 3 : 1 - 0.6 * ((1 - t) / 0.6) ** 3);

  // What is left of a movement that is dying away: a zoom (as a logarithm) about a point, and
  // a shift in pixels. Each frame uses up a share of it, so motion starts fast and eases out.
  let rest = null;
  function coast(z, x, y, time, px = W / 2, py = H / 2) {
    flight = null;
    if (still.matches) { shift(x, y); return zoomBy(Math.exp(z), px, py); }
    rest = { z: (rest?.z || 0) + z, x: (rest?.x || 0) + x, y: (rest?.y || 0) + y, time, px, py };
    wake();
  }
  function shift(x, y) { cam.x += x / cam.k; cam.y += y / cam.k; settle(); wake(); }
  function useRest(dt) {
    const part = 1 - Math.exp(-dt / rest.time), { z, x, y, px, py } = rest;
    if (Math.abs(z) < 0.0015 && Math.hypot(x, y) < 0.4) { rest = null; return; }
    if (x || y) shift(x * part, y * part);
    if (z) { const k = cam.k, it = cam.in; zoomBy(Math.exp(z * part), px, py); if (cam.k === k && cam.in === it) rest.z = 0; }
    rest.z *= 1 - part; rest.x *= 1 - part; rest.y *= 1 - part;
  }
  function zoomBy(f, px = W / 2, py = H / 2) {
    flight = null;
    if (!cam.in.up && f < 1 && cam.k <= S * 0.8) return;
    const x = cam.x + (px - W / 2) / cam.k, y = cam.y + (py - H / 2) / cam.k;
    cam.k *= f; cam.x = x - (px - W / 2) / cam.k; cam.y = y - (py - H / 2) / cam.k;
    settle(); wake();
  }
  // The thing the reader is in: the deepest one around the middle of the screen that is open.
  function here() {
    let it = cam.in, x = cam.x, y = cam.y, k = cam.k;
    for (;;) {
      const { nodes, links } = kids(it);
      const off = (n) => Math.hypot(n.x - x, n.y - y) / n.r;
      const next = [...nodes, ...links].filter((n) => n.r * k > S * 0.62 && off(n) < 1 && (!isLink(n.key) || n.open)).sort((a, b) => off(a) - off(b))[0];
      if (!next) return it;
      x = (x - next.x) / next.r; y = (y - next.y) / next.r; k *= next.r; it = next;
    }
  }

  // ---------------------------------------------------------------------------- drawing

  const css = getComputedStyle(root), tone = (n) => css.getPropertyValue('--' + n).trim();
  const ink = { deep: tone('deep-0'), deeper: tone('deep-1'), white: tone('white'), pale: tone('pale'), mid: tone('mid'), against: tone('against'), wash: tone('wash'), topic: tone('topic'), faded: tone('faded') };
  const SERIF = "'Source Serif 4', Georgia, serif", SANS = "'Source Sans 3', 'Helvetica Neue', Arial, sans-serif";
  const look = {
    entry: { fill: ink.wash, text: ink.white, font: SERIF, weight: 600, max: 34 },
    person: { fill: null, text: ink.white, font: SERIF, weight: 400, max: 34 },
    claim: { fill: ink.white, text: ink.deeper, font: SERIF, weight: 400, max: 19 },
    premise: { fill: ink.pale, text: ink.deeper, font: SERIF, weight: 400, max: 17 },
    objection: { fill: ink.against, text: '#2b1503', font: SERIF, weight: 400, max: 17 },
    condition: { fill: ink.pale, text: ink.deeper, font: SERIF, weight: 400, max: 17 },
    topic: { fill: null, ring: ink.topic, double: true, text: ink.topic, font: SERIF, italic: true, weight: 600, max: 34 },
    version: { fill: null, ring: ink.topic, text: ink.white, font: SERIF, weight: 400, max: 19 }, // no word yet on whether it lasted
    lasting: { fill: ink.topic, text: ink.deeper, font: SERIF, weight: 400, max: 19 },
    disputed: { fill: ink.faded, ring: ink.topic, text: ink.white, font: SERIF, weight: 400, max: 19 },
    lapsed: { fill: null, ring: ink.topic, dash: [2, 5], text: ink.topic, font: SERIF, weight: 400, max: 19 },
    problem: { fill: null, dash: [4, 4], ring: ink.white, text: ink.white, font: SERIF, weight: 400, max: 17 },
    stance: { fill: ink.mid, text: '#fff', font: SERIF, weight: 400, max: 18 },
    passage: { fill: null, ring: ink.mid, text: ink.white, font: SERIF, italic: true, weight: 400, max: 16 },
  };
  const styleOf = (t) => (t.kind === 'version' && look[t.lasts]) || look[t.kind];
  const ease = (a, b, v) => { const t = Math.max(0, Math.min(1, (v - a) / (b - a))); return t * t * (3 - 2 * t); };

  // The largest setting of a text that fits a circle, or null. Text keeps its line breaks
  // while the circle grows a little, so that it does not jump about during a zoom.
  const settings = new Map();
  function setText(text, r, st, least, most) {
    const step = Math.round(Math.log(r) * 14), id = `${text}|${step}|${st.weight}${st.italic || ''}|${most}`;
    let out = settings.get(id);
    if (out === undefined) {
      const q = Math.exp(step / 14), words = text.split(' ');
      out = null;
      for (let f = most; f >= least; f -= f > 15 ? 1.5 : 0.75) {
        ctx.font = `${st.italic ? 'italic ' : ''}${st.weight} ${f}px ${st.font}`;
        const lead = f * 1.2, lines = [];
        const room = (n, of) => { const y = (Math.abs(n - (of - 1) / 2) + 0.5) * lead; return y >= q * 0.92 ? 0 : 2 * q * 0.92 * (1 - (y / (q * 0.92)) ** 2.5) ** 0.4; };
        let fits = false;
        for (let count = 1; count * lead < q * 1.8 && !fits; count++) {
          lines.length = 0; let row = '', n = 0; fits = true;
          for (const w of words) {
            const more = row ? row + ' ' + w : w;
            if (ctx.measureText(more).width <= room(n, count)) { row = more; continue; }
            if (!row) { fits = false; break; }
            lines.push(row); n++; row = w;
            if (n >= count || ctx.measureText(row).width > room(n, count)) { fits = false; break; }
          }
          if (fits) lines.push(row);
        }
        if (fits) { out = { f, lines: [...lines], q }; break; }
      }
      if (settings.size > 6000) settings.clear();
      settings.set(id, out);
    }
    return out;
  }
  function write(set, x, y, r, st, alpha, halo) {
    const f = set.f * Math.min(1.04, r / set.q), lead = f * 1.2;
    ctx.font = `${st.italic ? 'italic ' : ''}${st.weight} ${f}px ${st.font}`;
    ctx.globalAlpha = alpha; ctx.textAlign = 'center'; ctx.textBaseline = 'middle';
    set.lines.forEach((t, i) => {
      const ly = y + (i - (set.lines.length - 1) / 2) * lead;
      if (halo) { ctx.strokeStyle = halo; ctx.lineWidth = Math.max(3, f * 0.28); ctx.lineJoin = 'round'; ctx.strokeText(t, x, ly); }
      ctx.fillStyle = st.text; ctx.fillText(t, x, ly);
    });
  }
  const seeds = new Map();
  const seed = (key) => { if (!seeds.has(key)) { const r = random(key); seeds.set(key, [r(), r(), r(), r(), r(), r()]); } return seeds.get(key); };
  function cell(key, x, y, r) { // a circle drawn slightly uneven, as if by hand
    ctx.beginPath();
    if (r < 5) { ctx.arc(x, y, r, 0, 7); return; }
    const [a, b, c] = seed(key), n = r < 40 ? 20 : r < 160 ? 48 : 140;
    for (let i = 0; i <= n; i++) {
      const t = (i / n) * Math.PI * 2, q = r * (0.978 + 0.014 * Math.sin(3 * t + a * 6) + 0.008 * Math.sin(5 * t + b * 6) + 0.004 * Math.sin(9 * t + c * 6));
      i ? ctx.lineTo(x + Math.cos(t) * q, y + Math.sin(t) * q) : ctx.moveTo(x + q, y);
    }
    ctx.closePath();
  }

  // A strand: up to four fibers through the knot, thicker toward the end that is rested on.
  function strand(l, px, py, k, alpha, strong) {
    const { A, B } = l, ax = px(A.x), ay = py(A.y), bx = px(B.x), by_ = py(B.y), mx = px(l.x), my = py(l.y);
    const lo = Math.min(ax, bx, mx) - 40, hi = Math.max(ax, bx, mx) + 40, to = Math.min(ay, by_, my) - 40, bo = Math.max(ay, by_, my) + 40;
    if (hi < 0 || lo > W || bo < 0 || to > H) return;
    const span = Math.hypot(bx - ax, by_ - ay) || 1, ux = (bx - ax) / span, uy = (by_ - ay) / span;
    const trim = (n, kx, ky, x, y) => { const d = Math.hypot(kx - x, ky - y) || 1, q = Math.min(0.92, (n.r * k * (T(n.key).kind === 'person' && !n.hub ? 0.62 : 0.97)) / d); return [x + (kx - x) * q, y + (ky - y) * q]; };
    const [sx, sy] = trim(A, mx, my, ax, ay), [ex, ey] = trim(B, mx, my, bx, by_);
    const s = seed(l.key), fibers = Math.max(1, Math.min(4, Math.round(1 + Math.log2(l.n)))), spread = Math.min(26, 2 + span * 0.022);
    const w0 = Math.min(5, 0.5 + 0.3 * Math.sqrt(l.n) * Math.min(3, 0.5 + span / 260)) * (1 + strong * 0.5);
    ctx.fillStyle = ctx.strokeStyle = l.tone ? ink.against : ink.pale;
    ctx.globalAlpha = alpha;
    const steps = span < 90 ? 8 : 16, end = Math.ceil(steps * grown);
    for (let f = 0; f < fibers; f++) {
      const off = (f - (fibers - 1) / 2) * spread + (s[f] - 0.5) * spread * 0.6, w = w0 * (f ? 0.55 : 1), up = [], down = [];
      const c1 = [(sx + mx) / 2 + ux * 0 - uy * off, (sy + my) / 2 + ux * off], c2 = [(mx + ex) / 2 - uy * off * 0.8, (my + ey) / 2 + ux * off * 0.8];
      for (let i = 0; i <= end; i++) {
        const t = i / steps, half = t < 0.5, q = half ? t * 2 : t * 2 - 1;
        // Two smooth pieces that share a direction at the knot.
        const p0 = half ? [sx, sy] : [mx, my], p3 = half ? [mx, my] : [ex, ey];
        const p1 = half ? c1 : [mx + (ex - sx) * 0.18, my + (ey - sy) * 0.18], p2 = half ? [mx - (ex - sx) * 0.18, my - (ey - sy) * 0.18] : c2;
        const u = 1 - q, x = u * u * u * p0[0] + 3 * u * u * q * p1[0] + 3 * u * q * q * p2[0] + q * q * q * p3[0], y = u * u * u * p0[1] + 3 * u * u * q * p1[1] + 3 * u * q * q * p2[1] + q * q * q * p3[1];
        const h = (w * (0.45 + 0.75 * t)) / 2;
        up.push([x - uy * h, y + ux * h]); down.push([x + uy * h, y - ux * h]);
      }
      ctx.beginPath(); up.forEach((p, i) => (i ? ctx.lineTo(...p) : ctx.moveTo(...p))); down.reverse().forEach((p) => ctx.lineTo(...p)); ctx.fill();
      if (f === 0 && span > 170 && grown === 1) { // rootlets
        ctx.lineWidth = 0.6; ctx.beginPath();
        for (let i = 0; i < 4; i++) { const n = Math.floor((0.12 + 0.76 * s[i]) * steps), p = up[n], side = s[(i + 1) % 6] > 0.5 ? 1 : -1, len = 6 + s[(i + 2) % 6] * Math.min(22, span * 0.05); ctx.moveTo(...p); ctx.quadraticCurveTo(p[0] - uy * side * len * 0.5 + ux * 2, p[1] + ux * side * len * 0.5 + uy * 2, p[0] - uy * side * len + ux * len * 0.7, p[1] + ux * side * len + uy * len * 0.7); }
        ctx.stroke();
      }
    }
  }

  let spots = [], hover = null, words = [], taken = [];
  const glow = { it: null, v: 0 }; // what is highlighted, and how far the highlight has come up
  const mix = (a, b) => a + (b - a) * glow.v;
  const near = (it) => { const h = glow.it; return h && (it === h || (h.A && (it === h.A || it === h.B))); };
  function visible(x, y, r) { return x + r > 0 && x - r < W && y + r > 0 && y - r < H; }

  function drawInside(it, ox, oy, k, alpha) {
    const { nodes, links } = kids(it), px = (x) => ox + x * k, py = (y) => oy + y * k;
    const lit = glow.it && glow.it.up === it ? glow.it : null;
    if (T(it.key)?.kind === 'topic') { // the line of dates, with an arrow between each question and the next
      const dated = nodes.filter((n) => T(n.key).year != null);
      ctx.strokeStyle = ink.topic; ctx.lineWidth = 1.5; ctx.globalAlpha = alpha * 0.8; ctx.beginPath();
      dated.slice(1).forEach((n, i) => {
        const m = dated[i], far = Math.hypot(n.x, n.y), gap = 2 * Math.asin(n.r / 2 / far) * 1.1, from = m.bearing + gap, to = n.bearing - gap;
        if (to <= from) return;
        const size = Math.min(7, k * 0.02), tx = px(far * Math.cos(to)), ty = py(far * Math.sin(to)), way = to + Math.PI / 2 - 0.06;
        ctx.moveTo(px(far * Math.cos(from)), py(far * Math.sin(from))); ctx.arc(ox, oy, far * k, from, to);
        [2.6, -2.6].forEach((side) => { ctx.moveTo(tx, ty); ctx.lineTo(tx + Math.cos(way + side) * size, ty + Math.sin(way + side) * size); });
      });
      ctx.stroke();
    } else if (it.up && !isLink(it.key)) { // faint spokes from a thing to what it holds
      ctx.strokeStyle = ink.pale; ctx.lineWidth = 0.7; ctx.globalAlpha = alpha * 0.16; ctx.beginPath();
      for (const n of nodes) { const d = Math.hypot(n.x, n.y); ctx.moveTo(px((n.x / d) * HOLE), py((n.y / d) * HOLE)); ctx.lineTo(px((n.x / d) * (d - n.r)), py((n.y / d) * (d - n.r))); }
      ctx.stroke();
    }
    const crowd = Math.min(1, 26 / Math.max(1, links.length)), quiet = it.up ? 0.3 + 0.45 * crowd : 0.16;
    for (const l of links) {
      const on = lit && (l === lit || l.A === lit || l.B === lit);
      const usual = Math.min(0.85, quiet + (it.up ? 0 : Math.min(0.42, l.n * 0.035)) + (l.tone ? 0.18 : 0));
      strand(l, px, py, k, alpha * (on ? mix(usual, 0.95) : lit ? mix(usual, quiet * 0.45) : usual), on ? glow.v : 0);
    }
    for (const l of links) if (l.open) thing(l, px(l.x), py(l.y), l.r * k, alpha, lit);
    for (const n of nodes) thing(n, px(n.x), py(n.y), n.r * k, alpha, lit);
  }

  function thing(it, x, y, r, alpha, lit) {
    if (!visible(x, y, r) || alpha < 0.02) return;
    const link = isLink(it.key), ground = it.up.depth % 2 ? ink.deeper : ink.deep, open = ease(S * 0.34, S * 0.62, r), t = link ? null : T(it.key), st = link ? null : styleOf(t);
    const linked = lit && !link && kids(it.up).links.some((l) => (l.A === lit && l.B === it) || (l.B === lit && l.A === it));
    const dim = lit && !near(it) && !linked ? mix(1, 0.4) : 1, a = alpha * dim * (0.2 + 0.8 * grown);
    if (alpha > 0.4) spots.push({ it, x, y, r: link ? Math.max(8, Math.min(r, 8 + r * 0.4)) : Math.max(r, 9), open });
    // A closed thing is a solid shape. As it opens, the shape gives way to a view inside.
    if (link) {
      const on = it === hover, wide = Math.max(1.3, Math.min(r * 0.4, (2.2 + r * 0.12) * Math.min(1, S / 380))) * (on ? 1.8 : 1);
      ctx.fillStyle = ctx.strokeStyle = it.tone ? ink.against : ink.pale;
      if (open < 1) { ctx.globalAlpha = a * (1 - open) * (on ? 1 : 0.9); ctx.beginPath(); ctx.ellipse(x, y, wide * 2.3, wide, it.turn, 0, 7); ctx.fill(); }
      if (r > 24 && open < 1) { ctx.globalAlpha = a * 0.55 * ease(24, 50, r) * (1 - open); ctx.lineWidth = 1; cell(it.key, x, y, r); ctx.stroke(); }
    } else if (open < 1) {
      ctx.globalAlpha = a * (1 - open) * (t.withdrawn ? 0.45 : 1);
      if (st.fill || st.ring) { ctx.fillStyle = st.fill || ground; cell(it.key, x, y, r); ctx.fill(); }
      if (st.ring || (it === hover && t.kind !== 'person')) { ctx.strokeStyle = it === hover ? ink.white : st.ring; ctx.lineWidth = it === hover ? 2 : 1.2; if (st.dash) ctx.setLineDash(st.dash); cell(it.key, x, y, r); ctx.stroke(); ctx.setLineDash([]); if (st.double && r > 9) { ctx.lineWidth = 1; cell(it.key, x, y, r - 4); ctx.stroke(); } }
    }
    if (open > 0) {
      ctx.globalAlpha = a * open; ctx.fillStyle = it.depth % 2 ? ink.deeper : ink.deep; cell(it.key, x, y, r); ctx.fill();
      ctx.strokeStyle = ink.pale; ctx.lineWidth = 1.2; ctx.globalAlpha = a * open * 0.75; ctx.stroke();
      if (r > S * 0.4) { ctx.save(); cell(it.key, x, y, r); ctx.clip(); drawInside(it, x, y, r, a * ease(S * 0.4, S * 0.72, r)); ctx.restore(); }
    }
    if (!link) label(it, t, st, x, y, r, a, open, ground);
  }

  function label(it, t, st, x, y, r, a, open, ground) {
    const cut = (text, rr, style) => { // as many opening words as fit
      const w = text.replace(/\u00a0…$/, '').split(' ');
      for (let n = w.length - 1; n > 0; n--) { const set = setText(w.slice(0, n).join(' ').replace(/[,;:]$/, '') + '\u00a0…', rr, style, 8, 10); if (set) return set; }
      return null;
    };
    const named = t.kind === 'person' || t.kind === 'entry' || t.kind === 'topic';
    const at = (alpha, rr, style, halo) => {
      if (t.kind === 'version' && rr > 34) { // its date goes above it
        const date = t.when || 'no date yet', type = { ...style, font: SANS, weight: 600 };
        ctx.font = `600 10px ${SANS}`;
        const f = Math.min(14, Math.max(10, rr * 0.2), (rr * 15.6) / ctx.measureText(date).width);
        if (f >= 9.5) write({ f, lines: [date], q: 1 }, x, y - rr * 0.6, 1, type, alpha, halo);
        y += rr * 0.17; rr *= 0.8;
      }
      // Someone else's position is shown with a name, so that it is clear who holds it.
      const by_ = t.kind === 'stance' && it.up && it.up.key !== P(t.person) ? `${T(P(t.person)).short} ${year(t.year)}: ` : '';
      const short = by_ + t.short, full = named ? null : by_ + plain(t.text);
      const set = (full && full !== short && setText(full, rr, style, 11.5, style.max)) || setText(short, rr, style, named ? 9.5 : 10, style.max) || (!named && cut(short, rr, style));
      if (set) {
        if (open < 1 && named && alpha > 0.3) { const f = set.f * 0.6, wide = Math.max(...set.lines.map((l) => l.length)) * f * 0.42, tall = f * set.lines.length; taken.push([x - wide, y - tall, x + wide, y + tall]); }
        return write(set, x, y, rr, style, alpha, halo);
      }
      if (named) { // a name may run past its small circle if it has clear space
        const f = Math.max(10.5, Math.min(13, rr * 0.62)), lines = [''];
        t.short.split(' ').forEach((w) => { const l = lines.length - 1; if (lines[l] && (lines[l] + ' ' + w).length > (W < 600 ? 12 : 15)) lines.push(w); else lines[l] = (lines[l] + ' ' + w).trim(); });
        if (rr > 7) words.push({ lines, x, y, f, st: style, alpha, ground, big: t.kind === 'topic' ? 1000 : t.n || 999 });
      }
    };
    if (open < 1) at(a * (1 - open), r * (t.kind === 'person' ? 1.12 : t.kind === 'entry' ? 1.06 : 0.95), st, st.fill ? null : ground);
    if (open > 0) {
      const inner = { ...st, text: t.kind === 'objection' ? ink.against : t.kind === 'topic' ? ink.topic : ink.white, max: named ? 30 : 21 };
      at(a * open, r * HOLE * 0.93, inner, it.depth % 2 ? ink.deeper : ink.deep);
    }
  }

  // Where an entry's name may go, as shares of its own size, nearest first.
  const NEARBY = [0, 0.15, -0.15, 0.35, -0.35, 0.6, -0.6].flatMap((x) => [0, 1, -1, 1.8, -1.8].map((y) => [x, y])).sort((a, b) => Math.hypot(a[0] * 3, a[1]) - Math.hypot(b[0] * 3, b[1]));
  function draw() {
    spots = []; words = []; taken = [];
    ctx.setTransform(canvas.width / W, 0, 0, canvas.height / H, 0, 0);
    ctx.globalAlpha = 1; ctx.fillStyle = cam.in.depth % 2 ? ink.deeper : ink.deep; ctx.fillRect(0, 0, W, H);
    const ox = W / 2 - cam.x * cam.k, oy = H / 2 - cam.y * cam.k;
    spots.push({ it: cam.in, x: ox, y: oy, r: Infinity, open: 1 });
    drawInside(cam.in, ox, oy, cam.k, 1);
    if (cam.in.up && !isLink(cam.in.key)) { const t = T(cam.in.key); label(cam.in, t, styleOf(t), ox, oy, cam.k, 1, 1); }
    words.sort((a, b) => b.big - a.big).forEach((w) => {
      ctx.font = `${w.st.weight} ${w.f}px ${w.st.font}`;
      const half = Math.max(...w.lines.map((l) => ctx.measureText(l).width)) / 2 + 3, tall = w.f * 0.6 * w.lines.length;
      // An entry's name moves up, down or sideways to find room; a philosopher's waits for a closer view.
      for (const [aside, shift] of w.big >= 999 ? NEARBY : [[0, 0]]) {
        const x = w.x + aside * half, y = w.y + shift * tall, box = [x - half, y - tall, x + half, y + tall];
        if (taken.some((b) => b[0] < box[2] && b[2] > box[0] && b[1] < box[3] && b[3] > box[1])) continue;
        taken.push(box); write({ f: w.f, lines: w.lines, q: 1 }, x, y, 1, w.st, w.alpha, w.ground);
        break;
      }
    });
  }

  let running = false, lastHere = null, bornAt = 0, before = 0;
  function wake() { if (!running) { running = true; requestAnimationFrame(tick); } }
  function tick(now) {
    running = false;
    const dt = Math.min(50, before ? now - before : 16);
    if (rest) useRest(dt);
    const aim = hover ? 1 : 0;
    if (glow.v !== aim) { glow.v += (aim - glow.v) * (still.matches ? 1 : 1 - Math.exp(-dt / 80)); if (Math.abs(aim - glow.v) < 0.01) glow.v = aim; if (!glow.v) glow.it = null; dirty = true; }
    if (grown < 1) { bornAt ||= now; grown = still.matches ? 1 : 1 - (1 - Math.min(1, (now - bornAt) / 1300)) ** 3; dirty = true; }
    if (flight) {
      const t = Math.min(1, (now - flight.start) / flight.time), s = glideCurve(t), u = t === 1 ? flight.end : flight.path(s);
      Object.assign(cam, { in: flight.top, x: u[0], y: u[1], k: W / u[2] });
      settle();
      if (t === 1) flight = null;
    }
    if (dirty) { dirty = false; draw(); }
    if (!flight) { const it = here(); if (it !== lastHere) { lastHere = it; arrive(it); } }
    const more = flight || rest || grown < 1 || dirty || glow.v !== (hover ? 1 : 0);
    before = more ? now : 0;
    if (more) wake();
  }
  const redraw = () => { dirty = true; wake(); };

  // -------------------------------------------------------------------- the panel of text

  const el = (tag, props = {}, ...inside_) => { const n = Object.assign(document.createElement(tag), props); n.append(...inside_.filter((x) => x != null)); return n; };
  const rich = (tag, text, props) => { // *italics* in the entries' text
    const n = el(tag, props);
    text.split(/(\*[^*]+\*)/).forEach((s) => n.append(/^\*[^*]+\*$/.test(s) ? el('em', { textContent: s.slice(1, -1) }) : s));
    return n;
  };
  const name = (key) => { if (key === 'root') return 'Whole map'; if (isLink(key)) { const [a, b] = ends(key); return `${name(a)} and ${name(b)}`; } const t = T(key); return { person: t.short, entry: t.short, claim: t.short, premise: 'Premise', objection: 'Objection', problem: 'Open problem', topic: t.short, version: t.short, condition: 'Condition', stance: `${T(P(t.person || '')) ? T(P(t.person)).short : ''}, ${year(t.year)}`, passage: 'Passage' }[t.kind]; };
  const year = (y) => (y == null ? 'undated' : y < 0 ? `${-y} BCE` : String(y));
  const capital = (w) => w[0].toUpperCase() + w.slice(1);
  const whenAsked = (t) => `${capital(t.when || 'no date recorded yet')}${t.lasts ? '; ' + LASTS[t.lasts] : ''}.`;
  const asked = (v) => el('div', { className: 'position' }, el('p', { className: 'when', textContent: whenAsked(T(v.key)) }), go(v.key, v.t, 'said'));
  const levels = ['map of positions', 'validity', 'countermodel', 'internal refutation', 'cost theorem', 'reduction or distinction', 'experiment', 'convergence'];
  const views = document.getElementById('map').dataset.views.split(' ');
  const url = (e, s) => `${base}/entries/${e}/${s ? '#' + s : ''}`;
  const readLink = (t) => { const e = entryOf.get(t.entry), s = e.sections[t.section]; return el('a', { href: url(t.entry, s ? t.section : ''), className: 'read', textContent: s ? `Read “${s}” in ${e.label}` : `Read ${e.label}` }); };
  function go(key, text, cls = '') { // a button that goes to a thing
    const b = rich('button', text, { type: 'button', className: ('go ' + cls).trim() });
    b.addEventListener('click', () => visit(key));
    return b;
  }
  const list = (title, items) => (items.length ? [el('h3', { textContent: title }), el('ul', {}, ...items.map((i) => el('li', {}, i)))] : []);
  const position = (s) => el('div', { className: 'position' }, el('p', { className: 'when' }, `${year(s.y)}. `, go(P(s.p), T(P(s.p)).short), `, ${s.w}`), go(s.key, s.t, 'said'), s.r ? el('p', { className: 'reply', textContent: s.r }) : null);
  const dated = (a, b) => (a.y ?? 9999) - (b.y ?? 9999);
  const quoted = (t) => el('div', {}, rich('p', t.text ?? t.t, { className: 'quote' }), readLink({ entry: t.entry ?? t.e, section: t.section ?? t.s }));

  const person_ = (a, b) => (a.kind === 'person' && b.kind === 'person' ? 'both' : a.kind === 'person' ? a.short : b.kind === 'person' ? b.short : '');
  function describe(it) {
    const key = it.key, out = [];
    if (key === 'root') return describeWhole();
    const has = inside(key).nodes.map((n) => T(n.key)), of = (kind) => has.filter((t) => t.kind === kind);
    if (isLink(key)) {
      const [a, b] = ends(key).map(T), kinds = a.kind + ' ' + b.kind;
      out.push(el('p', { className: 'what', textContent: kinds === 'claim claim' ? 'One claim rests on another' : 'What connects them' }));
      out.push(el('h2', {}, go(a.key, name(a.key)), kinds === 'claim claim' ? ' rests on ' : ' and ', go(b.key, name(b.key))));
      const said = data.stances.filter((s) => of('stance').some((t) => t.key === s.key)).sort(dated);
      if (kinds === 'person person' && said.length) out.push(el('h3', { textContent: 'Their exchange, by date' }), el('div', { className: 'exchange' }, ...said.map(position)));
      else if (said.length) out.push(...list('Positions', said.map(position)));
      const cross = of('claim').filter((t) => t !== a && t !== b);
      if (kinds === 'entry entry') out.push(...list('Claims that depend on each other', cross.flatMap((c) => c.deps.filter((d) => cross.includes(T(d)) && T(d).entry !== c.entry).map((d) => el('div', {}, go(c.key, c.short), el('p', { className: 'reply', textContent: 'rests on' }), go(d, T(d).short))))));
      else out.push(...list(person_(a, b) ? `Claims that name ${person_(a, b)}` : 'Claims', cross.map((c) => go(c.key, c.short))));
      out.push(...list('Questions', data.questions.filter((v) => of('version').some((t) => t.key === v.key && t !== a && t !== b)).map(asked)));
      out.push(...list('Conditions of the question', of('condition').filter((t) => t !== a && t !== b).map((m) => go(m.key, m.text))));
      out.push(...list('Premises', of('premise').map((m) => go(m.key, m.text))));
      out.push(...list(kinds === 'claim claim' ? 'Objections to the claim it rests on' : 'Objections not yet answered', of('objection').map((m) => go(m.key, m.text))));
      if (kinds === 'entry entry') out.push(...list('Sections that illuminate each other', data.joins.filter((j) => [j.a[0], j.b[0]].sort().join() === [a.id, b.id].sort().join()).map((j) => el('div', {}, rich('p', j.t), readLink({ entry: j.a[0], section: j.a[1] }), el('br'), readLink({ entry: j.b[0], section: j.b[1] })))));
      const people = of('person').filter((t) => t !== a && t !== b);
      out.push(...list('Philosophers on both sides', people.length ? [el('div', { className: 'names' }, ...people.map((p) => go(p.key, p.short)))] : []));
      out.push(...list('From the entries', of('passage').map(quoted)));
    } else {
      const t = T(key);
      const what = { topic: 'Topic', version: 'Question', condition: 'Condition under which the question arises', entry: 'Entry', person: 'Philosopher', claim: `Claim in ${t.entry ? entryOf.get(t.entry).label : ''}`, premise: 'Premise', objection: 'Objection not yet answered', problem: 'Open problem', stance: 'Position, as the entry puts it', passage: 'Passage' }[t.kind];
      out.push(el('p', { className: 'what', textContent: t.withdrawn ? `Withdrawn claim in ${entryOf.get(t.entry).label}` : what }));
      out.push(rich('h2', t.kind === 'claim' ? t.short : t.text, { className: ['claim', 'entry', 'person', 'topic', 'version'].includes(t.kind) ? '' : 'long' }));
      if (t.kind === 'entry' && views.includes(t.id)) out.push(el('p', {}, 'Its arguments are also set out as ', el('a', { href: `${base}/views/${t.id}/#outline`, textContent: 'an outline' }), ' and as ', el('a', { href: `${base}/views/${t.id}/#tables`, textContent: 'tables of statements that cannot all be true' }), '.'));
      if (t.kind === 'topic') {
        const all = versionsOf(t.id), without = all.filter((v) => v.y == null).length;
        out.push(el('p', { textContent: `${all.length === 1 ? 'One question has' : `${capital(['two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine'][all.length - 2] || String(all.length))} questions have`} been written down under this name so far. ${all.length > 1 ? 'On the map they run clockwise from the earliest.' : ''} Only a question can be solved, for readers who accept its conditions. A topic has no outcome of its own.` }));
        out.push(el('h3', { textContent: 'Its questions, by date' }), el('div', { className: 'exchange' }, ...all.map(asked)));
        if (without) out.push(el('p', { className: 'reply', textContent: 'The entries are still adding dates. Questions without one come last.' }));
        out.push(el('a', { href: `${base}/topics/#${t.id}`, className: 'read', textContent: 'See this topic on the page of topics' }));
      } else if (t.kind === 'version') {
        const v = data.questions.find((o) => o.key === key);
        out.push(el('p', { textContent: `${whenAsked(t)} Outcome: ${v.o || 'open'}${v.o === 'classified' ? ', which does not count as solved' : ''}.` }));
        if (v.dt) out.push(rich('p', `Its date: ${v.dt}`));
        if (v.cs) out.push(rich('p', `A case that puts it: ${v.cs}`));
        if (v.sd) out.push(rich('p', `Is it a separate question? ${v.sd}`));
        out.push(el('a', { href: `${base}/entries/${t.entry}/#${t.id}`, className: 'read', textContent: `See this question in ${entryOf.get(t.entry).label}` }));
        out.push(...list('Under the topics', t.topics.map((g) => go(g, T(g).short))));
        out.push(...list('Conditions that give rise to it', t.parts.map((k) => go(k, T(k).text))));
        out.push(...list('Claims that answer it', data.claims.filter((c) => c.a.includes(t.id) && !c.x).map((c) => go(c.key, T(c.key).short))));
        out.push(...list('Claims that deny a condition', [...new Set(t.parts.flatMap((k) => T(k).denied))].map((c) => go(c, T(c).short))));
        const people = of('person');
        out.push(...list('Philosophers named', people.length ? [el('div', { className: 'names' }, ...people.map((p) => go(p.key, p.short)))] : []));
      } else if (t.kind === 'condition') {
        out.push(el('a', { href: `${base}/entries/${t.entry}/#${t.version.slice(2)}`, className: 'read', textContent: `See the question in ${entryOf.get(t.entry).label}` }));
        out.push(...list('Condition of this question', [go(t.version, T(t.version).text)]));
        out.push(...list('Claims that state the same', t.cites.map((c) => go(c, T(c).short))));
        out.push(...list('Claims that deny it', t.denied.map((c) => go(c, T(c).short))));
        out.push(...list('Philosophers', t.names.length ? [el('div', { className: 'names' }, ...t.names.map((p) => go(P(p), T(P(p)).short)))] : []));
      } else if (t.kind === 'entry') {
        out.push(rich('p', t.about), readLink({ entry: t.id }));
        out.push(...list('Questions it asks', data.questions.filter((v) => v.e === t.id).map(asked)));
        out.push(...list('Its claims', data.claims.filter((c) => c.e === t.id && !c.x).map((c) => go(c.key, c.g || opening(c.t)))));
        out.push(...list('Connected entries', of('entry').map((e) => go(e.key, e.short))));
      } else if (t.kind === 'person') {
        out.push(...list('Positions', data.stances.filter((s) => s.p === t.id).sort(dated).map((s) => el('div', { className: 'position' }, el('p', { className: 'when', textContent: `${year(s.y)}, ${s.w}` }), go(s.key, s.t, 'said'), s.r ? el('p', { className: 'reply', textContent: s.r }) : null, el('p', { className: 'where' }, 'in ', go(E(s.e), entryOf.get(s.e).label))))));
        out.push(...list('Answered by', data.stances.filter((s) => s.a.includes(t.id)).sort(dated).map(position)));
        out.push(...list('Questions traced to this philosopher', data.questions.filter((v) => v.p.includes(t.id)).map(asked)));
        const pairs = kids(it).nodes.filter((n) => T(n.key).kind === 'person').map((n) => T(n.key));
        out.push(...list('In conversation with', pairs.length ? [el('div', { className: 'names' }, ...pairs.map((p) => go(pairLink(t.id, p.id), p.short)))] : []));
        out.push(...list('Claims about this philosopher', data.claims.filter((c) => c.p.includes(t.id) && !c.x).map((c) => go(c.key, c.g || opening(c.t)))));
        if (!of('stance').length) out.push(...list('From the entries', passagesWith((x) => x.p.includes(t.id), 4).map(quoted)));
      } else if (t.kind === 'claim') {
        out.push(rich('p', t.text), el('p', { className: 'reply', textContent: `Kind of result: ${levels[t.level]}. Status: ${{ claimed: 'claimed, not yet checked', checked: 'checked', survived: 'survived attack', reviewed: 'reviewed', accepted: 'accepted' }[t.status] || t.status}.` }), readLink(t));
        const c = claimOf.get(key);
        out.push(...list('Answers', c.a.map((v) => go(V(v), T(V(v)).text))));
        out.push(...list('Denies a condition of', data.questions.filter((v) => T(v.key).parts.some((k) => T(k).denied.includes(key))).map((v) => go(v.key, v.t))));
        out.push(...list('Rests on these claims', t.deps.map((d) => go(d, T(d).short))));
        out.push(...list('Claims that rest on it', (dependents.get(key) || []).map((d) => go(d, T(d).short))));
        out.push(...list('Premises', c.parts.filter((m) => T(m).kind === 'premise').map((m) => go(m, T(m).text))));
        out.push(...list('Objections not yet answered', c.parts.filter((m) => T(m).kind === 'objection').map((m) => go(m, T(m).text))));
        out.push(...list('Open problems that bear on it', data.problems.filter((q) => q.b.includes(c.id)).map((q) => go(q.key, q.t))));
        out.push(...list('Philosophers named', c.names.size ? [el('div', { className: 'names' }, ...[...c.names].map((p) => go(P(p), T(P(p)).short)))] : []));
      } else {
        if (t.kind === 'stance') out.push(el('p', {}, go(P(t.person), T(P(t.person)).text), `, ${t.work}, ${year(t.year)}. `, t.reply ? el('span', { className: 'reply', textContent: t.reply + '.' }) : null));
        if (t.test) out.push(el('h3', { textContent: 'What would answer it' }), rich('p', t.test));
        out.push(readLink(t));
        if (t.claim) out.push(...list(t.kind === 'premise' ? 'Used for this claim' : 'Against this claim', [go(t.claim, T(t.claim).short)]));
        out.push(...list(t.bears ? 'Claims it bears on' : 'Claims nearby', of('claim').filter((c) => c.key !== t.claim).map((c) => go(c.key, c.short))));
        const people = of('person').filter((p) => p.id !== t.person);
        out.push(...list('Philosophers', people.length ? [el('div', { className: 'names' }, ...people.map((p) => go(p.key, p.short)))] : []));
        out.push(...list('From the entries', of('passage').map(quoted)));
      }
    }
    return out;
  }
  // To what joins two philosophers, or to the second one if only a long list names them together.
  const pairLink = (a, b) => (inside(P(a) + '~' + P(b)).nodes.length ? P(a) + '~' + P(b) : P(b));
  const conversations = [...new Set([...replies.keys()])].map((k) => ({ k, r: replies.get(k).length, n: together.get(k) || 0 })).filter((x) => x.n || x.r > 1).sort(by((x) => x.r * 2 + x.n));
  function describeWhole() {
    const intro = $('map-intro').content.cloneNode(true);
    intro.querySelector('.middle').addEventListener('click', () => { const pick = conversations[Math.floor(Math.random() * Math.min(40, conversations.length))].k.split('|'); visit(pairLink(...pick)); });
    return [intro,
      ...list('Topics', data.topics.map((t) => el('div', {}, go(G(t.id), t.name), el('span', { className: 'when', textContent: versionsOf(t.id).length === 1 ? ', one question' : `, ${versionsOf(t.id).length} questions` })))),
      ...list('Conversations to open', conversations.slice(0, 9).map(({ k }) => { const [a, b] = k.split('|'); return go(pairLink(a, b), `${T(P(a)).short} and ${T(P(b)).short}`); })),
      ...list('Entries', data.entries.map((e) => go(E(e.id), e.label)))];
  }

  // Goes to a thing: the nearest place it appears, first inside where the reader is.
  function visit(key) {
    const it = find(key);
    if (it) { fly(it); if (matchMedia('(max-width: 52rem)').matches) root.scrollIntoView({ block: 'start' }); }
  }
  function find(key) {
    const now = here();
    const inHere = child(now, key);
    if (inHere) return inHere;
    if (now.key === key) return now;
    const down = (from, ...path) => path.reduce((it, k) => it && child(it, k), from);
    const direct = down(world, key);
    if (direct) return direct;
    if (isLink(key)) { const [a, b] = ends(key), it = find(a); return it && it.key !== b ? alone(key, it) : null; }
    const t = T(key);
    if (!t) return null;
    if (t.kind === 'person') { const e = [...entriesOf(t.id)][0] || data.passages.find((x) => x.p.includes(t.id))?.e; return e ? down(world, E(e), key) || alone(key, down(world, E(e))) : null; }
    if (t.kind === 'claim' || t.kind === 'problem') return down(world, E(t.entry), key) || (t.bears?.length && down(world, E(t.entry), t.bears.find((b) => T(b).entry === t.entry), key)) || alone(key, down(world, E(t.entry)));
    if (t.kind === 'version') return down(world, t.topics[0] || E(t.entry), key);
    if (t.kind === 'condition') return down(find(t.version), key);
    if (t.claim) return down(world, E(t.entry), t.claim, key);
    if (t.person) { const p = find(P(t.person)); return down(p, key) || alone(key, p); }
    return alone(key, down(world, E(t.entry)));
  }
  // A place for something that the surrounding drawing leaves out, at the edge of its middle.
  function alone(key, up) {
    const old = kids(up).links.find((l) => l.key === key) || (up.extra ||= new Map()).get(key);
    if (old) return old;
    if (isLink(key) && !inside(key).nodes.length) return null;
    const others = [...kids(up).nodes, ...kids(up).links];
    const [room, x, y] = Array.from({ length: 400 }, (_, i) => {
      const u = Math.sin(i * 2.39996) * (HOLE + (i / 400) * 0.6), v = Math.cos(i * 2.39996) * (HOLE + (i / 400) * 0.6);
      return [Math.min(0.05, ...others.map((o) => Math.hypot(o.x - u, o.y - v) - o.r)), u, v];
    }).reduce((a, b) => (b[0] > a[0] + 1e-9 ? b : a));
    const it = place(key, up, x, y, Math.max(0.002, room * 0.3), 0);
    up.extra.set(key, it);
    kids(up).links.push(Object.assign(it, { A: { x, y, r: 0.001, key: isLink(key) ? ends(key)[0] : key }, B: { x, y, r: 0.001, key: isLink(key) ? ends(key)[1] : key }, n: 1, tone: '', open: true }));
    return it;
  }

  const slug = (key) => (key === 'root' ? '' : ends(key).map((k) => k.replace(/^[epcvk]:/, '').replace(/^g:/, 'topic-').replace(/[:.]/g, '-')).join('--'));
  const slugs = new Map();
  [...things.keys()].forEach((k) => slugs.has(slug(k)) || slugs.set(slug(k), k));
  function fromHash() {
    const parts = decodeURIComponent(location.hash.slice(1)).split('--').map((s) => slugs.get(s));
    return parts.every(Boolean) && parts.length ? parts.join('~') : null;
  }
  let written = null, lastWas = null;
  function arrive(it) {
    panel.replaceChildren(...describe(it));
    if (!still.matches && lastWas) panel.animate([{ opacity: 0.25 }, { opacity: 1 }], { duration: 260, easing: 'ease-out' });
    lastWas = it;
    panel.scrollTop = 0;
    const path = line(it), shown = path.length > 6 ? [path[0], null, ...path.slice(-4)] : path;
    trailBox.replaceChildren(...shown.map((p) => {
      if (!p) return el('li', { textContent: '…' });
      const b = el('button', { type: 'button', textContent: name(p.key) });
      if (p === it) b.setAttribute('aria-current', 'location');
      b.addEventListener('click', () => fly(p));
      return el('li', {}, b);
    }));
    trailBox.scrollLeft = trailBox.scrollWidth;
    $('map-out').disabled = !it.up;
    written = slug(it.key);
    try { history.replaceState(null, '', written ? '#' + written : location.pathname + location.search); } catch { /* a page inside a frame may refuse */ }
  }

  // ------------------------------------------------------------------------------ input

  const at = (e) => { const b = canvas.getBoundingClientRect(); return [e.clientX - b.left, e.clientY - b.top]; };
  // The smallest thing under a point that is not already open around the reader.
  function under(x, y) {
    let best = null;
    for (const s of spots) if (s.open < 0.9 && Math.hypot(s.x - x, s.y - y) <= s.r && (!best || s.r < best.r)) best = s;
    return best && best.it;
  }
  function setHover(it, x, y) {
    if (it !== hover) { hover = it; if (it) { if (glow.it && glow.it !== it) glow.v *= 0.35; glow.it = it; } canvas.style.cursor = it ? 'pointer' : 'grab'; redraw(); }
    tip.hidden = !it;
    if (!it) return;
    const spot = spots.find((s) => s.it === it);
    if (isLink(it.key)) { const [a, b] = ends(it.key); tip.textContent = `${name(a)} ${T(a).kind === 'claim' && T(b).kind === 'claim' ? 'rests on' : 'and'} ${name(b)}`; }
    else tip.textContent = plain(T(it.key).kind === 'person' ? T(it.key).text : T(it.key).short);
    const v = !isLink(it.key) && T(it.key).kind === 'version' ? T(it.key) : null;
    if (v) tip.textContent += ` (${whenAsked(v).slice(0, -1)})`;
    if (spot && spot.r > 70 && !v && !isLink(it.key)) tip.hidden = true;
    const w = tip.offsetWidth, h = tip.offsetHeight;
    tip.style.transform = `translate(${Math.max(8, Math.min(W - w - 8, x - w / 2))}px, ${y - h - 16 > 0 ? y - h - 16 : y + 20}px)`;
  }
  const fingers = new Map();
  let pinch = null, moved = 0, speed = null;
  // How fast the fingers were going, so that the map can carry on and slow down after them.
  function pace(z, x, y, e) {
    const dt = Math.max(4, e.timeStamp - (speed?.at ?? e.timeStamp - 16)), keep = speed ? Math.exp(-dt / 40) : 0, blend = (a, b) => (a || 0) * keep + (b / dt) * (1 - keep);
    speed = { z: blend(speed?.z, z), x: blend(speed?.x, x), y: blend(speed?.y, y), at: e.timeStamp, px: pinch?.m[0], py: pinch?.m[1] };
  }
  canvas.addEventListener('pointerdown', (e) => { canvas.setPointerCapture(e.pointerId); fingers.set(e.pointerId, at(e)); moved = fingers.size > 1 ? 99 : 0; pinch = null; flight = null; rest = null; speed = null; });
  canvas.addEventListener('pointermove', (e) => {
    const p = at(e), old = fingers.get(e.pointerId);
    if (!old) { if (e.pointerType === 'mouse' && !flight) setHover(under(...p), ...p); return; }
    fingers.set(e.pointerId, p);
    if (fingers.size > 1) {
      const [a, b] = [...fingers.values()], d = Math.hypot(a[0] - b[0], a[1] - b[1]), m = [(a[0] + b[0]) / 2, (a[1] + b[1]) / 2];
      if (pinch) { cam.x -= (m[0] - pinch.m[0]) / cam.k; cam.y -= (m[1] - pinch.m[1]) / cam.k; zoomBy(d / pinch.d, ...m); pace(Math.log(d / pinch.d), pinch.m[0] - m[0], pinch.m[1] - m[1], e); }
      pinch = { d, m };
      return;
    }
    moved += Math.hypot(p[0] - old[0], p[1] - old[1]);
    if (moved > 5) { setHover(null); canvas.style.cursor = 'grabbing'; shift(old[0] - p[0], old[1] - p[1]); pace(0, old[0] - p[0], old[1] - p[1], e); }
  });
  const lift = (e) => {
    const was = fingers.get(e.pointerId);
    fingers.delete(e.pointerId); pinch = null; canvas.style.cursor = 'grab';
    if (was && moved <= 5 && e.type === 'pointerup') { const it = under(...at(e)); setHover(null); if (it) fly(it); }
    else if (was && !fingers.size && speed && e.type === 'pointerup' && e.timeStamp - speed.at < 90) {
      const time = 260, most = (v, m) => Math.max(-m, Math.min(m, v * time));
      coast(most(speed.z, 1.1), most(speed.x, 700), most(speed.y, 700), time, speed.px, speed.py);
    }
  };
  canvas.addEventListener('pointerup', lift);
  canvas.addEventListener('pointercancel', lift);
  canvas.addEventListener('pointerleave', () => setHover(null));
  canvas.addEventListener('wheel', (e) => { e.preventDefault(); setHover(null); const d = e.deltaY * (e.deltaMode === 1 ? 16 : 1); coast(-Math.max(-160, Math.min(160, d)) * (e.ctrlKey ? 0.01 : 0.0028), 0, 0, 90, ...at(e)); }, { passive: false });
  const out = () => { const it = here(); if (it.up) fly(it.up); };
  root.addEventListener('keydown', (e) => {
    if (e.target.matches('input') || e.ctrlKey || e.metaKey || e.altKey) return;
    const step = 90, act = { '+': () => coast(0.4, 0, 0, 130), '=': () => coast(0.4, 0, 0, 130), '-': () => coast(-0.4, 0, 0, 130), Escape: out,
      ...(e.target === canvas ? { ArrowLeft: () => coast(0, -step, 0, 110), ArrowRight: () => coast(0, step, 0, 110), ArrowUp: () => coast(0, 0, -step, 110), ArrowDown: () => coast(0, 0, step, 110) } : {}) }[e.key];
    if (act) { e.preventDefault(); act(); }
  });
  $('map-in').addEventListener('click', () => coast(0.55, 0, 0, 160));
  $('map-less').addEventListener('click', () => coast(-0.55, 0, 0, 160));
  $('map-out').addEventListener('click', out);

  // Search: philosophers, topics, questions, entries, and claims.
  const find_ = $('map-find'), found = $('map-found');
  const fold = (s) => s.normalize('NFD').replace(/\p{M}/gu, '').toLowerCase();
  const catalog = [...things.values()].filter((t) => ['topic', 'version', 'entry', 'person', 'claim'].includes(t.kind)).map((t) => ({ t, name: fold(t.short + ' ' + (t.kind === 'claim' ? '' : t.text)), body: fold(t.text) }));
  function search() {
    const q = fold(find_.value.trim());
    if (q.length < 2) { found.hidden = true; return; }
    const hits = catalog.map((c) => ({ c, s: c.name.startsWith(q) ? 0 : c.name.includes(' ' + q) ? 1 : c.name.includes(q) ? 2 : c.body.includes(q) ? 3 : 9 })).filter((h) => h.s < 9).sort((a, b) => a.s - b.s || (b.c.t.n || 0) - (a.c.t.n || 0)).slice(0, 8);
    found.replaceChildren(...(hits.length ? hits.map(({ c: { t } }) => {
      const b = el('button', { type: 'button' }, el('span', { textContent: t.kind === 'person' ? t.text : t.short }), el('small', { textContent: t.kind === 'claim' ? `Claim in ${entryOf.get(t.entry).label}` : { entry: 'Entry', topic: 'Topic', version: `Question, ${t.when || 'no date yet'}`, person: 'Philosopher' }[t.kind] }));
      b.addEventListener('click', () => { found.hidden = true; find_.value = ''; visit(t.key); });
      return el('li', {}, b);
    }) : [el('li', { className: 'none', textContent: 'Nothing on the map matches that.' })]));
    found.hidden = false;
  }
  find_.addEventListener('input', search);
  find_.addEventListener('focus', search);
  find_.form.addEventListener('submit', (e) => { e.preventDefault(); found.querySelector('button')?.click(); });
  find_.form.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') { found.hidden = true; e.stopPropagation(); }
    if (e.key === 'ArrowDown' || e.key === 'ArrowUp') { const all = [find_, ...found.querySelectorAll('button')], i = all.indexOf(document.activeElement) + (e.key === 'ArrowDown' ? 1 : -1); if (all[i]) { e.preventDefault(); all[i].focus(); } }
  });
  document.addEventListener('pointerdown', (e) => { if (!find_.form.contains(e.target)) found.hidden = true; });

  // ------------------------------------------------------------------------------ start

  function measure() {
    const b = canvas.getBoundingClientRect(), before = S, dpr = Math.min(2.5, devicePixelRatio || 1);
    if (!b.width || !b.height) return;
    W = b.width; H = b.height; S = Math.min(W, H) / 2;
    canvas.width = Math.round(W * dpr); canvas.height = Math.round(H * dpr);
    if (!world) {
      aspect = Math.max(0.62, Math.min(1.75, W / H));
      cam.in = world = place('root', null, 0, 0, 1, 0);
      cam.k = fitWhole();
    } else if (before) { cam.k *= cam.in.up ? S / before : 1; settle(); }
    redraw();
  }
  try { await Promise.race([Promise.all(['400 16px ' + SERIF, '600 16px ' + SERIF, 'italic 400 16px ' + SERIF].map((f) => document.fonts.load(f))), new Promise((r) => setTimeout(r, 1500))]); } catch { /* the fallback fonts will do */ }
  measure();
  new ResizeObserver(measure).observe(canvas);
  const open = () => { const key = fromHash(); if (key && slug(key) !== written) { const it = find(key); if (it) fly(it, true); } };
  addEventListener('hashchange', open);
  open();
  wake();
  root.dataset.ready = '';
})();
