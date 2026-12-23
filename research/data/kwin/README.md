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

## Evidence
See keep/evidence/ of helper kwin ($SHARED/helpers/kwin/keep/), summarized in EVIDENCE.md beside this file.
