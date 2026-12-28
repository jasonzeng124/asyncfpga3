#!/usr/bin/env python3
"""mkroutes_dyn.py OUT.tsv -- the Dynamatic routes of the suite for dg_task.sh (the generated simulator against vvp, the
Dynamatic side), one row per route, with where its vvp reference lives and how the route was built.  Run at the repo root,
with origin/claude/cluster fetched.

Routes: research/data/headline38/dyn_v30best.tsv (flow v30's Dynamatic front, part a) and
research/data/validation/table/dyn_all.tsv (the validation kernels' Dynamatic routes, part v).  Each OK row is matched to
the farm task that produced it by (kernel, seed, edge_ps, first_fail_ps, runs, sim_wall_s) in
origin/claude/cluster:results/{dynedge38_*,val_dyn_*}/N/result.txt (exactly one match, else unmatched), or to a local run
kept in the repo (research/data/pred8v29/dyn_local/K_sS: the K = 8 routes; research/data/headline38/dynedge38_st2.tsv:
share_test_2, result line only).  A row that is not OK (MISSING, NO-RESULT, BUILD-FAILED, NOT-FILED) has no route.

Columns: n part kernel seed form front manifest env ref_src ref_commit status edge_ps first_fail_ps runs sim_wall_s
  front     the staged Dynamatic export root under $SHARED/dyn38/ (front, front_v20, front_v22, front_u4, front_p8,
            front_val, front_val_u4, front_val_p8)
  manifest  its sha256 manifest in the repo (the request's check)
  env       what the reference's request set besides the defaults: WRAP38_PORTB=1 (dynedge38_v22pb tasks 1-4), VAL
            (vdyn.sh's set-up: validation fixture as build/frontend/K, kernels / dynsrc copies, dyn/wide_args.patch or
            dyn/narrow_args.patch for the kernels listed there), '-' none
  ref_src   origin/claude/cluster:results/REQ/N, dir:PATH (a local run in the repo) or tsv:PATH (result line only)
  ref_commit the checkout the reference ran (status.txt's commit; 8acc13adfc for vdyn.sh's tools; '-' unknown)
n = the task number within its part (request gendyn_a / gendyn_v), the reference's sim_wall_s longest first."""
import csv, re, subprocess, sys, os

out = sys.argv[1]
git = lambda *a: subprocess.run(['git'] + list(a), capture_output=True, text=True).stdout
CL = 'origin/claude/cluster'
files = [l for l in git('ls-tree', '-r', '--name-only', CL, 'results/').split('\n')
         if re.match(r'^results/(dynedge38_[^/]*|val_dyn_[^/]*)/\d+/(result|task)\.txt$', l)]
blob = subprocess.run(['git', 'cat-file', '--batch'], input=''.join('%s:%s\n' % (CL, f) for f in files).encode(),
                      capture_output=True).stdout
T, pos = {}, 0
for f in files:
    nl = blob.index(b'\n', pos); sz = int(blob[pos:nl].split()[2]); c = blob[nl + 1:nl + 1 + sz].decode('utf8', 'replace')
    pos = nl + 1 + sz + 1
    _, req, t, fn = f.split('/')
    T.setdefault((req, int(t)), {})[fn] = c
farm = []
for (req, t), d in T.items():
    ls = [l for l in d.get('result.txt', '').split('\n') if 'status=' in l]
    if ls:
        kv = dict(re.findall(r'(\w+)=(\S+)', ls[-1]))
        farm.append((req, t, kv, d.get('task.txt', '')))
status_commit = {}
def commit_of(req):
    if req not in status_commit:
        st = git('show', '%s:results/%s/status.txt' % (CL, req))
        m = re.search(r'^commit\s+(\w+)', st, re.M)
        status_commit[req] = m.group(1)[:10] if m else '-'
    return status_commit[req]
FRONT = [(r'^dynedge38_[abc]\d*$', 'front', 'research/data/dynsil/k38/front_manifest.sha256'),
         (r'^dynedge38_u4[bs]$', 'front_u4', 'research/data/dynsame/front_u4_manifest.sha256'),
         (r'^dynedge38_v20s', 'front_v20', 'research/data/dynsame/front_v20_manifest.sha256'),
         (r'^dynedge38_v22(s|pb)$', 'front_v22', 'research/data/dynsame/front_v22_manifest.sha256')]
VALF = {'x2': ('front_val', 'research/data/validation/dyn/front_val_manifest.sha256'),
        'u4': ('front_val_u4', 'research/data/validation/dyn/front_val_u4_manifest.sha256'),
        'p8': ('front_val_p8', 'research/data/validation/dyn/front_val_p8_manifest.sha256')}
