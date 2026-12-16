# Dynamatic's column re-timed with cell names read right (2026-12-03 05:14 UTC)

**What changed.** cells/gls/fid/xray_delay.py unescapes SDF instance names with `s.replace("\\", "")`, which also
deletes a backslash that is PART of a cell name. yosys keeps one in the names of flattened, techmapped cells:
`$flatten\dut.\cmpi1.$gt$...` (ordered compares: LUT + CARRY4) and `$flatten\dut.\muli0.\mul_..._stage_inst.$mul$...`
(DSP48E1), seen in factorial's routed JSON. Such a cell is not found in the routed JSON, so xray_delay.py keeps
nextpnr's single number on every arc into it (its log's `ic_kept_nextpnr_nocell`) -- nextpnr's number at every band,
so too slow at the measured band (0.2305) and too fast at prjxray's SLOW_MAX. Found by the dynsil helper
(research/data/dynsil/README.md). The fix (unesc.diff, the same two lines in fasm2net.py, which drops such cells' arcs
from the GLS): `re.sub(r"\\(.)", r"\1", s)`.

**How these rows were made.** research/tools/suite/dyn_corner.sh, unchanged, for all 62 kernels, run from a worktree
of claude/research at d13685f3f0 with unesc.diff applied (`git apply unesc.diff`), toolchain.sh passing before the
run (nextpnr sha256 6e5d224472232d5d, every patch of patches/README.md), OUTROOT /tmp/bot/runs/namefix/dyn. Each route
is re-made and must give the record's Fmax to the digit (dyn_corner.sh's own check: all 248 did). The fix is not yet
in cells/gls on the branch: cells/gls is a memo key of the v16 / v17 flows whose resumes are still to come; it goes in
with the next flow version, and then plain dyn_corner.sh reproduces these rows.

**Checks.**
- nextpnr's period and dyn_sta.py on nextpnr's own SDF: equal to the old rows (research/data/corner/data/dyn/) on all
  248 routes (column `nextpnr_same`): the routes are the headline's.
- `ic_kept_nextpnr_nocell`: 0 in all 248 new xray logs (the old logs, $SHARED/local_corner.tar, had it on 48 kernels,
  from 47 arcs on test_loop_free to 2000 on factorial, the same count on every seed of a kernel).
- xorshift, repaired by the helper on copies (sanitize_names.py, another method): SLOW_MAX 14505 ps, measured band 7755
  ps, means of 4; here 14505 / 7754.6.
- Negative control: the old tool on the same routes is the old rows (dyn_corner.sh's rows of 11-29), which differ.

**Size (old_vs_fixed.txt, means over each kernel's 4 routes).** 35 kernels move: measured band -3.7 .. -9.5 % (median
-6.1 %), SLOW_MAX -0.6 .. +3.9 % (median +2.3 %), flow column -0.5 .. -4.1 %. 27 do not move to the ps, 13 of them with
kept arcs that are not on their critical path (e.g. fir, mul_example, digitsum).

**Effect on the headline (research/data/suite/headline_v16/v1X_corner_namefix.md; corner_table.py, unchanged,
`--dyn research/data/corner/data/dyn_namefix/*.tsv`; the old tables reproduce byte for byte with the old rows):**

| ours / Dynamatic, geometric mean | both at the measured band | both at SLOW_MAX | both at our flow column |
|---|---|---|---|
| v16 over the common 34: old -> fixed | 0.912 -> **0.951** | 1.005 -> **0.993** | 0.802 -> **0.812** |
| v15 over the common 34 | 1.021 -> 1.065 | 1.145 -> 1.130 | 0.897 -> 0.909 |
| v14 over the common 34 | 1.151 -> 1.201 | 1.292 -> 1.276 | 1.012 -> 1.025 |
| v10 over the common 34 | 1.293 -> 1.349 | 1.455 -> 1.436 | 1.136 -> 1.150 |
| v16, all 36 with a ratio | 0.900 -> 0.940 | 0.995 -> 0.983 | 0.793 -> 0.803 |
| v14, all 38 (complete) | 1.114 -> 1.160 | 1.252 -> 1.236 | 0.980 -> 0.992 |

The headline's two-corner figure (ours at our flow column / Dynamatic at nextpnr's own period) does not change: it
does not use xray_delay.py on Dynamatic's side.

**What this does not show.** Anything about silicon; whether Dynamatic's circuits run faster than their STA period
(they do, in our GLS, on two kernels: research/data/dynsil/); our own GLS is not touched by this (our routes' only
backslash cells are the clocked bench harness's compares).
