# T270 hang: are the SLOW_MAX hangs real? (FINAL, 2026-12-23 ~02:00 UTC)

## Answer

**Artefact (b), on all 4 routes I rebuilt (iterative_sqrt s3, quadrec s4 x2, loop_path s4, share_test_2 s2). None is
a race or a bundling failure of the kernel.**

- iterative_sqrt s3 (v27, sdf 66b49026) and quadrec s4 x2 (sdf caad2242): **the bench's own synchronous logic misses
  its 12 ns clock when every arc is at SLOW_MAX.** The bench FSM's state register (bridge_i.st[0]) gets its clock
  enable late (-617 ps on iterative_sqrt, -107 ps on quadrec). The whole gate-level netlist fails the same way as
  gsplit, so it is the bench's timing, not the split. iterative_sqrt's kernel never gets a request.
- loop_path s4 (shipped by v29 and v30, sdf 2b72cda4) and share_test_2 s2 (shipped by v28, sdf 882f59ef): **a gsplit
  model artefact.** The whole netlist at 12 ns completes every call (share_test_2: all arrays = memexp.txt). On
  loop_path, gsplit hangs because its timing fix keeps one LUT at gate level that its cycle model reads 40 ps too
  early, so bench_busy is never set.
- Kernel at SLOW_MAX with a bench that meets its clock: right on all four. iterative_sqrt 12 / 12 and quadrec
  10 / 10 = exp.txt (bench at 24 ns, or harness cells at band 0.288 with a 12 ns bench); iterative_sqrt also on the
  whole netlist at 24 ns; loop_path's 3 arrays = memexp.txt (bench at 24 ns); share_test_2's arrays = memexp.txt
  (whole netlist, 12 ns).
- The C-element return check (-1 ps guarded on iterative_sqrt s3) is not involved. Uniform SLOW_MAX does not test
  it, and the kernel computes right at SLOW_MAX.
- For corner sign-off: p_corner.sh's slowmax column cannot tell a kernel failure from a bench failure. On 2 of these
  routes the bench fails at 12 ns at SLOW_MAX; on the other 2 gsplit itself fails. A sign-off that runs "everything at
  SLOW_MAX" through this bench must either clock the bench slower (or keep the harness at its own band), or run the
  whole netlist; and it should check the harness's own setup at that corner (gsplit's static check already prints it:
  netlist_split.v.split.txt "interior timing"). Also: nextpnr says the bench meets 83 MHz on iterative_sqrt (85.32 MHz),
  while prjxray SLOW_MAX on every arc puts the st[0] CE path 617 ps over. They are not the same corner.
- v28-v30 tally: section 4. Shipped routes flagged at SLOW_MAX: share_test_2 s2 (v28; rebuilt here, section 3d),
  video_filter s4 (v28; ill sticky only, not rebuilt), loop_path s4 (v29, v30). Missing: 2 (v28), 2 (v29), 25 (v30).

## 1. Rebuilt routes

