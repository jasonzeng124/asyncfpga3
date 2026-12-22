# Item 74: trip fusion + the rule-E lap cut on silicon, 2026-12-22 07:44 - 08:42 UTC: 9 of 9 PASS, 153 of 153 calls

BOARD-QUEUE item 74 (run tree a5c4f9fda4, a18 nextpnr with the sizer, `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`): collatz s1-4, collatz64 s1-4 and sqrtsub s1,
the flow v29 candidate (flow v28 + `BDC_TRIP_FUSE=1` + `BD_SKEW_GATE_LAPS_OFF=1`). The exact sequence is `stage74.sh` (with `common_m.sh`):

    TC=<x34> cells/verify/toolchain.sh
    TC=<x34> BQ_OUT=$HOME/runs/bq_cut research/tools/suite/board_suite.sh research/data/tripfuse/board_cut

with the August ring route before and after (`RO_FORCE=1`).

## Verdict
`board_suite: 9 of 9 kernels PASS`, **153 of 153 calls** (`board_suite.log`; `kernels/K_sS/{rebuild,board,judge,exp,memexp}.txt`).
`cells/verify/toolchain.sh` with the x34 tree: sha256 21819bff7136bf7c, every fingerprint ok (`toolchain.txt`).
All 9 rebuilds printed `OK` at their spec's sdf and trimmed fasm md5 (none "NOT the route judged"); every `oracle.err` is empty. No FAIL, HANG or NOT RUN.

## Against the prediction (9 of 9 PASS, 153 of 153 calls): exactly that
This is the first silicon result for a fused trip region and for routes sized under the lap cut; sqrtsub s1, whose region line the audit puts at 41 ps at bench_gate's worst corner, passed all 13 calls.
The per-call time against the routed GLS (predicted 0.93-0.98) was NOT computed here; research can do it from `kernels/*/board.log`.

## Ring ratio (August ring route, `RO_FORCE=1`)
Before: **0.9251** (`ring-before/`), after: **0.9257** (`ring-after/`).

## Notes
- The run took about 1 h (the in-place rebuilds were quicker than the queue's estimate on a quiet host).
