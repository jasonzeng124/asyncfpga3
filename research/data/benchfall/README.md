# helper benchfall: the bench's request fall inside our kernel window (weekly review 2026-12-24 16:20, item 1b)

Helper benchfall of cluster-research-34200543-1. Started 2026-12-24T16:56Z; PREDICTION.txt written 17:03:42Z, before any
run. This README: 2026-12-24T19:59:20Z (date -u). Nothing here is committed: the main session commits.

## Result in one paragraph

**The bench's own request-fall latency is the clear path, 1.8-4.3 ns at SLOW_MAX (1.0-2.0 ns at meas).** It reaches the kernel window only on calls where the fall is on the critical chain. There an ideal bench (request dropped at the bridge's acknowledge, GLS force, nothing else changed) saves exactly that clear path; everywhere else it saves 0.

Per kernel, SLOW_MAX, mean [min..max] over 4 seeds, uncorrected -> bench fall out:
- test_memory_12 x2: 466.3 [442.2..486.7] -> the same (0 on every call, slack 2.4-5.8 ns).
- while_loop_3 p8: 966.7 [948.8..996.9] -> the same (0, slack ~40 ns).
- test_memory_10 x2: 1138.7 [1117.6..1159.8] -> 1131.0 [1109.8..1152.0] ns, -0.68 % [-0.71..-0.63]. That is -2.42..-2.68 ns on each of its 3 calls with 2-3 trips, and 0 on the 4 others.
- varshift u4: 5609.6 [5428.0..5756.1] -> 5604.9 [5424.5..5750.1], -0.08 % [-0.10..-0.07] (2 of 10 calls).
- quadrec u8: -0.31 % [-0.39..-0.26] (4 of its 7 vectors with n <= 5 measured; the 3 long calls counted 0 because vvp does not get through them).

At meas: test_memory_10 -0.71 % [-0.73..-0.67]; test_memory_12 and while_loop_3 0 (quadrec and varshift not run).

