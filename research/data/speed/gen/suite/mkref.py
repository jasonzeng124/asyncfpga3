#!/usr/bin/env python3
"""mkref.py SRC OUT.ref -- the vvp reference of one edge task, packed for gs_task.sh (the generated simulator's check).

SRC: a git path TREEISH:DIR (e.g. origin/claude/cluster:results/tfedge_cut1/58) or a directory, in the layout the edge
requests leave (tfedge_*.sh, u8edge_*.sh): rows.tsv, result.txt, exp.txt, rungs/R.txt (trims) and rungs/R.md5,
g/R_mK/benchres.txt and verdict.txt.  A directory written by edge_task.sh itself (g/*/benchres.txt without the
"RAMB18 lines:" trailer, h/R/md5.txt) is read too: its benchres is put in the requests' form first.
OUT.ref: one text file -- the result line, rows.tsv, each judged rung's trims and md5 line, and the md5 of every judged
run's benchres.txt / verdict.txt (the content stays on claude/cluster: a DIFFERS row is read there).
v2 (for gs_task.sh v2): per run also "ramb18 N" on its run line, "complete R yes|no:<why>" (a verdict, and one BENCHRES
line per call of exp.txt) and "blines R n md5_1 .. md5_n" (8 hex of each BENCHRES / MEMPORT / RUNT line + newline),
and "stopped_file P" for a STOPPED* file in the source.  A run cut_short.tsv names (gen_x7) gets 'complete R
no:cut-short(suite/cut_short.tsv)' and no blines line, or, with a fresh full vvp judge named, that judge's md5s."""
import hashlib, os, re, subprocess, sys

src, out = sys.argv[1], sys.argv[2]
if ':' in src and not os.path.isdir(src):
    tree, base = src.split(':', 1)
    def rd(rel):
        p = subprocess.run(['git', 'show', '%s:%s/%s' % (tree, base, rel)], capture_output=True)
        return p.stdout.decode() if p.returncode == 0 else None
    sha = subprocess.run(['git', 'rev-parse', tree], capture_output=True, text=True).stdout.strip()[:10]
    ls = subprocess.run(['git', 'ls-tree', '-r', '--name-only', '%s:%s' % (tree, base)], capture_output=True, text=True).stdout.split()
    origin = '%s @ %s' % (src, sha)
else:
    def rd(rel):
        p = os.path.join(src, rel)
        return open(p, errors='replace').read() if os.path.isfile(p) else None
    ls = [os.path.relpath(os.path.join(d, f), src) for d, _, fs in os.walk(src) for f in fs]
    origin = 'dir %s' % os.path.abspath(src)
md5 = lambda s: hashlib.md5(s.encode()).hexdigest()
res = rd('result.txt') or ''
rows = [l for l in (rd('rows.tsv') or '').splitlines() if l.strip()]
o = ['# gs_task.sh reference (research/data/speed/gen/suite/mkref.py) from %s' % origin,
     'result %s' % ([l for l in res.splitlines() if 'status=' in l] or ['NONE'])[-1]]
e = rd('exp.txt')
o.append('exp_md5 %s' % (md5(e) if e is not None else 'NONE'))
for l in rows:
    o.append('row\t' + l)
judged = []
for l in rows:
    r = l.split('\t')[0]
    if r not in judged:
        judged.append(r)
for r in judged:
    m = rd('rungs/%s.md5' % r) or rd('h/%s/md5.txt' % r) or \
        next(('fasm %s (rows.tsv)' % f[4] for f in (l.split('\t') for l in rows) if f[0] == r and len(f) > 4), None)
    m = m.strip().split('\n')[0] if m else None   # mkrung.sh's md5.txt: 'trims 0' is followed by a stray '0' line
    o.append('rungmd5 %s %s' % (r, m if m else 'NONE'))
    t = rd('rungs/%s.txt' % r)
    if t is None and m and re.search(r'\btrims 0$', m.strip()):
        t = ''          # an empty trims file (no line differs from the spec's) is not published by the farm
    if t is None:
        o.append('trims %s NONE' % r)
        continue
    tl = t.split('\n') if t else []
    if tl and tl[-1] == '':
        tl = tl[:-1]
    o.append('trims %s %d' % (r, len(tl)))
    o.extend('trim %s %s' % (r, x) for x in tl)
runs = sorted(set(re.match(r'g/([^/]+)/', p).group(1) for p in ls if re.match(r'g/[^/]+/verdict\.txt$', p)))
lad = rd('ladder.txt')
o.append('ladder_md5 %s' % (md5(lad) if lad is not None else 'NONE'))
if not runs:   # only rows.tsv was kept (a local edge): each run's verdict line as edge_task.sh cut it (160 characters)
    for l in rows:
        f = l.split('\t')
        o.append('run %s_m%s verdict_md5 NONE benchres_md5 NONE benchres_lines NONE' % (f[0], f[1]))
        o.append('verdict %s_m%s %s' % (f[0], f[1], f[2]))
    o.append('# rows only: no per-run benchres / verdict files; gs_task.sh needs GS_LADDER=1 (the rungs made again)')
