# The headline in the owner's form (PROGRAM 2026-12-03 20:30 UTC): ours / Dynamatic, both at the GLS edge, through one model

Written 2026-12-05 07:42 UTC by research from the farm requests' result lines (nothing pasted by hand):
- **ours:** ouredge38_a / _b / _c and the 8 timed-out tasks refiled as ouredge38_a_r1 / _b_r1 (research/tools/ouredge/edge_task.sh on the **flow v16 headline's shipped routes**, one per (kernel,
  seed); every line on the route shortened together by LUT INIT trims, no re-route, until a call of the kernel's call set fails;
  measured band; collected by research/tools/ouredge/collect38.sh -> ours.tsv, per-kernel summary ours_summary.txt);
- **Dynamatic:** dynedge38_a1..a3, b1..b4, c (research/tools/dyn38/run38.sh: Dynamatic's own flow, on-merges buffering, its exported
  Verilog routed on the image's nextpnr 6e5d224472232d5d at 4 seeds; the clock period lowered until a call fails, in the same
  bits-decoded GLS at the same measured band; collected by research/tools/dyn38/collect38.sh -> dyn.tsv, dyn_summary.txt);
- the table: research/tools/headline38/table38.py ours.tsv dyn.tsv > table.txt.

**Result: ours / Dynamatic, per call set, both at the GLS edge, measured band: geomean 1.084 over 36 kernels** (1.094 before
the 8 refiled edges came in, 2026-12-05 14:3x UTC)
(digitsum counted once, as digitdiv; share_test_2 has no Dynamatic edge, below). 12 kernels are above 1.5x (branchloop, 1.506 before, is now
1.449 with its fourth seed): collatz, collatz64, countloop, fill, fold64, image_resize, lfsrfind, quadrec, sqrtsub, twoloops, varshift, xorshift -- the
tight single loops, as PROGRAM 12-03 22:00 expected. The memory and multi-block kernels are where we lead (mul_example 0.41,
sumi3_mem 0.42, digitdiv 0.47, horner 0.51, iterative_sqrt 0.53).

| column | geomean | what it is |
|---|---|---|
| **ours / Dynamatic, both at the GLS edge** | **1.084** | the headline (same model, same margin, same input) |
| ours less the bench's fixed 36 ns per call | 1.036 | diagnostic (our call includes the host handshake; Dynamatic's edge x cycles does not) |
| shipped: ours as shipped / Dynamatic at nextpnr's period | 0.712 | what the flows deliver; NOT the headline |
| ours ship / our edge | per kernel 1.03-1.43 | the margin our sizing leaves (table column) |
| Dynamatic nextpnr / its edge (edge / STA mean 0.790) | per kernel 1.41-2.52 | the margin nextpnr's SLOW_MAX period leaves |

