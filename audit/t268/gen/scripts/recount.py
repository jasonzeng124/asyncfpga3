#!/usr/bin/env python3
"""recount.py -- T268 audit: recount gensuite_{b,c,v} (and any landed a) from the raw files, independently of
gs_task.sh's own md5 step.  For every task: the reference's SOURCE (farm results dir or research dir) is read directly
(not the packed .ref), the generator's kept verdict.txt / benchres.txt are compared with it byte for byte, the packed
.ref's md5s are checked against the source (mkref integrity), each reference run is checked for completeness (number
of BENCHRES lines vs the call count in its verdict), and gen's fasm md5 per rung (g/R/mkrung.txt) against the
reference's (rows.tsv column 5).  Output: one TSV row per task + per-run detail.
usage: recount.py RESEARCH_DIR CLUSTER_RESULTS_DIR OUTDIR"""
import hashlib, os, re, sys

RS, CR, OUT = sys.argv[1], sys.argv[2], sys.argv[3]
os.makedirs(OUT, exist_ok=True)
md5 = lambda s: hashlib.md5(s.encode()).hexdigest()


def rd(p):
    return open(p, errors='replace').read() if os.path.isfile(p) else None


routes = {}
for l in open(os.path.join(RS, 'research/data/speed/gen/suite/routes.tsv')):
    if l.startswith('#') or not l.strip():
        continue
    f = l.rstrip('\n').split('\t')
    if f[1] in 'abcv' and len(f[1]) == 1:
        routes[(f[1], f[0])] = f


def src_dir(s):
    s = s.split(' (')[0].strip()
    if s.startswith('origin/claude/cluster:results/'):
        return os.path.join(CR, s[len('origin/claude/cluster:results/'):])
    return os.path.join(RS, s)


def norm_benchres(b):
    if b is None:
        return None
    if re.search(r'^RAMB18 lines: \d+$', b, re.M):
        return b
    L = b.splitlines()
    return ''.join(x + '\n' for x in L if re.match(r'(BENCHRES|MEMPORT|RUNT)', x)) + \
        'RAMB18 lines: %d\n' % sum(1 for x in L if x.startswith('RAMB18'))


def parse_ref(p):
    R = open(p).read().splitlines()
    runs = {}
    for l in R:
        m = re.match(r'run (\S+) verdict_md5 (\S+) benchres_md5 (\S+) benchres_lines (\S+)', l)
        if m:
            runs.setdefault(m.group(1), {}).update(vmd5=m.group(2), bmd5=m.group(3), blines=m.group(4))
        m = re.match(r'verdict (\S+) (.*)$', l)
        if m:
            runs.setdefault(m.group(1), {})['vtext'] = m.group(2)
    res = ([l for l in R if l.startswith('result ')] or [''])[0]
    rungmd5 = {}
    for l in R:
        m = re.match(r'rungmd5 (\S+) (.*)$', l)
        if m:
            fm = re.search(r'fasm ([0-9a-f]+)', m.group(2))
            rungmd5[m.group(1)] = fm.group(1) if fm else None
    return runs, res, rungmd5


