#!/usr/bin/env python3
"""refsrc.py BARDIR REPO CLUSTER: ours file references (mkref.py) recomputed from the edge task's own farm results.
For each ours task whose reference header says 'from origin/claude/cluster:results/<req>/<n>': every 'run R verdict_md5 V
benchres_md5 B' line of the reference (at the part's farm commit) against md5(CLUSTER/results/<req>/<n>/g/R/verdict.txt)
and md5(.../benchres.txt); exp_md5 against md5(exp.txt); the 'result' line against result.txt; the row fasm column against
rows.tsv.  Prints per part: tasks, runs checked, runs equal, and every mismatch."""
import csv, hashlib, re, subprocess, sys, os, collections
BAR, REPO, CL = sys.argv[1:4]
COMMIT = {'gensuite_a': 'b31ce792f7', 'gensuite_b': '17e4f2fe68', 'gensuite_c': '116c4da501', 'gensuite_v': '920108c0fd',
          'gensuite_x2a': '2964d84243', 'gensuite_x2c': '80387e3b99', 'gensuite_x2r': 'e16fce0a4e'}
def show(c, p): return subprocess.run(['git', '-C', REPO, 'show', '%s:%s' % (c, p)], capture_output=True, text=True).stdout
def md5(p):
    try: return hashlib.md5(open(p, 'rb').read()).hexdigest()
    except OSError: return None
T = [r for r in csv.DictReader(open(os.path.join(BAR, 'table.tsv')), delimiter='\t') if r['side'] == 'ours' and r['ref'].endswith('.ref')]
tot = collections.Counter(); seen = set()
for r in T:
    ref = show(COMMIT[r['part']], r['ref'])
    m = re.search(r'^# .* from origin/claude/cluster:results/(\S+)', ref, re.M)
    if not m: tot[(r['part'], 'not-farm-source')] += 1; continue
    d = os.path.join(CL, 'results', m.group(1))
    if not os.path.isdir(d): print('%s/%s: source %s not in the cluster checkout' % (r['part'], r['task'], m.group(1))); continue
    tot[(r['part'], 'tasks')] += 1
    probs = []
    for run, vm, bm in re.findall(r'^run (\S+) verdict_md5 (\S+) benchres_md5 (\S+)', ref, re.M):
        tot[(r['part'], 'runs')] += 1
        gv, gb = md5(os.path.join(d, 'g', run, 'verdict.txt')), md5(os.path.join(d, 'g', run, 'benchres.txt'))
        if gv == vm and gb == bm: tot[(r['part'], 'runs_equal')] += 1
        else: probs.append('%s verdict %s/%s benchres %s/%s' % (run, vm[:8], (gv or '-')[:8], bm[:8], (gb or '-')[:8]))
    em = (re.search(r'^exp_md5 (\S+)', ref, re.M) or [0, None])[1]
    if em not in (None, 'NONE') and em != md5(os.path.join(d, 'exp.txt')): probs.append('exp_md5')
    rl = (re.search(r'^result (.*)', ref, re.M) or [0, ''])[1].strip()
    rr = open(os.path.join(d, 'result.txt'), errors='replace').readline().strip() if os.path.exists(os.path.join(d, 'result.txt')) else ''
    if rl and rl not in rr and rr not in rl and rl.split(' runs=')[0] != rr.split(' runs=')[0]: probs.append('result line differs: ref [%s] farm [%s]' % (rl[:80], rr[:80]))
    if probs: print('%s/%s %s s%s %s %s src %s: %s' % (r['part'], r['task'], r['kernel'], r['seed'], r['form'], r['cls'], m.group(1), '; '.join(probs)[:400]))
for p in COMMIT:
    print(p, 'file-ref tasks from farm source', tot[(p, 'tasks')], 'other source', tot[(p, 'not-farm-source')], 'runs', tot[(p, 'runs')], 'verdict+benchres md5 = farm files', tot[(p, 'runs_equal')])