**Each side's model error (silicon checks the model; it never sets the figure):** Dynamatic's collatz on the board runs to
1.05-1.20 x past its GLS edge (item 64, 4 routes): the GLS is PESSIMISTIC for Dynamatic. Ours: item 65 (claude/board
07f85790ac; flow v16's four collatz routes, a ladder of trims by LUT INIT, the same 33 calls): the measured-band GLS's edge
rung passes on silicon on s1 and s2 (12.717 / 11.610 ns per iteration, within 1 % of the GLS's prediction) and FAILS on s3
and s4 (one call each, a hang in 1 of 2 runs, 16 / 17): the GLS is one rung OPTIMISTIC for ours on 2 of 4 seeds, right on
2. So the two sides' model errors point opposite ways, and on collatz the GLS-edge figure understates ours / Dynamatic.
At both silicon knife edges (ours: the last all-right rung, s1 / s2 edge 12.717 / 11.610, s3 / s4 ke 12.912 / 12.475,
mean 12.43 ns per iteration; Dynamatic: 6.79 ns, its headline 9.45 / item 64's 1.392; 7.19 on item 64's own routes),
**ours / Dynamatic for collatz = 1.83 per iteration (1.73 on item 64's own routes)**; item 65 predicted 1.73 +- 0.04 on
the first. This table's collatz row (1.549, per call set, both at the GLS edge) is the model's figure; the bias is stated
here, not folded in. One kernel, four routes: whether it holds suite-wide is not measured.

**Inputs (PROGRAM: say which):** both sides from the default (rolled) source. Flow v16's routes, not v18 / v19's: v18's in-place
sizing (call latency 0.905 of v17t8 in its A/B) and v19's counted-loop unrolling (12 kernels, -40 % on xorshift s1 locally) are
not in this table; each flow that becomes the flow gets the same table, re-running only our side.

**Not in the mean:**
- share_test_2: Dynamatic's GLS failed on all 4 seeds (status=GLS-FAILED, empty tail). Reproduced locally on
  dynedge38_c's tree 8acc13adfc (run38.sh share_test_2 1): the bits decode (cells/gls/fid/fasm2net.py) refuses 2 of
  Dynamatic's 9 DSP48E1s, so gls38.sh stops under `set -e` before fasm_equiv and the simulation, with nothing in gls.log.
  The two are a 32-bit multiply split over a B cascade (DSP48_X0Y14 BCOUT -> X0Y15 BCIN, X0Y15 OPMODE=1010101: P = M +
  PCIN >> 17) on registered DSP48E1s (fasm2net report.txt). cells/gls/dsp_model.py models the B cascade with every register off only (its check S8).
  A gap in the model, not a Dynamatic failure. Closing it is a cells/gls change (a memo key): it waits until no flow
  that resumes on today's tree is in flight, and needs its own routed-GLS check against the C. Ours has 4 edges.
- Missing routes, by side: ours none (the 8 tasks that timed out in ouredge38_a / _b -- a 3, 9, 10; b 55, 64, 65, 78, 79 --
  came back EDGE from ouredge38_a_r1 / _b_r1 on v19's exact GLS) and 2 at the trim floor (fold64:
  the edge is a bound); Dynamatic nested_loop s3 BUILD-FAILED. A kernel's ratio is over the routes each side has.

**Not yet:** the SLOW_MAX column (PROGRAM: "one column at the measured band, one at SLOW_MAX") -- a second, smaller edge
search; v18 / v19's own rows (v20's now: the predicated form changes 9 kernels, 4 of them above 1.5x here).

## Flow v20's row (2026-12-06 12:1x UTC): geomean 1.017, 12 kernels above 1.5x

Files: ours_v20.tsv, ours_v20_summary.txt, dyn_v20.tsv, table_v20.txt. Rerunning table38.py on the two TSVs reproduces
table_v20.txt byte for byte.
- **ours:** research/tools/ouredge/collect38.sh over ouredge38_v20_a..e (edge_task.sh on flow v20's shipped routes,
  research/data/suite/board/v20 specs, nextpnr a18 8eb763d9512916cd), 152 rows.
  - One task timed out: xorshift s3's edge search, at 6 h (ouredge38_v20_d task 36), so xorshift has 3 / 4 routes.
- **Dynamatic:** two sources.
  - The 16 kernels whose fixture v19 / v20 changed, i.e. the counted loops unrolled x2 and the predicated form x4,
    use dynedge38_v20s_a..d: Dynamatic on the SAME input as ours, its own flow, at its GLS edge (the request's header).
  - The rest use dyn.tsv above (v16's rolled input, unchanged for them).
  - The merge: dyn.tsv's rows for kernels not in dynedge38_v20s, plus collect38 over dynedge38_v20s_a..d.
  - share_test_2 has no Dynamatic row, so it is not in the geomean.
- **Result: ours / Dynamatic at the GLS edge, geomean 1.017 over 36 kernels** (v16: 1.084). The shipped column is
  0.625.
- **Above 1.5x (12):**

  | kernel | ratio | kernel | ratio |
  |---|---|---|---|
  | collatz64 | 2.50 | xorshift | 1.72 |
  | fill | 2.43 | countloop | 1.65 |
  | varshift | 2.42 | sqrtsub | 1.63 |
  | quadrec | 2.09 | collatz | 1.63 |
  | image_resize | 1.82 | twoloops | 1.62 |
  | fold64 | 1.77 | iterative_division | 1.53 |

  while_loop_3 is 1.40 with its 4th route, at the floor.
- **Already measured against these, on later flows (flow A/Bs, not this table):**
  - fill: v21sg, -30.2 % against v20;
  - image_resize: v21bk, -45.9 %;
  - collatz / collatz64 / iterative_division / sqrtsub: K = 8, -10.0 / -14.4 / -14.2 / -10.2 %. The p8 rule is not
    met, because the short loops lose.
  - In flight: um_a / um_b (the unroll and the bank), u4 (x4 unroll: xorshift, countloop, fold64, quadrec, twoloops,
    varshift).
