# Item 54: make it fail on purpose, 2026-11-29 23:04-23:13 UTC: the line passes at 9 / 7 / 5 / 4 elements and FAILS at 3 / 2 / 1; first failing step 3 (predicted 2)

BOARD-QUEUE item 54 (claude/research c6b8746f30), run as written, `XRAY_DB` set. Flow v14's collatz s1 (item 49's
route) with ONE matched-delay line, `BD_SZ_BRIDGE_I_UDUT_UCMPI2` (the loop-exit compare's), shortened in steps by LUT
INITs only:

    cells/verify/toolchain.sh
    BQ_RUNS=$HOME/runs/mg_col research/tools/suite/board_rebuild.sh research/data/suite/board/v14p/collatz.spec
    for L in 9 7 5 4 3 2 1; do
      research/tools/margin/margin_step.sh research/data/suite/board/v14p/collatz.spec $HOME/runs/mg_col BD_SZ_BRIDGE_I_UDUT_UCMPI2 $L $HOME/runs/mg_col_$L | tail -1
      ( cd cells && hw/board.sh $XSDB hw/xsdb_bench_vec.tcl $HOME/runs/mg_col_$L/hw/bq_collatz_1/collatz_bench_gen.bit ../research/data/eventgraph/gate/col18.hex ) > $HOME/runs/mg_col_$L.log 2>&1
      python3 research/tools/suite/board_vec_judge.py research/data/eventgraph/gate/col18.exp $HOME/runs/mg_col_$L.log; echo "STEP UCMPI2=$L exit $?"
    done

`toolchain.sh` exit 0 (native nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok). `base exit 0`: sdf
2a5c5247, trimmed fasm 90341a4b, ffmux-clean: item 49's route. Every `margin_step.sh` line printed the fasm md5 the
item lists and "0 not a LUT INIT".

## The STEP lines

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

Ring ratio (the August ring route, this die against August): **0.9237** at 23:01 before the steps, **0.9240** at
23:13 after them (`ring-start/`, `ring-end/`).

| UCMPI2 elements | judge | fasm | fasm lines off the judged bits | transactions completed | calls whose result = the C's | latency summed over the 17 calls (12 ns cycles) |
|---|---|---|---|---|---|---|
| 9 (the judged bits) | **PASS** 17/17 | 90341a4b | 0 | 34 / 34 | 17 | 1863.5 |
| 7 | **PASS** 17/17 | 3e3743a6 | 4 | 34 / 34 | 17 | 1863.5 |
| 5 | **PASS** 17/17 | d9cf5439 | 4 | 34 / 34 | 17 | 1855.0 |
| 4 | **PASS** 17/17 | 84777eb8 | 4 | 34 / 34 | 17 | 1859.0 |
| 3 | **FAIL** 2/17, HANG | 7d8d47f0 | 4 | 19 / 34 | 17 | 1859.0 |
| 2 | **FAIL** 2/17, HANG | d2fb5452 | 4 | 19 / 34 | 17 | 1860.0 |
| 1 | **FAIL** 2/17, HANG | 631fdbf0 | 4 | 19 / 34 | 17 | 1862.0 |
| 9 again, after the failing steps (the board agent's addition) | **PASS** 17/17 | 90341a4b | 0 | 34 / 34 | 17 | 1858.5 |

## Against the prediction (written before any run)
Predicted: 9 / 7 / 5 / 4 / 3 PASS 17 / 17, 2 and 1 FAIL; "the board's first failing step should be 2 (3 if its
compare path is a little slower than modelled)".

- **The item's own pass condition is met:** every step the GLS passes was run, and the steps that must fail (2 and
  1) FAIL. The experiment can show a failure, and it did.
- **The first failing step on the board is 3, not 2.** The GLS at the measured band passes 3 (17 / 17) and puts the
  edge between 3 and 2 elements. The board puts it between 4 and 3: one element less margin than the model. Of the
  shipped 9 elements, 5 can go and the answers stay right; the 6th cannot.
- Every board item before this one passed (the item's own words). This is the first FAIL, and it is one the item
  asked for.

## How it fails (for research: this is not the GLS's failure as the item describes it)
The harness resets the bench before each call and then issues 2 transactions of that call back to back
(`xsdb_bench_vec.tcl`, nruns 2). At 3, 2 and 1 elements, the three steps look alike:

- **The first transaction after the reset completes, with the right result and the usual latency**, for all 17
  inputs (collatz(27): 127-128 cycles and 0x6f at every step, failing or not).
- **The second transaction never completes** for 15 of the 17 inputs (the harness gives up after about 4.3 s of
  polling; a failing step took about 95 s, not "well under a minute").
- The 2 inputs whose two transactions both complete are **1 and 2** (results 0 and 1). Input 4 (result 2) already
  hangs on its second transaction. So a call that goes round the loop more than once leaves the kernel unable to
  finish the next call.
- No wrong result was returned at any step: every completed transaction equals the C's.

The item says the GLS at 2 and 1 "never finish the first call". On the board the first call after a reset does
finish at 2 and 1 (and at 3); it is the next one that hangs. If your GLS run issues the same 2 transactions per
call, the two disagree on which transaction hangs.

**Added 23:27 UTC, after a follow-up run** (`../2026-11-29-item54-followup-edge/`, the board agent's own): 4 elements
passed 1088 of 1088 transactions at 64 per call, and 3 elements fails the same way every time. The per-call reset
above is the bench's and does not reset the kernel; the harness resets the kernel only after a hang. With 1
transaction per call the hangs alternate with completed calls, which shows the fault is state that a completed call
of 2 or more loop iterations leaves in the kernel.

## Other things the logs show
- **Shortening this line buys no speed.** The latency summed over the 17 calls is 1855-1864 cycles at every step
  (0.5 % apart, inside the 12 ns clock step): this line does not set the loop's period.
- **The board is not left damaged or stuck by a failing step.** The judged bits ran again after the three failing
  steps and PASS 17 / 17 with the same latencies (`steps/9_again/`).
- The bit md5 is not an identity: the two builds of the 9-element step have the same fasm (90341a4b) and different
  bit md5s (cf78dbbc, f2744e59). Use the fasm md5.

## For research: the queue's text
`research/BOARD-QUEUE.md` on the public branch spells this desktop's home path, login name included, in 6 places (the
`${XSDB:-...}` defaults, item 54's among them). `$HOME/...` would do, or no default at all: the scripts already
default to the right xsdb.

Files: `stage54.sh` (the exact sequence), `stage54.log` (its whole output), `common.sh`, `toolchain.txt`; `base/`
(`rebuild.txt`, `build.txt`, `build.log`, `trim.log`: the base rebuild); `steps/N/`: `board.log` (the xsdb run the
judge read), `judge.txt` (the judge's whole output), `margin_step.txt` (the step's line), `trim.log`, `md5.txt` (full
md5s of the step's bit and fasm); `ring-start/`, `ring-end/`.