st2 = {(r['kernel'], r['seed']): r for r in csv.DictReader(open('research/data/headline38/dynedge38_st2.tsv'), delimiter='\t')}
rows, unmatched = [], []
def add(part, r, form):
    if r['status'] != 'OK':
        unmatched.append('%s %s s%s %s: %s (no route)' % (part, r['kernel'], r['seed'], form, r['status'])); return
    key = (r['kernel'], r['seed'], r['edge_ps'], r['first_fail_ps'], r['runs'], r['sim_wall_s'])
    c = [x for x in farm if (x[2].get('kernel'), x[2].get('seed'), x[2].get('edge_ps'), x[2].get('first_fail_ps'),
                             x[2].get('runs'), x[2].get('sim_wall_s')) == key]
    env = '-'
    if len(c) == 1:
        req, t, kv, task = c[0]
        src = '%s:results/%s/%d' % (CL, req, t)
        if req.startswith('val_dyn_'):
            f = re.search(r'form (\S+)', task)
            vf = (f.group(1) if f else form)
            fr, mf = VALF[vf]; env = 'VAL'; rc = '8acc13adfc'; form = 'x2' if vf == 'x2' else ('x4' if vf == 'u4' else vf)
        else:
            fr = mf = None
            for rx, a, b in FRONT:
                if re.match(rx, req):
                    fr, mf = a, b
            if fr is None:
                unmatched.append('%s %s s%s: request %s has no front rule' % (part, r['kernel'], r['seed'], req)); return
            if 'WRAP38_PORTB=1' in task:
                env = 'WRAP38_PORTB=1'
            rc = commit_of(req)
            form = 'x4' if fr == 'front_u4' else 'x2'
    elif len(c) > 1:
        unmatched.append('%s %s s%s: %d farm tasks match' % (part, r['kernel'], r['seed'], len(c))); return
    else:
        d = 'research/data/pred8v29/dyn_local/%s_s%s' % (r['kernel'], r['seed'])
        res = open(d + '/result.txt').read() if os.path.isfile(d + '/result.txt') else ''
        kv = dict(re.findall(r'(\w+)=(\S+)', res))
        if (kv.get('kernel'), kv.get('seed'), kv.get('edge_ps'), kv.get('first_fail_ps'), kv.get('runs'),
                kv.get('sim_wall_s')) == key:
            src, fr, mf, rc, form = 'dir:' + d, 'front_p8', 'research/data/pred8v29/front_p8_manifest.sha256', '-', 'p8'
        elif (r['kernel'], r['seed']) in st2 and st2[(r['kernel'], r['seed'])]['edge_ps'] == r['edge_ps']:
            src, fr, mf, rc, form = 'tsv:research/data/headline38/dynedge38_st2.tsv', 'front', \
                'research/data/dynsil/k38/front_manifest.sha256', '6becb0d785', 'x2'
        else:
            unmatched.append('%s %s s%s: no farm task or local run matches' % (part, r['kernel'], r['seed'])); return
    rows.append([part, r['kernel'], r['seed'], form, fr, mf, env, src, rc, 'OK', r['edge_ps'], r['first_fail_ps'],
                 r['runs'], r['sim_wall_s']])
for r in csv.DictReader(open('research/data/headline38/dyn_v30best.tsv'), delimiter='\t'):
    add('a', r, '-')
for r in csv.DictReader(open('research/data/validation/table/dyn_all.tsv'), delimiter='\t'):
    add('v', r, r.get('form', 'x2'))
rows.sort(key=lambda x: (x[0], -int(x[13])))
with open(out + '.tmp', 'w') as o:
    o.write('# n\tpart\tkernel\tseed\tform\tfront\tmanifest\tenv\tref_src\tref_commit\tstatus\tedge_ps\tfirst_fail_ps\truns\t'
            'sim_wall_s (mkroutes_dyn.py; n = the task number in request part a (dyn_v30best.tsv) / v (validation dyn_all.tsv))\n')
    n = {}
    for x in rows:
        n[x[0]] = n.get(x[0], 0) + 1
        o.write('\t'.join([str(n[x[0]])] + x) + '\n')
    for u in unmatched:
        o.write('# no route: %s\n' % u)
os.rename(out + '.tmp', out)
print('routes %d (a %d, v %d); not routed %d' % (len(rows), sum(1 for x in rows if x[0] == 'a'),
                                                  sum(1 for x in rows if x[0] == 'v'), len(unmatched)))
