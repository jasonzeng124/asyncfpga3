# Item 68a: flow v22's new routes on silicon, 2026-12-20 20:45 UTC - 12-22 02:22 UTC: 52 of 52 PASS, 144 of 144 calls

BOARD-QUEUE item 68a (run tree 4314124f89 + `sobel_s2.spec` from ba04ca9c8e, a18 nextpnr with the sizer, `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`).
The session was started on 12-07, interrupted by a host outage and a planned restart, and run again from scratch on 12-20; the interrupted partial output is not a result and was deleted.
The exact sequence is `stage68a.sh` (with `common_i.sh`): toolchain check, ring route, `board_suite.sh` on the 52 specs, ring route. Item 69 and item 73 shared the board lock and the CPUs while it ran, so the rebuilds were slow (1-3 h for the larger routes).

## Verdict
`board_suite: 52 of 52 kernels PASS`, **144 of 144 calls** (`board_suite.log`; `kernels/K/{rebuild,board,judge,exp,memexp}.txt`).
Kernels: fill, fir, image_resize, mul_example, share_test_2, sobel, stencil_2d, sumi3_mem, test_bitint, test_flatten_array, test_stdint, vector_rescale, video_filter (seeds 1-4 where listed in `kernels/`).
`cells/verify/toolchain.sh` with the x34 tree: sha256 21819bff7136bf7c, every fingerprint ok (`toolchain.txt`).
All 52 rebuilds printed `OK` at their spec's sdf and trimmed fasm md5 (none "NOT the route judged"); every `oracle.err` is empty. No FAIL, HANG or NOT RUN.

## Against the prediction (52 of 52 PASS, 144 of 144 calls): exactly that
The part of the prediction about per call time against the farm GLS (0.93-0.98) was NOT computed here: the board logs hold the raw runs and research can do the comparison from `kernels/*/board.log`.

## Ring ratio (August ring route, `RO_FORCE=1`)
Before: **0.9241** (`ring-before/`), after: **0.9247** (`ring-after/`, links 31 and 63 both 0.9247).

## Notes
- Board leases were renewed by a keeper loop every 40 min; the board lock serialised the measurements against items 69 and 73.
