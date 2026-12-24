#!/usr/bin/env python3
"""harness.py -- the primitive differential harness core: build one small netlist for both simulators, run stimuli on
both, compare every net's end-of-step trace and the printed output.

  vvp side:    iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I<cells/gls> -I. tb_ps.v netlist_split.v prims.v
               stim_ps7.v  (build_ps.sh's command with stim_ps7.v in ps7_bench.v's place), vvp +STIM +VCD +TEND
  gensim side: gen_sim.py code; rt.c + rt_ext.c with stim_bench.c as bench.c; gcc -O2 (build.sh's flags);
               run twice: default (ICBUFs collapsed; n-nets compared) and -faithful (every net compared)
Env: GP_REPO (a worktree; default: the repo this file sits in, else the gen_prim helper's $WD/wt), GP_GEN (generator dir, default GP_REPO/research/data/speed/gen)."""
import os, sys, subprocess, shutil, json, hashlib
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import cmp as cmpmod

_UP = os.path.normpath(os.path.join(HERE, '..', '..', '..', '..', '..'))   # in the repo: research/data/speed/gen/prim
REPO = os.environ.get('GP_REPO', _UP if os.path.isdir(os.path.join(_UP, 'cells', 'gls')) else os.path.join(os.path.dirname(HERE), 'wt'))
GEN = os.environ.get('GP_GEN', os.path.join(REPO, 'research/data/speed/gen'))
GLS = os.path.join(REPO, 'cells/gls')
TB = os.path.join(GLS, 'ps/tb_ps.v')

# negative controls: a patched copy of rt.c (sed-like (old, new) replacements, each must apply exactly once)
NC = {
    # a 1 ps change in one model: FID_LUT6_O6's pin A3 copy delay d3 = T3_6 + lv/2 - 1 -> T3_6 + lv/2
    'nc_lut_a3_1ps': [('d[2] = T[2] + lv / 2 - 1;', 'd[2] = T[2] + lv / 2;')],
    # a 1 ps change in one model: the latch's copy delay e = TCKQ - 1 -> TCKQ
    'nc_lat_1ps': [('LT[i].e = T > 0 ? T - 1 : 0;', 'LT[i].e = T > 0 ? T : 0;')],
    # a 1 ps change in one model: the FF's node -> Q delay LQ = TCKQ - 1 -> TCKQ - 2
    'nc_ff_lq_1ps': [('f->LQ = TCKQ > 1 ? TCKQ - 1 : 0;', 'f->LQ = TCKQ > 2 ? TCKQ - 2 : 0;')],
    # a 1 ps change in one model: a CARRY4 arc copy T - 1 -> T (pin_run and net_run both)
    'nc_c4_1ps': [('nba(T > 0 ? T - 1 : 0, K_C4CP', 'nba(T > 0 ? T : 0, K_C4CP', 2),     # pin_run and t0_sample
                  ('nba(D + (T > 0 ? T - 1 : 0), K_C4CP', 'nba(D + (T > 0 ? T : 0), K_C4CP')],
    # a swapped queue order: FID_SAMPLE's #1 wake in the INACTIVE region (the defect nothing caught on 12-21)
    'nc_samp_inact': [('#ifdef NC_SAMP_INACT', '#if 1')],
    # a swapped queue order: the ICBUF threads of one net run in the other order on every wake (HEAD's rt.c, gen_cover
    # stage 4: netlist order on a net's 1st / 3rd / ... wake, reverse on 2nd / 4th / ...; this swaps the parity).
    # Before stage 4 (rt.c with a fixed netlist order) the control was 'always reverse': nc_fanout_rev_s3.
    'nc_fanout_rev': [('int rev = ic_par[s]; ic_par[s] ^= 1;', 'int rev = !ic_par[s]; ic_par[s] ^= 1;')],
    'nc_fanout_rev_s3': [('for (uint32_t j = net_ic_start[s]; j < net_ic_start[s + 1]; j++) {\n        uint32_t k = net_ic[j];',
                          'for (uint32_t jj = net_ic_start[s + 1]; jj-- > net_ic_start[s];) {\n        uint32_t k = net_ic[jj];')],
    # a swapped queue order: the FF's @(sr) and @(d or ce or sr) threads woken in the other order
    'nc_ff_sr_order': [('if (f->w_sr) { f->w_sr = 0; push_act(K_FFT_SR, i, 0); }\n        if (f->w_dcs) { f->w_dcs = 0; push_act(K_FFT_DCS, i, 0); }',
                        'if (f->w_dcs) { f->w_dcs = 0; push_act(K_FFT_DCS, i, 0); }\n        if (f->w_sr) { f->w_sr = 0; push_act(K_FFT_SR, i, 0); }')],
}


def sh(cmd, cwd=None, out=None, env=None):
    r = subprocess.run(cmd, cwd=cwd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, env=env, timeout=3600)
    if out:
        open(out, 'wb').write(r.stdout)
    return r.returncode, r.stdout.decode(errors='replace')


