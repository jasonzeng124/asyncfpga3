# research/data/dynbuf -- Dynamatic with its own timing-driven buffering (fpga20 / fpl22 MILP, CBC) at a swept target CP

Owner item, PROGRAM.md 2026-12-22 22:44 ("Give Dynamatic its best clock"). Helper dynbuf, 2026-12-22/23. SAMPLE ONLY
(5 kernels); the recipe below extends it to all kernels.

## What was measured
For each sample kernel: Dynamatic's circuit with buffers placed by (a) on-merges -- the headline's placement, exactly
research/tools/dyn38/front.sh's call -- and (b) Dynamatic's MILP placements, fpga20 at a sweep of target clock periods CP (fpl22 at
the fpga20 picks' CPs and neighbours, and on memsum at 4 CPs), solved by CBC 2.10.12 with Dynamatic's compile.sh flags (timeout=300 CPU s). Every other step
is front.sh's (cluster dynamatic-opt: canonicalize / hoist, unit impl attrs, lower to hw; dyn_export.py), so the arms
differ only in their buffers (compile.sh also passes target-period to --handshake-set-unit-impl-attr; for these integer
kernels components.json gives every unit one implementation, so that changes nothing). Per arm:
- cycles = sum over the suite call set (front.sh's vectors) of dynamatic_est.py's cycles, every call's result and arrays
  checked against the C (the estimator's Oracle), and the exported Verilog simulated by dyn_vsim.py (results, arrays
  and cycles; 0 differ on every arm reported).
- routed static period P_meas = research/tools/suite/dyn_sta.py (helper sta's DSP / RAMB fill) on the prjxray SDF of
  the route, at the GLS band (0.2305; CARRY4 0.365, SELMUX2_1 0.32, SLICE_FFX 0.40, RAMB18E1 0.30) = the static
  headline's sta_ps column; also SLOW_MAX (band 1) and helper sta's sta_rule corner. Route = build38.sh (toolchain.sh;
  the zero-delay RTL run of the dynsil_top wrapper judged by judge38.py against the C: PASS on every seed-1 route;
  yosys synth_xilinx; nextpnr-xilinx --ignore-loops --freq 250 --timing-allow-fail --seed S); seeds 2-5 re-place and
  re-route seed 1's synthesized netlist with the same flags.
- figure = cycles x P_meas (ns per call set), as research/data/static table37's "Dynamatic cycles x P_meas".
- SELECTION: the best placement per kernel (over every distinct placement, by hw.mlir md5, of every algorithm and CP)
  is picked on placer seed 1 ONLY; the reported figure is the mean over held-out seeds 2-5 for both the picked
  placement and on-merges (so the pick does not choose its own routing luck).

## Toolchain
- nextpnr-xilinx 8eb763d9512916cd ($SHARED/research_tc/npnr_a18; cells/verify/toolchain.sh PASS) for BOTH arms, every
  route (column nextpnr_sha of routes.tsv). The headline's Dynamatic routes (research/data/headline38/dyn_u8ms.tsv) were
  made with nextpnr 6e5d224472232d5d: on-merges here (a18) is faster than the headline's on-merges route of the same
  circuit (memsum held-out P_meas mean 7595 ps vs dyn_u8ms 8929 ps). Compare fpga20 with on-merges WITHIN this table;
  applying the ratio to the headline is an extrapolation across nextpnr binaries.
- dynamatic-opt with CBC: Dynamatic c312dff3 (its BufferPlacement code = the cluster binary's) + its llvm fork b06546b8,
  built out of tree by research/tools/dynbuf/build_dynopt_cbc.sh (DYNAMATIC_ENABLE_CBC=ON). Check: its on-merges output
  equals the cluster binary's byte for byte on all 132 fixtures (cloud/fixtures/frontend, _u4, _p8).
- frequencies.csv (the MILP's per-edge transition counts): research/tools/dynbuf/mkfreq.py, counted on the handshake
  circuit's simulation over the SUITE VECTORS (the calls the figure is measured on). Check: on the C main's call it
  equals Dynamatic's own exp-frequency-profiler (built from the same commit) on 8 / 8 kernels with a cf fixture
  (freq_check.txt); negative control differs. Why not the profiler: the x4 / p8 fixtures have no cf IR, and compile.sh
  profiles main()'s ONE call (ipow's main has 0 loop back-edge transitions: the MILP would see no loop to optimise).
- dynamatic_est.py: + FIFO_BREAK_NONE (tfifo) / FIFO_BREAK_DV models (the MILP emits them; on-merges never does) and
  DYNEST_EXPORT (simulate a given buffered export): dynamatic_est_fifo.patch. Checked against Dynamatic's Verilog
  (fifo_model_check.txt: 9 placements, 0 differ; negative control caught).

## Sample (chosen 2026-12-22 23:47 UTC, before any MILP result)
By kind, one each, from the static headline's 37, each in the form the headline routes it (its dyn38 front; on-merges
here = that front's hw.mlir / export byte for byte, cycles = dyn_u8ms.tsv's):
collatz (tight loop; frontend_p8 / front_p8), memsum (memory loop; frontend / front), ipow (multiply / DSP;
frontend / front_v20), fir (memory + multiply, the largest cycle count; frontend / front_v22), fold64 (an x4 form;
frontend_u4 / front_u4).

## Results (sample, 2026-12-23; table.md section A; figure = cycles x P_meas, mean over held-out seeds 2-5)
kernel  | on-merges: cycles, figure | pick (seed 1)  | pick: cycles, figure | factor | ours / Dyn static (table37 -> pick)
memsum  | 521,  3957 ns             | fpga20 CP 6    | 107,   781 ns        | 0.197  | 0.417 -> 2.48
fir     | 7004, 48800 ns            | fpga20 CP 3    | 2012, 11421 ns       | 0.234  | 0.564 -> 2.48
ipow    | 751,  8563 ns             | fpl22 CP 2     | 1015,  4661 ns       | 0.544  | 0.227 -> 0.53
fold64  | 139,  4525 ns             | fpga20 CP 32   | 108,   3551 ns       | 0.785  | 1.004 -> 1.32
collatz | 243,  7058 ns             | fpga20 CP 100  | 226,   5871 ns       | 0.832  | 1.044 -> 1.42
- factor = pick / on-merges, both arms routed by the same nextpnr and timed by the same STA: the measured number. It is
  the same at the matched margin (cycles x sta_rule x 1.03): 0.197 / 0.233 / 0.545 / 0.785 / 0.832.
- The last column puts table37's "ours ship" over the pick's figure. It mixes two nextpnr binaries on Dynamatic's side
  (table37 used 6e5d, here a18): read it as an indication only. At the matched margin it is 0.362 -> 2.18 (memsum),
  0.490 -> 2.21 (fir), 0.197 -> 0.47 (ipow), 0.872 -> 1.16 (fold64), 0.908 -> 1.25 (collatz).
- Where it comes from: CYCLES. On-merges serialises memsum's and fir's loops on the multiply / memory latency (memsum ~6
  cycles per iteration, fpga20 1.05: its transparent FIFOs let the loop run at II 1); fir 7004 -> 2012. ipow's pick
  trades cycles (751 -> 1015) for period (11.4 -> 4.6 ns; 101 buffers, LUTs 933 -> 1950). fold64 and collatz
  gain on both (139 -> 108, 243 -> 226 cycles). The MILP's CP is in Dynamatic's own unit-delay model: the picks span CP 2
  to 100, and a too-small CP multiplies cycles (collatz CP 4: 3112 cycles; fold64 CP 4: 959).
- Picks: chosen on seed 1 over 57 distinct placements (8-15 per kernel incl. on-merges; every distinct placement routed at seed 1
  except collatz fpga20 CP 8, pruned: even at half the smallest collatz period its figure would lose). The held-out
  P_meas of every pick is above its seed-1 P_meas (memsum 6754 -> 7303 ps, fir 5036 -> 5676, ipow 4576 -> 4592, fold64
  30793 -> 32883): the selection's luck, which the held-out seeds remove. Grid edges: ipow's pick sits at CP 2;
  fpl22 at CP 1.5 is infeasible (Dynamatic's MILP: "The model is infeasible!"). collatz's pick is the largest CP tried
  (100, above its model critical path): CP 48 gives the same buffers and cycles; not extended.
- MILP: CBC optimal in seconds on memsum / fir; ipow and fold64 / collatz often stop at the 300 CPU-s limit (compile.sh's
  timeout; CBC returns its incumbent, as Dynamatic does). fpl22 won only on ipow.
- Checks on every placement: estimator answers = the C (all calls), dyn_vsim of the exported Verilog 0 differ (on 9 arms
  only with build38.sh's always_comb copy: iverilog's time-0 x on @(*) blocks, first call), judge38 RTL PASS on every
  seed-1 route. Routed GLS (gls38.sh + sweep38.sh, ANNOTATE_DONE, 0 SDF warnings) of three seed-1 routes at their static
  period PASS, at half of it FAIL (gls_check.txt): memsum fpga20 CP 6, ipow fpl22 CP 2.5 and CP 2 (the pick).
- sta's final STA vs its 00:41Z version: identical on kernels without DSPs; on fir / ipow up to +6 % (fir on-merges
  6629 -> 6968 ps); the picks do not change; factors move by <= 0.01 (table.md B).

## NOT shown
- Not the whole suite: 5 kernels, chosen by kind. The other 32 + validation kernels need the recipe below.
- Not npnr_a21 (PROGRAM 4.2's binary since v32): every route here is npnr_a18 8eb763d9512916cd. Helper sta found a21 =
  a18 (fasm identical) on a Dynamatic netlist; not re-checked on these.
- No board run; no GLS of the fir / fold64 / collatz picks, of held-out seeds, or at the slow / fast corners; no hold
  check; no clock uncertainty / sign-off columns (sta's sta_so_*); no GLS edge (PROGRAM 4.1: no new edge searches).
- Frequencies from the suite vectors, not compile.sh's single main() call (justified above); a different profile could
  move the MILP's choice.
- Our side unchanged: "ours ship" is table37's; the ratio column is an indication across nextpnr binaries.
- Dynamatic's own speculation, LSQ kernels, floating point: not in the sample.

## Files
- table.md: table.py's output (the sample table).
- arms.tsv: every arm (kernel, algorithm, CP, buffers by type, cycles, MILP wall time, hw md5, vsim note).
- routes.tsv: every route (kernel, arm, seed, nextpnr period, P_meas, P_smax, LUTs, RAMB18, DSP, nextpnr sha, untimed
  census, sta_rule).
- freq_check.txt, fifo_model_check.txt, pin_check.txt, gls_check.txt: the checks above.
- picks.log: every queue / pick / prune decision with its time (date -u).
- dynamatic_est_fifo.patch: the estimator patch (research/tools/suite/dynamatic_est.py).
- requests_NOT_FILED/dynbuf_all.sh: farm request draft for all kernels (NOT filed).
- research/tools/dynbuf/: build_dynopt_cbc.sh, front_milp.sh, mkfreq.py, freq_check.py, route_arm.sh, worker.sh,
  table.py, collect.py, farm_task.sh.

## Recipe: all kernels
1. Build (once per node; /tmp does not survive a requeue): `research/tools/dynbuf/build_dynopt_cbc.sh SRC BUILD 2`
   (~70 min at -j2 after the ~2 GB sparse clone; needs network, clang 18, ninja). Check its on-merges output against
   the cluster binary on the fixtures (`front_milp.sh K FIXROOT OUT on-merges` vs `$SHARED/dyn38/<front>/K/hw.mlir`,
   cmp) before any MILP run.
2. Per kernel K, in the form the static table routes it (its dyn38 front -> fixture root: front, front_v20, front_v22 ->
   cloud/fixtures/frontend; front_u4 -> frontend_u4; front_p8 -> frontend_p8; ...):
   `mkfreq.py K FIXROOT runs/K/freq_vec.csv` (the suite vectors; front_milp.sh's case list chooses them), then
   `front_milp.sh K FIXROOT runs/K/om on-merges` (must equal the staged front) and
   `front_milp.sh K FIXROOT runs/K/fpga20_CP fpga20 CP runs/K/freq_vec.csv` over a CP grid. Grid: the MILP's CP is in
   Dynamatic's own unit-delay model (components.json), not routed ns. The sample's picks were CP 2 (ipow, fpl22), 3, 6,
   32 and 100 (fold64 / collatz, whose model critical paths are 64 / 108 ns); placements stop changing in kind above the
   model's critical path (memsum: CP >= 6 all 107 cycles). Grid: 2 2.5 3 4 5 6 8 16 32 64 100, fpga20 and fpl22 (fpl22
   won only on ipow); extend at an edge until Dynamatic reports the model infeasible.
   MILP time: memsum seconds; ipow CP 3 / 4 hit the 300 CPU-s limit (CBC returns its incumbent, as Dynamatic does).
3. Route every DISTINCT placement (hw.mlir md5) at seed 1: `route_arm.sh runs/K/ARM K runs/K/ARM/route 1` (build38.sh:
   toolchain.sh, judge38 RTL check against the C, synth, route; prjxray SDF; dyn_sta.py). worker.sh runs a job list of
   "front ..." / "route ..." lines with 2 workers (claims, dedupe by hw md5, later seeds wait for seed 1's netlist).
   Pin to the core budget (`taskset -c`): nextpnr-xilinx runs 16 threads by default.
4. `table.py runs` picks the best placement per kernel on seed 1; route the pick and on-merges at seeds 2-5
   (`queue_best.sh K`); report table.py's held-out figure (mean over seeds 2-5, cycles x P_meas) and its ratio to
   on-merges'. collect.py writes arms.tsv / routes.tsv.
5. On the farm: the routes only (the farm image has no Dynamatic / CBC): stage each distinct placement as a front dir
   with a sha256 manifest, write tasks.tsv, file requests_NOT_FILED/dynbuf_all.sh (draft; time from the sample's route
   times x 3).
Cost on this node (2 CPUs, shared, load ~90 / 16): a route is 0.5-2 min (memsum, fir, ipow) to 5-11 min (collatz p8,
fold64 x4); a MILP is seconds to 6 min.