ncall = len(e.split()) if e is not None else None
stopped = sorted(p for p in ls if re.match(r'STOPPED', os.path.basename(p)))
for p in stopped:
    o.append('stopped_file %s' % p)
for g in runs:
    v = rd('g/%s/verdict.txt' % g)
    b = rd('g/%s/benchres.txt' % g)
    if b is not None and not re.search(r'^RAMB18 lines: \d+$', b, re.M):   # edge_task.sh's own form -> the requests'
        L = b.splitlines()
        b = ''.join(x + '\n' for x in L if re.match(r'(BENCHRES|MEMPORT|RUNT)', x)) + \
            'RAMB18 lines: %d\n' % sum(1 for x in L if x.startswith('RAMB18'))
    bl = [x for x in (b or '').splitlines() if re.match(r'(BENCHRES|MEMPORT|RUNT)', x)]
    rc_ = re.search(r'^RAMB18 lines: (\d+)$', b or '', re.M)
    o.append('run %s verdict_md5 %s benchres_md5 %s benchres_lines %s ramb18 %s' % (
        g, md5(v) if v is not None else 'NONE', md5(b) if b is not None else 'NONE',
        len(b.splitlines()) if b is not None else 'NONE', rc_.group(1) if rc_ else 'NONE'))
    o.append('verdict %s %s' % (g, (v or 'NONE').split('\n')[0]))
    # v2 (gs_task.sh v2, audit T268 4b / 4c): is the run complete, and each benchres line's md5 (a refused run's earlier
    # lines are compared with these).  Complete = a verdict line and one BENCHRES line per call of exp.txt.
    nb = sum(1 for x in bl if x.startswith('BENCHRES '))
    vl = (v or '').split('\n')[0].strip()
    if v is None or not vl:
        c = 'no:empty-verdict(a-killed-judge)'
    elif vl.startswith('STOPPED') or vl.startswith('MKRUNG-FAILED'):
        c = 'no:never-judged(%s)' % vl.split()[0]
    elif b is None:
        c = 'no:no-benchres'
    elif ncall is not None and nb != ncall:
        c = 'no:%d-BENCHRES-lines-for-%d-calls' % (nb, ncall)
    else:
        c = 'yes' if ncall is not None else 'yes(no-exp.txt:-line-count-unchecked)'
    o.append('complete %s %s' % (g, c))
    o.append('blines %s %d %s' % (g, len(bl), ' '.join(md5(x + '\n')[:8] for x in bl)))
# runs whose vvp was stopped by hand before $finish (cut_short.tsv): their kept row is not a verdict.  Written as
# STOPPED (gs_task.sh does not compare it), or from a fresh full vvp judge of the run when the table names one.
cs = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'cut_short.tsv')
R0 = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', '..', '..'))
nstop = 0
for l in (open(cs).read().splitlines() if os.path.isfile(cs) else []):
    f = l.split('\t')
    if l.startswith('#') or len(f) < 5 or not (origin.rstrip('/').endswith('/' + f[0].rstrip('/')) or origin == 'dir ' + f[0]):
        continue
    fr = os.path.join(R0, f[4]) if f[4] != '-' else None
    for i, x in enumerate(o):
        if x.startswith('run %s ' % f[1]):
            if fr:
                v, b = open(os.path.join(fr, 'verdict.txt')).read(), open(os.path.join(fr, 'benchres.txt')).read()
                o[i] = 'run %s verdict_md5 %s benchres_md5 %s benchres_lines %d' % (f[1], md5(v), md5(b), len(b.splitlines()))
            else:
                o[i] = 'run %s verdict_md5 NONE benchres_md5 NONE benchres_lines NONE' % f[1]
        elif x.startswith('verdict %s ' % f[1]):
            o[i] = 'verdict %s %s' % (f[1], open(os.path.join(fr, 'verdict.txt')).read().split('\n')[0] if fr else
                   'STOPPED (cut-short vvp run, suite/cut_short.tsv; its kept row: %s)' % f[2].strip())
            nstop += 1
        elif x.startswith('complete %s ' % f[1]):   # v2: a cut-short run is not a complete reference
            o[i] = 'complete %s %s' % (f[1], 'yes(fresh full vvp judge: %s)' % f[4] if fr else 'no:cut-short(suite/cut_short.tsv)')
        elif x.startswith('blines %s ' % f[1]):
            o[i] = None
    o[:] = [x for x in o if x is not None]
if nstop:
    o.append('# cut_short.tsv: %d run(s) of this source were vvp runs stopped by hand (STOPPED, or a fresh full vvp judge)' % nstop)
open(out, 'w').write('\n'.join(o) + '\n')
print('%s: %d rows, %d rungs, %d runs' % (out, len(rows), len(judged), len(runs)))