The review's "+20-28 ns per looping call" is request rise -> fall. Here that span is 11-191 ns, and it is the kernel acknowledging its inputs: `start` comes last. It is not bench time. Two checks support this:
- The NEG (+50 ns on the bench's fall) can fail and lengthens exactly the calls the model says: by 50 ns - clear path where the fall is critical, by less where there is slack.
- A per-input bench (each input's request dropped at its own ack) is no faster than the ideal bench on the two kernels tested, with positive controls.

(b), the clear path read from one trace, matches (a) to the ps only on the critical calls. Elsewhere it overstates (1.3-2.4 % of the window on test_memory_12 / while_loop_3, where (a) is 0), so (a) is recommended: one vvp run per corner (the body patch).

**Headline: 1.8685 -> 1.8679 (x 0.9997); the review's 1.754 -> 1.7535, not 1.67-1.70.**

Routed numbers:
- nextpnr m11 2dc4edc13efbf58f (wave 2: quadrec, varshift, while_loop_3, test_memory_12);
- nextpnr a21 e5015ac1c00ecc25 (test_memory_10).

Every rebuilt route equals the farm's in SDF and trimmed fasm md5, and its base GLS equals the farm's kwin to the ps.

## What the bench does on the request's fall (read from the code, then measured)

`cells/hw/gen_bench.py` lines 684-691 clear the bench's request flop asynchronously on the kernel's acknowledge:

    wire req_clr = i_ack_pl | ~aresetn;
    always @(posedge aclk or posedge req_clr) if (req_clr) req_core <= 1'b0; ...
    assign i_req_pl = req_core;

`i_ack_pl` is the output of the bridge's C-tree (`bridge_i.ufork`, a `bd_fork`) over the acks of every kernel input
(the data args, the memStart controls, `start`). So the request falls when the last kernel input acknowledges, then the
C-tree (0.4-1.4 ns at SLOW_MAX), then the bench's own **clear path**: route -> `req_clr` LUT -> route -> the flop's SR ->
Q. No synchronizer and no aclk edge sit on this path. trace37 calls it "the bench's synchronized four-phase"; the RTL
says otherwise. gsplit keeps this flop and its async-SR cone at gate level, so the routed GLS simulates the fall with
routed delays.

The review's "+20.4 to +28.5 ns per looping call" (trace37/38, research/data/kwin/README.md M11) is request rise ->
request fall. Measured here, almost all of that is the kernel acknowledging its inputs (kernel time). On test_memory_12,
for example, the kernel's store joins hold `start` for 84-98 ns at SLOW_MAX. The bench's own part is the clear path,
1.8-4.3 ns at SLOW_MAX (1.0-2.0 ns at meas).

## Method

**(a) Ground truth: an ideal bench, in the routed GLS.** The netlist, SDF and bits are the same, and nothing in cells/rtl
or the kernel changes. `benchfall_mon.py` (= keep/gen_bf_mon.py) is a `PS_MON_GEN` monitor. It finds three nets of the
decoded netlist by gen_kwin_mon.py's rule:
- the request flop's Q (whose D is yosys' `$0\req_core`);
- the C-tree's output (the driver of `bridge_i.i_ack_pl`);
- `core_o_req` (the window's end).

It also finds the flop's SR net and TCKQ, and refuses to run unless the flop has an async SR. Modes:
- `probe`: no forcing. Prints, per call, the request's rise and fall, the C-tree's rise, each kernel input's ack, and the
  clear path (`srr + TCKQ - 1 - iack`: the SR pin's rise plus SR->Q in prims.v's GLS_FID model, minus the C-tree's
  rise). Checked against the fall the kernel saw (`reqf - iack`): equal to the ps on every probe run.
- `ideal`: at the C-tree's rise (request high), `force` the request's Q net to 0. Release it 40 ns later, below the
  shortest time to the bench's next request and far above the clear path. After the release, Q must read 0, since the
  real flop has been cleared by its own SR; otherwise it prints `BFALL-ERROR`. The force propagates through the routed Q
  net's interconnect, so the kernel still sees the request's route delay. What is removed is exactly the clear path.
- `hold=50000` (**NEG**): at the C-tree's rise, force Q to 1 for 50 ns, so the bench falls 50 ns after the acknowledge
  instead of one clear path after it. The kernel's window must lengthen wherever the fall is on the critical chain. That
  also measures the fall's **slack** per call: base window - (base fall time + the fall -> done chain read from the NEG
  run).

The runs reproduce v34_build.sh step (c) exactly: margin_gate.sh at the corner, GATE_STOP_FIRST=1, GATE_TBATCH=1200000,
the farm task's exp.txt / memexp.txt (from the C), and GATE_NRUNS = the farm's n_runs. The generator refuses a
`mon_gen.v` by name, so the monitor runs fall back to vvp; vvp matches gensim to the ps on every route probed. Per call:
run 1 of each vector (kwin_sum.py's rule).

**The correction (benchfall.py), per call:** `corrected = min(base, max(ideal, base - clrpath))`. That is the ideal
bench's window, never longer than the normal bench's, and never shorter than it by more than the bench's own clear path.
No other time is attributed to the bench. benchfall.py refuses (bf_status != ok) on:
- different batch or run counts;
- a call without a clear path;
- `BFALL-ERROR`;
- a forced count that is not one per call;
- `KWIN req=none`.

**(b) The cheap way, from one trace.** Per call, the time the kernel "waits on the request fall" as a single trace can
show it:
- (b1) the clear path, `reqf - iack`;
- (b2) the review's quantity, request rise -> fall.

A single trace cannot show whether `done` depends on the fall. A second run that moves the fall can (the ideal or the
NEG).

**Sample.** The 5 kernels at their shipped v34 forms, on their table seeds:
- quadrec u8 s2-5 (on its 7 vectors with n <= 5: see Cost);
- varshift u4 s2-5;
- while_loop_3 p8 s2-5;
- test_memory_10 x2 s1-4 (one form: seeds 1-4 reported);
- test_memory_12 x2 s2-5.

Each route was rebuilt locally with `research/tools/suite/board_rebuild.sh` from the farm task's spec (seed, start
sizes, trims, MLIR, env, the farm's code commit, INPLACE=1). A rebuild was accepted only if its SDF md5 and trimmed-fasm
md5 equal the farm's (v34_routes.tsv `sdf` / `fasm`), and its base gensim run reproduces the farm's `kwin_<corner>_ps` to
the ps.

**Toolchain.** `cells/verify/toolchain.sh` passed before the builds on both nextpnr binaries used:
- m11 `2dc4edc13efbf58f` ($SHARED/npnr/tc/m11) for wave 2 (quadrec, varshift, while_loop_3, test_memory_12; farm code
  3f55d8614 / 5be548699, flow f2f2d732fa0d);
- a21 `e5015ac1c00ecc25` ($SHARED/research_tc/npnr_a21) for test_memory_10 (wave 1, farm code 76f27c5b1, flow
  4d7c9b50b038).

These are the same nextpnr builds as the farm routes in v34_routes.tsv, and every rebuilt route is byte-identical to the
farm's in SDF and judged bits. Logs: keep/toolchain_m11.txt, keep/toolchain_a21.txt.

## Results

## Per route (run 1 of each vector; ps unless said)

| route | corner | kwin base ns | bench fall out ns | delta ps | calls changed | clear path ps | calls whose request falls inside the window | NEG hold50: sum delta ns (calls lengthened) | slack of the fall, min over lengthened calls ns | req rise -> fall ns (min..max) | ack of the last input ns (which) |
|---|---|---|---|---|---|---|---|---|---|---|---|
| quadrec_s2_u8 (7 vectors, n <= 5) | smax | 1250.800 | 1239.188 | -11612 | 4/7 | 2903..2903 | 7 of 7 | 188.4 (4 of 7) | 0.0 | 33.0..77.9 | 28.7..73.7 (start) |
| quadrec_s3_u8 (7 vectors, n <= 5) | smax | 1195.165 | 1178.121 | -17044 | 4/7 | 4261..4261 | 7 of 7 | 183.0 (4 of 7) | 0.0 | 31.3..73.0 | 26.0..67.6 (start) |
| quadrec_s4_u8 (7 vectors, n <= 5) | smax | 1171.197 | 1157.189 | -14008 | 4/7 | 3502..3502 | 7 of 7 | 186.0 (4 of 7) | 0.0 | 33.3..72.1 | 29.0..67.7 (start) |
| quadrec_s5_u8 (7 vectors, n <= 5) | smax | 1145.804 | 1134.756 | -11048 | 4/7 | 2762..2762 | 7 of 7 | not run | - | 27.6..68.2 | 24.1..64.7 (start) |
| test_memory_10_s1_x2 | smax | 1146.642 | 1139.388 | -7254 | 3/7 | 2418..2418 | 3 of 7 | 142.7 (3 of 7) | 0.0 | 81.5..179.2 | 78.3..175.9 (start) |
| test_memory_10_s1_x2 | meas | 585.894 | 581.961 | -3933 | 3/7 | 1311..1311 | 3 of 7 | not run | - | 62.4..113.9 | 60.6..112.2 (start) |
| test_memory_10_s2_x2 | smax | 1130.665 | 1122.637 | -8028 | 3/7 | 2676..2676 | 3 of 7 | 142.0 (3 of 7) | 0.0 | 81.0..178.1 | 77.8..174.9 (start) |
| test_memory_10_s2_x2 | meas | 578.231 | 574.064 | -4167 | 3/7 | 1389..1389 | 3 of 7 | not run | - | 61.8..113.3 | 60.1..111.7 (start) |
| test_memory_10_s3_x2 | smax | 1117.562 | 1109.834 | -7728 | 3/7 | 2576..2576 | 3 of 7 | 142.3 (3 of 7) | 0.0 | 99.5..191.1 | 96.2..187.7 (start) |
| test_memory_10_s3_x2 | meas | 571.868 | 567.689 | -4179 | 3/7 | 1393..1393 | 3 of 7 | not run | - | 61.8..113.9 | 60.0..112.1 (start) |
| test_memory_10_s4_x2 | smax | 1159.784 | 1151.969 | -7815 | 3/7 | 2605..2605 | 3 of 7 | 142.2 (3 of 7) | 0.0 | 81.6..178.5 | 78.1..175.1 (start) |
| test_memory_10_s4_x2 | meas | 593.527 | 589.342 | -4185 | 3/7 | 1395..1395 | 3 of 7 | not run | - | 62.6..113.6 | 60.8..111.8 (start) |
| test_memory_12_s2_x2 | smax | 442.165 | 442.165 | 0 | 0/3 | 2058..2058 | 3 of 3 | 127.2 (3 of 3) | 5.4 | 87.3..88.7 | 84.4..85.8 (start) |
| test_memory_12_s2_x2 | meas | 225.911 | 225.911 | 0 | 0/3 | 1082..1082 | 3 of 3 | not run | - | 44.7..45.4 | 43.2..43.9 (start) |
| test_memory_12_s3_x2 | smax | 469.206 | 469.206 | 0 | 0/3 | 2524..2524 | 3 of 3 | 135.1 (3 of 3) | 2.4 | 97.2..98.5 | 93.4..94.7 (start) |
| test_memory_12_s3_x2 | meas | 241.658 | 241.658 | 0 | 0/3 | 1341..1341 | 3 of 3 | not run | - | 50.0..50.7 | 48.0..48.7 (start) |
| test_memory_12_s4_x2 | smax | 466.934 | 466.934 | 0 | 0/3 | 2456..2456 | 3 of 3 | 127.4 (3 of 3) | 4.9 | 95.7..97.7 | 92.3..94.3 (start) |
| test_memory_12_s4_x2 | meas | 238.417 | 238.417 | 0 | 0/3 | 1325..1325 | 3 of 3 | not run | - | 48.8..49.8 | 47.0..48.0 (start) |
| test_memory_12_s5_x2 | smax | 486.716 | 486.716 | 0 | 0/3 | 2108..2108 | 3 of 3 | 129.3 (3 of 3) | 4.6 | 99.6..101.1 | 96.7..98.2 (start) |
| test_memory_12_s5_x2 | meas | 249.626 | 249.626 | 0 | 0/3 | 1140..1140 | 3 of 3 | not run | - | 51.0..51.8 | 49.5..50.3 (start) |
| varshift_s2_u4 | smax | 5622.605 | 5617.217 | -5388 | 2/10 | 2694..2694 | 8 of 10 | 299.1 (7 of 10) | 0.0 | 25.1..67.8 | 22.0..64.7 (start) |
| varshift_s3_u4 | smax | 5428.047 | 5424.463 | -3584 | 2/10 | 1792..1792 | 10 of 10 | not run | - | 22.0..57.9 | 19.1..55.0 (start) |
| varshift_s4_u4 | smax | 5756.069 | 5750.115 | -5954 | 2/10 | 2977..2977 | 8 of 10 | 276.5 (7 of 10) | 0.0 | 25.2..63.8 | 21.7..60.3 (start) |
| varshift_s5_u4 | smax | 5631.727 | 5627.943 | -3784 | 2/10 | 1892..1892 | 10 of 10 | not run | - | 22.7..64.6 | 20.0..61.9 (start) |
| while_loop_3_s2_p8 | smax | 948.824 | 948.824 | 0 | 0/7 | 3444..3444 | 7 of 7 | 20.3 (3 of 7) | 39.8 | 11.1..11.5 | 6.3..6.7 (start) |
| while_loop_3_s2_p8 | meas | 486.103 | 486.103 | 0 | 0/7 | 1865..1865 | 7 of 7 | not run | - | 6.0..6.2 | 3.4..3.6 (start) |
| while_loop_3_s3_p8 | smax | 962.147 | 962.147 | 0 | 0/7 | 3714..3714 | 7 of 7 | 10.4 (3 of 7) | 42.8 | 11.3..11.8 | 6.2..6.8 (start) |
| while_loop_3_s3_p8 | meas | 492.624 | 492.624 | 0 | 0/7 | 2039..2039 | 7 of 7 | not run | - | 6.0..6.3 | 3.3..3.6 (start) |
| while_loop_3_s4_p8 | smax | 958.805 | 958.805 | 0 | 0/7 | 1942..1942 | 7 of 7 | 26.1 (3 of 7) | 39.3 | 11.5..12.5 | 8.2..9.3 (start) |
| while_loop_3_s4_p8 | meas | 494.204 | 494.204 | 0 | 0/7 | 985..985 | 7 of 7 | not run | - | 6.2..6.6 | 4.4..4.9 (start) |
| while_loop_3_s5_p8 | smax | 996.923 | 996.923 | 0 | 0/7 | 3213..3213 | 7 of 7 | 17.8 (3 of 7) | 40.9 | 13.3..13.9 | 8.9..9.5 (start) |
| while_loop_3_s5_p8 | meas | 507.678 | 507.678 | 0 | 0/7 | 1723..1723 | 7 of 7 | not run | - | 7.2..7.5 | 4.8..5.1 (start) |

## Per kernel, mean [min..max] over the seeds measured

| kernel | form | corner | seeds | kwin base ns | bench fall out ns | change % | clear path ps (min..max) | NEG hold50 per lengthened call ns |
|---|---|---|---|---|---|---|---|---|
| quadrec | u8 (7 vectors, n <= 5; full kernel: Headline effect) | smax | 2,3,4,5 | 1190.7 [1145.8..1250.8] | 1177.3 [1134.8..1239.2] | -1.129 [-1.426..-0.928] | 2762..4261 | 46.4 [45.7..47.1] (12 calls) |
| test_memory_10 | x2 | smax | 1,2,3,4 | 1138.7 [1117.6..1159.8] | 1131.0 [1109.8..1152.0] | -0.677 [-0.710..-0.633] | 2418..2676 | 47.4 [47.3..47.6] (12 calls) |
| test_memory_10 | x2 | meas | 1,2,3,4 | 582.4 [571.9..593.5] | 578.3 [567.7..589.3] | -0.707 [-0.731..-0.671] | 1311..1395 | - |
| test_memory_12 | x2 | smax | 2,3,4,5 | 466.3 [442.2..486.7] | 466.3 [442.2..486.7] | +0.000 [+0.000..+0.000] | 2058..2524 | 43.3 [42.1..45.0] (12 calls) |
| test_memory_12 | x2 | meas | 2,3,4,5 | 238.9 [225.9..249.6] | 238.9 [225.9..249.6] | +0.000 [+0.000..+0.000] | 1082..1341 | - |
| varshift | u4 | smax | 2,3,4,5 | 5609.6 [5428.0..5756.1] | 5604.9 [5424.5..5750.1] | -0.083 [-0.103..-0.066] | 1792..2977 | 41.1 [14.7..47.3] (14 calls) |
| while_loop_3 | p8 | smax | 2,3,4,5 | 966.7 [948.8..996.9] | 966.7 [948.8..996.9] | +0.000 [+0.000..+0.000] | 1942..3714 | 6.2 [3.5..8.7] (12 calls) |
| while_loop_3 | p8 | meas | 2,3,4,5 | 495.2 [486.1..507.7] | 495.2 [486.1..507.7] | +0.000 [+0.000..+0.000] | 985..2039 | - |

## Per call class (trips from the C; SLOW_MAX; pooled over the seeds measured)

| kernel | class (trips in it) | calls x seeds | (a) ideal - base per call ps, mean [min..max] | (b1) clear path ps | (b2) req rise -> fall ns | NEG hold50 delta per call ns | slack of the fall ns (min) |
|---|---|---|---|---|---|---|---|
| quadrec | trips 0 (0) | 8 | +0 [+0..+0] | 2762..4261 | 27.6..34.3 | 0.0 [0.0..0.0] (6 runs) | none lengthened |
| quadrec | trips 1 (1) | 4 | +0 [+0..+0] | 2762..4261 | 67.9..77.3 | 0.0 [0.0..0.0] (3 runs) | none lengthened |
| quadrec | trips >= 2 (2,3,4,5) | 16 | -3357 [-4261..-2762] | 2762..4261 | 67.9..77.9 | 46.4 [45.7..47.1] (12 runs) | 0.0 |
| test_memory_10 | trips 0 (0) | 12 | +0 [+0..+0] | 2418..2676 | 81.0..99.5 | 0.0 [0.0..0.0] (12 runs) | none lengthened |
| test_memory_10 | trips 1 (1) | 4 | +0 [+0..+0] | 2418..2676 | 178.1..191.1 | 0.0 [0.0..0.0] (4 runs) | none lengthened |
| test_memory_10 | trips >= 2 (2,3) | 12 | -2569 [-2676..-2418] | 2418..2676 | 120.7..124.4 | 47.4 [47.3..47.6] (12 runs) | 0.0 |
| test_memory_12 | trips >= 2 (4) | 12 | +0 [+0..+0] | 2058..2524 | 87.3..101.1 | 43.3 [42.1..45.0] (12 runs) | 2.4 |
| varshift | trips 0 (0) | 8 | +0 [+0..+0] | 1792..2977 | 22.0..26.3 | 0.0 [0.0..0.0] (4 runs) | none lengthened |
| varshift | trips 1 (1) | 4 | +0 [+0..+0] | 1792..2977 | 57.1..66.8 | 0.0 [0.0..0.0] (2 runs) | none lengthened |
| varshift | trips >= 2 (2,3,6,12,40,77,256) | 28 | -668 [-2977..+0] | 1792..2977 | 41.4..67.8 | 41.1 [14.7..47.3] (14 runs) | 0.0 |
| while_loop_3 | trips 0 (0) | 8 | +0 [+0..+0] | 1942..3714 | 11.1..13.3 | 0.0 [0.0..0.0] (8 runs) | none lengthened |
| while_loop_3 | trips 1 (1) | 4 | +0 [+0..+0] | 1942..3714 | 11.1..13.3 | 0.0 [0.0..0.0] (4 runs) | none lengthened |
| while_loop_3 | trips >= 2 (2,10,11,33) | 16 | +0 [+0..+0] | 1942..3714 | 11.1..13.9 | 4.7 [0.0..8.7] (16 runs) | 39.3 |

### Provenance of every route (rebuilt = the farm's route; base GLS = the farm's kwin)

| route | farm task | nextpnr | rebuild sdf / fasm (farm's) | smax base kwin = farm | meas base kwin = farm |
|---|---|---|---|---|---|
| quadrec_s2_u8 | v34w2b_x8/5 | 2dc4edc13efbf58f | b3284e16 / 52f0e4bc (=) | 4341478 = 4341478 | not run |
| quadrec_s3_u8 | v34w2b_x8/6 | 2dc4edc13efbf58f | 6f0fe952 / 82f02a01 (=) | 4337402 = 4337402 | not run |
| quadrec_s4_u8 | v34w2b_x8/7 | 2dc4edc13efbf58f | fd03980d / f3d754c9 (=) | 4444126 = 4444126 | not run |
| quadrec_s5_u8 | v34w2b_x8/8 | 2dc4edc13efbf58f | 20e2a3e7 / aeaa5ef3 (=) | 4260356 = 4260356 | not run |
| test_memory_10_s1_x2 | v34w1s_s/1 | e5015ac1c00ecc25 | 8190941d / 5804797f (=) | 1146642 = 1146642 | 585894 = 585894 |
| test_memory_10_s2_x2 | v34w1s_s/3 | e5015ac1c00ecc25 | ef7ec335 / 52b0cabd (=) | 1130665 = 1130665 | 578231 = 578231 |
| test_memory_10_s3_x2 | v34w1s_s/4 | e5015ac1c00ecc25 | f008eb10 / f07528d8 (=) | 1117562 = 1117562 | 571868 = 571868 |
| test_memory_10_s4_x2 | v34w1s_s/5 | e5015ac1c00ecc25 | 85a0cf38 / e9fa4b6a (=) | 1159784 = 1159784 | 593527 = 593527 |
| test_memory_12_s2_x2 | v34w2_s/17 | 2dc4edc13efbf58f | 4f2d618b / f60b9417 (=) | 442165 = 442165 | 225911 = 225911 |
| test_memory_12_s3_x2 | v34w2_s/18 | 2dc4edc13efbf58f | 4b2647fa / 68941bfd (=) | 469206 = 469206 | 241658 = 241658 |
| test_memory_12_s4_x2 | v34w2_s/19 | 2dc4edc13efbf58f | 9baa9feb / 78cda10c (=) | 466934 = 466934 | 238417 = 238417 |
| test_memory_12_s5_x2 | v34w2_s/20 | 2dc4edc13efbf58f | 40423a90 / dfcee902 (=) | 486716 = 486716 | 249626 = 249626 |
| varshift_s2_u4 | v34w2b_l/1 | 2dc4edc13efbf58f | 43c8d1e9 / c74dafd8 (=) | 5622605 = 5622605 | not run |
| varshift_s3_u4 | v34w2b_l/2 | 2dc4edc13efbf58f | 4f039bc9 / 26e8b25d (=) | 5428047 = 5428047 | not run |
| varshift_s4_u4 | v34w2b_l/3 | 2dc4edc13efbf58f | d919baff / 845aac19 (=) | 5756069 = 5756069 | not run |
| varshift_s5_u4 | v34w2b_l/4 | 2dc4edc13efbf58f | 065a6ed7 / 7ce0db08 (=) | 5631727 = 5631727 | not run |
| while_loop_3_s2_p8 | v34w2_m/13 | 2dc4edc13efbf58f | 6f0ecc79 / d648caae (=) | 948824 = 948824 | 486103 = 486103 |
| while_loop_3_s3_p8 | v34w2_m/14 | 2dc4edc13efbf58f | 15c15fd4 / 75817825 (=) | 962147 = 962147 | 492624 = 492624 |
| while_loop_3_s4_p8 | v34w2_m/15 | 2dc4edc13efbf58f | 9024029e / 9ac076e5 (=) | 958805 = 958805 | 494204 = 494204 |
| while_loop_3_s5_p8 | v34w2_m/16 | 2dc4edc13efbf58f | 6a88bd31 / 354a9054 (=) | 996923 = 996923 | 507678 = 507678 |

## What the per-call numbers say

All figures are run 1 of each vector at SLOW_MAX unless marked meas; the tables follow below.

- **test_memory_12 x2 (s2-5, 3 calls, 4 trips each): 0 at both corners.**
  - The kernel's store joins hold `start` until 84-98 ns after the request rises. The request falls 2.1-2.5 ns later
    (the clear path), at 87-101 ns.
  - The window ends at 147-162 ns, but the fall has 2.4-5.8 ns of slack. The ideal bench changes no window, at SLOW_MAX
    or at meas.
  - NEG: +42.1 to +45.0 ns on every call, as expected for a fall that is just off the critical chain (50 - clear path -
    slack).
- **while_loop_3 p8 (s2-5, 7 calls): 0.**
  - The request falls 11-14 ns after its rise, against 80-337 ns windows, with 39-43 ns of slack. The ideal bench
    changes nothing.
  - NEG: only the 10/11/33-trip calls lengthen, by 3.5-8.7 ns; the others do not move.
- **test_memory_10 x2 (s1-4, 7 calls): -0.68 % [-0.71..-0.63].**
  - On the calls with 2-3 trips (n = 4, 4, 3), the fall is ON the critical chain: the loop's entry guard (a join of `n`
    with a `start` fork output) cannot return to zero before the request falls. The ideal bench saves exactly the clear
    path, 2.42-2.68 ns per call.
  - NEG: +47.3 to +47.6 ns per such call, which is 50 ns minus the clear path, as for a fully critical fall.
  - On the calls with 0-1 trips, the window closes before the request falls (done at 28-121 ns, fall at 81-191 ns):
    0 there.
  - Per kernel: -7.3 to -8.0 ns out of 1118-1160 ns.
- **varshift u4 (s2-5, 10 calls): -0.08 % [-0.10..-0.07].**
  - The clear path (1.8-3.0 ns) is saved on 2 of the 10 calls: n = 3 and n = 2, short calls whose loop exit
    waits on the entry token's return to zero. The long calls (n = 6, 12, 40, 77, 256) and n = 0 / 1 / INT_MIN are
    unchanged.
  - Per kernel: -3.6 to -6.0 ns out of 5.4-5.8 us.
  - NEG (s2 / s4): +14.7 to +47.3 ns on 7 of 10 calls; the slack is 0 on the n = 2 / 3 calls.
- **quadrec u8: -0.31 % [-0.39..-0.26] on the full kernel (4345.8 -> 4332.4 ns mean), from its 7 vectors with n <= 5, with the n = 33 / 64 / 256 calls counted 0 (vvp does not get through them; see Cost). If those 3 calls also lost their clear path, the change would be -0.45..-0.69 %.
  - On the 7 vectors the clear path (2.76-4.26 ns) is saved exactly on the 2-5-trip calls (4 of 7), with slack 0. The NEG costs +45.7..+47.1 ns per such call (50 - clear path), and 0 on n = 0 / 1 / INT_MIN.
  - The short-vector base windows differ from the full run's run-1 windows by 0 to -1.36 ns on 3 of the 7 vectors (the preceding call differs). The comparison is base vs ideal within the same short-vector run.
  - Per-kernel deltas: -11.6 / -17.0 / -14.0 / -11.0 ns (s2-5).**

**Where the review's "+20-28 ns per looping call" comes from.** It is request rise -> request fall ((b2) in the class
table). On this sample that span is 11-14 ns (while_loop_3), 22-68 ns (varshift), 28-78 ns (quadrec), 87-101 ns
(test_memory_12) and 81-191 ns (test_memory_10).
Almost all of it is the kernel acknowledging its last input, `start`. The bench's own share is the clear path,
1.8-4.3 ns at SLOW_MAX and 1.0-2.0 ns at meas, and only where the fall is on the critical chain does any of it reach
the window.

## The per-input bench: is the coupling through the one request bench time?

The bench drives ONE request to every kernel input. An input that the kernel acknowledges early (`n` and `a_start` at
1-2.5 ns) keeps its request high until the last input (`start`) has acknowledged. A per-input bench would drop each
request at its own ack. This was measured with hand-written monitors that force the request's per-sink copies (the
ICBUF outputs of the request flop's Q net; `keep/grp/`, `keep/tm12s2_perarg*.v`, generator `keep/gen_grp_mon.py`):

| route | experiment | run-1 windows ps per vector | delta vs base ps (per vector) | sum delta ps | errors |
|---|---|---|---|---|---|
| test_memory_12_s2_x2 | per-input ideal: a_start's copies fall at a_start's ack + D, start's own copies at start's ack + D | 146723,147721,147721 | +0,+0,+0 | +0 | 0 (PASS 3/3) |
| test_memory_12_s2_x2 | positive control: a_start's copies held 50 ns past their fall | 146723,147721,147721 | +0,+0,+0 | +0 | 0 (PASS 3/3) |
| test_memory_12_s2_x2 | positive control: start's own copies held 50 ns past their fall | 190922,192298,192298 | +44199,+44577,+44577 | +133353 | 0 (PASS 3/3) |
| test_memory_10_s1_x2 | positive control: n's copies (ulink_n_arg1) held 50 ns past their fall | 391529,393673,120709,28649,28028,28028,306026 | +50000,+50000,+0,+0,+0,+0,+50000 | +150000 | 0 (PASS 7/7) |
| test_memory_10_s1_x2 | positive control: a_start's copies (umem_controller1_uhold) held 50 ns | 341529,343673,120709,28649,28028,28028,256026 | +0,+0,+0,+0,+0,+0,+0 | +0 | 0 (PASS 7/7) |
| test_memory_10_s1_x2 | positive control: the end-hold copies (start passed to end) held 50 ns | 341529,343673,120709,28649,28028,28028,256026 | +0,+0,+0,+0,+0,+0,+0 | +0 | 0 (PASS 7/7) |
| test_memory_10_s1_x2 | positive control: the pins merged with start's request (ucmpi0 join, cond_br2, cond_br4) held 50 ns | 390972,393116,120709,28649,28028,28028,305469 | +49443,+49443,+0,+0,+0,+0,+49443 | +148329 | 0 (PASS 7/7) |
| test_memory_10_s1_x2 | per-input ideal (variant i): n's and a_start's copies fall at their own acks + D (acks latched at the C-tree); merged pins at the normal fall | 340972,343116,120709,28649,28028,28028,255469 | -557,-557,+0,+0,+0,+0,-557 | -1671 | 0 (PASS 7/7) |

Reading:
- **test_memory_12 s2.** `start`'s own copies are the critical ones: holding them 50 ns later costs +44.2..+44.6 ns per
  call, and holding `a_start`'s costs nothing. The per-input ideal (each input's copies dropped at its own ack) changes
  nothing. `start` is acknowledged last anyway, so the per-input bench gains nothing.
