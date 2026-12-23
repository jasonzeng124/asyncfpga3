# T273 b3: where the 12 ns bench-period assumption still lives (tree /tmp/bot/t273/b3/rs, benchclk v1+v2 applied)

## Summary: class (C) gaps (the code hard-codes 12 ns on a path that can run where BENCH_P > 12000)
1. research/tools/ouredge/edge_task.sh:190 `int(d["latmin"]) * 12` (latsum). With OE_CORNER=smax (smax_ours.sh:24, tasks 1-148) the bench runs at BENCH_P, so lat_ship, lat_edge (:259/:266) and rows.tsv col 4 (:179) are understated by BENCH_P/12000. Downstream: board_vs_gls_suite.py:257 (smax_ns, also x12) and :268-271 (compares cycle counts taken at different periods).
2. research/tools/corner/fullstack_bands.sh:43/48/60/64 (gsplit with no GSPLIT_PERIOD, so 12000; `+FCLK_PS=12000` for the split run and for whole_dump.sh; `echo 12000 > dump_split.flag`). Reached at every arc = SLOW_MAX through p_corner.sh:18 `slowmax`, which runs from suite_one.sh:403 (SUITE_CORNERS="slowmax meas" is set in 287 requests) and from corner_routes.sh (corner_v10a/b). Those runs still have the benchclk defect: per REPORT.md:21 the bench misses 12 ns at SLOW_MAX on 12 of 14 routes. Nothing refuses them (the split and the run agree on 12000). Their BENCHRES lines feed corner_table.py:132 (--fit slopes) and corner_answers.py (the correctness check).
3. single_loop/gls.sh:31, unroll_collatz/gls.sh:33, twophase/gls.sh:32 `int(d["latmin"]) * 12`. With GLS_CORNER=max these run margin_gate.sh, then bench_gate.sh with COL=max (SLOW_MAX), so lat_call_sum_ns is understated.
4. research/tools/corner/whole_rejudge.sh:18 `F=${3:-12000}` (used at :29). Called without the third argument, it re-runs a slow point on the whole netlist at 12 ns. splitcorner.sh:76 passes 24000, which is not checked against BENCH_P. The row label at splitcorner.sh:86 still says "gsplit 12 ns" although the gsplit verdict now runs at BENCH_P.
5. Latent (no current caller at a slow corner, or the effect needs a draw with BENCH_P > 12000): gsplit/run_env.sh:15, board_lat_cmp.py:31, suite_table.py:241, board_vs_gls_suite.py:274, and margin_gate.sh:19 (TBATCH 60 us sized at 12 ns).
No gap inside bench_gate.sh: every second simulation uses the same PA array. gsplit takes every period-dependent value from GSPLIT_PERIOD, and the model measures its later half periods from the real clock.

Classes: A = takes the new period; B = hard-coded 12 ns, but only reached where the period is 12000; B? = hard-coded 12 ns at a corner that is not SLOW_MAX but that no bench_sta data covers (research/data/benchclk/sta/ holds only *_min, *_smax and two *_meas files; REPORT.md:23 bounds meas at 9.3 ns); C = gap; L = label/comment only.

