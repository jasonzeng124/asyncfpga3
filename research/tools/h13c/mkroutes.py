#!/usr/bin/env python3
"""mkroutes.py OUTDIR [--skip-local LOCAL_ROUTES_TSV] -- the inputs of the floor13c_o / floor13c_d farm drafts, as
repo-relative files under OUTDIR (copy OUTDIR/research into the checkout that files the requests):
  research/data/h13c/routes_o.tsv  n kernel seed form spec cyc freq nextpnr  (ours: v34.1b table routes, kernel_table
                                       in_best x its ours_seeds; spec by mkspec.sh, cyc = the farm's auto/cyc_<it>.txt)
  research/data/h13c/spec/         the board_rebuild.sh specs (+ _start.vh, _trims.txt)
  research/data/h13c/cyc/          the event-graph cycles (only where the farm has one)
  research/data/h13c/routes_d.tsv  n kernel seed request task fasm12 front  (Dynamatic: the picks' held-out seeds,
                                       research/data/dynbuf/review1k/loops.tsv)
  research/data/h13c/freq/         header executions on OUR fixture per kernel / front (bin/mkfreq_all.sh), and
                                       freq.sha256 (the Dynamatic rows read $SHARED/dyn38/milp_in/<k>@<front>/freq_vec.csv,
                                       listed with their sha256 too)
--skip-local: leave out the (side, kernel, seed) rows of h13c's routes_all.tsv (done locally).
Reads origin/claude/cluster results through git show in the worktree WT (default /tmp/bot/tmp/wt_h13e)."""
import csv, hashlib, os, re, shutil, subprocess, sys

H = '/tmp/bot/tmp/h13c'
W = '/tmp/bot/tmp/wt_h13c'
WT = os.environ.get('WT', '/tmp/bot/tmp/wt_h13e')
SH = '/orcd/scratch/orcd/012/zjason/afpga/shared'
T = W + '/research/data/v34/table_v341b/'
out = sys.argv[1]
skip = set()
if '--skip-local' in sys.argv:
    for l in open(sys.argv[sys.argv.index('--skip-local') + 1]):
        f = l.split('\t')
        if len(f) > 3:
            skip.add((f[0], f[1], f[2]))
D = out + '/research/data/h13c'
for sub in ('spec', 'cyc', 'freq'):
    os.makedirs(D + '/' + sub, exist_ok=True)


def git(*a):
    return subprocess.run(['git', '-C', WT] + list(a), capture_output=True, text=True)


kt = [r for r in csv.DictReader(open(T + 'kernel_table.tsv'), delimiter='\t') if r.get('in_best') == 'True']
rt = list(csv.DictReader(open(T + 'v34_routes.tsv'), delimiter='\t'))
ro, n, bad = [], 0, []
for K in kt:
    k, form = K['kernel'], K['ours_form']
    src = K['ours_src'].replace('v34:', '').split(',')
    seeds = K['ours_seeds'].split(',')
    fr = os.path.basename(sorted(x for x in os.listdir(H + '/freq_all') if x.startswith(k + '@'))[0])[:-4].split('@')[1]
    for r in rt:
        if not (r['kernel'] == k and r['form'] == form and r['src'] in src and r['seed'] in seeds):
            continue
        if ('ours', k, r['seed']) in skip:
            continue
        g = 'origin/claude/cluster:results/%s/%s' % (r['src'], r['task'])
        bf = git('show', g + '/built_from.txt').stdout
        m = re.search(r'head (\w+)', bf)
        if not m:
            bad.append('%s s%s: no built_from head' % (k, r['seed']))
            continue
        e = dict(os.environ, WT=WT, SPECDIR='research/data/h13c/spec', SPECOUT=D + '/spec')
        p = subprocess.run([H + '/bin/mkspec.sh', r['src'], r['task'], m.group(1)[:9], form], capture_output=True,
                           text=True, env=e)
        if p.returncode:
            bad.append('%s s%s: mkspec %s' % (k, r['seed'], (p.stdout + p.stderr).strip()[-120:]))
            continue
        spec = 'research/data/h13c/spec/%s_s%s_%s.spec' % (k, r['seed'], form)
        cy = git('show', '%s/auto/cyc_%s.txt' % (g, r['it'])).stdout
        cyc = '-'
        if cy.startswith('== '):
            cyc = 'research/data/h13c/cyc/%s_s%s.txt' % (k, r['seed'])
            open(out + '/' + cyc, 'w').write(cy)
        n += 1
        ro.append('\t'.join([str(n), k, r['seed'], form, spec, cyc, 'research/data/h13c/freq/%s@%s.csv' % (k, fr),
                             r['nextpnr']]))
# u8 rows last (they need a 32G part): renumber
ro = sorted(ro, key=lambda x: x.split('\t')[3] == 'u8')
ro = ['\t'.join([str(i + 1)] + x.split('\t')[1:]) for i, x in enumerate(ro)]
open(D + '/routes_o.tsv', 'w').write('# n\tkernel\tseed\tform\tspec\tcyc\tfreq\tnextpnr\n' + '\n'.join(ro) + '\n')
rd, n = [], 0
fronts = set()
for l in csv.DictReader(open(W + '/research/data/dynbuf/review1k/loops.tsv'), delimiter='\t'):
    k = l['kernel']
    if k not in [x['kernel'] for x in kt] or ('dyn', k, l['seed']) in skip:
        continue
    if not l['result_dir'].strip():
        bad.append('dyn %s s%s: no result_dir in loops.tsv' % (k, l['seed']))
        continue
    q, t = l['result_dir'].split(',')[0].split('/')        # a route filed twice: the first request's
    front = l['pick'].split('/')[-1].split('__')[0].replace('+portb', '')
    fronts.add('%s@%s' % (k, front))
    n += 1
    rd.append('\t'.join([str(n), k, l['seed'], q, t, l['fasm_md5'], front]))
# dynbuf_picka (u8b, ran at 32G) rows last: renumber
rd = sorted(rd, key=lambda x: x.split('\t')[3] == 'dynbuf_picka')
rd = ['\t'.join([str(i + 1)] + x.split('\t')[1:]) for i, x in enumerate(rd)]
open(D + '/routes_d.tsv', 'w').write('# n\tkernel\tseed\trequest\ttask\tfasm12\tfront\n' + '\n'.join(rd) + '\n')
sha = []
for f in sorted(os.listdir(H + '/freq_all')):
    if f.endswith('.csv'):
        shutil.copy(H + '/freq_all/' + f, D + '/freq/' + f)
        sha.append('%s  research/data/h13c/freq/%s' % (hashlib.sha256(open(D + '/freq/' + f, 'rb').read()).hexdigest(), f))
for kf in sorted(fronts):
    p = '%s/dyn38/milp_in/%s/freq_vec.csv' % (SH, kf)
    if os.path.exists(p):
        sha.append('%s  %s/freq_vec.csv' % (hashlib.sha256(open(p, 'rb').read()).hexdigest(), kf))
    else:
        bad.append('dyn freq missing: %s' % kf)
open(D + '/freq.sha256', 'w').write('\n'.join(sha) + '\n')
first = lambda rows, col, val: next((x.split('\t')[0] for x in rows if x.split('\t')[col] == val), '-')
print('routes_o %d (u8 from row %s), routes_d %d (dynbuf_picka from row %s), freq %d; problems %d' % (
    len(ro), first(ro, 3, 'u8'), len(rd), first(rd, 3, 'dynbuf_picka'), len(sha), len(bad)))
for b in bad:
    print('PROBLEM', b)
