# polf: the C++ port of research's v34.1d rule parts 2-4 (polf, F', elem_arc) + the compat orders (helper, 12-24 22:20Z)

Branch `npnr-polf` from `npnr-m13` (6eaaa187), worktree `runs/polf/npnr`. Nothing pushed. Stop by 11:00Z 12-25.

## What I read

- **polf** (research `research/data/signoff/polf/`, origin/claude/research fbe528c94d1):
  `patches/polf_rule_f_polarity.patch` (md5 b4472d82: tighten.py `arc_unateness`, `shortest_to_pol`, audit_fastfall's
  t_back), `patches/polf_spec_cxx.patch` (md5 34889e2f: SPEC §10.12, §20.5 step 5, the F row), README.md (census,
  if_loop_3 s1 / s3 routed pairs), `tests/test_rule_f_polarity.py` (9 cases; PASS on my test tree), `tools/frdiag.py`
  (P3 = rule F''s diagnostic form), `tools/fdiag.py`, `evidence/if3_r1/` (the s1 round-1 route, f_slow / f_fast.tsv:
  HEAD and patched t_back per F row).
- **formal A124** (origin/claude/formal ba025b9dd3a, formal/FOR-RESEARCH.md; tools-A/polf/RESULTS.txt): YES under P1-P3',
  P5, with two conditions before it gates: (1) rule F' (P3) as a gating row, failing closed on every NA except an
  exhaustive no-path; (2) every LUT hop of the walk charged `elem_arc(inst, dst)` (iverilog's tie rule: 0 on O6, up to
  38 ps on O5 halves on if3 r1).
- **No v34.1d Python yet**: no v341d / v34p1d / F' / elem_arc file on origin/claude/research at 22:20Z (helper v341d's
  first report ~03:30Z). So F' and elem_arc follow A124's statement and frdiag.py, and are PROVISIONAL.
- **Our C++ today** (npnr-m13): `Ctx::rule_f` (rulec_ctx.h) = audit_fastfall; t_back = `shortest_to(g, T.W[EARLY], tail,
  src)` (rulec_walk.cc: Dijkstra, heap (t, name rank), limit 200000). Side taps are the arc masks (MASK_EARLY off: a
  FASTFALL tap; MASK_FALL off: a FASTRISE tap; rulec_graph.cc chain_side_arcs). `T.W[EARLY]` is the must-be-later
  weight set = the sign-off twin's `arc_later` (wmin, scaled lines included). The routed netlist's canon_routed_cells
  view is `Netlist::ccells`. Compat orders: rulec_round.cc sets `set_order` / `line_order` CPYTHON in the compat build.

## The port (in this order)

1. **polf** (SPEC §10.12 one for one):
   - `make_polsetup(g, nl)` (rulec_walk.cc): `arc_unateness` over `nl.ccells` (binary INIT of 2^n, X_ORIG_PORT_A<k> ==
     "I<k>", k < n; up/down test; binate / dead no entry), mapped to the graph arcs of each (inst/Ak, inst/O*) pair;
     `forced` per instance from the masks (FASTFALL tap -> RISE, then FASTRISE tap -> FALL); the LUT instances (for 3).
     Made once per sizing (Shared::polsetup, as rule W's sites).
   - `shortest_to_pol` (rulec_walk.cc): states 2p + rise, heap (t, name rank, rise) = the Python's tuple order; target
     test before the stale test; limit 400000; a rise skips MASK_EARLY-off arcs, a fall MASK_FALL-off arcs; through =
     input -> output of one instance; unate +1 / -1 / both; weight W[EARLY][k], or elem_arc(dst) (min W over dst's
     in-arcs from its own instance) on a forced element's forced polarity.
   - `Ctx::rule_f`: t_back = shortest_to_pol(tail FALL -> src RISE). `Options::polf` off = m13's blind walk (the
     negative control in one binary).
