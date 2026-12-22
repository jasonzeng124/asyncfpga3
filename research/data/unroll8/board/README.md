# The x8 form's board item (BOARD-QUEUE item 77): routes, checks, prediction (helper u8board, 2026-12-22)

Why: the x8 unroll form (u8m) was adopted on 2026-12-22 (../README.md "u8m RESULT"); the headline row (0.782) rests on
23 x8 routes, none on silicon. This directory prepares one board run to item 75's standard.

## Routes (research/data/suite/board/u8s1, list ../u8s1_list.txt)
Seed 1 of every kernel where x8 ships at seed 1 (countloop, quadrec, twoloops, varshift, xorshift) and the shipping
seed of the two where it does not (horner s2, iterative_sqrt s2). Each spec is research/data/unroll8/specs/K_sS.spec
with FASM filled: the trimmed fasm md5 that the x8 edge task's own board_rebuild.sh printed at the spec's sdf
(BQ_FASM_REPORT=1, nextpnr a18 8eb763d9512916cd); its measured-band GLS ship run judged the same md5:

| route | sdf | trimmed fasm | first rebuild (edge task) | second rebuild (this helper, tree 07b3c32572) |
|---|---|---|---|---|
| countloop s1 | 7f018892 | 5c183f64 | edge_local/countloop_s1 (2026-12-18, b14fb17c2d) | OK at sdf 7f018892 / trimmed fasm 5c183f64 (fasm CHECKED against the spec), 2819 s, task oom_kill count unchanged |
| quadrec s1 | e24f36e6 | d0e83809 | edge_local/quadrec_s1 (2026-12-19, bfb8fb8748) | to come: the farm checks' rebuilds (FASM checked) |
| twoloops s1 | 74c3cb5c | 1cde5295 | farm/edge_twoloops_s1 (u8edge_u8g task 1) | to come: the farm checks' rebuilds (FASM checked) |
| varshift s1 | e8d7fa2a | 57a96819 | edge_local/varshift_s1 (2026-12-19, a2c0bedce9) | to come: the farm checks' rebuilds (FASM checked) |
| xorshift s1 | c3733279 | a1ab761a | edge_local/xorshift_s1 (2026-12-20, ab2ebfb59a) | to come: the farm checks' rebuilds (FASM checked) |
| horner s2 | 5378bc4f | d6e347d7 | edge_local/horner_s2 (2026-12-21, cc08fab6b0) | to come: the farm checks' rebuilds (FASM checked) |
| iterative_sqrt s2 | 17bf97cb | 380d8151 | farm/edge_iterative_sqrt_s2 (u8edge_u8g task 6) | running here at 20:05 UTC (sizer round 6 after one re-place); result in local/jobs.txt |

Every fixture (../fixtures/K.mlir) has the md5 its u8 task recorded (task.txt "fixture md5").

## Prediction basis: board / measured-band GLS (cal_item73_measband.txt, cal_board_meas.py)
Item 73 (flow v28's 34 seed-1 routes with a tfedge_v28 ship row, ring 0.9248 / 0.9250): board / measured-band GLS of
the same route, summed over its calls, median 0.983, geomean 0.983, range 0.956-1.000; its x4 routes countloop /
twoloops / xorshift s1 0.985 / 0.987 / 0.973. (Item 63's 207 routes, research/data/corner/measband_v16, ring 0.924:
median 0.990, 0.930-1.015.) predicted.tsv = each x8 route's measured-band GLS sum (its edge task's ship run) x 0.983
(0.956-1.000); board_vs_pred.py reads the board's board.log the way board_vs_gls_suite.py does (checked: each route's own
GLS BENCHRES read as a board.log gives board / GLS 1.0000).

## Runts: iterative_sqrt s2
6 of 7 routes: 0 / 0 / 0 pulses under 150 / 500 / 1000 ps in every m50 draw (narrowest 1.76-2.77 ns). iterative_sqrt s2:
17 pulses under 1 ns per draw on 12-13 of 70 mux-class nets, narrowest 1-39 ps, 5-7 x pulses: the select decode of
the 17-input exit mux umux3 (index request before index data; the start-up x of the never-written index latch), the
class traced on iterative_sqrt s4 x8 (JOURNAL 2026-12-22 03:03 / 03:08: FAIL on x, PASS with +META_INIT=0 / =1).