- **test_memory_10 s1.** Holding `n`'s copies costs +50.0 ns on each critical call, and holding the pins merged with
  `start`'s request costs +49.4 ns, so both are critical. Those merged pins are the entry guard's join of `n` with a
  `start` fork output, and the cond_br's that take a `start` fork output; yosys merged the identical request nets into
  one pin. A faithful per-input bench drops `n`'s and `a_start`'s copies at their own acks, with the acks latched at
  the bridge's C-tree (without the latch the C-element deadlocked, 18:04Z). The merged pins fall when `start`'s request
  does, because the joins need both. That bench saves 0.56 ns per critical call, LESS than the common ideal's 2.42 ns.
  The binding constraint is `start`'s own return to zero, which the kernel holds until it acknowledges `start` at
  78-188 ns. A variant that also dropped the merged pins at `n`'s ack (not physical: it would break the join's
  four-phase) deadlocked and is not counted.
- So on the two kernels examined, the coupling is not bench time: a per-input bench is no faster than the ideal bench
  measured in (a). On the other routes it is bounded by the slack argument (What is NOT shown).

## NEG (+50 ns on the bench's fall): it can fail, and it fails as the model says

The NEG holds the request 50 ns past the C-tree's rise (BF_MODE=hold=50000). It ran on test_memory_12 s2-5,
while_loop_3 s2-5 and test_memory_10 s1-4, varshift s2 / s4 and quadrec s2-4 (on its 7 vectors with n <= 5). Every one of those routes PASSES its vectors (results from the C)
and lengthens its windows:
- test_memory_12: +127.2 to +135.1 ns per route, +42.1 to +45.0 per call (every call).
- test_memory_10: +142.0 to +142.7 per route, +47.3 to +47.6 on each of the 3 critical calls, and exactly 0 where the
  request falls after the window closes.
