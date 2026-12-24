# dynedge, milp_next1 follow-up (helper dynedge, final report received 2026-12-24 before 15:07Z; written by the main session from its message)

Every routed number: nextpnr e5015ac1c00ecc25 (npnr_a21, toolchain.sh rc 0), dynsta patch set 902edb1d502b.

**Fixture drift.** Flow v33 (a909b5f2861, 12-23) changed the fixtures of binary_search, ns_search, prime, expint 7 min after
the MILP sweep commit 3be9f8fd2ec. dynbuf_milp_next1's body reads FIXROOT/<k>/comp/handshake_transformed.mlir from its own
checkout (02396e6dce7); its input check does not cover it. Task 10 (binary_search fpga20 CP 12) came back ok on v33's
circuit (71 buffers, 1135 cycles; on the front's own fixture the same arm gives front__fpga20_16's hw, 12 buffers, 558
cycles); task 19 (ns_search fpga20 CP 12, 24) failed in 0.01 s (Dynamatic's CFG check). dynbuf_milp_l3600a (728b14cd47a)
ran expint's 11 arms (milp_out_l3600) on the v33 fixture too: cbc_resolve must not use them.

**Guard.** research/tools/dynbuf/fixture_guard.sh: PASS only if the fixture's on-merges hw.mlir equals the staged front's
byte for byte. On next1's 37 tasks as the farm saw them: 35 MATCH, DIFFERS on exactly 10 and 19. test_fixture_guard.sh PASS
(1 positive, 3 NEGs; re-run by the main session at apply).

**table_all.tsv is not affected** (keep/next1/table_all_rows_check.txt): no route / collect body reads FIXROOT/<k>/comp/*
(code read, non-comment lines; each row routes the staged front / placement, sha256-checked against fronts_manifest.sha256);
every milp_out arm of the 4 kernels came from local runs at 08:38Z 12-23 (before v33 landed 09:00Z) or dynbuf_milp at
3be9f8fd2ec, where fixture_guard MATCHes for all four (DIFFERS at df022634787). Per kernel: binary_search MATCH (pick
front__fpga20_8, 572 cycles; om 1653), ns_search MATCH, prime MATCH, expint MATCH for milp_out (milp_out_l3600 DIFFERS).
Not checked: no route row re-run.

**Done.** stage2 for real (tools 8b3ef2da5c3) on milp_out without the 3 drifted arms: arms 1771 -> 1832 (57 ok, 4 infeasible
at CP 1.5: digitdiv, digitsum, ipow, single_loop), 33 new placements in $SHARED/dyn38/front_milp, 0 existing rows changed,
3 rep/alt flips. RTL port scan of the 13 new store placements: 6 default, 7 port B, 0 refused. Manifest sha256 -c over 93813
lines rc 0 (NEG rc 1). The 3 drifted tarballs: moved by the main session to $SHARED/dyn38/milp_out_drift/ (12-24, before 15:07Z).

**Filed with this report:** dynbuf_next1a (4 x8 rows, 32G, 90 min), dynbuf_next1b (29 rows, 16G, 330 min; start-test row 26
test_memory_10 fpl22_82 VAL + port B OK, so_slow 14420, ctl ok/ok, ANNOTATE_DONE, 0 SDF warnings, 1:33, 1.8 GB),
dynbuf_milp_next1fx (tasks 10 / 19 on research/data/dynbuf/fixhist/<kf>, body runs the guard; start-test task 2 OK 2/2,
task 1 OK no new placement, NEG on task 19's v33 fixture FLOW-FAILED in 0.2 s). Projected 13.2 + 0.4 core-h.

**After next1fx lands:** stage2.py scope_all.tsv milp_out front_milp research/data/dynbuf (expect +2 ns_search placements;
binary_search CP 12 only extends fpga20_16's arms); part_times.tsv + header_vars_next1fx.txt; mkreq.py new ... --wave-name
next1fx.

**Prediction misses:** P5 missed the fixture drift; P7 put task 1's wall at 5-7 min (6 s). P6 and the rest of P7 held.
**Not shown:** 32 of the 33 next1 rows unrouted; wave new has no GLS sample row; the RTL scan is zero-delay; the guard
compares on-merges hw.mlir only; nothing re-runs expint's milp_out_l3600 arms.
Keep: $SHARED/helpers/dynedge/keep/ (MANIFEST.txt, 165 files with md5s).
