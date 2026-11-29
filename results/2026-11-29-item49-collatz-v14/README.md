# Item 49: flow v14's collatz beside item 42, one session, 2026-11-29 18:12-18:16 UTC: both PASS 17/17; ratio 1.078

BOARD-QUEUE item 49 (claude/research 58e6b377bd), commands as written, `XRAY_DB` set. `cells/verify/toolchain.sh`
ok (native nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok; not 6e5d2244, a different build of the same
source and patches).

| build | rebuild (board_rebuild.sh) | vectors (board_vec_judge.py col18) | ns per iteration (vec_slope.py, 16 calls, 1-334 trips) |
|---|---|---|---|
| item 42 (flow v10 s1) | exit 0, **sdf 0f050078, trimmed fasm 6ef8e077** (the item's), bit 7d452ee7 | **PASS 17/17**, exit 0 | **14.287 +- 0.021** |
| item 49 (flow v14 s1) | exit 0, **sdf 2a5c5247, trimmed fasm 90341a4b** (the item's), bit 39c56765 | **PASS 17/17**, exit 0 | **13.248 +- 0.015** |

`vec_slope.py`: **ratio item 42 / item 49 per iteration: 1.0784.**

Against the prediction (written 09:35 UTC before the run): both PASS, yes. Ratio 1.057 within 1.02-1.09: inside the
range, 2.0 % above the point prediction. Against the model (both simulated at last night's measured band: 14.131 /
13.365): item 42 is +1.1 % and item 49 is -0.9 %. Item 42 repeats last night's 14.34 within 0.4 %. Same session's
ring: 0.9238 before, 0.9237 after.

The first pass's two "item 49" vector logs measured item 48's August bitstream (both rebuilds had failed; see the
session README) and are not here.

Files: `vec_col_i42.log`, `vec_col_v14.log` (the xsdb runs), `judge.txt` (rebuild lines, both judges, vec_slope),
`rebuild_*.log`, `toolchain.txt`.