- while_loop_3: +10.4 to +26.1 per route, 3 of 7 calls, consistent with 39-43 ns of slack.
- quadrec (7 vectors): +45.7 to +47.1 on each 2-5-trip call (50 - clear path), and 0 on n = 0 / 1.
- varshift: +14.7 to +47.3 on 7 of 10 calls.

So the windows do move with the bench's fall where the trace says they should. PREDICTION.txt said "+44-48 ns on
looping calls": right for test_memory_10, test_memory_12 and quadrec's short calls; wrong for while_loop_3, whose fall
has ~40 ns of slack, and for varshift's long calls.

`benchfall.py` given the NEG run as its "ideal" log credits nothing (bf_ideal_longer = every call). Given the NEG run as
its BASE (a 50 ns slower bench), it subtracts exactly one clear path per call and no more (test_benchfall.sh, real
fixture: 569344 - 3 x 2058).

## (b) The cheap way does not reproduce (a)

Per call, from one trace:
- (b1) the clear path: the bench's own fall latency, `reqf - iack`.
- (b2) request rise -> fall: the review's quantity.

Against (a), per call class (table "Per call class"):
- (b1) equals (a) only where the fall is fully critical, to the ps: test_memory_10's 2-3-trip calls (2.42-2.68 ns),
  varshift's n = 2 / 3 calls (1.79-2.98 ns) and quadrec's 2-5-trip calls (2.76-4.26 ns).
