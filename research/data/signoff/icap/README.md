# icap: rule S, the station-aware I-capture row (PROGRAM 5 item 2; helper icap, 2026-12-23)

This report was saved by the main session from the helper's final message (the harness refused it a REPORT.md).
MANIFEST.txt gives the md5 of every file. After the copy, tools/*.sh had the scratch-pool path replaced by `$SHARED`,
so their md5s no longer match MANIFEST.txt.

**LANDED 2026-12-23** with xray_fastmax.patch and a113v2.patch as one change, applied in that order (see
research/JOURNAL.md).

## Patch
- `icap_v2.patch` (md5 f08a4ed060e6e9cad956c5064787581a; 4 files, +349 -6): corner_audit.py, auto_size.sh (rck_key's
  ck_tools), signoff_audit.py (`_code_id`), and the new research/tools/station_row.py.
- It applies at fe346cfc81 after xray_fastmax.patch (bf924518) and a113v2.patch (7cce2f47).
- It replaces `icap.patch` (a61a3fdc, on the a113 base). The only code change in that rebase is `station_credit`, which
  now computes the S row's sign-off credit exactly as a113v2's rule C does: per start, X-relative where a node dominates
  both pins, otherwise the bridge credit.

## Routes
gather_s4 (sdf ad7b05d2), mul_s1 (c0c21080), memsum_s1 (cf4c536b) and binary_search_s1 (46615871), rebuilt byte for byte
by board_rebuild.sh at 45dc3ba2c1 on npnr_a18 8eb763d9512916cd, toolchain.sh ok. One seed each: single routes, not a
scatter.

## What the row measures (rule S)
For the link that captures a load's result, rule S carries rule C's clock-to-out arithmetic one stage further, from the
RAM clock edge.
- **t_done** = rule C's printed best + the earliest arrival from the ack tail to the station's done (a lower bound).
- **data** = T_CO + the longest walk from DOADO to the pin, through ucap's D->Q when there is a capture latch.
- The terms, each computed as later - earlier - req_guard:
  - **cap**: capture-latch setup;
  - **L-open**: data at L's Q via D->Q, against L's node rise + EN->Q. This is new against the README's design: rule I and
    A' compose L's output from its node's rise;
  - **L-close**: data at L's D + D arc + loop wire, against L's close.
- The row is the minimum over RAMs and terms.
- Arc reads go through `tighten.arc_later`, so the sign-off twin reads them at the corner's MIN. At sign-off, S takes its
  line's rule C credit.
- **Fail closed:** no row unless the latch's data comes only from RAM read pins, capture latches and constants; exactly
  one done reaches L's controller; every RAM has a rule C row; and every pin and path is found. Otherwise the latch keeps
  G I-capture with "rule S did not pair: <reason>".
- No env knob. The sizer attributes S to rule C's own knob, the station's uco line. On a stretched gather it padded
  umem_controller3 umem1 uco from 10 to 23, after which no sized constraint was below slack.

## Tests (tests/; outputs in results/tests/)
Base = fe346cfc81 + xray_fastmax + a113v2; patched = base + icap_v2.

| test | base | patched |
|---|---|---|
| s_unit_test.py: hand-built graph (+323; NEG-a -777; no rule C row gives no row; bd_link_dc +372) | FAIL | PASS 4/4 |
| s_route_test.sh, 4 routes: an S row, no G I-capture, gap COVERED by S | FAIL 4/4 | PASS 4/4 |
| s_neg_test.sh: DO->latch wires stretched x2.5 | not caught by a measured row | caught 4/4: NOT CLEAN (S -1626 / -741,-440 / -1508 / -587,-405) |
| s_failclosed_test.sh: rule C rows made unpairable | - | PASS 4/4 (G kept, with the reason) |
| s_twin_test.py: Q-S1 probe | FAIL | PASS 4/4; --neg (arc_later left as the identity) FAILS 4/4 |
| s_credit_check.py: S credit = its line's C credit | - | PASS 4/4; NEGs (+1 ps; the a113 formula: 238 vs 2464) FAIL |

- ca_fast_e2e.sh: every output file is identical with and without CA_FAST.
- sizes.vh is byte-identical base vs patched on gather and mul.

## Margins (ps, guards applied)
| route, L | binding term | today 0.20 | today 0.31 | SLOW a / b / c | FAST a / b / c |
|---|---|---|---|---|---|
| gather_s4 dataResult_7 (umem_controller3 umem1) | L-open | +384 | +362 | -417 / +2047 / +2942 | -493 / +697 / +1091 |
| mul_s1 dataResult (umem0) | L-open | +670 | +676 | +872 / +2206 / +3276 | +261 / +915 / +1375 |
| mul_s1 dataResult_3 (umem2) | cap | +1100 | +1162 | +1543 / +3033 / +4105 | +597 / +1219 / +1684 |
| memsum_s1 dataResult (lone port, no ucap) | L-open | +544 | +475 | +1294 / +2216 / +3258 | +235 / +778 / +1242 |
| binary_search_s1 dataResult (umem0) | L-open | +1431 | +1494 | +1788 / +3436 / +4694 | +693 / +1382 / +1924 |
| binary_search_s1 dataResult_19 (umem0) | cap | +1398 | +1452 | +1717 / +3365 / +4627 | +682 / +1371 / +1913 |

- n = 6: today 0.20 mean +921 (+384..+1431); SLOW (b) mean +2717 (+2047..+3436); FAST (b) mean +1060 (+697..+1382).
- L-close never binds (+2897..+6072 today).
- **Verdicts, base -> patched, both bands:** gather, mul, memsum and binary_search go from NOT CLEAN (on G I-capture only)
  to CLEAN. Every other verdict.tsv row and tighten.log is unchanged.
- Runtime: +0.46 s per --no-size run (n = 8, +0.07..+1.36); station_row 2.8-5.0 s in a ~45 s sizing run.

## Findings
1. On a113, gather's S row was negative at sign-off (b): -179 SLOW, -417 FAST. That came from rule C on the same line,
   not from the capture path. Under a113v2's X-relative C, S (b) is +2047 / +697, and S minus C is unchanged
   (+183 / +51). Column (a), which has no CRPR credit, is still negative on gather.
2. L-open binds on 4 of 6 rows. An L-close-only design would overstate those margins by 2.5-5 ns.

## Prediction (PREDICTION.txt, 06:48Z / 07:01Z)
- Right: S positive today in +300..+3500; 4 of 4 routes CLEAN at both bands; memsum has no capture latch and
  binary_search has one on both loads; runtime < 10 s.
- Wrong: an S row negative at FAST on 2 or more routes (only gather, on a113); "the others -800..+2500 at SLOW"
  (binary_search +2664 / +2593 on a113); S minus C within +-1000 (3 of 12 above).

## What it does NOT show
- No gate-level simulation, no board, one seed per route.
- Only Muller links occur; bd_link_dc is exercised only by the unit test.
- The capture latch is assumed open before DO arrives.
- The hold side (L or ucap closing before the next read changes DO) is not measured.
- A station-fed latch where S does not pair but rule_i_cross reads >= 0 is still marked MEASURED by Ix; it did not occur
  on these routes.
- No x8 or non-memory route was timed.
- The stale-acknowledge and arbiter fork-3 designs are not covered.
