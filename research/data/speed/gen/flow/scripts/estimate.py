#!/usr/bin/env python3
"""estimate.py PHASE_KINDS.TSV S GCC_S -- core-h per campaign kind before and after the patch, from the farm's phases.txt
(phase_kinds.py): only bench_gate.sh's share of gls-sim (run_baked.vvp) and the same share of gls-compile (iverilog) go;
their replacement costs sim_baked / S (S = vvp CPU / generator run CPU, the smallest measured) plus GCC_S per route
structure (gcc -O2, once) and 1.5 s of gen_sim.py per run (both counted from the task counts below). fullstack_dump.sh's
run.vvp stays. Structures and runs per task: edge kinds (tfedge*, ouredge38_v*, val_edge*, smax_ours) 5.2 rungs, 7.3 runs
(gen_suite's 125 farm edge tasks: 651 rungs, 909 runs); build kinds 3 structures, 8 runs (an assumption, stated)."""
import sys
rows = [l.rstrip('\n').split('\t') for l in open(sys.argv[1])][1:]
S, G = float(sys.argv[2]), float(sys.argv[3])
pick = sys.argv[4].split(',')
print('kind\ttasks\tbefore_core_h\tafter_core_h\tchange\tsim_baked_core_h\tsim_dump_core_h(stays)\tadded_gcc+gen_core_h')
for r in rows:
    k = r[0]
    if k not in pick: continue
    n, t, sim, comp, rule, b, d, o = int(r[1]), float(r[2]), float(r[3]) / 100, float(r[4]) / 100, float(r[5]), float(r[6]) / 100, float(r[7]) / 100, float(r[8]) / 100
    if b + d + o == 0: b = 1.0   # no per-image split in this kind's phases.txt: all bench_gate (edge kinds)
    edge = k.startswith(('tfedge', 'ouredge38_v', 'val_edge', 'smax'))
    ns, nr = (5.2, 7.3) if edge else (3, 8)
    sb = t * sim * b; cb = t * comp * b
    add = n * (ns * G + nr * 1.5) / 3600
    after = t - sb - cb + sb / S + add
    print('%s\t%d\t%.1f\t%.1f\t%+.0f%%\t%.1f\t%.1f\t%.1f' % (k, n, t, after, 100 * (after / t - 1), sb, t * sim * d, add))
