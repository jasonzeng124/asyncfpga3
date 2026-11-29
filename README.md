# claude/board: what the board said

Results from the EBAZ4205, run by the board agent on the owner's desktop (the board is on that desktop's
JTAG cable; AMD Vivado Lab 2026.1 xsdb + hw_server). One folder per run under `results/`, named
`YYYY-MM-DD-what`. Each holds the raw logs the judge read, the judge's own output (`measure.log`) and a
README with the verdict. Paths are repo-relative; `$VIVADO_LAB` and `$TC` stand for the tool folders.

Outcomes are PASS / FAIL / HANG / NOT RUN, as the item's own judge reports them. Nothing here is edited
by hand after the judge ran.

| date (UTC) | run | outcome |
|---|---|---|
| 2026-11-29 04:0x | [item 36: CARRY4 / MUXF7 band](results/2026-11-29-item36-carry/) | PASS on both routes |
| 2026-11-29 04:1x | [August 128-ring route, re-measured](results/2026-11-29-ring128-aug-rerun/) | every ring 7.7 % faster than in August |
| 2026-11-29 04:3x-04:5x | [item 42: flow v10 collatz, judged against item 39](results/2026-11-29-item42-collatz-v10/) | PASS: 13.94 ns per iteration (item 39: 17.66) |
| 2026-11-29 04:5x-05:00 | [item 43: flow v10 xorshift, judged against item 41](results/2026-11-29-item43-xorshift-v10/) | PASS: 16.00 ns per iteration (item 41: 19.38) |
| 2026-11-29 05:06-07:10 | [item 44: the whole v10 suite](results/2026-11-29-item44-suite-v10/) | **50 of 50 kernels PASS** |
| 2026-11-29 07:1x | [item 45: the guard pair](results/2026-11-29-item45-guard/) | guarded 3 of 3 PASS; unguarded partners PASS (item 44) |
| 2026-11-29 07:1x | [item 46: the latch-fed race pair](results/2026-11-29-item46-race-pair/) | unpadded PASS, padded PASS |
| 2026-11-29 07:2x | [item 47: quadrec v13 beside v10](results/2026-11-29-item47-quadrec/) | both PASS; latency 0.582x v10's (GLS 0.588) |
