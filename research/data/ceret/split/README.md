# A link C-element whose hold loop is not on its output net: bd_c2n_split (2026-12-11; experiment, then ADOPTED as flow v27)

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

## Adopted as flow v27 (2026-12-11): the tool port, its checks, and the suite run filed

**Why it was unparked.** The router fix asked of the npnr bot on 12-08 has no owner at work (no npnr commit since
12-07), and v26 ships the hazard: fold64 s1-s4 carry a negative guarded return, s2 loses a token under back-pressure.
58 of v26's 60 gate refusals (suite_v26 / v26b / v26br logs) were link C-elements, `...ctl.u.u` (42 pipe stages, 16
links), the class this cell changes; the other 2 were a fork's C-tree (`g2`).

**The port (one idea: read the pair as the bd_c2n it replaces).** `cells/verify/tighten.py`:
- `parse_sdf` folds `<C>$LUT6` / `<C>$LUT5` into one instance `<C>`. Its O6 feeds its own pin with h's net delay plus
  the largest (O5 - O6) IOPATH difference over the pair's shared pins (the O5 output is the slower one, by +28 ps on
  n126 stage[0]), so the loop is never read shorter than it is. The O5 half's own arcs are dropped (its IOPATHs, and
  the copies of the input nets into its pins, which are the same site pins at the same delays).
- `canon_routed_cells` does the same to the routed JSON (the O6 half under the pair's name, its h pin on q's net). It
  is used by tighten's three JSON readers, by skew.py's E_JOIN and by corner_audit's `_routed_cells`.
- So storage census, C-node names and every rule's graph keep bd_c2n's shape on a split route. A bd_c2n route reads
  exactly as before.

Other changes:
- `research/tools/race_find.py` (reads xray_delay's arcs, nextpnr's names) takes the O6 half's name where the arcs use it.
- `research/tools/ce_return.py`: a C-element may hold on O5; the return search starts at O5 and the twin's O6. The
  hold half is named by its instance (nextpnr's split keeps no `src`).
- The cell sits at the END of `cells/rtl/bd_ce.v`: ce_return keys cells by their source line there, and a mid-file
  insert relabelled bd_c3 / bd_c4 rows `?` on routes built before it.
- Test: `cells/verify/test_split_c.py`. Its storage test fails on HEAD's tighten.py (the negative control).

**Checks (fold64 s2, seed 2002, at its v26 as-built sizes, untrimmed; nextpnr npnr_a18 8eb763d9512916cd).** The split
route is sdf 2f633139 and the control de2cb637 (both as above); the adopted file layout rebuilds 2f633139 too.

| check | result |
|---|---|
| control route: HEAD's tools vs the port, auto_size.sh's rule step (xray_delay, corner_audit at 0.20 and 0.31, merge_rules, ceret_gate) | all 25 output files byte-identical after path normalisation |
| split route, port: storage census / link C nodes that are storage | 4220 (= control) / 119 of 119 |
| split route, port: links named per log (tighten.log, verify.txt, report.txt, skew.log) | 119 / 119 / 111 / 14, the control's counts; row shapes equal, verdicts differ with the route |
| split route: race_find's 20 latch-fed steer races | HEAD: 20 skipped ("enable pins 0"); port: 20 measured |
| split route: ce_return, v27-built | 0 disagreements; 119 rows bd_c2n_split, worst internal return +442 ps FAST_MIN |

HEAD's tools on a split route would have dropped rules SILENTLY (race_find above; storage walks would cross the C
node). That is why the cell was parked; the table is the evidence that the port closes it.

**The flow on it (v27's code, suite_v26.sh's body; local, 2 cores as the farm).**

| route | v27 | v26 (suite_v26) |
|---|---|---|
| fold64 s2 (task 42; split tree c736e0ef01, whose routes = the adopted layout's) | gate ok on the FIRST build (worst guarded +211 ps, loop 340, return 782); PASS 4/4 rule-clean EQUIVALENT; ceret_int_ps +442 / +1133; P 26860; lat_call_sum 5538 ns; luts 6802; 30 min | 3 builds refused (-263, -1272, -1100), the last kept NEG; PASS 4/4; ceret_int_ps -398 / -440; P 28917; 5922 ns; luts 6692; 1 h 43 min |
| dot2 s1 (task 29; suite_v27.sh itself at 5d670d9c8e) | PASS 4/4 rule-clean EQUIVALENT; ceret_int_ps +480 / +1216; lat_call_sum 4050 ns; luts 1442 | PASS 4/4; +569 / +1524; 3918 ns; luts 1410 |

One route each, so these numbers are not a speed result. fold64 -6.5 % and dot2 +3.4 % are within the size of placer
scatter. The suite run below is the A/B. The race step found fold64's 20 races (20 measured, 0 skipped).

**Filed:** research/cluster/requests/suite_v27.sh, 152 tasks (the v26 suite's lists, seeds, env and step), with its
prediction in the header. Until it is in, v27 is a candidate. If it misses, the revert is one line,
bd_link_ctl's instance (bd_c2n_split -> bd_c2n); the port reads a bd_c2n route exactly as before (checked above).

**Back-pressure, the defect itself (2026-12-11, local).** research/tools/bp/bpcheck.sh, the same 4 us hold and points
(fast x 0.046, mid x 0.29) under which v26's fold64 s2 FAILED 0/10 at both (hold_fallback: a token lost), on v27's
fold64 s2. The spec is research/data/bp/v27_fold64_s2.spec (the flow run above; rebuilt at v27's head 19e37d233d to its
sdf 02ad4f72, trimmed fasm 6cfe4092). Result: **PASS 10/10 at fast and at mid**, EQUIVALENT, runts 0/0/0 on 610 nets,
loops <= 542 / 718 ps. BPSUMMARY at both points: held 20, released 19, waited 18, lost 0. So the output really was
back-pressured with a result waiting, 18 times per point (research/data/bp/v27_fold64_s2_{rows,bp}.tsv). Same kernel and
seed, a different route (v27's netlist): this shows v27 ships no such defect on that route. It does not show the hazard
cannot occur on another C-element class (the gate still measures every C-element on every build).
