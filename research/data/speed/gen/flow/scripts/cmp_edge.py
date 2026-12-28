#!/usr/bin/env python3
"""cmp_edge.py OUTDIR REF -- a PATCHED edge_task.sh run (OUTDIR) against gen_suite's reference of the farm's vvp edge task
(REF, research/data/speed/gen/suite/mkref.py's format): the result line (every field but nextpnr), rows.tsv (rung, META,
verdict line, lat sum, fasm md5), each run's verdict.txt md5 and benchres md5 (gs_task.sh's form: the BENCHRES / MEMPORT /
RUNT lines of run.log, then "RAMB18 lines: N"), ladder.txt md5 and every rung's fasm md5. No normalization."""
import hashlib, os, re, sys
O, REF = sys.argv[1:3]
ref = open(REF).read().splitlines()
md5 = lambda b: hashlib.md5(b).hexdigest()
bad = 0
def chk(name, a, b):
    global bad
    ok = a == b
    bad += not ok
    print('%-28s %s%s' % (name, 'same' if ok else 'DIFF', '' if ok else '  (patched %r, ref %r)' % (a, b)))
res = open(os.path.join(O, 'result.txt')).read().split()
rr = [l for l in ref if l.startswith('result ')][0].split()[1:]
strip = lambda f: [x for x in f if not x.startswith('nextpnr=')]
chk('result line', strip(res), strip(rr))
rows = [l.split('\t') for l in open(os.path.join(O, 'rows.tsv')).read().splitlines()]
rrows = [l.split('\t')[1:] for l in ref if l.startswith('row\t')]
chk('rows.tsv', sorted(map(tuple, rows)), sorted(map(tuple, rrows)))
for l in ref:
    m = re.match(r'run (\S+) verdict_md5 (\S+) benchres_md5 (\S+)', l)
    if not m: continue
    run, vm, bm = m.groups()
    d = os.path.join(O, 'g', run)
    v = open(os.path.join(d, 'verdict.txt'), 'rb').read()
    log = open(os.path.join(d, 'meas', 'env', 'run.log'), 'rb').read().decode('latin-1').splitlines(True)
    br = ''.join(x for x in log if re.match(r'^(BENCHRES|MEMPORT|RUNT)', x)) + 'RAMB18 lines: %d\n' % sum(1 for x in log if x.startswith('RAMB18'))
    chk('run %s verdict' % run, md5(v), vm)
    chk('run %s benchres' % run, md5(br.encode('latin-1')), bm)
lm = [l.split()[1] for l in ref if l.startswith('ladder_md5 ')]
if lm and lm[0] != 'NONE':
    chk('ladder.txt', md5(open(os.path.join(O, 'ladder.txt'), 'rb').read()), lm[0])
for l in ref:
    m = re.match(r'rungmd5 (\S+) .*fasm (\S+)', l)
    if m:
        f = open(os.path.join(O, 'h', m.group(1), 'md5.txt')).read()
        chk('rung %s fasm' % m.group(1), re.search(r'fasm (\S+)', f).group(1), m.group(2))
print('ALL SAME' if not bad else '%d DIFF' % bad)
