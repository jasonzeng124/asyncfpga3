# perline64: fold64 s1, the body line UXORI7 on its own below the edge rung d4 (M10, a measurement of the edge metric)

Question (M10): how far below its edge-rung length can fold64 s1's fused body line UXORI7 go and still pass the farm's
edge judge, with every other line held at the edge rung d4? This measures the edge metric. It does NOT propose
shipping a shorter line.

Method: research/data/trace38/perline.sh, adapted (perline64.sh). Rung d4 of the edge task research/data/tripfuse/
local_comp2_t1 (edge=d4 first_fail=d5, cyc_edge 788, lat_edge 4128, nextpnr 8eb763d9512916cd), with only
BD_SZ_BRIDGE_I_UDUT_UXORI7 changed (81 at d4, 90 shipped). Bits come from mkrung.sh (LUT INIT re-tap only) applied to trace38's
INPLACE rebuild of the route (sdf 5c7e9768 = spec). The judge is edge_task.sh's: margin_gate.sh at meas, GATE_TBATCH
62784 ns (from the edge task's log), +META_SEED for META > 0. Expected values come from the C:
research/tools/suite/oracle.sh fold64 < kernels/fold64/vec.hex (edge_task.sh section 2; equal to kernels/fold64/vec.exp).
Toolchain: npnr_a18, toolchain.sh PASS, nextpnr 8eb763d9512916cd (toolchain.txt). Worktree at 55d65747c9.
The search (bisect64.py) uses at most 3 judges at once and follows edge_task.sh's walk: judges below a failure are stopped.

Control (MEASURED): UXORI7 = 81 gives the d4 fasm 0adfa88f, PASS 10/10, cycles 788, lat_sum 4128. That is the edge task's
d4, and its per-batch cycles/latmin/sig/odata are identical to trace38's out/fold64_s1_d4.benchres.txt.

## Results (perline64.log; table64.py; runs/UXORI7_L_mM.txt has each run's verdict, bits md5, tap and BENCHRES)
| UXORI7 | META | verdict | cycles | lat_sum ns | fasm | call 2 latmin | ns / main iteration vs 81 | wrong batches |
|---|---|---|---|---|---|---|---|---|
| 81 | 0 | PASS 10/10 cycles 788 VERDICT: EQUIVALENT  | 788 | 4128 | 0adfa88f | 206 | 0.00 | - |
| 60 | 0 | PASS 10/10 cycles 696 VERDICT: EQUIVALENT  | 696 | 3576 | 72443f68 | 171 | 6.67 | - |
| 40 | 0 | PASS 10/10 cycles 610 VERDICT: EQUIVALENT  | 610 | 3060 | 4993d901 | 140 | 12.57 | - |
| 37 | 0 | PASS 10/10 cycles 592 VERDICT: EQUIVALENT  | 592 | 2952 | da5e46aa | 133 | 13.90 | - |
| 35 | 0 | PASS 10/10 cycles 584 VERDICT: EQUIVALENT  | 584 | 2904 | ad9a0139 | 131 | 14.29 | - |
| 33 | 0 | PASS 10/10 cycles 578 VERDICT: EQUIVALENT  | 578 | 2868 | 68d62d17 | 128 | 14.86 | - |
| 32 | 0 | PASS 10/10 cycles 573 VERDICT: EQUIVALENT  | 573 | 2832 | feb41192 | 126 | 15.24 | - |
| 32 | 1 | PASS 10/10 cycles 573 VERDICT: EQUIVALENT  | 573 | 2832 | feb41192 | 126 | 15.24 | - |
| 31 | 0 | PASS 10/10 cycles 572 VERDICT: EQUIVALENT  | 572 | 2832 | c7daf0ca | 126 | 15.24 | - |
| 31 | 1 | STOPPED (wrap-up requested by the coordinator 23:41Z; M10 closed) | - | - | - | - | - | - |
| 30 | 0 | ValueError: invalid literal for int() with base 16: 'X' | - | 2808 | 7a1a6598 | 124 | - | 2:X(sig=xxxxXXXX)+X(mism_st=X)+WRONG(xxxxXaXX!=1bd57a02) |
| 20 | 0 | STOPPED (tool error at [(30, 0)]) | - | - | - | - | - | - |
| 10 | 0 | STOPPED (tool error at [(30, 0)]) | - | - | - | - | - | - |

- **Lowest PASS at META 0: UXORI7 = 31.** That is 50 elements, or 62 %, below the d4 length of 81. **First FAIL below it: 30.**
- META 1 passes at 32 (cycles 573, the same as its META 0 run). Not run: META 1 at 31 (started, then stopped at the
  coordinator's 23:41Z wrap-up) and META 2 at any length. So the edge_task-style confirmation (META 0, 1 and 2) of 31 is
  incomplete. Measured: META 0 at 31, and META 0 + META 1 at 32.
- Monotone throughout: each length from 31 to 81 that was judged passes, and 30 fails. 20 and 10 were stopped when 30
  failed (edge_task.sh's batch rule). Their log line reads "tool error" because the first scheduler version took the
  crash described next for a tool error.
- **The failure mode at 30 (the failing control):** batch 2 is the only failing batch. It is call 2, v = 0x7fffffffffffffff,
  so n = 255: 63 main iterations plus 3 remainder trips, the only call with more than 16 iterations. Its result came back
  x (odata xxxxXaXX against the C's 1bd57a02, sig xxxxXXXX, mism_st X). The other 9 calls are right. This is a wrong answer
  (x) from the circuit, not a tool error. **But the judge's verdict line for this run is a crash:** bench_gate.sh's
  verdict printer runs int(mism_st, 16) and raises ValueError on 'X'. edge_task.sh's pass() still counts that as a
  failure, because the verdict is not PASS, but the line loses the n/10 and the cycle count.
  research/tools/eventgraph is a memo key, so this is only reported here, with no patch.
  keep/classify64.py reads each batch directly from the BENCHRES lines.

## Per element and per iteration
- Per element: trace38 measured UXORI7's line alone at 26.12 ns for 81 elements at d4, which is 0.3225 ns per element.
  This bench's own slope on call 2 (63 main iterations) is (206 - 126) latmin x 12 ns / 63 = 15.24 ns per iteration
  for 50 elements, or 0.305 ns per element. That figure is MEASURED, but on the bench's 12 ns grid (+-0.19 ns per iteration).
- ESTIMATE for one main iteration at 31: 37.19 ns (trace38's steady iteration at d4) minus 50 x 0.3225 = 21.1 ns, or
  minus 15.24 = 21.9 ns. Dynamatic's is 18.55 ns. Our iteration would then be about 1.14-1.18x Dynamatic's, instead of
  2.00x. This assumes the iteration's other hops (about 11 ns of handshake) do not change. It was not traced at 31.
- The whole bench, MEASURED at meas: lat_sum 4128 -> 2832 ns (0.686 of the d4 edge) and cycles 788 -> 572.

## What it says for the sizing rule (a lead, not a result)
- The uniform ladder's edge (d4) is not set by UXORI7. d5 failed with UXORI7 at 80, and UXORI7 alone passes down to 31,
  so some other line binds d5. Meanwhile UXORI7 carries about 50 elements (~16 ns per iteration) more than these
  10 vectors need at meas. The shipped 90 is 2.9x the 31, and d4's 81 is 2.6x.
- That gap mixes three things this run cannot separate:
  (a) paths these vectors never exercise, which is the M10 asymmetry; Dynamatic's GLS edge on fold64 is 0.545 of its STA
      period for the same reason;
  (b) the PVT guardband that the meas corner leaves out;
  (c) any pessimism in the rule's own path for the fused 4-round 64-bit region.
  The failure sits on the one long call, which fits a data-dependent carry path.
- HYPOTHESIS, not checked: if the rule composes four rounds of worst-case 64-bit carry in series, part of (c) may be a
  false path. A sizing lead would compare the sizer's path for uxori7 against a vector derived from the C that drives
  the longest carry in each round, at the slow and fast GLS corners. Not done here.

## What is NOT shown
- One route (seed 1) and one placement. Routing scatter across seeds is not measured.
- The meas corner only. There is no slow or fast corner, no guardband (GUARD_LO/GUARD_HI) and no PVT claim. A meas-corner
  pass says nothing about margin on silicon.
- Only the 10 suite vectors. A length that passes them can fail on inputs that exercise longer carry paths.
- META 2 was not run, and META 1 was not run at 31 (see above).
- The per-iteration figure at 31 is an ESTIMATE from trace38's hops and the bench's latmin. It is not a trace.
- Nothing is proposed for shipping. No circuit, size or delay was changed outside these judge runs.

## Files
perline64.sh (one judge), bisect64.py (scheduler v2; sched.aborted1.log is v1's 20 s false start, which never launched
the control), classify64.py, table64.py, perline64.log, sched.log, exp.txt, toolchain.txt, runs/.
