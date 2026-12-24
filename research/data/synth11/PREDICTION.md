# synth11 PREDICTION: open work 11(a), the flags-only synthesis A/B (base vs abc9 vs depth)

Written 2026-12-23T20:03:01Z (date -u in the writing command), before any farm result of these arms; none is filed.
Already seen when writing: the local seed-1 probe on varshift (the plain fixture, unsized lines, npnr_a21 e5015ac1c00ecc25;
HANDOFF.md section 2). Seeds 2-3 of that probe were still building, so they are not used here. The ranges below lean on that
probe, so varshift's row is NOT out of sample.

## Arms (exact commands: HANDOFF.md section 1; knob BD_SYNTH_ARM in cells/hw/build_bench.sh, keep/synth_arm.patch)
- control: the flow as shipped at the filing commit (knob unset). If the filing commit's rule_code / flow_code equal the
  v34.x refresh's, the control is the refresh's own routes of the same (kernel, form, seed) (PROGRAM 4.4: the control is the
  previous flow version's own results). Otherwise a base arm is run in the same request.
- A1 `abc9`: synth_xilinx -abc9's own map_luts (abc9 -W 300, the xc7 box / LUT delay model), still without xilinx_dffopt.
- A2 `depth`: the flow's `abc -luts 2:2,3,6:5,10,20` with one SOP-balancing pass (`if -g`) before the final mapping.

## Preconditions: an arm is NOT judged until all three hold
- P1 the SDF escape fix (keep/sdf_unescape.patch, or npnr's equivalent) is in the judging code. Without it, every cell
  whose nextpnr name contains a backslash loses its prjxray delays. That is 709 LUT sites on varshift abc9 (66 of them in
  the kernel) and 40 harness LUT sites plus 12 CARRY4 on base. The sign-off and the GLS then read those paths as too fast,
  so A1 would be judged optimistic.
- P2 the kernel-window monitor finds its start net on an abc9 netlist. Today cells/gls/ps/gen_kwin_mon.py keys on yosys's
  `$0\req_core` net name, which abc9 does not keep, so kwin = NA on every A1 route.
- P3 one start-test per arm (one (kernel, form, seed)) at the filing commit, with the same result line fields as the control.

## Sample by kind (chosen now; 16 kernels of the 51-kernel suite; one form each, identical in every arm)
The form is the table's current form (research/data/headline38/full_v30/ours.tsv), or the refresh's pick if it differs when
the request is filed. The form is never chosen per arm.
| kind | kernels (form) | why in the sample |
|---|---|---|
| bit-manipulation / variable shift (mapping depth sets the region's line) | varshift (x4), xorshift (x4), crcu8 (u4), bit_count (p8) | where 11's "depth is cycle time" claim is strongest |
| wide arithmetic, 64-bit, carry chains | fold64 (x4), collatz64 (p8) | carry chains are fixed CARRY4; what changes is the LUTs around them |
| control-heavy (branches, merges, small datapath) | branchloop (p8), lfsrfind (x2), xbingcd (x2), binary_search (x2) | the cycle is set by control and latches: little should move |
| memory (RAM ports, bd_mem) | memsum (x2), gather (x2), if_loop_1 (x2) | RAM-bound: little should move |
| DSP multiply / divider | horner (x4), digitdiv (x2) | DSP48 and bdc's divider: the LUT mapping is a small share |
| simple counted loop | countloop (x4) | control-bound, above 1.5x in the table |
Seeds 1-4 per (kernel, form, arm): 64 tasks per arm, 128 for A1 + A2 (+64 if a base arm is needed). That is at most 192 tasks,
under the 240-task limit.

## Measure (as the v34 refresh judges a route, every gate)
Per route: status (PASS = rule CLEAN at both sign-off corners + vertex sims PASS + both controls ok), the kernel-only static
time at the sign-off (the refresh's kwin_smax_ps field), kernel LUTs with delay-line LUTs counted apart, EQUIVALENT,
ANNOTATE_DONE with 0 SDF warnings, kwin_status=ok. Per (kernel, form): r = (mean of the arm's CLEAN seeds) / (mean of the
control's CLEAN seeds). A (kernel, form) with fewer than 3 CLEAN seeds in either arm is "not judged" and is counted as such.

## Predicted (r = arm / control; 80 % ranges)
A1 abc9:
- geomean r over the judged sample: 0.96 (0.92-1.00)
- bit-manipulation: 0.90 (0.84-0.97); varshift x4 alone 0.88 (0.80-0.96)
- wide arithmetic: 0.97 (0.92-1.02)
- control-heavy: 0.98 (0.94-1.02)
- memory: 0.99 (0.96-1.02)
- DSP / divider: 0.98 (0.94-1.02)
- counted loop: 0.99 (0.95-1.03)
- kernel LUTs (delay lines apart): 0.92 (0.85-0.98). The harness shrinks more (varshift: 4081 -> 2814 routed LUTs), but the
  harness is not kernel area.
- CLEAN count: within +-3 of the control's over 64 routes. Every route EQUIVALENT, with 0 SDF warnings (given P1).
A2 depth:
- geomean r 1.01 (0.98-1.05); bit-manipulation 1.02 (0.95-1.10); kernel LUTs 1.08 (1.02-1.20).
Why: on varshift, abc9 costs wide LUTs (MUXF7/F8) at their xc7 delays and adds 300 ps per LUT hop. It drops the base
mapping's MUXF chains: the uxori7 shifter region goes from 5 LUT levels + 10 MUXF to 10 LUT levels + 0 MUXF. Its SLOW_MAX
data peak falls 0.86x; ushli0, ucmpi1 and ucmpi2 fall 0.82-0.83x; uxori11 rises 1.05x and umux11 1.14x. The rule sizes
each line off its region's peak. The cycle is the critical cycle's lines plus control, so the regions that matter carry about
half of varshift's cycle: about 0.9x there, and close to 1.0 where control, RAM or DSP set the cycle. The `if -g` pass makes
the mapping wider and no shallower on varshift (uxori7 6 LUT + 9 MUXF, uxori11 data peak 1.40x).

## Decision rule
- ADOPT an arm (it becomes the flow and the knob comes out) iff ALL of:
  1. geomean r <= 0.97 over the judged sample;
  2. no kind's geomean r > 1.02;
  3. no (kernel, form) whose arm mean lies above the control's slowest seed by more than 3 %;
  4. CLEAN count >= control's - 2 (of 64). Any new NOT-CLEAN class (b: Ix / Q / G / C-return, or c: tool failures) on arm
     routes only is a FINDING. It is fixed in the tool, then the arm is re-run; it is never steered around;
  5. every route EQUIVALENT, ANNOTATE_DONE with 0 SDF warnings, kwin_status=ok, controls ok;
  6. kernel LUTs <= 1.15x control unless r <= 0.95 (owner 18:55, area).
- REJECT iff geomean r >= 1.00, or rule 2 fails with geomean r > 0.97.
- INCONCLUSIVE iff 0.97 < geomean r < 1.00. Then 4 more seeds only on the (kernel, form) whose |mean difference| is under
  half the larger of the two seed ranges (PROGRAM 4.4), and the same thresholds are applied to the 8-seed means.
- If both arms adopt, the one with the smaller geomean r. abc9 with a depth-first script of its own (`&if` options) is 11(b)'s
  work, not this A/B.

## Dynamatic side (fairness, PROGRAM 4.2)
- A1 runs on Dynamatic now, as the "one yosys -abc9 sample for Dynamatic" PROGRAM 4.2 already asks for: the same 16 kernels
  at Dynamatic's form for each, seeds 1-4, npnr_a21, build38.sh with DYN38_ABC9=1
  (research/data/static/patches/build38_abc9.patch), its static period (dyn_sta at the slow corner, sign-off) x cycles.
  Predicted Dynamatic r: 0.95 (0.90-1.00) (the one earlier point, journal 12-23 00:29: 6760 / 7168 ps = 0.943, 1040 / 1184 LUTs).
- If A1 is adopted on ours, the table compares both sides with abc9 (same input). If it is not, both sides run without it,
  and Dynamatic's abc9 figure is reported beside the table as "its best synthesis" (each side takes its own best).
- A2 runs on Dynamatic only if A2 is adopted on ours (the same input on both sides). Otherwise both sides run without it.
  Dynamatic's synth runs synth_xilinx end to end (xilinx_dffopt included). Its depth arm is the same splice as ours, with
  xilinx_dffopt kept (HANDOFF.md section 1).

## Cost (rough)
v34flow's history gives ~3.5 core-h per task at 2 cores, times 1.5-2.5 for the corner sizer: 5-9 core-h per task. 128 tasks
come to ~650-1150 core-h, plus ~64 Dynamatic tasks at ~0.1-0.5 core-h each.

## ADDENDUM 2026-12-23T20:14:11Z (appended; nothing above is changed; still before any farm result)
Seeds 2-3 of the local probe (base and A1, varshift plain, unsized, npnr_a21) arrived after the stamp above. They overturn
the seed-1 reading the "Why" paragraph leans on:
- uxori7 (the shifter region) SLOW_MAX data peak, mean of seeds 1-3: base 13082 ps (12141-13958), A1 13189 (11952-14135):
  1.008, the ranges overlap entirely. Seed 1's 0.856 was placement scatter.
- What does hold across all 3 seeds, with no overlap: the compare regions ucmpi1 0.83 and ucmpi2 0.86 are faster; umux11
  1.15 is slower. Geomean over the 10 datapath regions 0.954; sum of the 10 peaks per route 0.955 (base 68451-71019, A1
  64906-68656, partly overlapping).
- So the A1 lines above are now my upper-confidence case. What I expect instead (both are recorded; the decision rule is
  unchanged): A1 geomean r 0.98 (0.94-1.01); bit-manipulation 0.97 (0.91-1.03); varshift x4 0.98 (0.90-1.05); the other
  kinds as above. Kernel LUTs 0.92 (0.85-0.98), unchanged. A2 unchanged.
