# benchclk (helper, 2026-12-23): saved by the main session from the helper's final message

The bench does not meet its 12 ns clock at SLOW_MAX on most routes, and that caused the 64-cycle drop. But in every route I simulated, the failure changed no verdict. Your reading of a lost carry in the counter is wrong. The fix is delivered as a patch, and its test passes. The harness blocked me from writing REPORT.md, so this message is the report. PREDICTION.txt (14:19Z, addenda 2-6) and keep/ with MANIFEST.txt (128 files, md5s verified) are in `$SHARED/helpers/benchclk/`.

Every number: toolchain npnr_a18, nextpnr 8eb763d9512916cd, `toolchain.sh` PASS. GLS code at 926dc7528f, gensim with the FID flop model.

**1. The drop on twoloops s1 x8** (sdf 74c3cb5c, rebuild matches the farm exactly)
- The latency counter counts correctly: 63 → 64 in every run.
- The corrupted register is lat_min[6]. Its clock-enable path (-142 ps at 12 ns) starts at the state register st[0] and goes through 4 LUTs.
- The state change S_WAIT_ACK (011) → S_WAIT_RES (100) puts a 3.35 ns glitch on that enable. It ends 33 ps after the next clock edge, inside the 241 ps hold window. The data at that moment is 0, because the count is still below 64.
- The FID flop resolves this at random. When it loads, LATMIN reads 64 short unless that run's completion reloads it: batch 2 reads 54 instead of 118, batch 5 reads 31 instead of 95/96.
- This is a synchronous path, not an async input.

