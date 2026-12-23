# heldout5: the tree chain L L S with its store on RAM port B (BDC_MEM_TREE2P; helper heldout5, 2026-12-23)

PROGRAM 5 item 5 ("fix what [validation] found in the compiler"): the memory kernels' serialized port. A DRAFT for an A/B,
not landed. The per-kernel causes of the held-out table are in $SHARED/helpers/heldout5/keep/README.md.

## Why
valslow's GLS hops (research/data/validation/trace/valslow/REPORT.md, seed 1, npnr_a18 8eb763d9512916cd): on
test_memory_10 / 18 each loop trip makes three accesses on ONE arbitrated port (two loads and the store of a[i] / x[i]),
31 of 57.5 ns and 34 of 62.1 ns of a trip, ~9 ns up and ~5 ns of handover each (M1). M3 (landed with flow v32: the
token latch and the store's operand links on the tree) took the store's operand hold off the index fork, measured 0.958 /
0.932 (mt_ab), but the port still serializes L, L, S. Dynamatic's memory controller puts loads and stores on two RAM
ports. bd_mem2p (cells/rtl/optin, unchanged) already gives bdc a write-only port B (the landed BDC_MEM_2PORT pair, pstore,
bank); only the 3-accessor tree never uses it.

## The change (t2p.patch: bdc/mem.py + bdc/emit.py; no cell, no rule file)
- bdc/mem.py emit_port_2p_arb: slots 0 / 1 (the loads) through one bd_arbiter on RAMB18 port A, the bench's host slot
  (3) outside it through _host_split exactly as _emit_port_arb_host; slot 2 (the store) alone on port B, its payload
  masked by its request as emit_port_2p's; DSETUP / DCO and DSETUP_B / DCO_B per RAM; simulation checks: both grants,
  host vs the loads, host vs the store; a `tsel` for the chain-order monitor.
- bdc/emit.py: under BDC_MEM_2PORT, a controller whose accessors are exactly load, load, store AND whose tree chain M3
  latches (tree_tl set: one block chain, the store last and only, every accessor MC with no deps, no xblock, no bank)
  gets that port when BDC_MEM_TREE2P=1 (the A/B arm's define; if adopted the knob goes). Port B's sizing keys are
  emitted as for the pair; the chain-order monitor checks the store at port B's clock.
- The order given up: the one M3 already gives up at the arbiter (a later trip's load before an earlier trip's store),
  plus their OVERLAP at the RAM. Both rest on Dynamatic's no-RAW / no-WAW marks. A same-word overlap is what would
  break; RTL and GLS RAM models print "RAMB18 COLLISION". Formal question: $SHARED/helpers/heldout5/keep/formal_question.md.

## Checks so far (c100d8aad5, rule code 38b998c0e8d1)
- Emission census (keep/census*, v32_emit's environment, all 123 emitting fixtures of cloud/fixtures frontend / _u4 /
  _p8 / _u8): knob unset 123 / 123 byte-identical to HEAD; knob set exactly test_memory_10 and test_memory_18 change.
- pytest bdc: 141 passed, 4 skipped.
- Zero-delay RTL against the C (research/tools/suite/rtl_bench.sh + oracle_mem.sh; keep/rtl/results.txt), memtree's
  method: tm10 PASS 7/7 and tm18 PASS 4/4 in both arms at 0 and 500 ps per arc, 0 chain-order FAIL lines, 0 COLLISION
  lines (RTL cycles, not speed: tm10 190 -> 184, tm18 136 -> 128 at 0 ps). NEG (memtree's test_memory_5 at N = 16, a RAW
  across trips on an L L S chain): deps stripped + the store's operand links slowed 400 el. FAILS 0/4 (wrong arrays) with
  port B on, as without it; deps kept: refused (no port B instantiated), PASS 4/4.

## Files
t2p.patch (applies at c100d8aad5), t2p_ab.sh (the A/B body, sel_ab.sh's frame), tasks.txt (16), census.tsv,
PREDICTION.md (stamped before any routed result), memtree2p_ab_request.DRAFT.sh (not filed), starttest/ (task 1 local).

## memtree2p (helper memtree2p, 2026-12-23 19:40-22:30Z): rebased, census re-run, routed start-test, A/B re-cut
- **t2p.patch** is unchanged (md5 8bfa16df): bdc/ did not move from c100d8aad5 to 8cca605118d or 9859dca1bb5, so the
  regenerated diff is byte-identical and `git apply --check` passes at both. ONE knob name: **BDC_MEM_TREE2P** (the A/B
  arm's define; it acts only under the flow's BDC_MEM_2PORT=1). Arm rule code at 8cca605118d 9f881ef517ee (ctl 38b998c0e8d1).
- **Census at 8cca605118d** (census_8cca605118d/; v32_emit's environment, cloud/fixtures frontend / _u4 / _p8
  / _u8, 166 fixture files, 123 emit, the same 43 refused in every arm): knob unset 123 / 123 byte-identical to HEAD;
  knob set 121 / 123, exactly test_memory_10 (9056abb5 -> 5dcf5804) and test_memory_18 (04285b92 -> 22faf77c) change.
- **Start-test 1** (starttest/, heldout5's approved task 1 through t2p_ab.sh at 8cca605118d, npnr_a21 e5015ac1c00ecc25,
  toolchain.sh rc 0, CPUs 53,117, 41:20 wall, maxrss 1.8 GB): test_memory_18 s1 x2 t2p **status=PASS** draws=2/2 (both
  SLOW vertices PASS 4/4 against the C, arrays read back), rule=clean it=0, bits EQUIVALENT ffmux-clean, **so_slow=CLEAN(a4/-751,
  b0,c0,g0,dip0) so_fast=CLEAN(a7/-586,b0,c0,g0,dip0)**, ctl_fail=ok ctl_flip=ok, kwin=1149029 ps (SLOW vertices),
  collision_files=0, one bdc_memport_2parb + 2 bd_mem2p in the routed netlist, compiled kernel.v 22faf77c = census.
  No HEAD route of test_memory_18 s1 is in $SHARED/rcache (its 128 entries are a18 routes of other kernels): there is no
  same-seed control window; the A/B's control is the refresh's row.
- **Port B's rows** (signoff_audit, gating variant (b), ps): rule B port-B setup umem0 +1247 SLOW / +94 FAST, umem1
  +1246 / +120 (DSETUP_B 8 / 6 elements); rule F (fast-fall flush) on usetup_b +2784 / +1209 and +2423 / +1067.
  **DCO_B (uco_b) has no row at either corner**: tighten.py's rule A says "not an outgoing request -- see rule B or C",
  rule C and Ch read only lines ending ".uco", and the gap triage did not list it (B gate rows 0); the sizer floored it
  12 -> 1 element on both RAMs. Its job (bd_mem2p.v: port B's payload hold after the write edge, and the clock-high
  width) is checked only by the GLS (prims.v / rt_ext.c port-B hold windows; no RAMB18 minimum-pulse-width model).
  This is the same code path for every landed BDC_MEM_2PORT route (the LS pair, pstore, bank): inherited, not new here.
- **FAST_MIN GLS** of the same route (starttest/fast_min/: every arc at FAST_MIN, with a private trace of every RAM clock
  edge; the control run from the unmodified tree gives the identical run.log): PASS 4/4, 0 RAMB18 lines (no collision,
  no setup / hold violation on either port). Same-word port-A access -> port-B write: min 26536 / 27160 ps on the two
  RAMs (36 writes each; UG473's window 3000 ps: 0 pairs under it); any port-A rise -> next port-B rise min 16366 ps;
  port-B clock high min 2048 ps. One route, one corner, the model: a number for formal Q2, not a bound.
- **The A/B re-cut** (control = the v34 refresh's rows, same rule code): t2p_v34.sh (the arm task: the refresh's own
  body on the refresh's row, in a private tree with t2p.patch committed, v34_code.sh re-pinned to the arm's rule code,
  BDC_MEM_TREE2P=1; refusals for each way the arm would not pair), tasks_t2p_v34.txt (8 arm tasks), pair_v34.py (the
  reader; test_pair_v34.sh 10 / 10 incl. NEGs), memtree2p_ab_request.DRAFT.sh (NOT filed; @V34_RULE_CODE@ / @TIME@ to
  fill at filing). Plumbing tested on a stub refresh body (stubtest/: 7 / 7, 5 NEGs refuse). PREDICTION addenda
  1-3 appended, stamped. t2p_ab.sh (heldout5's 16-task body) stays as the body start-test 1 ran; it is not the A/B's.
