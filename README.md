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