**2. Static timing survey** (method in `bench_sta.py`'s docstring, which is in the patch)
- It runs on the netlist the GLS itself simulates, with each route's own SDF, and checks every bench flop (D/CE/sync SR) and the PS7 model's inputs.
- It agrees with gsplit's own check on s1 (8 flop pins) and on twoloops s3 FAST_MIN (the same 2 hold pins).
- 14 routes: 5 x2 (including memory kernels test_memory_12 and crc32buf), 2 x4, 5 x8, 2 p8, 1 u4.

| Corner | Result |
|---|---|
| SLOW_MAX setup | 12 of 14 routes miss 12 ns; only quadrec s4 (+238 ps) and twoloops s2 (+390 ps) meet it. Worst -1681 ps (xorshift s2). Periods needed: 14-16 ns. s1 misses on 9 endpoints, worst -1095 ps |
| FAST_MIN hold | 1 of 14 fails: twoloops s3, synchroniser second stages o_req_l_s -9 ps and i_ack_l_s -6 ps. Others' worst is +3 to +32 ps |
| meas band (s1, xorshift s2) | Needs 7.7 and 8.1 ns, so 12 ns is met. A per-arc bound gives at most 9.3 ns for all 14 routes, so meas runs do not change |

**3. Can a bench timing failure change a verdict?**
- The verdict reads result_hold/o_data_capture, runs_done, bench_done, mismatch_sticky, hold_fallback, hold_valid, sig/cycles, and mem_* on memory routes. It does not read lat_min/lat_max.
- On s1, no failing flop can reach those registers (0 of 338), so only the lat_* columns are corrupted.
- Three routes can reach them:
  - **xorshift s2:** the state register itself fails (st[1] -918 ps, st[0] -277 ps).
  - **test_memory_12 s3:** verdict registers fail directly (runs_done ×20, worst -914 ps; sig ×4).
  - **varshift s1:** an operand register that drives the kernel fails (bench_op1[14] -315 ps).
- So a flip is possible in either direction: a late enable can hide a wrong run (FAIL→PASS) or make a right run read wrong (PASS→FAIL).
- **Observed: no flip.**
  - xorshift s2: PASS 19/19 at 12 ns and at 16 ns.
  - test_memory_12 s3: PASS 3/3 at 12 ns and at 15 ns; kernel window 475071 ps in both.
  - varshift: farm PASS 10/10 at 12 ns.
- **The farm's xorshift s2 SLOW_MAX FAIL 2/19 (kwin_ship/149) is not the bench clock.** It is the gsplit half-period-read artifact. kwin_ship ran 0d5d53cb3f, before ed1103290f landed. HEAD with `GSPLIT_NEG=nohalf` reproduces the farm row exactly (batch 2: 548 cycles, latmin/latmax 270/270, mism_st 6, window 233905 ps). Without it, HEAD passes with a window of 14132609 ps.

**4. Fix: run the bench at a period that meets the corner**
- `bench_sta.py` gives the period: 12 ns if every path meets it, otherwise ceil(1.1 × worst path) in whole ns. `bench_gate.sh` sets the bench clock and gsplit's period to it. `kwin_sum.py` and `suite_one.sh` compute lat as latmin × the period actually used.
- Why this option:
  - The bench clock is the test's to choose, the way any synchronous design is operated.
  - Treating the bench as ideal equipment outside the SDF models no real chip and would hide bench failures.
  - A synchroniser does not fit, because the failing path is synchronous.
- Bench hold failures are only annotated. gsplit already simulates those flops as routed, and making them a FAIL would turn twoloops s3's FAST_MIN verdict into FAIL over a -9 ps margin. That choice is yours.
- **Test** (`keep/test_benchclk.sh`, TEST PASS on the delivered patch):
  - Before: check FAIL 9/11, reproducing 54/118 and 31/96.
  - After: at 15 ns, PASS 11/11 and check PASS 11/11; bench STA and gsplit report 0 failures.
  - Negative control: the patched code forced back to 12 ns fails with the identical drop.
  - Hold negative control: an injected 2000 ps hold defect is caught.
  - Identity: on twoloops s2, which meets 12 ns, base and patched give the same run.log apart from two path strings, and the same verdict.
- **Effect on the farm's lat_* columns:**
  - The kernel window is unchanged on all 4 routes I simulated.
  - lat_meas is unchanged.
  - lat_smax becomes the sum of latmin × the bench period on the 12 of 14 routes that need more than 12 ns: s1 goes from 4248 to 5895 ns, xorshift s2 from 15036 to 15296 ns, test_memory_12 from 612 to 630 ns.
  - lat_runs_differ can now show one-cycle spreads from clock phase: s1 drops from 2 to 1, xorshift s2 rises from 0 to 2.

**Not shown:**
- Nothing is from silicon. nextpnr reported the bench clock closing at 87.96 MHz on s1, while the prjxray SLOW_MAX model needs 13.1 ns. I did not settle which is right.
- The mechanism is traced on one route and the verdict A/B on three more. The other 10 routes are static timing only.
- FID resolution is random with fixed seeds, so a PASS does not prove those paths can never flip a verdict. Their worst paths start from registers the host sets before the batch (bctrl_rst, n_runs).
- The static check leaves out RAMB18/DSP pins, async reset recovery/removal, real PS7 timing and clock uncertainty. The 10% margin is a choice, not derived from scatter.
- Dynamatic's bench and the `gen_bench.py` RTL were not touched.
- Three of my predictions were wrong: the readback hypothesis, the counter-carry hypothesis, and the expectation that HEAD would reproduce the farm's xorshift FAIL.

**How to land:**
1. `git apply keep/benchclk.patch`. `apply --check` passes on 926dc7528f, and the patched files and their dependencies are unchanged through f311221799.
2. Because `bench_gate.sh` and `cells/gls/ps` are memo keys, land it only when no AUTO_CKPT flows are in flight.
3. Rerun `test_benchclk.sh` (about 7 minutes) with the twoloops s1 hardware from `board_rebuild.sh` (`BQ_FASM_REPORT=1`).
4. `gs_task.sh` and the other callers hard-coding 12 ns only run at meas, so they are unaffected.
5. Re-judge the kwin_ship SLOW_MAX rows: they predate both the half-period-read fix and this one.

Worktrees and run trees are removed and pruned.
