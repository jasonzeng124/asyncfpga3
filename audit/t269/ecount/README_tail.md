
## What was done

**Part A (census.py, census_sum.py).** Population: every row of research/data/speed/gen/suite/routes.tsv (235) and
research/data/validation/specs/routes.tsv (91), deduplicated by spec, gives 267 rows. 8 are validation builds that
did not ship (no spec). The build record is the farm dir named in the spec's header ("farm results REQ/TASK";
part_F/val_build_sN_T is val_build_sN/T; unroll8's local/farm records are kept in research/data/unroll8/; the x4
forms' loop is in REQ/TASK/u4/auto, found as the auto dir whose log names the spec's SDF). The shipped iteration is
the result's it= (cross-checked with the log's "final it I ... SDF"). The lines file is lines_I_C.txt for an
untrimmed route, and for a trimmed one the highest-k lines_ItK_C.txt whose size column equals sizes_I.vh plus the
spec's TRIMS on every line. C = 0.20 and 0.31. The "ps left" of "bound by E SITE (N ps left)" belongs to the
PROPOSED length, so it is the shipped margin only when proposed = size. Otherwise the shipped margin is estimated
as N + 0.90 (D_ps - D_new_ps).

**Part B.** Builder build.sh is adapted from audit/t205/build.sh. It needs no git: the source is a tar copy of the
read-only checkout /tmp/bot/w/research (4c3a1e07df). The in-place sizer is passed as board_rebuild.sh / lane2.sh pass
it, and validation kernels get their FORM fixture as vedge.sh supplies it. TC = $SHARED/research_tc/npnr_a18:
nextpnr sha256 8eb763d9512916cd, cells/verify/toolchain.sh passes (logs/*.toolchain.txt kept in scratch). The trims
are applied with trim_lines.py --partial, and xray.sdf comes from the untrimmed route, as the flow's trim-step rule
reads it. Corner runs (ca_run.sh) are research/tools/corner_audit.py, UNPATCHED, from a private copy of the same tree.
It runs with run2.sh's exact knobs (BD_SKEW_MUXN=1, BD_SKEW_E_JOIN= empty, BD_SKEW_E_JOIN_DEPTH=1, PYTHONHASHSEED=1,
CA_FAST=1, BD_RAM_GUARD_PS=400, BD_SKEW_STEER_SELF=1, CA_JOINAWARE=1, BD_SKEW_AND_JOIN=1, CA_SIZERULE=1,
CA_BENCHCAP=1, CA_JOBS=1) and `--prefix bridge_i.udut. --no-size`. The corners are `--fast-min`; meas =
`--band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305`; SLOW_MAX =
`--band 1 --cell CARRY4=1,SELMUX2_1=1,SLICE_FFX=1,RAMB18E1_RAMB18E1=1`. The sizes.vh is the route's own sizes:
the last in-place sizer round of my build plus the spec's trims, equal to the farm's sizes_I.vh plus trims on every
macro of every route (logs/post.txt). report.txt's "every constraint" section lists every E row with t_req, t_sel
and t_c. One raw run (1.0 / 1.0) plus skew.py's own expression, int(GLO (t_req - t_c) - GHI (t_sel - t_c)), gives
every guard. Rows are counted as corner_audit reports them: a bd_steer has a LUT5 and a LUT6 row, a bd_mux one row
per join LUT, a bdc_muxn one row per decode LUT. "rows / instances" counts distinct mux / steer instances. Kernel
rows have their request pin under bridge_i.udut.; no harness E row occurred.

## Rebuilt routes: provenance (provenance.sh)

@@PROV@@

## Part B tables (b_report.py, from b_sum.tsv / b_rows.tsv)

@@BREP@@

## Census prediction against measurement (cmp_census.py)

@@CMP@@

## Cross-checks

- **Arithmetic against guarded runs:** b_check.tsv. Every guarded run's rows equal the raw rows' arithmetic, ps for
  ps, on every route, corner and guard run (max |diff| 0, no row missing). b_sum.tsv's measured_* columns, i.e. the
  counts of the guarded runs themselves (bdc_muxn's worst pair is re-chosen per guard there), equal the computed
  counts in every cell that has a run.
- **SDF arc sums (xcheck.py; xcheck_prime.txt, xcheck_ns_search.txt).** An instrumented COPY of skew.py
  (catree_x: only a dump line added in divergence()) wrote the request / select walks skew.py's own predecessor
  pointers record. I summed the arcs of the route's xray.sdf along them at FAST_MIN (first value of each triple),
  with the C-element half convention of tighten.py re-implemented. Every hop of both legs is one SDF arc, and the
  sums equal the report exactly:
  - prime ucond_br12 (worst): t_req 95232 = 1029 hops (through UCMPI4's chain), t_sel 69361 = 543 hops.
  - prime ucond_br10 (largest S/R): t_req 9500 = 85 hops (UCMPI3's 39-element chain); t_sel 7708 = 19 hops, of
    which a DSP48E1 multiply is 3850 ps and a CARRY4 compare follows. This is the owner's "data path of carries /
    DSPs matched by a LUT delay line".
  - ns_search ucond_br10 (worst): t_req 4590, t_sel 3524 (LUTs and wires only).
  - Not independent: that t_req is the EARLIEST request arrival. A plain Dijkstra over all arcs reaches the
    request pins far sooner (prime br10: 1830 ps). It does so by entering the delay chain through its fast-fall
    side input (each chain element is AND(previous stage, side input), INIT 1000, so the side input only speeds
    the falling edge), and, with those arcs pruned (5623 ps), through acknowledge lines, other C-elements and
    another steer's select -> output arc. skew.py's storage-crossing walk excludes these, and I did not
    re-implement it. The arrival values are confirmed; that they are the minima rests on skew.py.
- **Comparison with research's divack numbers:** on v30's own prime route, ucond_br9 / 10 / 11 are -1326 / -1568 /
  -1385 ps at FAST_MIN under GUARD_LO / HI. research/data/divack/corners/prime_s1_fastmin.txt, on its own rebuild
  "without the change" (its sizes.vh disagrees with the chains: "UCMPI3 = 41 in sizes.vh but its chain(s) have
  [40] links"), had -1376 / -1393 / -1542. Same sign and size; not the same route.

## Not done / limits

- **Not rebuilt:** @@NOTDONE@@
- Part A covers 231 routes. 24 shipped routes (the p8 routes built in local parts pred8_v29 / pred8c128) have no
  build record on this disk. For 3 local reruns (share_test_2 s1 / s2, image_resize s4) the farm original's sdf is
  not the spec's. video_filter s2's shipped state's lines files were overwritten by a later trim round that was
  reverted.
- Part A's 0.772 / 1.155 count is a bound, not a measurement: R is replaced by D_ps (R >= D_ps assumed). It agreed
  with every rebuilt route, but it can miss rows (higher true count) and assumes the sized line is on the
  request leg past t_c. That held for every attributed row in part B, and t_c was 0 on all of its rows.
- meas and SLOW_MAX for 0.90 / 1.10, 0.95 / 1.05 and 1.0 / 1.10 are computed (prime: run). The computation is exact
  for every row corner_audit lists. It could differ only if bdc_muxn's per-guard choice of worst (request, index)
  pair picked a pair the raw run does not list. That never happened where a run exists (87 cells, all equal).
- The source tree is research HEAD 4c3a1e07df, not v30's 00e44cfee. The only build-relevant difference is
  bdc/emit.py's 12-22 memtree change (tree_tl, test_memory_10 / 18-type chains). No measured route is such a
  kernel, and every sdf matched.
- Rule E's definition is corner_audit / skew.py as shipped (the thing under test). I did not re-derive which
  launches and gates rule E must check. I only checked the arithmetic and the arc sums of the rows it lists.
- Nothing here says whether silicon fails. The flow's draws (4 / 4 PASS on every shipped route's record) and
  research's FAST_MIN GLS of prime (12 / 12) are research's evidence and were not re-run here.

## Files (this directory)

- README.md (this), census_summary.txt, census_routes.tsv (one row per route: record, it, lines files, E-bound
  counts), census_lines.tsv (every E-bound line x band: ps left, D_ps, the 0.772 / 1.155 upper bound).
- b_sum.tsv (route x corner: E rows, negatives per guard computed and measured, worst row, largest S/R),
  b_rows.tsv (every E row: t_req, t_sel, t_c, S/R, the five guarded margins, E-bound site in the flow lines),
  b_check.tsv (guarded runs against the arithmetic), b_lines_of.tsv (the sized lines on each E row's request leg
  and their E binding in the flow lines, FAST_MIN), b_report.md, provenance.tsv, xcheck_*.txt.
- Scripts: census.py, census_sum.py, build.sh (+ build_t205_orig.sh, the copied original), queue.sh / queue2.sh,
  post.sh, mk_sizes.py, ca_run.sh, extra_queue.sh, parse_ca.py, parse_all.sh, b_report.py, cmp_census.py,
  provenance.sh, xc_all.sh, xc_queue.sh, lines_of.py, xcheck.py, catree_x_skew.patch (the dump line).
- Scratch (not copied): /tmp/bot/t269/ecount/{bld,out,ca,cax,xc,logs}.