- Everywhere else (b1) overstates. On test_memory_12 and while_loop_3 it would subtract 1.9-3.7 ns per call where (a)
  measured 0; that is 1.3-1.5 % of test_memory_12's window and 2.4 % of while_loop_3's. On test_memory_10's 0-1-trip
  calls it would subtract 2.4-2.7 ns where the fall comes after the window closes.
- (b2) overstates by one to two orders of magnitude.

A trace-only rule cannot know whether `done` waits on the fall: test_memory_12 and while_loop_3 both have the fall
inside the window and still lose nothing. **Recommendation: (a)**, one ideal-bench GLS run per corner (the body patch).
It is cheap except on quadrec-like kernels (see Cost below).

## Headline effect

Applying each measured kernel's ratio (bench fall out / uncorrected, at SLOW_MAX, over the same seeds the table reports) to research/data/v34/table_v341b's ours SLOW_MAX, and leaving the 31 unmeasured kernels unchanged:
- **the headline 1.8685 (36 kernels) becomes 1.8679 (x 0.99970)**;
- the 37-only 1.7044 becomes 1.7042;
- validation-only 2.3727 becomes 2.3710.

The review's 1.754 scales the same way to 1.7535, not 1.67-1.70. An extreme bound for comparison:
- If every call of the 5 sample kernels lost its clear path ((b1), column "bound"), the headline would be x 0.9982.
- If all 36 kernels lost 2.2 % (the worst bound seen, while_loop_3, where the measured loss is 0), it would be x 0.978, i.e. 1.83.

