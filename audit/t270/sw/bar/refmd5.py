#!/usr/bin/env python3
"""refmd5.py RESULTS BARDIR REPO: ours side -- is the reference the vvp output of the SAME route the farm rebuilt?
For every ours task with a result: the spec's SDF= (at the part's farm commit) vs rebuild.txt's rebuilt sdf; the
reference's sdf (rungmd5 lines) vs both; every rung the task built (g/<rung>/mkrung.txt 'sdf S fasm F') vs the
reference's fasm for that rung (rungmd5 line, else the 'row' lines' last column).  Prints one line per task with a
problem and counts per part."""
import csv, re, subprocess, sys, os, collections
RES, BAR, REPO = sys.argv[1:4]
COMMIT = {'gensuite_a': 'b31ce792f7', 'gensuite_b': '17e4f2fe68', 'gensuite_c': '116c4da501', 'gensuite_v': '920108c0fd',
          'gensuite_x2a': '2964d84243', 'gensuite_x2c': '80387e3b99', 'gensuite_x2r': 'e16fce0a4e'}
def show(c, p): return subprocess.run(['git', '-C', REPO, 'show', '%s:%s' % (c, p)], capture_output=True, text=True).stdout
T = [r for r in csv.DictReader(open(os.path.join(BAR, 'table.tsv')), delimiter='\t') if r['side'] == 'ours' and r['status'] != '-']
tot = collections.Counter()
for r in T:
    c = COMMIT[r['part']]; d = os.path.join(RES, r['part'], r['task'])
    spec = show(c, r['spec']); ref = show(c, r['ref'])
    ssdf = (re.search(r'^SDF=(\S+)', spec, re.M) or [None, None])[1]
    rb = open(os.path.join(d, 'rebuild.txt'), errors='replace').read() if os.path.exists(os.path.join(d, 'rebuild.txt')) else ''
    m = re.search(r'OK -- sdf (\S+), trimmed fasm (\S+)', rb); bsdf = m.group(1) if m else None
    rsdf = set(re.findall(r'^rungmd5 \S+ sdf (\S+)', ref, re.M))
    rf = {a: b for a, b in re.findall(r'^rungmd5 (\S+) sdf \S+ fasm (\S+)', ref, re.M)}
    for a, b in re.findall(r'^row\t(\S+)\t\d+\t[^\t]*\t[^\t]*\t(\S+)$', ref, re.M): rf.setdefault(a, b)
    src = (re.search(r'^# .* from (\S+)', ref, re.M) or [None, '-'])[1]
    probs = []; nr = ne = 0
    if ssdf is None: probs.append('spec-no-SDF')
    if bsdf is None: probs.append('no-rebuild-OK-line')
    elif bsdf != ssdf: probs.append('rebuilt sdf %s != spec %s' % (bsdf, ssdf))
    if rsdf and ssdf not in rsdf: probs.append('ref sdf %s != spec %s' % (','.join(rsdf), ssdf))
    gd = os.path.join(d, 'g')
    for rung in sorted(os.listdir(gd)) if os.path.isdir(gd) else []:
        mf = os.path.join(gd, rung, 'mkrung.txt')
        if '_m' in rung or not os.path.exists(mf): continue
        m = re.search(r'sdf (\S+) fasm (\S+)', open(mf, errors='replace').read())
        if not m: continue
        nr += 1
        if rf.get(rung) == m.group(2): ne += 1
        else: probs.append('rung %s fasm %s ref %s' % (rung, m.group(2), rf.get(rung)))
        if m.group(1) != ssdf: probs.append('rung %s sdf %s != spec' % (rung, m.group(1)))
    tot[(r['part'], 'tasks')] += 1; tot[(r['part'], 'rungs')] += nr; tot[(r['part'], 'rungs_equal')] += ne
    tot[(r['part'], 'sdf_ok')] += int(bsdf is not None and bsdf == ssdf and (not rsdf or ssdf in rsdf))
    if probs: print('%s/%s %s s%s %s %s [%s] ref-src %s: %s' % (r['part'], r['task'], r['kernel'], r['seed'], r['form'], r['cls'], r['status'], src, '; '.join(probs)[:300]))
for p in COMMIT:
    print(p, 'tasks', tot[(p, 'tasks')], 'sdf spec=rebuilt=ref', tot[(p, 'sdf_ok')], 'rungs with mkrung md5', tot[(p, 'rungs')], 'fasm = ref', tot[(p, 'rungs_equal')])
