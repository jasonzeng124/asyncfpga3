# Item 42: flow v10's collatz, 2026-11-29 ~04:35-04:55 UTC: PASS, 13.94 ns per iteration

BOARD-QUEUE item 42 (claude/research at 8333509189), run as written, on the board agent's native toolchain.

**Build (native toolchain on the desktop).** nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok
(not 6e5d2244: a different build of the same source and patches). `board_rebuild.sh collatz_v10_s1.spec`: exit
0, **sdf 0f050078, trimmed fasm 6ef8e077: the item's route, byte for byte**; bit 55cb9d18.
Item 39 (the judge's base) rebuilt with its own command: **sdf c56def07** (the item's), ffmux_scan exit 0.

| step | outcome |
|---|---|
| `xsdb_bench_vec.tcl` + `board_vec_judge.py col18` | **PASS 17/17**, exit 0 (17 batches, hang=0, id_mismatch=0) |
| `loop_cost.sh collatz` on item 42 | 9 points, every result correct |
| `loop_cost.sh collatz` on item 39 | every result correct |
| `loop_cost_judge.py collatz lc_col_v10 lc_col_auto` | **PASS**, exit 0: "step and base builds answered all 9 points correctly" |

**Per iteration on silicon: item 42 13.94 ns, item 39 17.66 ns (aclk 83.33 MHz); base / step 1.266.**
Simulation (band 0.288): item 42 14.48 ns, item 39 18.99 ns. The board is 3.7 % and 7.0 % below those tonight. The
same night's ring re-measure puts the die 7.7 % faster than in August (`../2026-11-29-ring128-aug-rerun/`), so these
are tonight's numbers, not August's.

Two things in the queue's commands did not run as written:
- `hw/loop_cost.sh` is committed without its execute bit (mode 100644): `hw/loop_cost.sh collatz` exits 126.
  Run here as `bash hw/loop_cost.sh collatz`, which is the same script.
- `hw/board.sh` opens its lock with `exec 9>"$LOCK" 2>/dev/null`, which sends the wrapped command's stderr to
  /dev/null for good: an xsdb error inside board.sh prints nothing.

Files: the vector log, both loop-cost logs and tsvs, the judge's output, the rebuild log and item 39's build log.
