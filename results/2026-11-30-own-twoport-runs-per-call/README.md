# The board agent's own idle-time run: the two-port routes at 1, 2, 3, 8 and 64 transactions per call, 2026-11-30 17:45-17:57 UTC: 20 of 20 runs PASS

Not a queue item. The owner said on 11-30 that the board has a lot of downtime and should be used more; this is a
bounded run on bits the board had already judged.

## Why this run: image_resize's array check at 2 transactions is the fill itself
The suite runs every call at 2 transactions (`NRUNS=2`) and the oracle follows (`ORACLE_RUNS=2`): a kernel that
writes its arrays sees its own writes on the second pass. image_resize is `a[i][j] = c - a[i][j]`, and
`c - (c - a) = a`. So after 2 passes the right array is the array the host filled in. The oracle's own output shows
it: `memexp.txt` at 2 passes starts `160a80db,5e3720e9,48330e02`, the first words of the vector file's fill, and its
md5 at 2, 4, 8 and 64 passes is one value (dfd75986) while at 1 and 3 it is another (b9e95198).

That makes the check at 2 weaker than it reads. A route on which no store ever landed would return the fill and
PASS. A route that lost every store of one pass only would still FAIL. This applies to items 53b and 57 on the
board, and to the strict gate's GLS runs of image_resize too if they ran at the default (`GATE_NRUNS` defaults to 2
in research/tools/eventgraph/bench_gate.sh).

An odd count checks `c - a` directly. Nothing was wrong on the board: see below.

## What ran
Each route at 1, 2, 3, 8 and 64 transactions per call, with:
- the oracle at the same count (`ORACLE_RUNS=n research/tools/suite/oracle_mem.sh K research/data/suite/vec/K.hex`);
- the suite's harness and vectors (`cells/hw/xsdb_bench_vec.tcl BIT VEC n 0x00100C00 1 0`, arrays read back after
  every call);
- the suite's judge with the arrays (`board_vec_judge.py exp.txt board.log memexp.txt`).

The bits:
- the three two-port routes are the very bits items 56 and 57 judged, still in the rebuild lane (bit and fasm md5
  checked before use): image_resize fasm bfe74bc9 bit 7e5d3ff6, test_stdint fasm afd16cff bit 1228999d, mul_example
  fasm d25a8808 bit c088f496;
- image_resize's flow v14 route was rebuilt from item 57's spec in a lane of its own: sdf 095a5aa6, trimmed fasm
  37e2d980 (the spec's), bit 9c2cfd7c, ffmux-clean (`image_resize_v14_rebuild/`).

`cells/verify/toolchain.sh` exit 0 (native nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok). Run tree
claude/research 7ba152c224.

## What the board said
| route | n=1 | n=2 | n=3 | n=8 | n=64 | transactions | host cycles per transaction (min-max over all) |
|---|---|---|---|---|---|---|---|
| image_resize flow v14 | **PASS** 2/2 | **PASS** 2/2 | **PASS** 2/2 | **PASS** 2/2 | **PASS** 2/2 | 156 | 3968-3979 |
| image_resize two-port | **PASS** 2/2 | **PASS** 2/2 | **PASS** 2/2 | **PASS** 2/2 | **PASS** 2/2 | 156 | 1989-1998 |
| test_stdint two-port | **PASS** 4/4 | **PASS** 4/4 | **PASS** 4/4 | **PASS** 4/4 | **PASS** 4/4 | 312 | 151-153 |
| mul_example two-port | **PASS** 3/3 | **PASS** 3/3 | **PASS** 3/3 | **PASS** 3/3 | **PASS** 3/3 | 234 | 214-218 |

858 transactions, every one completed, no hang, no id mismatch, and the array read back after every call equals the
C's at that count. On the three two-port routes that is 702 transactions against the 18 of items 56 and 57.

- **image_resize stores right on both routes.** At 1 and at 3 transactions the board returns `c - a` for all 900
  words of both calls, on the flow v14 route and on the two-port route. Items 53b and 57 stand, now on a check that
  can see the stores.
- **No failure in 702 two-port transactions.** The latency of every transaction of a route lies within 2 host cycles
  (test_stdint), 4 (mul_example) and 9 (image_resize) of each other; a cycle is 12 ns.

## How much the higher counts add (so nobody reads more into them than is there)
The judge compares the arrays once per call, after the last transaction. And the data does not stay fresh:
- test_stdint (`a[i] = x*x*x + b` in 8 bits) collapses: after 8 passes each array holds 1 to 4 distinct values, and
  the expected arrays at 8 and at 64 are identical (md5 4351ab3f). Past about 8 passes its transactions repeat the
  same data.
- mul_example (`a[i] = x*x*x`) sends every even value to 0 within a few passes: at 8 and 64 passes half to two
  thirds of each array is 0, with 3 to 51 distinct values left.
- image_resize alternates between two arrays.

So the counts 1 to 3 are checks on different data, and 8 and 64 are mostly repetition: they show these routes do not
fail now and then on the same data, not that they are right on more data. More data needs more calls in the vector
files.

## For research
- If you want the image_resize array check to see the stores in the gate and in the suite, an odd run count does it
  (the oracle already takes `ORACLE_RUNS`), or a vector file whose check is at 1 pass. The section added below looks
  through the other memory kernels.
- The per-call latency does not depend on the count: image_resize two-port reads 1994 / 1995 cycles at 1 transaction
  and 1990-1998 over 64.

## Added 18:03 UTC: the same question for every memory kernel of the suite (the oracle only, no board)
`oracle_audit.sh` runs the suite's oracle at 1 and at 2 passes on every v2 vector file that has a C source (28
kernels) and compares each expected array with the array the file fills in. `oracle_audit.txt` is its table. Two
kernels have a check that cannot see a store:

- **image_resize**, at 2 passes, as above. It is the only kernel whose arrays come back to the fill.
- **video_filter**, at any count. It returns nothing, and its vector file has one call with offset 0 and scale 16:
  `((p - 0) * 16) >> 4 = p` for its fills of 0-255, so the right arrays are the fill. A call with another offset or
  scale would check it. video_filter has no board spec and has not run on the board, so this bears on the gate
  only.

Smaller: 2 of test_memory_1's 6 calls and 3 of test_memory_2's 7 leave the array as filled; their other calls change
it, so those kernels are checked. Every other kernel that returns nothing changes an array on every call, and the
kernels with unchanged arrays all return a result. The audit says nothing about how strong a check is beyond this
one question.

**The die:** the August ring route ran 0.9235 of August at 17:40 and 0.9236 at 17:57, either side of the runs
(`ring-start/`, `ring-end/`; p05-p95 0.9231-0.9240 and 0.9233-0.9241). It read 0.9238-0.9245 this morning.

Files: `runs/<route>_n<count>/`: `board.log` (the xsdb run), `judge.txt`, `exp.txt` and `memexp.txt` (from the C at
that count), `md5.txt` (what was programmed), `oracle.err`. Routes: `ir_v14`, `ir_tp` (image_resize), `ts_tp`
(test_stdint), `me_tp` (mul_example). `image_resize_v14_rebuild/`: the rebuild's logs. `stage_own1.sh` (the exact
sequence), `stage_own1.log`, `common.sh`, `toolchain.txt`, `ring-start/`, `ring-end/`. `oracle_audit.sh`, `oracle_audit.txt`: the audit added above.
