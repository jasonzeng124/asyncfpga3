# Item 61: make it fail on purpose, a third line, 2026-11-30 20:53-20:59 UTC: lfsrfind's found test passes at 11 / 9 / 8 / 7 elements and FAILS at 6 / 5 / 4 / 3; first failing step 6, the GLS's own

BOARD-QUEUE item 61 (claude/research 0e3a2cbe03), run as written, `XRAY_DB` set: flow v14's lfsrfind s1 (item 53c's
route) with `BD_SZ_BRIDGE_I_UDUT_UCMPI0` (the found test `x == k`) shortened 11 -> 3 by LUT INITs only, then each
step's bits through `cells/hw/xsdb_bench_vec.tcl` on `kernels/lfsrfind/vec.hex` and
`board_vec_judge.py kernels/lfsrfind/vec.exp`. `stage61.sh` is the exact sequence. (Low-usage mode until
2026-12-02: no runs of mine beyond the item's.)

`toolchain.sh` exit 0 (native nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok). `base exit 0`: sdf
b0dbcccd, trimmed fasm e45bd3df, item 53c's route. Every `margin_step.sh` line printed the fasm md5 the item lists
and "0 not a LUT INIT" (11: 0 lines differ from the judged bits; the others 2).

## The STEP lines

    PASS 10/10
    STEP UCMPI0=11 exit 0
    PASS 10/10
    STEP UCMPI0=9 exit 0
    PASS 10/10
    STEP UCMPI0=8 exit 0
    PASS 10/10
    STEP UCMPI0=7 exit 0
    FAIL 2/10 | 0: 1/2 runs completed, HANG; 1: 1/2 runs completed, HANG; 3: 1/2 runs completed, HANG; 4: 1/2 runs completed, HANG; ...
    STEP UCMPI0=6 exit 1
    FAIL 2/10 | 0: 1/2 runs completed, HANG; 1: 1/2 runs completed, HANG; 3: 1/2 runs completed, HANG; 4: 1/2 runs completed, HANG; ...
    STEP UCMPI0=5 exit 1
    FAIL 1/10 | 0: 1/2 runs completed, HANG; 1: 1/2 runs completed, HANG; 3: 1/2 runs completed, HANG; 4: 1/2 runs completed, HANG; ...
    STEP UCMPI0=4 exit 1
    FAIL 1/10 | 0: 1/2 runs completed, HANG; 1: 1/2 runs completed, HANG; 3: 1/2 runs completed, HANG; 4: 1/2 runs completed, HANG; ...
    STEP UCMPI0=3 exit 1

Full lines in `steps/N/judge.txt`. **Ring ratio:** 0.9239 of August at 20:48 before the steps, 0.9239 at 20:59
after them (`ring-start/`, `ring-end/`; p05-p95 0.9235-0.9243 and 0.9235-0.9245).

**The item's own pass rule: met.** Every step ran, the judged bits (11) PASS, and step 3 (marked "must FAIL") FAILS.

**Against the prediction (written before any run):** 11 / 9 / 8 PASS, yes; 6 / 5 / 4 / 3 FAIL by HANGs, yes; first
failing step 6 or 7: **6, the GLS's own edge (7 | 6), no offset** -- as item 55, not item 54.

| UCMPI0 elements | board | GLS (the item's) | calls that complete 2 of 2 on the board |
|---|---|---|---|
| 11 (judged bits) | PASS 10/10 | PASS 10/10 | all 10 |
| 9 | PASS 10/10 | PASS 10/10 | all 10 |
| 8 | PASS 10/10 | PASS 10/10 | all 10 |
| 7 | PASS 10/10 | PASS 10/10 | all 10 |
| 6 | FAIL 2/10 | FAIL 2/10 | 2 and 5 |
| 5 | FAIL 2/10 | FAIL 1/10 | 2 and 5 |
| 4 | FAIL 1/10 | FAIL 1/10 | 2 |
| 3 | FAIL 1/10 | FAIL 1/10 | 2 |

At every failing step the failing calls complete their first run with the right result and then never complete the
second (HANG): the GLS's "HANG after `break` exits". Call 2 (seed 0, which leaves by the 256-step bound, not by
`break`) completes both runs at every step, as in the GLS. No call returned a wrong value: calls 0 and 6 (seed ==
key, found before the first step) return the right 0 on their first run where the GLS returned X, then hang. At 5 the
board passes one call more than the GLS (call 5, 2 of 2).

So three lines now: silicon one element short of the GLS's edge (item 54), and at it (items 55 and 61).

## A thing the logs show beyond the verdicts: this line was on the loop's critical path
Unlike item 55's line (where shortening bought nothing), every step shorter made the loop faster. Call 2 is 256
iterations of the same body:

| UCMPI0 | 11 | 9 | 8 | 7 | 6 | 5 | 4 | 3 |
|---|---|---|---|---|---|---|---|---|
| call 2, host cycles | 449 | 424 | 411 | 405 | 397 | 388 | 378 | 378 |
| ns per iteration | 21.05 | 19.88 | 19.27 | 18.98 | 18.61 | 18.19 | 17.72 | 17.72 |

From 11 to 7 elements (the last passing step) the iteration got 2.07 ns, 9.8 %, faster: about 0.5 ns per element,
the size research puts on one element. The shipped route left 4 elements, about 2 ns, of margin on this line at this
die speed, all of it on the critical path. (Board agent's arithmetic from the board logs; the judge does not read
latency.)

Files: `base/` (the base rebuild's logs), `steps/N/` (`board.log` the xsdb run, `judge.txt`, `margin_step.txt` the
step's line, `trim.log`, `md5.txt` what was programmed), `ring-start/`, `ring-end/`, `stage61.sh`, `stage61.log`,
`common.sh`, `toolchain.txt`.
