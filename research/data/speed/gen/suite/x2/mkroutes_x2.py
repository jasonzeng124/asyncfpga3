#!/usr/bin/env python3
"""mkroutes_x2.py [CLRES] -- the route list of gensuite_x2 (gsx helper, 2026-12-22; audit T268 4e): every v30 route of
routes.tsv that has NO full-level SAME after gensuite_a / b / c, to be checked by gs_task.sh v2 at the filing head (the
generator after gen stage 6 + gen_dyn_*: @ANE, RAMB18 port B, DSP48E1 BCASC covered).  Run at the repo root;
CLRES = a directory with results/gensuite_{a,b,c} of origin/claude/cluster (default: read them with git show from
origin/claude/cluster).  Writes research/data/speed/gen/suite/routes_x2.tsv and, for every file reference it lists,
research/data/speed/gen/suite/ref2/<name>.ref = mkref.py v2 of the route's own source (the v1 .ref + per-run
completeness, per-line md5s, RAMB18 count).
Which routes (in this order):
  part c (38, GS_LADDER=1: rows-only references -> a fresh vvp of EVERY judged run is the reference, level=full):
    always (gensuite_c compared verdict lines only); per-route settings from x2/cost_c.tsv (a vvp that cannot fit one
    farm task: GS_NOREF; a route over ~600 min at 2 cores: split by GS_RUNSEL, merged by x2/gs_merge.py);
  part b / v / a: a route whose gensuite result is not "status=SAME ... level=full" (NO-CHECK, DIFFERS, REBUILD-FAILED,
    ...); a part-a route not landed yet is listed only if routes_x.tsv predicts its refusal (an x-output reference run);
    part v routes keep gensuite_v's fixture prelude (the request body copies the validation fixture when part = v);
  part R (36): the routes census.tsv refused at 9ec2733f40 (RAMB18 port B, DSP48E1 BCASC), accepted since stage 6;
  part - (2, MISSING in the headline): listed with ref NONE (no reference edge exists) and the reason.
x-field runs: suite/gen_x7/xruns.tsv's part-c runs with an x in a BENCHRES field, compared on the verdict line only by
gensuite_c (18), are named in their route's source column and listed in x2/xruns_x2.tsv with the task that compares
their whole log against a fresh vvp (or why none can).
Requests: gensuite_x2c = parts c and b (32G), gensuite_x2r = part R, gensuite_x2a = parts a and v (16G); task numbers in order."""
import os, re, subprocess, sys
SU = 'research/data/speed/gen/suite'
cl = sys.argv[1] if len(sys.argv) > 1 else None
def res(part, n):
    rel = 'results/gensuite_%s/%s/result.txt' % (part, n)
    if cl:
        p = os.path.join(cl, rel)
        return open(p).read() if os.path.exists(p) else None
    r = subprocess.run(['git', 'show', 'origin/claude/cluster:' + rel], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None
R = [l.rstrip('\n').split('\t') for l in open(SU + '/routes.tsv') if not l.startswith('#')]
X = {(f[1], f[2]) for f in (l.rstrip('\n').split('\t') for l in open(SU + '/routes_x.tsv') if not l.startswith('#'))}
cost = {}
for l in open(SU + '/x2/cost_c.tsv'):
    f = l.rstrip('\n').split('\t')
    if f[0].isdigit(): cost[f[0]] = f
CR = {}   # x2/cost_c_runs.tsv: n -> {run: (priced vvp s, events|unpriced, fixed s)}
for l in open(SU + '/x2/cost_c_runs.tsv'):
    f = l.rstrip('\n').split('\t'); CR.setdefault(f[0], {})[f[1]] = (float(f[2]), f[3], float(f[4]))
FIXB = {'6': 2370 + 2096 + 300}   # a single-run split task: rebuild + ke_iter walls (gensuite_c/6 cost.tsv) + env / gen
def est_c(n, sel=None, noref=''):
    r = CR.get(n)
    if not r: return 'NA'
    ship = r.get('ship_m0', (0, 0, 0))[0]
    pr = {x: (v if e != 'unpriced' else ship) for x, (v, e, _) in r.items()
          if (sel is None or x in sel.split(',')) and x not in noref.split(',')}
    fixed = FIXB[n] if (sel and n in FIXB and 'ship_m0' not in sel.split(',')) else list(r.values())[0][2]
    if not pr: return str(round(fixed / 60))
    return str(round((fixed + max(max(pr.values()), sum(pr.values()) / 2)) / 60))
# per-route settings for part c (x2/cost_c.tsv; README "gensuite_x2"): unreachable runs and splits
NOREF = {'5': 'd8_m0', '14': 'd6_m0'}          # horner s2 d8 ~715 h, digitdiv s1 d6 ~51 h of vvp (model)
SPLIT = {'6': [('A', 'ship_m0,ke_m0,ke1_m0,d1_m0,d2_m0,d3_m0,d4_m0,d6_m0,d4_m1,d4_m2', '-'),
               ('B', 'd5_m0', 'GS_TB=36384 GS_TRACE_PS=300000')]}   # quadrec s1: d5's vvp ~8.5-13.3 h alone
TC = {'a': [], 'c': [], 'r': []}
XR = {}   # part-c task -> [run] with an x in a BENCHRES field, compared on the verdict line only (gen_x7 xruns.tsv)
for l in open(SU + '/gen_x7/xruns.tsv'):
    f = l.rstrip('\n').split('\t')
    if l.startswith('#') or not f[0].startswith('gensuite_c/') or not f[6].startswith('NOT-compared'): continue
    XR.setdefault(f[0].split('/')[1], []).append(f[4])
XL = []   # x2/xruns_x2.tsv lines
def src_of(f):
    m = re.search(r'\(source ([^)]*)\)', f[7])
    s = m.group(1) if m else f[7].split(' ')[0]
    return s
def ref2(f):
    name = os.path.basename(f[6])
    out = '%s/ref2/%s' % (SU, name)
    os.makedirs(SU + '/ref2', exist_ok=True)
    r = subprocess.run(['python3', '-I', SU + '/mkref.py', src_of(f), out], capture_output=True, text=True)
    if r.returncode != 0 or not os.path.exists(out):
        sys.exit('mkref.py failed for %s: %s' % (src_of(f), r.stderr[-300:]))
    return out
def est_file(f, hist=None):
    # minutes at 2 cores: the route's own gensuite task's wall when it has one (phases.txt total), else the larger of two
    # fits to gensuite_v / b's 70 tasks (wall against the reference edge task's CPU): 1097 s + 0.086 x CPU (small routes:
    # the rebuild dominates) and 0.34 x CPU (the median ratio; large routes)
    if hist: return str(round(hist / 60))
    try: c = float(f[8])
    except ValueError: return 'NA'
    return str(round(max(1097 + 0.086 * c, 0.34 * c) / 60))
def wall(part, n):
    rel = 'results/gensuite_%s/%s/phases.txt' % (part, n)
    if cl:
        p = os.path.join(cl, rel); t = open(p).read() if os.path.exists(p) else ''
    else:
        r = subprocess.run(['git', 'show', 'origin/claude/cluster:' + rel], capture_output=True, text=True); t = r.stdout if r.returncode == 0 else ''
    m = re.search(r'^total\s+(\d+)', t, re.M)
    return float(m.group(1)) if m else None
def state(part, n):   # a task's state column in results/gensuite_<part>/status.txt (research, 2026-12-22 17:20: FAILED tasks)
    rel = 'results/gensuite_%s/status.txt' % part
    if cl:
        p = os.path.join(cl, rel); t = open(p).read() if os.path.exists(p) else ''
    else:
        r = subprocess.run(['git', 'show', 'origin/claude/cluster:' + rel], capture_output=True, text=True); t = r.stdout if r.returncode == 0 else ''
    m = re.search(r'^%s\s+(\S+)' % n, t.split('task state', 1)[-1], re.M)
    return m.group(1) if m else None
rows = []
for f in R:
    n, part, k, s, fm = f[0], f[1], f[2], f[3], f[4]
    if part == 'c':
        xs = '; x-field runs (gen_x7 xruns.tsv, verdict line only on gensuite_c): %s' % ','.join(XR[n]) if n in XR else ''
        for x in XR.get(n, []):
            if x in NOREF.get(n, '').split(','): XL.append([n, k, s, fm, x, 'NOT COMPARED', 'GS_NOREF: its fresh vvp cannot fit one farm task (x2/cost_c.tsv)'])
            elif n in SPLIT: XL.append([n, k, s, fm, x, 'compared', 'gensuite_x2c split %s' % [t for t, sel, _ in SPLIT[n] if x in sel.split(',')][0]])
            else: XL.append([n, k, s, fm, x, 'compared', 'gensuite_x2c (whole log, verdict, benchres vs a fresh vvp)'])
        if n in SPLIT:
            for tag, sel, xe in SPLIT[n]:
                rows.append(['c', 'c', k, s, fm, f[5], f[6], 'fresh', sel, xe, est_c(n, sel), 'part c task %s split %s (%s)%s' % (n, tag, f[7], xs)])
        else:
            xe = 'GS_NOREF=%s' % NOREF[n] if n in NOREF else '-'
            un = [x for x, (v, e, _) in CR.get(n, {}).items() if e == 'unpriced' and x not in NOREF.get(n, '').split(',')]
            rows.append(['c', 'c', k, s, fm, f[5], f[6], 'fresh', '-', xe, est_c(n, None, NOREF.get(n, '')),
                         'part c task %s (%s)%s%s' % (n, f[7], ('; unpriced (priced as ship): ' + ','.join(un)) if un else '', xs)])
    elif part in ('a', 'b', 'v'):
        r = res(part, n)
        full_same = bool(r) and r.startswith('status=SAME') and 'level=full' in r
        if full_same: continue
        failed = r is None and part == 'a' and state('a', n) == 'FAILED'   # gensuite_a done, task died with no result
        if r is None and part == 'a' and (part, n) not in X and not failed: continue   # pending, no predicted refusal
        why = (r.split(' ')[0] if r else 'FAILED (gensuite_a status.txt: no result.txt; died in the rule phase, no exit code)'
               if failed else 'not landed; routes_x.tsv: an x-output reference run')
        rows.append(['c' if part == 'b' else 'a', part, k, s, fm, f[5], ref2(f), 'file', '-', '-', est_file(f, wall(part, n) if r else None), 'part %s task %s: %s (%s)' % (part, n, why, src_of(f))])
    elif part == 'R':
        rows.append(['r', 'R', k, s, fm, f[5], ref2(f), 'file', '-', '-', est_file(f), 'refused at 9ec2733f40 (%s)' % f[7][:120]])
    elif part == '-':
        rows.append(['-', '-', k, s, fm, f[5], 'NONE', '-', '-', '-', 'NA', 'NOT FILED: %s; no reference edge exists' % f[7]])
names = {'c': 'gensuite_x2c', 'r': 'gensuite_x2r', 'a': 'gensuite_x2a', '-': 'none'}
cnt = {}
with open(SU + '/routes_x2.tsv', 'w') as o:
    o.write('# routes_x2.tsv (x2/mkroutes_x2.py; gs_task.sh v2): req task part kernel seed form spec ref mode(fresh = GS_LADDER=1, a fresh\n'
            '# vvp of every judged run is the reference | file = mkref.py v2 of the route\'s farm source) runsel xenv est_min(2 cores) source\n')
    for r in rows:
        q = names[r[0]]; cnt[q] = cnt.get(q, 0) + 1
        o.write('\t'.join([q, str(cnt[q]) if q != 'none' else '-'] + r[1:]) + '\n')
# the x-field runs' task numbers in gensuite_x2c
tn = {}
for i, r in enumerate([r for r in rows if r[0] == 'c']):
    m = re.match(r'part c task (\d+)( split (\w))?', r[11]); m and tn.setdefault((m.group(1), m.group(3)), i + 1)
with open(SU + '/x2/xruns_x2.tsv', 'w') as o:
    o.write('# xruns_x2.tsv (x2/mkroutes_x2.py): gensuite_c runs with an x in a BENCHRES field that gensuite_c compared on the verdict\n'
            '# line only (suite/gen_x7/xruns.tsv); in gensuite_x2c each is compared at full level against a fresh vvp, or not (why)\n'
            '# c_task kernel seed form run x2 x2c_task how\n')
    for x in XL:
        sp = re.search(r'split (\w)', x[6]); t = tn.get((x[0], sp.group(1) if sp else None), '-')
        o.write('\t'.join(x[:6] + [str(t), x[6]]) + '\n')
print(' '.join('%s %d' % kv for kv in sorted(cnt.items())), '; x-field runs', len(XL), 'compared', sum(1 for x in XL if x[5] == 'compared'))