## 1. bench_gate.sh (research/tools/eventgraph/)
| site | quoted line | class | how / why |
|---|---|---|---|
| bench_gate.sh:152 | `tph build_ps env PS_NO_RUN=1 "$G/ps/build_ps.sh" ...` | A | PS_NO_RUN=1: build_ps.sh exits at :69 before its own gsplit (:73). The only split is the one at :183 |
| bench_gate.sh:172 | `... bench_sta.py "$W/$CD" ... --period 12000 > bench_sta.txt` | A | 12000 is bench_sta's starting period. It prints period_ps = 12000 when every path meets it, else ceil(1.1 R) (bench_sta.py:241) |
| bench_gate.sh:176-178 | `BENCH_P=$(fvb period_ps)` ... `export GSPLIT_PERIOD=$BENCH_P` | A | the source of the period. :177 refuses (exit 3) if BENCH_P is missing or < 12000 |
| bench_gate.sh:183-186 | `grep -q "^interior timing (GSPLIT_PERIOD $BENCH_P)" netlist_split.v.split.txt` | A | refuses a split that was not checked at BENCH_P (gsplit.py:967 prints the line) |
| bench_gate.sh:211 | `[ "$BENCH_P" = 12000 ] \|\| ANN="$ANN \| bench period $BENCH_P ps (...)"` | A | annotation only. At smax the verdict line gets this suffix (gen and vvp alike: vline() passes $ANN) |
| bench_gate.sh:219 | `PA=(+FCLK_PS=$BENCH_P +MODE=1 ... ${GATE_PLUSARGS:-} ...)` | A | the one plusarg array |
| bench_gate.sh:356 / :368 | `gensim.sh run . "${PA[@]}" ${STOPA...}` / `vvp run_baked.vvp "${PA[@]}"` | A | the main run and the vvp fallback (the fallback image is compiled from the same netlist_split.v, :233) |
| bench_gate.sh:272 / :282 | shadow: `gensim.sh run . "${PA[@]}"` (unstopped rerun) / `vvp run_baked.vvp "${PA[@]}"` | A | the shadow's second simulations use the same PA |
| bench_gate.sh:314 / :319-320 | `vvp -n dump.vvp "${PA[@]}" +DUMP_FROM=...` / `PT=("${PA[@]/#+TEND=*/...}")` | A | trace window, vvp side and gen side, both derived from PA |
| bench_gate.sh:346-347 | GENSIM_SHADOW_NEG pick run `PT=("${PA[@]/#+TEND=*/...}")` | A | derived from PA |
| bench_gate.sh:222 | `TRPS=3000000; TRMAX=40000000` | A (n/a) | fixed 3 us window in ps, not counted in periods |
| bench_gate.sh:337-339 | SHID = md5(netlist_split.v, ..., GATE_PLUSARGS) | A | BENCH_P is not hashed directly, but netlist_split.v contains `gs_half = HALF` (gsplit.py:799), so the identity follows the period |
| bench_gate.sh:381-382 | `BADP=$(grep '^BENCHRES ' run.log \| grep -vc " fclk_ps=$BENCH_P " ...)` exit 3 | A | the pattern matches ps7_bench.v:424 / bench.c:339 (`fclk_ps=%d mode=`). Checks only the final run.log (on DIFFERS that is vvp's log, which used PA) |
| bench_gate.sh:6 | `... ps7_bench.v FIXED mode, +FCLK_PS=12000` (header) | L | the next line says "longer where the bench misses 12 ns" |
| GATE_PLUSARGS +FCLK_PS | ps7_bench.v:254 `if ($value$plusargs("FCLK_PS=%d", fclk_ps)) ;`, :293 `always #(fclk_ps / 2) fclk = ~fclk;`; rt.c:39 `// "+KEY=" prefix match, first one wins ($value$plusargs)` | A | +FCLK_PS=$BENCH_P comes first in PA, so a caller's +FCLK_PS in GATE_PLUSARGS would be silently ignored: the first match wins in both vvp (IEEE $value$plusargs) and gensim (rt.c:39). BADP would still pass. A +PSTEP would change fclk_ps after batch 0 (ps7_bench.v:375) and BADP refuses it. grep finds no caller that puts FCLK_PS or PSTEP in GATE_PLUSARGS (callers: edge_task.sh:167 +META_SEED, preload_gate.sh:13 +PRELOAD, bpcheck.sh:12 +BP_HOLD, gs_task.sh:390 +META_SEED) |

## 2. gsplit.py and the generator (cells/gls/ps/, research/data/speed/gen/)
| site | quoted line | class | how / why |
|---|---|---|---|
| gsplit.py:191 | `PERIOD = int(os.environ.get("GSPLIT_PERIOD", "12000"))` | A under bench_gate; default 12000 elsewhere | bench_gate exports it. Callers that do not: build_ps.sh:73, fullstack_dump.sh:41, fullstack_bands.sh:43, gs_task.sh:274, gs_task_keep.sh:182, dctl/farm/meas_dump.sh:25, dump_split_ab.sh:37, test_halfread.sh:31-32 (each classed below) |
| gsplit.py:290 | `hs, ss = a[0] - (ICK0 + thd), (PERIOD + ICK0 - tsu) - a[1]` | A | the interior timing check uses PERIOD |
| gsplit.py:314 | `HALF = PERIOD // 2` | A | used at :338 `return HALF`, :387 `a >= HALF` (half read), :441 `(HALF, HALF)` (edge read), :517 (half drive) |
| gsplit.py:481 / :545 | `lim = PERIOD - TSU` / `lim_s = PERIOD + ICK0 - TSU` | A | edge read / half drive |
| gsplit.py:43 | `TLATE_DEFAULT = 6000  # (unused since benchclk v2 ...)` | A (dead) | grep: no other use in the tree |
| gsplit.py:799 | `B.append("  time gs_tprev = 0, gs_half = %d;" % HALF)` | A | the first edge waits PERIOD/2 = BENCH_P/2 |
| gsplit.py:813 / :822 | `if (gs_tprev > 0) gs_half = ($time - gs_tprev) / 2;` / `#(gs_half)` | A | later halves are measured from the real CLK edges (ps7_bench.v:293), so they equal fclk_ps/2 |
| netparse.py:179-182, gen_sim.py:667, rt.c:1083/:799 | `gs_half = (\d+)` -> `#define GS_HALF0` -> `gs_half = GS_HALF0;` / `gs_half = (now - gs_tprev) / 2` | A | the generator copies the split's HALF into net_gen.c, which is part of gensim.sh's code key (gensim.sh:8), so a binary is never shared between periods (kw_task's GENSIM_CACHE serves both meas and smax) |
| build_ps.sh:73 | `python3 "$PS/gsplit.py" "$WORK" "$J" netlist_split.v $MON > gsplit.log` | B? | runs only without PS_NO_RUN (the run image is for the caller's own vvp). Only caller in the tree: signoff/ixrow/tools/vertex_gls.sh:30 (section 6) |
| gen_kwin_mon.py:13 | `none of the bench's own cycles (S_ISSUE, ..., the 12 ns round-up)` | L | the monitor (:64-74) is `always @(net)` + `$time`: no period in it. KWIN win = req rise -> done rise does not depend on the period. KWTAIL tail = done rise -> done fall (:70) includes the bench's ack synchroniser, so it grows with BENCH_P (measured, not assumed) |
| kwin_sum.py:55-57 | `fp = int(d["fclk_ps"]) if ... else 12000`; `lat = int(d["latmin"]) * fp // 1000` | A | fclk_ps comes from BENCHRES (always present: ps7_bench.v:424, bench.c:339). The 12000 fallback is unreachable on these benches |
| tb_ps.v:10-16, gls_cache.sh, gsplit_lib.py, gsplit_sdf.py | (+TEND only) | n/a | no period |

## 3. Callers of bench_gate.sh (period handled by bench_gate)
| site | quoted line | class | how / why |
|---|---|---|---|
| margin_gate.sh:17-19 | `[ "$C" = smax ] && export GLS_SDF_BAND=1.0 ...`; `GATE_TBATCH=${GATE_TBATCH:-60000} ... bench_gate.sh ... env` | A (period); C-minor (TBATCH) | the period comes from bench_gate. The 60 us default is sized at 12 ns (:7 `1678 host cycles at 12 ns, twice -- so 60 us there`): at smax the bench-bound part of a batch grows by BENCH_P/12000. Callers at smax set their own TBATCH (kw_task 1.2 ms, sosize kwin.sh 1.2 ms, edge_task TB from ship's own run); single_loop/unroll/twophase gls.sh at GLS_CORNER=max pass 60000 (collatz ~9 us per batch, so OK) |
| kw_task.sh:71 / :118 / :120 | `gate smax "$O/smax"` -> margin_gate.sh smax; `LS=$(fv lat_call_sum_ns "$E2/kwin.txt")` | A | lat_smax_ns = kwin_sum.py's sum of latmin x fclk_ps |
| kw_task.sh:78 / :92 / :147 | meas through margin_gate.sh (1' / 1'' paths); route_ctl.sh meas | A | BENCH_P = 12000 at meas (REPORT.md:23) |
| kw_task.sh:28 | `(bench-inclusive, latmin x 12) verdict_meas ...` | L | the meas column |
| edge_task.sh:167 / :234 | `margin_gate.sh ... "$OCOR"`; `print(max(30000, 8 * max(dt) // 1000) ...)` | A | the verdict comes from bench_gate. TB comes from ship's own BENCHRES t= at the same period |
| **edge_task.sh:190** (latsum, used at :179, :259, :266) | `per[int(d["batch"])] = int(d["latmin"]) * 12` | **C** at OE_CORNER=smax (:48; smax_ours.sh:24) | lat_ship / lat_edge / rows.tsv lat use 12 ns cycles while the bench ran at BENCH_P (14-16 ns on 12/14 routes, REPORT.md:21; s1 4248 vs 5895 ns, REPORT.md:55). The ratio is unaffected only if ship and the edge rung share a BENCH_P (trims change only LUT INITs, so they likely do; not checked). B at meas |
| edge_task.sh:31 / :183 | `lat_call_sum_ns: per call latmin x 12 ns` | L | same as above |
| ke_rule.sh:23-24, corner_audit.py:177 | `BENCHCAP_PS = int(os.environ.get("CA_BENCHCAP_PS", "19000"))` (= 2 x 10 ns - 1 ns) | B (conservative) | assumes a 10 ns clock, faster than any BENCH_P, so a longer bench period only adds margin |
| **single_loop/gls.sh:31** (corner :21) | `per[int(d["batch"])] = int(d["latmin"]) * 12` | **C** at GLS_CORNER=max (:10); B at meas | margin_gate.sh `max`, so bench_gate COL=max (SLOW_MAX); lat_call_sum_ns understated. vec_slope.py (:23) is A |
| **unroll_collatz/gls.sh:33** (corner :23) | same | **C** at GLS_CORNER=max (:12) | same |
| **twophase/gls.sh:32** (corner :22) | same | **C** at GLS_CORNER=max (:9) | same (also min/worst) |
| suite_one.sh:232 / :356 | draw:K via bench_gate; `int(d["latmin"]) * int(d.get("fclk_ps", 12000)) // 1000` | A | per draw, its own fclk_ps |
| suite_one.sh:13 | `latency per call (BENCHRES, host cycles of 12 ns)` | L | |
| route_ctl.sh:56-58, :104-106 | margin_gate / bench_gate / bench_gate_mNN; rejudge with the verdict code | A | the verdict code has no period |
| bench_gate_m36.sh:34, _m36s.sh:33, _m50.sh:56, dieshift.sh:30, splitcorner.sh:65, trim_shrink.sh:41, suite/rejudge.sh:43, eval_task.sh:56, preload_gate.sh:13, ds_ab.sh:105, sosize scripts (gls/inj/plain/vtx/kwin.sh), selfork gls_corners.sh:29, cand3b/cand4b/draws2 requests | `bench_gate.sh ... env/draw/max/min` | A | they keep only the verdict line (first field or tail -1) |
| preload_gate.sh:13 | `GATE_TBATCH=${GATE_TBATCH:-120000}` (:6 `xor19's rounds = 1000 batch takes ~40 us`) | A (TBATCH OK) | 3x headroom at 12 ns |

## 4. Corner and rejudge tools (research/tools/corner/)
| site | quoted line | class | how / why |
|---|---|---|---|
| **whole_rejudge.sh:18 / :29** | `F=${3:-12000}` ... `vvp run_whole.vvp +FCLK_PS=$F +MODE=1 ...` | **C** (default) | a whole-netlist (netlist_baked.v) rejudge of a slow (x 1.0) point at 12 ns repeats the defect benchclk fixed. Only caller: splitcorner.sh:76 with 24000. No run.log fclk_ps or BENCH_P check |
| splitcorner.sh:76 | `whole_rejudge.sh "$W/$NM" "$R/$V" 24000` | C-minor | 24 ns >= the 14-16 ns needed (REPORT.md:21), but this is not checked against the point's bench_sta.txt / BENCH_P |
| **splitcorner.sh:86** | `v="$wv \| whole netlist, 24 ns; gsplit 12 ns: $(echo "$v" \| cut -c1-60)"` | **C (label)** | the gsplit verdict now runs at BENCH_P (e.g. 15 ns at the slow point), not 12 ns. The rationale at :68-72 / whole_rejudge.sh:4-9 ("gsplit's clocked harness misses its own 12 ns") is what benchclk addressed |
| **fullstack_bands.sh:43** | `python3 "$G/ps/gsplit.py" "$W" ... netlist_split.v keep.v > gsplit.log` | **C** at p_corner slowmax | no GSPLIT_PERIOD, so a 12000 split at SLOW_MAX |
| **fullstack_bands.sh:48** | `+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE="$VEC" ...` | **C** | the split run at 12 ns at SLOW_MAX: no bench_sta, no BADP |
| **fullstack_bands.sh:60 / :64** | whole_dump.sh `+FCLK_PS=12000`; `echo 12000 > dump_split.flag` | **C** | the whole-netlist redump also runs at 12 ns. The flag matches the run (eventgraph.py:100/:207 `if split and P % split == 0`), so the period logic is consistent but the bench is mis-timed |
| p_corner.sh:18 / :29 / :45 | `slowmax) B=1; CELL=CARRY4=1,...; CH=1;;` -> `DUMP_BAND=$B ... fullstack_bands.sh`; `grep BENCHRES "$W/run.log" ... >> p.txt` | path to C | callers: suite_one.sh:403 (SUITE_CORNERS="slowmax meas": 287 requests), corner_routes.sh:50 (corner_v10a.sh:23 `worst slowmax meas`). At `worst`: B?; at `meas` (FF/RAMB at 0.2305): B |
| corner_table.py:132 | `lat[...] = int(d["latmin"]) * int(d.get("fclk_ps", 12000)) / 1000.0` | A (reads fclk_ps), but its input is C | the slowmax slope fit uses BENCHRES from fullstack_bands at 12 ns |
| corner_table.py:96 | `if "worst" in d and ... int(d["worst"]) % 12000 == 0:` | B? | the worst column comes from fullstack_bands at a fixed 12000, so the test matches the run. It must follow if fullstack_bands ever uses BENCH_P |
| corner_answers.py:3-9, :88 | judges the p_corner slowmax / meas BENCHRES answers | path to C | at slowmax the answers come from a bench mis-timed at 12 ns (REPORT.md:28-31: xorshift s2 st[], test_memory_12 runs_done can flip) |
| measband.sh:46 | `GATE_TBATCH=... margin_gate.sh ... meas` | A | meas |

## 5. Event-graph dumps and other own-run scripts (their own gsplit / +FCLK_PS)
| site | quoted line | class | how / why |
|---|---|---|---|
| fullstack_dump.sh:41 / :46 / :58 / :62 | gsplit with no GSPLIT_PERIOD; `+FCLK_PS=12000 ...`; whole_dump `+FCLK_PS=12000`; `echo 12000 > dump_split.flag` | B? (worst band, :22) / B (DUMP_FIELD=min: eval_task.sh:61/:67; FAST_MIN setup is always met) | the corner is `worst` (LUT 0.288, CARRY/F7/FF/RAMB 1.0) or min. DUMP_FIELD=max (:24-25) would be C; grep finds no caller that sets it. Callers: lane2_run.sh:14, lane.sh:28, eval_task.sh:71, storage_pass.sh:18, alltable/run_default.sh:24, dumpval.sh:41 |
| suite_one.sh:180 -> suite_table.py:198/:201/:202 | `lat=$(grep BENCHRES "$RD/run.log" ... latmax ...)` -> `int(r["lat_max_cyc"]) * 12` | B? | $RD/run.log is lane2's fullstack_dump run (lane2_run.sh:10/:14) at a fixed 12000, so x12 matches it |
| eval_task.sh:26 -> farm_pair.py:40 | `grep -o 'latmin=[0-9]*' "$RUNS/r/$N/run.log"` -> `(a[t][0] - b[t][0]) * 12.0 / IT` | B? | same lane2 run |
| itercost/lengthen.sh:31 | `vvp run.vvp +FCLK_PS=12000 +MODE=1 ...` | B? | whole netlist from an itercost WORK (worst) |
| gsplit/dump_split_ab.sh:37 / :40 | gsplit default; `vvp run.vvp +FCLK_PS=12000 ...` | B? | the fullstack_dump A/B at worst; split and run agree |
| **gsplit/run_env.sh:15** | `vvp -v run_baked.vvp +FCLK_PS=12000 +MODE=1 ...` | C-latent | the header (:2-3) says it runs "bench_gate.sh's vvp line", which is now +FCLK_PS=$BENCH_P. On a bench_gate env from smax it re-runs a netlist_split.v checked at BENCH_P at 12 ns. No caller in the tree |
| research/data/gls_halfread/test_halfread.sh:31-32 / :48 | gsplit (default 12000); `+FCLK_PS=12000` on twoloops s1 x8 SLOW_MAX | test, 12 ns by design | split and run agree. It tests the half read at the pre-benchclk period (the patch keeps it so, :20-23) |
| auto/pmark.py:102 | `sum(int(d["latmin"]) * int(d["fclk_ps"]) for d in rows)` | A | input is the lane2 stack at 12000 |

## 6. Farm task bodies and judges under research/data/** and research/cluster/requests/
| site | quoted line | class | how / why |
|---|---|---|---|
| gs_task.sh:265-274 | `export GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 ...` then `python3 "$PS/gsplit.py" ... netlist_split.v $KM` | B (meas only) | the band is hard-wired to meas and there is no GSPLIT_PERIOD, so a 12000 split. bench_sta is never run here: "12000 at meas" rests on REPORT.md:23 (7.7 / 8.1 ns, bound 9.3 ns), not on a check |
| gs_task.sh:343 (used :348, :366, :610, :620) | `echo "+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$VEC ..."` | B (meas) | comment :16 "bench_gate.sh's plusargs (+FCLK_PS=12000 ...)" is true only while BENCH_P(meas) = 12000. GS_LADDER's fresh vvp (:390) is margin_gate meas (A) and is compared byte for byte, so it would show DIFFERS if meas ever needed more |
| gs_task.sh:188 | `print(max(30000, 8 * max(dt) // 1000) ...)` | B | ship TB from the meas reference |
| gs_task.sh:371 | `kwin_sum.py "$X/run.log" ...` | A | |
| gs_task_keep.sh:178-182 / :230 | meas band; gsplit default; `echo "+FCLK_PS=12000 ..."` | B (meas) | same as gs_task.sh. :302 margin_gate meas (A) |
| edge_from.py:45 (gs_task.sh:567/:577, gs_task_keep.sh:313) | `per[int(d["batch"])] = int(d["latmin"]) * 12` | B | replays edge_task latsum on gs_task's meas runs |
| stage6/ stage7_dport vvpfull.sh:23 | `ARGS="+FCLK_PS=12000 ..."` | B | re-runs of gs_task_keep's meas runs |
| kwin/kw_task.sh (step 1 via gs_task.sh :47) | see gs_task.sh | B (meas) | step 2 smax: A (section 3) |
| kwin/cpl/shipref.sh:66 / :77 | margin_gate meas; `per[...] = int(d["latmin"]) * 12` | B | meas only |
| kwin/table_kw.py:10 / :120 | `the bench-inclusive figure ... (lat_*_ns, latmin x 12 ns ...)` | L (stale) | the value lat_smax_ns is now latmin x fclk_ps (kw_task -> kwin_sum); the label still says x 12 ns |
| dctl/farm/meas_dump.sh:25 / :37 | gsplit default; `vvp run.vvp +FCLK_PS=12000 ...` (meas band :14) | B | meas |
| dctl/farm/judge.py:15 | `... latsum %d ns ...` % `lat * 12` | B | input is meas_dump's run.log (ds_ab.sh:95). ds_ab.sh:105 bench_gate min/max keeps only the verdict word (A) |
| dctl/meas_dump.sh, prefetch/tools/meas_dump.sh | same as dctl/farm/meas_dump.sh | B | meas |
| signoff/ixrow/tools/vertex_gls.sh:30 / :34 | build_ps.sh (gsplit default, :73); `vvp run_baked.vvp +FCLK_PS=12000 ...` | B? | vertices v1/v2 (:5-6): rest <= 0.31, FF 0.637, CARRY4 0.48 at most. Not SLOW_MAX; bench_sta never run there |
| speed/gen/suite/dyn/dg_task.sh:247 | `gargs() { echo "+FCLK_PS=$1 ..."` | B | Dynamatic host (bench_dyn.c): FCLK is the sweep variable, bench_sta does not apply |
| speed/gen/flow/scripts/bench_gate_negctl.sh:115, bench_gate_vvp_timed.sh:92, held/switch/switch/scripts/ (same two) | frozen pre-patch copies of bench_gate.sh (`+FCLK_PS=12000`, any COL incl. max) | C-latent (stale copies) | historical negative-control and timing copies. Not on any current path, but they would mis-time the bench at max |
| cluster/requests/smax_ours.sh:24 | `export OE_CORNER=smax` | -> C | edge_task.sh:190 (pins checkout $CM plus git apply, :31) |
| cluster/requests/*.sh (287) | `SUITE_CORNERS="slowmax meas"` | -> C | suite_one.sh:403 -> p_corner slowmax -> fullstack_bands |
| cluster/requests/corner_v10a.sh:23 (also v10b) | `corner_routes.sh ... worst slowmax meas` | -> C | p_corner slowmax |
| cluster/requests/sc_*.sh, bp_*.sh | splitcorner.sh / bpcheck.sh | -> C (label, whole 24 ns) | section 4 |
| cluster/requests/kwin_ship*.sh, kw_body.sh:27 | kw_task.sh | A (smax) / B (meas) | |
| cluster/requests/fxf4l.sh:6 | `grep -o 'latmin=[0-9]*' ... >> summary.txt` | B | cycles only, a fifteen run |
| cluster/requests/selneg2.sh:31, selneg3.sh:30 | `for P in 6000 12000; do` | n/a | injection size in ps, not the period |

## 7. Consumers of latency columns (tables)
| site | quoted line | class | how / why |
|---|---|---|---|
| **board_vs_gls_suite.py:257** (smax) | `es_ = sum(v[0] * 12 for v in e["calls"].values())` | **C** for cor == "smax" (:190 `smax_ours` tasks) | smax latmin cycles x 12 although that bench ran at BENCH_P. B for meas |
| board_vs_gls_suite.py:268-271 | `sl = [i for i in b if b[i][0] > e["calls"][i][0]]` -> `calls-slower-than-smax` | C | compares board cycles (12 ns) with smax cycles (BENCH_P) |
| board_vs_gls_suite.py:106 / :274-275 | `BENCH_FIXED_NS = 36`; `(bs - 36 n) / (d0 - 36 n)` | C-latent | 36 ns = 3 cycles x 12 ns. d0 (draws lat_call_sum_ns) is now x fclk_ps, so wrong for any draw with BENCH_P > 12000 (meas k-only :264-265: B) |
| board_vs_gls_suite.py:64 / :224 / :267 | board `int(d["latmin"]) * 12`; meas `* 12` | B | board runs at 83.33 MHz; meas GLS at 12000 |
| board_lat_cmp.py:31 | `sa, sb = sum(a[k][2] for k in both) * 12, sum(b[k][2] for k in both) * 12` | C-latent | doc :2-3 accepts "the GLS gate's BENCHRES files" but ignores fclk_ps. B for board logs |
| suite_table.py:100 / :241 | `fclk = int(d.get("fclk_ps", 12000))` (last draw line read) / `if P is not None and P % (fclk or 12000) == 0:` | C-latent | P comes from lane2's dump at a fixed 12000 (suite_one.sh:170). fclk comes from the draws' BENCHRES (route_lat :93-104). If a draw ran at BENCH_P > 12000, the host-clock-marker test uses the wrong period. The per-draw lat (:101) is A |
| suite_table.py:21 / :246 / :318 | `156000 ps = 13 x 12 ns`; `12 ns quantisation`; `quantised to its clock (12 ns;` | L | |
| static_table.py:7 / :64, mk_static.sh:18 | `--ours-label ... (lat_ship: latmin x 12 ns)` | L (B at meas; stale under --corner smax, :20) | with ours_smax.tsv the value comes from edge_task latsum (C upstream) |
| headline38/table38.py:6-19 / :34 | `3 host cycles (36 ns)`; `--offset-ns default=36.0` | B | the inputs are meas edges |
| kwin/kwfield.py:8, ouredge/collect.py:4, fifteen/farm_pair.py:3-4 | docs: `latmin x 12 ns`, `host cycles of 12 ns` | L | |
| lat_ratio.py:20 / :26, vec_slope.py:47, p_vs_slope.py:30, research/data/benchclk/check_lat.py:31/:38/:40 | `int(d.get("fclk_ps", fclk))`; `--fclk-ps default 12000 (only for lines without fclk_ps)`; `p, lo, hi = int(d["fclk_ps"]), ...`, `8 * p` | A | fclk_ps per line, and check_lat's "8 bench periods" scales with p |

## 8. Different benches or hosts that bench_sta does not touch (B)
| site | quoted line | why B |
|---|---|---|
| suite/rtl_bench.sh:86 | `vvp -n rtl.vvp +FCLK_PS=12000 ...` | RTL, no SDF (:9 "Functional only") |
| fid/bram/memport_gate.sh:27, ps7_memport.v:220, gen_ps7_memport.py:34 | `vvp run_baked.vvp +FCLK_PS=12000 ...`; `fclk_ps = 12000;` | ps7_memport host, not gen_bench / ps7_bench |
| ckpt/test_ckpt.sh:44, dyn38/sweep38.sh:75/:84, vvp38.sh:25, build38.sh:45, host38.py:22, dynsil/* , unroll_collatz/dyn_vecset.sh:21 | `+FCLK_PS="$p"` / `=10000` | Dynamatic host38/dynsil: FCLK is the kernel clock under test |
| loop_cost_judge.py:38, xorshift_bench_judge.py:42, cells/hw/*.sh/.tcl, board_suite.sh:9 | `mhz = 83.333` | silicon at 83.33 MHz (CLK_CTRL), not the GLS |
| aug_cost_fit.py / aug_rerun_judge.py | cycles from logs they are given | historical August board fits, not reached by bench_gate |
