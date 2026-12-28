#!/usr/bin/env python3
"""analyze.py LIVES.pkl WRAP.json OUTDIR [PERIOD_S] -- the traced task's processes, broken down for the 'unseen' question.

Window: phase_prof.py's life (its root = argv[1]); lives = the root's descendants that started in the window.
For each life: self CPU (CLOCK_PROCESS_CPUTIME_ID at exit), life time, command key, phase (phase_prof's classify() on
its last image), and E[unseen] under a sampler of period P (default 2 s; uniform CPU rate over the life):
    L <  P: C * (1 - L / (2P))       (missed with probability 1 - L/P; if seen once, the CPU after the sample is lost)
    L >= P: C * P / (2L)             (always seen; the CPU after the last sample is lost: the 'tail')
Writes OUTDIR/lives.tsv, by_cmd.tsv, by_caller.tsv, by_phase.tsv, loops.tsv, summary.txt."""
import os, sys, pickle, json, re, statistics as st
from collections import defaultdict

sys.path.insert(0, '/tmp/bot/speed/unseen/tools/orig')
import importlib.util
_s = importlib.util.spec_from_file_location('pp', '/tmp/bot/speed/unseen/tools/orig/phase_prof.py')
pp = importlib.util.module_from_spec(_s); _s.loader.exec_module(pp)

lives = pickle.load(open(sys.argv[1], 'rb'))
wrap = json.load(open(sys.argv[2]))
out = sys.argv[3]; os.makedirs(out, exist_ok=True)
P = float(sys.argv[4]) if len(sys.argv) > 4 else 2.0
INTERP = re.compile(r'^(python3?(\.\d+)?|bash|sh|dash|perl)$')


def img_key(seg):
    t, c, exe, argv = seg
    if exe == 'fork':
        return None
    b = os.path.basename(exe)
    if INTERP.match(b):
        b = 'python3' if b.startswith('python') else b
        a = argv[1:]
        if a[:1] == ['-I']:
            a = a[1:]
        if a[:1] == ['-c']:
            return '%s -c %s' % (b, (a[1] if len(a) > 1 else '')[:48].replace('\n', ';'))
        if a[:1] == ['-m']:
            return '%s -m %s' % (b, a[1] if len(a) > 1 else '')
        if a[:1] == ['-']:
            return '%s - (stdin)' % b
        rest = [w for w in a if not w.startswith('-')]
        return '%s %s' % (b, os.path.basename(rest[0]) if rest else '(interactive)')
    return b


def script_of(L):
    """the script this life runs (for the caller column): last image's key if it is an interpreter running a file"""
    for seg in reversed(L['segs']):
        k = img_key(seg)
        if k and (k.startswith('bash ') or k.startswith('python3 ') or k.startswith('sh ')) and ' -c ' not in k:
            return k
    return None


for L in lives:
    keys = [img_key(s) for s in L['segs']]
    last = next((k for k in reversed(keys) if k), None)
    L['key'] = last if last else 'fork-of'
    segs = [s for s in L['segs'] if s[2] != 'fork']
    L['argv'] = segs[-1][3] if segs else []
    L['life'] = (L['t1'] - L['t0']) if L['t1'] is not None else None

# fork-only lives: name them after the parent's script ("subshell of X")
for L in lives:
    if L['key'] == 'fork-of':
        p = lives[L['parent']] if L['parent'] is not None else None
        while p is not None and p['key'] == 'fork-of':
            p = lives[p['parent']] if p['parent'] is not None else None
        L['key'] = 'subshell(%s)' % (p['key'] if p else '?')
        L['argv'] = p['argv'] if p else []

pp_life = next(L for L in lives if any('phase_prof.py' in ' '.join(s[3]) for s in L['segs'] if s[2] != 'fork'))
pseg = next(s for s in pp_life['segs'] if s[2] != 'fork' and 'phase_prof.py' in ' '.join(s[3]))
root_pid = int(pseg[3][pseg[3].index(next(a for a in pseg[3] if a.endswith('phase_prof.py'))) + 1])
w0, w1 = pp_life['t0'], pp_life['t1']
root = max((L for L in lives if L['pid'] == root_pid and L['t0'] <= w0 and (L['t1'] is None or L['t1'] >= w0)), key=lambda L: L['t0'])
ri = lives.index(root)


