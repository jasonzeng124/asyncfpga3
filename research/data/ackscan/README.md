# ackscan: how general is divack's ack-cut shape? (helper ackscan, 2026-12-22 04:00-12:1x UTC; NOT filed)

NOTE (research agent, at commit): "divack.patch" below is v1 (the helper worked at 25ad32b2cc). The filed divack_ab
uses v2 (md5 0784f817, 1f67459033), which already folds formal's aj_cut.diff in (the walk_floor / A'j half, A105 Q7).
So the "all walks cut" column (prime 52 / 49) is what v2 should give, not the "divack only" one (434 / 433); v2's local
pilot gave prime s1 0.548 of v30, consistent with it.

**Question.** In which v30 shipped routes does a rule row bind a line through a walk that launches at a link L's node
and leaves through L's own acknowledge (if_loop_3's UMUX3 / prime's UCMPI4 shape)? What crosses the ack, does
divack's LUT6_2 uhold cover it, and what would cutting the row give?

**Answer: the shape is not general.** Over all 212 v30 shipped routes (the 152 rows of
research/data/headline38/ours_v30.tsv plus the 60 of research/data/validation/table/ours_val.tsv), it occurs at
exactly two links:
- prime's ulink_n46;
- if_loop_3's ulink_n30.

In both, the walk crosses a divider's `uhold`: the LUT2 `joined | z_ack` in bdc/compute.py's div_datapath, which is
the cell divack.patch replaces. The shape binds two lines on 8 routes:
- prime UCMPI4, s1-4 (rule E);
- if_loop_3 UMUX3, s1-4 (rule A'm).

Both lines are on the critical cycle. Each takes 50 % (prime) or 95-96 % (if_loop_3, crossed on both edges) of the
period.

What cutting the row gives, measured with the rule step on rebuilt shipped routes (sdf = spec):
- prime s2 and s3: UCMPI4 517 → 52 and 525 → 49.
- if_loop_3 s3: UMUX3 472 → 5.

What divack's change covers:
- **if_loop_3: divack.patch alone covers it** (5 with divack's cut only).
- **prime: divack.patch alone does NOT cover it.** With rules E, A' and A'm cut, UCMPI4 is next bound by rule A'j
  through the same ack, at 434 (s2) and 433 (s3). A'j's walk_floor needs formal's aj_cut.diff as well.

No other unit (memory port, load, fork, join, arbiter) has a row that binds a line through its own ack.

## Files
| file | what |
|---|---|
| ack_hits.tsv | the hit table, one row per (kernel, seed); hits_base.tsv is its farm input |
| routes_scan.tsv, hits.tsv | structural scan per route at its build commit; (M)-site hits |
| scan2_all.tsv | wider scan: every storage node whose data pins are reached only through ack nets |
| head_scan/ | the same scans at HEAD 2106402e04 (identical hit set) |
| scan_*, scan2_* (prime, if_loop_3) | full per-node scan output for the two hit netlists |
| routed_scan_local.txt | the (M) scan on 15 routed graphs (nextpnr.sdf of local sizer rounds) |
| lines_all.tsv.gz | every line of every route's final round from the farm (size, D, binding rule/site, on-cycle) |
| evidence/ | the rule-step reruns per arm (ctl / cut / div): lines.tsv, negative_sized.tsv, sizes.vh, report.txt, ca_*.txt, ACKCUT log digests |
| ctl_vs_cut_lines.diff | every line that differs between ctl and an arm: 9 comparisons, exactly one line each |
| specs/ | the shipped specs used (copies of research/data/validation/specs/x2, CA_JOBS 2 → 1 only) |
| scripts/ | everything used (end of file) |

## 1. Detector (four levels) and its validation

1. **Structural** (scan_kernel.sh, ackscan.py, scan_all2.py).
   - Netlists: each route's netlist is rebuilt with the bdc, cells/rtl and fixtures of that route's build commit (the
     farm's auto/log.txt head; the 24 p8 local routes use ad0d044d93). That gives 93 distinct netlists over 8 build
     commits plus HEAD.
   - Build: BDC_AUTO emit, DELAY params 1, yosys flatten.
   - Scan: divack's ack_cut() (M)-site scan at every link / pipe-stage C node, with no restriction on the kind of cell
     entered. An (M) site is an arc from one of L's own pins to a pin outside L that reaches L's latch D pins without
     crossing storage.
   - Result: 2 links in 93 netlists, prime n46 → udivui0.uhold and if_loop_3 n30 → udivsi0.uhold. The same 2 appear
     at both build commits of each kernel and at HEAD.
2. **Wider structural** (ackscan2.py). For every storage node X, find the data pins that X reaches only through nets
   named *ack*. Data pins are latch D, steer select, mux data, .udat and FD/RAMB D. Four more families appear; none of
   them is the hit shape (section 3).
3. **Routed** (routed_scan.py, on tighten.routed_graph).
   - 15 local routed rounds: an (M) site at prime r1 n46 only. The C-node counts match the netlists.
   - One SDF (crc32buf r4) fails tighten's graph build ("combinational cycle with no storage"). Its netlist scan finds
     0.
   - On the rebuilt shipped routes, the forced cut fires at n46 only (prime s2) and at n30 only (if_loop_3 s3). See
     evidence/*/foreign_*_ackcut.txt.
4. **Line level** (lines_table.py, cone_lines.py, over the farm's lines_*.txt of all 212 routes). The farm does not
   store a row's launch, so a line is flagged if both hold:
   - it is bound by a walk rule (E / A' / A'm / A'j) at a site in the storage-free forward cone of a flagged L's latch
     outputs;
   - its D is at least the lap (L → ack → uhold → enable chain → datapath → L's D).

   This flags exactly UCMPI4 on prime s1-4 and UMUX3 on if_loop_3 s1-4. The rule-step reruns (section 4) confirm the
   launch: on each, the cut changes that line and no other.

**Validation.**
- The detector flags both required rows.
- It does not flag the following rows, which are true paths or do not cross an ack:
  - the dividers' own rule A lines (UDIVUI0 / UDIVSI0, 318-445 elements, 90-121 ns). RT_A_DIV is one of A103's three
    assumptions; these lines are real.
  - rule H at n30 / n46 (RT_H_N30).
  - prime's next-binding row after the cut: E at ucond_br12 / br15 from ulink_n36__1, select ~13.1-13.4 ns. It does
    not cross an ack.
  - UCONTROL_MERGE5, which is in n46's cone but is 2 elements and bound by rule A.
  - the longest other walk-bound lines in the whole set: A'j datapath lines of ≤ 29 ns, such as fold64 UXORI7, whose
    own rule A peak is also 29 ns.
- No line above 50 ns is bound by anything except these 8 rows and the dividers' rule A.
- The ctl arms reproduce the farm's final-round lines_0_<band>.txt byte for byte (prime s2 and if_loop_3 s3, both
  bands) and the flow's r1 (prime s1). The harness itself does not move a line.

## 2. Hits (ack_hits.tsv)

In all 8 rows the crossed unit is the divider's enable-chain hold. Today that is the LUT2 `uhold` (I0 = joined,
I1 = z_ack, INIT 4'he): the same cell that divack.patch turns into one fractured LUT6_2 (O5 = joined | z_ack,
O6 = z_ack → bd_join's ack). **Structurally, divack's change applies to every hit as it is.**

Column meanings:
- *all*: divack.patch + aj_cut.diff + force, i.e. every walk cut.
- *divack only*: divack.patch + force, i.e. E / A' / A'm cut, A'j not cut.

| kernel | seed | line | binding row (shipped, 0.31) | size shipped | size if cut: all | size if cut: divack only | on cycle | share of P |
|---|---|---|---|---|---|---|---|---|
| prime | 1 | UCMPI4 | E ucond_br12 | 515 | 55 (r1, 0.31) | (formal r2: 424) | y | 0.500 |
| prime | 2 | UCMPI4 | E ucond_br15 | 517 | **52** | **434 (A'j)** | y | 0.500 |
| prime | 3 | UCMPI4 | E ucond_br12 | 525 | **49** | **433 (A'j)** | y | 0.502 |
| prime | 4 | UCMPI4 | E ucond_br13 | 493 | ~50 (est.) | ~410 (est.) | y | 0.500 |
| if_loop_3 | 1 | UMUX3 | A'm umux3 | 441 | | 6 (divack's patched flow) | y, both edges | 0.958 |
| if_loop_3 | 2 | UMUX3 | A'm umux3 | 440 | ~5 (est.) | ~5 (est.) | y, both edges | 0.952 |
| if_loop_3 | 3 | UMUX3 | A'm umux3 | 472 | **5** | **5** | y, both edges | 0.958 |
| if_loop_3 | 4 | UMUX3 | A'm umux3 | 423 | ~5 (est.) | ~5 (est.) | y, both edges | 0.957 |

Bold values are measured on a rebuilt shipped route, as the merged (max) size over the 0.20 and 0.31 corners. The
launch is ulink_n46 for prime and ulink_n30 for if_loop_3.

The last column of ack_hits.tsv is P − chain × (1 − cut/size), using the shipped cycle (cyc_0.txt):
- **prime: ~143-151 ns, against 258-274 ns** (amscan estimated ~145-155 ns). The same cycle also holds the divider's
  own line (UDIVUI0, 397 elements, 108 ns on s2), which then dominates. The cycle probably stays critical.
- **if_loop_3: ~13-15 ns. This is only a lower bound.** The shipped cycle (n38__0 → mux3 → cond_br13 →
  n_trueResult_26) holds no divider. Once mux3 shrinks, another cycle binds: amscan's control ring at about 37 ns on
  s1, and the divide trip at about 125 ns (divack's estimate).

Both are consistent with the ranges in divack's PREDICTION table: if_loop_3 0.30 (0.15-0.60), prime 0.65 (0.50-0.95).
For prime the arithmetic gives about 0.55 of P. As P ratios these are crude; the A/B judges lat_call_sum_ns.

**For divack's A/B as prepared** (divack.patch only, without aj_cut.diff), prime's gain needs aj_cut.diff too. With
divack.patch alone UCMPI4 stays at about 433 of 525. By the same arithmetic that gives a P ratio of about 0.92, not
0.65. If_loop_3 is unaffected.

## 3. What each change covers

- **The hardware change: divack's LUT6_2 uhold.** It covers all 8 hits. It also covers the digitdiv / digitsum fork7
  case below, which is the same uhold but where no line binds. No hit needs a different hardware change.
- **The rule exception.** divack.patch's install_ackcut wraps skew.walk, which cuts the row in rules E, A' and A'm.
  - **if_loop_3 UMUX3 (A'm): divack.patch alone covers it.**
    - s3 shipped route, divack only: 472 → 5, the same as with every walk cut.
    - divack's own patched flow on s1 re-routed it at 6.
  - **prime UCMPI4 (E): divack.patch alone does not cover it.**
    - s2 and s3 shipped routes, divack only: E's row is cut, but UCMPI4 is next bound by A'j at 434 / 433 (0.31)
      and 381 / 381 (0.20).
    - The A'j row comes from the same n46 through the same uhold. Rule A'j walks with corner_audit.walk_floor, which
      install_ackcut does not wrap. formal's A105 saw the same row on its patched r2 (424, launch ulink_n46, data
      104514 ps through n46's own latch).
    - Adding formal's aj_cut.diff (formal/tools-A/divack/, which wraps walk_floor with the same per-launch cut set)
      gives 52. The only difference between the two arms is that diff, and the cut arm's extra cuts are logged as
      "ACKCUT-walk_floor at ulink_n46" only.
    - **So prime needs aj_cut.diff folded into divack.patch's rule part. That is a rule change only, with the same
      guards and the same cut edge set; no new hardware.**
- **Families the wider scan found that are not hits:**
  - **fork7 in digitdiv / digitsum** (4 netlists). The fork's internal node reaches its own output links' D through
    z_ack → the divider's uhold → the enable chain.
    - It is the same uhold, so divack's LUT6_2 applies.
    - The launch is a fork node, not a link C node, so install_ackcut never cuts there.
    - No line is bound by it: the largest non-divider line is UADDI0, 28 elements, A'j. There is nothing to gain.
  - **Arbiter grant → index link D** (246 nodes, every amerge). bdc/emit.py's `won[k] = g2[k] | in{k}_ack` holds the
    index while input k's ack is up.
    - This OR *is* the index's data function, so the path is the index's true data path. It is short (2-3 LUTs, no
      multi-cycle unit), and no row through it binds a long line.
    - It is not a false path. This is from reading emit.py, not from a formal check.
  - **Loads' capture latch, memory-controller hold link, uload#_uztok** (113 + 45 nodes). The ack reaches a latch
    ENABLE only, so the walk crosses storage there. (M) holds automatically and there is nothing to cut.

## 4. Rule-step reruns

All reruns used nextpnr 8eb763d9512916cd (npnr_a18), with toolchain.sh rc 0 before each build.

Harness: scripts/run_rule.sh runs size_step.sh's corner_audit line with the shipped spec's ENV (CA_JOBS 2 → 1 only),
on xray.sdf regenerated from the round's own routed.json and nextpnr.sdf. arcs.tsv is byte-identical to the flow's in
every case.

Arms:
- **ctl**: research tools at 2106402e04, the corner_audit of the builds.
- **cut**: 25ad32b2cc + divack.patch + formal's aj_cut.diff + scripts/force_cut.py.
- **div**: 25ad32b2cc + divack.patch + force_cut.py, without aj_cut.diff.

force_cut.py returns the (M) cut set without install_ackcut's four guards. The shipped routes have the old LUT2 uhold,
with no $LUT5 half, so divack's guards would refuse the cut. **These arms estimate the line once the path is cut;
they are not the patched flow.**

| route | ctl check | cut | div | next row after cut |
|---|---|---|---|---|
| prime s1, round 1 of the shipped build (amscan's rebuild), 0.31 | = flow r1 lines.tsv + negative_sized.tsv | 926 → 55 | n/m | E ucond_br12 from ulink_n36__1, sel 13135 ps |
| prime s2 SHIPPED, rebuilt (board_rebuild INPLACE, sdf cf3777d2 = spec, 4 rounds; r4 sdf = hw sdf up to arc order) | = farm lines_0_0.31 / 0.20 | 0.31 517 → 52, 0.20 454 → 48 | 0.31 434, 0.20 381 (A'j) | E ucond_br15 from ulink_n36__1, sel 13428 ps |
| if_loop_3 s3 SHIPPED, rebuilt (sdf e3332f1c = spec, 4 rounds) | = farm lines_0_0.31 / 0.20 | 0.31 468 → 5, 0.20 413 → 5 | 5 / 5 | A'm umux3 from ulink_n30 with the ack cut: data 2130 ps at 0.31 (ctl: 118248 ps; formal A103's estimate for s3 was 1977 ps at meas) |
| prime s3 SHIPPED, rebuilt (sdf 23c64706 = spec, 3 rounds) | = farm lines_0_0.31 / 0.20 | 0.31 517 → 49, 0.20 455 → 44 | 0.31 433, 0.20 381 (A'j) | E ucond_br12 from ulink_n36__1, sel 12994 ps (ctl: from ulink_n46, sel 110926 ps) |

Kernel links proposed at 0.31, ctl → cut: prime s1 r1 1730 → 859, prime s2 1095 → 630 (div 1012), prime s3 1075 →
607 (div 991), if_loop_3 s3 1131 → 668.

## 5. Are the hit rows false paths?

**Not unconditionally on today's hardware.** With the shipped LUT2 uhold, a row through n46's or n30's ack is false
only if the "uhold race" holds (formal A103, A104): z_ack's rise must reach uhold before the fall of `joined` that it
causes through the senders and the join. No rule times that race.

Margins on the 4 shipped seeds, guarded at meas: if_loop_3 +477 to +3795 ps, prime +536 to +2338 ps. A103 finds −297
ps with the loop at FAST_MIN and the wire at SLOW_MAX on one die.

So on the shipped routes, the 423-525-element lines are the only guard against that race. Cutting them is sound only
together with divack's LUT6_2, where the race holds by construction. That is a model result (il3_ackhold.py, A105
Q6), not Lean and not the board.

The rows the detector does not flag are true paths, or do not cross an ack (section 1).

## NOT shown
- No GLS, no board and no draws for any cut line.
- No re-route after a cut, so what binds UCMPI4 / UMUX3 once re-placed is not known. The one exception is if_loop_3
  s1, where divack's patched flow re-routed rounds 2-3 at 6.
- The cut sizes are rule-step estimates on routes with the old uhold, measured on prime s1 r1, prime s2, prime s3 and
  if_loop_3 s3. The other seeds are inferred from the identical structural hit.
- "P if cut" is the arithmetic of the shipped cycle only; other cycles bind (section 2).
- The structural scan covers v30's shipped kernels, forms and fixtures only.
- Each forced-cut number comes from one route.

## Scripts (scripts/)
| script | what |
|---|---|
| scan_kernel.sh MLIR OUT ENV | emit and flatten one netlist; ackscan.py / ackscan2.py |
| scan_all2.py | every route at its build commit (git archive trees of bdc, cells/rtl, fixtures) |
| scan_all.py | the same at HEAD |
| ackscan.py | the (M)-site scan of the netlist graph |
| ackscan2.py | the wider ack → data scan |
| routed_scan.py SDF | the (M) scan on tighten.routed_graph |
| trace.py | path printer |
| lines_table.py, cone_lines.py | the farm lines table; the line-level detector |
| mk_hits.py | ack_hits.tsv from hits_base.tsv |
| force_cut.py | the CA_ACKCUT_FORCE insertion into a divack-patched corner_audit copy (scratch only) |
| arm_cut.diff, arm_div.diff | the exact working-tree diffs of the cut arm (on 25ad32b2cc: divack.patch + aj_cut.diff + force_cut.py) and the div arm (divack.patch + force_cut.py) |
| run_rule.sh | one rule step |
| rebuild.sh, post_rebuild.sh, chain3.sh | board_rebuild of a shipped spec (toolchain check, CA_JOBS=1); xray.sdf + ctl/cut at both bands; the run order |
| keep_evidence.sh | copies a rerun's small outputs into evidence/ |
