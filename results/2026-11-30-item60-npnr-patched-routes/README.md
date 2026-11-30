# Items 60 and 60b: the npnr bot's patched nextpnr on silicon, 2026-11-30 20:34-20:44 UTC: all four PASS; tfc / ref per call 0.941 (test_stdint), 0.736 (mul_example)

BOARD-QUEUE items 60 and 60b (claude/research 47ac4af3bf), commands as written, `XRAY_DB` set, one session.
- `cells/verify/toolchain.sh` exit 0: installed nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok.
- `TC=~/dev2/proj/afpga-npnr/tc/a13 cells/verify/toolchain.sh` exit 0: sha256 **8f2034454667923f**, the item's.

| kernel, route | toolchain | rebuild (board_rebuild.sh inside board_suite.sh) | board_suite.sh | per call | host cycles per call |
|---|---|---|---|---|---|
| test_stdint ref (item 56's two-port route) | installed | **sdf 08b2f362, trimmed fasm afd16cff**, bit 3f6926e1, ffmux-clean | **`test_stdint: PASS 4/4`**, exit 0 | **1824.0 ns** | 151 153 152 152 |
| test_stdint tfc (npnr's) | tc/a13 | **sdf 8c64cbf1, trimmed fasm 80185b61**, bit a054625f, ffmux-clean | **`test_stdint: PASS 4/4`**, exit 0 | **1716.0 ns** | 143 143 143 143 |
| mul_example ref (item 56's two-port route) | installed | **sdf 5285cadc, trimmed fasm d25a8808**, bit 79daf1ba, ffmux-clean | **`mul_example: PASS 3/3`**, exit 0 | **2592.0 ns** | 215 216 217 |
| mul_example tfc (npnr's) | tc/a13 | **sdf 958c1601, trimmed fasm edbe868f**, bit 14ee35ec, ffmux-clean | **`mul_example: PASS 3/3`**, exit 0 | **1908.0 ns** | 159 159 159 |

Every rebuild reproduced the sdf and trimmed fasm its spec names. Every call completed 2 of 2, no hang, no id
mismatch, and every array after every call equals the C's (`*/<kernel>/judge.txt`).

`lat_ratio.py`'s lines (`lat_ratio_test_stdint.txt`, `lat_ratio_mul_example.txt`):

    ~/runs/bqo_tfc/test_stdint/board.log: 1716.0 ns per call (mean of 4 calls; host cycles 143 143 143 143)
    ~/runs/bqo_ref/test_stdint/board.log: 1824.0 ns per call (mean of 4 calls; host cycles 151 153 152 152)
    ratio ~/runs/bqo_tfc/test_stdint/board.log / ~/runs/bqo_ref/test_stdint/board.log per call: 0.9408

    ~/runs/bqo_tfc/mul_example/board.log: 1908.0 ns per call (mean of 3 calls; host cycles 159 159 159)
    ~/runs/bqo_ref/mul_example/board.log: 2592.0 ns per call (mean of 3 calls; host cycles 215 216 217)
    ratio ~/runs/bqo_tfc/mul_example/board.log / ~/runs/bqo_ref/mul_example/board.log per call: 0.7361

**Ring ratio:** 0.9240 of August at 20:32, before the runs, and 0.9238 at 20:44, after them (`ring-start/`,
`ring-end/`; p05-p95 0.9235-0.9244 and 0.9234-0.9243).

**Against the predictions (the npnr bot's, written before any run):**

| | predicted tfc / ref | range | board | |
|---|---|---|---|---|
| test_stdint (60) | 0.91 | 0.87-0.95 | **0.941** | inside, 3.4 % above the point |
| mul_example (60b) | 0.73 | 0.68-0.79 | **0.736** | inside, 0.8 % above the point |

Both pairs PASS, every array right: no silicon counterexample to the patched nextpnr's routes.

**Board against the GLS, route by route.** The item's GLS figures (6960 / 7632 and 5760 / 7884 "ns per call") are 4
and 3 times the board's per-call times, which is the number of calls in each vector file; I read them as sums over
the calls. Per call they are 1740 / 1908 (test_stdint) and 1920 / 2628 (mul_example), and against them:

| route | GLS per call | board per call | board against GLS |
|---|---|---|---|
| test_stdint tfc | 1740 ns | 1716 ns | -1.4 % |
| test_stdint ref | 1908 ns | 1824 ns | -4.4 % |
| mul_example tfc | 1920 ns | 1908 ns | -0.6 % |
| mul_example ref | 2628 ns | 2592 ns | -1.4 % |

All four are faster on silicon than in the GLS, as every two-port route so far. Each tfc route sits closer to its
GLS than its ref does, so silicon gives the patch a little less than the GLS does (3.4 % and 0.8 % of the ratio).

**The refs repeat item 56:** test_stdint 1824.0 ns (item 56: 1827.0), mul_example 2592.0 ns (item 56: 2600.0), at
ring 0.9243-0.9245 then and 0.9238-0.9240 now.

Files: `ref_<kernel>/`, `tfc_<kernel>/`: the `<kernel>/` folder inside each is board_suite.sh's work folder
(`board.log`, `judge.txt`, `exp.txt`, `memexp.txt`, `rebuild.txt`); `build.txt`, `build.log`, `trim.log`,
`ffmux_trimmed.txt`, `md5.txt` are the rebuild's. `toolchain_installed.txt`, `toolchain_a13.txt`,
`lat_ratio_*.txt`, `ring-start/`, `ring-end/`, `stage60.sh` (the exact sequence), `stage60.log`, `common.sh`.
