#!/usr/bin/env python3
"""T250 (audit, own code): BOARD-QUEUE item 62 pre-run. Every spec in research/data/suite/board/v14s234 (research
573594de76) against the farm's v14 seed 2-4 result lines (claude/cluster): the cited part/task exists, names the same
kernel and seed, sdf equal, status=PASS draws=4/4 rule=clean bits=EQUIVALENT ffmux-clean; every judged (kernel, seed)
of those parts has a spec (latest part wins: base < _dsp < _r1 < _r2); the farm refill bqfill_v14s234 rebuilt each spec
to its SDF and FASM. usage: pre.py CLUSTER_REF SPEC_DIR"""
import re, subprocess, sys, os, glob, collections
ref, sd = sys.argv[1], sys.argv[2]
def git(*a): return subprocess.run(['git', '-C', '/tmp/bot/repo'] + list(a), capture_output=True, text=True).stdout
parts = [p for p in git('ls-tree', '--name-only', ref + ':results').split() if re.match(r'suite13t_s5a_v14_[234][ab](_dsp|_r\d)?$', p)]
def rank(p): m = re.search(r'_(dsp|r\d)$', p); return 0 if not m else (1 if m.group(1) == 'dsp' else 1 + int(m.group(1)[1:]))
parts.sort(key=lambda p: (p.split('_v14_')[1][:2], rank(p)))
farm = {}; best = {}; allj = collections.defaultdict(list)
for p in parts:
    for t in git('ls-tree', '--name-only', '%s:results/%s' % (ref, p)).split():
        l = git('show', '%s:results/%s/%s/result.txt' % (ref, p, t)).split('\n')[0]; w = l.split()
        if len(w) < 3: continue
        kv = dict(re.findall(r'(\w+)=(\S+)', l)); ok = (kv.get('status') == 'PASS' and kv.get('draws') == '4/4' and kv.get('rule') == 'clean' and kv.get('bits') == 'EQUIVALENT' and 'ffmux-clean' in w)
        farm[(p, t)] = (w[0], w[1], kv.get('sdf'), ok, kv.get('P'), l)
        best[(w[0], w[1])] = (p, t, ok, kv.get('sdf'))      # later part supersedes
        if ok: allj[(w[0], w[1])].append((p, t, kv.get('sdf')))
fill = {}
for t in git('ls-tree', '--name-only', ref + ':results/bqfill_v14s234').split():
    for l in git('show', '%s:results/bqfill_v14s234/%s/fill.txt' % (ref, t)).split('\n'):
        m = re.match(r'(\S+) :: board_rebuild: \S+ seed \d+ (\S+) -- sdf ([0-9a-f]+), trimmed fasm ([0-9a-f]+)', l)
        if m: fill[m.group(1)] = (m.group(2), m.group(3), m.group(4))
bad = []; n = 0; seen = set(); byseed = collections.Counter()
for f in sorted(glob.glob(os.path.join(sd, '*.spec'))):
    n += 1; name = os.path.basename(f)[:-5]; txt = open(f).read()
    g = lambda k: re.search('^%s=(.*)$' % k, txt, re.M).group(1)
    K, S, SDF, FASM = g('K'), g('SEED'), g('SDF'), g('FASM'); byseed[S] += 1
    m = re.search(r'farm results (\S+)/(\d+)\)', txt); p, t = m.group(1), m.group(2)
    fk = farm.get((p, t)); seen.add((K, S))
    if not fk: bad.append('%s: cited %s/%s missing' % (name, p, t)); continue
    if (fk[0], fk[1]) != (K, S) or fk[2] != SDF or not fk[3]: bad.append('%s: farm %s/%s says %s' % (name, p, t, fk[5][:200]))
    b = best.get((K, S))
    if b and (b[0], b[1]) != (p, t): bad.append('%s: cites %s/%s but the latest part for (%s,%s) is %s/%s ok=%s sdf=%s' % (name, p, t, K, S, b[0], b[1], b[2], b[3]))
    fl = fill.get(name)
    if not fl or fl[0] != 'OK' or fl[1] != SDF or fl[2] != FASM: bad.append('%s: bqfill %s vs spec sdf %s fasm %s' % (name, fl, SDF, FASM))
judged_latest = sorted(k for k, b in best.items() if b[2])
missing = [k for k in judged_latest if k not in seen]
earlier_only = [k for k in allj if k not in seen and k not in missing]
print('specs %d (by seed %s); farm parts %s' % (n, dict(sorted(byseed.items())), ' '.join(parts)))
print('farm (kernel, seed) with a judged latest route: %d; with a spec: %d; judged-latest without a spec: %d %s' % (len(judged_latest), len(seen & set(judged_latest)), len(missing), missing))
print('(kernel, seed) judged only in an earlier part (latest not judged), no spec: %d %s' % (len(earlier_only), earlier_only[:20]))
print('latest not judged (no spec expected): %d %s' % (sum(1 for b in best.values() if not b[2]), sorted(k for k, b in best.items() if not b[2])[:40]))
print('bqfill lines %d' % len(fill))
print('PROBLEMS %d' % len(bad)); [print('  ' + b) for b in bad[:60]]
