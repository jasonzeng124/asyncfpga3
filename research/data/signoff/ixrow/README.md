# ixrow: is row Ix (rule_i_cross) a real race or a loose bound? (PROGRAM 5 item 4, fofall A; helper ixrow, 2026-12-23)

The main session saved this report from the helper's final message (the harness refused it a REPORT.md).
MANIFEST.txt gives the md5 of every file. tools/mk_manifest.sh had a user path replaced by `$SHARED` after the copy.

**NOT LANDED.** ixrow.patch raises Ix margins: it removes arcs and nodes from a min. It waits for formal's answer to
Q-IX1 (research/ONCALL/formal.md; formal_question.md here).

## Verdict
The negative Ix rows that kept fofall from adoption (NOT ADOPTED 07:51) are slack in the bound, not a bundling race.
The shipped rise leg is not a real event path: it skips the whole matched delay line.
- Route: fofall_a1 task 106's shipped route, su_sqrtsub_1_1, rebuilt byte for byte (sdf d6befad3, npnr_a21
  e5015ac1c00ecc25).
- HEAD gives Ix -5729 / -6746 at bands 0.20 / 0.31, exactly the farm's numbers. Patched: +4925 / +3956, CLEAN at both bands.

## The legs as paths (that route, band 0.31, worst upstream ulink_n13)
- **Data:** n13's latch pair[8] -> 43 arcs -> ulink_n73_folink lat.pair[2]/A4, 12672 ps. A real longest walk.
- **Shipped rise:** n13 -> uori2.ujoin g3 -> the gate tap into the last element of the gated line -> n73, 2006 ps.
  That tap carries only a falling edge, so a rising request cannot use it.
- **Polarity-correct tables alone:** 4023 ps, still not a real path. The walk leaves through n13's ack into an upstream
  link's inverting input, then crosses other links (for ulink_n10, also n77's latch).
- **Patched rise:** n13 -> join -> uor -> every element of the line -> n73, 12708 ps.
- The ack leg (2051 ps) and the fall leg (2006 ps, which really does take the tap) are real and unchanged.

## GLS on the rebuilt bits
Bits-decoded netlist, prjxray SDF, and a monitor on n73's 32 latch LUT halves that compares enable fall with the last
D change at the pins.
- Chains at 0.20, the rest at 0.31: PASS 13/13, least margin 9400 ps, no late D change over 7040 closes.
- Reverse vertex: PASS 13/13, least margin 11608 ps.
- **NEG 1 (line at 0.3x):** the GLS failed, but not through this race. Two calls were right, then n73's enable toggled
  about every 60 ps and the run hung (killed).
- **NEG 2 (+12 ns on n73's 96 D-pin wires):** bench FAIL 9/13 (1 hang, 3 wrong results), and the monitor counted 2934
  late D changes. The monitor can see this race.

## The fix (ixrow.patch, corner_audit.rule_i_cross only; applies at origin/claude/research 258fcc03cd)
- The rise and fall legs use the single-polarity tables at every node.
- They cross no other latch-enabling link controller and no latch.
- Where no such walk exists, they fall back to the old walk through every node: an upstream stage is never skipped.
- The ack leg and the I-capture decision keep the old walk. Rule S is untouched.
- A margin can only go up. No other row changed anywhere.
- Gate checks:
  - With the line at 0.3x on a real route, the patched row reads -4674 / -3693.
  - ix_onedge_test.py passes on the patch. It fails on HEAD, on the patch without the fallback, and on the patch
    without the skip set.
  - Main session re-ran it 2026-12-23: HEAD FAIL (bypass walk, missing fallback), patched PASS.

## Sample (106, 178, 66, 42, chosen before any result)
All four go from NOT CLEAN to CLEAN at both bands, on the flow's code (63b6bca298) and on the new base (2e3b7f3877).

| task | kernel | Ix 0.31 HEAD | Ix 0.31 patched |
|---|---|---|---|
| 106 | sqrtsub | -6746 | +3956 |
| 178 | usqrt | -4796 | +5003 |
| 66 | ipow | -902 | +19919 |
| 42 | digitsum | -67.7 ns | +41.6 ns |

digitsum has the same fault: its divider's 389-element line is skipped through the tap.

Census (data/ix_rows_census_fofall.txt, origin/claude/cluster f2d161b04b): 48 routes with Ix rows across fofall
a1 / a2 / a8, not 52.
- 23 share the fused-cell structure: sqrtsub 8, ipow 8, usqrt 6, twoloops 1.
- 16 are digitsum / digitdiv with the same three rows.
- 9 not sampled: prime 7, fold64 2.
Only the four sample routes are measured.

## What it does NOT show
- That the argument holds for every structure bdc emits: that is Q-IX1.
- Anything about the prime and fold64 rows.
- It covers one route per sample kernel, one vector set and two vertices with no scatter, and the GLS model is not
  board-fidelity.
- That the trimmed bits (fasm 797bb944) are the judged bits: no fasm md5 is recorded.
- What earlier flow iterations would have shipped: only the shipped route's --no-size verdict is measured.
- The first full local flow run was killed by CPU starvation, so only the shipped route was rebuilt.