## Pre-board checks
Item 75's three checks (sc_v29s1 / bp_v29s1 / sm_v29s1's tools and points). Here, locally (helper u8board's scheduler,
worktree 07b3c32572, npnr_a18 8eb763d9512916cd, at most 3 cores; files in local/, jobs.txt = the scheduler's log):
- **countloop s1, the three farm drafts' own bodies** (TASK=1, the route's rebuild linked in; the drafts' LOCAL CHECK):
  - sc (17:04-17:23 UTC, 1101 s): slow (x 1.0, lines 0.854) PASS 10/10 on the whole netlist at 24 ns, 432 cycles (gsplit
    12 ns PASS 10/10, 688); fast (x 0.046, lines 0.0) PASS 10/10, 389 cycles; EQUIVALENT; runts 0 / 0 / 0, narrowest
    4171 / 1562 ps.
  - bp (283 s): PASS 10/10 at fast (4605 cycles) and mid (4673), EQUIVALENT, runts 0; held 20, released 19, waited 19,
    late 0, lost 0, reissued 0 at both points (x4 v29: the same counts).
  - sm (585 s): 12 REGION / 77 PLAIN stages; bench PASS 10/10 at max / min / worst. The latch's own conditions hold on
    every stage: least clmin 13098 / 5261 / 6741 ps, least holdmin 2363 / 877 / 1336 ps. REGION-fed stages: open 0 at max
    and min; at worst ulink_n40_folink open 5 times, <= 397 ps (worst runs CARRY4 at 1.0 against lines at 0.21; v29's 35
    routes: 8 stages, <= 380 ps). PLAIN ulink_n47 (br5: a loop-entry operand into the header mux) open at max 3 times,
    <= 501 ps, and at min once, 55 ps; the same stage was open <= 152 ps on v29's x4 countloop s1 (sm_v29s1), which item 75
    accepted. Controls: `either` LATE on 12 / 12 REGION stages at every corner, half-line on 10-11 / 12.
- **iterative_sqrt s2** (the route with runts), done 20:50 UTC (helper u8board's scheduler; local/jobs.txt, local/chk/,
  local/rebuild/; read by the research agent 20:59 UTC):
  - Second rebuild: OK at the spec's SDF 17bf97cb, trimmed fasm 380d8151 = the spec's FASM. It took 10471 s with
    sizer rounds after a re-place, so a farm rebuild of this route needs ~3 h.
  - sc: PASS 12/12 and EQUIVALENT at both corners.
    - fast: runts <150 / 500 / 1000 ps of 5 / 13 / 18, "x 10" on 15 of 1150 nets (all mux-class).
    - slow (x 1.0, lines 0.854, whole netlist): runts 3 / 9 / 10, x 0 on 9 nets.
  - bp: PASS 12/12 and EQUIVALENT at fast and mid (runts 5/13/18 and 4/10/17).
  - sm: 40 REGION / 116 PLAIN stages. At max, min and worst: late>0 on 0 stages and open>0 on 0 stages.
    - least min: 503 / 141 / 113 ps.
    - least clmin: 17739 / 6525 / 9798 ps.
  - So every local check passes on this route as well, and the runt finding stands as it was: pulses on its
    exit-mux select, which the checks tolerate here. What it does on silicon is the open question item 77 asks.
    Not shown: anything about the s4 race beyond the draws already judged.
- The other 5 routes: only by the farm drafts.

## Farm drafts (NOT filed): research/cluster/requests/{sc,bp,sm}_u8s1.sh
sc_v29s1 / bp_v29s1 / sm_v29s1's bodies on ../u8s1_list.txt (task N = line N), FASM checked (BQ_FASM_REPORT dropped),
mem 32G, and a saver that copies each point's verdict to OUT every 5 min (a task stopped at its limit keeps its gsplit
verdicts). Time: sc_v29s1 / bp_v29s1 / sm_v29s1's tasks for the x4 forms of these 7 kernels took 1505-5670 / 1129-3141 / 1045-3275 s.
x8 here: rebuilds 2819 s (countloop, this helper) and 15-135 min (the edge tasks' rebuilds, local, load 40-90);
countloop's checks without the rebuild 1101 / 283 / 585 s; one x8 gsplit judge 1-8 min (countloop, horner,
iterative_sqrt, twoloops), ~20 / ~30 min (varshift, xorshift), 55-130 min (quadrec: glitch storms in its fused add
chain, research/data/speed/vvp/README.md). The whole-netlist rejudge took ~1x gsplit on countloop (~4x on large
kernels, whole_rejudge.sh). So sc 720 (the cap: quadrec's task, rebuild + gsplit + whole, may need 9-11 h and may hit it;
its saver keeps the gsplit verdicts), bp 630 and sm 630 (quadrec ~3.5 h, x3).

## Dry run
dry_run.txt: board_suite.sh BQ_MOCK=1 BQ_SKIP_REBUILD=1 on the 7 specs: 7 / 7 PASS, 83 calls, exit 0; MOCK_CORRUPT=1 on
countloop_s1 + horner_s2: 0 of 2, exit 1.

## Research, 20:08 UTC: committed as a DRAFT. Item 77 is NOT in BOARD-QUEUE.md yet.
- BOARD-QUEUE takes only items that have passed every check possible without the board. Item 77 has passed them on
  countloop s1 only, run locally: corner check PASS 10/10 at slow and fast; back-pressure PASS 10/10, 0 lost; storage
  monitor PASS 10/10.
- The three checks for all 7 routes are requests_NOT_FILED/{sc,bp,sm}_u8s1.sh (7 tasks each, 32G). They are filed
  with the held batch (fofall / divack3 / pm_ab) once gendyn_a2 / v are submitted. bp_u8s1 sorts before gendyn_* and
  would otherwise go ahead of it.
- The item text is board_item77_DRAFT.md. It goes into BOARD-QUEUE.md when all three pass on all 7 routes and
  iterative_sqrt s2's local checks are in.
- Finding to resolve before the board: iterative_sqrt s2 x8 shows ~17 runt pulses (<1 ns) per route draw on its
  loop-exit mux's select decode. That is the class of the iterative_sqrt s4 x8 failure (x at start-up).
- iterative_sqrt s2's second rebuild and its local checks were still running when the helper finished (its scheduler
  pid 3549012). A waiter copies them to $SHARED/helpers/u8board/keep/.
