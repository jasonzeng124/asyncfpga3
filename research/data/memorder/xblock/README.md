# BDC_MEM_XBLOCK: one program-order token per controller across blocks (opt-in prototype, 2026-12-07)

Knob in `bdc/emit.py` (`mem_xblock_rewrite`, `xblock_ring_check`; see the comment at `MEM_XBLOCK`). Unset, nothing
in it runs. Built by a helper agent and reviewed by the research agent, who re-ran the byte-identity check.

## What it is for
bdc used to refuse a memory controller whose Dynamatic `deps` name two of its accessors in different basic blocks
(`_check_deps_on_chain`: "a token across blocks pairs executions that need not alternate"; binary_search deadlocked).
With the knob, the controller gets one token that follows the control flow:
- it enters with a copy of start;
- at each block's entry, a mux on the block's control_merge index picks the predecessor it came from;
- inside the block it passes through that controller's stations in program order (each station's `c`);
- at the block's exit, a steer on the block's branch condition sends it on;
- in the exit block it joins ctrlEnd.

The token's channels are ordinary graph edges, so link_sites, ring_depths and token_floor place storage on them.
`xblock_ring_check` refuses an emission whose token cycle has fewer than RING_MIN_STAGES stages.

None of the suite's kernels, as Dynamatic emits them, has such a controller. The cases come from the 39 force-mc LSQ
tests (`research/tools/suite/dyn_forcemc.sh`): HEAD emits 12 of them and refuses 27. With the knob, those 12 come out
byte-identical, 24 newly emit, and 3 are still refused:
- gaussian: a store plus a result that no call bounds;
- test_memory_4: a store chained before a load on an arbitrated port;
- trisolv: a 2^20-word memref, which bd_mem cannot hold.

## Byte-identity with the knob unset
Inputs: 111 `cloud/fixtures/frontend` kernels plus the 39 force-mc tests. Each input was emitted in two modes:
- plain;
- flow v22: `bdc/auto.py`, then the flow's ten `BDC_` switches.

Each emit was compared against `git archive HEAD bdc` (bdc as of 93885e7c9b). Over 300 comparisons: 160 identical emits,
140 refused by both, 0 differ. See `ident_review.txt` (the review's run) and `ident_helper.txt` (the helper's own
run, which agrees).

## memtb runs on the 24 newly emitted tests
memtb checks against values computed by compiling each test's C. The vectors (`vec/`, made by `tools/vecs.sh`) fill
written arrays with values the kernel does not write, so a missed store shows. Each run is one `results.txt` line.
Arms are set in `tools/run1.sh` and `tools/flow1.sh`. Modes:
- plain;
- slow: `--ram-slow 40`;
- vslow: `--ram-slow 200`;
- sl: `--ram-slow 40 --store-late`;
- jN: `--jitter N:30`.

| arm | what | runs | PASS | FAIL | no verdict |
|---|---|---|---|---|---|
| X | knob | 143 | 143 | 0 | 0 |
| XD | knob, no per-block store join, 8 link stages decoupling control from the token | 133 | 133 | 0 | 0 |
| XD32 | as XD with 32 stages | 84 | 84 | 0 | 0 |
| F | knob after auto.py with the flow's BDC_ switches, but WITHOUT BDC_AUTO=1 (not the flow's exact form: see below) | 77 | 77 | 0 | 0 |
| NEGJ | **the negative control as briefed**: each block's first access takes no token; joins kept | 58 | 58 | 0 | 0 |
| NEG | NEGJ without the per-block store join | 62 | 60 | 2 (polyn_mult) | 0 |
| NEGD | NEG + 8 decoupling stages | 129 | 116 | 11 (insertion_sort, polyn_mult, test_memory_8) | 2 (killed: kmp, threshold vslow) |
| NEGD32 | NEG + 32 stages | 84 | 74 | 10 (test_memory_8, test_memory_11) | 0 |

The per-kernel breakdown is in `table.md` (`python3 research/data/memorder/xblock/tools/table.py`).

## The flow's exact form (BDC_AUTO=1): two fixes, 2026-12-07 evening
suite_one.sh emits with `BDC_AUTO=1` (rule M's merge out/res links on loop-header merges, rule F, BDC_RING_COUNT_OLINKS,
BDC_RING_FUSE=2, BDC_CONST_DATA), which the F arm above did not set. The xblock_cov request's local pre-filing check
found it (insertion_sort s1: DOES-NOT-COMPILE). `tools/fa.sh` runs the exact form: auto.py, then emit with BDC_AUTO=1 and
the flow's switches.
1. **The ring check under-counted.** Under BDC_RING_COUNT_OLINKS, ring_depths counts rule M's merge links as storage.
   xblock_ring_check did not, so it refused 23 of the 24 tests. Fix: the same accounting in the check.