The per-kernel table (and the geomeans) are from `keep/headline.py keep/benchfall_table.tsv`:

| kernel | set | table form / seeds | seeds measured | ours SLOW_MAX ns (table) | measured mean kwin ns (full vector set) | bench fall out ns | ratio | (b1) bound: every call minus its clear path | ratio_best table -> bench fall out |
|---|---|---|---|---|---|---|---|---|---|
| quadrec | h | u8 / 2,3,4,5 | 2,3,4,5 | 4345.8 | 4345.8 | 4332.4 | 0.99691 | 0.99228 | 1.4390 -> 1.4346 |
| test_memory_10 | v | x2 / 1,2,3,4 | 1,2,3,4 | 1138.7 | 1138.7 | 1131.0 | 0.99323 | 0.98421 | 2.4058 -> 2.3895 |
| test_memory_12 | v | x2 / 2,3,4,5 | 2,3,4,5 | 466.3 | 466.3 | 466.3 | 1.00000 | 0.98529 | 2.7836 -> 2.7836 |
| varshift | h | u4 / 2,3,4,5 | 2,3,4,5 | 5609.6 | 5609.6 | 5604.9 | 0.99917 | 0.99583 | 1.6518 -> 1.6504 |
| while_loop_3 | h | p8 / 2,3,4,5 | 2,3,4,5 | 966.7 | 966.7 | 966.7 | 1.00000 | 0.97771 | 0.5633 -> 0.5633 |