def anc(L):
    p = L['parent']
    while p is not None:
        yield lives[p]
        p = lives[p]['parent']


def under_root(L):
    return any(a is root for a in anc(L))


def caller(L):
    """nearest ancestor that runs a script file, plus that script's own caller"""
    for a in anc(L):
        s = script_of(a)
        if s:
            return s
    return '?'


def caller2(L):
    cs = []
    for a in anc(L):
        s = script_of(a)
        if s and (not cs or cs[-1] != s):
            cs.append(s)
        if len(cs) == 3:
            break
    return ' < '.join(cs) if cs else '?'


W = [L for L in lives if L is not pp_life and L['t0'] >= w0 and (w1 is None or L['t0'] <= w1) and under_root(L)]
for L in W:
    C = L['cpu'] or 0.0
    l = L['life']
    if l is None:
        L['eu'] = 0.0
    elif l < P:
        L['eu'] = C * (1 - l / (2 * P))
    else:
        L['eu'] = C * P / (2 * l)
    L['phase'] = pp.classify(L['argv']) if L['argv'] else 'other'
    L['caller'] = caller(L)
    L['chain'] = caller2(L)

with open(os.path.join(out, 'lives.tsv'), 'w') as f:
    f.write('i\tpid\tppid\tparent_i\tt0\tlife_s\tcpu_s\teu_s\tphase\tkey\tcaller\tchain\targv\n')
    for L in W:
        f.write('%d\t%d\t%d\t%s\t%.4f\t%s\t%.4f\t%.4f\t%s\t%s\t%s\t%s\t%s\n' % (
            L['i'], L['pid'], L['ppid'], L['parent'], L['t0'] - w0, '%.4f' % L['life'] if L['life'] is not None else 'NA',
            L['cpu'] or 0, L['eu'], L['phase'], L['key'], L['caller'], L['chain'], ' '.join(L['argv'])[:300]))


def table(name, keyf, rows=W, top=60):
    g = defaultdict(list)
    for L in rows:
        g[keyf(L)].append(L)
    res = []
    for k, ls in g.items():
        lifes = [L['life'] for L in ls if L['life'] is not None]
        short = [L for L in ls if L['life'] is not None and L['life'] < P]
        res.append((k, len(ls), len(short), sum(L['cpu'] or 0 for L in ls), sum(L['cpu'] or 0 for L in short),
                    sum(L['eu'] for L in ls), sum(lifes), sum(L['life'] for L in short),
                    st.median(lifes) if lifes else float('nan'), st.median([L['cpu'] or 0 for L in ls])))
    res.sort(key=lambda r: -r[5])
    with open(os.path.join(out, name), 'w') as f:
        f.write('key\tn\tn_short\tcpu_s\tcpu_short_s\teu_s\twall_sum_s\twall_short_s\tmed_life_s\tmed_cpu_s\n')
        for r in res:
            f.write('%s\t%d\t%d\t%.1f\t%.1f\t%.1f\t%.1f\t%.1f\t%.4f\t%.4f\n' % r)
    return res


by_cmd = table('by_cmd.tsv', lambda L: L['key'])
by_caller = table('by_caller.tsv', lambda L: L['key'] + '  <  ' + L['caller'])
by_chain = table('by_chain.tsv', lambda L: L['key'] + '  <  ' + L['chain'])
by_phase = table('by_phase.tsv', lambda L: L['phase'])
short_by_phase = table('by_phase_short.tsv', lambda L: L['phase'], rows=[L for L in W if L['life'] is not None and L['life'] < P])

# loops: one parent life spawning many children
kids = defaultdict(list)
for L in W:
    if L['parent'] is not None:
        kids[L['parent']].append(L)