2. **Then 8 of the 24 deadlocked at their first trip** (arm FA0 in results.txt, 5 / 5 modes each): kmp, wrap_if,
   nested_conditionals_1 / 2, test_memory_13 / 14 / 15 / 16. The other 16 passed every mode, cnn plain included.
   - The cause (the helper's diagnosis, kmp_deadlock_stuck.txt): a station acknowledges its operands, the token among
     them, only when its completion is acknowledged, and a store's completion also feeds its block's store join, which
     the block's branch and the loop's back edge wait on. With no storage on the token's way into a station, its hold
     reaches back through every token mux and steer to the token's source. Two paths from one fork then meet at the
     two inputs of a loop header's control_merge with no storage on either.
   - kmp's cycle: fork0 -> store0's operands -> its completion -> bb1 mux -> steer -> bb4 mux -> store5 ->
     stdone_join_bb4 -> cond_br23 -> control_merge0's back edge, against fork0 -> br4 -> its entry.
   - Without rule M, ring_depths had happened to put a link on that back edge. With rule M's links counted as the
     control ring's storage, it drops that link (on all 8 kernels, exactly one link on the back edge into
     control_merge0). Neither the ring rule (simple cycles) nor token_floor (a merge's inputs are not a join) sees this
     kind of cycle.
   - Fix: a link on the channel by which the token reaches each station's `c` and the end join (Emitter.__init__,
     xblock only), sized by ring_depths as usual. This adds storage, not order: a station still starts only on a token,
     and the token is made only when the previous access is done.

With both fixes (results_fix.txt, the last line per run; F arm = FA):

| arm | runs (final) | PASS | FAIL |
|---|---|---|---|
| FA: the flow's exact form, plain / slow / sl / j1 / j2 | 89 | 89 | 0 |
| X (no BDC_AUTO), rerun on the fixed code | 58 | 58 | 0 |
| NEGJ (the briefed control) | 55 | 55 | 0 |
| FAXD (exact form + NOJOIN + DECOUPLE=8) | 4 | 4 | 0 |
| FANEGD (its negative control) | 4 | 0 | 4 (test_memory_8 slow / j1 / j2, polyn_mult plain) |
| NEG (no BDC_AUTO) | 2 | 0 | 2 (polyn_mult plain / slow) |

- The 22 FA `sl` runs: 0 stores landed after their call returned.
- cnn's FA run on the fixed code had not finished when this was written.
- NEGD / NEGD32 / XD emissions are byte-identical before and after the fix on the 6 kernels checked: DECOUPLE already
  links every token channel, so the earlier negative-control results stand.
- Byte-identity with the knob unset, on the fixed code against 782c22b0b9's bdc: 150 inputs x {plain, the exact
  form}, 160 identical emits, 140 refused by both, 0 differ (ident_fix_review.txt; the helper's run agrees,
  ident_fix_helper.txt).
