# Item 51: the store token on silicon, 2026-11-29 18:47-18:52 UTC: both PASS 5/5; ctl / slt per iteration 1.270

BOARD-QUEUE item 51 (claude/research 58cacb8250), commands as written, `XRAY_DB` set. `cells/verify/toolchain.sh`
exit 0 (native nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok; not 6e5d2244, a different build of the
same source and patches).

| arm | rebuild (board_rebuild.sh, inside board_suite.sh) | board_suite.sh | ns per iteration (vec_slope.py, 4 calls, 1-40 trips) | fixed per call |
|---|---|---|---|---|
| ctl (flow v14) | **sdf a3f199c9, trimmed fasm 1af00e60** (the item's), bit 1cf3a95e, ffmux-clean | **`fill: PASS 5/5`**, exit 0 | **27.374 +- 0.073** | 58.5 ns |
| slt (flow v14 + BDC_STORE_LOOPTOKEN=1) | **sdf 060c05df, trimmed fasm b958eca2** (the item's), bit 2ef90e1c, ffmux-clean | **`fill: PASS 5/5`**, exit 0 | **21.553 +- 0.079** | 75.9 ns |

`vec_slope.py`'s three lines (`vec_slope.txt`):

    ~/runs/bq_st_ctl/fill/board.log: 27.374 ns per iteration (+- 0.073, 4 calls, 1-40 trips), 58.5 ns fixed per call
    ~/runs/bq_st_slt/fill/board.log: 21.553 ns per iteration (+- 0.079, 4 calls, 1-40 trips), 75.9 ns fixed per call
    ratio ~/runs/bq_st_ctl/fill/board.log / ~/runs/bq_st_slt/fill/board.log per iteration: 1.2701

Both arms: 5 batches, hang=0, id_mismatch=0; out0 and the array after every call equal the C (`*/fill/judge.txt`).

**Against the prediction (written before the run):**
- Both PASS: yes.
- Ratio ctl / slt 1.28, range 1.20-1.36: **1.270**, inside the range, 0.8 % under the point.
- Per iteration against the simulation at last night's measured band (28.31 / 22.12 ns): ctl -3.3 %, slt -2.6 %.
- "slt about 25 ns slower per call outside the loop (54.7 -> 79.5 ns fixed)": the board gives 58.5 -> 75.9, **17.4 ns**.

**How well these four calls resolve it (the board agent's own arithmetic, not the judge's):** the bench counts
latency in 12 ns host cycles and the four calls have 1, 7, 32 and 40 trips. Quantisation alone gives about
+- 0.11 ns on each slope, +- 0.008 on the ratio and +- 2.7 ns on each fixed cost. So the ratio agrees with 1.28 within
about one sigma. The fixed-cost difference (17.4 +- 3.9 against 24.8) is about two sigma low: not settled by this
run. A vector file with longer calls would resolve both.

**The die:** the August ring route ran 0.9237 of August at 18:41 and 0.9237 at 18:52, either side of this item
(`../2026-11-29-late-session/`). Item 50's rings, run just before, give LUT x 0.226 / 0.225.

Files: `ctl/`, `slt/`: `fill/` is board_suite.sh's work folder as it left it (`board.log` the xsdb run, `judge.txt`,
`exp.txt` and `memexp.txt` from the C, `rebuild.txt`); `build.txt`, `build.log`, `trim.log`, `ffmux_trimmed.txt` are
the rebuild's logs and `md5.txt` the hashes of what was programmed. `vec_slope.txt`, `toolchain.txt`.
