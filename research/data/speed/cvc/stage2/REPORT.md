# OSS CVC as an independent cross-check of the generated simulator (helper cvc, stage 2; 2026-12-22)

## STATE (updated 03:28 UTC; FINAL for this stage)
- Done:
  - CVC install $SHARED/research_tc/cvc_940440a4 + cvc_check.sh, fails on 3 negative controls (section 3).
  - Three-way vvp / CVC / generator SAME on every row (section 2): quadrec d1 full + d2 cut3 + d2 full (CVC = gen), horner s2, bs1, fibcall
    10 runs, Dynamatic memories 12 runs, and 4 negative-control netlists (RAMB18 FAIL with 202 VIOLATION lines, DSP FAIL 6/11, ...).
  - Net traces CVC vs vvp IDENTICAL on 6 windows, 12.2 M net changes (horner s2, quadrec d1, quadrec d2 x4; section 2c).
  - Three CVC problems found and worked around this stage (section 5): reg initializers in generate blocks (registered
    DSP), %08h of all-x ("x" vs "xxxxxxxx": normalized), $writememh leaking into the next $sformat (Dynamatic memories).
- Running: nothing (all my processes ended; nothing inherited left).
  - Done since 03:00: quadrec draw 2 full judge CVC = generator (PASS 10/10 cycles 552; CVC 849 user-s vs 185);
    route task 49 (horner s1, 15 DSP) vvp = CVC at META 0 and 1; draw-2 net traces (2c); gen_cover's stage-4
    Dynamatic memory routes: 6 more three-way runs, all SAME, and all 12 against its committed final code (2);
    its 4 RAM-clock controls under CVC (2d): CVC flags the committed generator's neg4 content bug (multiset 18/36 lines,
    fixed by gen_prim's uncommitted patches) and cannot see the stage-3 ordering bug.
- Next (for a successor or the research agent): commit keep/scripts over research/data/speed/cvc/scripts/ if CVC is
    adopted (section 7); run the section-6 panel on each generator change; registered DSPs need a decision on vvp's
    zero-width glitches (5.3) before the generator takes them on.
- If stopped: rerun with keep/scripts/tw_*.sh, prim_cvc.py (they read /tmp/bot/speed/gen and $SHARED/helpers/gen_* dirs).