- Not established: a proof that links on the token's inputs suffice in general. No check detects the class of cycle
  above (a fork reaching both inputs of one merge through a station's hold).

## What this shows
- With the knob (and both fixes), all 24 tests compute what their C computes under every arm and mode tried. That
  includes the flow's exact emit form, slow RAM, late stores and jitter. The 437 runs of the first table were on
  782c22b0b9's code without BDC_AUTO; that code deadlocked 8 of the 24 in the exact form (FA0).
- The knob changes nothing when unset.
- In the arms that remove bdc's other ordering (XD vs NEGD / NEGD32), the token alone carries the order on 4 kernels
  (insertion_sort, polyn_mult, test_memory_8, test_memory_11): there, removing the token fails and keeping it passes.

## What this does not show
- **The briefed negative control cannot fail in this harness.** With the per-block store join and the station `hold`
  in place, a block's first access is already ordered behind the previous block's accesses: a station acks its
  operands only when its access has landed, so the control and the value rings wait on it. On these tests the token
  is redundant with that existing ordering. The control fails only once that ordering is also taken away. Even then,
  the NEG arms pass on every other kernel, so those kernels' runs cannot tell token from no token.
- No route, no GLS, no timing. These are zero-wire-delay RTL runs. Not one of the 24 tests has been routed with the knob.
- No speed claim. The suite kernels never reach this code. The 24 tests are forced-LSQ variants, used for coverage.
- Without NOJOIN (the X arm), the token is added on top of the joins. Whether it costs cycle time is not measured.

## Routed: xblock_cov (FILED 2026-12-07), the flow (v23 env + BDC_MEM_XBLOCK=1) on 8 of the 24 x seeds 1-4
The request's local pre-filing task, insertion_sort s1 (local_t1/), was the first routed result for the token: PASS 4/4
draws, rule-clean, bits EQUIVALENT, ffmux-clean, sdf a9a2d640, 5 calls per draw ("void: arrays only": every array
checked after every call against the C). The farm's 32 tasks follow; the prediction is in the request's header.

**RESULT (2026-12-08): 32 / 32 PASS**, every task 4 / 4 m50 draws with every array right after every call, rule-clean,
bits EQUIVALENT, ffmux-clean (routed_cov.txt, one line per task). The prediction (at most 2 lost to non-ordering
causes) held: the two the first run lost (tasks 14 / 15, test_memory_8 s2 / s3, FAILED in 2 / 7 s with empty logs, an
infrastructure failure) PASSED when filed again unchanged (xblock_cov_r1; no bdc / cells / tools change in between).
Call latency summed over the calls, seeds 1-4 (ns): insertion_sort 5286 / 5274 / 5304 / 5370, test_memory_3 1062 / 1032 /
1002 / 984, test_memory_7 1362 / 1320 / 1332 / 1314, test_memory_8 1356 / 1338 / 1356 / 1332, test_memory_11 1116 / 1044 /
1116 / 1122, test_memory_13 1008 / 984 / 960 / 984, nested_conditionals_1 16098 / 16800 / 16176 / 16320, wrap_if 11982 /
12252 / 11952 / 12492.
**Does not show:** silicon; the GLS edge; the other 16 force-mc tests routed (they are covered by the RTL sweep above
only); a speed comparison (these kernels have no routed baseline: without the knob bdc refuses all 8 of them, "a token
across blocks pairs executions that need not alternate").

## Default ON (2026-12-08)
After xblock_cov's 32 / 32, BDC_MEM_XBLOCK is on by default (bdc/emit.py; BDC_MEM_XBLOCK=0 only for identity checks and
negative-control baselines). default_census.txt (tools/default_census.sh): on 196 fixtures (cloud/fixtures/frontend,
frontend_exitcond, frontend_unroll2, frontend_u4, research/data/memorder/fixtures and xblock/fixtures), in the plain and
the flow's exact form, the default against =0: 145 identical, 43 refused by both with the same error, and the 8
xblock fixtures newly emit. No suite kernel's netlist changes, so no flow route or headline row moves; what changes is
what bdc used to refuse. bdc's pytest: the same 3 failures as before the change (test_const_data, two test_slack), 66 pass.

## Routed: xblock_cov2 (FILED 2026-12-08 06:33 UTC), the 7 small-array tests x seeds 1-4
nested_conditionals_2, test_memory_14 .. 17, path_profiling, jacobi_1d_imper; xblock_cov's body (flow v23's env +
BDC_MEM_XBLOCK=1; BDC_STORE_LOOPTOKEN_MC changes none of the 24 emits, mc_identity.txt, so this is flow v24's form too).
**RESULT (2026-12-08): 28 / 28 PASS**, every task 4 / 4 m50 draws with every array right after every call, rule-clean,
bits EQUIVALENT, ffmux-clean (routed_cov.txt). The prediction (28 / 28, at most 2 lost to non-ordering causes) held with
none lost. Call latency summed over the calls, seeds 1-4 (ns): nested_conditionals_2 15360 / 15318 / 15012 / 14442,
test_memory_14 960 / 960 / 1008 / 942, test_memory_15 960 / 1008 / 966 / 960, test_memory_16 1074 / 1044 / 1038 / 1020,
test_memory_17 936 / 912 / 918 / 936, path_profiling 13104 / 13794 / 13602 / 13260, jacobi_1d_imper 36360 / 36492 / 37062 /
37614. So 15 of the 24 newly emitting tests are routed and pass on 4 seeds each (60 / 60 routes). The last 9 are
xblock_cov3 (filed 2026-12-08). **Does not show:** silicon, the GLS edge, a speed comparison (no routed baseline exists:
without the token bdc refuses these kernels).

## Audit T259 (2026-12-08) and a negative control that can fail: au_dw / au_it
The audit (claude/audit audit/REPORT.md, ON CALL 2026-12-08, answering research/ONCALL/audit.md at 28f18266cd): no REFUTED or
OVERSTATED. The order is sound by construction (one token per call, every accessor takes it, it leaves a station only on
the RAM's acknowledge, its route is the control's); no deadlock found on 266 own kernels (696 RTL runs, 0 wrong, 0
timeouts); its static check of the 12-07 class (MIRS, audit/t259/mirs.py) flags exactly the 8 FA0 deadlocks with the
handoff links removed and nothing on the current code; no fork of a new kind; BDC_STORE_LOOPTOKEN_MC=1 sound.
It also showed that the briefed negative control (NEGJ) cannot fail on the 24 tests because other orderings cover them,
and gave shapes where only the token orders. Two of them are kept here as tests:
- kernels/au_dw: a do-while's exit load (`return a[i + m]`): the exit block has one predecessor, so the load's address
  comes through a data cond_br alone.
- kernels/au_it: a then-block loading a[t] right after its predecessor block stored a[i]. Written in unsigned arithmetic:
  the audit's int form overflows on its own calls (UBSan), and a suite oracle must be UB-clean.
Force-mc fixtures (dyn_forcemc.sh) in fixtures/, vectors research/data/suite/vec/au_{dw,it}.hex (written arrays filled with
-900000 .. -800000, which the kernels never write; UB check clean at 1 and 2 runs per call).
**RTL, the flow's exact form (neg/arm.sh, neg/rtl.txt):** default build (X) 8 / 8 PASS; NEGJ 8 / 8 FAIL with wrong values
(au_dw 5 of 14 call-runs wrong, au_it 15 of 10 -- every run wrong, several fields each), in plain, ram-slow 40 and jitter 1 / 2.
The routed form of this control is the request xblock_neg (2 kernels x 4 seeds x {X, NEGJ}).
**Routed, local (xblock_neg's tasks 1 / 5, au_dw seed 1, npnr_a18 8eb763d9512916cd; neg/local/):** default PASS 4 / 4
draws, rule-clean, EQUIVALENT, ffmux-clean, sdf 64d5c8dc, 2292 ns over 7 calls; NEGJ FAIL 0 / 4 draws -- every draw
"MISMATCH in batch(es) 0,1,2,5,6" (5 of 7 calls wrong), rule-clean, EQUIVALENT, no runt, no x, sdf 6be4cd01. So on a
routed GLS, with every rule clean, taking the token away gives wrong answers on this shape and keeping it gives right
ones: the routed evidence for the token now has a control that is seen to fail. The farm's 16 tasks follow.

## xblock_neg RESULT (farm, read 2026-12-08 09:5x UTC): au_dw as predicted; au_it's X arm FAILED on the vectors, not on the circuit

Per task: neg/farm.txt (claude/cluster results/xblock_neg). nextpnr a18 8eb763d9512916cd on every task.

- **au_dw: as predicted.** X (the token): 4 / 4 seeds PASS 4/4 draws, rule-clean, bits EQUIVALENT, every array right
  after every call. NEGJ: 4 / 4 seeds FAIL 0/4, every draw 2 of 7 calls right, rule-clean, EQUIVALENT, no runt, no x.
  The routed control fails as it must; with the token the same shape is right on every seed.
- **au_it X: FAIL 0/4 on all 4 seeds, every draw "MISMATCH in batch(es) 2,4". Not a wrong answer: the vectors.** The
  bench runs each call twice on the same arrays (GATE_NRUNS=2) and bench_gate.sh fails a batch whose runs did not
  return one word (mism_st bit 0, the repeatability latch). au_it reads a[b[i]]; calls 2 and 4 had b[i] > i, a word
  the first run of the call wrote before the second read it, so the C itself returns 7e940b5c after 1 run and
  aec71888 after 2 (call 2), 52d9aa28 / cc630008 (call 4). In every batch of every draw the route's last-run word
  equals the C's at 2 runs and every array read back equals the C's; batches 0, 1, 3 (b[i] <= i) passed whole. The
  first run's word is not recoverable from these files (the GLS BENCHRES line carries no SIG), so au_it X is
  **undecided**, not passed. memtb passed it in RTL (neg/rtl.txt) because memtb checks each run against that run's own
  oracle word: it has no such latch. bicg was the known case of the same class (research/data/memorder/README.md:
  memorder_cov runs it at GATE_NRUNS=1); I made au_it's vectors without checking for it.
- **au_it NEGJ: FAIL 0/4 on seeds 1, 3, 4, "MEMORY wrong in batch(es) 0,1,2,3,4"** (wrong arrays in every batch,
  including the 3 run-stable ones; the arrays fail before the latch matters). Seed 2 still running when read.

**Fixes (2026-12-08):** (1) research/tools/suite/runstable.sh: does every call return one word on each of the bench's
runs (oracle_mem.sh at 1 .. N runs)? suite_one.sh now runs it for every memory kernel at its GATE_NRUNS and refuses a
file that fails (status=NO-ORACLE naming the call) before building a route. Identity: every suite memory file is
run-stable at 5 runs (75 of 75), bicg at its GATE_NRUNS=1; it fails exactly au_it's old calls 2 and 4 and bicg at 2
(runstable.txt). (2) au_it.hex calls 2 and 4: b changed so every b[i] > 0 is <= i (t == i, the word just stored, in
5 places per call), arrays unchanged; run-stable at 2 and 5, UB-clean, 5 distinct answers. RTL arms at the new vectors
(neg/rtl_v2.txt, the same duts): X 4 / 4 modes PASS, NEGJ 4 / 4 FAIL 15 of 15. au_it's two routed arms go again as
xblock_neg2.

### xblock_neg2 local (2026-12-08 09:50 UTC; au_it s1 at the run-stable vectors, worktree at 1197b68c25 + xblock_neg2.sh)

- **X (the token): PASS 4/4 draws, 5/5 calls in every draw, rule-clean, bits EQUIVALENT, sdf 9a844ff2** -- xblock_neg task
  9's route byte for byte (the vectors are not in the routed design), which failed there only on the old vectors.
- **NEGJ: FAIL 0/4, "MEMORY wrong in batch(es) 0,1,2,3,4"**, rule-clean, EQUIVALENT, no runt, sdf e9c2ed10 (task 13's route).
- neg/local2/. The farm's 8 tasks (seeds 1-4 both arms) are the result; these two are the local check.

### xblock_neg2 RESULT (farm, 2026-12-08 10:5x UTC): as predicted -- au_it with the token 4 / 4 PASS, without it 4 / 4 wrong

neg/farm2.txt. **X: 4 / 4 seeds PASS 4/4 draws, 5/5 calls in every draw, every array right, rule-clean, EQUIVALENT, no runt**;
each on the same route (sdf) as xblock_neg tasks 9-12, which failed only on the old vectors' repeatability latch.
**NEGJ: 4 / 4 seeds FAIL 0/4, "MEMORY wrong in batch(es) 0,1,2,3,4"** (seeds 1, 3, 4 on xblock_neg tasks 13, 15, 16's
routes; s2 rebuilt to 128520d5 as task 14). runstable.txt "ok" on every task. With au_dw (xblock_neg), the routed negative
control of the cross-block token is complete on both of the audit's token-only shapes: 8 / 8 right with the token,
8 / 8 wrong without it.

## xblock_cov3: two tests the harness cannot judge as filed -- covariance (time budget) and gemver (9 arrays)

Read 2026-12-08 11:3x UTC, 25 / 36 farm tasks in: kmp, threshold, while_loop_2, kernel_2mm 4 / 4 PASS each; kernel_3mm 3 / 3;
polyn_mult 2 / 2 so far, every one 4/4 draws rule-clean EQUIVALENT. Two tests are not judged, for harness reasons:
- **gemver: BUILD-FAILED on all 4 seeds within seconds** -- cells/hw/gen_bench.py refuses "gemver: 9 memories; the host
  path addresses at most 8" (cov3_limits/gemver_s1_build.log, reproduced at the request's commit 7650d9683). The bench's
  host memory path, not the circuit. (oracle_mem.sh had the same 8-array table until this morning's fix.) Widening the host
  path changes every bench, hence every route's sdf: not a change to make for one test.
- **covariance s1 (local, the farm's task 33's route, sdf 468e8092): FAIL 0/4 "MEMORY wrong in batch 0" -- a time-out, not
  a wrong value.** BENCHRES (cov3_limits/covariance_s1_local_benchres_10101.txt): n=2 completed=1 ... HANG. The first run
  finished in 68681 bench cycles (824 us); the second did not finish inside bench_gate.sh's batch bound (GATE_TBATCH 1.2 ms),
  so the arrays were read back mid-call. covariance's loops are compile-time 30 x 30 x 30, so no vector makes a call
  shorter; two runs need ~1.7 ms. The farm's tasks 33-36 will end the same way. Judging covariance needs GATE_TBATCH >= ~2.4
  ms (about 2.5 h of simulation per draw) or GATE_NRUNS=1; a re-judge of the farm's routes is possible (SUITE_SKIP_AUTO=1).
  I made these vectors and did not check the call length against the batch bound; the routed rule for a new test is now:
  RTL cycles per call x GATE_NRUNS x 12 ns must be under GATE_TBATCH.

## xblock_cov4: covariance and cnn re-judged at a batch bound that fits their calls (no new route)
research/cluster/requests/xblock_cov4.sh: each task resumes xblock_cov3's own finished loop trim-only (auto_size.sh refuses
any route but the loop's), GATE_TBATCH 4 ms (covariance) / 24 ms (cnn), GATE_NRUNS 2, nextpnr 8eb763d9512916cd.
- **covariance 4 / 4 seeds PASS 4/4 draws, rule-clean EQUIVALENT, every array right after every call, each on its loop's
  route** (read 2026-12-09 06:5x UTC): s1 sdf 468e8092 (local and farm agree) call 903.8 us; s2 e9022a5a 917.2 us; s3
  5a2d1cbf 871.0 us; s4 3c8e267d 885.6 us. xblock_cov3's 4 HANGs were the batch bound, as the request's header said.
- **cnn:** s3 PASS 4/4 on its loop's route (d9d997c1), call 9.57 ms (one vector), after 10.1 h of the 12 h limit. **s1 / s2
  TIMEOUT at 12 h inside their draws** (collected 2026-12-09 08:20): each rebuilt its loop's route (914bab1e / 5e32b836)
  and its full stack said EQUIVALENT (P=NA: no event-graph period for this kernel), then the 4 parallel draws (gls-sim
  9.1 h of the task on s1) did not finish; no draw was judged, so neither is a pass or a fail. A re-judge needs more than
  12 h per task as these draws run (2 runs of a 9.5 ms call per draw), or GATE_NRUNS=1: **xblock_cov5** (s1 / s2) and
  **xblock_cov5b** (s4) re-judge them from their saved loops at GATE_NRUNS=1 (filed 2026-12-09 10:2x / 10:3x).
  **cnn s4 (xblock_cov4r, collected 10:28): the same** -- route 33e03c8e rebuilt trim-only, full stack EQUIVALENT, then
  the 12 h limit inside the draws (gls-sim 8.5 h), no draw judged.
- **xblock_cov5 / 5b (GATE_NRUNS=1, from the saved loops; read 2026-12-09 20:4x UTC): cnn s1 PASS 4/4** (914bab1e, call
  9.57 ms) **and cnn s4 PASS 4/4** (33e03c8e, 9.43 ms), rule-clean EQUIVALENT, every array right after the call, 0 runts,
  each on its loop's route as predicted. cnn s2 was restarted by the farm at 18:20 and is running. **cnn: 3 / 4 seeds PASS
  (s1, s3, s4), s2 pending; covariance 4 / 4.** No wrong array anywhere.
  **cnn s2 (xblock_cov5 task 2, collected 2026-12-10 01:06 UTC): PASS 4/4** on its loop's route 5e32b836, rule-clean, EQUIVALENT,
  ffmux-clean, every array right after the call (9.61 ms), 0 runts (narrowest 2.29 ns). **cnn 4 / 4 seeds PASS, covariance 4 / 4:
  every xblock_cov3 test that the harness can judge is routed and passes** (gemver stays unjudged: 9 arrays, the host path's 8). Not shown: the in-batch repeatability check that
  GATE_NRUNS=1 gives up (s3 had it at 2 runs).
  The header's prediction: rebuilt to the loop's sdf on 7 / 7 that ran (held); 8 / 8 PASS (missed: 2 timeouts and 1
  farm failure, no wrong value); at most 2 lost to the limit on cnn (held, exactly 2); s4 was ended by the farm in 11 s with an empty log and runs again as xblock_cov4r (checks out
  xblock_cov4's commit 375acd2ba5: the literal links change cnn's netlist, and a trim-only resume refuses another route).
- Not shown: silicon, a speed comparison (no routed baseline), gemver (9 arrays: the bench's host path takes 8).
