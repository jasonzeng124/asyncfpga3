#!/usr/bin/env python3
"""coverage.py RESDIR -- rerun gensim (GENSIM_STATS=1, GENSIM_DIST=1) on every stimulus of a runall.py result dir:
per class the $dist_normal draws (LUT runt / FF aperture and runt laws) and event counts, i.e. whether the
metastability paths were exercised at all."""
import sys, os, json, subprocess, collections, re
res = os.path.abspath(sys.argv[1])
TB = None
tot = collections.defaultdict(collections.Counter)
for l in open(os.path.join(res, 'results.jsonl')):
    r = json.loads(l)
    if r.get('status') not in ('SAME', 'DIFF'):
        continue
    b = os.path.join(res, r['cls'], r['case'])
    st = os.path.join(b, 'r_' + r['tag'], 'stim.txt')
    if not os.path.exists(os.path.join(b, 'gs', 'gensim')):
        continue
    p = subprocess.run([os.path.join(b, 'gs', 'gensim'), '-d', os.path.join(b, 'gs', 'delays.bin'), '+STIM=' + st,
                        '+TEND=%d' % r['tend']] + r['plus'], stdout=subprocess.DEVNULL, stderr=subprocess.PIPE,
                       env=dict(os.environ, GENSIM_STATS='1', GENSIM_DIST='1'))
    e = p.stderr.decode()
    c = tot[r['cls']]
    c['stimuli'] += 1
    c['lut_draws'] += len(re.findall(r'^DIST t=\d+ lut', e, re.M))
    c['ff_draws'] += len(re.findall(r'^DIST t=\d+ ff', e, re.M))
    m = re.search(r'gensim: (\d+) events', e)
    c['events'] += int(m.group(1)) if m else 0
for k, c in sorted(tot.items()):
    print('%-10s stimuli %4d  events %10d  LUT runt/meta draws %6d  FF aperture/runt draws %6d' % (k, c['stimuli'], c['events'], c['lut_draws'], c['ff_draws']))
