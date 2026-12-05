# Idle-time list I2, run again in a tree before the memory-port fix, 2026-12-05 08:42-11:31 UTC: 55 of 55 PASS (450 of 450 calls)

BOARD-QUEUE idle list I2 (items 53, 53b, 53c, 53d), the four `board_suite.sh` commands as written there, from a run tree
at research cf306a4941 (`~/runs/tree_cf306a`), as the afpga session advised after my first attempt
(`results/2026-12-05-idle-I2-v14-seed1-repeat1`: 25 PASS, 30 NOT RUN, because research 4051a2b05b changed the memory
kernels' netlist). Native toolchain, `toolchain.txt` sha256 6460a0773a673b7d, exit 0. `stage_i2c.sh` / `stage_i2c.log` are the sequence.

| part | last line | exit |
|---|---|---|
| v14_1b | `board_suite: 18 of 18 kernels PASS` | 0 |
| v14_1b_r1 | `board_suite: 11 of 11 kernels PASS` | 0 |
| v14_1a | `board_suite: 18 of 18 kernels PASS` | 0 |
| v14_1a_r1 | `board_suite: 8 of 8 kernels PASS` | 0 |

All 55 rebuilds printed `OK` at the spec's sdf and trimmed fasm md5 (`PART/KERNEL/rebuild.txt`). Prediction (55 of 55 PASS): met.
The second half of the prediction (each kernel's per-call time within +-1 % of its earlier value times the ring change)
is not computed here; every `board.log` is in the folder for research. One thing to know: binary_search's rebuilt bit md5 is
c7c14e00 here, 3c2d2f9e in item 53, at the same sdf and trimmed fasm md5s; I did not look into why.

**Ring ratio** (August ring route, `RO_FORCE=1`): 0.9247 before (08:39), 0.9243 after (11:31).

## Notes
- The first attempt in this tree (`stage_i2b_failed_nobuild.log`, ended 08:38 UTC) failed for all 55: a fresh checkout lacks
  the untracked `build/frontend`, so every rebuild stopped on a `cp` error and nothing was programmed. I copied `build/` from
  my other run tree and ran again; this folder is the second run. That frontend is from my usual run tree, not the one at cf306a4941.
  The md5 checks passed for all 55, so the routes are the judged ones.
- Counts as I2 repeat 1 (the earlier attempt does not).

Files: `PART/board_suite.log`, `PART/KERNEL/` (rebuild.txt, board.log, judge.txt, exp.txt, memexp.txt, oracle.err), `ring-*/`, `toolchain.txt`, `stage_i2c.*`, `common_c.sh`.
