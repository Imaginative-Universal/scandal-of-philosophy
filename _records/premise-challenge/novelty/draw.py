#!/usr/bin/env python3
"""Draw the sample for condition 5 (novelty) of the premise challenge.

Frame: every item of `claims` in the front matter of the files in `_entries/` on the main branch at
commit 2544931 whose `level` is 3 or higher and which has no `withdrawn` field. The ledger format
defines that list as the claims an entry makes in its own voice.
Order: by entry slug, then by the number in the claim's id.
Seed: the first 16 hexadecimal digits of the SHA-256 of `failure-conditions.md` as registered in
commit 284294b, read as an integer. The file was fixed before the frame was looked at.
Draw: random.Random(seed).sample(frame, 20), Python 3.

Usage: draw.py ENTRIES_DIR FAILURE_CONDITIONS_FILE
"""
import glob, hashlib, random, re, sys
import yaml

entries, registered = sys.argv[1], sys.argv[2]
frame = []
for f in sorted(glob.glob(entries + '/*.md')):
    fm = yaml.safe_load(re.match(r'---\n(.*?)\n---\n', open(f, encoding='utf-8').read(), flags=re.S).group(1))
    for c in fm.get('claims') or []:
        if isinstance(c.get('level'), int) and c['level'] >= 3 and not c.get('withdrawn'):
            num = int(re.search(r'(\d+)$', c['id']).group(1))
            frame.append((fm['slug'], num, c['id'], c['level'], c['claim']))
frame.sort()
seed = int(hashlib.sha256(open(registered, 'rb').read()).hexdigest()[:16], 16)
sample = random.Random(seed).sample(frame, 20)
print(f'frame {len(frame)} claims; seed {seed}')
for slug, num, cid, level, claim in sample:
    print(f'{cid}\t{level}\t{claim}')