- the 37 + the validation 21 (36 kernels; measured here: quadrec,test_memory_10,test_memory_12,varshift,while_loop_3): 1.8685 -> 1.8679 (x 0.99970)
- the 37 only (26 kernels; measured here: quadrec,varshift,while_loop_3): 1.7044 -> 1.7042 (x 0.99985)
- validation only (10 kernels; measured here: test_memory_10,test_memory_12): 2.3727 -> 2.3710 (x 0.99932)

## The tool, its test, the table column, the body patch

The farm's v34 results hold `kwin_<corner>.tsv` per route. They have no SDF, netlist or trace, and no request-fall
times, so the flow results cannot give the correction. (a) needs one more GLS run per corner with the monitor. Hence
the body patch. Files in keep/patch/; both pass `git apply --check` on claude/research fa0ea550805:

- **benchfall_tool_table.patch** (research/tools/static only):
  - `benchfall.py`: `pair BASE IDEAL` gives one summary line; `table ROOT...` gives one TSV row per (route, corner),
    reading helper GLS dirs or flow result dirs.
  - `benchfall_mon.py`: the monitor.
  - `test_benchfall.sh` + `benchfall_fixtures/`.
  - `kernel_table.py --benchfall`.
  - `mk_kernel_table.sh` feeds it.
  - `test_kernel_table_benchfall.sh`.
- **benchfall_v34_body.patch** (research/data/v34/v34_build.sh, v34_code.sh): step (c'). After step (c) at each corner,
  the same margin_gate.sh run with `PS_MON_GEN=benchfall_mon.py BF_MODE=ideal`, then `benchfall.py pair`. New result
  tokens: `kwin_bf_<c>_ps bf_<c>_status bf_clr_<c>_ps verdict_bf_<c>`, plus `bfall_<c>.log` (the run's KWIN / BFALL /
  BENCHRES lines, what `benchfall.py table` reads). These are reported and never gated. v34_code.sh's flow paths gain the
  two scripts, so the flow-code pin moves with them. Apply the tool patch first: the body calls its scripts.
  - Tested: `keep/test_body_step.sh` extracts the patched step from the worktree and runs it on the rebuilt test_memory_12
    s2 at SLOW_MAX. It gave `kwin_bf_smax_ps=442165 bf_smax_status=ok bf_clr_smax_ps=2058..2058 verdict_bf_smax=PASS_3/3`
    against the farm's 442165, wall 68 s. `benchfall.py table` read that result dir correctly.
  - **Cost:** one vvp run per corner per task. The generator refuses `mon_gen.v` by name, so the monitor run falls back
    to vvp. Measured walls (2 cores, shared): ideal run 48-68 s (test_memory_12), 49-51 s (test_memory_10), 153-175 s (varshift), 227-266 s (while_loop_3), 104-225 s (quadrec, its 7 vectors with n <= 5 only); step (c)'s gensim run of the same routes: 86-88, 88-90, 129-137, 101-113 s, and for quadrec 12-13 s on those 7 vectors (513-631 s on all 10). **The full quadrec vector set does not finish in vvp.** Both the probe (no forcing) and the ideal run reach call 6 (n = 256) and then advance less than 200 ns of simulated time in 5+ min (heartbeat monitor; runs of 25-60 min were killed). gensim runs that whole base in 513-631 s. On quadrec-like kernels step (c') would therefore hit BF_TIMEOUT_S and report no figure. The cure would be letting the generator cover a monitor, which is out of this helper's scope.
  - Knobs: `BF_CORNERS` (default "smax meas"; "smax" halves the cost and covers the table's corner) and `BF_TIMEOUT_S`
    (default 5400). A timed-out or refused run gives `kwin_bf_<c>_ps=NA bf_<c>_status=verdict:...|<why>` (tested with
    BF_TIMEOUT_S=5 and BF_CORNERS=smax).

**Tests** (expected values worked by hand from the rule, never pasted from a run):
- `test_benchfall.sh`: PASS.
  - Synthetic 4-batch logs. The cases are unchanged, ideal shorter by less than the clear path, ideal shorter by more
    (clamped), and ideal longer (kept). Expected sum 647000 against 650000, for both a run.log base and a kwin.tsv base.
  - Refusals: a missing batch, `BFALL-ERROR`, a call not forced.
  - The real test_memory_12 s2 SLOW_MAX route: the base sum equals an awk sum of the farm's kwin_smax.tsv, and nothing
    changes. The NEG (hold50) log used as "ideal" is never credited.
  - Given the NEG run as BASE, it subtracts exactly one clear path per call (569344 - 3 x 2058).
  - Three negative controls (`BENCHFALL_BREAK=noclamp|allclr|noforcecheck`) each fail at least one case (4, 4 and 1
    cases); the test fails if one does not.
- `test_kernel_table_benchfall.sh`: PASS.
  - ours_smax_bf_ns = the mean over the reported seeds.
  - A benchfall row whose kwin_ps is not the route's kwin_smax_ps (stale or another route) is not used, and a note says
    so.
  - A refused row is not used (the md row says "seeds missing").
  - Without --benchfall: NA, no section, and the headline columns unchanged.
  - It fails on HEAD's kernel_table.py (no option), and on a copy with the same-route check removed (case b).
- The existing test_kernel_table_{dup,label,rejudge,v34,v34cols}.sh and test_forms_table.sh still pass.

**Proposed table display** (in the tool patch; the headline stays as it is):
- TSV columns `ours_smax_bf_ns ours_bf_n ratio_signoff_bf ratio_best_bf`.
- A section "Sensitivity: ours SLOW_MAX with the bench's request fall out" (per kernel: form, seeds measured of
  reported, ours, bench fall out, change). A kernel shows a figure only when every reported seed has an ok row for the
  same route.
- The review-1b bullet in the geomean section is replaced by the measured statement and, with --benchfall, the
  sensitivity geomean over the kernels measured on every seed, beside the uncorrected one on the same kernels.

Until a farm wave runs step (c'), `BENCHFALL_TSV=<a benchfall.py table>` feeds a locally measured sample, for example
keep/benchfall_table.tsv from this helper.

## What is NOT shown

- **Silicon.** Everything here is routed GLS: prjxray SLOW_MAX and the measured band (0.2305). There is no board run,
  and no FAST corner. The ideal bench is a simulation device: nothing like it was built.
- **Kernels outside the sample.** 5 of the 36 geomean kernels were measured. The others carry no correction and are
  uncorrected in any table. The tool can never subtract more than the clear path per call, so the most the bench's own
  fall could take from a kernel's window is its calls x clear path; the per-kernel bound for the sample is in the table.
- **The coupling of the inputs through the bench's one request** (a per-input bench) was measured directly only on
  test_memory_12 s2 SLOW_MAX, by forcing each input's request copies low at that input's own ack: unchanged. The
  positive control of that wire-forcing mechanism is done: on test_memory_12 s2, holding `start`'s copies 50 ns longer costs +44.2..+44.6 ns per call (and holding `a_start`'s costs 0); on test_memory_10 s1, holding `n`'s copies costs +50.0 ns per critical call. The forcing reaches the kernel. On the other routes it is bounded, not measured: on
  every call the NEG shows the common fall has positive slack. So, as long as the circuit is timing-monotone (max-plus,
  with no arbitration outcome changed by the earlier events), no bench that drops any of the requests EARLIER than ours
  can shorten the window. That covers per-input drops and removing the C-tree. Where the NEG lengthened no call (some
  while_loop_3 calls), the slack is only known to be >= 50 ns - clear path.
- **The bridge's C-tree** (0.8-1.4 ns) and **the request's route from the bench flop to the kernel's sinks** are not
  removed by the ideal bench. They are covered only by the slack argument above.
- **The end sink** (the bench's acknowledge of the kernel's end / result channels) and anything after `core_o_req` are
  not examined. The window ends at `core_o_req`.
- **The request's rise side** (the bench's set path) is outside the window by construction: the window starts at the
  flop's Q.