lo = []
for pi, ks in kids.items():
    p = lives[pi]
    lo.append((len(ks), sum(k['cpu'] or 0 for k in ks), sum(k['eu'] for k in ks), sum(k['life'] or 0 for k in ks),
               pi, p['key'], ' '.join(p['argv'])[:160], (p['life'] or 0)))
lo.sort(key=lambda r: -r[2])
with open(os.path.join(out, 'loops.tsv'), 'w') as f:
    f.write('n_children\tchildren_cpu_s\tchildren_eu_s\tchildren_wall_sum_s\tparent_i\tparent_key\tparent_life_s\tparent_argv\n')
    for r in lo[:200]:
        f.write('%d\t%.1f\t%.1f\t%.1f\t%d\t%s\t%.1f\t%s\n' % (r[0], r[1], r[2], r[3], r[4], r[5], r[7], r[6]))

# coverage
desc = [L for L in lives if under_root(L) or L is root]
alltask = [L for L in lives if not any('runwrap.py' in ' '.join(s[3]) for s in L['segs'] if s[2] != 'fork')]
s_all = sum(L['cpu'] or 0 for L in alltask)
noexit = [L for L in W if L['t1'] is None]
repar = [L for L in W if L['parent'] is not None and lives[L['parent']]['t1'] is not None and L['t1'] is not None
         and lives[L['parent']]['t1'] < L['t1'] - 1e-3]
cpu_w = sum(L['cpu'] or 0 for L in W)
eu_w = sum(L['eu'] for L in W)
short = [L for L in W if L['life'] is not None and L['life'] < P]
with open(os.path.join(out, 'summary.txt'), 'w') as f:
    pr = lambda *a: print(*a, file=f)
    pr('window (phase_prof life) %.0f s; root pid %d (%s); period P %.1f s' % ((w1 or 0) - w0, root_pid, root['key'], P))
    pr('task total (runwrap RUSAGE_CHILDREN) cpu %.1f s (user %.1f, sys %.1f), wall %.0f s' % (wrap['cpu'], wrap['utime'], wrap['stime'], wrap['wall']))
    pr('logged self CPU of every life under runwrap %.1f s (coverage %.3f of RUSAGE_CHILDREN); phase_prof itself %.1f s' % (
        s_all, s_all / wrap['cpu'], pp_life['cpu'] or 0))
    pr('in the window, under the root: %d lives, cpu %.1f s; no exit logged (killed / unlogged exit) %d' % (len(W), cpu_w, len(noexit)))
    pr('reparented (outlived their parent: their CPU is not in the root\'s cutime) %d, cpu %.1f s' % (len(repar), sum(L['cpu'] or 0 for L in repar)))
    pr('lives shorter than P: %d, cpu %.1f s, wall sum %.1f s' % (len(short), sum(L['cpu'] or 0 for L in short), sum(L['life'] for L in short)))
    pr('E[unseen] model total %.1f s = short lives %.1f + tails of lives >= P %.1f' % (
        eu_w, sum(L['eu'] for L in short), eu_w - sum(L['eu'] for L in short)))
    pr('distribution of lives (count / cpu_s / eu_s):')
    for a, b in [(0, .01), (.01, .03), (.03, .1), (.1, .3), (.3, 1), (1, 2), (2, 5), (5, 20), (20, 100), (100, 1e9)]:
        g = [L for L in W if L['life'] is not None and a <= L['life'] < b]
        pr('  life [%g, %g) s: %6d  %8.1f  %8.1f' % (a, b, len(g), sum(L['cpu'] or 0 for L in g), sum(L['eu'] for L in g)))
print(open(os.path.join(out, 'summary.txt')).read())
for r in by_cmd[:25]:
    print('%-50s n=%6d short=%6d cpu=%7.1f cpu_short=%7.1f eu=%7.1f wall=%7.1f wall_short=%7.1f med_life=%.3f med_cpu=%.3f' % r)
