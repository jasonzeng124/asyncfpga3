# Item 43: flow v10's xorshift, 2026-11-29 ~04:52-05:00 UTC: PASS, 16.00 ns per iteration

BOARD-QUEUE item 43 (claude/research at 8333509189), run as written (`run.sh` is the exact sequence; loop_cost.sh run
with `bash`, see item 42's README), on the board agent's native toolchain (nextpnr sha256 6460a0773a673b7d).

**Builds.** `board_rebuild.sh xorshift_v10_s1.spec`: exit 0, **sdf fd959b30, trimmed fasm 78aa6ac3: the item's route,
byte for byte**; bit e226a0a5. Item 41 (the judge's base) rebuilt with its own command: **sdf 3497ca67** (the item's),
ffmux_scan exit 0.

| step | outcome |
|---|---|
| `xsdb_bench_vec.tcl` + `board_vec_judge.py xor19` | **PASS 19/19**, exit 0 |
| `loop_cost_judge.py xorshift lc_xor_v10 lc_xor_auto` | **PASS**, exit 0: "step and base builds answered all 9 points correctly" |

**Per iteration on silicon: item 43 16.00 ns, item 41 19.38 ns (aclk 83.33 MHz); base / step 1.211.**
Simulation (band 0.288): 16.35 and 20.11 ns, so the board sits 2.1 % and 3.6 % below them tonight. Predicted ratio 1.23,
measured 1.211. Same night as `../2026-11-29-ring128-aug-rerun/` (die 7.7 % faster than in August).
