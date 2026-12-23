# Generator 184db0e5 (gensuite_a / b / c / v, checkouts b31ce792f7 / 920108c0fd) -> 195dfdd5 (x2a / x2c / x2r / gendyn_*, = HEAD d8b4c087c4): what can change on a route the old one called SAME

gen_md5 = gs_task.sh's md5 of gen_sim.py + rt.c + gen/*.c (dg_task.sh adds netparse.py + ext.py: e0751d07 -> 48771fde).
Recomputed from git for every checkout (helper genbar, 2026-12-22 21:5x UTC):

| checkout | used by | gs gen_md5 | dg gen_md5 | research/data/speed/gen tree |
|---|---|---|---|---|
| b31ce792f7 | gensuite_a | 184db0e5 | e0751d07 | 520e8940 |
| 920108c0fd | gensuite_v | 184db0e5 | e0751d07 | 520e8940 |
| 80387e3b99 | gensuite_x2c | 195dfdd5 | 48771fde | 605d0b5b |
| e16fce0a4e | gensuite_x2r | 195dfdd5 | 48771fde | eaec658f |
| 2964d84243 | gensuite_x2a | 195dfdd5 | 48771fde | eaec658f |
| 702a60bb45 | gendyn_a1 | 195dfdd5 | 48771fde | 85bae6b6 |
| 66d64b3813 | gendyn_v | 195dfdd5 | 48771fde | eaec658f |
| d8b4c087c4 | HEAD | 195dfdd5 | 48771fde | eaec658f |
The x2 / gendyn trees differ from HEAD's only under suite/ (routes_x2.tsv, ref2/, x2/ makers): `git diff --stat
<c> HEAD -- research/data/speed/gen ':!research/data/speed/gen/suite'` is empty for 80387e3b99 and 702a60bb45.

Changes 184db0e5 -> 195dfdd5 (a81e2b3a33 stage 6, a5168e0168 gen_dyn): gen_sim.py +63, ext.py +19, bench.c +12, rt.c +4,
rt_ext.c +16, bench_dyn.c +35 lines. Read line by line, for a netlist the OLD generator accepted and a run it completed:
- bench.c: bs[1] = x was exit 4 (refusal); now the "@ANE" merge. For bs[1] in {0, 1} the printed string, the memdump
  condition (done vs done == 1) and the hang branch (!done vs done == 0) are the same. -> no change on a completed run.
- rt.c k_tern: with c = x / z, (a == b && a < 2) ? a : X became a == b ? a : X: differs only for a == b == z (old X,
  new z). Old generator carried x where vvp had z for open pins (stage 6 comment), so z values only come from a z
  source, and stage 6 now REFUSES every z source (below).
- rt_ext.c: `ac = cfg >> 4` -> `cfg >> 4 & 1`: dsp_in() returns at its first line for registered cells (DSP_REGF),
  and a combinational cell's cfg had no bit above 4 before stage 6 -> same value. DG_BCIN joins DG_B only with
  DSP_BCASCF (combinational BCASC was refused before).
- gen_sim.py / ext.py: PORTB default (was refused without GENSIM_PORTB=1), combinational BCASC (was refused), the wide
  Dynamatic host (was refused), dsp_cfg bit 8 only when bcasc, the structure hash gains ('bcasc',) / ('wide',) only in
  those cases. NEW REFUSALS: z sources (1'bz pins, open value pins of ICBUF / SELMUX2_1 D / CARRY4 DI / BUFGCTRL / FF /
  latch / OUTBUF), pins reading an undriven net, open DSP operand pins.
- bench_dyn.c (Dynamatic only; no old-generator SAME on that side): vm() bounds the vector read (in range: same), HL()
  only under DYN_WIDE, nvf's test is the same index for vs = 2.
So on our 137 old-generator SAME routes the new generator prints the same bytes, or refuses (NO-CHECK), but cannot
silently differ -- by this reading. Supporting runs: stage 6's regression (checks/regression.txt: generated code and
delay tables byte-identical on 33 rung netlists; every stage 1-5 vvp reference SAME; 0 z-source refusals on 37 routed
netlists). NOT shown: a farm run of the 137 routes on 195dfdd5.
