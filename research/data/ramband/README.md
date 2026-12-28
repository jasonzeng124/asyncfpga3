# The RAM band: pricing the RAMB18's clock-to-out at the board's measured band (2026-11-29 evening; staged)

**What the board said** (BOARD-QUEUE item 50, claude/board results/2026-11-29-item50-ram-ff-band, 18:01-18:04 UTC, the
August ring route at 0.9238 of August in the same session): RAMB18 CLKARDCLK -> DOADO (the write-first path) y 0.30
+- 0.01 on both routes, slice FF C -> Q y 0.36 / 0.46 +- 0.04, LUT-only rings x 0.229 / 0.228. At this die the RAM's
clock-to-out is 585 + 0.30 x 1869 = 1146 ps; rule C (cells/verify/tighten.py) prices T_CO = 2454 ps (prjxray's
SLOW_MAX) at every corner, and every memory port's `uco` line is sized to trail the RAM clock by it.

**The rule, opt-in, two pieces:**
1. `research/tools/corner_sdf.py` **CA_RAM_BAND=m50** (in the tree; unset: byte-identical, checked on fill s1's
   route at band 0.31): the rule corners' RAMB18E1 / SLICE_FFX bands become item 50's, with a guard, carried to the
   corner's band by one ring delay scale (rho 0.314, as m36) at each class's own rho (RAMB 585 / 2454, FF 102 / 322).
   RAMB at y 0.40 (the measured 0.30 + 0.10: the READ path is not what item 50 timed), FF at 0.52 (the top of the two
   routes' band). At the rule corners: band 0.20 -> RAMB y 0.370 (CLK -> DO 1277 ps), FF 0.479; band 0.31 -> RAMB
   0.485 (1491 ps), FF 0.637.
2. `cells/verify/tighten.py` **BD_RAM_TCO_SDF=1** -- `tighten_tco.patch` here, NOT applied: cells/verify's git tree id
   keys the AUTO_CKPT resume memos of the flow-v14 parts still running on the farm, so it goes in when none is in
   flight. With it, rule C takes each RAM's own CLKARDCLK -> DO arcs from the SDF it reads (the corner SDF of piece 1)
   instead of the constant. T_SU (rule B) and the hold bound stay at prjxray's widest: formal A73 found the thin RAM
   races are setup races, and item 50 does not measure the setup checks.
   Checked on fill s1 v14's route (the item-51 control): corner SDF at 0.31 with m50 -> rule C "t_co 1491 -> margin
   3146 ps" on both RAMs (head tighten, or the patch without the knob: "t_co 2454 -> margin 2183").

**The guard's argument, corrected 2026-11-29 (formal A86):** this section said the guard was backed by formal A79 /
A81's proved margins ("T_CO priced at y_r is proved safe while the reads' true y <= y_r + 0.28"). That overstated
them: A79 / A81 prove the routes AS BUILT, with their clock-to-out lines sized for SLOW_MAX, where the read path's y
does not matter; they prove nothing about a route built under this rule, whose lines are re-sized and whose
placement and other lines move with them. What stands: pricing at y 0.40 against a write-first measurement of 0.30
leaves the read path 0.10 above the write path before the rule's assumption breaks -- an engineering guard, not a
proof. What would prove it, per route: formal's lean_ramco.py / lean_ramopen.py on a route BUILT with the rule, with
CLK -> DO at the reads' worst plausible y; formal will run them on the first such route (A86). The rule stays staged
("Later" in the journal: a small lever by the owner's rule) until then.

**The judge to go with it:** `research/tools/corner/bench_gate_m50.sh` (DRAW_MODEL=m50 in suite_one.sh): every class
the board measured at its band -- item 36's CARRY4 / F7, item 48's one band for chains and logic (chains = the rest
+- 0.02), item 50's RAMB [0.25, 0.35] and FF [0.30, 0.52] at x0 0.2285 carried to the draw's operating point -- and a
route's four draws in four quarters of each band (rest, RAMB, FF), shuffled per (kernel, seed) (claude/audit T206).

**What the speed is worth** (research/data/corner/cycles.md, timed graphs at the measured band, clock-to-out lines
only, same placement): memsum s1 -3.8 % on top of the port fast fall, fill s1 -6.3 % before the store token (0 after),
image_resize s3 -2.4 %, if_loop_2 s1 -1.9 %. A flow A/B (v15 with and without) is the measurement.
