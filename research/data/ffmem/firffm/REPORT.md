# firffm: why ffm (link / mux fast fall on memory kernels) makes edn_fir slower

## STATE (2026-12-22T15:33Z): FINISHED
- Done: section 1 (farm data, 4 seeds); section 2 a-d (the refused u4 it1 route rebuilt on s1 and s4, sdf MATCH both,
  nextpnr npnr_a18 8eb763d9512916cd, toolchain.sh pass; GLS at the flow's column reproduces P 886707 to the ps; inner
  trip 17.3 ns vs v30's shipped 19.6; why the trips alternate, MEASURED; full meas runs: bench latmin 3615 / 3319 vs
  v30's shipped 4090 / 4236 = 0.884 / 0.784); the P-jump scan of all farm results; section 3 (mechanism MEASURED,
  fofall exposure from a scan).
- Nothing running. Worktrees removed and pruned ($WD/wt = /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/firffm/wt, /tmp/bot/tmp/firffm/wt_ffm, wt_ctl, bq lanes); the local
  commit e19aa1ad74 (8b5a9d81c4 + ffm.patch, for the rebuilds) is unreferenced. Deliverables: /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/firffm/keep (MANIFEST.txt).
  Nothing filed, nothing committed to the repo.

## 1. Arm vs control, as the flow built them (farm results ffm_ab2/61-64, 84; v30 val_build u4 + x2 tasks)
Per seed: what shipped, and the two forms separately (lat = lat_call_sum_ns, the A/B's figure; P in ps).
| seed | v30 ships | arm ships | ratio | x2 arm/v30 lat | u4 it0 arm/v30 P | u4 search, arm | u4 search, v30 |
|---|---|---|---|---|---|---|---|
| 1 | u4 it1 403968 | x2 435978 | 1.079 | 435978/444576 = 0.981 | 26796/26416 = 1.014 | +dataResult x2 depth 2: P 886707, refused; ships it0 (lat 549744) | fork-out links only (dataResult step -272 ps < 300 stop): it1 P 19569 |
| 2 | x2 426288 | x2 427248 | 1.002 | 1.002 | 25220/26221 = 0.962 | +dataResult depth 2: P 873437 refused (u4 it0 510720) | SAME: P 876475 refused (u4 it0 529488) |
| 3 | u4 it1 381216 | u4 it1 401232 | 1.053 | 421812/429744 = 0.982 | 26577/27302 = 0.973 | fork-out only (dataResult step -269 stop): P 19901 | fork-out + trueResult depth 3 (-469): P 18545 |
| 4 | u4 it1 424848 | x2 451104 | 1.062 | 451104/442992 = 1.018 | 25908/25541 = 1.014 | +dataResult depth 2: P 812064 refused (u4 it0 536064) | fork-out only (dataResult -61 stop): P 20264 |
- Same structure, same form: the fast fall changes nothing beyond scatter: x2 geomean 0.996 (0.981-1.018); u4 it0 P
  geomean 0.990 (0.962-1.014). Critical cycle of u4 it0 s1: same instances both arms (68 vs 72 arcs, all rises through
  load0 / port 5 / addi1 / cond_br2 / fork7 / folink n36 / mux3 / addi0): chain -1.4 ns, wire +1.0, port/other +0.9 (scatter).
- Lines: no systematic lengthening. Elements on the 27 (x2) / 23 (u4) lines that carry RFAST in the arm: x2 121 vs
  111 (s1 alone +17: ULINK_N26__2 11 vs 3), u4 110 vs 112; all other lines 737 vs 733, 650 vs 634 (keep/rfast_lines.py).
  Rule rows: 0 on every route of both arms (clean). So rule F did not make lines longer, and the sizer did not lengthen
  something else.
- The loss is the u4 search (auto_size.sh's search phase), on 3 of 4 seeds:
  a) ffm moves the search's predicted gain of a 2-deep link on the two load-result links (ulink_n_dataResult,
     ulink_n_dataResult_6; in the arm they are RFAST links, the 2-deep pipe has none) above its 300 ps stop: after the
     two fork-out steps, arm -830 / -1079 / -269 / -874 ps vs v30 -272 / -1042 / -250 / -61 (search.txt). So the arm
     builds BDC_LINK_DEPTHS=ulink_n_dataResult=2,ulink_n_dataResult_6=2 on s1, s2, s4; v30 only on s2.
  b) Every route built with that structure (arm s1, s2, s4; v30 s2) gets P = 812-887 ns, a critical cycle of
     2159 arcs with 1 token: ONE OUTER TRIP (edn_fir is a 50 x 50 nest; u4 is the rolled form, 50 inner trips per outer
     trip, 50 outer trips per call), where it0's P (25-27 ns, 68-72 arcs) is ONE INNER TRIP.
  c) auto_size.sh keeps the search's route only if its P is lower (line 1273: P3 < P0): 887 ns vs 27 ns, "P not lower",
     so the whole it1 is dropped, its fork-out links too (v30's 1.33x), and u4 ships it0 (549744 / 510720 / 536064),
     slower than x2: the form flips to x2 on s1 and s4. s3: same form, the arm's search stopped one step earlier (-269).
  d) 887 ns / 50 = 17.7 ns per inner trip, the search's own prediction for that structure (18.1 ns), vs v30's shipped
     19.6 ns: by its P the refused route is FASTER than what v30 shipped (measured in section 2: 17.32 ns per
     inner trip at the flow's column).
- Why P changes level (eventgraph.py, marker "auto"): the marker is the kernel request net with the longest run of
  identical rise intervals, ties to the smaller interval. In u4 edn_fir an inner-loop net has at most 49 equal intervals
  per outer trip and an outer-loop net 48 per call (measured, section 2): about a tie, won by the inner net only if its 50 trips are equal to
  the ps. HYPOTHESIS until section 2: the 2-deep load-result links make some inner trips differ (fill after each loop
  entry), the inner run drops below 48 and the outer net wins. [Section 2 MEASURED the real cause: the inner trips
  alternate, run 1.] (x2: 25 inner pairs per outer trip, so x2's P is always
  the outer trip, ~1.07 us, on both arms.)

## PREDICTION for section 2 (written 2026-12-22T14:04:13Z, before any GLS result of the rebuilt route)
Refused route arm s1 it1 (fc25023a): at the flow's column P = 886707 (the bits are the farm's), its auto marker an
outer-loop net; inner trips about 17-18 ns, not all equal within an outer trip. At the meas corner (scale 0.978, as
the arm's x2 / u4 it0 P_meas / P): ~867 ns per outer trip, latmin per call ~3600-3650 aclk (12 ns), i.e. ~0.88-0.89 of
v30's shipped u4 it1 (pc_meas latmin 4090) and ~0.83 of the arm's shipped x2 (4391).

## 2. The refused route rebuilt and simulated (arm s1 u4 it1; MEASURED)
Rebuilt by keep/rebuild.sh (board_rebuild.sh, INPLACE sizer, spec keep/specs/arm_s1_it1.spec = the farm's start_1.vh,
trim_1.txt, the part's ENV + the search's structure) from /tmp/bot/tmp/firffm/wt_ffm = 8b5a9d81c4 (the farm's v30
checkout) + ffm.patch 491431e6 committed locally (as ffm_ab.sh's arm), u4 fixture (7af68adb); nextpnr npnr_a18
8eb763d9512916cd, toolchain.sh passed (keep/out/toolchain.txt). **sdf fc25023a MATCH** (the farm's u4_edn_fir_1_1).
GLS: research/tools/corner/fullstack_bands.sh (p_corner.sh's steps, keep/pc.sh) at the flow's column (worst) and at the
meas corner, fid model, prjxray SDF, fid equivalence EQUIVALENT. Both runs were stopped early (worst after 4 calls, meas
after 6 calls of 16; the meas one by my mistake): every figure in a-c is from those complete calls; full meas runs of
both refused routes for the bench's own latmin are in 2d.

**a) P, and why it is an outer trip (eventgraph.py on these dumps, CHECK PASS each):**
| column | auto marker (what the flow uses) | P (auto) | inner marker n_dataResult_req, --stride 2 | P per inner trip |
|---|---|---|---|---|
| worst (flow's) | umem_controller3_s0_req (store port), run 48 | **886707 = farm's P to the ps** (2159 arcs) | 34631 per 2 trips (84 arcs) | **17316** |
| meas | same, run 48 | 866750 | 33845 per 2 trips (84 arcs) | **16923** |
Every inner request net rises at alternating intervals (worst 16043 / 18588 ps; meas 15781 / 18064; load1's result
link 16247 / 18384): a steady state of TWO trips with unequal halves, so no inner net has a run of equal single
intervals longer than 1 (keep/out/markers_*.txt). The outer nets have 48 equal intervals per call, so the auto marker
is an outer net and P = one outer trip = 24 x (16043 + 18588) + 16043 + 39520 (outer step) at worst. eventgraph's stride
fallback (2, 3, 4) runs only when the chosen net has no run of 16, which in a nested loop never happens.
Against the same column: it0 (shipped by the arm) 26796, v30's shipped it1 19569: **the refused route is 0.646 of what
the arm shipped and 0.885 of what v30 shipped**, per inner trip; the search's own prediction was 18126 (it was right).

**b) Per call and per trip (keep/calltrace.py, rawhops.py, kinds.py = trace37's, tools from the arm worktree):**
- Kernel window at meas: calls 0 and 1 = 43339.0 / 43339.6 ns (107955 hops, every hop exact). v30's shipped u4 it1 at
  meas: bench latmin 4090 x 12 = 49080 ns (farm pc_meas.txt, which includes the bench's ~40 ns): ~0.88.
- One steady 2-trip window (33.845 ns at meas, mid call 0; keep/out/arm_s1_it1_meas_hops_c0.txt), by kind:
  links 11.79 (falls 3.77), memory 7.03, compute 6.89, steer 5.31 (falls 1.43), merge/mux 1.95, fork 1.69 (falls 0.84);
  falls 6.33 ns of 34.66 (ulink_n_trueResult 1.87 -- a 5-element multi-stage link, ulink_n36_folink 1.18 -- a fork-out
  link, ufork7 0.84, ucond_br2_j 0.79, merge1 rlink 0.72).
- Its critical cycle (84 arcs, 1 token per 2 trips): port5 -> load0 -> n_dataResult link -> addi1 (the MAC, 14 el.) ->
  cond_br2 -> n_trueResult link -> fork7 -> n36 folink -> cond_br5 -> control_merge1 (rlink, f, olink) -> n23__0 ->
  mux3 -> n21__1 -> addi0 -> port5. v30's shipped it1 (farm cyc_1.txt, worst column, 54 arcs, 1 token per trip): port5
  -> load0 -> n_dataResult -> addi1 -> cond_br2 -> n_trueResult -> n21__1 -> addi0 -> port5; per trip compute 7.89,
  memory 6.75, links 3.51, steer 1.42 ns. With the 2-deep load-result links the next trip's load no longer waits for
  the MAC to take the previous word: port and MAC sit once per TWO trips on the cycle (per trip memory 6.75 -> ~3.5,
  compute 7.89 -> ~3.4 ns), and the loop's control ring joins the cycle instead.
- Why the two halves differ (MEASURED 15:04: keep/walk.py = trace.py's walk back from the end of two consecutive trips;
  keep/alt.py = every net's offset in even vs odd trips; keep/out/walk_*.txt, alt_*.txt). With the 2-deep load-result
  link two paths bind. (i) One trip, the load-issue loop: index (mux3 -> n20) -> addi0 -> port5 -> RAM -> load0's word
  enters the link's FIRST stage -> ack back through load0 and the address fork -> mux3 released -> next index:
  a = 15781 ps (s1, meas). (ii) Two trips: the same word goes on through the second stage, the MAC (addi1), cond_br2;
  fork7 must finish that trip's 4-phase handshake on the n36 fork-out link (rise, then fall through the folink's
  2-element delay line: ffm puts no RFAST on fork-out links) before the NEXT trip's condition reaches cond_br5 ->
  control_merge1 -> n23__0 -> mux3: index k+2 waits for MAC k, D = 33845 ps. Firing as early as allowed,
  x(k+1) = max(x(k) + a, x(k-1) + D); 2a < D, so the trips alternate a, D - a = 15781 / 18064 ps, exactly as measured
  (the short trip's end walks back to its own start, the long trip's end to the start of the trip before; from the
  trip's start, the issue path and the MAC have the same offsets in even and odd trips, the control ring's events are
  2283 = 18064 - 15781 ps later in the long trip). s4: both parities
  walk back two trips (D = 30938), no one-trip path binds, and the split 15216 / 15722 is the phase left by the loop
  entry (port5's requests after each outer step: 15105, 15722, 15216, ...). Either way the binding cycle holds two trips' tokens, so equal
  consecutive intervals are not guaranteed, and no inner net has a run longer than 1.
- Task 2 as asked (both SHIP routes hop by hop) was not done: they are different forms (arm x2, v30 u4), and the per-form
  comparisons of section 1 are level; the hop that "grew" is the search's refusal, not a hop.


**c) Second seed: arm s4 it1 (u4_edn_fir_4_1, sdf c7937827 MATCH; meas corner, first 4 calls of the dump).** The same:
inner trips alternate 15216 / 15722 ps, the auto marker is the outer net umem_controller3_s0_req (run 48, 795546 ps;
the farm's P at the flow's column 812064), eventgraph on n_dataResult_req --stride 2: 30938 ps per 2 trips (85 arcs,
CHECK PASS) = **15.47 ns per inner trip** against v30's shipped s4 u4 it1 P_meas 19980 (**0.774**) and the arm's u4 it0
25326 (0.611). Kernel window calls 0 / 1: 39778.8 / 39779.2 ns; v30's shipped route at meas: bench latmin 4236 x 12 =
50832 ns (~0.78); the arm's shipped x2: 4532 x 12 = 54384 (~0.73). (keep/out/markers_arm_s4_it1_meas_partial.txt,
eventgraph_arm_s4_it1_meas_inner_s2.log, calltrace_arm_s4_it1_meas_calls01.txt)

**d) The bench's latency per call, full runs at meas (MEASURED 15:29 / 15:30; keep/out/bench_arm_s{1,4}_it1_meas.txt).**
research/tools/corner/fullstack_bands.sh at p_corner.sh's meas bands, the tool and corner of the farm's pc_meas.txt
(baked delays, no $sdf_annotate step, so no ANNOTATE_DONE line applies; fid equivalence EQUIVALENT; 8 batches each,
ill 0, odata / mism_st as in v30's pc_meas.txt). The s4 run's eventgraph over the whole dump: auto marker
umem_controller3_s0_req (run 48), P 795546, 2188 arcs, CHECK PASS (keep/out/eventgraph_arm_s4_it1_meas_auto.log).
| seed | refused route (arm u4 it1), latmin | v30 shipped (u4 it1), pc_meas latmin | arm shipped (x2), pc_meas latmin | refused / v30 | refused / arm |
|---|---|---|---|---|---|
| 1 | **3615** (sdf fc25023a) | 4090 | 4391 | **0.884** | 0.823 |
| 4 | **3319** (sdf c7937827) | 4236 | 4532 | **0.784** | 0.732 |
(latmin in 12 ns host cycles, every batch equal.) The PREDICTION written at 14:04 for s1 (3600-3650, ~0.88-0.89 of v30)
holds. So on both seeds where ffm lost the form, the route its search built and then refused is the fastest edn_fir
route of either arm, by 12-22 % at meas. ESTIMATE for the A/B's own figure (lat_call_sum_ns under the m50 draws, not
run): ~0.88 x 403968 on s1 and ~0.78 x 424848 on s4, i.e. ratios ~0.88 / ~0.78 instead of 1.079 / 1.062.

## 3. The mechanism, and whether fofall can trigger it

**Mechanism (MEASURED: farm logs of all 4 seeds + the refused route rebuilt and simulated).** The fast fall does not make
edn_fir's circuits slower: same form and structure, the arm is level (x2 0.996, u4 it0 P 0.991, lines and rule rows
unchanged). It changes one DECISION of auto_size.sh's search phase, and that decision rests on a comparison that is
wrong on this kernel:
1. ffm moves the search's predicted gain of a 2-deep link on the two load-result links above the 300 ps stop on s1 and
   s4 (v30 crossed it on s2 only): the arm builds BDC_LINK_DEPTHS=ulink_n_dataResult=2,ulink_n_dataResult_6=2 on 3 of
   4 seeds. (Whether ffm does this systematically or tipped a borderline step is not shown: 4 seeds, mean step gain
   -763 vs -406 ps.)
2. That route is faster (17.3 ns per inner trip vs 19.6 shipped by v30, 26.8 by the arm; bench latency per call at meas
   0.884 (s1) / 0.784 (s4) of v30's shipped route, section 2d), but its inner trips alternate (a binding cycle over two
   trips, section 2b), so no inner request net has a run of equal single intervals; eventgraph.py's
   auto marker (longest run, ties to the smaller interval: u4 edn_fir is a 50 x 50 nest rolled: <= 49 inner vs 48 outer
   intervals)
   takes an outer-loop net, and P is one OUTER trip (886707 ps) where it0's P is one INNER trip (26796).
3. auto_size.sh ships the search's route only if P3 < P0 (line 1273; the trim step reverts a round on P >= P before,
   line 809): 886707 vs 26796, "P not lower". The whole it1 is dropped (its fork-out links too, v30's 1.33x gain), u4
   ships it0 (64-69 us per call), the form rule (bench latency, sound) then prefers x2: +6-8 % on s1, s4. s2: both
   arms hit it (1.002). s3: neither; the v30 search took one more step (trueResult depth 3, -469 ps) that the arm's
   stopped short of (-269): 1.053.
Not rule F, not the sizer lengthening lines, not routing scatter on the same structure; the form choice differs (s1,
s4) only as a consequence. The flaw is in the flow, not in the fast fall: P read on different loop levels compared as
one number. It also hides real gains: countnegative x2 in if_ab (adopted 13:49), all 4 seeds refused a
BDC_LINK_DEPTHS route with P 11.8-14.1x "higher" (one outer trip of a 20 x 20 nest: ~395-445 ns / 20 = 20-22 ns per
inner trip vs it0's 31.7-34.3: HYPOTHESIS by the same arithmetic, not simulated), and atax x2 (memorder_cov s2, 43.8x).
Fix (not done, not filed): compare a new route on the BASE route's marker (eventgraph.py takes a marker name; with the
stride fallback), or on the bench's latency per call (the stack run already has BENCHRES); and/or let the auto marker
prefer an inner net with a stride-2..4 run over an outer net.

**Scan: every P comparison auto_size.sh has made (keep/scan_pjumps.sh, keep/out/scan_pjumps.txt).**
- Search acceptances in all farm results: 2215. P_new / P_base > 2.5 on 10, every one with a BDC_LINK_DEPTHS structure:
  edn_fir u4 (4: ffm_ab2 s1 s2 s4, v30 val_build_s2/79), countnegative x2 (4, if_ab), atax x2 (memorder_cov s2), fold64
  x2 (suite13t v14fc8, 4.7x, single loop). 1.5-2.5x: atax s1 s3 s4 only. Below 0.5: quadrec only (2.1-2.3x real gains
  the search predicted).
- Trim rounds: 7196; > 2x either way on 30 rounds in 25 tasks, all flows v10-v17: branchloop x2 (inner <-> outer loop,
  every round reverted) and image_resize x2 (per-row marker; one round KEPT, np_np_v14ab_patd/15: P 2033785 -> 57377, a
  marker change taken as a 35x gain). None in a v30 build.

**fofall (BDC_FORK_OUT_FASTFALL following BDC_LINK_FASTFALL; $SHARED/helpers/fofall).** It can trigger the same
failure exactly as ffm did: any netlist change moves the search's predicted gains and can tip a borderline step into a
structure whose route P is read on another loop. It cannot make a loop slower by this route; the A/B would show a
seed whose shipped route lost a search or trim gain. Where (scan of its changed inputs, keep/out/fofall_loops.tsv +
the P-jump scan):
- A level change needs two loops (nested or in sequence) whose request nets both reach 16+ equal intervals. Of the
  kernels fofall changes AT HEAD (census: 66 inputs, all without a memory port), single-loop: collatz, collatz64, ipow,
  sqrtsub, bit_count, brhash, countloop, horner, quadrec, varshift, xorshift, fold64, lfsrfind, crcu8, fibcall, usqrt,
  digitdiv, digitsum, sum3, modul64, prime, xbingcd, iterative_division, iterative_sqrt (P can change net or stride, not
  loop). Multi-loop: **branchloop** (nested whiles; x2, p8), **twoloops** (two in sequence; x2, u4, rw), **isprime**,
  **gcd**, **nested**, **nest3**, **factorial**, **expint** (suite-only / no table row except branchloop, twoloops).
- Their history over all farm results: 57 search comparisons (branchloop 9, twoloops 37, isprime 11), ratios 0.79-1.34,
  no level change; branchloop's trim rounds changed loop 2.0-2.8x in flows v10-v17 (reverted each time) and its v30
  search does not build (the graph fails eventgraph's CHECK on all 4 seeds). So at HEAD the exposure is branchloop
  (trim rounds) and, in principle, twoloops (if a structure ever makes one loop's trips alternate).
- The kernels where it has actually happened (square nests with memory: edn_fir u4, countnegative x2, atax x2) are
  memory functions: fofall leaves them unchanged at HEAD and changes them only together with ffm (census: u4v/u8v/x2v
  edn_fir SAME at HEAD, CHANGED at HEAD+ffm). On the refused edn_fir route a fork-out link's fall IS on the critical
  cycle (ulink_n36_folink, 1.18 ns per 2 trips at meas), so fofall + ffm would move exactly these search steps again.
- For fofall's judge: grep each arm task's auto logs for "search: ... P=a vs ... P=b" and "trim: ... P=a (before the
  round: b)" with a/b > 2 or < 0.5 (keep/scan_pjumps.sh's rule); such a seed's ratio is the marker, not the change.
