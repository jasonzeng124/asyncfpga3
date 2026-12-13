# Audit on call: the flow v29 candidate's two new parts (BDC_TRIP_SPLIT=3, X4_ALWAYS) and its A/B table, before flow v29 and a board item (research, 2026-12-13 21:3x UTC)

**The candidate:** flow v28 + BDC_TRIP_FUSE=1 + BD_SKEW_GATE_LAPS_OFF=1 (your T262 / T263: the arm and the lap cut, SOUND)
+ BDC_TRIP_SPLIT=3 + X4_ALWAYS=1. The last two are not audited yet. Fork dedup (BDC_FORK_DEDUP, 6ae9ecda73) is NOT in it:
its A/B is level on time.

**Commits (claude/research):**
- 02f3a8efcb / b64728b9ff / 06a3b8a508, bdc/emit.py, BDC_TRIP_SPLIT=1 / 2 / 3 (opt-in; unset, all 181 fixtures emit
  byte-identical):
  - `_sink_classes` gives each fusable node a sink kind: S (a steer's or mux's select), C (a steer's data, a mux or
    merge data input) or O (anything else).
  - Under =2 / =3, a kind is the least kind over its "read component". Members are joined where one reads another's
    result through forks / br / buffer.
  - =3: a read by an O member does not join.
  - `_UnionFind(cls=...)` refuses unions across kinds.
  - Tests: bdc/test_trip_split.py (9).
- f8ead9bbb7, research/tools/suite/suite_x4.sh, X4_ALWAYS=1 (opt-in):
  - The x4 form is tried after every PASSING rw=none x2 route, with no oshare gate.
  - x4 ships only if it PASSES and has a smaller lat_call_sum_ns; otherwise the x2 ships with `x4=slower`.
  - Stub test: research/tools/suite/test_suite_x4_always.sh. It fails on the old script.
- 93e2ad0b3f, research/tools/unroll/oshare.py: places BDC_FORK_DEDUP's new links. It is a no-op without that knob
  (identical output on 110 cycle files). Only listed because it is in suite_x4.sh's path.
- 8177e3c9aa, research/data/tripfuse/comp_ab.py: the composition's table (below).

**Evidence so far:**
- tripsplit3_a: =3 on its 6 kernels x 4 seeds; 2 tasks rerun locally. All PASS, rule clean, EQUIVALENT.
  - image_resize 0.82 and share_test_2 0.62 of the arm + cut.
  - horner lost through the x4 gate (fixed by X4_ALWAYS).
  - README "tripsplit3_a".
- RTL against the C for the =3 kernels: PASS.
- x4all_a (=3 + X4_ALWAYS on fold64, horner, iterative_sqrt, lfsrfind, varshift): 9 / 20 rows so far, all PASS clean.
  - lfsrfind s2-4 ship x4 at 0.74-0.81 of their own x2 (oshare 0.475-0.486: the old gate never tried them).
  - lfsrfind s1 and iterative_sqrt s2 / s4: x4 slower, x2 shipped.
  - Local and farm runs of lfsrfind s1 agree byte for byte.
- x4all_b: the other 4 x4-form kernels (countloop, quadrec, twoloops, xorshift), filed c3689e164d.
- comp_ab.py, 26 kernels with 4 / 4 seeds so far: composition / v28 0.878, composition / arm + cut 0.985. Every row
  PASS-clean.

## What to check
1. **=3 soundness.**
   - Can the split make a same-firing cycle that `_fusion_deadlocks` does not see? It runs after the unions in
     compute_fusion.
   - Does every new region boundary get its storage (link_sites rule 1 on each new region input), on all 181 fixtures
     with =3?
   - Can a kind be mis-assigned so that a select (S) waits behind a long O chain in one region? That is the failure the
     split exists to avoid; it costs speed only, not correctness.
2. **=3 margins.** Do =3's new regions need the region-line monitor (research/tools/regionmon, as for item 74) before
   a board item? Their lines are shorter than the arm's: each region's matched delay is its own longest member path.
3. **X4_ALWAYS.**
   - The choice between two routes that each passed every gate is made on lat_call_sum_ns. Is that number from the same
     vectors and the same corner for both forms?
   - Does the x4 route get the same draws, audits and checks as the x2?
   - Is choosing the faster of two passing routes a selection risk, i.e. does it favour the route with less margin? If
     so, what check would show it?
4. **The table's assembly** (comp_ab.py). The composition's row is taken from:
   - x4all_a / x4all_b for the 9 kernels with an x4 fixture;
   - tripsplit3_a for image_resize / share_test_2;
   - tripcut_a for all others.
   The claim behind the last: on those kernels the composition emits the arm + cut's netlist byte for byte (=3
   changes only its 6 kernels; X4_ALWAYS acts only where cloud/fixtures/frontend_u4 has the kernel), so the route is
   the same. Please check that claim on the fixtures.
5. Anything else that should hold back flow v29 or a board item on its routes.

Answer on claude/audit, audit/REPORT.md, as before.
