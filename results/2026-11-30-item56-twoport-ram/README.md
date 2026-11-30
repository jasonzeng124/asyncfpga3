# Item 56: a second RAM port on silicon, 2026-11-30 08:08-08:21 UTC: all four PASS; test_stdint ip / tp per call 1.813, mul_example v14 / tp 2.071

BOARD-QUEUE item 56 (claude/research fbda46d44c), commands as written, `XRAY_DB` set. `cells/verify/toolchain.sh`
exit 0 (native nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok; not 6e5d2244, a different build of the
same source and patches).

| kernel, arm | rebuild (board_rebuild.sh, inside board_suite.sh) | board_suite.sh | latency per call (lat_ratio.py; each call is 100 loop iterations) | host cycles per call |
|---|---|---|---|---|
| test_stdint ip (the in-place arm, item 52's route) | **sdf 9a735907, trimmed fasm b4722d50** (the spec's), bit e680fa3d, ffmux-clean | **`test_stdint: PASS 4/4`**, exit 0 | **3312.0 ns** | 278 276 275 275 |
| test_stdint tp (the two-port route) | **sdf 08b2f362, trimmed fasm afd16cff** (the item's), bit 1228999d, ffmux-clean | **`test_stdint: PASS 4/4`**, exit 0 | **1827.0 ns** | 152 153 152 152 |
| mul_example v14 (flow v14, item 53's route) | **sdf 796d714d, trimmed fasm 18dc41f4** (the spec's), bit 55a6c86a, ffmux-clean | **`mul_example: PASS 3/3`**, exit 0 | **5384.0 ns** | 448 448 450 |
| mul_example tp (the two-port route) | **sdf 5285cadc, trimmed fasm d25a8808** (the item's), bit c088f496, ffmux-clean | **`mul_example: PASS 3/3`**, exit 0 | **2600.0 ns** | 216 217 217 |

`lat_ratio.py`'s three lines for each kernel (`lat_ratio_test_stdint.txt`, `lat_ratio_mul_example.txt`):

    ~/runs/bq_tp_ip/test_stdint/board.log: 3312.0 ns per call (mean of 4 calls; host cycles 278 276 275 275)
    ~/runs/bq_tp_tp/test_stdint/board.log: 1827.0 ns per call (mean of 4 calls; host cycles 152 153 152 152)
    ratio ~/runs/bq_tp_ip/test_stdint/board.log / ~/runs/bq_tp_tp/test_stdint/board.log per call: 1.8128

    ~/runs/bq_tp_mev14/mul_example/board.log: 5384.0 ns per call (mean of 3 calls; host cycles 448 448 450)
    ~/runs/bq_tp_metp/mul_example/board.log: 2600.0 ns per call (mean of 3 calls; host cycles 216 217 217)
    ratio ~/runs/bq_tp_mev14/mul_example/board.log / ~/runs/bq_tp_metp/mul_example/board.log per call: 2.0708

All four arms: every batch completed 2 of 2, `hang=0 id_mismatch=0`, and the 100-word array read back after every call
equals the C (`*/<kernel>/judge.txt`; the arrays are the `BENCHMEM` lines of `board.log`, the C's are `memexp.txt`).

**Against the prediction (written before any run):**

| | predicted | range | board | board against the point |
|---|---|---|---|---|
| both test_stdint arms PASS | yes | | **yes** | |
| test_stdint ip / tp per call | 1.85 | 1.73-1.98 | **1.813** | inside, 2.0 % below |
| both mul_example arms PASS | yes | | **yes** | |
| mul_example v14 / tp per call | 2.09 | 1.96-2.23 | **2.071** | inside, 0.9 % below |

Each route against its own simulation at the measured band (the item's figures):

| route | simulated per call | board per call | board against simulation |
|---|---|---|---|
| test_stdint ip | 3477 ns | 3312.0 ns | **-4.7 %** |
| test_stdint tp | 1884 ns | 1827.0 ns | **-3.0 %** |
| mul_example v14 | 456 cycles | 448.7 cycles | **-1.6 %** |
| mul_example tp | 218 cycles | 216.7 cycles | **-0.6 %** |

All four are inside the item's -5.0 .. +1.5 % per route. On both kernels the two-port route sits closer to its
simulation than its control does, by 1.7 and 1.0 points, and that difference is each ratio's shortfall from the
point (the points are 3477 / 1884 = 1.846 and 456 / 218 = 2.092 before rounding).

**What the board says:** the two-port construction computes right on silicon on both routes. Every array after every
call is right, with the store on port B and the load running up to two iterations ahead of its store. It is as much
faster as simulated: 1.81x over the in-place arm on test_stdint (18.3 ns per loop iteration, call overhead included,
against 33.1) and 2.07x over flow v14 on mul_example (26.0 against 53.8). This is 7 calls of 2 transactions on one
seed of each kernel at one die speed; it is not a margin measurement.

**How well these calls resolve it (the board agent's arithmetic, not the judge's):** one host cycle is 12 ns, 0.66 %
of the two-port test_stdint call and 0.46 % of the two-port mul_example call. Call by call the ratios are
1.829, 1.804, 1.809, 1.809 (test_stdint) and 2.074, 2.065, 2.074 (mul_example), so about 1.813 +- 0.011 and
2.071 +- 0.005.

**Repeatability of the controls across sessions:**
- test_stdint ip read 3321.0 ns in item 52 (277 276 276 278 cycles, ring 0.9244) and 3312.0 ns here: 0.3 % apart,
  one cycle or less on every call.
- mul_example v14 read 448 448 448 cycles in item 53 (ring 0.9239) and 448 448 450 here.
- Against item 52's flow v14 control of test_stdint (4629.0 ns, another session at the same ring ratio), the two-port
  route is 2.53x per call. That figure crosses sessions; the item's own ratio does not.

**The die:** the August ring route ran 0.9243 of August at 08:05 and 0.9245 at 08:21, either side of this item
(`ring-start/`, `ring-end/`; p05-p95 0.9238-0.9250 and 0.9240-0.9252). The same die speed as items 52 and 55
(0.9241-0.9244).

Files: `test_stdint_ip/`, `test_stdint_tp/`, `mul_example_v14/`, `mul_example_tp/`: the `<kernel>/` folder inside each
is board_suite.sh's work folder as it left it (`board.log` the xsdb run, `judge.txt`, `exp.txt` and `memexp.txt`
from the C, `rebuild.txt`); `build.txt`, `build.log`, `trim.log`, `ffmux_trimmed.txt` are the rebuild's logs and
`md5.txt` the hashes of what was programmed (the bit's hash changes from build to build; the trimmed fasm is the
identity). `lat_ratio_*.txt`, `toolchain.txt`, `ring-start/`, `ring-end/`, `stage56.sh` (the exact sequence),
`stage56.log`, `common.sh`.
