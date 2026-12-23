# Kernel-only time: the GLS kernel window per call (helper kwin, 2026-12-22)

Owner, 22:34 UTC: **"ofc we should measure kernel only time"** -- our per-call time is the GLS kernel window, not the
bench's latmin x 12 ns. Owner, 22:38 UTC: the headline is **static timing on both sides**: ours is the kernel window of the
route **as shipped** (lines as the static sizing rule set them), Dynamatic's is cycles x its STA period x the matched
margin (helper sta). Edges are no longer a speed figure.

## What is measured
- **Kernel window of one call** = the rise of the kernel's request to the rise of its done, in ps, in the GLS run:
  - start = the Q of the bench flop whose D is `$0\req_core` (bridge_i.req_core = i_req_pl);
  - done = `core_o_req` (bridge_i.o_req_pl, the wrapper's join of the kernel's ends); where no net has that name
    (fill), the ICBUF input of bridge_i.sync_o_req[0]'s D.
  These are research/data/trace38/ctnets.py's nets, the ones windows38.py / calltrace.py read from full-stack dumps.
  Both are driver nets: the window holds none of the bench's time before the request rises or after done rises (S_ISSUE's
  cycle, the 2-flop o_req synchronizer, the round-up to the 12 ns aclk: M5). It still holds ONE piece of bench time
  (M11, trace37 / trace38): in a looping call the kernel's entry token returns to zero only after the bench lowers its
  request, so the bench's request fall (+20.4 ns per looping call on quadrec s1 d1, +28.5 ns on varshift s1 d3's
  remainder calls) is inside the window. That makes ours slower, never faster; it is not subtracted.
- **Per vector (batch)**: RUN 1's window (owner 23:16 UTC, item 4: "take run 1's window. latmin is the minimum over 2
  runs, and on memory kernels run 2 works on run 1's output") -- also windows38.py's reading. The bench-inclusive figure
  beside it is still the bench's latmin (BENCHRES prints only latmin / latmax, not run 1's latency): where latmin !=
  latmax it may be run 2's, so `bench share = latmin x 12 - window` is approximate there; `lat_runs_differ` counts those
  vectors (0 on quadrec / varshift / fold64 below).
- **Tail of one call** (owner 23:16 item 3: the throughput column charges our return-to-zero), run 1's per vector:
  - ack = bridge_i.bench_o_ack, the bench flop acking done (o_ack_pl = bench_o_ack & o_req_pl, cells/hw/gen_bench.py);
  - `tail` = done rise -> done fall: this bench's whole output return to zero (its ack latency -- the o_req
    synchronizer and aclk -- included);
  - `rtz` = ack rise -> done fall: the kernel's own return to zero once acked (what an environment that acks at once
    would see). gen_bench_mon.py's oack_to_oreq_fall is the same interval (vvp-only, opt-in).
  Not in either: the input side's return to zero, which M11 already puts inside the next window, and the bench's
  ack fall before the next request (bench time).
- **Per call set**: `kwin_call_sum_ps` = the sum over the vectors; `kwin_tail_sum_ps` / `kwin_rtz_sum_ps` the same for the
  tail (NA with `kwin_tail_status` saying why when a run-1 call has no tail line). `lat_call_sum_ns` (the bench-inclusive figure) stays
  beside it as a labelled column ("with the bench's handshake") for one table, then goes.

## How (both simulators print the same lines)
- cells/gls/ps/gen_kwin_mon.py WORK writes kwin_mon.v (one module, the three net names): at each done rise
  `KWIN call=N req=T0 done=T1 win=T1-T0` (`req=none` if no request rose since the last done: never a window); at the
  next done fall `KWTAIL call=N done=T1 ack=TA donef=T2 tail=T2-T1 rtz=T2-TA` (`ack=none`, no rtz, if ack did not rise).
  vvp compiles it beside the netlist; the compiled simulator reads the same file beside netlist_split.v
  (research/data/speed/gen: ext.kwin_beside checks the template's skeleton hash; gen_sim.py adds three FO_KWIN fanouts and
  the structure record `kwin`; rt.c / rt_ext.c run the three always blocks as threads woken by a change, K_KWIN).
