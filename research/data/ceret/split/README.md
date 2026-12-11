# A link C-element whose hold loop is not on its output net: bd_c2n_split (2026-12-11, experiment, NOT adopted)

## Why
The C-element return gate (research/tools/ceret_gate.py, flow v26) refused all 12 fresh fold64 builds (suite_v26 tasks
41-44) and v26 ships fold64 s1-s4 with a negative guarded return; fold64 s2 loses a token under back-pressure
(research/data/ceret/fold64_bp/README.md, research/tools/bp/README.md). In each case the cause is the same: a link stage's
`bd_c2n` drives its latch array (64 bits on fold64), and its own feedback pin is one branch of that routing tree, so its hold
loop runs 1.3-2.1 ns where an ordinary C-element's runs 0.15-0.45 ns. The npnr bot was asked on 12-08 to route self-loops
first (research/FOR-NPNR.md); it has not committed since 12-07. This tries a fix in the cell instead of the router.

## The change (split.patch: cells/rtl/bd_ce.v, cells/rtl/bd_link.v, research/tools/ce_return.py)
`bd_c2n_split`: bd_c2n's function (INIT 00B2, I3 = rst) on BOTH outputs of one fractured LUT6_2 (I5 = 1). O5 = h holds
the state and is read only by the site's own I2 pin; O6 = q, the same function of the same pins, drives every reader
(latch enables, the stage's DACK chain, the previous stage's c_next). `bd_link_ctl` instantiates it in place of bd_c2n
(bd_c2n has no other user). nextpnr splits the pair into `<link>...ctl.u.u$LUT6` (O6) and `...ctl.u.u$LUT5` (O5), always
in one site (A6LUT / A5LUT, checked on fold64 s2's n126 stage[1]: SLICE_X16Y19). ce_return.py: a C-element may hold on O5;
the return search then starts at both O5 and the twin's O6 at time 0 (the two switch together from the shared pins).
On the 4 control routes below the patched ce_return / ceret_gate give HEAD's gate lines exactly.

## The test (fixed sizes; nextpnr npnr_a18 8eb763d9512916cd; toolchain.sh ok)
fold64 at the four seeds v26 shipped (2001-2004), each with its shipped route's as-built sizes (results/suite_v26/4N/auto/
sizes_0.vh), untrimmed, no in-place sizer, flow v26's ENV: research/tools/suite/board_rebuild.sh on a spec with INPLACE
unset. Arm "split" = HEAD f3d71f7711 + split.patch (committed in a local worktree only), arm "control" = HEAD. Then
research/tools/bp/bpcheck.sh (4 us hold, points fast x 0.046 / mid x 0.29; each route rebuilt to its sdf first).
rows.tsv, one row per route:

| | split (4 seeds) | control (same seeds, same sizes) |
|---|---|---|
| C-element return gate | **ok on 4 / 4**, worst guarded +100 .. +172 ps | NEG on 4 / 4, -70 .. -1258 ps |
| worst internal return, raw, FAST_MIN | +370 .. +415 ps | -827 .. +267 ps |
| ... SLOW_MAX | +849 .. +1077 ps | -1206 .. +693 ps |
| link C-element hold loop (119 per route), median / max | 339-340 / **396-398 ps** | 218-360 / 1415-1956 ps |
| link loops over 1 ns | 0 | 4-6 per route |
| LUT sites used (A..D x slices) | 7716 / 7730 / 7646 / 7672 | 7715 / 7730 / 7645 / 7672 |
| LUT cells | +119 or +120 (the O5 halves, in sites already used) | |
| back-pressure GLS, fast / mid | PASS 10/10 / PASS 10/10 on all 4, 0 runts, lost 0 | the same |

## What this shows and does not show
- Splitting the hold loop off the output net removes the long self-loops entirely on fold64 (every link loop <= 398 ps
  on 476 cells), at no LUT-site cost, and the gate refuses none of the 4 routes it refuses as control.
- **The back-pressure GLS does not discriminate here**: the controls pass too. Their negative cells are interior links
  (ulink_n_falseResult_43, n_trueResult_26, n53__4, n30, n32), which an output hold never back-pressures (fold64 takes one
  token per call); shipped s2 failed because its negative cell was the output link n126 (control s2's n126 has raw +296 ps).
  A dynamic check of the interior cells needs forcing aimed at each cell's c_next (as fold64_bp/bp_force.v did for n126).
  Not done.
- Fixed sizes, no rule check: these routes are not flow routes and say nothing about speed. The flow sizes in place
  inside nextpnr, and its rule tools find a link's C node by the name `<link>.ctl.u.u/O6` (cells/verify/skew.py,
  tighten.py, research/tools/corner_audit.py, race_find.py, eventgraph/whatif.py, tse.py, sizewhatif.py, fifteen/*.py,
  itercost/line_account.py, cells/gls/ps/gen_runt_mon.py, ...: ~20 files). With the split the node is `...ctl.u.u$LUT6/O6`;
  a lookup that misses it would leave a rule unchecked, silently. Adoption needs those ported first, a check that every
  tool finds the same number of link C nodes in both arms, then a flow A/B.
- One kernel. Other kernels' link loops are shorter (srcfork README: 150-450 ps typical), and O5's loop (median 339 ps)
  is not shorter than O6's on a small net (control median 218-360 ps).