task_rows, run_rows = [], []
for part in 'bcva':
    pd = os.path.join(CR, 'gensuite_' + part)
    if not os.path.isdir(pd):
        continue
    for t in sorted((x for x in os.listdir(pd) if x.isdigit()), key=int):
        T = os.path.join(pd, t)
        res = rd(os.path.join(T, 'result.txt')) or ''
        st = (re.search(r'status=(\S+)', res) or [None, 'NONE'])[1]
        r = routes[(part, t)]
        kern, seed, form, refp, source = r[2], r[3], r[4], r[6], r[7]
        S = src_dir(source)
        runs, refres, rungmd5 = parse_ref(os.path.join(RS, refp))
        rows_only = all(v.get('vmd5') == 'NONE' for v in runs.values())
        # source rows.tsv: rung -> fasm md5 (column 5) and verdict per run
        srows = {}
        for l in (rd(os.path.join(S, 'rows.tsv')) or '').splitlines():
            f = l.split('\t')
            if len(f) >= 3:
                srows['%s_m%s' % (f[0], f[1])] = f
        nsame = ndiff = nmiss = nskip = 0
        integ_bad, partial, fasm_bad = [], [], []
        for run in sorted(runs):
            info = runs[run]
            rv = info.get('vtext', '')
            G = os.path.join(T, 'g', run)
            gv = rd(os.path.join(G, 'verdict.txt'))
            gb = rd(os.path.join(G, 'benchres.txt'))
            # the reference's own files, read at the source
            sv = rd(os.path.join(S, 'g', run, 'verdict.txt'))
            sb = norm_benchres(rd(os.path.join(S, 'g', run, 'benchres.txt')))
            if not rows_only:
                ok_int = (sv is not None and md5(sv) == info.get('vmd5')) and (sb is not None and md5(sb) == info.get('bmd5'))
                if not ok_int:
                    integ_bad.append(run)
            # completeness of the reference run: BENCHRES lines vs calls in its verdict
            mcalls = re.match(r'(PASS|FAIL) (\d+)/(\d+) cycles', rv)
            nb = sb.count('BENCHRES') if sb is not None else None
            if mcalls and nb is not None and nb < int(mcalls.group(3)):
                partial.append('%s(%d/%s BENCHRES)' % (run, nb, mcalls.group(3)))
            # skip as gs_task.sh does: never-judged reference runs
            if rv == '' or rv.startswith('STOPPED') or rv.startswith('MKRUNG-FAILED'):
                cls = 'SKIP-REF-NOT-JUDGED'
                nskip += 1
            elif gv is None:
                cls = 'MISSING-GEN'      # refused at run time (verdict.refused.txt not published) or rung not built
                nmiss += 1
            elif rows_only:
                same = gv.splitlines()[0][:160] == rv[:160] if gv.strip() else rv == ''
                cls = 'SAME-VERDICT-LINE' if same else 'DIFF-VERDICT-LINE'
                if same:
                    nsame += 1
                else:
                    ndiff += 1
            else:
                vs = gv == sv
                bs = gb == sb
                cls = 'SAME' if vs and bs else 'DIFF(%s%s)' % ('' if vs else 'verdict ', '' if bs else 'benchres')
                if vs and bs:
                    nsame += 1
                else:
                    ndiff += 1
            # fasm md5 of the rung gen ran vs the reference's
            rung = run.rsplit('_m', 1)[0]
            mk = rd(os.path.join(T, 'g', rung, 'mkrung.txt')) or ''
            gf = re.findall(r'fasm ([0-9a-f]+)', mk)
            gf = gf[-1] if gf else None
            sf = srows.get(run, [None] * 5)
            sf = sf[4] if len(sf) > 4 else None
            if gf is not None and sf is not None and gf != sf:
                fasm_bad.append('%s(gen %s ref %s)' % (rung, gf, sf))
            run_rows.append([part, t, kern, seed, form, run, cls, (gv or '').split('\n')[0][:100], rv[:100],
                             str(nb), gf or '-', sf or '-'])
        if ndiff:
            my = 'DIFFERS'
        elif nmiss or st == 'NO-CHECK' and nsame == 0:
            my = 'NO-CHECK'
        else:
            my = 'SAME'
        task_rows.append([part, t, kern, seed, form, st, my, str(nsame), str(ndiff), str(nmiss), str(nskip),
                          'rows-only' if rows_only else 'files', ','.join(integ_bad) or '-', ','.join(partial) or '-',
                          ','.join(sorted(set(fasm_bad))) or '-', source.split(' (')[0]])

with open(os.path.join(OUT, 'tasks.tsv'), 'w') as f:
    f.write('# part task kernel seed form research_status my_status runs_same runs_diff runs_missing_gen ref_not_judged '
            'ref_kind ref_md5_integrity_bad ref_partial_runs fasm_mismatch source\n')
    for r in task_rows:
        f.write('\t'.join(r) + '\n')
with open(os.path.join(OUT, 'runs.tsv'), 'w') as f:
    f.write('# part task kernel seed form run class gen_verdict ref_verdict ref_benchres_count gen_fasm ref_fasm\n')
    for r in run_rows:
        f.write('\t'.join(r) + '\n')
from collections import Counter
for part in 'bcva':
    rs = [r for r in task_rows if r[0] == part]
    if not rs:
        continue
    print('part %s: %d tasks landed; research status %s; my status %s; agree %d/%d' % (
        part, len(rs), dict(Counter(r[5] for r in rs)), dict(Counter(r[6] for r in rs)),
        sum(1 for r in rs if r[5] == r[6]), len(rs)))
print('runs by class:', dict(Counter(r[6] for r in run_rows)))
print('ref md5 integrity failures:', [(r[0], r[1], r[12]) for r in task_rows if r[12] != '-'])
print('partial reference runs:', [(r[0], r[1], r[2], r[13]) for r in task_rows if r[13] != '-'])
print('fasm mismatches:', [(r[0], r[1], r[14]) for r in task_rows if r[14] != '-'])
