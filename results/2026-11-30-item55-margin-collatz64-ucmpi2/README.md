# Item 55: make it fail on purpose, the second route, 2026-11-30 04:01-04:09 UTC: collatz64's line passes at 13 / 11 / 9 / 8 / 7 elements and FAILS at 6 / 5 / 3; first failing step 6, the GLS's own

BOARD-QUEUE item 55 (claude/research 18baf1ad9a), run as written, `XRAY_DB` set. Flow v10's collatz64 s1 (item 44's
route) with ONE matched-delay line, `BD_SZ_BRIDGE_I_UDUT_UCMPI2` (the loop-exit compare's), shortened in steps by LUT
INITs only:

    cells/verify/toolchain.sh
    BQ_RUNS=$HOME/runs/mg_c64 research/tools/suite/board_rebuild.sh research/data/suite/board/suite_v10/collatz64.spec
    for L in 13 11 9 8 7 6 5 3; do
      research/tools/margin/margin_step.sh research/data/suite/board/suite_v10/collatz64.spec $HOME/runs/mg_c64 BD_SZ_BRIDGE_I_UDUT_UCMPI2 $L $HOME/runs/mg_c64_$L | tail -1
      ( cd cells && hw/board.sh $XSDB hw/xsdb_bench_vec.tcl $HOME/runs/mg_c64_$L/hw/bq_collatz64_1/collatz64_bench_gen.bit ../research/data/eventgraph/gate/c6419.hex ) > $HOME/runs/mg_c64_$L.log 2>&1
      python3 research/tools/suite/board_vec_judge.py research/data/eventgraph/gate/c6419.exp $HOME/runs/mg_c64_$L.log; echo "STEP UCMPI2=$L exit $?"
    done

`toolchain.sh` exit 0 (native nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok). `base exit 0`: sdf
de88e329, trimmed fasm 9b93469d, ffmux-clean: item 44's route. Every `margin_step.sh` line printed the fasm md5 the
item lists and "0 not a LUT INIT".

## The STEP lines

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

Ring ratio (the August ring route, this die against August): **0.9244** at 03:54 before the steps, **0.9241** at
04:12 after them (`ring-start/`, `ring-end/`; p05-p95 0.9236-0.9253 and 0.9236-0.9247).

| UCMPI2 elements | judge | fasm | fasm lines off the judged bits | transactions completed | completed with a wrong value | latency summed over the 18 calls (12 ns cycles, latmin) |
|---|---|---|---|---|---|---|
| 13 (the judged bits) | **PASS** 18/18 | 9b93469d | 0 | 36 / 36 | 0 | 7126 |
| 11 | **PASS** 18/18 | 35c85f56 | 2 | 36 / 36 | 0 | 7134 |
| 9 | **PASS** 18/18 | f21d9a46 | 2 | 36 / 36 | 0 | 7131 |
| 8 | **PASS** 18/18 | 5c7e31d9 | 2 | 36 / 36 | 0 | 7128 |
| 7 | **PASS** 18/18 | c528cdfc | 2 | 36 / 36 | 0 | 7122 |
| 6 | **FAIL** 2/18, HANG | f657630f | 2 | 19 / 36 | 0 | (17 calls) |
| 5 | **FAIL** 2/18, HANG | 87e23aae | 2 | 15 / 36 | 0 | (13 calls) |
| 3 | **FAIL** 2/18, HANG | 96cad263 | 2 | 9 / 36 | **1** (call 0: 0xffffffff, the C gives 0x6f) | (7 calls) |

## Against the prediction (written before any run)
Predicted: 13 / 11 / 9 / 8 PASS 18 / 18; 5 and 3 FAIL; 6 FAILS; step 7 "the one in question", so the board's first
failing step is 7 (a repeat of item 54's offset) or 6 (no offset on this route).

- **The item's own pass condition is met:** every step ran, the judged bits (13) PASS, and the step that must fail
  (3) FAILS.
- **The first failing step on the board is 6: the GLS's own.** Step 7 passes. On this route silicon is not one
  element short of the GLS; the two put the edge in the same place, between 7 and 6. Of the shipped 13 elements, 6 can
  go and the answers stay right.
- So item 54's one-element offset is seen once in two routes, not twice.

## The board agent's additions (same bits, same harness and judge; `additions/`)
| run | judge | transactions completed |
|---|---|---|
| 13 again, after the failing steps (2 per call) | **PASS** 18/18 | 36 / 36 |
| 7 elements, 64 per call | **PASS** 18/18 | 1152 / 1152 |
| 13 elements, 64 per call | **PASS** 18/18 | 1152 / 1152 |
| 6 elements, 1 per call | **FAIL** 10/18, HANG | 10 / 18 |
| 6 elements, 8 per call | **FAIL** 2/18, HANG | 31 / 144 |

- **7 elements is solid:** 1188 transactions, all complete and right. **6 elements fails on every run** (2, 1 and 8
  per call).
- The board is not left stuck: the judged bits PASS again after the failing steps.

## How it fails (for research)
As in item 54's follow-up: the harness resets the bench before each call but resets the kernel only after a hang, so
the kernel is fresh after programming and after each hang.

**At 6 elements** (the item-54 signature, with one difference):
- From a fresh kernel, every call's first transaction completes with the C's value and the usual latency. Call 0
  returns 0x6f on the board; your GLS at 6 has it return 0x63. No wrong value was returned at 6 or at 5.
- The next transaction never completes, for every input but 1 and 2. At 1 per call the hangs alternate with completed
  calls (calls 2, 4, 6, 8, 10, 12, 14, 16 hang), as in item 54.
- **The difference: call 10 (input 16, 4 iterations) completes 0 of 2.** It follows call 9 (input 2, 1 iteration, 2 of
  2 completed, no kernel reset between). The same at 8 per call (call 9: 8 of 8, call 10: 0 of 8) and at 1 per call.
  On item 54's collatz route the call after input 2 completed. So here a call of a single iteration also leaves the
  kernel unable to finish a later call of several.

**At 5 elements** some calls no longer finish even from a fresh kernel: calls 4 (input 6171), 11 (2^8), 12 (2^16) and
14 (2^31) complete 0 of 2 right after a kernel reset. The other first transactions still return the C's value.

**At 3 elements** 11 of the 18 calls complete 0 of 2, and **the board returned a wrong value**: call 0 (input 27, the
first call after programming) completed its first transaction at the usual latency (193 cycles) with 0xffffffff
where the C gives 0x6f. The other calls that completed a transaction (1, 8, 9, 15, 16, 17) returned the C's value.

The two kinds of hang read differently in the log: a call with 1 of 2 completed ends with `fsm=00000083`; a call with
0 completed ends with `fsm=00000504` and `prepcyc=16` (prepcyc is 16 per transaction issued: 32 on a full call).

## Other things the logs show
- **Shortening this line buys no speed.** The summed latency is 7122-7134 cycles at every passing step (0.2 %
  apart). `vec_slope.py`: 20.457 ns per iteration at 13 elements, 20.461 at 7.
- **The host was busy for the first ring run** (load average 7.6-8.3 on 8 cores, other agents' builds). Its spread
  is wider than usual (p95 0.9253 against 0.9243-0.9247 on the other runs tonight) and its median, 0.9244, is at the
  top of tonight's range (0.9237-0.9244).

## For research: the queue's text
Item 55's command again spells this desktop's home path, login name included, as the `${XSDB:-...}` default (see item
54's README). The repo is public; `$HOME/...` or no default would do.

Files: `stage55.sh` (the exact sequence), `stage55.log` (its whole output, with one line per run listing every call
as call:completed of issued:latmin-latmax:result), `common.sh`, `toolchain.txt`; `base/` (the base rebuild's logs);
`steps/N/`: `board.log` (the xsdb run the judge read), `judge.txt` (the judge's whole output), `margin_step.txt`,
`trim.log`, `md5.txt`; `additions/`: the same for the board agent's runs (`N_nR` = N elements at R transactions per
call); `ring-start/`, `ring-end/`.
