#!/usr/bin/env python3
"""nc.py CASE... -- research's negative controls compiled into the generator (rt.c: NC_SAMP_INACT = the 1 ps sampler's
wake-up put in the INACTIVE queue, which research's bench lines AND net-trace check did not catch; NC_T0COLLAPSE =
the time-0 ordering bug), run on the T267 cases, compared with vvp by the T267 comparator at L1 / L2 / L3."""
import sys, os, json, subprocess
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import cmp as C
from tgen import SCR, GLS, bench_lines, sh

def run(case, define, faithful=False):
    d = os.path.join(SCR, 'cases', case)
    r = json.load(open(os.path.join(d, 'result.json')))
    tag = define.lower() + ('_f' if faithful else '')
    b = os.path.join(d, 'gbuild', 'gs_' + define)
    if not os.path.exists(b):
        sh('gcc -O2 -w -D%s -o gs_%s rt_x.c -lm' % (define, define), cwd=os.path.join(d, 'gbuild'))
    env = dict(os.environ, GENSIM_BENCH_SRC=os.path.join(GLS, 'ps7_bench.v'), GENSIM_TB_SRC=os.path.join(GLS, 'tb_ps.v'))
    rc, out = sh('gbuild/gs_%s -d gbuild/delays.bin %s %s -ftrace %s.tr' % (define, r['plus'], '-faithful' if faithful else '', tag),
                 cwd=d, env=env, log=os.path.join(d, tag + '.log'))
    vlog = bench_lines(open(os.path.join(d, 'v.log')).read())
    nlog = bench_lines(out)
    excl = []
    if not faithful:
        # same exclusion as the default comparison (collapsed w-nets)
        import re
        rd = {}
        txt = open(os.path.join(d, 'netlist_split.v')).read()
        cells = re.findall(r'^\s+(\w+)\s.*?\((\.\w+\(\w+\).*)\);$', txt, re.M)
        for typ, ports in cells:
            if typ == 'ICBUF':
                continue
            for p, s in re.findall(r'\.(\w+)\((\w+)\)', ports):
                rd.setdefault(s, []).append(typ)
        for o in re.findall(r'^\s+ICBUF .*\.O\((\w+)\)\);$', txt, re.M):
            x = rd.get(o, [])
            if len(x) == 1 and x[0] in ('SLICE_LUTX', 'SELMUX2_1', 'CARRY4', 'SLICE_LATX'):
                excl.append(o)
    cv = C.compare(os.path.join(d, 'v.tr'), os.path.join(d, tag + '.tr'), exclude=excl)
    base = os.path.join(d, ('gf' if faithful else 'g') + '.tr')
    cg = C.compare(base, os.path.join(d, tag + '.tr'), exclude=excl)   # generator vs its own negative control
    glog = bench_lines(open(os.path.join(d, ('gf' if faithful else 'g') + '.log')).read())
    return dict(case=case, nc=define, faithful=faithful, vs_vvp=cv['verdict'], log_vs_vvp='same' if vlog == nlog else 'DIFF',
                log_vs_gen='same' if glog == nlog else 'DIFF',
                vs_gen=cg['verdict'], nc_L1=cv['L1_nets_diff'], nc_L3=cv['L3_steps_diff'], base_L3=None)

if __name__ == '__main__':
    out = []
    for case in sys.argv[1:]:
        for define in ('NC_SAMP_INACT', 'NC_T0COLLAPSE'):
            for f in (False, True):
                r = run(case, define, f)
                out.append(r)
                print('%-26s %-14s %-8s vs vvp: %-28s log %-4s | vs gen itself: %-28s log %s' % (case, define, 'faithful' if f else 'default',
                      r['vs_vvp'], r['log_vs_vvp'], r['vs_gen'], r['log_vs_gen']))
    json.dump(out, open(os.path.join(SCR, 'nc_results.json'), 'w'), indent=1)
    json.dump(out, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'nc_results.json'), 'w'), indent=1)