- iterative_sqrt seed 3, the v27 route. Worktree wt1 at 19e37d233 (suite_v27's commit, from task.txt). Spec written
  here: spec/iterative_sqrt_s3_v27.spec = the v28 spec with SEED=3; sizes = v26 start.vh (the same file as the
  farm's auto/start_0.vh); TRIMS=- (the farm's trim_0_final.txt: 0 trims); FASM=00000000 with BQ_FASM_REPORT=1 (the farm
  keeps no trimmed-fasm md5). board_rebuild.sh, nextpnr npnr_a18 8eb763d9512916cd, toolchain.sh ok.
  **sdf 66b49026 = the farm's route.** Fasm 4a22f6bc (cannot be checked: nothing recorded). 22 min.
- loop_path seed 4 (v29 and v30 ship it; it also HANGs at SLOW_MAX on the farm). Worktree wt2 at 66ac848bb
  (tripcut_a's commit), the committed spec research/data/tripfuse/board_cutall/loop_path_s4.spec.
  **sdf 2b72cda4 = the spec's route.** Fasm ba8a20c6 (cannot be checked).
- quadrec seed 4, the x2 route (suite_v27/108, not shipped): see 3c. **sdf caad2242.**
- share_test_2 seed 2 (v28 ships it; suite_v27/114's route): wt1, the committed v28 spec
  (research/data/suite/board/v28/share_test_2_s2.spec, its start.vh / trims copied in). **sdf 882f59ef AND trimmed
  fasm 25ac3173 = the spec's** (this spec records the fasm, so these are the judged bits).

## 2. iterative_sqrt s3 at SLOW_MAX: what fails

Runs (is/sm = every arc at band 1, chains 1: p_corner.sh slowmax, via scripts/corner_env.sh, a copy of
fullstack_bands.sh's steps; vectors research/data/suite/vec/iterative_sqrt.hex, the period vector p_corner used):

| run | bench clock | netlist | result |
|---|---|---|---|
| farm pc_slowmax.txt | 12 ns | gsplit | 12 / 12 HANG, prepcyc=1, ill_tr=1:1->0, fsm=0, odata=x |
| is/sm/split12 (first 2 vectors; p_corner's exact run) | 12 ns | gsplit | 2 / 2 HANG, **byte for byte the farm's first 2 lines** (t= too) |
| is/sm/whole12mon (first 2 vectors) | 12 ns | whole (netlist_baked.v) | 2 / 2 HANG, **the same signature** (prepcyc=1, ill_tr 1->0, fsm=0, odata=x) |
| is/hfast/split12 | 12 ns | gsplit (0 harness pins fail at 12 ns) | kernel cells at band 1, harness cells at 0.288: **12 / 12 DONE, 12 / 12 = exp.txt** (latmax 130 cycles) |
| is/sm/split24 | 24 ns | gsplit (checked at 24 ns: 0 harness pins fail) | **12 / 12 DONE, 12 / 12 = exp.txt**, latmax 67 cycles |
| is/sm/whole24 | 24 ns | whole | **12 / 12 DONE, the same lines as split24** |

The first divergent signal (whole netlist, 12 ns, monitor is/mon_is.v, times in ps; the bench clock BUFG edge at
1423000 and 1435000):

- 1424277: st goes 000 -> 001 (S_IDLE -> S_PREP), right.
- In S_PREP the next state is S_ISSUE only when `prep_ctr >= run_gap` (gen_bench.py; generated bench line 584). yosys
  maps st[2:0] onto flops with one shared clock enable (CE). D = 010 (the S_ISSUE candidate) from 1426981.
- The CE net (one LUT6, c_003095) glitches: 1 at 1432328, back to 0 (the right value: stay in S_PREP) at 1434644.
  One of its inputs is the CARRY4 chain of the 32-bit `prep_ctr >= run_gap` comparator (CO, SLICE_X8Y49).
- The CE wire to st[0] is 1838 ps; to st[1] 1091 ps; to st[2] 1485 ps. st[0]'s clock pin sees the edge at
  1435974 (BUFG + 974). Its CE pin falls only at 1436482: 617 ps after the setup deadline (TSU 109). st[1]'s CE
  falls at 1435735, in time (+170 ps).
- So at 1436277 st[0] loads 0 and st[1] keeps 0: st = 000 (S_IDLE). The bench's illegal-transition monitor records
  1 -> 0. pending_start is already cleared, so the FSM waits in S_IDLE for a start that never comes. HANG.
- gsplit.py's own static check (is/sm/netlist_split.v.split.txt) says the same at 12 ns: st[0] CE setup slack
  -617 ps, st[2] CE -264 ps, and 10 more harness pins (bench_op1 CE down to -849 ps, last_op1, lat_min).

The kernel's handshake never moves in these runs (fsm=00000000: no request, no ack). The C-element return the v28
q-half gate flagged (-1 ps guarded) is not involved: the kernel never gets a token. At SLOW_MAX with a bench clock the
bench meets, the kernel computes every answer right.

Note: nextpnr's own report for this route says "Max frequency for clock 'fclk0_bufg': 85.32 MHz (PASS at 83.00 MHz)"
(lane worktree pnr.log). The GLS at band 1 (prjxray SLOW_MAX on every arc) puts this one path ~0.6 ns over 12 ns. So
"every arc at SLOW_MAX" in the GLS is slower than nextpnr's own timing model on this path; they are not the same corner.

## 3. loop_path s4 at SLOW_MAX (v29 and v30 ship this route): a gsplit artefact

| run | bench clock | netlist | result |
|---|---|---|---|
| farm pc_slowmax.txt (tripcut_a/92, tripfuse_a/92) | 12 ns | gsplit | HANG, fsm=3 (S_WAIT_ACK), prepcyc=0, completed=0 |
| lp/sm/split12 (p_corner's exact run) | 12 ns | gsplit | HANG, **byte for byte the farm's line** (t=1706779999) |
| lp/sm/whole12mon | 12 ns | **whole** | **DONE**, completed 2, latmin=latmax 855 cycles, prepcyc 32, mism_st 2, ill 0 |
| lp/sm/split24 (+MEMDUMP) | 24 ns | gsplit (0 pins fail at 24 ns) | DONE, **the 3 arrays = memexp.txt** (scripts/memcmp.py) |
| lp/sm/whole12md (+MEMDUMP) | 12 ns | whole | DONE (same line as whole12mon); arrays: mem 0 1000 / 1000 words = memexp, mem 1 first 763 / 1000 = memexp, then stopped (the gate-level AXI dump runs at ~65 words a minute) |

So the whole netlist at 12 ns does not hang. Only gsplit does. Why (lp/sm/split12mon, split12busy):
- gsplit's static check at 12 ns flags 2 harness flop pins at SLOW_MAX (bridge_i.bucket_q[1] D -750 ps, and one at
  -82 ps: the latency histogram). It then keeps their fan-in cones at gate level (170 "timing" cells).
- One of those kept cells is LUT c_001569 (net n2059 = !bctrl_rst & !n2710). The cycle model ALSO reads n2059: it is
  an input of bench_busy's clock-enable LUT (c_002062, net n2608), which stays in the model.
- The model reads a gate-level net at the edge and once more at half the period (6 ns), and drives its comb outputs
  then. At SLOW_MAX n2059 settles later than 6 ns after the edge, and the pulse it carries lasts one bench cycle. The
  model never sees it. bench_busy's CE (n2608 at the flop pin, w12816) never rises in the gsplit run (no event in
  505.5-506.7 us), while in the whole netlist n2608 is 1 from 505564292 to 505574690 and bench_busy rises at 505568277.
- With bench_busy stuck at 0 the FSM still walks IDLE -> PREP -> ISSUE -> WAIT_ACK (st is in the model), but every
  counter is gated by bench_busy (prepcyc 0, cycles 0, completed 0) and the batch never ends: fsm=3, HANG.
- The exact miss (lp/sm/split12busy2, monitor lp/mon_busy2.v): bench clock edge at 505555000; bctrl_start rises at
  505556277; gate net n2710 rises at 505559805 and n2059 falls at **505561040**. The model re-reads gate nets at
  505555000 + 6000 = **505561000**: 40 ps too early, it still sees the old n2059. At the next edge n2059 is right, but
  the model drives its outputs only at the half period again (505573000), when n2059 has already gone back
  (505571438). So the model's bench_busy CE output (mo_n2608) never becomes 1.
- At 24 ns no pin fails, no cell is kept for timing, n2059 is in the model, and the run is right.

This is a defect of gsplit's split, not of the circuit: gsplit's timing check moves cells to gate level without
checking that the model's own readers of those cells see them settle by half the period. It shows only where some
harness flop fails 12 ns, i.e. at SLOW_MAX. research knew gsplit is not faithful where the harness misses 12 ns
(research/tools/corner/whole_rejudge.sh header: ipow s1, image_resize s1, share_test_1 s1), but p_corner.sh has no
whole-netlist recheck and nothing reads its answers.

## 3c. quadrec s4 x2 (suite_v27/108, sdf caad2242, not shipped): the bench FSM again

Rebuilt: spec made with research/tools/suite/mk_board_specs.py (--all --inplace --stagefix --part-env suite_v27.sh) from
the record's x2 auto/ and result_x2.txt (qpart/specs/quadrec_s4.spec: it 1, seed 4, start_1.vh, 3 trims);
board_rebuild.sh in wt1: **sdf caad2242**, trimmed fasm 39b05ba8 (not checkable). Vectors kernels/quadrec/vec.hex.

| run | bench clock | netlist | result |
|---|---|---|---|
| farm pc_slowmax.txt | 12 ns | gsplit | 8 DONE (3 with mism_st=3, one ill 5->7, one ill_rtz), 2 HANG fsm=524 |
| qr/sm/split12 (TBATCH 100 us, not 1.2 ms) | 12 ns | gsplit | the same 10 lines (fields and t= equal up to the first HANG; the HANG lines differ only in cycles / t, from the shorter TBATCH) |
| qr/sm/split24 | 24 ns | gsplit (0 pins fail) | **10 / 10 DONE, 10 / 10 = exp.txt**, mism 0, ill 0 |
| qr/sm/whole12 | 12 ns | **whole** | **the same 10 lines as gsplit 12 ns** (same mism, same ill 5->7, same 2 HANG) |
| qr/hfast/split12 | 12 ns | gsplit (0 pins fail) | kernel at band 1, harness at 0.288: **10 / 10 DONE, 10 / 10 = exp.txt**, mism 0, ill 0 |

gsplit's static check at 12 ns, SLOW_MAX: 16 harness flop pins fail setup, among them **bridge_i.st[0] CE -107 ps**
(the rest: lat_min / lat_max CE, bucket_q D). A late CE on st[0] explains the farm's ill_tr 5 -> 7: S_ACK (101) should
go to S_RTZ (110); st[0] misses its CE and stays 1, so st = 111 = S_NEXT. The two runs of the call then disagree
(mism_st=3), and later batches hang.

## 3d. share_test_2 s2 (v28 ships it, sdf 882f59ef, fasm 25ac3173): the same gsplit artefact

| run | bench clock | netlist | result |
|---|---|---|---|
| farm pc_slowmax.txt (suite_v27/114) | 12 ns | gsplit | 3 / 3 HANG, fsm=3, prepcyc=0, completed=0 |
| st/sm/split12 (TBATCH 100 us) | 12 ns | gsplit | 3 / 3 HANG, fsm=3, prepcyc=0, completed=0 (the farm's signature) |
| st/sm/whole12md (+MEMDUMP) | 12 ns | **whole** | **3 / 3 DONE**, 271 cycles a call, mism 0, ill 0, **every array = memexp.txt** (3 / 3 batches) |

gsplit's static check at 12 ns, SLOW_MAX, on this route: 280 harness flop pins fail setup (down to -1213 ps:
runs_done CE, the latency histogram hist[] CEs, sig), and 560 cells are kept at gate level. nextpnr says 83.07 MHz
(PASS at 83). The whole netlist still completes every call right, so the failing pins are measurement registers, and
the hang is gsplit's (the loop_path mechanism; I did not trace the exact net here).

## 3e. Not rebuilt (same signatures; UNVERIFIED)

- fsm=3 / prepcyc=0 / completed=0 HANG, as loop_path and share_test_2: horner s1 x4 (np_np_cwf_a/5), iterative_sqrt s2
  x4 (x4all_a/82), test_memory_12 s3 u4 (val_build_s3/87). Probably the same gsplit artefact; not run here.
- video_filter s4 (v28 shipped, suite_v27/144): DONE, ill 5 -> 5 (S_ACK held one extra cycle), as a late st CE would
  do (quadrec's 5 -> 7). Probably bench timing; its arrays were not dumped, so the answer is unchecked.

## 4. SLOW_MAX tally of the shipped v28, v29, v30 routes (my own; scripts/tally.py, scripts/shipmap.py)

Method. tally.py reads every pc_slowmax.txt / pc_meas.txt in every farm record (all 12758 rows over all flows: 
tally_rows_any.tsv; v26-v30 only: tally_rows_all.tsv). Per file: BENCHRES count, HANG count, mism_st bit 0 (the two
runs of a call differ), the ill stickies (bits 7 and 3), and odata against the form's exp.txt when the call count
matches and the kernel returns a value. A flag = any HANG, mismatch, ill sticky, wrong answer or no BENCHRES.
shipmap.py takes each flow's shipped list and matches each spec's SDF= to the records' route sdf:
v28 = research/data/suite/board/v28/*.spec (152); v29 = board/v29 + tripfuse/board_cut, board_cutall, board_comp,
board_comprest (229 specs, 185 sdfs; the list v30_adopt/checks.txt names); v30 = research/data/ackscan/routes_scan.tsv
(the "212 v30 shipped routes"). Output: shipmap_any.txt.

Limits. "void" kernels (results in memory): p_corner does not dump memory, so only the flags are checked, not the
answer. "vec!=gate": the period vector is not the gate vector, so there is no oracle line to compare; flags only.

| flow | routes | slowmax rows | right | void, no flag | vec!=gate, no flag | FLAGGED | no record |
|---|---|---|---|---|---|---|---|
| v28 | 152 | 150 | 87 | 37 | 24 | 2 | 2 |
| v29 | 185 sdf (229 specs) | 183 | 113 | 45 | 24 | 1 | 2 |
| v30 | 212 | 187 | 117 | 54 | 15 | 1 | 25 |

meas corner on the same rows: no flag at all (every shipped route DONE, every checkable answer right).

The flagged shipped routes (all void kernels, so sweepA's script skipped them):
- v28 share_test_2 s2, sdf 882f59ef (suite_v27/114): 3 / 3 HANG, fsm=3 (S_WAIT_ACK), prepcyc=0, completed=0.
- v28 video_filter s4, sdf 06f927a7 (suite_v27/144): DONE, but ill=2d80: the FSM stayed 2 cycles in S_ACK (5 -> 5),
  which gen_bench.py's monitor calls illegal. Answer not checkable (void).
- v29 and v30 loop_path s4, sdf 2b72cda4 (tripcut_a/92 and tripfuse_a/92): 1 / 1 HANG, fsm=3, prepcyc=0.
Rebuilt and examined here: loop_path s4 (section 3) and share_test_2 s2 (section 3d): both gsplit artefacts; the
whole netlist at 12 ns completes every call (share_test_2: every array = memexp; loop_path: the part dumped = memexp). video_filter s4: not rebuilt (3e).

No record (never run on the farm, so no p_corner run exists):
- v28: iterative_sqrt s3 427ea2f6 and loop_path s2 804a3b05 (the q-half local reruns, research/data/ceret/qhalf).
- v29: image_resize s4 f21158ee and share_test_2 s2 a81ebe28 (tripfuse/board_comp, "local rerun of tripsplit3_a").
- v30: those 2, and the 23 p8 routes of research/data/pred8v29/specs (built locally): branchloop s1 s2 s4, collatz
  s1-s4, collatz64 s1-s4, ipow s4, iterative_division s1-s4, sqrtsub s1-s4, while_loop_3 s2-s4.

Flagged at SLOW_MAX in v28-v30 tasks but NOT on a shipped list: horner s1 x4 (np_np_cwf_a/5, 11 / 11 HANG, fsm=3),
iterative_sqrt s2 x4 (x4all_a/82, 12 / 12 HANG, fsm=3), test_memory_12 s3 u4 (val_build_s3/87, 3 / 3 HANG, fsm=3),
share_test_2 s4 (forkdd_a/116, ill 5 -> 5), and the matrix routes that FAILed anyway (HANG at meas too).
Older flows have many more (v17-v27; tally_rows_any.tsv), e.g. memsum s1 v26 4 / 5 wrong, brhash s3 v21 2 / 10 wrong.

## 5. Caveats

- Rebuilt bits: share_test_2 s2's trimmed fasm matches its spec. For iterative_sqrt s3, loop_path s4 and quadrec s4
  only the sdf can be checked (nothing records their trimmed fasm). Each rebuilt gsplit 12 ns run reproduces the farm's
  pc_slowmax.txt lines (iterative_sqrt: byte for byte incl. t=; loop_path: byte for byte; quadrec: every field but t=
  and the HANG lines' cycles=, from my shorter TBATCH; share_test_2: the same signature).
- My runs are p_corner.sh's environment step (fullstack_bands.sh) re-typed in scripts/corner_env.sh and
  scripts/corner_sim.sh / corner_sim2.sh (same tools, same bands, same plusargs; +TBATCH shorter on some runs).
- "Harness at 0.288" (hfast) sets every non-bridge_i.udut cell present in the SDF to band 0.288, including the bridge's
  C-elements and the RAMB/DSP of the harness; kernel cells stay at band 1.
- The C-element return gate's -1 ps is a guard-band number; one uniform corner does not test scatter between arcs.
  These runs say only that the circuit works at uniform SLOW_MAX, not that the gate's guard is unneeded.
- Tally: odata is checked only on value-returning kernels with the gate's vector; void kernels and other vectors are
  checked for flags only (HANG, mism_st bit 0, ill stickies).

## 6. Files

- README.md (this), keep/fmax_note.txt (nextpnr's bench Fmax on the 4 rebuilt routes).
- spec/: the specs used (iterative_sqrt_s3_v27.spec made here; loop_path / share_test_2 copied from research;
  quadrec from qpart/specs, made with mk_board_specs.py). rebuild_*.txt: board_rebuild.sh's verdicts.
- scripts/: tally.py, shipmap.py (the tally), corner_env.sh / corner_sim*.sh (the runs), mkmon*.py (monitors),
  memcmp.py (arrays vs memexp.txt).
- tally_rows_any.tsv (every pc_*.txt on the farm), tally_rows_all.tsv (v26-v30), shipmap_any.txt (section 4).
- is/, lp/, qr/, st/: per-run run.log (BENCHRES / MON / BENCHMEM lines), gsplit's *.split.txt (its static timing
  check), monitors (*.v).
- NOT CLEANED UP (my delete commands were refused by the permission system): about 7 GB stays here. Five git
  worktrees of /tmp/bot/repo (wt1, wt2, runs/wt/hl1, runs2/wt/hl2, runs3/wt/hl3), the builds (runs/, runs2/, runs3/),
  tmp/, and the per-run netlists / SDFs / json in is/ lp/ qr/ st/ (*/sm/, */hfast/). To remove:
  `git -C /tmp/bot/repo worktree remove --force <each path>`, then delete runs*, tmp, and the netlist*.v, *.sdf, *.json
  files under */sm and */hfast.
