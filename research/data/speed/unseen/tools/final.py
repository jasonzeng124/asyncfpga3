#!/usr/bin/env python3
"""final.py LIVES.pkl WRAP.json PHASES.txt -- the report's numbers: coverage, phase_prof's claim vs the trace, E[unseen]
by source group, the end-of-run double count, python start-up share."""
import sys, pickle, json, re, os, statistics as st
lives = pickle.load(open(sys.argv[1], 'rb')); wrap = json.load(open(sys.argv[2])); ph = open(sys.argv[3]).read()
P = 2.0
def argv(L):
    s = [x for x in L['segs'] if x[2] != 'fork']
    return s[-1][3] if s else []
def exe(L):
    s = [x for x in L['segs'] if x[2] != 'fork']
    return os.path.basename(s[-1][2]) if s else 'fork'
def anc(L):
    p = L['parent']
    while p is not None:
        yield lives[p]; p = lives[p]['parent']
ppL = next(L for L in lives if any(a.endswith('phase_prof.py') for a in argv(L)))
a = argv(ppL); root_pid = int(a[[i for i, x in enumerate(a) if x.endswith('phase_prof.py')][0] + 1])
w0, w1 = ppL['t0'], (ppL['t1'] or max(L['t1'] or L['t0'] for L in lives))
root = max((L for L in lives if L['pid'] == root_pid and L['t0'] <= w0), key=lambda L: L['t0'])
W = [L for L in lives if L is not ppL and L['t0'] >= w0 and L['t0'] <= w1 and any(x is root for x in anc(L))]
def eu(L):
    C = L['cpu'] or 0; l = (L['t1'] - L['t0']) if L['t1'] else None
    if l is None: return 0.0
    return C * (1 - l / (2 * P)) if l < P else C * P / (2 * l)
def group(L):
    if exe(L) == 'fork':
        par = next((x for x in anc(L) if exe(x) != 'fork'), None)
        if par is not None and any('corner_audit.py' in y for y in argv(par)):
            return 'rule: corner_audit.py CA_FAST fork children (ca_fast.Pool.run)'
        return 'fork children of ' + (exe(par) if par else '?') + ' (bash subshells etc.)'
    av = ' '.join(argv(L))
    if 'race_mc.py' in av: return 'race_mc.py, one per race (race_find.py)'
    if exe(L).startswith('python'): return 'other python3 processes'
    return 'other binaries (' + exe(L) + ')' if False else 'other binaries'
tot_cpu = sum(L['cpu'] or 0 for L in W)
m = re.search(r'^total\s+(\d+)\s+\S+\s+(\d+)', ph, re.M); el, sampled = float(m.group(1)), float(m.group(2))
uns = float(re.search(r'unseen_cpu_s (-?\d+)', ph).group(1))
allL = [L for L in lives if not any('runwrap.py' in y for y in argv(L))]
print('coverage: logged self CPU %.1f s of RUSAGE_CHILDREN %.1f s (%.3f); lives %d, no exit logged %d' % (
    sum(L['cpu'] or 0 for L in allL), wrap['cpu'], sum(L['cpu'] or 0 for L in allL) / wrap['cpu'], len(allL),
    sum(1 for L in allL if L['t1'] is None)))
print('phase_prof local: elapsed %.0f s, sampled %.0f + unseen %.0f = %.0f CPU-s; trace, same window: %.1f CPU-s (lives %d)' % (
    el, sampled, uns, sampled + uns, tot_cpu, len(W)))
end = [L for L in W if L['t1'] and w1 - P <= L['t1'] <= w1 and L['t0'] <= w1 - P]
print('end-of-run double count bound (alive 2 s before the profiler stopped, ended before it): %.1f CPU-s in %d lives: %s' % (
    sum(L['cpu'] or 0 for L in end), len(end), ', '.join('%s %.1f' % (' '.join(argv(L)[:2])[-40:], L['cpu'] or 0) for L in sorted(end, key=lambda L: -(L['cpu'] or 0))[:4])))
EU = sum(eu(L) for L in W)
print('E[unseen] (model, P=2 s) %.0f CPU-s; short lives (< 2 s) %d, %.0f CPU-s; tails of longer lives %.0f' % (
    EU, sum(1 for L in W if L['t1'] and L['t1'] - L['t0'] < P), sum(L['cpu'] or 0 for L in W if L['t1'] and L['t1'] - L['t0'] < P),
    sum(eu(L) for L in W if L['t1'] and L['t1'] - L['t0'] >= P)))
g = {}
for L in W:
    k = group(L); r = g.setdefault(k, [0, 0.0, 0.0, 0.0, []])
    r[0] += 1; r[1] += L['cpu'] or 0; r[2] += eu(L); r[3] += (L['t1'] - L['t0']) if L['t1'] else 0
    if L['t1']: r[4].append(L['t1'] - L['t0'])
print('\n| source | processes | CPU-s | E[unseen] CPU-s | share of E[unseen] | wall sum s | median life s |')
print('|---|---|---|---|---|---|---|')
for k, r in sorted(g.items(), key=lambda x: -x[1][2]):
    print('| %s | %d | %.0f | %.0f | %.0f %% | %.0f | %.2f |' % (k, r[0], r[1], r[2], 100 * r[2] / EU, r[3], st.median(r[4]) if r[4] else 0))
py = [L for L in W if exe(L).startswith('python')]
print('\npython3 processes in the window: %d; at 12 ms (python3 -c pass) .. 33 ms (json/re/random/statistics imports) each: %.1f .. %.1f CPU-s' % (
    len(py), 0.012 * len(py), 0.033 * len(py)))
nonpy = [L for L in W if exe(L) != 'fork' and not exe(L).startswith('python')]
print('non-python execs: %d, CPU %.1f s (median %.4f s)' % (len(nonpy), sum(L['cpu'] or 0 for L in nonpy), st.median([L['cpu'] or 0 for L in nonpy])))
forks_other = [L for L in W if exe(L) == 'fork' and not group(L).startswith('rule')]
print('other fork-only lives (bash subshells, command substitutions): %d, CPU %.1f s' % (len(forks_other), sum(L['cpu'] or 0 for L in forks_other)))
