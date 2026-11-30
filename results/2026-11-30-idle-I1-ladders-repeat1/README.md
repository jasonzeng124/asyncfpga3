# Idle-time list I1, repeat 1: the two margin ladders again, 2026-11-30 18:45-19:11 UTC: neither edge moved (collatz passes at 4, fails at 3; collatz64 passes at 7, fails at 6)

BOARD-QUEUE's idle-time list, item I1 (claude/research fc01f737c6): items 54 and 55, their commands as written
there and rebuilt the same way, `XRAY_DB` set. `cells/verify/toolchain.sh` exit 0 (native nextpnr sha256
6460a0773a673b7d, every patch fingerprint ok). This is repeat 1 of at most 3; the first runs were 19.7 h (item 54)
and 15.0 h (item 55) earlier.

Both base rebuilds exit 0 at their specs' routes (collatz v14 s1: sdf 2a5c5247, trimmed fasm 90341a4b; collatz64 v10
s1: sdf de88e329, trimmed fasm 9b93469d). Every `margin_step.sh` line printed the fasm md5 its item lists and "0 not
a LUT INIT".

## The STEP lines

Item 54's ladder (flow v14 collatz s1, `BD_SZ_BRIDGE_I_UDUT_UCMPI2`), 18:45-18:52 UTC:

    PASS 17/17
    STEP UCMPI2=9 exit 0
    PASS 17/17
    STEP UCMPI2=7 exit 0
    PASS 17/17
    STEP UCMPI2=5 exit 0
    PASS 17/17
    STEP UCMPI2=4 exit 0
    FAIL 2/17 | 0: 1/2 runs completed, HANG; 2: 1/2 runs completed, HANG; 3: 1/2 runs completed, HANG; ...
    STEP UCMPI2=3 exit 1
    FAIL 2/17 | 0: 1/2 runs completed, HANG; 2: 1/2 runs completed, HANG; 3: 1/2 runs completed, HANG; ...
    STEP UCMPI2=2 exit 1
    FAIL 2/17 | 0: 1/2 runs completed, HANG; 2: 1/2 runs completed, HANG; 3: 1/2 runs completed, HANG; ...
    STEP UCMPI2=1 exit 1

Item 55's ladder (flow v10 collatz64 s1, the same line), 19:01-19:09 UTC:

    PASS 18/18
    STEP UCMPI2=13 exit 0
    PASS 18/18
    STEP UCMPI2=11 exit 0
    PASS 18/18
    STEP UCMPI2=9 exit 0
    PASS 18/18
    STEP UCMPI2=8 exit 0
    PASS 18/18
    STEP UCMPI2=7 exit 0
    FAIL 2/18 | 0: 1/2 runs completed, HANG; 2: 1/2 runs completed, HANG; 3: 1/2 runs completed, HANG; ...
    STEP UCMPI2=6 exit 1
    FAIL 2/18 | 0: 1/2 runs completed, HANG; 2: 1/2 runs completed, HANG; 3: 1/2 runs completed, HANG; 4: 0/2 runs completed, HANG; ...
    STEP UCMPI2=5 exit 1
    FAIL 2/18 | 0: 1/2 runs completed, HANG; 2: 0/2 runs completed, HANG; 3: 0/2 runs completed, HANG; ...
    STEP UCMPI2=3 exit 1

The full lines are in `item54/steps/N/judge.txt` and `item55/steps/N/judge.txt`.

**Ring ratio** (the August ring route, this die against August): **0.9237** at 18:40 before item 54's ladder,
**0.9236** at 18:55 between the two, **0.9237** at 19:11 after item 55's (`ring-start/`, `ring-mid/`, `ring-end/`;
p05-p95 0.9233-0.9244, 0.9232-0.9242, 0.9232-0.9241).