## 1. Bench paths: what CVC runs (vs the generator)
All through scripts/cvc_prep.py (rewrites COPIES of cells/gls/prims.v, fid_core.vh, ps/tb_ps.v, ps/ps7_bench.v and the
netlist; nothing in the repo is edited) and cvc_gate.sh / dyn_cmp.sh (bench_gate.sh's / sweep38.sh's plusargs and verdict
code, simulator swapped). CVC binary: cvc_940440a4 throughout this stage.
| bench path | generator | CVC | where CVC was checked against vvp |
|---|---|---|---|
| PS7 bench, LUT / FF / latch / CARRY4 / F7F8 / ICBUF, fid model, META_SEED | yes | yes | quadrec s4 x8 (d1 full, d2 cut3 + full), horner, bs1, route task 1; primitive level (section 2b) |
| RAMB18E1 port A (setup/hold windows, VIOLATION lines, x-clock, TCLK_DO) | yes | yes (variant split: CVC segfaults otherwise) | bs1 draw1, route task 1, bs1 TSU_ADDR negative (FAIL, 202 VIOLATION lines), Dynamatic fill / loop_path |
| RAMB18E1 PORTB=1 (bd_mem2p write port) | REFUSED | not run yet (no PORTB=1 netlist on this node) | - |
| DSP48E1 combinational (ZMUX 0/1/5, ACASC 0/1) | yes | yes (specify paths emulated in Verilog) | horner s2 x8 ship (27 DSPs), route task 49 horner s1 (15 DSPs), +3000 ps DSP edit, 2 DSP-delay negatives; unit tests (section 5) |
| DSP48E1 registered (Dynamatic's A1/B1/P1) | REFUSED | yes after this stage's fix (reg initializers in generate) | unit tests only: ZMUX 0/1 IDENTICAL 10/10, ZMUX 5 DIFFERENT (vvp glitch, section 5) |
| DSP48E1 BCASC=1, ZMUX 2/3/6, pre-adder, ALUMODE != 0 | REFUSED | compiles (prims.v model), never run | - |
| v2 vector files, +MEMDUMP / GATE_MEMEXP | yes | yes | bs1 draw1, route task 1 |
| runt monitor (GATE_RUNTS, runt_mon.v) | yes | yes | bs1 draw1, horner s2 with runts (112 lines), route task 1 |
| PS_MON_GEN / PS_BUNDLE monitors | REFUSED | compiled in if present (cvc_gate.sh); not exercised | - |
| Dynamatic host (dynsil_ps7.v, sweep38/judge38), empty dyn38_mem.v | yes | yes (task automatic -> static) | fibcall s1, 5 periods x META 0/1 |
| Dynamatic with memories (dyn38_mem.v $readmemh/$writememh into RAMB18) | yes (gen_cover's stage 4, committed f0fcbd8070) | yes after this stage's $writememh guard (dyn_cmp.sh) | fill s1 (2 RAMB18), loop_path s1 (6 RAMB18), binary_search / if_loop_1 / if_loop_2 s1: 12 runs |

## 2. Three-way comparison vvp / CVC / generator (keep/tables/threeway.txt; scripts threeway.sh + norm_log.py)
Method: the three run.logs of one run (same netlist md5, same plusargs) through norm_log.py, which only drops simulator
banners, vvp's "$readmemh: Not enough words" warning, CVC's "0 error(s), 0 warning(s)" line, rewrites both $finish lines to
"FINISH <time>", and maps an all-x value printed under %08h to "x*" (vvp pads "xxxxxxxx", CVC 7.00b prints "x": the ONLY
print difference found, on bs1's RAMB18 negative). Then whole-file cmp, pairwise. Every line the bench prints is compared
(BENCH*, RUNT*, MEMPORT*, RAMB18 VIOLATION lines, DYNRES / DYNSUMMARY, PSSUMMARY, the $finish time). Normalizer negatives:
one BENCHRES digit edited -> DIFF; vvp's odata=xxxxxxxx -> 00000000 -> DIFF.
| route / run (nextpnr 8eb763d9512916cd ours, 6e5d224472232d5d Dynamatic) | verdict | vvp=gen | vvp=CVC | CVC=gen |
|---|---|---|---|---|
| quadrec s4 x8 ship, draw 1, full judge (10 calls) | PASS 10/10 cycles 546 | SAME | SAME | SAME |
| quadrec s4 x8, draw 2 (bench_gate draw:2), cut3 (3 calls) | PASS 3/3 cycles 90 | SAME | SAME | SAME |
| quadrec s4 x8, draw 2, full judge (10 calls; no vvp run: 2 h of vvp at this load) | PASS 10/10 cycles 552 | - | - | SAME |
| horner s2 x8 ship (27 DSP48E1, 11 calls) | PASS 11/11 cycles 784 | SAME | SAME | SAME |
| binary_search s1 draw 1 (2 RAMB18, runts on 424 nets, MEMDUMP; 87 lines) | PASS 7/7 cycles 2574 | SAME | SAME | SAME |
| fibcall s1 Dynamatic host, 6830/6855/6880/6905/8750 ps x META 0/1 (10 runs) | META 0: FAIL 11/13 (hang) at 6830/6855, else PASS; META 1: all PASS | SAME x10 | SAME x10 | SAME x10 |
| NEG bs1: one RAMB18 TSU_ADDR 566 -> 20000 ps | FAIL 0/7, 202 VIOLATION lines | SAME | SAME | SAME |
| NEG horner s2: one DSP TA_P 1354 -> 20000 ps | FAIL 6/11 | SAME | SAME | SAME |
| NEG horner s2: another DSP TA_P -> 9000 ps (idle lane: the log equals the unedited one in all three) | PASS 11/11 | SAME | SAME | SAME |
| NEG fibcall: one ICBUF +3000 ps, 6880 ps META 0 (judge38 output also identical) | FAIL right=7, call 7 HANG | SAME | SAME | SAME |
| Dynamatic fill s1 (2 RAMB18, memories filled / dumped), 9605 m0 / 9580 m0 | PASS 5/5 x2 | SAME x2 | SAME x2 | SAME x2 |
| Dynamatic fill s1, 9580 META 2 | FAIL right=1, hang | SAME | SAME | SAME |
| Dynamatic loop_path s1 (6 RAMB18), 9905 m0 / 9930 m0 / 9905 m1 | FAIL hang / PASS / PASS | SAME x3 | SAME x3 | SAME x3 |
| Dynamatic binary_search / if_loop_1 / if_loop_2 s1 (memories; gen_cover stage 4), lowest PASS and first FAIL period each, META 0 | PASS x3; FAIL: hang, hang, wrong result (if_loop_2 7175 ps) | SAME x6 | SAME x6 | SAME x6 |
| route task 49 = horner s1 as-spec (15 DSP48E1), rebuilt at 5f7e285bd0 by cvc_route_task.sh, META 0 and 1 | PASS 11/11 cycles 792 (x2) | - | SAME x2 (112 lines) | - |
Dynamatic memory rows: fill / loop_path: vvp = sweep38 here (also SAME as gen_cover's own vvp refs); binary_search /
if_loop_1 / if_loop_2: vvp = gen_cover's own runs (the image's run_baked.vvp, same cells/gls); generator = gen_cover's FINAL-code runs
(final/gs_*: rt.c 6cc66feb = the committed stage 4, f0fcbd8070; its earlier interim runs agreed too); judge38 output identical in all three; array dumps
identical vvp / CVC / generator on every passing run (sweep38 deletes dumps of failing runs), after dropping vvp's
"// 0x.." address comments (CVC's $writememh writes none). Array-compare negative: one word edited -> DIFFERENT.
Dynamatic fibcall also: CVC's judge38 output equals vvp's at all 10 runs (dyn_cmp.sh); its array dumps are empty (fibcall
has no arrays), so that part is vacuous there.
Before this stage (predecessor, CVC vs vvp only): horner s2 with the runt monitor (112 lines), horner +3000 ps on a DSP
input (BENCH 12 lines + DSP port traces 99922 lines identical), route task 1 = binary_search s1 as-spec through the whole
farm body cvc_route_task.sh (rebuild at HEAD 5f7e285bd0, sdf 46615871, vvp vs CVC at META 0 and 1: SAME, PASS 7/7 cycles 2674).

## 2b. Primitive level: CVC as a third arm of gen_prim's harness (keep/scripts/prim_cvc.py; keep/tables/prim_cvc.tsv)
gen_prim's res1 (190 stimuli on small netlists, 12 classes; its vvp-vs-generator verdicts from the clean generator) rerun
with vvp (HEAD's cells/gls) and CVC on the same netlist_split.v and stimulus; every 1-bit net of tb_ps.dut compared at the
end of each time step (gen_prim's cmp.py rules) plus the printed output. 124 user-s CPU for all 190.
| class | stimuli | CVC = vvp | generator = vvp |
|---|---|---|---|
| lut / carry4 / icbuf / latch / buf_const | 51 / 18 / 7 / 10 / 3 | all | all |
| mux | 12 | 11 (xsel: CVC and gen both differ from vvp) | 11 |
| order (gen_prim's source-order probes) | 2 | 2 | 0 (the generator bug gen_prim found and fixed) |
| ff | 48 | 34 | 48 |
| mixed | 30 | 19 | 30 |
| ramb18 | 4 | 2 (nets same; VIOLATION line SETUP vs HOLD) | 4 |
| dsp48e1 (rand, chained z0 / z5acasc / z1) | 3 | 0 (105-138 of 893 nets) | 3 |
| zpins (open inputs) | 2 | 0 (vvp z, CVC x) | 0 |
| total | 190 | 157 | 185 |
The 30 rows where CVC differs and the generator agrees (14 ff, 11 mixed, 2 ramb18, 3 dsp48e1) are races: two events in the same picosecond whose order Verilog
leaves to the simulator. Traced: ff fdre_dflt rand1 (two stimulus channels change in the same ps, both through 500 ps
ICBUFs, so the flop's D and CE copies land in the same ps; CVC's `always @(d or ce or sr)` sees the pair differently and
takes a hold-window draw vvp does not take; from there the $dist_normal sequence is shifted) and ramb18_a walk (EN moves
in the clock edge's ps: vvp calls it SETUP "0 ps before", CVC HOLD "0 ps after"). The other ff / mixed rows are random and
"storm" stimuli dense in same-ps events (not traced one by one); dsp48e1 rand is the collision case of section 5.
The generator copies vvp's queue order, so it agrees with vvp there by construction. **So CVC is a cross-check of
everything EXCEPT same-picosecond races; on whole routes (section 2) no such race changed any printed line.** The
comparison can fail (33 CVC DIFF rows; the generator's own order bug shows up as gen DIFF / CVC SAME). The 3 rows where
both differ from vvp (mux xsel, 2 zpins) are x / z semantics gen_prim already lists.

## 2c. Net traces: every net, every change (keep/scripts/vcdcmp.py, tw_trace*.sh; keep/tables/trace_*.cmp)
The generator helper's vvp VCD windows (the generator equals vvp on them, its README) rerun under CVC with the same dump
module (zz_dump*.v: $dumpvars of tb_ps.dut), same netlist md5, same plusargs; compared with cmp_trace.py's read_vcd/norm
(value of every net at the end of each time step, so same-ps ordering inside a step does not count). CVC's VCD also lists
35-36k gsplit-declared wires that are never driven (vvp omits them); vcdcmp checks they stay constant x / z, then compares
the nets both dumped. Negative: one value flipped in CVC's horner VCD -> DIFFERENT (1 change, w12070 at 28338883 ps).
| window | nets | changes | CVC vs vvp |
|---|---|---|---|
| horner s2 x8 ship, 27-32 us (27 DSP48E1 busy) | 65626 | 659689 | IDENTICAL |
| quadrec s4 x8 d1, cut3, 0-3.1 us | 71875 | 148756 | IDENTICAL |
| quadrec s4 x8 d2, cut3, 0-3.1 us | 71875 | 148756 | IDENTICAL |
| quadrec d2, cut3, 6.90-6.93 us, META 0 / META_SEED 7 (seed 7 moves 4 nets in vvp; CVC moves the same 4) | 71875 | 55273 each | IDENTICAL through 6929999 ps; at the end step see below |
| quadrec d2, full vectors, 9.40-9.42 us ("storm") | 71875 | 11119362 | IDENTICAL through 9419999 ps; at the end step see below |
The three windows that differ (1, 1 and 722 nets) differ ONLY in their last time step, and that is the dump module, not the
circuit: zz_dump2.v calls $finish at DUMP_TO, in the same ps as circuit events. vvp runs those events before $finish, CVC
after, so CVC's VCD stops without them. CVC rerun 1000 ps past each window end and compared through the end step: all three
IDENTICAL (n7 rises at 6930000 in CVC too; the 722 storm changes are all there). One more same-ps race (section 2b), in
the testbench this time; a window comparison should stop 1 ps before DUMP_TO.
CVC cost of a trace (compile + run, user-s): horner 27.9 + 7.7, quadrec d1 24.8 + 2.2 (vvp: 32.3 run), d2 25.7 once + 2.2-2.5
per short window, 17.5 for the storm window (vvp: 155.3). In all 6 windows: 12.2 M net changes, 0 differing outside the end step.

## 2d. What CVC catches and what it cannot: gen_cover's RAM-clock controls (keep/tables/dynneg_ramclock.txt)
gen_cover's four injected netlists on Dynamatic fill s1 (p9605 m0; its stage4/REPORT.md section 3) under CVC (tw_dynneg_run.sh),
against gen_cover's vvp runs and its generator variants. threeway.sh now also compares the logs as MULTISETS (sorted), which
ignores the order of lines printed in the same ps.
| control | vvp | CVC vs vvp: in order / multiset | committed generator (rt.c 6cc66feb) vs vvp | its order bugs (stage-3 forward, always-reverse) | + gen_prim's v2 patches |
|---|---|---|---|---|---|
| neg: one RAM clock ICBUF -> 4434 ps | FAIL, 885 VIOLATION | SAME / SAME | SAME | SAME | SAME |
| neg2: both RAM clock ICBUFs -> 4434 | FAIL, 1388 VIOLATION | DIFF@54 (two RAMs' same-ps lines swapped, 11 places) / SAME | SAME | forward DIFF@1, multiset SAME; reverse SAME | SAME |
| neg3: neg2 + both clocks inverted | PASS | SAME / SAME | SAME | SAME | SAME |
| neg4: clocks inverted | FAIL, 13806 VIOLATION | DIFF@3 / SAME | DIFF: 18 lines missing, 36 extra (13824 VIOLATION) | multiset DIFF 18/36 too (no XOR defer either) | SAME (in order) |
judge38 output identical vvp / CVC on all four.
- **CVC catches content.** On neg4 the committed generator reports 18 "SETUP VIOLATION ... moved 0 ps before the edge"
  lines as "HOLD ... 0 ps after" and adds 18 SETUP lines (2-19 ps); CVC's multiset equals vvp's, so CVC alone would have
  called this a generator bug. gen_prim's patches (RAM XOR defer, not committed at HEAD a2c78c3d83) remove it.
- **CVC cannot catch order.** Stage 3's ICBUF wake-order bug (153 lines misordered on neg2) is invisible to it: CVC orders
  those same-ps lines its own way (differs from vvp and from every generator variant in order, agrees with all of them as a
  multiset). Same blind spot as section 2b.
- Rule for reading a CVC-vs-generator comparison: in-order SAME = agreement; in-order DIFF with multiset SAME = a same-ps
  ordering question only vvp can settle; multiset DIFF = a content disagreement, and if CVC's multiset equals vvp's (as on
  neg4) the generator is wrong.

## 3. Toolchain fingerprint (CVC install)
- $SHARED/research_tc/cvc_940440a4/: bin/cvc64, cvc64 (wrapper: LIBRARY_PATH -> lib/libz.a, so farm nodes need no zlib-dev),
  lib/libz.a, FINGERPRINT (sha256 of binary and wrapper, source commit, flags), BUILD.txt (what a node needs), cvc_check.sh.
- cvc_check.sh DIR exits 1 unless: binary sha256 == FINGERPRINT and == the dir's suffix; wrapper sha256 == FINGERPRINT;
  gcc and as on PATH (CVC writes assembly, links each simulator with gcc); and CVC's $dist_normal / $random /
  $dist_uniform sequences equal vvp's on a check file (a behaviour check against the other implementation, no typed numbers).
- Checked to FAIL (re-run 02:19 UTC, outputs in keep/fingerprint/neg.txt):
  - another binary in the install (the no -fwrapv build): "bin/cvc64 sha256 5761e1a3..., FINGERPRINT says 940440a4...";
  - that build installed and fingerprinted under its own name (cvc_5761e1a3): "random-number functions differ from vvp:
    dn 0 v=115 ... dn 1 v=238" (-O2 without -fwrapv breaks $dist_normal: every draw 238);
  - an edited wrapper: "wrapper cvc64 sha256 33b25704..., FINGERPRINT says b8b06806...".
- Recipe: keep/build_cvc.sh (clone, checkout 1c5e043ec33ef6f1fdbf38565501c944893a83cf, make cvc64 ARCHFLGS="-mstackrealign
  -fwrapv"), then keep/scripts/install_cvc.sh BINARY $SHARED/research_tc. Not wired into cells/verify/toolchain.sh (CVC is
  not in any flow); cvc_route_task.sh calls cvc_check.sh before any run and stops with NO-CVC.

## 4. Cost per draw: CVC beside the generator (and vvp)
User CPU seconds (wall in brackets, node load 60-97 on 16 CPUs: walls are noisy). "Compile" is per draw for vvp and CVC
(iverilog / cvc64 read the draw's baked netlist); the generator compiles once per route (gen_sim.py code + gcc -O2) and
per draw only writes a delay table (gen_sim.py delays, ~1.5 s). The environment build every simulator needs (fasm2net,
gen.py, gsplit, ~120-135 s per draw) is not included.
| run | vvp: iverilog + vvp | CVC: cvc_prep + cvc64 + run | generator: per draw [+ once per route] |
|---|---|---|---|
| quadrec s4 x8 ship, full judge (10 calls) | 49.6 + 7933 (2 h 26 min) | 0.2 + 13.8 + 716.5 [15.5 s + 12 min 12 s] | 1.5 + 170 [186 s] [+ 69 s gcc, 1 min 41 s] |
| quadrec draw 2, full judge (10 calls) | - | 0.2 + 12.8 + 835.6 [21.6 s + 32 min 33 s at load ~88] | 1.5 + 183.9 [5 min 35 s at load 97] [+ 69 s gcc] |
| quadrec draw 2, cut3 (3 calls) | 37.6 run (28.6 s of it loading) | 13.5 + 2.3 [30 s + 2.6 s] | 0.10 |
| horner s2 x8 ship (11 calls, 27 DSP) | 47.6 + 80.2 [51 s + 83 s] | 17.4 + 6.2 [18.3 s + 6.5 s] | 0.56 [0.6-0.8 s] (3 runs) [+ gcc ~65 s] |
| binary_search s1 draw 1 (7 calls) | ~11 + 359.7 [6 min 9 s] | 9.6 + 16.4 [11.2 s + 17.1 s] | 3.8 [3.8 s] |
| binary_search s1 as-spec (route task 1, per META seed) | 11.1 + 355.4 [12 s + 6 min 3 s] | 8.6 + 13.2 [9.1 s + 13.3 s] | - |
| horner s1 as-spec (route task 49, per META seed, 15 DSP) | 36.0 + 76 [41-150 s + 90-95 s] | 15.1 + 6.9 [23-27 s + 7.4 s] | - |
| binary_search Dynamatic s1 (memories), 2 periods | 68 + 70 run (gen_cover; walls 297-505 s at load ~95) | 2.7 + 4.2 [5.0 s + 5.5 s] | 0.42 + 0.63 |
| fibcall Dynamatic, 5 periods (sweep38) | 9.1 + 191.9 [10 s + 3 min 17 s] | 2.8 + 5.0 [3.2 s + 6.5 s] | 0.75 (5 x 0.15) |
So per draw, compile included: CVC is 8-11x faster than vvp on the long quadrec judge and 5-25x on the short ones (where
its 9-18 s compile dominates); the generator is 4-4.6x faster than CVC on quadrec (CVC 730 s vs 172 s; draw 2: 849 s vs 185 s) and 6-40x on the short
ones, and its compile is paid once per route instead of per draw. CVC needs gcc + as on the node (it links each simulator).

## 5. Where CVC is NOT an independent judge (read a CVC/generator disagreement with these in mind)
1. **DSP48E1 output timing is vvp's semantics re-implemented, not CVC's.** CVC rejects parameter path delays and its own
   path semantics differ, so cvc_prep.py writes iverilog's module-path rule (vvp/delay.cc) out in Verilog. On DSP timing
   CVC therefore checks the generator against a second implementation of vvp's rule, not against an independent simulator.
2. **Same-picosecond DSP input collisions.** Netlist-shaped DSP unit tests (keep/scripts/dsp_unit_gen2.py, dsp_unit_run.sh):
   with no two input bits changing in the same ps: IDENTICAL (3 of 3); with random times (collisions): 1-29 of 12-20 k
   output events differ (13 seeds). vvp's order there comes from its functor network (deferred .part functors), which the
   generator copies and the emulation does not. horner s2's full run had 1302 such ties and still agreed, but a CVC vs
   generator DIFF on a DSP route must be checked against vvp before it is called a generator bug.
3. **Registered DSP48E1 (Dynamatic's A1/Ac1/B1/Bc1[/P1]; the generator still refuses these).**
   - CVC bug found this stage: reg declaration initializers inside a generate branch are ignored (keep/: t_init test;
     vvp 0 q=05, CVC x until the first write). prims.v's g_reg pipeline (a1r = 0, ...) started x. Fixed in cvc_prep.py
     (dsp_resolve_reg: a registered variant gets g_reg's body in place of the generate). Prep output on every existing
     route unchanged (cmp). Registered unit tests (keep/scripts/dsp_unit_reg.py, 4 configs, 13 tests;
     keep/tables/dspreg_unit.txt): before the fix 13 of 13 DIFFERENT; after it every ZMUX 0 / 1 test (AREG/BREG 1 or 2,
     ACASCREG/BCASCREG, MREG, PREG) IDENTICAL, 10 of 10.
   - Still DIFFERENT: ZMUX=5 registered (3 of 3 seeds; 524-614 of 1309-1507 output lines). Cause traced (keep/tables/
     dspreg_glitch.txt): one PCIN bit change makes vvp's internal g_reg.alu[27] glitch 1->0 in zero time (prims.v's g_reg
     computes r = s + {cy,0} with s = x^y^z and cy = majority: reconvergent, evaluated one functor at a time); vvp's modpath
     turns that zero-width glitch into an output event 1101 ps later and P27 then stays 1 until the next change; CVC
     evaluates without the glitch. This is a property of the model under vvp, not of the circuit. **When the generator
     takes on registered DSPs, it must reproduce vvp's glitches here to match vvp; CVC cannot referee that.** (Possible
     model-side fix, NOT tried: a glitch-free g_reg ALU, e.g. g_comb's single `+` when ALUMODE == 0; that is a cells/gls change.)
4. **Two more CVC 7.00b deviations found this stage, both handled:**
   - `$display("%08h")` of an all-x value prints "x" (vvp: "xxxxxxxx"); partly-x values print alike. Only in failing runs
     (BENCHRES odata). norm_log.py and compare.sh map an all-x token to "x*" on both sides (a normalizer negative shows
     a real value change still differs).
   - `$writememh` leaks the hex digits of the last word it wrote into the NEXT `$sformat`'s result (keep/tables/
     cvc_writememh_leak_bug.v: "xxxxx/tmp/.../out_0_a_1.hex", cannot open). Dynamatic's dyn38_mem.v dumps two slices
     back to back, so CVC's second array dump failed and judge38 called every array wrong. dyn_cmp.sh now adds a
     throw-away `$sformat(fn, "%0d", 0);` after every $readmemh / $writememh in CVC's copy (cvc_writememh_leak_workaround.v).
5. **Other limits** (stage 1 list, unchanged): per-instance generate copies (worked around with variants), `task automatic`
   with event waits (made static), $sdf_annotate at compile time (ifdef'd out of the baked run), parameter specify delays.
   Untested under CVC: RAMB18 PORTB=1 (bd_mem2p: no such netlist on this node; the generator refuses it too) and the
   PS_MON_GEN / PS_BUNDLE monitors (compiled in by cvc_gate.sh if present; never run).

## 6. Recommendation
1. **CVC works as the independent cross-check of the generator on every bench path the committed generator runs** (PS7
   bench: LUT/FF/latch/CARRY4/F7F8/ICBUF with the fid model, RAMB18 port A, combinational DSP48E1, v2 vectors + MEMDUMP,
   the runt monitor, META_SEED; Dynamatic's host bench with and without memories). Whole-run logs, judge38 output and array
   dumps agreed three ways on every run tried here: 30 runs (section 2), 10 of them failing runs (hangs, a wrong result,
   RAMB18 SETUP VIOLATION storms, a DSP-delay fault, metastability seeds that flip the verdict); net traces of 6 windows
   (12.2 M changes) agreed with vvp at every time step but the dump module's last one (section 2c). Exceptions, all
   same-ps order: gen_cover's RAM-clock controls neg2 / neg4 (CVC = vvp as multisets only, 2d) and 30 of 190 primitive
   stimuli (2b; 3 more are x / z semantics where the generator differs too).
2. **Its blind spot is same-picosecond races** (section 2b: 30 of 190 primitive stimuli, all races; section 5: DSP input
   collisions, vvp's zero-width glitches in the registered DSP model). There the order is the simulator's, the generator
   copies vvp's, and CVC cannot referee. Compare logs in order AND as multisets (threeway.sh): a multiset DIFF is content,
   which CVC does referee (it flags the committed generator's 18 + 36 RAMB18 VIOLATION lines on gen_cover's neg4, section
   2d, fixed by gen_prim's patches); an in-order-only DIFF is a same-ps ordering question for vvp.
   On DSP timing CVC is a second implementation of vvp's module-path rule, not an independent opinion.
3. **Use it as a panel, not per draw.** Per draw, compile included, CVC costs 4x (quadrec full) to 40x (small routes) the
   generator; it is 8-25x cheaper than vvp. Suggested panel per generator change: the section-2 runs minus quadrec's full
   judge (CVC ~3 CPU-min in all; the stored vvp / generator logs are the references) plus the section-2b harness (~2 CPU-min),
   with quadrec's full judge (12 CPU-min) at headline refreshes. vvp is then needed only where CVC and the generator differ.
4. **Before any flow uses CVC:** commit keep/scripts/ over research/data/speed/cvc/scripts/ (section 7) and keep
   cvc_check.sh in front of every CVC run (cvc_route_task.sh does). Farm nodes need gcc and as (not checked here).
5. **For registered DSPs (gen_cover's next step):** vvp's output timing there depends on zero-width glitches of prims.v's
   g_reg ALU (section 5.3). The generator will have to copy them to match vvp; a glitch-free model would be a cells/gls
   change (frozen-rules decision for the research agent / owner, with routed-GLS evidence). CVC cannot settle it.

## 7. Files (text only; $SHARED/helpers/cvc/keep/, survives the 05:31 wipe)
- build_cvc.sh (the build recipe), fingerprint/ (BUILD.txt, FINGERPRINT, neg.txt: the three failing checks),
  cvc_bench.patch (stage 1's source diff; cvc_prep.py is now the authority).
- scripts/ -> research/data/speed/cvc/scripts/ if adopted. CHANGED vs the committed copies: cvc_prep.py (RAMB18 + DSP
  variants, localparam inlining, DSP modpath emulation, registered-DSP g_reg fix), cvc_gate.sh (monitors, GATE_MEMEXP,
  GATE_RUNTS; CVC default = the install), compare.sh (all-x normalization). NEW: cvc_check.sh, install_cvc.sh,
  cvc_route_task.sh (farm body: rebuild + vvp + CVC per route; forces a node-local TMPDIR, since yosys-abc hangs with
  TMPDIR on scratch), dyn_cmp.sh (Dynamatic sweep38 under both, memh guard),
  norm_log.py + threeway.sh (three-way, in order and as multisets), vcdcmp.py (net traces, CVC-only undriven wires checked), prim_cvc.py (CVC arm for gen_prim's harness), rung_cmp.sh, dsp_unit_gen*.py /
  dsp_unit_reg.py / dsp_unit_run*.sh (DSP unit tests), mp_model.py / vvp_chain.py / chase.sh / cone_mon.py /
  dsp_perturb.py (debug aids), tw_*.sh (this stage's run scripts, paths under /tmp/bot/speed).
- tables/: threeway.txt (every three-way row), dynneg_ramclock.txt (2d), trace_*.cmp (2c), route_task49_*.txt,
  dspreg_unit.txt, dspreg_glitch.txt, prim_cvc.tsv, prim_race_examples.txt, the three CVC bug repro files.
- Nothing in /tmp/bot/repo was edited; no commit, no push.
