# Item 57: the second RAM port on image_resize, 2026-11-30 12:57-13:04 UTC: both PASS 2/2; v14 / tp per call 1.992

BOARD-QUEUE item 57 (claude/research 5dc4b45c95), commands as written, `XRAY_DB` set. `cells/verify/toolchain.sh`
exit 0 (native nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok; not 6e5d2244, a different build of the
same source and patches).

| arm | rebuild (board_rebuild.sh, inside board_suite.sh) | board_suite.sh | latency per call (lat_ratio.py) | host cycles per call |
|---|---|---|---|---|
| v14 (flow v14, item 53b's route) | **sdf 095a5aa6, trimmed fasm 37e2d980** (the spec's), bit e2d49bbb, ffmux-clean | **`image_resize: PASS 2/2`**, exit 0 | **47640.0 ns** | 3971 3969 |
| tp (the two-port route) | **sdf 40dcb1d6, trimmed fasm bfe74bc9** (the item's), bit 7e5d3ff6, ffmux-clean | **`image_resize: PASS 2/2`**, exit 0 | **23916.0 ns** | 1992 1994 |

`lat_ratio.py`'s three lines (`lat_ratio.txt`):

    ~/runs/bq_tp_irv14/image_resize/board.log: 47640.0 ns per call (mean of 2 calls; host cycles 3971 3969)
    ~/runs/bq_tp_irtp/image_resize/board.log: 23916.0 ns per call (mean of 2 calls; host cycles 1992 1994)
    ratio ~/runs/bq_tp_irv14/image_resize/board.log / ~/runs/bq_tp_irtp/image_resize/board.log per call: 1.9920

Both arms: 2 batches, each completed 2 of 2, `hang=0 id_mismatch=0`, and the array read back after every call equals
the C (`*/image_resize/judge.txt`; the arrays are the `BENCHMEM` lines of `board.log`, the C's are `memexp.txt`).

**Against the prediction (written before any run):**
- Both PASS: yes. The two-port route, with port B's setup lines at 1 element, returns every array right.
- Ratio v14 / tp 1.93, range 1.81-2.06: **1.992**, inside the range, 3.2 % above the point.
- Per call against the simulation at the measured band (3977 / 2062 bench cycles): v14 3970.0 cycles, **-0.2 %**;
  tp 1993.0 cycles, **-3.3 %**. The two-port route beats its simulation by 3.2 points more than the control does,
  and that is the ratio's 3.2 %.

In item 56 it went the other way: each control beat its simulation by more than its two-port route did (by 1.7 and
1.0 points), and the ratios came out under their points. Over the three kernels the two-port routes run 3.0 %,
0.6 % and 3.3 % faster than simulated, and the controls 4.7 %, 1.6 % and 0.2 %. All six are inside the -5.0 ..
+1.5 % per route you gave in item 56.

**What the board says:** the two-port construction computes right on silicon on a third kernel, two nested loops
over one controller, and runs 1.99x as fast per call as flow v14's route. This is 2 calls of 2 transactions on one
seed at one die speed; it is not a margin measurement.

**How well these calls resolve it (the board agent's arithmetic, not the judge's):** one host cycle is 12 ns, 0.05 %
of the two-port call. Call by call the ratio is 1.9935 and 1.9905, so about 1.992 +- 0.002.

**Repeatability of the control across sessions:** the flow v14 route read 3970 and 3971 cycles in item 53b (ring
0.9241 / 0.9238) and 3971 and 3969 here.

**The die:** the August ring route ran 0.9240 of August at 12:54 and 0.9239 at 13:04, either side of this item
(`ring-start/`, `ring-end/`; p05-p95 0.9235-0.9247 and 0.9235-0.9245).

## For research: the image is 30 x 30, not 32 x 32
The item's text says "32 x 32". The kernel that ran has `#define N 30`
(research/data/suite/dynsrc/image_resize/image_resize.h), and the board read back 900 words per call
(`BENCHMEM ... n=900`), which the judge compared with the C's 900. So each call is 900 inner iterations: 52.9 ns per
inner iteration on the flow v14 route and 26.6 ns on the two-port route, outer loop and call overhead included.
Nothing in the run depends on the text's figure; it is only the item's wording.

Files: `image_resize_v14/`, `image_resize_tp/`: the `image_resize/` folder inside each is board_suite.sh's work
folder as it left it (`board.log` the xsdb run, `judge.txt`, `exp.txt` and `memexp.txt` from the C, `rebuild.txt`);
`build.txt`, `build.log`, `trim.log`, `ffmux_trimmed.txt` are the rebuild's logs and `md5.txt` the hashes of what was
programmed (the bit's hash changes from build to build; the trimmed fasm is the identity). `lat_ratio.txt`,
`toolchain.txt`, `ring-start/`, `ring-end/`, `stage57.sh` (the exact sequence), `stage57.log`, `common.sh`.
