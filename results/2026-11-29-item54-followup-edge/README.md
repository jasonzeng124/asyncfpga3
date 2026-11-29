# Item 54 follow-up (the board agent's own, not a queue item), 2026-11-29 23:20-23:23 UTC: 4 elements is solid, 3 fails every time, and the fault is state a finished call leaves behind

Item 54 (`../2026-11-29-item54-margin-collatz-ucmpi2/`) found the loop-exit compare's delay line passing at 4
elements and failing at 3, on 2 transactions per call. This run asks how solid that edge is and which transactions
hang. It uses item 54's own bits (`~/runs/mg_col_N`, fasm md5 checked before each run; nothing was rebuilt) and the
item's harness and judge, with a different number of transactions per call:

    ( cd cells && hw/board.sh $XSDB hw/xsdb_bench_vec.tcl $HOME/runs/mg_col_$L/hw/bq_collatz_1/collatz_bench_gen.bit ../research/data/eventgraph/gate/col18.hex NRUNS ) > board.log
    python3 research/tools/suite/board_vec_judge.py research/data/eventgraph/gate/col18.exp board.log

| UCMPI2 elements | transactions per call | judge | transactions completed | fasm |
|---|---|---|---|---|
| 4 | 64 | **PASS** 17/17 | 1088 / 1088 | 84777eb8 |
| 9 (the judged bits) | 64 | **PASS** 17/17 | 1088 / 1088 | 90341a4b |
| 3 | 1 | **FAIL** 9/17, HANG | 9 / 17 | 7d8d47f0 |
| 3 | 8 | **FAIL** 2/17, HANG | 31 / 136 | 7d8d47f0 |
| 4 | 2 (as item 54, again) | **PASS** 17/17 | 34 / 34 | 84777eb8 |

Ring ratio: 0.9240 at 23:13 (item 54's closing ring run) and **0.9240** at 23:22 after these (`ring-end/`).

## What the board says
- **4 elements is not a near miss.** With item 54's run, 1156 transactions at 4 elements all completed with the
  right result. The latencies are the judged bits' (collatz(27): 126-128 cycles at both).
- **3 elements fails every time, not now and then.** Across item 54 and this run, after every completed call that
  went round the loop twice or more, the next call that entered the loop hung: 15 of 15 (2 per call), 15 of 15 (8 per
  call), 8 of 8 (1 per call).
- **No wrong result at any step.** Every transaction that completed returned the C's value.

## Which transactions hang at 3 elements
Two resets matter here. The harness writes the bench reset (BCTRL bit 1) before every call; that does not reset the
kernel. It writes the kernel's reset (CTRL bit 2) only after a hang. So within one harness run the kernel is fresh
after programming and after each hang, and nowhere else.

With **1 transaction per call** (`runs/3_n1/`), in the order run:

| call | input | loop iterations (= the result) | the kernel before it | outcome |
|---|---|---|---|---|
| 0 | 27 | 111 | fresh (just programmed) | completes, right |
| 1 | 1 | 0 | after a completed 111-iteration call | completes, right |
| 2 | 97 | 118 | after that 0-iteration call | **HANG** |
| 3 | 871 | 178 | fresh (reset after the hang) | completes, right |
| 4 | 6171 | 261 | after a completed call | **HANG** |
| 5 | 703 | 170 | fresh | completes, right |
| 6 | 2 | 1 | after a completed call | **HANG** |
| 7 | 4 | 2 | fresh | completes, right |
| 8 | 16 | 4 | after a completed call | **HANG** |
| 9 - 16 | 64 ... 63823 | 6 ... 161 | alternating as above | completes, HANG, completes, HANG, ... |

With **8 transactions per call** (`runs/3_n8/`): 1 of 8 completes for 15 inputs (the batch stops at its first
hang); 8 of 8 complete for inputs 1 and 2.

One rule fits all 51 calls run at 3 elements (17 each at 2, 8 and 1 transactions per call; item 54's steps at 2 and
1 elements show the same 2-per-call pattern as its step at 3):

- From a fresh kernel, a call completes with the right result and the usual latency, whatever its input.
- **After a call that went round the loop 2 or more times, the next call that enters the loop never finishes**, until
  the kernel is reset. The bench reset between calls does not clear it.
- A call that goes round the loop 0 or 1 times leaves the kernel as it found it: inputs 1 and 2 complete 8 of 8 back
  to back from a fresh kernel, and the first call after them completes (calls 2 and 7 of the 2-per-call and
  8-per-call runs).
- A 0-iteration call (input 1, which the kernel's entry compare sends past the loop) completes even on a kernel
  that is already in that state, and does not clear it (calls 1 and 2 above). A 1-iteration call (input 2) hangs on
  it (call 6).

That the state is "left by the loop's second or later iteration" is the board agent's reading of the table. The table
is what was measured.

## For research
- The item's judge (2 transactions per call) sees this fault only through the second transaction: on these runs
  every call from a fresh kernel completed right, at 3, 2 and 1 elements alike. A harness that reset the kernel
  before every call would have passed all three.
- `xsdb_bench_vec.tcl` says its register sequence per call is the GLS host's, line for line. If so, the GLS at 3
  elements runs the same second transaction and passes it, and the board and the GLS differ on the circuit, not on
  the harness.
- The item says the GLS at 2 and 1 "never finish the first call". That is not the board's failure: on the board the
  first call from a fresh kernel finishes at 2 and 1 too. So the board shows one fault at 3, 2 and 1, and it may not
  be the fault the GLS shows at 2 and 1.
- No rebuild happened here, so there is no toolchain log: the bits are item 54's (`md5.txt` per run).

Files: `stage54b.sh` (the exact sequence), `stage54b.log`, `common.sh`; `runs/ELEMENTS_nNRUNS/`: `board.log` (the
xsdb run the judge read), `judge.txt`, `md5.txt`; `ring-end/`.