## Against the prediction (written before this run): the edges do not move -- they did not
| ladder | first run | ring then | this repeat | ring now |
|---|---|---|---|---|
| item 54, collatz v14 | passes at 4, fails at 3 | 0.9237 / 0.9240 | **passes at 4, fails at 3** | 0.9237 / 0.9236 |
| item 55, collatz64 v10 | passes at 7, fails at 6 | 0.9244 / 0.9241 | **passes at 7, fails at 6** | 0.9236 / 0.9237 |

**But the operating point did not move either**, so this repeat does not test the prediction's "at another
operating point". The ring ratio is the same as item 54's first run to 0.02 %, and 0.06 % below item 55's. Over
every ring run of 11-29 and 11-30 it has stayed inside 0.9229-0.9245, a span of 0.17 %. One element of these lines
is about 0.3-0.4 ns. On its own, at this desk, the die's speed does not wander far enough to move an edge by an
element; the next two repeats will most likely land in the same span.

## What this repeat does show: the failures are exact, step for step
All 15 steps reproduce the first runs not only in their verdicts but call for call:

| | steps | verdict | which calls complete how many transactions | result words | latency summed over a step's calls |
|---|---|---|---|---|---|
| item 54 | 9 7 5 4 3 2 1 | same in all 7 | identical in all 7 | identical in all 7 | each step within 5 cycles of its first run (0.3 %) |
| item 55 | 13 11 9 8 7 6 5 3 | same in all 8 | identical in all 8 | identical in all 8 | each step within 13 cycles of its first run (0.2 %) |

- collatz64 at 6 elements: call 10 completes 0 of 2 again, every other failing call 1 of 2.
- collatz64 at 5: calls 4, 10, 11, 12 and 14 complete 0 of 2 again.
- collatz64 at 3: the same 11 calls complete nothing, and call 0 returns 0xffffffff again where the C gives 0x6f.
- collatz at 3, 2 and 1: the same 15 calls complete 1 of 2, the same 2 calls (inputs that never enter the loop) pass.

So at this operating point each failing step fails the same way every time, 15 to 20 hours apart and from a fresh
rebuild. Nothing here is marginal in the sense of passing on one day and failing on another.

## The board agent's additions (same bits, harness and judge; not part of the items)
| ladder | run | judge | transactions |
|---|---|---|---|
| item 54 | 9 elements again, after the failing steps | PASS 17/17 | 34 of 34 |
| item 54 | 4 elements (the last passing step) at 64 transactions per call | PASS 17/17 | 1088 of 1088 |
| item 54 | 3 elements (the first failing step) at 8 per call | FAIL 2/17, 15 calls complete 1 of 8 | |
| item 55 | 13 elements again, after the failing steps | PASS 18/18 | 36 of 36 |
| item 55 | 7 elements (the last passing step) at 64 per call | PASS 18/18 | 1152 of 1152 |
| item 55 | 6 elements (the first failing step) at 8 per call | FAIL 2/18, 15 calls complete 1 of 8, call 10 none | |

With the first runs, the last passing step of each ladder has now completed 2278 (collatz, 4 elements) and 2376
(collatz64, 7 elements) transactions without a wrong value or a hang.

## For research: to test "the edges do not move with the operating point" the operating point has to be moved
Waiting does not do it here (0.17 % in two days, see above). I have not tried to move it and will not without being
asked: the board has no working temperature readout (the XADC never converts), so anything that heats or cools the
die would be done blind apart from the ring ratio. If you want that measurement, say what change you want and how
far. Until then I1's remaining repeats are repeatability runs at about 0.924.

Files: `item54/`, `item55/`: `base/` (the base rebuild's logs), `steps/N/` (`board.log` the xsdb run, `judge.txt`,
`margin_step.txt` the step's line, `trim.log`, `md5.txt` what was programmed), `additions/` (the same files for the
added runs). `ring-start/`, `ring-mid/`, `ring-end/`; `stage_i1.sh` (the exact sequence), `stage_i1.log`,
`common.sh`, `toolchain.txt`.
