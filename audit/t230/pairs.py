#!/usr/bin/env python3
"""T230 (audit, own code): flow A against flow B on the same (kernel, seed), from the farm's result lines at a
claude/cluster commit. A route counts when its result line says status=PASS, rule=clean, bits=EQUIVALENT and P is a
number; within a flow a later part supersedes an earlier one for the same (kernel, seed).
usage: pairs.py CLUSTER_REF "A parts,comma" "B parts,comma" [seeds 1,2]"""
import re, subprocess, sys, statistics as st, math
ref, A, B = sys.argv[1], sys.argv[2].split(','), sys.argv[3].split(',')
seeds = set(sys.argv[4].split(',')) if len(sys.argv) > 4 else None
def git(*a): return subprocess.run(['git', '-C', '/tmp/bot/repo'] + list(a), capture_output=True, text=True).stdout
def routes(parts):
    out = {}
    for p in parts:
        for t in git('ls-tree', '--name-only', '%s:results/%s' % (ref, p)).split():
            l = git('show', '%s:results/%s/%s/result.txt' % (ref, p, t)).split('\n')[0]
            w = l.split()
            if len(w) < 2: continue
            kv = dict(re.findall(r'(\w+)=(\S+)', l))
            if kv.get('status') != 'PASS' or kv.get('rule') != 'clean' or kv.get('bits') != 'EQUIVALENT' or not kv.get('P', '').isdigit(): continue
            if seeds and w[1] not in seeds: continue
            out[(w[0], w[1])] = (int(kv['P']), p)
    return out
a, b = routes(A), routes(B)
keys = sorted(set(a) & set(b))
r = [b[k][0] / a[k][0] for k in keys]
print("pairs %d; B/A median %.4f (%+.1f %%), geomean %.4f (%+.1f %%); B faster %d, slower %d, equal %d" % (len(r), st.median(r), 100 * (st.median(r) - 1), math.exp(sum(map(math.log, r)) / len(r)), 100 * (math.exp(sum(map(math.log, r)) / len(r)) - 1), sum(x < 1 for x in r), sum(x > 1 for x in r), sum(x == 1 for x in r)))
for k, x in sorted(zip(keys, r), key=lambda kx: kx[1]):
    print("  %s s%s  A %d (%s)  B %d (%s)  %+.1f %%" % (k[0], k[1], a[k][0], a[k][1], b[k][0], b[k][1], 100 * (x - 1)))