def build(net_text, bdir, ncs=()):
    """write bdir/netlist_split.v, compile run.vvp and gs/gensim (+ gs/gensim_<nc>); -> (ok, message)"""
    os.makedirs(bdir, exist_ok=True)
    np = os.path.join(bdir, 'netlist_split.v')
    old = open(np).read() if os.path.exists(np) else None
    if old == net_text and os.path.exists(os.path.join(bdir, 'gs', 'gensim')) and os.path.exists(os.path.join(bdir, 'run.vvp')) \
            and all(os.path.exists(os.path.join(bdir, 'gs', 'gensim_' + n)) for n in ncs):
        return True, 'cached'
    open(np, 'w').write(net_text)
    rc, o = sh(['iverilog', '-gspecify', '-DGLS_TRANSPORT_IC', '-DGLS_FID', '-I' + GLS, '-I.', '-o', 'run.vvp', TB,
                'netlist_split.v', os.path.join(GLS, 'prims.v'), os.path.join(HERE, 'stim_ps7.v')], cwd=bdir)
    if rc or not os.path.exists(os.path.join(bdir, 'run.vvp')):
        return False, 'iverilog: ' + o[-2000:]
    g = os.path.join(bdir, 'gs')
    os.makedirs(g, exist_ok=True)
    rc, o = sh(['python3', '-I', os.path.join(GEN, 'gen_sim.py'), 'code', np, g])
    if rc:
        return False, 'gen_sim refused: ' + o.strip().split('\n')[-1]
    for f in ('rt.c', 'rt_ext.c', 'bench_dyn.c'):
        shutil.copy(os.path.join(GEN, f), g)
    shutil.copy(os.path.join(HERE, 'stim_bench.c'), os.path.join(g, 'bench.c'))
    rc, o = sh(['gcc', '-O2', '-w', '-o', 'gensim', 'rt.c', '-lm'], cwd=g)
    if rc:
        return False, 'gcc: ' + o[-2000:]
    for n in ncs:
        src = open(os.path.join(GEN, 'rt.c')).read()
        for p in NC[n]:
            a, b, k = (p + (1,))[:3]
            if src.count(a) != k:
                return False, 'NC %s: pattern applies %d times, not %d' % (n, src.count(a), k)
            src = src.replace(a, b)
        open(os.path.join(g, 'rt_%s.c' % n), 'w').write(src)
        rc, o = sh(['gcc', '-O2', '-w', '-o', 'gensim_' + n, 'rt_%s.c' % n, '-lm'], cwd=g)
        if rc:
            return False, 'gcc %s: %s' % (n, o[-2000:])
    return True, 'built'


def write_stim(path, events):
    ev = sorted(events, key=lambda e: e[0])   # stable: same-time lines keep their order
    with open(path, 'w') as f:
        for t, ch, v in ev:
            f.write('%d %d %d\n' % (t, ch, v))


def clean_out(s):
    return '\n'.join(l for l in s.split('\n') if not l.startswith('VCD info:') and not l.startswith('gensim:')
                     and l.strip())


def run(bdir, tag, events, tend_ns, plus=(), gs_bins=('gensim',), modes=('n', 'all'), keep=False):
    """run vvp and each gensim binary on one stimulus; -> dict(res per binary, summaries)"""
    rd = os.path.join(bdir, 'r_' + tag)
    os.makedirs(rd, exist_ok=True)
    st = os.path.join(rd, 'stim.txt')
    write_stim(st, events)
    tend = tend_ns * 1000
    pa = ['+STIM=' + st, '+TEND=%d' % tend_ns] + list(plus)
    rc, vo = sh(['vvp', '-n', os.path.join(bdir, 'run.vvp'), '+VCD=' + os.path.join(rd, 'vvp.vcd')] + pa, cwd=rd)
    vo = clean_out(vo)
    env = dict(os.environ, GENSIM_TB_SRC=TB)
    res = {}
    for b in gs_bins:
        r = {}
        for mode in modes:
            trf = os.path.join(rd, '%s_%s.tr' % (b, mode))
            args = [os.path.join(bdir, 'gs', b), '-d', os.path.join(bdir, 'gs', 'delays.bin'), '-trace', trf] + \
                (['-faithful'] if mode == 'all' else []) + pa
            r2 = subprocess.run(args, cwd=rd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, env=env, timeout=3600)
            go = clean_out(r2.stdout.decode(errors='replace'))
            nd, summ, diffs = cmpmod.compare(os.path.join(rd, 'vvp.vcd'), trf, tend, mode)
            r[mode] = dict(nd=nd, summ=summ, diffs=diffs, out_same=(go == vo), gs_out=go[-600:], rc=r2.returncode,
                           err=r2.stderr.decode(errors='replace')[-300:] if r2.returncode else '')
        res[b] = r
    if not keep:
        for f in os.listdir(rd):
            if f.endswith('.vcd') or f.endswith('.tr'):
                os.remove(os.path.join(rd, f))
    return dict(vvp_out=vo[-600:], res=res)


def same(r, b='gensim'):
    return all(x['nd'] == 0 and x['out_same'] and x['rc'] == 0 for x in r['res'][b].values())