- **Release time of the force (40 ns).** It is chosen below the shortest ack -> next request time of the bench. It is
  checked on every call (Q reads 0 after the release, no `BFALL-ERROR`), but the release is not varied.
- **(b) from a trace alone cannot be made right.** It needs the causal fact (does `done` wait on the fall?) that only a
  second run moving the fall gives.

## Files (keep/)

- `PREDICTION.txt`: written before any run. It was right about the clear path's size and about the headline (no
  1.67-1.70). It was wrong that looping calls lose the whole clear path: 0 on test_memory_12 and while_loop_3, all of it
  only on the calls where the fall is critical. It was also wrong about the NEG on while_loop_3 (it has slack).
- The tool, as in the patch:
  - `benchfall.py`;
  - `benchfall_mon.py` (= `scripts/gen_bf_mon.py`, the monitor the lanes ran; `scripts/gen_bf_mon.v1.py` is the first
    version, without the SR / clrpath fields, used by the earliest probe / ideal / hold50 runs of test_memory_12; the
    ideal and probe runs were redone with the current monitor, with the same windows; `scripts/gen_bf_mon_flush.py` /
    `_hb.py` are diagnosis variants that flush output and print a heartbeat, used on quadrec);
  - `test_benchfall.sh` + `benchfall_fixtures/` (runs from keep/ as it is);
  - `test_kernel_table_benchfall.sh`.
- `patch/benchfall_tool_table.patch` and `patch/benchfall_v34_body.patch`: `git apply --check` OK on claude/research
  fa0ea550805. Both were applied in a fresh worktree, where every test in research/tools/static passed. The patches add
  `test_kernel_table_benchfall.sh`.
- `benchfall_table.tsv`: `benchfall.py table` over every route and corner measured here. Feed it to the table with
  `BENCHFALL_TSV=keep/benchfall_table.tsv research/tools/static/mk_kernel_table.sh ...`.
- `analysis/`:
  - `an.tsv` (bf_analyze.py: per route / corner / vector: base, ideal, NEG windows, request rise -> fall, C-tree rise,
    each input's ack, clear path, slack);
  - `tables.md` (mk_results.py), `perinput.md`, `headline.md`, `provenance.md`.
- `runs/<route>/<corner>_<mode>/`: log.txt (verdict, kwin, the farm's kwin, wall), run.log (KWIN / KWTAIL / BFALL /
  BFMON / BENCHRES lines) and, for the monitor runs, mon_gen.v.
  - `_short`: quadrec on `vecq/quadrec_short.hex` (its 7 vectors with n <= 5; expected values = the farm's exp.txt
    minus the 3 long vectors, re-derived from the C in Python: equal).
  - `run_partial.log`: what a killed quadrec vvp run had printed (the heartbeat stops after 11.8 us).
  - `tm12s2_*`, `tm10s1_*`: the per-input experiments.
- `logs/`: rebuild logs (rb_*.log: sdf / fasm checks), lane logs, the per-input and rerun logs.
- `toolchain_m11.txt`, `toolchain_a21.txt`: cells/verify/toolchain.sh output on both nextpnr binaries.
- `bfspec/`: the 20 board_rebuild specs (from the farm results by mkspec.sh).
- `scripts/`:
  - `mkspec.sh`, `rebuild.sh`, `run_gls.sh` (one GLS run as v34_build step c, any monitor; BF_VEC / BF_EXP / BF_TAG
    for another vector set);
  - `lane*.sh`, `after*.sh`, `modes.txt`;
  - `copy_mon.py`, `gen_grp_mon.py`, `grp/*.v`, `tm12s2_perarg*.v`;
  - `bf_analyze.py`, `mk_results.py`, `perinput_table.py`, `headline.py`, `provenance.sh`;
  - `test_body_step.sh` (runs the body patch's step c' on a rebuilt route).
