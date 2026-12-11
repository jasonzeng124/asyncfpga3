# Flow v27's suite: 38 headline kernels x seeds 1-4 (suite_v27, 152 tasks)

Flow v27 = v26 + bd_c2n_split as bd_link_ctl's C-element (cells/rtl/bd_ce.v: bd_c2n's function on both halves of one
fractured LUT6_2; O5 = the hold loop, read only by the site's own pin; O6 = q) + the rule tools reading the pair as the
bd_c2n it replaces (research/data/ceret/split/README.md "Adopted as flow v27"). Filed at 19e37d233d,
research/tools/suite/suite_x4.sh K S 4 4, nextpnr npnr_a18 8eb763d9512916cd, the same tasks / lists / env as
suite_v26 + suite_v26b + suite_v26br. Table: v27_cmp.txt (research/tools/suite/v27_cmp.py, like for like against those
three, same task numbers). **FINAL 2026-12-11 20:1x UTC (suite_v27 done): 152 / 152.**

| prediction (suite_v27.sh header, written before filing) | result (152 / 152) |
|---|---|
| (1) >= 148 / 152 PASS 4/4 rule-clean EQUIVALENT | **152 / 152** |
| (2) x4 on countloop / xorshift / twoloops / quadrec in >= 14 / 16; <= 2 x4 elsewhere | 15 / 16; 0 elsewhere |
| (3) gate refusals <= 5 % of fresh builds; final route NEG on <= 1 task | **4 / 267 (1.5 %); 0 tasks** (v26: 60 / 312, 19 %; 5 tasks) |
| (4) like for like, kernel means v27 / v26: geomean 0.98-1.02; each kernel within +-6 % | geomean **1.001** over 38; **missed per kernel**: horner 0.925, memsum 1.065 |
| (5) luts v27 / v26 same task: median +1 .. +3 % | **+3.1 %: missed** (just above) |

- (4)'s two outliers. horner 0.925 is v27 faster (all 4 seeds). memsum 1.065: two of its v27 graphs (s1, s3) are
  stride 2 (eventgraph.py's auto stride when iterations alternate), where the search modelled nothing -- an old blind
  spot, not the cell (v26 had 7 stride > 1 graphs of 37 compared, v27 8). fold_v28a (research/data/fold_v28a) closes it:
  memsum 0.947 of suite_v27 there.
- The gate: what v27 was for. fold64 s1-s4 now ship guarded ok on their first or second build (v26: all 4 NEG), and
  v27's fold64 s2 passes the back-pressure check v26's s2 failed (research/data/bp, 10 / 10 at fast and mid).
- The search phase ran without whatif's split fold (audit T260; fixed at ae8d32e5fa): one candidate fewer per kernel on
  most tasks. Checked on 13 kernels' graphs by research and the audit (the same farm routes rebuilt locally): no choice
  changed (audit/REPORT.md T260b).
- Audit (audit/REPORT.md, T260 / T260b): the cell CONFIRMED in the bitstream, the port CONFIRMED (a no-op on bd_c2n
  routes, its folded delay read by no rule), one REFUTED claim of mine (whatif.py "not in the flow": fixed), one
  OVERSTATED (ce_return read the split loop up to ~6 ps short at FAST_MIN: fixed at 926ee6fbc7, part of v28).

**Flow v27 is declared** on this suite and the audit (2026-12-11 20:1x UTC). It is superseded on the branch by the v28
candidate (v27 + whatif's split fold + search on folded stride-S graphs + ce_return's twin timing; research/data/fold_v28a).

What it does not show: silicon (the split cell's h has never been on the board; sc_v28s1 / bp_v28s1 then a BOARD-QUEUE item on the
seed-1 routes, 34 of 38 of which are v27's); our GLS edge against Dynamatic (no ouredge row: like for like moved 0.1 %, under the 2 % that would pay for
one).