2. **F'** (`Ctx::rule_fprime`, after F; `Options::fprime`): F's loop over the FASTRISE lines (MASK_FALL-off arcs),
   rise instead of fall, t_exit = T.early(src)[tail], t_back = shortest_to_pol(tail RISE -> src FALL), margin =
   t_reuse - t_fill - guard(t_fill). Gaps (taps from several nets, not traceable, the walk's limit) gate as
   `F'-unmeasured`; an exhaustive no-path is a vacuous row. Rule "F'" is GATE_ONLY (gated, never sized), a problem in
   tighten's exit code like F. Row text: F's with the polarity named. All PROVISIONAL (research's text and placement
   unknown).
3. **elem_arc** (`Options::elem_arc_lut`): in shortest_to_pol every hop through a LUT (routed netlist cell type
   SLICE_LUTX) is charged elem_arc, as A124 states. PROVISIONAL.
4. **Compat orders**: the compat build takes the name orders (= the flow build's canonical) for research's v34.1d tree
   (find_chains sorted by base name, sorted(storage_nodes())); `-DRULEC_COMPAT_CPYTHON_ORDER=1` keeps CPython's (a
   pre-v34.1d test tree).
5. **REV**: stays at m13's. A test build names its test tree's files: `-DRULEC_TEST_TREE_TIGHTEN=0x...` /
   `-DRULEC_TEST_TREE_CA=0x...` (fnv1a64) replace REV / REV34's entries (cmake `RULEC_ROUND_DEFS`, make `RULEC_DEFS`).
6. Test switches on the standalone drivers: `--no-polf`, `--no-fprime`, `--no-elem-arc` (rulec_size, rulec_cli,
   rulec_round), `--order cpython|name` (rulec_round).

## Checks

- Test tree `runs/polf/res` = research ea5c9fd7c4c + polf_rule_f_polarity.patch (tighten.py fnv 0xe9e18409866fe63e),
  build/frontend from runs/rw/res. References `runs/polf/ref/ID` (scratch/polf/refpolf.sh = rw's refrw.sh at that tree,
  every audit run dumped): tm_r1-4, pr_r1-6, cl_r1, cl_r4, and **if3_r1** = research's evidence route (if_loop_3 x2 s1
  round 1, tar md5 94cd308e; sizes.vh = size_io.py cur from the s1 start file).
- **polf equality**: rulec_size --signoff compat (`--no-fprime --no-elem-arc`, CPython orders) against the Python dumps,
  every row of every run at both corners (cmp_runs_w.py), verdict / sizes / negative_sized / merge; the round
  (rulec_round_compat at the test tree, hash check on, `--order cpython --no-fprime --no-elem-arc`).
- **Negative control**: m13's drivers (blind) against the same references differ on the F rows research names (if3_r1:
  10 of 15 F rows per corner, research's f_*.tsv margin_head vs margin_pol), and `--no-polf` = m13.
- **F'**: frdiag.py (research's P3 diagnostic, the same code) on the reference routes vs my F' rows of the base run
  (`--no-elem-arc`); unit cases from A124 (a FASTRISE line whose input falls early -> a failing F' row), a synthetic SDF.
- **elem_arc**: unit case (an O5 half with two input arcs of different value: the hop charged the smaller); counts of
  rows it moves on the routes.
- **Compat orders**: a second tree runs/polf/res2 = res + find_chains / storage_nodes sorted by name (my emulation of
  part (1)), references on a round with ties, compared at name orders.
- **Builds**: build/polf, build/polfc -> tc/polf, tc/polfc (-j2, CPUs 6-7), toolchain.sh 10 ok each.

## Running (helper's detached jobs, 22:50Z 12-24)
- refs: refpolf.sh chain (runs/polf/ref.log, marker runs/polf/ref/ALL.done), CPUs 6-7.
- pipe.sh pid 2385088 (pgid same): per-ref chkpolf / frcmp / order probe (runs/polf/pipe.log, chk.log, fr.log, ord.log;
  marker runs/polf/pipe.done).
- build_polf.sh polf then polfc (runs/polf/build.out; build/polf, build/polfc, tc/polf, tc/polfc).
- npnr-polf commit 2fd9eb3b (local only).
- 12-25 00:45Z: all finished; nothing of the helper's is running. Bulk check outputs pruned; README.md written.
