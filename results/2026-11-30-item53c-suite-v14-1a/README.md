# Item 53c: flow v14 part 1a on the board, 2026-11-30 00:17-01:17 UTC: 18 of 18 kernels PASS

BOARD-QUEUE item 53c (claude/research 788187bfc4), run as written, `XRAY_DB` set:

    cells/verify/toolchain.sh
    BQ_OUT=$HOME/runs/bq_v14_1a research/tools/suite/board_suite.sh research/data/suite/board/v14_1a

`toolchain.sh` exit 0 (native nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok; not 6e5d2244, a different
build of the same source and patches). `board_suite.sh` exit 0, last line **`board_suite: 18 of 18 kernels PASS`**.

No kernel was NOT RUN: all 18 rebuilds reproduced the sdf and the trimmed fasm their specs name (collatz's is
90341a4b, item 49's judged bits), and all are ffmux-clean. 216 calls, 432 transactions, every one right against the
C; no hang and no id mismatch in any run. The 4 memory kernels (dot2, fill, gather, memsum) have a memory oracle:
every array after every call equals the C's.

**Against the prediction (written before any run): 18 of 18 PASS, yes.** The thin spots the item names passed: the
RAM setup races of fill (5/5) and dot2 (8/8), and the loop kernels' steers.

With items 53 and 53b, 47 seed-1 routes of flow v14 have run on silicon and all 47 pass.

**The die:** the August ring route ran 0.9239 of August at 00:14, before the suite, and 0.9239 at 01:17, after it
(`ring-start/`, `ring-end/`; p05-p95 0.9235-0.9244 and 0.9235-0.9243). These passes hold at this operating point.

| kernel | calls | arrays checked | latency summed over its calls (ns, latmin x 12) | sdf | trimmed fasm | bit |
|---|---|---|---|---|---|---|
| brhash | **PASS** 10/10 | no | 10764 | bc4685cb | dca7160a | e2ae7578 |
| collatz | **PASS** 17/17 | no | 22260 | 2a5c5247 | 90341a4b | 86c78048 |
| collatz64 | **PASS** 18/18 | no | 86220 | 16d3d55a | 711e6e67 | 2944d530 |
| divmodu | **PASS** 20/20 | no | 4800 | fad3a03b | 50eca82c | 93f12ab3 |
| dot2 | **PASS** 8/8 | yes | 4524 | 523350d1 | 91ece31e | d66c07d4 |
| fill | **PASS** 5/5 | yes | 2484 | a3f199c9 | 1af00e60 | 5e1e6897 |
| gather | **PASS** 9/9 | yes | 7008 | e1f03ed6 | 97d57fc1 | 86eac2a1 |
| horner | **PASS** 11/11 | no | 8856 | 23d15734 | 5c42ac55 | 008617fb |
| ipow | **PASS** 17/17 | no | 5088 | 1442bc9a | 84da253a | db96adaf |
| lfsrfind | **PASS** 10/10 | no | 9924 | b0dbcccd | e45bd3df | 48115ccd |
| memsum | **PASS** 5/5 | yes | 2196 | 09492a27 | f41533e8 | f762d1e6 |
| nested | **PASS** 11/11 | no | 10308 | 7bf650ea | 11ce2198 | 04e01082 |
| quadrec | **PASS** 10/10 | no | 8796 | e7198fb6 | 3b44b24c | 1ba1cf63 |
| sqrtsub | **PASS** 13/13 | no | 8064 | 8d0b42eb | b4e00b1f | 68fc431d |
| straight | **PASS** 12/12 | no | 852 | 91ed9f53 | 1fe32e31 | 0948cde4 |
| twoloops | **PASS** 11/11 | no | 9972 | 621424e4 | 81a47446 | 20e0e6bb |
| varshift | **PASS** 10/10 | no | 7932 | c1b19f54 | baf4fa0d | 6362dfb2 |
| xorshift | **PASS** 19/19 | no | 28800 | 556ef381 | fa4346f1 | 270eeb23 |

## Speed, where the logs give it directly (the board agent's addition)
`research/tools/suite/vec_slope.py` on the suite's own board logs (the result is the iteration count for these two):

    collatz/board.log:   13.156 ns per iteration (+- 0.020, 16 calls, 1-334 trips), 59.7 ns fixed per call
    collatz64/board.log: 20.576 ns per iteration (+- 0.017, 17 calls, 1-949 trips), 65.1 ns fixed per call

The same collatz bits gave 13.219 ns per iteration at 23:06 UTC (item 54's 9-element step): 0.063 ns or 0.5 % apart,
against 0.026 ns for the two fits' errors together. For scale, by the same tool the older flow's routes ran 17.935
ns (collatz, item 39) and 23.015 ns (collatz64, item 40) per iteration on this board at 19:00-19:30 UTC.
The other 16 kernels need their iteration counts from the C to give a slope; the table's summed latencies are there
for `board_lat_cmp.py` against your gate runs.

## For research: the host was busy, and the ring reading did not move
This desktop's load average was 6.4 when the session started and 8.1 when the suite ended (other agents' builds; the
8 cores were full). The suite took 59.5 minutes for 18 kernels, against 44 minutes for item 53's 18 on a quieter
host, and each ring run took 184-186 s against 176-179 s. The ring ratio is 0.9239 both times, inside the
0.9237-0.9244 it has read since 18:41 UTC. So a loaded host does not shift the ring harness's reading here. That
bears on your question about the August host's clock: load alone does not look like a source of a 7.7 % error.

Files: `board_suite_v14_1a.log` (the whole run); `kernels/K/`: `board.log` (the xsdb run), `judge.txt`, `exp.txt`
and `memexp.txt` (from the C), `rebuild.txt`, `build.txt`, `build.log`, `trim.log` (the rebuild's logs);
`ring-start/`, `ring-end/`; `stage53c.sh` (the exact sequence), `stage53c.log`, `common.sh`, `toolchain.txt`.
