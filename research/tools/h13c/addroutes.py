#!/usr/bin/env python3
"""addroutes.py KERNEL... -- for every v34.1b table route of KERNEL with a routed entry in $SHARED/rcache: extract it to
rc2/<k>_s<seed>/ (routed json, kernel_bench.v, xray.sdf, MANIFEST), fetch the farm's result.txt and final cyc file; for
every FASM-EQUAL Dynamatic rebuild in dyn/: nothing to extract.  Writes list_floor_all.txt (runfloors rows) and
routes_all.tsv (agg rows) for ALL kernels found so far (both sides), and reports what is missing."""
import csv, os, re, subprocess, sys
H = '/tmp/bot/tmp/h13c'
SH = '/orcd/scratch/orcd/012/zjason/afpga/shared'
W = '/tmp/bot/tmp/wt_h13c'
VR = W + '/research/data/validation/fixtures'
V = VR + '/frontend'
MI = SH + '/dyn38/milp_in'
T = W + '/research/data/v34/table_v341b/'
kt = {r['kernel']: r for r in csv.DictReader(open(T + 'kernel_table.tsv'), delimiter='\t') if r.get('in_best') == 'True'}
rt = list(csv.DictReader(open(T + 'v34_routes.tsv'), delimiter='\t'))
gb = {r['kernel']: r for r in csv.DictReader(open(W + '/research/data/gapbreak/gapbreak.tsv'), delimiter='\t')}
lp = list(csv.DictReader(open(W + '/research/data/dynbuf/review1k/loops.tsv'), delimiter='\t'))
rcf = os.listdir(SH + '/rcache')
VALK = set(os.listdir(V))


def sh(*a):
    return subprocess.run(a, capture_output=True, text=True).stdout


def ours_fix(k, form):
    """our fixture (the handshake MLIR the route was built from) and its front name: a validation kernel's comes from
    research/data/validation/fixtures/frontend[_form] (front_val[_form]), the others' from cloud/fixtures/."""
    suf = {'x2': '', 'u4': '_u4', 'x4': '_u4', 'u8': '_u8', 'p8': '_p8'}[form]
    root = (VR if k in VALK else W + '/cloud/fixtures') + '/frontend' + suf
    return root + '/%s/comp/handshake_transformed.mlir' % k, ('front_val' if k in VALK else 'front') + suf


lf, ro, miss = [], [], []
kernels = sys.argv[1:] or sorted(kt)
for k in kernels:
    K = kt[k]
    src = K['ours_src'].replace('v34:', '').split(','); seeds = K['ours_seeds'].split(',')
    mlir, fr = ours_fix(k, K['ours_form'])
    # mkfreq.py on OUR fixture (bin/mkfreq_all.sh): byte-identical to the Dynamatic pick's milp_in file of the same
    # front on 30 of 33 kernels that have one; binary_search, share_test_2 (147 back edges vs the Dynamatic front's
    # 297), xbingcd differ -- each side's own form counts
    fq = '%s/freq_all/%s@%s.csv' % (H, k, fr)
    if not os.path.exists(fq):
        miss.append('%s ours freq %s' % (k, fq))
    for r in rt:
        if not (r['kernel'] == k and r['form'] == K['ours_form'] and r['src'] in src and r['seed'] in seeds):
            continue
        hit = [f for f in rcf if f.startswith('o_%s_s' % k) and '_%s_%s_' % (r['sdf'], r['fasm']) in f and f.endswith('.rc')]
        if not hit:
            miss.append('%s s%s ours not in rcache' % (k, r['seed']))
            continue
        d = '%s/rc2/%s_s%s' % (H, k, r['seed'])
        os.makedirs(d, exist_ok=True)
        if not os.path.exists(d + '/r/xray.sdf'):
            subprocess.run('zstd -dc %s/rcache/%s | tar -x -C %s MANIFEST.json hw/%s_bench_gen_routed.json hw/%s_kernel_bench.v '
                           'r/xray.sdf' % (SH, hit[0], d, k, k), shell=True, check=True)
        if not os.path.exists(d + '/result.txt'):
            open(d + '/result.txt', 'w').write(sh('git', '-C', W, 'show', 'origin/claude/cluster:results/%s/%s/result.txt'
                                                  % (r['src'], r['task'])))
            open(d + '/cyc.txt', 'w').write(sh('git', '-C', W, 'show', 'origin/claude/cluster:results/%s/%s/auto/cyc_%s.txt'
                                               % (r['src'], r['task'], r['it'])))
        rtx = open(d + '/result.txt').read()
        kw = re.search(r'kwin_smax_ps=(\d+)', rtx)
        if not kw or kw.group(1) != r['kwin_smax_ps']:
            miss.append('%s s%s farm result.txt kwin != table' % (k, r['seed']))
            continue
        npnr = re.search(r'nextpnr=(\w+)', rtx).group(1)
        cyc = d + '/cyc.txt' if open(d + '/cyc.txt').read(3) == '== ' else '-'
        lf.append('ours %s %s %s %s %s' % (k, r['seed'], d, mlir, fq))
        ro.append('\t'.join(['ours', k, r['seed'], '%s/out/ours_%s_s%s.json' % (H, k, r['seed']),
                             '%.1f' % (int(kw.group(1)) / 1000.0), npnr, 'sdf:%s/fasm:%s/%s/%s/rc:%s' % (
                                 r['sdf'], r['fasm'], r['src'], r['task'], hit[0]), cyc, '-']))
    # Dynamatic
    for l in lp:
        if l['kernel'] != k:
            continue
        s = l['seed']
        dd = '%s/dyn/%s_s%s' % (H, k, s)
        res = dd + '/result.txt'
        if not os.path.exists(res) or ('fasm_md5=' + l['fasm_md5']) not in open(res).read():
            miss.append('%s s%s dyn not rebuilt FASM-EQUAL' % (k, s))
            continue
        rtx = open(res).read()
        base = l['pick'].split('/')[-1].split('__')[0].replace('+portb', '')
        fqd = '%s/%s@%s/freq_vec.csv' % (MI, k, base)
        if not os.path.exists(fqd):
            miss.append('%s dyn freq %s' % (k, fqd))
            continue
        b = '%s/dyn38/%s_s%s' % (dd, k, s)
        cyc_n = float(gb[k]['pick_cycles'])
        p = float(re.search(r'sta_so_crpr_u=([\d.]+)', rtx).group(1))
        lf.append('dyn %s %s %s %s/export.mlir %s' % (k, s, b, b, fqd))
        ro.append('\t'.join(['dyn', k, s, '%s/out/dyn_%s_s%s.json' % (H, k, s), '%.1f' % (cyc_n * p / 1000.0),
                             re.search(r'nextpnr=(\w+)', rtx).group(1), 'fasm:' + l['fasm_md5'], '-',
                             re.search(r' sta_smax=([\d.]+)', rtx).group(1)]))
open(H + '/list_floor_all.txt', 'w').write('\n'.join(lf) + '\n')
open(H + '/routes_all.tsv', 'w').write('\n'.join(ro) + '\n')
print('rows: %d floor, %d routes' % (len(lf), len(ro)))
for m in miss:
    print('MISSING', m)
