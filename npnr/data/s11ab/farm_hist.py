#!/usr/bin/env python3
"""farm_hist.py -- s11ab helper: the v34 refresh's farm rows of the s11 sample (kernel, form, seeds 1-4): per row the
request, task, nextpnr, status / clean, wall_s, and phase_prof's wall / cpu (+unseen) -> mean threads.  Reads git objects
(origin/claude/research requests, origin/claude/cluster results) from the repo in cwd."""
import subprocess, re, sys, collections
def g(*a):
    r = subprocess.run(['git'] + list(a), capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None
SAMPLE = {'varshift': 'u4', 'xorshift': 'u8', 'crcu8': 'u4', 'bit_count': 'p8', 'fold64': 'u4', 'collatz64': 'p8',
          'branchloop': 'p8', 'lfsrfind': 'x2', 'xbingcd': 'x2', 'binary_search': 'x2', 'memsum': 'x2', 'gather': 'x2',
          'if_loop_1': 'x2', 'horner': 'u8', 'digitdiv': 'x2', 'countloop': 'u8'}
tasks = {}
for l in g('show', '7c175acc381:research/data/v34/tasks_v34.txt').splitlines():
    if l.startswith('#') or not l.strip(): continue
    n, k, s, f = l.split()[:4]
    if SAMPLE.get(k) == f and int(s) <= 4: tasks[int(n)] = (k, f, int(s))
reqs = [l.split('/')[-1][:-3] for l in g('ls-tree', '--name-only', 'origin/claude/research', 'research/cluster/requests/').split()
        if re.search(r'/v34\w*\.sh$', l)]
out = []
for rq in reqs:
    body = g('show', 'origin/claude/research:research/cluster/requests/%s.sh' % rq) or ''
    m = re.search(r'^ROWS="([^"]*)"', body, re.M)
    if not m: continue
    rows = [int(x) for x in m.group(1).split(',') if x]
    st = g('show', 'origin/claude/cluster:results/%s/status.txt' % rq) or ''
    hdr = re.search(r'tasks\s+(\S+) \((\d+)\), (\d+) cores, (\S+), (\d+) min', st)
    el = {int(a): b for a, b in re.findall(r'^(\d+) \S+ (\S+) ', st, re.M)}
    for i, n in enumerate(rows, 1):
        if n not in tasks: continue
        res = g('show', 'origin/claude/cluster:results/%s/%d/result.txt' % (rq, i)) or ''
        ph = g('show', 'origin/claude/cluster:results/%s/%d/phases.txt' % (rq, i)) or ''
        kv = dict(re.findall(r'(\w+)=(\S+)', res.split(' || ')[0])) if res else {}
        tw = re.search(r'^total\s+(\d+)\s+\S+\s+(\d+)', ph, re.M); un = re.search(r'unseen_cpu_s (\d+)', ph)
        thr = '%.2f' % ((int(tw.group(2)) + int(un.group(1))) / max(1, int(tw.group(1)))) if tw and un else 'NA'
        k, f, s = tasks[n]
        out.append((k, f, s, n, rq, i, hdr.group(3) if hdr else '?', kv.get('nextpnr', 'NA'), kv.get('status', 'none'),
                    kv.get('clean', '-'), kv.get('wall_s', 'NA'), el.get(i, '-'), thr, kv.get('sizer', '-'), kv.get('kwin_smax_ps', 'NA'),
                    kv.get('area', 'NA').split('k_lut:')[-1].split(',')[0] if 'k_lut' in kv.get('area', '') else 'NA'))
print('\t'.join('kernel form seed row request task cores nextpnr status clean wall_s elapsed threads sizer kwin_smax k_lut'.split()))
for r in sorted(out): print('\t'.join(map(str, r)))
