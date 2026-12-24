#!/usr/bin/env python3
"""mkroutes.py OUTDIR -- the routes gs_task.sh checks and their references, from the shipped headline rows (run at the
repo root, with origin/claude/cluster fetched).  Every route flow v30 ships (research/data/headline38/ours_v30.tsv:
x2 / x4 / p8, 4 seeds) and every x8 route u8m ships (ours_u8m.tsv, part u8m):
  A  the edge task's per-run outputs exist (farm parts tfedge_cut* / tfedge_comp*: origin/claude/cluster results;
     x8 farm edges: research/data/unroll8/farm/edge_K_sS): OUTDIR/ref/K_sS_FORM.ref by mkref.py;
  B  only rows.tsv / result.txt were kept (p8 local edges, x8 local edges, the two farm tasks the headline took from
     their local rerun): no per-run reference, listed with the reason;
  -  MISSING in the headline: listed only.
And the validation kernels' shipped routes (owner 2026-12-22 02:05 UTC: they join the suite once their table is recorded):
research/data/validation/edge_tasks.txt line N = farm task N of val_edge_a1 (1-11), a2 (12-21), b1 (22-39), b2 (40-57),
c1 (58-60); spec research/data/validation/specs/FORM/K_sS.spec:
  v  the edge task's result is on claude/cluster: OUTDIR/ref/val_K_sS_FORM.ref by mkref.py (request gensuite_v.sh, whose
     body copies the validation fixtures first, as vedge.sh does);
  V  no result yet (the edge task has not finished): listed; run mkroutes.py again when it has.
A route that research/data/speed/gen/census.tsv (the generator's own coverage census, at this checkout) says the
generator REFUSES (its latest status column) is moved to part R and not filed: its reason is the census's. Run
mkroutes.py again when the census changes (the refs are made either way).
Writes OUTDIR/routes.tsv: n part kernel seed form spec ref source vvp_task_cpu_s vvp_sim_cpu_s runs; part a / b = the
request part of an A route (a: x2 / x4 / p8, b: x8), c (rows.tsv only: gs_task.sh GS_LADDER=1), v (validation), B (none),
- (MISSING), V (validation, no result yet) or R (refused per census.tsv)."""
import csv, os, re, subprocess, sys
O = sys.argv[1]; os.makedirs(O + '/ref', exist_ok=True)
H = 'research/data/headline38'
def show(p):
    r = subprocess.run(['git', 'show', 'origin/claude/cluster:' + p], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None
def phases(txt):
    if not txt: return 'NA', 'NA'
    t = re.search(r'^total\s+\d+\s+\S+\s+(\d+)', txt, re.M); g = re.search(r'^gls-sim\s+\d+\s+\S+\s+(\d+)', txt, re.M)
    return (t.group(1) if t else 'NA'), (g.group(1) if g else 'NA')
rows = []
v30 = list(csv.DictReader(open(H + '/ours_v30.tsv'), delimiter='\t'))
u8m = [r for r in csv.DictReader(open(H + '/ours_u8m.tsv'), delimiter='\t') if r['part'] == 'u8m']
for r in v30 + u8m:
    k, s, form, spec = r['kernel'], r['seed'], r['form'], r['spec']
    name = '%s_s%s_%s' % (k, s, form)
    if r['status'] == 'MISSING':
        rows.append(['-', k, s, form, spec, '-', 'MISSING in the headline', 'NA', 'NA', 'NA']); continue
    src = None; tc = gs = 'NA'; loc = None
    if r['part'].startswith(('cut', 'comp')):
        base = 'results/tfedge_%s/%s' % (r['part'], r['task'])
        tc, gs = phases(show(base + '/phases.txt'))
        if show(base + '/result.txt'):
            src = 'origin/claude/cluster:' + base
        else:
            why = 'farm task has no result (the headline took its local rerun)'
            loc = 'research/data/tripfuse/local_%s_t%s' % (r['part'], r['task'])
    elif r['part'] == 'u8m':
        d = 'research/data/unroll8/farm/edge_%s_s%s' % (k, s)
        if os.path.isdir(d + '/g'):
            src = d; tc, gs = phases(open(d + '/phases.txt').read() if os.path.exists(d + '/phases.txt') else None)
        else:
            why = 'x8 edge ran locally: rows only'; loc = 'research/data/unroll8/edge_local/%s_s%s' % (k, s)
    elif r['part'] == 'p8loc':
        why = 'p8 edge ran locally: rows only'; loc = 'research/data/pred8v29/ours_local/%s_s%s' % (k, s)
    else:
        why = 'unknown part %s' % r['part']
    if src:
        ref = 'research/data/speed/gen/suite/ref/%s.ref' % name
        subprocess.run([sys.executable, os.path.dirname(os.path.abspath(__file__)) + '/mkref.py', src, O + '/ref/%s.ref' % name],
                       check=True, stdout=subprocess.DEVNULL)
        rows.append(['A', k, s, form, spec, ref, src, tc, gs, r['runs']])
    elif loc and os.path.exists(loc + '/rows.tsv'):   # part c: GS_LADDER=1 against rows.tsv
        ref = 'research/data/speed/gen/suite/ref/%s.ref' % name
        subprocess.run([sys.executable, os.path.dirname(os.path.abspath(__file__)) + '/mkref.py', loc, O + '/ref/%s.ref' % name],
                       check=True, stdout=subprocess.DEVNULL)
        rows.append(['C', k, s, form, spec, ref, loc + ' (' + why + ')', tc, gs, r['runs']])
    else:
        rows.append(['B', k, s, form, spec, '-', why, tc, gs, r['runs']])
# request part: a = x2 / x4 / p8 routes (16G), b = x8 routes (32G: an x8 rebuild met an oom_kill at 16G); the longest first
for x in rows:
    x[0] = ('b' if x[3] == 'u8' else 'a') if x[0] == 'A' else 'c' if x[0] == 'C' else x[0]
VAL = 'research/data/validation'
cen = {}
if os.path.exists('research/data/speed/gen/census.tsv'):
    for l in open('research/data/speed/gen/census.tsv'):
        f = l.rstrip('\n').split('\t')
        if f[0] != 'ours': continue
        st = [x for x in f[5:] if x.startswith(('OK', 'REFUSED'))]
        if st: cen[(f[2], f[3], {'x8': 'u8'}.get(f[1], f[1]))] = st[-1]
vreq = [(1, 11, 'a1'), (12, 21, 'a2'), (22, 39, 'b1'), (40, 57, 'b2'), (58, 60, 'c1')]
vl = [l.split() for l in open(VAL + '/edge_tasks.txt') if l.strip() and not l.startswith('#')]
for n, (form, k, s) in enumerate(vl, 1):
    spec = '%s/specs/%s/%s_s%s.spec' % (VAL, form, k, s)
    req = next((q for a, b, q in vreq if a <= n <= b), None)
    if req is None:
        rows.append(['V', k, s, form, spec, '-', 'edge_tasks.txt line %d: no val_edge request covers it' % n, 'NA', 'NA', 'NA']); continue
    base = 'results/val_edge_%s/%d' % (req, n)
    res = show(base + '/result.txt')
    tc, gs = phases(show(base + '/phases.txt'))
    if res and 'status=' in res and show(base + '/rows.tsv'):
        name = 'val_%s_s%s_%s' % (k, s, form)
        ref = 'research/data/speed/gen/suite/ref/%s.ref' % name
        subprocess.run([sys.executable, os.path.dirname(os.path.abspath(__file__)) + '/mkref.py', 'origin/claude/cluster:' + base,
                        O + '/ref/%s.ref' % name], check=True, stdout=subprocess.DEVNULL)
        nr = len([l for l in (show(base + '/rows.tsv') or '').splitlines() if l.strip()])
        rows.append(['v', k, s, form, spec, ref, 'origin/claude/cluster:' + base, tc, gs, str(nr)])
    else:
        rows.append(['V', k, s, form, spec, '-', 'val_edge_%s task %d has no result yet' % (req, n), tc, gs, 'NA'])
for x in rows:
    st = cen.get((x[1], x[2], x[3]), '')
    if x[0] in ('a', 'b', 'c', 'v') and st.startswith('REFUSED'):
        x[0] = 'R'; x[6] = 'census.tsv: ' + st + ' (source ' + x[6] + ')'
rows.sort(key=lambda x: (x[0] not in 'abcv', x[0], x[3] != 'u8', -float(x[7]) if x[7] != 'NA' else 0))
with open(O + '/routes.tsv', 'w') as f:
    f.write('# n\tpart\tkernel\tseed\tform\tspec\tref\tsource\tvvp_task_cpu_s\tvvp_sim_cpu_s\truns (mkroutes.py; n = the task number in request part a / b / c / v)\n')
    n = {}
    for x in rows:
        if x[0] in ('a', 'b', 'c', 'v'):
            n[x[0]] = n.get(x[0], 0) + 1; f.write('\t'.join([str(n[x[0]])] + x) + '\n')
        else:
            f.write('\t'.join(['-'] + x) + '\n')
print('a %d, b %d, c %d, v %d, R (refused per census.tsv, not filed) %d, B (no reference) %d, MISSING %d, V (validation, no result yet) %d'
      % tuple(sum(x[0] == c for x in rows) for c in ('a', 'b', 'c', 'v', 'R', 'B', '-', 'V')))
