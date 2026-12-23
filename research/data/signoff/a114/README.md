# a114: a113.patch revised to formal's A114 (helper a114, 2026-12-23)

This is helper a114's report. Its harness refused it a REPORT.md, so research saved it here from the helper's final
message. MANIFEST.txt gives the md5 of every file. Nothing here is landed.

## The patch
- `a113v2.patch` (md5 7cce2f4744b512202301c18ef15aff03) is a113.patch plus A114. Base: origin/claude/research
  f44179b926 + `research/data/signoff/xray_fastmax.patch`. It touches 9 files: tighten.py, skew.py, corner_audit.py,
  signoff_audit.py, signoff_joindip.py (new), ca_fast.py, ce_return.py, ceret_gate.py and
  research/data/signoff/tests/inject_ca.py.
- `a113v2_delta.patch` (md5 7c7740b14a7fa5717e905cfe20ecae0c) is the review delta against a113.patch.
- Both pass `git apply --cached --check` at f44179b926 and at 325ce085fe.
- tighten.py, skew.py and corner_audit.py are memo keys: land only when no AUTO_CKPT flow is in flight. qs5_test.py
  becomes obsolete (it reads a113's record format; the onpath test covers its case).

## What changed
The changes stay inside functions a113 already touches, plus a new `walk_derive` next to `walk_floor`.

1. **Rule C (A114 F1).** For each start, X is the last node of the two legs' shared path that satisfies all three of:
   (a) X is on every path from the start to both pins, in the all-arc graph, with no storage node expanded except
   the start;
   (b) there is no storage node on the shared path, or inside either leg after X;
   (c) the minimum over starts may mix X-relative credit and bridge credit.
   The bound is then shortest_MIN(X->ack) - longest_MAX(X->clock). Any condition failing, or any exception, falls back
   to a113's bridge credit for that start.
2. **Join dip (A114 F2).**
   - `join_dip_bound` is formal's Lean name for a113's own bound, not a landed function. The change replaces a113's
     capture-path dip on the A'j rows, its only user.
   - In the twin run, corner_audit records every (launch, capture) pair's margins and how each request walk was built,
     including every in-edge.
   - `signoff_joindip.py` runs A114's recursion: launch, first arrival, join, capture, with the credit term added at
     the row.
   - It fails closed (FAIL with a reason) when the two corners' records differ in structure or do not match the TSV.
3. **Ch.** On a uco line with a fast-fall side tap (tighten's own census), the hold bound is 1x best instead of 2x.
   The argument: hold >= ack fall - clock rise >= clock fall - clock rise >= ack rise - clock rise >= best.
   The tighter "best + fall path" estimate is reported in the row text but does not gate.

## Tests (tests/RESULTS.txt)
| test | base | a113 | v2 | v2 NEG |
|---|---|---|---|---|
| offpath (Lean offpath_join_breaks, true min -80) | FAIL | FAIL | PASS (dip 90, gate -80) | FAIL |
| onpath (true min -90) | FAIL | PASS | PASS (dip 100) | FAIL |
| credit term (constructed, true min -90) | FAIL | FAIL | PASS (0 + 100) | FAIL |
| rule C X-relative, gather_s4 | FAIL | FAIL | PASS (8 rows, X = `<umem>.gplain.ubuf/O6`) | FAIL (bypass arcs: X-relative on 0 of 3 starts) |
| Ch 1x on fast-fall lines | FAIL | FAIL | PASS (4 of 4 lines) | FAIL |
| fail-closed (gather, lfsr_s1) | - | - | PASS | FAIL |

a113's qs1, qs2 and qs4 and stage B's ch_test still pass, and their NEGs still fail. Two of the helper's own tests
needed fixing before they could fail: the fail-closed test's defect hid behind a non-binding pair, and the C NEG could
not find raw names of split LUT6/LUT5 pins.

## Routes
The routes are 6 seed-1 shipped routes, rebuilt byte for byte (sdf and fasm match the specs) on npnr_a18
8eb763d9512916cd, with toolchain.sh ok. Re-running HEAD's and a113's code on them reproduces their committed results
(0 rows differ), and a113's joindip.tsv is identical.

The table gives gating rows below 0 under (b) and in the published column ((b) - dip). Cost is the published
column, pad-only, in delay elements.

| route | slow (b) base/a113/v2 | slow published a113/v2 | fast (b) base/a113/v2 | fast published a113/v2 | elements base/a113/v2 |
|---|---|---|---|---|---|
| brl_s4 | 5/5/5 | 5/5 | 9/9/9 | 9/9 | +10/+17/+10 |
| lfsr_s1 | 4/4/4 | 5/4 | 4/5/5 | 7/5 | +6/+34/+6 |
| lfsr_s2 | 9/9/9 | 9/9 | 10/10/10 | 11/10 | +11/+51/+11 |
| mul_s1 | 2/2/2 | 2/2 | 8/9/9 | 9/9 | +32/+32/+32 |
| gather_s4 | 4/6/4 | 7/4 | 6/7/5 | 7/5 | +12/+46/+12 |
| horner_s2 | 14/17/17 | 18/17 | 24/24/24 | 27/24 | +57/+124/+59 |

Under (a) with the dip, v2 costs +16/+7/+14/+33/+14/+65.

### Verdict changes, v2 vs a113 (published column), 15 in all
- **Rule C, gather umem_controller3 umem0 / umem1, FAIL to pass:** slow -338 -> +2054 and -362 -> +1864; fast
  -439 -> +736 and -468 -> +646. All 16 C rows on gather and mul are X-relative on 3 of 3 starts.
- **A'j rows that a113's dip failed now pass:**
  - lfsr_s1 uaddi0: slow -1573 -> +875, fast -1910 -> +538
  - lfsr_s1 uxori1, fast: -642 -> +870
  - lfsr_s2 uxori3, fast: -285 -> +1051
  - gather uaddi1, slow: -2897 -> +2588
  - horner ucmpi3: slow -625 -> +411, fast -862 -> +174
  - horner ucmpi1, fast: -488 -> +752
  - horner ushli0, fast: -908 -> +260
- **Under (a) only:** Ch on gather fast umem_controller3 umem0 goes +541 -> -63 and umem1 +441 -> -113 at 1x. Under
  (b) they pass at +1167 and +1077.

Against HEAD, only a113's own fix-1 / fix-2 changes remain (6 verdicts), and the C rows pass again as they do at HEAD.

### Formal Q-S6 rows at FAST (data at FAST_MAX, line at FAST_MIN)
| row | (b) | all-FAST_MAX run (formal's number) | dip | pad-only fix | under a113 |
|---|---|---|---|---|---|
| gather uaddi1 | -1829 | -292 | 0 | +9 elements (30 -> 39, 219 ps each) | -7314 published, +34 elements |
| horner uaddi20 | -1747 | -302 | 0 | +8 elements (25 -> 33, 227 ps each) | -1747, +8 elements |

Both rows pass at SLOW (+2588 / +1059). Their costs are already inside the route totals. No sizing was changed.

## What it does NOT show
- **The dip is 0 on every A'j row of all 6 routes, by structure.** In every request walk, each join has exactly one
  input reached from the row's launch at the level before, and no row takes the sibling credit at both corners. That
  depends on the topology only, so it holds at every die between the corners. The crossing and credit arithmetic is
  therefore exercised only by the constructed tests. a113's 5 dip failures came from join inputs found at other
  levels (later laps), which `walk_floor` never waits on.
- E rows that wait on joins still get no dip (as under a113).
- One seed per kernel; no GLS, no board, no new sizing flow. Steer-self, K, L and the F tap are untouched.
- Ch at 1x is conservative.
- The C NEG also removes the bridge credit, so its fallback is 0. No NEG removes dominance while keeping a bridge.
- **It affects the shipped flow:** tighten now prints 1x on fast-fall lines in every run, so shipped Ch rows on those
  lines get half the bound. "Today" at the band was not re-run to check them.

## Questions for formal (relayed in research/ONCALL/formal.md)
1. **Credit term.** The floor is taken as a D=0 input to the join inside the capture recursion, and the credit's own
   D is added at the row. Is that the intended reading of "plus the D of any other must-be-later term"? Is the
   tighter reading (the floor input carries the credit's D inside the recursion) admissible?
2. **Credit conditions between corners.** corner_audit decides the credit's path conditions on each corner's own
   shortest-path predecessors. Pairs whose decisions differ between corners get no credit at either corner. When both
   corners grant it, can an interior die's path break the conditions, and does that matter for A114's bound?
3. **Ch.** Under which conditions is best + fall_MIN(X->ack) (+ the address arc) a valid lower bound on hold? For now
   1x gates, and the estimate is reported on the rows that have it.

## Process
- The 56-min background limit killed the run chain once, mid-way through v2 horner_s2. horner and mul_s1 were re-run
  from scratch, and every number above comes from a complete run.
- The prediction (PREDICTION.txt, 07:04Z, before any v2 run) held on every item, element costs included.