- research/tools/eventgraph/bench_gate.sh adds it to EVERY run (no knob) and writes kwin.txt / kwin.tsv beside run.log
  (cells/gls/ps/kwin_sum.py). The verdict line is unchanged; KWIN lines are not in benchres.txt (references unchanged).
  kwin_mon.v is in MON, so switch_land's vvp fallback, its 1-in-20 shadow vvp (compared with the generator's run.log
  byte for byte, KWIN / KWTAIL lines included) and the shadow's trace image all compile it; kwin.txt is read from the FINAL
  run.log (vvp's after a fallback or a DIFFERS shadow).
- Result lines: two blank-free tokens right before switch_land's `sim= shadow=`:
  `kwin=<W>` = the call set's kernel window, ps (run 1 per vector), or `kwin=NA(<why>)`;
  `kwtail=<T>/<Z>` = the call set's tail / rtz, ps, or `kwtail=NA(<why>)`.
  suite_one.sh (per vector the median over its draws), edge_task.sh (the SHIP run's; plus `kwin_edge=` for the edge
  rung, which the search does not read), kw_task.sh (the meas run's; its own kwin_meas_ps / tail_meas_ps / ... fields
  beside, and smax's); bench_gate.sh's kwin.txt ends with the same two tokens after kwin_sum.py's detail; gs_task.sh's runs
  write kwin.txt.
- Consumers: research/tools/kwin/kwfield.py `pair()` (reads `kwin=`) -- the kernel window when both sides have one, else the bench figure
  on BOTH sides, labelled "bench" (never a window against a bench figure): research/tools/ab_pair_ctl.py,
  research/data/ffmem/ab_judge.py, research/data/fofall/fof_judge.py; pm_judge.py's identity test includes kwin.
  research/data/unroll8/board/board_vs_pred.py: an optional 7th column (the route's GLS kernel window) prints the bench's
  share beside the board figure (silicon includes the PS bench).

## The re-time (ship only; DRAFT request, not filed)
- routes_kw.tsv (mkroutes_kw.py): 151 headline routes (ours_v30.tsv) + 60 validation routes (ours_val.tsv), seeds 1-4,
  each its shipped spec and packed vvp reference; digitsum s1 (MISSING) not tasked.
- kw_task.sh: rebuild, ship's bits, one generator judge at the measured band (gs_task.sh, compared with the recorded vvp
  ship run: SAME => lat_ship reproduces) and one at SLOW_MAX, both with the monitor. kw_body.sh / mkreq_kw.py ->
  requests_NOT_FILED/kwin_ship.sh.
- table_kw.py: ours_kw.tsv (per kernel, seed: kernel window meas / smax, the bench-inclusive figures, bench share, the
  reproduction check, the simulator stamp) + a per-kernel markdown table. Dynamatic's side: helper sta.

## The rerun: kwin_ship_r30 (2026-12-23; DRAFT, not filed)
kwin_ship was filed at 0d5d53cb3f. Its PREDICTION ("status OK on every route but share_test_2") was WRONG for 26 routes:
their packed references are rows-only with "trims ship NONE" (mkref.py of a local edge: p8loc, comp2, comp4), and every
one came back NO-CHECK in ~2 s (gs reason=reference-has-no-rung-trims(GS_LADDER=1-makes-them)). The fix (r30.patch, the
coordinator's design of 2026-12-23, no knob):
- gs_task.sh: when the reference says NONE, ship's trims are the spec's TRIMS= file ('-' = none); on the 185 other routes
  the reference's "trim ship" lines equal that file, 185/185. The bits are checked as for any rung: fasm md5 = the
  reference's rungmd5 ship, else NO-CHECK. A rows-only reference (verdict_md5 NONE) still ends NO-CHECK, but after the
  rungs' bits are made and checked (reason=rows-only-reference(...;rungs:ship=ok|nocheck|FAILED;...)).
- kw_task.sh v3, step 1'': for such a reference the meas run is margin_gate.sh / bench_gate.sh with GENSIM_SHADOW=force,
  i.e. the generator's run AND switch_land's vvp of the same image in the same task, compared byte for byte (log, verdict,
  benchres, [0, 3 us] trace). gs=ROWS-VVP when that shadow is SAME and the verdict line (cycles included) and lat equal the
  reference's ship row and lat_ship; else gs=ROWS-VVP-DIFFERS(<what>) and status NOT-SAME. A ROWS-VVP row is checked
  against today's vvp of the same bits, not against a recorded run (table_kw.py counts the two kinds). smax and the
  refused-route path now also require ship's fasm md5 = rungmd5 ship.
- requests_NOT_FILED/kwin_ship_r30.sh (mkreq_r30.py, r30_vvp.tsv): the 26 + share_test_2 s1-s4 (modelled since gendport
  29b26134bc; refused at 0d5d53cb3f) + routes 43 / 48 (fold64 s4 x4, horner s1 x4: their kwin_ship tasks FAILED on the
  farm with no output, node-side), 32 tasks; kw_body.sh's ROWS maps task i to its routes_kw.tsv line, result lines gain route=.
  table_kw.py --rerun kwin_ship_r30:<ROWS> puts its results in place of kwin_ship's for those routes.
Table notes (kwin_ship's two SHIP-FAILED rows, both x4): task 149 (xorshift s2) meas PASS 19/19 (kwin_meas 7290631 ps),
SLOW_MAX FAIL 2/19, re-run with GENSIM_SHADOW=force at ec1908c88c: shadow SAME, "o_req transient (hold_fallback) in batch
2" -- the route, not the simulator; v32 ships xorshift s2 as x8 (kwin_ship_x8). Task 41 (fold64 s2) meas PASS 10/10,
SLOW_MAX FAIL 8/10; v32 ships fold64 as x4, so that row is the shipped form.

## The x8 routes: kwin_ship_x8 (2026-12-23; DRAFT, not filed)
routes_kw.tsv has no x8 rows (forms x2 136, x4 33, p8 28, u4 15); flow v32 ships x8 on 23 (kernel, seed) of 7 kernels
(research/data/headline38/u8m_rule.txt). mkroutes_x8.py -> routes_x8.tsv: spec research/data/unroll8/specs/K_sS.spec,
reference ref/K_sS_u8.ref: 10 full references (u8edge farm edges: gs SAME), 13 rows-only (local x8 edges: kw_task.sh v3's
ROWS-VVP path; ref/quadrec_s4_u8.ref is new here, mkref.py from unroll8/edge_local/quadrec_s4, an edge finished by hand),
plus one NEG task (xorshift s2 with one TRIMS line added, UCMPI0 = 5 where the rebuild has 9: must come out NO-CHECK
by the fasm check). mkreq_x8.py ->
requests_NOT_FILED/kwin_ship_x8.sh (kw_body.sh reading routes_x8.tsv; 2 cores, 32G, time 720 = the cap, 3 x the x8 farm
history being above it). The v32 headline takes these x8 rows in place of kwin_ship's x4 / x2 rows for the same pairs:
table_kw.py has no such merge rule yet.

## Evidence
See keep/evidence/ of helper kwin ($SHARED/helpers/kwin/keep/), summarized in EVIDENCE.md beside this file.

## The complement routes: kwin_ship_cmp (helper table, 2026-12-23; DRAFT, not filed)
The forms rule (research/tools/static/forms_table.py pick_full) needs every candidate form of a kernel on the kernel's
full seed set. Five kernels ship mixed forms across seeds (routes_kw.tsv: ipow, lfsrfind, iterative_sqrt, edn_fir,
branchloop). mkreq_cmp.py -> routes_cmp.tsv + ref_cmp/ + requests_NOT_FILED/kwin_ship_cmp.sh: the 9 x2 complements
that have a built route, a spec (research/data/tripfuse/board_cutall) and an edge to make a reference from
(tfedge_cut1 / cut2 via mkref.py), plus one NEG task (lfsrfind s2 with one trim line changed: must be NO-CHECK by the
fasm check). Every other complement is a '-' line with its reason (no spec, no reference, BUILD-FAILED). kw_body.sh now
also writes area.tsv (research/tools/static/area.py on the ship rung's routed JSON), read by collect_ours_area.py.
