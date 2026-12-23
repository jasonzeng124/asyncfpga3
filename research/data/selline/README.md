# selline REPORT (keep/README.md: the harness refused REPORT.md beside keep/) -- DRAFT, routed rows PENDING

Helper selline, 2026-12-23. All times from date -u. Every routed number: npnr_a21, nextpnr sha256 e5015ac1c00ecc25
(toolchain.sh ok, a18 + a21 patches; toolchain_a21.txt). Control = origin/claude/research 8cca605118d; arm = the same +
patches/selline_v2.patch (local clone commit 924d43f9770, never pushed). MANIFEST.txt lists every file.

## 1. The cell (CELL.md)
z_req = delta0(j0) + delta1(j1) (bd_mux), OR_k delta_k(j_k) (bdc_muxn N): joins / acks / data mux unchanged, each join
feeds its own LUT1 anchor (uleg<k>.uor) and line (uleg<k>.udly), uzor ORs the lines. Per input k the race is input k's
data and the select through the data mux vs leg k's request, launched from input k's link and the select's link; the
other inputs' data are masked under the held select (already assumed by the one-line cell). The OR sees one-hot,
single-input changes (r_j can rise only after z_ack / ctl_ack fell). Rule F covers a leg that did not fire (its row bounds
its own drain against its own next rise). Cost: +2 LUTs per 2-way mux + a second line (mux8 at 4/4: 13 -> 19 LUTs).
Not taken: a shared tail (a three-knob line the per-site sizer cannot size).

## 2. Census (census/; emission only)
Suite 83 kernels: 114 of 125 emitting kernel-forms change; set f (v34 coverage, 53 kernels / 90 kernel-forms): 89 change
(crcu8 u8 does not). Mux lines 1126 -> 2359 legs. A divider on ONE mux input: only if_loop_3 umux3 (and expint umux31,
out of set f).

## 3. PREDICTION (PREDICTION.txt, stamped 2026-12-23T20:06:27Z; note appended 20:22:03Z, predictions not revised)
if_loop_3 kwin arm/control 0.24 (0.18-0.35); umux3.uleg0 1-10 elements, uleg1 380-520; collatz 1.02 (0.97-1.07); A/B
geomean 0.97-1.02; decision rule in sec. D there (implemented in ab/compare_sel.py).

## 4. A negative result first: patch v1 lost every A'm mux row
v1 kept another input's acknowledge C-element as a peer of leg k. No common source pairs it with leg k's tail, so rule A'
saw the consumer's ack line and the reset FF reach that peer from outside the region and refused the leg: on the first
arm routes' round-1 rows every A'm mux row was gone (collatz umux0/1; if_loop_3 umux0-5, including the A'm that sizes
umux3's divider input). Unit tests passed (they never ran corner_audit). v2 adds tighten.other_leg_outs (filtered in
site_peers, A'/A'm, A'j) + tests/NEG, and rowcover.py, a gate that prints LOST on v1's rows (rc 1) and 0 LOST on v2's
round-1 rows of both kernels at both corners. Both v1 routes were killed (20:14Z); v2 relaunched 20:19Z.

## 5. The patched rule judges one-line routes exactly as HEAD's
rejudge_rule.sh on the collatz HEAD control route: rule code 38b998c0e8d1 (HEAD) and d9b6b0deeb75 (arm) both CLEAN,
signoff_rows identical at slow and fast (83 rows), gating / negative / verdict / race / ceret identical
(routed/rejudge_collatz_control/). corner_audit A' rows and debug lines byte-identical too (dbg/hc_*.rows).

## 6. Routed rows (single seed 1 each) -- PENDING

## 7. NEG: a line too short on the expensive input is a gate row
v2's round-1 rows of the arm if_loop_3 route (every leg at the start size 6): A'm umux3.uleg1 -192738 ps (slow) / -85241
ps (fast), launched from link n30 (the divider input); umux3.uleg0 +1448 / +515 ps (routed/arm_if3_r1_rows/).

## 8. FORMAL (FORMAL_ASK.md)
Q1 per-input bundling (no condition on other inputs' data under the held select); Q2 the OR's one-hot single-input
changes, incl. s changing between tokens; Q3 rule F's per-line drain is sufficient for a leg that did not fire; Q4 which
launches may size leg k (input k's link + the select's; another input's link only a lap later; another input's ack not a
peer). A119 (is the divider A'm path false?) now decides only umux3.uleg1's length.

## 9. A/B draft (ab/README.md; NOT filed)
Arm = the v34 refresh's own task lines with the patch applied and committed in each task's checkout (arm.sh; base checked
to be v34's pinned code); control = the v34 refresh's routes of the same lines. Stage 1: 16 kernels by kind x seeds 1-4 of
the picked form = 64 tasks, 180 / 274 / 452 core-h (low / centre / high). Tooling tested locally incl. NEGs.
