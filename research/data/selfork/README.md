# selfork: loop-header mux selects from the loop test (BDC_SEL_INIT)

Helper selfork, 2026-12-23 (PROGRAM.md 23:16 UTC item 6, first compiler lead). Base 50388a0c84; patch keep/selinit.patch.
Toolchain for every route here: TC=$SHARED/research_tc/npnr_a18, cells/verify/toolchain.sh passed, nextpnr
8eb763d9512916cd (out/*/toolchain.txt).

## 1. The claim, checked (keep: census_v30.tsv)
Reviewer: "Loop-header muxes take their select from the control_merge index (219 of 219 in the shipped forms): test ->
control steer -> back link -> amerge -> olink -> fork -> select."
Census: the 38 v30 shipped routes' forms (research/data/headline38/ours_v30.tsv, seed-1 spec: its MLIR after the
cache_v11 proved-rewrite memo, bdc/auto.py, BDC_AUTO=1 + the spec's ENV), BDC_SEL_INIT_REPORT=1 (the plan, nothing
changed: byte-identical to HEAD's emission on 38 / 38).
- 90 control_merges have a mux reading their index, 271 selects in all. 37 of them (79 selects) are JOINS after a branch
  (on no cycle; e.g. fill's exit block bb2, the x4 forms' 3-operand exit merges): not loop headers, not this lead.
- 53 are LOOP HEADERS (a control_merge on a cycle), 192 selects in 38 kernels. HOLDS: every one of the 192 reads the
  header's index through forks only (no other source, no other reader of the index but mux selects). The count is not
  the reviewer's 219 (not reproduced; ours is per v30 shipped form, flow emission env; 192 + 79 = 271 counting joins).
- Where the lead applies as stated (the back-edge test decides the select of the next trip): 49 of 53 headers (181
  selects, 35 kernels) -- loops whose only exit is at the back-edge steer (or at a twin steer of another control token
  on the same test: the store loop token's slt_steer, fill / memory kernels). Nested loops qualify (inner and outer).
- Does NOT hold for 4 headers in 3 kernels, all loops with a break (a second exit on another condition): binary_search
  x2 (both loops), iterative_sqrt x4 (its main loop: 8 exits, one per unrolled trip), lfsrfind x2. There the back edge
  is not taken iff the back test is false; they need the combined exit condition first (refused, byte-identical).
- x4 / x8 / p8 forms: x4 main and remainder loops are separate headers, both converted (twoloops: 4 links); p8 forms
  have one header (collatz, collatz64, sqrtsub, iterative_division: 6 of the 49 go round on FALSE, see section 2).

## 2. The change (keep: selinit.patch; bdc/selinit.py, bdc/emit.py; knob BDC_SEL_INIT=1 while piloted)
Per converted header H (back-edge steer T on test v, T's back side r): v's fork gets one more output s; H's index fork
(the head of the fork tree to the header muxes) reads s; H's index goes to a sink (the control_merge stays: its result is
the block's control token, rule M unchanged); s is a link of >= 2 stages emitted as bdc_pipe_init with RESET_VALUE = the
entry's index. When T goes round on FALSE (r = 1; collatz-style "exit when true") the header muxes' two data inputs are
swapped so the select is v itself and the reset value is 1 (6 of 49); otherwise it is 0 (43 of 49).
**Why two stages (a finding, not in COMPILER-PLAN):** a bd_link stage's latch is TRANSPARENT while its C-element is high
(en = c). One stage that comes up holding (bd_c2_set's polarity) shows whatever its sender drives -- x at power-up, the
next test value as soon as the test computes it -- before the selects have taken the reset value. bdc_pipe_init's stage
0 comes up empty with its latch closed on R; stage 1's controller comes up holding (bd_c2n_split's function, INIT FFB2
for 00B2, the set polarity bd_ce.v documents) and its transparent latch shows stage 0's R; stage 0 can take the next
test only after stage 1 has emptied (C0 = C(req, ~C1)). Both latch bits are bd_latch_rst (cells/rtl/bd_latch.v).
No cell in cells/rtl/ changes: bdc emits the unit (bdc_c2n_split_init / bdc_link_ctl_init / bdc_link_init /
bdc_pipe_init) with bd_pipe's instance names (many.stage[i].u.{ctl,lat,rdly,uack}, ctl.u.u the LUT6_2), so every rule
chain and BD_SZ key reads it as a bd_pipe. Cell test (bdc/test_sel_init.py, iverilog over cells/sim/bd_prims_sim.v):
the 2-stage link offers R after reset and keeps R while its input data moves and while the next request waits, then
passes the next token; ONE holding stage shows its input data ("FAIL held"), the reason for the second stage.
Also in the emitter: the token floor (_tf_structure) counts the link's reset token (without it collatz was refused: "a
walk ... holds 0 token(s)"), and per link the fewest storage stages on any cycle through it is computed and the
emission refused below RING_MIN_STAGES (selinit.ring_through).

## 3. Ring stages (CLAUDE.md: three storage stages per simple cycle)
Every new cycle runs test fork -> bdc_pipe_init (2) -> index fork -> select link -> mux -> ... -> test. Over the 49 links
in the census: fewest stages on a cycle through the link 4 (44 links), 5 (4), 6 (1); none below 3. Each such cycle holds
exactly one token (the link's at reset, the loop's data token while it runs), as the index's cycles did.

## 4. Emission diff (keep: emission/fixtures_off_vs_on.tsv, emission/fixtures_head_vs_off.tsv)
Every fixture under cloud/fixtures/frontend*/ (201) through bdc/auto.py + emit.py with BDC_AUTO=1 and the v30 memory
knobs (scripts/diff_all.sh): 43 do not compile with or without the patch (lsq ops, memory size, 3 MLIR parse errors in emit.py: the same
on HEAD), 158 do.
- Knob unset vs HEAD (50388a0c84's bdc, scripts/head_vs_off.sh): 158 / 158 byte-identical (first line, the source path,
  excluded).
- BDC_SEL_INIT=1 vs unset: no emission refused (0 ONFAIL). 28 fixtures convert nothing (no loop header, or only loops
  with a break) and are byte-identical; 130 convert >= 1 header and differ; in every one the count of bdc_pipe_init
  instances equals the plan's converted headers. 206 headers converted, 36 refused, 206 joins left alone.
  By family (fixtures compiled / changed / headers converted / refused): frontend 68 / 55 / 77 / 8; exitcond 37 / 36 /
  56 / 2; p8 9 / 9 / 14 / 0; u4 12 / 10 / 23 / 4; u8 11 / 9 / 21 / 3; unroll2 21 / 11 / 15 / 19 (unroll2's trips each
  exit: refused like iterative_sqrt x4).
- The 38 shipped v30 forms (census, section 1): 35 change, 3 byte-identical (binary_search, iterative_sqrt, lfsrfind).

## 5. RTL against the C oracle (research/tools/suite/rtl_bench.sh; keep: rtl_summary.txt)
Zero wire delay, the v30 shipped forms (seed-1 spec ENV), expected values from the C. sel = BDC_SEL_INIT=1; wrong =
+ BDC_SEL_INIT_WRONG=1 (each init link reset to the other value). Cycles are a crude predictor, not speed.
| kernel (form) | init links (reset) | sel | wrong | ctl |
|---|---|---|---|---|
| twoloops (x4) | 4 (0) | PASS 11/11, 1238 cyc | FAIL 2/11 (hang) | PASS 11/11, 1256 |
| fill (x2, memory) | 1 (0) | PASS 5/5, 308 | FAIL 1/5 (memory wrong) | PASS 5/5, 326 |
| collatz64 (p8, round on FALSE, swapped) | 1 (1) | PASS 6/6, 1910 (6-vector subset of c6419) | FAIL 0/6 (hang) | not run (too slow here) |
| digitsum (x2, round on FALSE, swapped) | 1 (1) | PASS 18/18, 2364 | FAIL 1/18 | PASS 18/18, 2390 |
| countloop (x4) | 2 (0) | PASS 10/10, 606 | FAIL 2/10 (hang) | PASS 10/10, 616 |
| loop_path (x2, memory, void) | converted | PASS 1/1 (arrays) | FAIL 0/1 (memory wrong) | not run |
| binary_search (x2, breaks: refused) | 0 | PASS 7/7, 1906 | - | PASS 7/7, 1906 (same netlist) |
pytest (keep: pytest.txt): bdc 135 passed; cells/verify 115 passed + test_resize's 30 s timeout under load (15/15 alone).

## 6. Routed GLS (cells/gls through research/tools/eventgraph/bench_gate.sh, SLOW_MAX and FAST_MIN; keep: gls/)
Arm routes built by the flow's INPLACE rebuild (research/data/idxreset/scripts/board_rebuild_nc.sh = board_rebuild.sh
without the sdf / fasm checks; spec = the shipped seed-1 spec + BDC_SEL_INIT=1 in ENV, CA_JOBS=1 DRAW_JOBS=1), lane
worktree at the helper's worktree commit 3e2aa2309e (base 50388a0c84 + selinit.patch's 6 files), nextpnr
8eb763d9512916cd (TC=$SHARED/research_tc/npnr_a18, cells/verify/toolchain.sh passed). GLS: bench_gate.sh with
GATE_ANNOTATE=1 GATE_RUNTS=1 GATE_NRUNS=2 (netlist decoded from the .bit, prjxray SDF, fid, ps7_bench at 83.3 MHz),
expected values from the C (oracle_mem.sh / oracle.sh). NEGATIVE CONTROL: the SAME route (placement, routing, SDF)
with only the init links' latch reset bits inverted -- what BDC_SEL_INIT_WRONG=1 emits -- by bits alone
(scripts/wrong_bits.py: bd_latch_rst INIT bits with I3 = rst = 1 inverted in the routed JSON, the site's FASM LUT INIT
recomputed with cells/verify/fasm_audit.py's expected_lut_bits, then fasm2frames + xc7frames2bit, as trim_shrink.sh).

| route | sizer | corner | verdict | ANNOTATE_DONE / SDF warn+err | runts | WRONG-reset control (same route) |
|---|---|---|---|---|---|---|
| fill x2 s1 (sdf 1807b811, bit 55bf5793, 1 init link) | 4 rounds, final clean | SLOW_MAX | PASS 5/5, cycles 402, EQUIVALENT | yes / 0 | 0 | FAIL 1/5 (MEMORY wrong, batches 0-3) |
| | | FAST_MIN | PASS 5/5, cycles 208, EQUIVALENT | yes / 0 | 0 | FAIL 1/5 (MEMORY wrong, batches 0-3) |
| twoloops x4 s1 (sdf 597e1c07, bit 9bc270a8, 4 init links, all reset 0) | 5 rounds, final clean | SLOW_MAX | PASS 11/11, cycles 1203, EQUIVALENT | yes / 0 | 0 below 1000 ps; 1 x pulse during reset (a constant source's ack chain, 10.3 ns, not an init link) | FAIL 2/11 (hang, cycles 900101) |
| | | FAST_MIN | PASS 11/11, cycles 566, EQUIVALENT | yes / 0 | 0 | FAIL 2/11 (hang, cycles 900089) |

The control's bitstream differs from the arm's in 2 FASM lines (fill) / 8 FASM lines (twoloops): the inverted reset bits
alone make the routed design compute wrong answers at both corners, so the GLS can see the init token's value.

## 7. The rules (tighten.py / corner_audit.py / eventgraph): what changes
- The init link's two latch bits are bd_latch_rst cells (`<link>.many.stage[i].u.lat.gbit[0].u`, I3 = rst). HEAD's
  cells/verify/tighten.py names a link latch only as `lat.pair[k].u` / `lat.odd.u`, so it would not see these as the
  link's latches, and it would count the reset pin as a data pin. CHANGE (taken unchanged from helper idxreset's rule
  part, research/data/idxreset/idxreset.patch, cells/verify/*): RE_BD_LATCH / RE_LATCH_STOP / RE_UPSTREAM_BD_LINK accept
  `gbit[\d+]`; latch_data_pins drops the reset pin (the net the link's ctl drivers also read); new test
  cells/verify/test_rst_latch.py (4 tests). research/tools/corner_audit.py: CA_ODD_LINKS's latch regex accepts
  `lat.gbit[\d+].u` (2 places). These hunks are inside selinit.patch; if idxreset lands first they are already in.
- The holding controller needs nothing: same cell name (`ctl.u.u`, a LUT6_2), same pins; INIT FFB2 vs 00B2 differ
  only where I3 (rst) = 1, so tighten.py's false_arcs (the one rule that reads INIT: which pins are live) cuts the same
  arcs (I4 = 0 / I5 = 1 dead in both). No rule reads a reset polarity.
- eventgraph (research/tools/eventgraph): built from the GLS run (VCD), where the reset token is simply there (the
  link's req is high out of reset); ulink_* is already a handshake link in its role(). No change.
- bdc (in the patch): _tf_structure counts the link's reset token (the token floor); a per-link ring check refuses an
  emission with fewer than RING_MIN_STAGES storage stages on a cycle through an init link.
- Memo keys: tighten.py and corner_audit.py are memo-keyed (git tree ids); land those hunks only when no AUTO_CKPT flow
  is in flight. Here they were changed only in the helper's own worktree.
- On the two arm routes (section 6) the flow's sizer ran these rules with the patch: fill 4 rounds, twoloops 5, both
  ending clean; the init links were sized like any bd_pipe (fill round 1: ..._ULINK_N_SLT_COND_MEM_CONTROLLER1__2_SDELAY
  3 -> 1, _UACK 6 -> 1, floor). In the routed JSON (research/data/idxreset/scripts/rst_init_check.py and a check of every
  ulink_* controller's INIT at rst = 1): each init link's 2 latch bits compute rst ? R : (en ? d : q), and of all
  link / stage controllers (ctl.u.u) exactly the init links' stage 1 come up set (fill 1 of 100, twoloops 4 of 231).

## 8. The A/B (NOT filed; keep: ab/)
ab/selinit_ab_request_DRAFT.sh (#CLUSTER array=1-48 cores=2 mem=16G time=570), body ab/sel_ab.sh (idx_ab.sh's frame:
private worktree with the patch committed, BDC_SEL_INIT=1 exported for the arm only), tasks ab/tasks.txt: 6 kernels
chosen by kind before any arm result (twoloops x4: two loops / x4; fill x2: memory; collatz64 p8: round on FALSE, p8;
binary_search x2: a break, refused = the built-in null; loop_path x2 and countloop x4: little predicted change) x seeds
1-4, arm 1-24, same-checkout control 25-48. Figure: kernel-only time per call of the SHIPPED route (helper kwin's
kernel-window field; lat_call_sum_ns beside it only). Decision rule (fixed now): default iff no (kernel, seed) loses
PASS / EQUIVALENT / clean rule against its control, and no kernel's geomean (arm / ctl) is above 1.03; binary_search
must be 1.000. time=570 = ~3x the longest same-form history (x4all_b twoloops x4 up to 3:08); collatz64 p8 ~45-50 min
locally. NOT filable before kwin's field is in the flow; NOT dry-run (the draft lists the 4 tasks to stub-run first).
RE-CUT NEEDED: the draft is for flow v30 on npnr_a18 (as briefed); research filed fofall for flow v32 on npnr_a21
(e5015ac1c00ecc25), judged on kwin at ship, at 02:47Z. Re-cut it the way heldab re-cut fofall (research/data/fofall,
"Re-cut for flow v32"): v32's specs / forms, v32_code.sh's checks, v32_tc, kwin= from result.txt. The census and
every route here are v30 / a18; selinit.patch applies at ff2f3a1113 (bdc/emit.py is unchanged since 50388a0c84).

## 9. No knobs: how BDC_SEL_INIT becomes the default
If the A/B passes its rule: (1) in bdc/emit.py make the rewrite unconditional (drop BDC_SEL_INIT and
BDC_SEL_INIT_REPORT; the plan line stays on stderr), and move BDC_SEL_INIT_WRONG into the tests (call
selinit.rewrite(func, parse, wrong=True) through a monkeypatched Emitter hook) so no environment knob remains;
(2) bdc/test_sel_init.py: test 1 becomes "refused kernels byte-identical to the previous emission, converted ones not";
(3) the tighten.py / corner_audit.py hunks land when no AUTO_CKPT flow is in flight (memo keys); (4) 35 of the 38
shipped kernels' emissions change (section 4), so the shipped table is rebuilt from the A/B's arm routes (seeds 1-4)
and the other 30 converted kernels by the usual rebuild; binary_search / iterative_sqrt / lfsrfind keep their routes
(byte-identical emission). The breaks (4 headers) wait for the combined exit condition (PROGRAM item 6's note).

## What this does not show
- No speed. RTL cycle totals are correctness plus a crude predictor (MEMORY: RTL bench cycles are not speed); the routed
  GLS runs here are single routes (one seed each) and say only that the arm's routes compute the C's answers at both
  corners. Whether the select path was the critical cycle, and by how much the kernel-only time moves, is the A/B's
  question (ab/, not filed; needs kwin's field).
- No board run. The routed GLS is the strongest evidence available without the board, not silicon.
- Two routed kernels (fill x2, twoloops x4), both reset-0 links, of the 35 the change touches; the round-on-FALSE
  variant (swapped mux inputs, reset 1: collatz64 p8, digitsum x2) is checked in RTL only (a digitsum x2 arm build was
  left running unattended at wind-down: REPORT.md).
- The 4 loops with a break are untouched; the combined exit condition they need is not built.
- Everything here is flow v30 on npnr_a18; the current flow is v32 on npnr_a21 (section 8).
- The reviewer's 219 is not reproduced (192 loop-header selects + 79 at joins in the v30 forms).
