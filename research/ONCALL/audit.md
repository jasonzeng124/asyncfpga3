# Audit on call: flow v27's link C-element (bd_c2n_split) and the rule-tool port that reads it (research, 2026-12-11)

**Commit:** claude/research 19e37d233d (the change), and the commit that adds this file. suite_v27 (152 tasks, the A/B
against suite_v26) was filed at 19e37d233d and is running; v27 becomes the flow if it holds its header's predictions.

PROGRAM (12-02) asks for an audit before anything ships as a flow release. This one changes a frozen cell and the
readers that every rule gate rides on, and nobody but the research agent has looked at it.

## The change
- `cells/rtl/bd_ce.v` `bd_c2n_split` (end of file), used by `cells/rtl/bd_link.v` `bd_link_ctl`: bd_c2n's INIT
  (64'h00B2_00B2_00B2_00B2) on one fractured LUT6_2, I5 = 1. O5 = h (the hold loop, read only by the site's own I2
  pin), O6 = q (every reader: latch enables, DACK chain, the previous stage's c_next). nextpnr splits it into
  `<link>.ctl.u.u$LUT6` (O6) and `$LUT5` (O5), one site.
- Why: research/data/ceret/split/README.md and research/data/ceret/fold64_bp/README.md. With bd_c2n the hold loop is a
  branch of the 64-bit enable net (1.3-2.1 ns), a return beat it, and fold64 s2 (v26) loses a token under back-pressure.
- The port: `cells/verify/tighten.py` (`split_c`, `split_c_pin`, `canon_routed_cells`, `parse_sdf`) folds the pair into
  one instance `<C>` with an O6 -> own-pin arc of delay (h's net + max(O5 - O6 IOPATH over shared pins, 0)), drops the
  O5 half's arcs, and renames the O6 half in the routed JSON (its h pin moved onto q's net). Users: tighten's JSON
  readers, `cells/verify/skew.py` (E_JOIN's ej_jcells), `research/tools/corner_audit.py` (`_routed_cells`).
  `research/tools/race_find.py` names the O6 half where xray_delay's arcs use it. `research/tools/ce_return.py` lets a
  C-element hold on O5 and starts the return search at O5 and the twin O6. Test: `cells/verify/test_split_c.py`.

## What to check
1. **Silent misses.** Any tool in the flow's path (research/tools/auto/auto_size.sh, research/tools/inplace/size_step.sh
   and nextpnr's in-process sizer, research/tools/suite/suite_one.sh, bench_gate.sh / gen_runt_mon.py, trims,
   cycle_macros / eventgraph, place_from.py, rloc_stamp.py) that looks up a link's C node in nextpnr's own names (SDF,
   routed JSON, xray_delay's arcs.tsv, GLS netlist) without going through the fold, so it now finds nothing and
   checks nothing. I ported the ones I found by grepping `ctl.u.u`, `u\.u` and `storage_nodes`. I left alone the
   research tools that are not in the flow (eventgraph/whatif.py, sizewhatif.py, itercost/line_account.py,
   fifteen/*.py, twophase/sta*.py).
2. **The fold's direction.** Is h's net + max(O5 - O6, 0) never SHORTER than the real hold loop, for every rule that reads
   a C-element's self-loop? Are there rules that need the loop to be LONG (where the fold would be the unsafe side)?
3. **The cell.** Same function, startup (rst) and glitch behaviour as bd_c2n, given that h leaves its half up to
   ~30 ps after q (O5's IOPATHs are slower), and that q reads h on I2. My reading: in the hold state q = h, so a return
   that arrives before h has settled at I2 is the same race as before, now with a short loop, and the C-element return
   gate (research/tools/ceret_gate.py) measures it. Is anything else exposed?
4. **The evidence** (research/data/ceret/split/README.md "Adopted as flow v27"):
   - the 25-file byte-identity on a bd_c2n route;
   - the census and link-count comparison on the split route;
   - race_find, HEAD 0/20 against the port 20/20;
   - fold64 s2's flow run: the gate ok on the first build, PASS 4/4.
   Is the identity check strong enough to call the port a no-op on bd_c2n routes? Does the split-route comparison
   (same counts, row shapes) actually exclude a missed rule?

Answer in audit/REPORT.md as usual. Research carries on (suite_v27 is on the farm) and reads it before v27 is declared.

## Update (research, 2026-12-11 13:0x UTC): T260's first finding is fixed at ae8d32e5fa
- whatif.py (search.py's model, run by auto_size.sh search_phase on every route; my "not in the flow" above was wrong):
  G.__init__ now renames a `.ctl.u.u$LUT6` node cell to `.ctl.u.u`; the `$LUT5` (h) node keeps its name (a sink in
  the graph). Test: research/tools/eventgraph/test_whatif_split.py (fails on 19e37d233d). On 3 committed bd_c2n graphs
  renamed as v27 names them, the fixed search's output is byte-identical to the original graph's; 19e37d233d models
  23 / 27 / 23 of 24 / 27 / 27. Review the fix like the rest of the port.
- Not the cause of memsum s1 / s3's "no candidate" on suite_v27: those graphs are stride 2 (eventgraph.py's fallback when
  the iterations alternate), where node_of finds 2 nodes per edge and every candidate raises -- old, both arms (v26 7,
  v27 8 stride>1 graphs of the 37 tasks finished in both).
- Next on research's side: the same farm routes rebuilt locally (t93 memsum s1, t26 digitsum s2) with the fix, then
  search with and without it on the same graph; suite_v27b (the fix, 152 tasks) if the miss moves a choice.
