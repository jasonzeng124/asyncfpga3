# fofall: the fork-output links' fast request fall on in the flow (helper fofall, 2026-12-22 from 11:44 UTC; NOT filed)

**State (2026-12-22 12:0x UTC): census done; PREDICTION written (below) while the three local pilots run (started
11:56-11:58 UTC), before any of their results was read.**

## The change (fofall.patch: bdc/emit.py 19 lines; bdc/test_base_fusion_pin.py 2 lines; new bdc/test_fork_out_fastfall.py)

bdc puts a bd_link on some fork outputs: `ulink_<v>_folink`, from BDC_FORK_OUT_LINK (BDC_AUTO's rule F: a fork output
that feeds its loop steer while a sibling feeds that steer's test) and from BDC_RING_FUSE=2 (a fused region's outputs).
Since flow v13, BDC_AUTO gives every BARE link a fast request fall (rtl/bd_link.v RFAST: the request rises through its
DELAY line and falls one element after the node) wherever the function has no memory port (`BDC_LINK_FASTFALL = not
has_memory(func)`; ffm.patch makes it every function). The fork-output links never got it: BDC_FORK_OUT_FASTFALL (lever
9 of research/data/fifteen, 2026-11-13) stayed an opt-in knob, off in every flow. So a fork-output link on a loop's
cycle pays its line on both edges of its four-phase handshake. Measured on routed GLS: valslow M6 (fibcall u4 s1:
ulink_n66_folink's fall through its 5 elements, 1.9 ns of a 28.2 ns two-iteration cycle) and trace37 (twoloops x4 s1:
the n88 fork-out link falls through its 4-element line, 1.56 ns of loop 1's 15.22 ns main iteration).

The patch: under BDC_AUTO, `FORK_OUT_FASTFALL` follows the function's `BDC_LINK_FASTFALL` (in `_auto_apply`, after
the existing choices; one more stderr line `auto: <func>: fork out fast fall 0|1`). So a fork-output link falls fast
exactly where a bare link does: at a v30 checkout on every function without a memory port, at a v30 + ffm checkout on
every function. **Knob: defaulted on in the flow, not removed.** BDC_FORK_OUT_FASTFALL set explicitly still wins
(as BDC_LINK_FASTFALL does), and without BDC_AUTO nothing changes (byte-identical). Why keep it: a spec made before
(every v30 board / edge spec rebuilds its route at the current checkout from its ENV line, and board_rebuild refuses
any other sdf) keeps its netlist by adding `BDC_FORK_OUT_FASTFALL=0` to its ENV -- checked: the patched bdc with that
variable emits HEAD's text byte for byte on all 129 emitted inputs (census column f0). That matters for every check that
rebuilds v30 routes after this lands (ruleval / racefind / gensuite-style landing checks, the edge's rebuilds).
Why following BDC_LINK_FASTFALL and not "on everywhere": at a v30 checkout the memory functions' links are kept slow
because that fast fall is "not audited" there (emit.py's refusal); a fork-output link is the same bd_link, so it takes
the same rule, and ffm.patch lifts both at once. fofall.patch applies to HEAD and to HEAD + ffm.patch (same hunks).

Tests (in the patch). bdc/test_base_fusion_pin.py pins two AUTO netlists to flow v28's md5 (its subject is the base
fusion's settings); fofall changes both (their functions have fork-output links), so the test now sets
BDC_FORK_OUT_FASTFALL=0, which keeps the pins byte for byte (checked: 2 failed without the line, pass with it).
New bdc/test_fork_out_fastfall.py: twoloops (no memory) gets RFAST on all 10 fork-output links; =0 gives none; fill
(memory ports) follows its bare links (none at v30, all with ffm). Its first test FAILS on HEAD's unpatched emit.py
(negative control run). The body commits all of bdc/ in the task's private worktree and checks the new test file is
there, so a patch without the tests cannot pass as the arm. Whole bdc suite (python3 -m pytest bdc/, 12:17-12:20 UTC):
HEAD 114 passed, 2 skipped; HEAD + fofall.patch 117 passed (the 3 new), 2 skipped (keep/tests/).

Why it is right in principle: RFAST changes only when req_out falls after the node c; the latch enable (c) and the
data hold are unchanged; every acknowledge fall in the library follows the consumer's own node falling after this
request fell, so an earlier fall moves only events that already wait for it (rtl/bd_link.v's RFAST note). The next
token's rise is matched only if the whole line has drained first: cells/verify/tighten.py rule F audits that on every
RFAST line it finds in the routed netlist, fork-output links included (README "Rule F on the pilots" below). No matched
delay is shortened: the request still RISES through the whole line.

## Which kernels change (emission census, 2026-12-22 11:50-12:00 UTC)

keep: census_raw.txt, census.md; script scripts/em_fof.sh (v31prep's em31.sh, four trees + two cross-checks), inputs =
research/data/v31/scan/fxlist.txt (172: cloud/fixtures frontend / _u4 / _p8, validation frontend / _u4 / _p8 / _u8, the
10 memo-rewrite MLIRs of cache_v11.tsv), flow v30's BDC_* env, BDC_AUTO=1 emit.py --no-top, line 1 of kernel.v ignored.
Trees: h = HEAD f3c7be6ebc (v30 + M3), f = h + fofall.patch, m = h + ffm.patch, mf = m + fofall.patch.

- **At HEAD: 66 inputs change; at HEAD + ffm: 116.** 43 are refused by every tree (LSQ etc.), none newly refused or
  emitted; every other input is byte-identical. An input changes iff it has a fork-output link (and, at HEAD, no
  memory port); every changed netlist has RFAST on ALL its fork-output links and nowhere else new.
- Headline (ours_v30.tsv, 38 kernels): **at HEAD 17 kernels** (branchloop, collatz, collatz64, countloop, digitdiv,
  digitsum, fold64, horner, ipow, iterative_division, iterative_sqrt, lfsrfind, quadrec, sqrtsub, twoloops, varshift,
  xorshift: every form they have); **at HEAD + ffm all 38** (+ the 21 memory kernels).
- Validation (ours_val.tsv, 15 kernels with rows): **at HEAD 7** (bit_count, crcu8, fibcall, modul64, prime, usqrt,
  xbingcd; expint too, no row); **at HEAD + ffm all 15** (+ countnegative, crc32buf, edn_fir, if_loop_3, ns_search,
  test_memory_10 / 12 / 18; matrix too, refused row).
- Suite only (no table row): at HEAD brhash, factorial, gcd, isprime, nest3, nested, sum3; + 13 memory ones with ffm.
- The 8 memo-rewrite MLIRs with fork-output links change too (brhash, countloop, horner, nested, quadrec, twoloops,
  varshift, xorshift), so a route built from a proved rewrite changes as well.
- Fork-output links per input: 2-18 at x2 / p8 (twoloops x2 10, collatz64 x2 / p8 3, fibcall x2 7), up to 36 at x4
  (iterative_sqrt u4; twoloops u4 18); census.md has every input's count.
- Cross-checks: f0 (patched bdc, BDC_FORK_OUT_FASTFALL=0) = HEAD on 129 / 129 emitted inputs; hk (HEAD with the old
  knob =1) = HEAD + fofall on every input without a memory port (on the 50 with one it differs, as designed: the old
  knob put RFAST on memory functions' fork-output links too, fofall follows the link fast fall).

## Local pilots and their PREDICTION (written 2026-12-22 11:59-12:01 UTC, snapshot keep/README.md.prediction_1201Z; after the pilots started at 11:56-11:58, before any of their results was read)

fofall_ab.sh (this directory) run as the farm runs it, from a private worktree at f3c7be6ebc + these files committed
locally (71044aeb28 for task 19; 8d815f2738 for 153 / 113: the v2 body and patch, whose emit.py hunks are v1's byte for
byte; the body commits fofall.patch in its own worktree $RUNS/wt_fof, so every lane builds it), fresh RUNS on /tmp, no
build/frontend, FOF_LOCAL_JOBS=1 (worker parallelism only). **One after another** (19, then 153, then 113): the three
started together at 11:56-11:58 measured ~7 cores in their process trees (the flow's overbuild lanes and nextpnr run
beside CA_JOBS / DRAW_JOBS), over the 3-core budget, so 153 and 113 were killed at 12:11-12:12 (their first routes not done,
nothing read) and queued behind 19; nextpnr npnr_a18
8eb763d9512916cd (toolchain.sh ok in each task), bdc fast fall v30 (these three kernels have no memory port, so ffm
does not change their emission: census FFM / HEAD md5s). Tasks 113 (twoloops s1 h fof), 153 (fibcall s1 v fof),
19 (collatz64 s2 h fof, the risk case).

Controls (v30's BUILD figure, as research/data/ffmem/ab_judge.py pins it: the farm task each shipped spec names):
twoloops s1 x4 3666 ns (x4all_b/129, sdf e91d136a; its x2 5592, 10f2dc0c); fibcall s1 u4 2280 (val_build_s1/69,
48b7d9e7; x2 3012, val_build_s1/1, 39f8e22e); collatz64 s2 p8 24462 (local part pred8c128 task 10, 6cb6f116; its x2
under v29 / v30's identical x2 emission 29760, tripcut_a/14, f3fbe879). One seed each: a pilot, not the A/B.

| task | correctness | shipped form | lat_call_sum_ns ratio to v30 (range) | why |
|---|---|---|---|---|
| twoloops s1 | PASS 4/4, EQUIVALENT, rule clean | x4 (as v30) | **0.97 (0.92-1.03)** | trace37: RFAST takes ~1.0-1.2 ns of the n88 fall off each loop-1 main iteration (15.2 ns): -55 ns of 2761 ns kernel window, ~-1.5 % of the bench figure; loop 2's ring has no line fall; 18 folinks in the u4 netlist move the route (new placement: +-3 % scatter) |
| fibcall s1 | PASS 4/4, EQUIVALENT, rule clean | u4 (as v30) | **0.97 (0.90-1.03)** | valslow: ~1.4 ns of each 28.2 ns two-iteration cycle (n66's 5-element fall); the loop is ~2/3 of the window and the window ~70 % of the bench figure, which rounds each of 13 calls up to 12 ns |
| collatz64 s2 | PASS 4/4, EQUIVALENT, rule clean | p8 (as v30) | **0.99 (0.93-1.05)** | 3 fork-output links (the exit steers' select links, 1-4 elements on every lap-cut route); at most ~1 ns of a ~42 ns trip |

Runaway (task 2's question), predicted for all three: **no runaway** -- in sizes_final.vh of every route built, every
`_RLINK` <= 4 elements and every `_FOLINK` <= 10, and the in-place sizer's round 1 adds < 100 elements (tripfuse arm B
collatz64 s2: rlink 402, P 218 ns; v30's 186 readable routes: rlink 2, folink <= 6). P of the shipped route within
0.9-1.1 of v30's (twoloops 14674, collatz64 42364; fibcall's is NA in v30's record).

Rule F (task 4), predicted: every new RFAST fork-output link appears in the routes' tighten logs as a rule F row, with
a positive margin at the guardband (drain before the next rise); no NOT CLEAN route.

## The runaway (tripfuse arm B, collatz64 s2): why, and whether it can recur on v30's form

**Why the sizer grew ucontrol_merge0_rlink (from the record; arm B's own logs were in /tmp/bot/wt_tb and are gone):**
- Arm B = tripfuse arm A (trip fusion, flow v28, BEFORE the lap cut) + BDC_FORK_OUT_FASTFALL=1. Its collatz64 s2 route
  shipped PASS 4/4, EQUIVALENT, rule clean with ucontrol_merge0_rlink at 402 elements (804 traversed per cycle, P 217.9
  ns, 4.7x v27; JOURNAL 12-12 21:22, research/data/tripfuse/README.md "Arm B result").
- The same shape was diagnosed on arm A's sqrtsub s1 (tripfuse_a/121, rebuilt byte for byte, sdf 5c044b31; JOURNAL
  12-12 22:00 / 23:34 / 23:57, README "The runaway pad" / "Arm C result"): in the in-place sizer's round 1, rule E rows
  at the trip's exit steers (ucond_br7..9, select = the loop test's fork-output link n77) each had ONE candidate line on
  their request side, the control merge's result link (BDC_MERGE_RES_LINK: no RFAST, it is neither a bare link nor a
  fork-output link). corner_audit's pad_target pads the row's attributed line with rule E's slope floored at its nominal
  0.97, while credit() counts the observed slope (0.151 there: ~13 ps per element), so round 1 added 333 elements
  (rlink 2 -> 205). CA_PAD_SLOPE (arm C) was a no-op: one candidate per row. Audit T262 then showed those exit-steer
  rows are LAPS (a request walk out through a steer's select -> output arc, round its acknowledge, a link's controller
  and line, back into the join), not races: the route with the lap pads collapsed passes GLS at 5 corners.
- What arm B added: in arm A the trip's line sat on the fork-output links themselves (collatz: ulink_n94_folink 73
  elements, its loop the critical cycle). RFAST made their fall one element, so every lap walk through those links'
  fall got ~70 elements (~18 ns) shorter; the lap rows went short by that much and the one line they could pad was the
  rlink: 402 elements on collatz64 s2 (collatz s1: 61 elements, P 41.0 ns).

**Why that mechanism is gone on v30's form (MEASURED on routes, not argued only):**
- Since flow v29 the lap cut is the rule (cells/verify/skew.py GATE_LAPS_OFF = True: no request walk through the
  checked bd_steer nor through ANY bd_steer's select -> output arc; audit T263: SOUND for every bd_steer). It removes
  exactly those rows. Same kernels, arm + cut (tripcut_a, farm, sizes_final.vh / sizer_0.txt): sqrtsub s1 rlink 2,
  round 1 adds 9 (was 205 / 333), P 23.6 ns (was 115.8); collatz64 s1-4 rlink 2, folinks 1-4, round 1 adds 0-14.
- On v30's shipped routes (keep/maxline_v30.tsv, scripts/maxline.py: the 186 routes whose farm task the shipped spec
  names; 27 p8 / rerun routes were built in local parts whose final sizes are not archived -- their P / latency are
  normal, 26-56 ns): **every _RLINK is 2 elements, every _FOLINK <= 6**. The only line >= 100 elements on any of them is
  if_loop_3's umux3 (423-472, a data mux line; ffm / divack's subject), not the shape.
- So on v30's form RFAST can shorten a walk through a fork-output link's fall by at most ~5 elements (~1.5 ns), not
  ~70: the folinks are 1-6 elements because the rows that bind them now are the exit steers' real race at the select
  link's C node (e.g. twoloops s1, x4all_b/129: n74 / n113 / n173 folinks "bound by E ucond_brN", 2-5 elements).

**Can it happen with fofall on v30's form? Not excluded by construction; low risk; screened.** The sizer is unchanged
(brief: do not change it), so the weak-slope padding is still there. A runaway would need a row that (i) walks through a
fork-output link's FALL and then a rise (a lap), (ii) at a gate the cut does not cover (bd_mux / bdc_muxN select arcs
are NOT cut: the audit said a mux needs its own argument; or rule A / A'j / H walks), and (iii) has one weakly coupled
candidate line. Nothing in v30's 186 routes shows such a row binding a line (no long rlink, no long folink), and with
fofall the shortening any such lap can see is ~1.5 ns. Evidence for fofall itself: the risk-case pilot (collatz64 s2,
task 19) below, and in the A/B a runaway screen on every arm route (README "The A/B": a route whose longest link line is
over 50 elements and over 3x its ctl's, or whose P is over 1.5x its ctl's, is reported as a RUNAWAY and fails the
decision rule even if it is PASS / EQUIVALENT / rule clean -- the arm B route was all three).

## The A/B (prepared, NOT filed): fofall_ab.sh (body), tasks.txt, fof_judge.py, requests fofall_a1 / a2 / b1 / b2

- **Kernels, chosen from the census before any arm result: every kernel of the two tables whose emission changes** --
  all 53 (38 headline + 15 validation; every one has fork-output links). tasks.txt, seeds 1-4, each (kernel, seed) as
  a fof line followed by its ctl line:
  - **part A, lines 1-192** (24 kernels, no memory port; fofall changes them at a v30 checkout and at v30 + ffm alike):
    branchloop, collatz, collatz64, countloop, digitdiv, digitsum, fold64, horner, ipow, iterative_division,
    iterative_sqrt, lfsrfind, quadrec, sqrtsub, twoloops, varshift, xorshift (h); bit_count, crcu8, fibcall, modul64,
    prime, usqrt, xbingcd (v);
  - **part B, lines 193-424** (29 kernels with a memory port; fofall changes them only once ffm.patch is in the
    checkout, since it follows the link fast fall; the body refuses them at a v30 checkout): binary_search, dot2, fill,
    fir, gather, if_convert, if_loop_1, if_loop_2, iir, image_resize, loop_path, memsum, mul_example, nested_loop,
    share_test_1, share_test_2, single_loop, sumi3_mem, vector_rescale, video_filter, while_loop_3 (h); countnegative,
    crc32buf, edn_fir, if_loop_3, ns_search, test_memory_10, test_memory_12, test_memory_18 (v).
- **Arm fof:** the checkout's per-kernel step (suite_x4.sh, every form, the faster PASSING one ships) with fofall.patch
  COMMITTED in a private worktree of the task; **ctl:** the same checkout as it is. The ratio is fof / ctl of the same
  (kernel, seed) in the same request: HEAD has M3 and will likely have ffm (which moves every memory kernel by itself),
  so v30's records would credit other changes to fofall; they stay a secondary reference (fof_judge.py --ref).
- **The shipped form:** each task ships what the flow's step ships (lat_call_sum_ns at ship, PASS / EQUIVALENT / rule);
  no edge rung here.
- **Judge:** fof_judge.py (reads every part's results): per pair status / draws / bits / rule, form, the ratio, P ratio,
  and the **RUNAWAY screen** -- the longest link / mux line of each route's sizes_final.vh: a fof route whose longest
  line is > 50 elements and > 3x its ctl's, or whose P is > 1.5x its ctl's. Negative control (keep/judge_negctl.txt):
  tripfuse_a/121 (sqrtsub s1, arm A's runaway, rule clean PASS 4/4) against tripcut_a/121 is flagged RUNAWAY (rlink 205
  vs 5, P 4.9x); an identical pair is ok.
- **Decision rule (fixed now):** adopted if (1) no (kernel, seed) loses PASS, EQUIVALENT or a clean rule against its
  ctl, (2) no kernel's 4-seed geomean ratio is above 1.03, (3) no RUNAWAY. A gain is not required (owner 02:00: a
  change right in principle -- a handshake no longer paying its line twice -- with no clear regression).
- **PREDICTION (2026-12-22 12:07 UTC, snapshot keep/README.md.prediction_ab_1207Z, before any arm result):** part A per kernel 0.98 (0.95-1.02), the counted
  loops whose test fork-out link is on the ring the lowest (twoloops 0.97, fibcall 0.97, countloop / horner / fold64
  ~0.98); p8 / trip-fused while-loops (collatz, collatz64, sqrtsub, ipow, iterative_division) 0.99-1.00; part B (with
  ffm) 0.99 (0.97-1.02): their cycles run through rises and the ports (ffm_ab2's lesson); no kernel above 1.03; no
  PASS / EQUIVALENT / clean lost; no RUNAWAY. Geomean over the 53: 0.985-0.99.
- **Farm cost** (research/data/fofall/farm_time.txt: per kernel the longest farm run of the same step at v29 / v30 /
  ffm_ab2, p8-local kernels at 2x their x2 run; an UPPER bound, every task at its kernel's longest):

| request | lines (array) | tasks x cores | time= | task-hours (upper) | core-hours (upper) | when |
|---|---|---|---|---|---|---|
| fofall_a1 | 16 kernels, step <= 2 h | 128 x 2 | 360 | 151 | 303 | any checkout |
| fofall_a2 | countloop, digitdiv, fold64, horner, prime, quadrec, twoloops, varshift | 64 x 2 | 720 | 269 | 538 | any checkout |
| fofall_b1 | 19 memory kernels, step <= 2 h | 152 x 2 | 360 | 167 | 334 | only after ffm lands |
| fofall_b2 | countnegative, crc32buf, edn_fir, fir, if_loop_3, nested_loop, ns_search, share_test_1 / 2, video_filter | 80 x 2 | 720 | 291 | 581 | only after ffm lands |
| **all** | 424 | **424 x 2 = 848 cores at once** | | **~880** | **~1760** | |

  Wall: the longest single tasks are varshift (~5.8 h), edn_fir (~8.3 h, x2 + u4), fold64 / prime / ns_search (~5 h).
  Cheaper, if the owner's 02:00 "sample by kind" applies: part B on ffm_ab2's 17-kernel sample (136 tasks, ~271
  task-h upper) instead of all 29 (232, ~458); or part A's ctl on seed 1 only (as ffm_ab2: v30's records are part A's
  control where the ctl reproduces them, since neither M3 nor ffm changes a kernel without a memory port: census) --
  saves 72 tasks. Neither is the design asked for (same-checkout ctl, 4 seeds, all changed kernels).

## Pilot results (measured 12:46-15:50 UTC, after the PREDICTION above; one seed each: a pilot, not the A/B)

State at 15:50 UTC: PENDING rows are still running (t19's last p8 draws ~16:30; fibcall u4; twoloops after t19).
scripts/queue4.sh finishes them and writes pilots/report.txt (pilot_report.py); fill the PENDING cells from it.

Schedule as run: t19 alone 12:12-14:11; then its p8 bench draws ran one at a time at ~1 core (~35 min each under the
node's load), so fibcall (153) started at 14:11 beside it, pinned to two CPUs with taskset (scripts/queue4.sh); twoloops
(113) waits for t19, pinned to one CPU while fibcall runs and to three after. taskset changes scheduling only (the flow
passes nextpnr no thread count); not checked against an unpinned run. nextpnr npnr_a18 8eb763d9512916cd (toolchain.sh
ok in each task's toolchain.txt). Every netlist built: RFAST(1) on every fork-output link (collatz64 3/3 in all five
routes, x2 and p8; fibcall 7/7 in all three x2 routes).

| task | form | status | P ps (v30) | lat_call_sum_ns (v30) | ratio | in-place sizer round 1 | _RLINK | _FOLINK | longest line |
|---|---|---|---|---|---|---|---|---|---|
| 19 collatz64 s2 | x2 | PASS 4/4, EQUIVALENT, rule clean, sdf 3d553f24 | 26699 (26439) | 30114 (29760, tripcut_a/14) | 1.012 | added 3, removed 219 | 2 | n96 3, n97 1, n100 2 | umux1 6 |
| 19 collatz64 s2 | p8 (shipped) | route EQUIVALENT ffmux-clean, 579bccb6; bench draws 1-2 PASS 18/18 EQUIVALENT, draws 3-4 PENDING at 15:50 | 42235 (42364) | PENDING (24462, pred8c128/10) | P 0.997 | added 25, removed 355 | 2 | n180 3, n181 1, n184 4 | umux0 6 |
| 153 fibcall s1 | x2 | PASS 4/4, EQUIVALENT, rule clean, sdf 53da998e | 13830 (16084) | 2742 (3012, val_build_s1/1) | 0.910 (P 0.860) | added 24, removed 233 | 2 | 7 links, 1-3 each | 5 |
| 153 fibcall s1 | u4 (shipped) | PENDING | | (2280, val_build_s1/69) | | | | | |
| 113 twoloops s1 | x2 / x4 (shipped) | PENDING (starts after t19) | (14674) | (5592 / 3666, x4all_b/129) | | | | | |

**Runaway (task 2): none on any route built.** Every _RLINK 2 elements, every _FOLINK 1-4, round 1 of the in-place
sizer adds 3-25 elements (tripfuse arm B collatz64 s2: rlink 402, P 217.9 ns; arm A sqrtsub s1: round 1 added 333); the longest line on any route is a
mux line of 6. collatz64 s2 is the arm-B kernel and seed: the risk case built on both x2 and p8 with no runaway.

## Rule F on the pilots (task 4: every new RFAST fork-output link drains before its next rise, with the guardband)

Source: each route's corner-audit tighten.log (rule_0.20 / rule_0.31, the soak SDFs the flow gates on; it prints the
violations, the three smallest margins and the count) and scripts/fcheck.py (tighten.py's audit_fastfall on the same
SDF, every row, with corner_audit's guard max(0.03 t, 50 ps) AND tighten's own max(0.2 t, 200 ps)); post.sh runs fcheck
on every route of every pilot into pilots/tN/runs_text/fcheck_*.txt. A one-element folink (one LUT1, no side tap) has
no rule F row: there is no stage to flush, its fall is the slow line's.

| route (band) | fast-fall lines | folink rows: links, flushed / reusable ps -> margin (corner-audit guard) / (tighten guard) | worst row of any line |
|---|---|---|---|
| collatz64 x2 su_0, t1, t2 (0.20 and 0.31) | 8 | n96 3 links 634 / 2088 -> 1404 / 1254; n100 2 links 606 / 2752 -> 2096 / 1946; n97 1 link: no row | 1270 (ucontrol_merge0) |
| collatz64 p8 0 (0.20) | 9 | n180 3 links 678 / 2165 -> 1437 / 1287; n184 4 links 497 / 2452 -> 1905 / 1755; n181 1 link: no row | 1120 (ucontrol_merge1) |
| collatz64 p8 0 (0.31) | 9 | n180 1655 / 1505; n184 2212 / 2062 | 1234 |
| collatz64 p8 t1 (both) | 9 | identical to p8 0 (tighten.log) | 1120 / 1234 |
| fibcall x2 su_0, t1, t2 (0.20) | 23 | n59__0 3 links 483 / 1783 -> 1250 / 1100 (the route's worst F row); the other three 3-element folinks >= 1250; n17__1, n51__0, n60 1 link: no row | 1250 |
| fibcall x2 su_0, t1, t2 (0.31) | 23 | n59__0 1444; all >= 1401 | 1401 (usubi0) |

No violation on any route; every fork-output link's worst margin is >= 1100 ps after the larger (tighten) guard, so
it drains a fall more than 1 ns before the next rise can arrive. Not shown: the shipped u4 / x4 routes of fibcall and
twoloops (PENDING at the time of writing; post.sh writes their rows) and any corner outside the two soak bands.

## Re-cut for flow v32 (helper heldab, written 2026-12-23T02:29Z, BEFORE any arm result; nothing filed)

**Why.** Research's start-test at f4539ec726 gave `status=FLOW-FAILED (not flow v30's code)` within 2 s (fofall_a1 task 19):
the body checked flow v30's code, and the x8 landing changed suite_x4.sh's forms loop to `u4:x4 u8:x8 p8:p8`. The A/B now
runs at the CURRENT flow, and the control arm is that flow as it is.

**Code check (the flow the control arm runs).** Flow v32 = v30 + the x8 form + M3 + ADOPTED (ifconv, storeonly), on
nextpnr npnr_a21. The body sources research/data/v32/v32_code.sh, as v32_build.sh does:
- `v32_tc`: TC = $SHARED/research_tc/npnr_a21, sha e5015ac1c00ecc25, a21's legaliser literal, the sizer, the in-process
  re-place, and toolchain.sh with BD_NPNR_REQUIRE=a21 into toolchain.txt (the variable stays exported, so every toolchain.sh
  inside the step asks for a21 too);
- `v32_check`: v30's code outside the candidates, the x8 forms loop and fixtures, and every emit / fixture / grep line of
  research/data/v32/fingerprints.txt. It checks by emission, so it fails on any bdc change that fingerprints.txt does not
  name. It also fails once ffm lands, because v32 has no ffm. Part B (memory kernels, needs ffm) therefore needs another re-cut
  for the flow that carries ffm, and stays unfiled.
- Neither check can pass on a v30 or v31 checkout. Neither is weaker than the v30 grep it replaces.

**Forms: x8 is IN, as tasks of its own.** Flow v32's step tries x8 after x4, and ships it on 23 (kernel, seed) of 7
part-A kernels (headline38/u8m_rule.txt: countloop, horner s2/s4, iterative_sqrt s2, quadrec, twoloops, varshift,
xorshift). fofall changes the x8 netlist of every part-A kernel with an x8 fixture except crcu8. Emission census at
04d5981408, v32_emit's environment, em8_v32.txt (this directory): countloop, fold64, horner, iterative_sqrt (72 fork-output links), lfsrfind,
quadrec, twoloops, varshift, xorshift, fibcall and usqrt all go from 0 to all-RFAST fork-output links; crcu8 has none, and its
md5 4a520dfc is the same in both trees. The countloop x8 control emits 53ee1021, which is fingerprints.txt's u8m netlist.
x2 + x4 + x8 does not fit one 720-min task (suite_x4.sh's header; u8_v30: x8 alone ran 2-10 h, and 5 of 16 tasks hit TIMEOUT
at 720), so:
- the existing lines 1-424 are form `main`: suite_x4.sh with the x8 fixture removed from the task's own checkout
  (x2, then x4 / p8);
- new lines 425-512 are form `u8`: the x8 form alone (suite_one.sh SUITE_TAG=u8 on the x8 fixture, as suite_x4.sh runs
  it). They cover the 10 changed kernels above less fold64, plus crcu8. crcu8's x8 is the same netlist in both arms, but
  its shipped form depends on the main lines, which fofall does change.
- **fold64 x8 is left out.** The flow's step has never produced a fold64 x8 result inside the 720-min cap (u8_v30: 3
  seeds TIMEOUT, 1 FLOW-FAILED at 6 h), and v32 ships fold64 at x4 for that reason.
- fof_judge.py assembles each arm's shipped line by suite_x4.sh's rule from the per-form lines. x8 is tried after x4, only
  after a PASSING x2 route with rw=none. It replaces the best so far only if it PASSES, is rule-clean where that one is, and
  has a smaller lat_call_sum_ns: that is the flow's ship rule, and it is unchanged. x8 is form-matched: if either arm's x8
  task gave no line (TIMEOUT, not run), x8 is left out of both arms of that (kernel, seed), and the row says so.

| request | lines | tasks x cores | mem | time= | why the time | core-h (upper / history) |
|---|---|---|---|---|---|---|
| fofall_a1 | 1-24,41-48,65-96,105-112,129-168,177-192 (main) | 128 x 2 | 16G | 360 | as before: 3x farm_time.txt (x8 not in these tasks) | 303 upper |
| fofall_a2 | 25-40,49-64,97-104,113-128,169-176 (main) | 64 x 2 | 16G | 720 | as before | 538 upper |
| fofall_a8 | 425-496 (x8: countloop horner iterative_sqrt lfsrfind twoloops xorshift crcu8 fibcall usqrt) | 72 x 2 | 32G | 720 (cap) | x8 alone at 2 cores: 35 min (lfsrfind) to 415 min (twoloops s2, u8b_v30); 3x is over the cap | 1728 upper / ~450 at history |
| fofall_a8l | 497-512 (x8: quadrec, varshift) | 16 x 2 | 48G | 720 (cap) | varshift 342-596 min, quadrec 451 min / TIMEOUT 2 of 4 and OOM at 32G once (u8_v30): EXPECT quadrec TIMEOUTs | 384 upper |

The compiled simulator does not shorten x8 tasks much: corner_audit's rule took 71 % of an x8 task's wall time
(u8_v30/8 phases.txt), the GLS 19 %. Main tasks of xbingcd now also try its new p8 form (ifconv adopted). That is still
inside a1's 360 min (x2 57 min).

**Judge: the kernel window at ship (PROGRAM 4.1, owner 12-22 22:34).** fof_judge.py's ratio is kwin= (ps) of the shipped
line, fof / ctl. A pair where either side has no usable kwin (absent or kwin=NA(...)) is **NA**: never 0, and never the
bench figure in its place (the old judge fell back to the bench figure on both sides). lat_call_sum_ns stays as a
labelled column ("bench ratio (label only)") and decides nothing. Negative controls are in judge_negctl_v32.txt (this directory):
- tripfuse_a/121 against tripcut_a/121 is still flagged RUNAWAY, and only that pair;
- 4 synthetic pairs at kwin 1.05 with a bench ratio of 0.99 fail test (2);
- the x8 assembly cases.

**PREDICTION and decision rule, restated for the kernel window (dated above, before any result).** The committed
PREDICTION (12:07Z) and decision rule were written on lat_call_sum_ns at ship. They are KEPT AS COMMITTED and now read
kwin= at ship:
- (1) no (kernel, seed) loses PASS, EQUIVALENT or a clean rule against its ctl: unchanged;
- (2) no kernel's 4-seed geomean ratio above 1.03: the same threshold, on the kwin geomean. A kernel with fewer than 4
  kwin pairs is UNDECIDED for (2) until its NA pairs are rerun, and is not counted as a pass;
- (3) no RUNAWAY: unchanged.

How the figure moves: the kernel window leaves out the bench's per call handshake (36 ns) and the 12 ns round-up.
- A change that takes the same time off each call therefore gives a ratio farther from 1 on kwin than on the bench figure,
  by about bench / kwin. Example, twoloops x4: -55 ns of a 2761 ns window is 0.980 on kwin, about 0.985 on the bench figure.
- So the committed ranges (part A 0.98 (0.95-1.02), etc.) read as kwin ranges about that much wider on the gain side.
- The threshold 1.03 is NOT widened: on kwin it is a slightly stricter test of a regression.
- The x8 forms carry no prediction of their own (the 12:07Z prediction was written before x8 existed in the flow). Their
  form-matched x8 ratios are reported beside the decision, and only the shipped line enters it.
