# kwin.patch -- landing (helper kwin, 2026-12-23; base = origin/claude/research 50388a0c84, the landed switch chain)

## Apply (the next commit after 50388a0c84)
    cd <checkout at 50388a0c84>
    git apply --index $SHARED/helpers/kwin/keep/kwin.patch
    git commit -F $SHARED/helpers/kwin/keep/COMMIT_MSG.txt
Checked by tools/mkpatch3.sh on a fresh worktree at 50388a0c84 (output in keep/APPLY_CHECK.txt): applies, every .py
compiles, every .sh passes bash -n, ext.KW_SKELETON fc8495bbc126ebfc. The patch carries research/data/kwin/ whole
(README, LANDING, EVIDENCE, evidence/, the re-time tools and the NOT-FILED request).
Tests on this tree (EVIDENCE.md section 1, evidence/landing/): switch_land forced shadow on quadrec s1 d1 SAME with
`kwin=2176813 kwtail=383427/40550`; GENSIM_SHADOW_NEG=1 -> DIFFERS and kwin.txt from vvp's log; +7 ps on the request's
ICBUFs -> 20/20 windows differ, on the ack's -> 0/20 windows, 20/20 tails. Start-test of the request body (task 177):
status=OK, gs=SAME, `kwin=271763 kwtail=489817/41580` (evidence/starttest_177_wt3/).

## What it changes
- NEW cells/gls/ps/gen_kwin_mon.py -> kwin_mon.v (3 nets: the kernel request (req_core flop Q), done (core_o_req), the
  bench's done-ack (bridge_i.bench_o_ack flop Q)); KWIN line at done rise, KWTAIL line at done fall.
- NEW cells/gls/ps/kwin_sum.py -> kwin.txt: RUN 1's window per vector (owner 23:16 item 4), run 1's tail / rtz (item 3);
  ends with the result-line tokens `kwin=<ps>|NA(why)` `kwtail=<tail ps>/<rtz ps>|NA(why)`.
- generator (research/data/speed/gen: ext.py, gen_sim.py, rt.c, rt_ext.c): ports the monitor (template skeleton check);
  a netlist without kwin_mon.v keeps its structure hash and prints nothing new.
- research/tools/eventgraph/bench_gate.sh: kwin_mon.v in MON on every run (so the fallback / shadow vvp compile it too);
  kwin.txt from the FINAL run.log. Verdict line, benchres, exit codes, stamp unchanged.
- result lines: `kwin= kwtail=` right before `sim= shadow=` in suite_one.sh (median over draws per vector), edge_task.sh
  (the SHIP run's; plus kwin_edge= inside the line, the search reads none of them), kw_task.sh (meas run's).
- consumers read kwin=: research/tools/kwin/kwfield.py (NEW; pair(): window on both sides or the bench figure on both,
  labelled), ab_pair_ctl.py, ffmem/ab_judge.py, fofall/fof_judge.py, pmarker/pm_judge.py (identity keys), headline38/
  table38.py (KW mode on kwin / kwin_edge), ouredge/collect38.sh and validation/assemble_val.sh (keys), suite/
  suite_table.py (kernel-window column), unroll8/board/board_vs_pred.py (bench share beside board figures).
- research/data/speed/gen/suite/gs_task.sh: the environment gets kwin_mon.v; runone writes kwin.txt.
- research/data/kwin/: README, kw_task.sh / kw_body.sh / routes_kw.tsv / mkroutes_kw.py / mkreq_kw.py ->
  requests_NOT_FILED/kwin_ship.sh (211 tasks, ship only, seeds 1-4, time 300, 32G, 2 cores; LOCAL CHECK pasted),
  table_kw.py -> ours_kw.tsv (helper sta's input).

## Keys, pins
- Changes bench_gate.sh, cells/gls (2 new files), the generator sources and suite_one.sh's draw(): draw / full-stack memo
  keys and gensim caches miss once (as the switch did).
- pin38: unchanged. After a local commit of this patch pin38_commit still finds ea374ddf62 (switch_land), so the Dynamatic
  bodies run there, without the monitor (Dynamatic's figure is cycles x period): evidence/pin38_after_kwin.txt.

## After landing
- File research/data/kwin/requests_NOT_FILED/kwin_ship.sh as research/cluster/requests/kwin_ship.sh (or rcache's cached
  variant first); then table_kw.py routes_kw.tsv kwin_ship --out-tsv research/data/kwin/ours_kw.tsv --md ...
- Held A/B batch: judges read kwin= when both sides have it; a pinned pre-kwin control falls back to the bench figure on
  both sides and says "bench".
