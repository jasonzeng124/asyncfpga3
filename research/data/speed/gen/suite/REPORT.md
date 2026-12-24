# gen_suite helper -- REPORT: our side of the generated-simulator campaign (owner's bar, PROGRAM 2026-12-21 21:20 / 22:37)

Prepared 2026-12-21 20:3x - 2026-12-22 02:12 UTC by a first helper (stopped with its main session) and from 02:15 UTC by a
second. Nothing was committed or filed. Everything is under $WD = $SHARED/helpers/gen_suite: the worktree $WD/wt4
(detached at 7df5a771a7 = generator stage 4 f0fcbd8070 + one unrelated commit) holds the final body, routes and refs;
$WD/wt (e4b2ad8af0, stage 3) ran the earlier local checks; $WD/keep/ has the deliverables with MANIFEST.txt.

## STATE
(updated 05:14 UTC) Finished; nothing of mine is running. Final round at 9ec2733f40 (section above): mkroutes.py rerun (0
routes move), the farm-like task (gensuite_a.sh task 86, dot2 s4) SAME in 772 s, requests regenerated with LOCAL CHECK /
PREDICTION / time for 9ec2733f40, gensuite_x.sh added (not to be filed). Requests: keep/requests/gensuite_{a,b,c,v,x}.sh
(= /tmp/bot/runs/gen_suite/wt9/research/data/speed/gen/suite/requests_NOT_FILED/). New repo files in keep/suite/:
routes_x.tsv, gen_sha256.txt, tools/{mkreq.py,reqnotes9.py,reqnotes9_filled.py,finalize9.sh,run_farm9.sh},
local/farm9_dot2_s4/. Local outputs: $WD/local/<name>/ (farm-like task: $WD/local/farm9_dot2_s4/out/, wall.txt; its RUNS
/tmp/bot/runs/gen_suite/farm9_runs/gs/). Worktrees: /tmp/bot/runs/gen_suite/{wt9,farm9} (9ec2733f40; remove with
`git -C /tmp/bot/repo worktree remove --force` when done).

## Finalization at 9ec2733f40 (research agent 04:5x: stage 5 + 5b + gen_prim's combined fixes)
Worktrees: /tmp/bot/runs/gen_suite/wt9 (9ec2733f40 + this round's untracked files: requests_NOT_FILED/gensuite_{a,b,c,v,x}.sh,
routes_x.tsv, gen_sha256.txt) and /tmp/bot/runs/gen_suite/farm9 (9ec2733f40 + build/frontend from cloud/fixtures/frontend +
gensim.sh applied by the task itself). $WD/wt and $WD/wt4 were removed by someone else after keep/ was committed (c985a87970).

1. **mkroutes.py against 9ec2733f40's census.tsv: 0 routes move from held to filed.** Output (mr9/routes.tsv) = the committed
   routes.tsv row for row except the order of R rows; the 233 refs differ only in their first line (the claude/cluster commit
   they were read at), bodies identical. census.tsv's new column with_gen_s5, OUR side: 139 OK, 28 REFUSED RAMB18 PORTB=1
   (bd_mem2p: fill, iir, image_resize, mul_example, share_test_2, vector_rescale, video_filter; stage 5 models port B but only
   behind the opt-in GENSIM_PORTB=1, checked on the harness and fill x2 s1 only), 8 REFUSED DSP48E1 BCASC=1 (gather, memsum
   x2 s1-s4: B_INPUT=CASCADE). Stage 5's registered DSP / B-cascade coverage moved Dynamatic routes (171 OK, 4 refused), not
   ours. So: a 89, b 10, c 38, v 60 filed; R 36 held; 2 MISSING in the headline (quadrec s4 u8, digitsum s1 x2).
   Still NO-CHECK inside the filed parts, and why:
   - 43 routes (a 27, b 1, c 6, v 9; routes_x.tsv) have a reference run with an x output (bench_gate's "ValueError: invalid
     literal for int() with base 16: 'X'"); the generator at 9ec2733f40 still refuses such a run at run time (bench.c:251,
     "bs[1] is x: the DONE/HANG string merge is not covered", exit 4), so their edge cannot be replayed (other runs compared);
   - validation routes with a DSP48E1 configuration the generator refuses (census.tsv does not cover validation): unknown
     until the farm runs them;
   - any route whose rebuild fails (a local prjxray-db lock timeout did it once: rerun such a task once before reading it).
2. **Farm-like task**: gensuite_a.sh task 86 = dot2 s4 x2 (2 RAMB18 on port A + a DSP48E1 multiply), run by
   /tmp/bot/runs/gen_suite/run_farm9.sh exactly as the farm would: a fresh worktree at 9ec2733f40 whose only addition was
   build/frontend filled from cloud/fixtures/frontend (the farm's README: "build/frontend is already filled from
   cloud/fixtures/frontend"; no other build/frontend), cwd its root, TASK=86 JOBS=2 OUT RUNS SHARED set, TMPDIR on /tmp,
   the committed request body. **SAME**, **772 s wall** (04:57:27-05:10:19), 1446 CPU s: rebuild 1010 (sdf = spec's),
   mkrung 90, env 187, gensim.sh gen 2 + gcc -O1 103 (3 structures, one gcc each), runs 13, fresh vvp trace windows 41.
   5/5 runs (verdict + benchres md5), edge ke / ke1 same, traces 2/2 IDENTICAL on every net (10029 nets; 130814 / 129541
   changes = stage 4's -faithful counts). result.txt: gen=9ec2733f40 gen_mode=faithful gen_md5=184db0e5
   gen_path=gensim.sh opt=-O1; gensim_apply.txt: applied (patch sha256 57127930d91196d0). Its farm edge task ran 930 s
   elapsed, 1068 CPU s (566 of it vvp): this task took 0.83x the wall and 1.35x the CPU (the rebuild is 70 % of it).
   Outputs: $WD/local/farm9_dot2_s4/ (out/ = what the farm would send back; wall.txt), keep/suite/local/farm9_dot2_s4/.
3. **Requests** (keep/requests/ = wt9's requests_NOT_FILED/): gensuite_a.sh (89, 16G, time 600: 0.83 x the 236 min of its longest same-kind task (fold64 s2 x4), x3), b (10, 32G, 720), c (38,
   32G, 720), v (60, 16G, 720), all cores=2; LOCAL CHECK names 9ec2733f40, the farm-like task and the full sha256 of
   gen_sim.py, netparse.py, ext.py, rt.c, rt_ext.c, bench.c, bench_dyn.c and gensim_flow_ours.patch (also in
   suite/gen_sha256.txt); PREDICTION per part (SAME except the x routes; DIFFERS none). Body unchanged since c985a87970
   (gs_task.sh identical); the header text now says gensim.sh -O1 and the every-net trace of the faithful default.
4. **gensuite_x.sh** (NOT to be filed until the generator covers the x merge): 43 tasks = routes_x.tsv (the route's part, task,
   kernel, seed, form and the reference's x-output runs); each runs exactly as its own part (part v's prelude, part c's
   GS_LADDER=1), cores=2 mem=32G time=720. Lookups checked for tasks 1 (a 4 fir s3), 28 (b 5 iterative_sqrt s2 u8), 30
   (c 14 digitdiv s1, GS_LADDER=1), 36 (v 8 ns_search s1) and 44 (NO-CHECK no-route).

## What is ready to file
- Requests research/cluster/requests/gensuite_{a,b,c,v}.sh (keep/requests/), one template (work/mkreq.py): a = 89
  x2/x4/p8 routes with farm per-run references (16G, time 600), b = 10 x8 farm edges (32G, 720), c = 38 routes whose
  edge kept only rows.tsv (GS_LADDER=1: rungs remade by ke_iter.sh / ladder.py, verdict lines only + a fresh vvp judge
  of ship; 32G, 720), v = 60 validation routes (vedge.sh's fixture prelude; 16G, 720). cores=2 each (as the reference
  edge requests). TC npnr_a18 (8eb763d9512916cd) as every reference edge; toolchain.sh first.
- Body research/data/speed/gen/suite/gs_task.sh (header = the spec of each step), with mkref.py (a reference per edge
  task: result line, rows, each judged rung's trims + fasm md5, every judged run's verdict / benchres md5), mkroutes.py
  (routes.tsv: parts a / b / c / v, R = refused per research/data/speed/gen/census.tsv -- 36 routes held back, B / - /
  V listed), edge_from.py (edge_task.sh's search replayed on the generator's verdicts), zz_dump2.v (vvp side of a
  trace window). 233 refs, 1.9 MB text. The generator is the checkout's (the filing head), not a copy.
- Generator version (research agent 03:5x: gen_prim's combined patch lands ~05:00, faithful default): the body runs
  research/data/speed/gen/ of the checkout it runs from and records gen= (commit), gen_mode= (collapse / faithful, read
  from rt.c's `static int faithful`) and gen_md5= (gen_sim.py + the C runtime) in result.txt and log.txt. Its trace
  step follows the mode: collapse default -> the run's binary on n nets (ONLY_N=1) plus a -faithful run on every net;
  faithful default -> the run's binary on every net (one run). Nothing else depends on the mode. The requests' LOCAL
  CHECK says which generator each local check ran; PREDICTION is for the patched generator (a DIFFERS at a same-ps
  RAMB18 CLK/EN or FF tie on the unpatched one is gen_prim's bugs 1-3). If census.tsv changes (gen_s5: registered DSP,
  PORTB, BCASC), rerun mkroutes.py and mkreq.py before filing: part R and the array sizes come from it.
- Generator path (research agent 04:2x: gen_flow's patches committed unapplied at research/data/speed/gen/flow/): I took
  the "apply in the task's private tree" option, for gensim.sh only. Each request does `git apply
  --include=research/tools/eventgraph/gensim.sh research/data/speed/gen/flow/gensim_flow_ours.patch` in its own
  checkout when gensim.sh is absent (gensim_apply.txt says what happened), and gs_task.sh then builds each rung with
  `gensim.sh build WORK netlist_split.v $O/bin` (gen_sim.py code; gcc once per structure hash + code key; GENSIM-REFUSED
  exit 3 -> that rung NO-CHECK) and runs the binary it names with `-d delays.bin` + bench_gate's plusargs, which is what
  `gensim.sh run` execs. gcc level GS_OPT, default now -O1 (the switch's decision). result.txt: gen_path=gensim.sh|own,
  opt=. Without gensim.sh (patch missing or not applying) the body uses its own identical recipe (gen_path=own). NOT
  applied: the rest of the patch (bench_gate.sh / edge_task.sh / suite_one.sh / trim_shrink.sh calling gensim.sh), so
  the campaign checks the generator's build + run as gensim.sh does them, not the patched bench_gate.sh's environment
  around them (its GENSIM_BENCH_SRC / TB_SRC path strings, runt_mon.v): those are gen_flow's own byte compares.
- What a task compares, per route: SDF md5 of the rebuild = the spec's; exp.txt md5 = the reference's; every rung's
  fasm md5 = the reference's; every judged (rung, META) run: verdict (bench_gate.sh's own code, last line of stdout +
  stderr as edge_task.sh keeps it) and benchres (BENCHRES / MEMPORT / RUNT + "RAMB18 lines: N") by md5; the edge
  (status, edge, first_fail, lat_ship, lat_edge, ratio, cyc_ship, cyc_edge) replayed; net traces, fresh vvp vs the
  binary, 3 us on ship and on the first failing rung, in two modes (below). SAME needs all of it and nothing unchecked.
- gcc on the farm: /usr/bin/gcc "gcc (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0" (origin/claude/cluster
  results/np_np_probe_walkc/1/summary.txt), the bot node's version; oracle_mem.sh already compiles C there. The
  generated code needs libc (ucontext) and libm; the body says NO-CHECK reason=no-gcc if gcc is missing.

## Local checks (bot node, load 80-100 on 16 CPUs, J=1)
| route | generator | status | what |
|---|---|---|---|
| test_memory_12 s4 x2 (validation, part v) | stage 3 (e4b2ad8af0) | **SAME** | 5/5 runs (verdict+benchres md5), edge ke/ke1 same, traces 2/2 IDENTICAL (ship, ke1: 819 n nets / 4118-4305 changes; -faithful 3908 nets / 52577-53133 changes); wall 1315 s, 1143 CPU s |
| lfsrfind s1 x2 + GS_NEG=1 (negative control) | stage 3 | **DIFFERS** | +1 ps on ICBUF #2132 (-> w9997, 441 -> 442 ps) in ship's table: 8/9 runs still SAME (the bench cannot see 1 ps), n-net trace IDENTICAL, -faithful trace DIFFERENT (w9997 at 862 vs 861 ps) -> DIFFERS |
| lfsrfind s1 x2 | stage 3 (body before the 02:58 fix) | (NO-CHECK) | 8/9 runs SAME; d4_m0 refused at run time ("bs[1] is x: the DONE/HANG string merge is not covered"); the traces then failed on a comparison bug (fixed); manual after the fix: ship 0-3 us IDENTICAL in both modes (1560 n nets / 4188 changes; 9534 nets / 95729 changes) |
| mul_example s1 x2 | stage 3 | NO-CHECK | refused at generate time: "RAMB18 c_000020: PORTB = 1 (the write-only port B) is not covered" |
| test_memory_12 s4 x2 (validation, part v) | **stage 4** (7df5a771a7) | **SAME** | as on stage 3: 5/5 runs, edge, traces 2/2 IDENTICAL in both modes; wall 1580 s, 1287 CPU s (rebuild 816) |
| lfsrfind s1 x2 | **stage 4** | NO-CHECK | 8/9 runs SAME; d4_m0 refused at run time (x in the DONE/HANG merge), so edge_same=incomplete (needs d4 META 0); ship trace IDENTICAL (1560 n nets / 4188 changes; -faithful 9534 nets / 95729 changes); d4 not traced; wall 1647 s, 1105 CPU s without the rebuild (gcc 485 for 7 rungs) |
| dot2 s4 x2 (part a) | **stage 4** | **SAME** | 5/5 runs (verdict + benchres md5), edge ke / ke1 same, traces 2/2 IDENTICAL (1463 n nets / 5795-6336 changes; -faithful 10029 nets / 129541-130814 changes); 2 RAMB18 (port A) and a DSP48E1 multiply; wall 1978 s, 1735 CPU s (rebuild 1154, 3 x gcc 234, 5 runs 13, traces 44) against the farm edge task's 1508 (vvp 566 of it) |
| branchloop s4 p8 (part c, GS_LADDER=1) | **stage 4** | **SAME** | 9/9 runs (8 on the verdict line, as part c compares; ship in full against a fresh vvp judge: same), the 6 rungs (ship ke1 ke d1 d2 d3) remade by ke_iter.sh / ladder.py with rows.tsv's fasm md5s, edge d2 / first_fail d3 / ratio 0.8541 same, traces 2/2 IDENTICAL (ship, d3: 1785 n nets / 3908-3909 changes; -faithful 15263 nets / 90095-90841 changes); the reference kept no exp.txt (expected values not compared). Wall ~3610 s, 3619 CPU s (rebuild 2007, ke_iter 483, env 400, gcc 386 for 6 rungs at -O2, mkrung 184, vvp ship judge 85, trace vvp 64, runs 4); body before the gensim.sh change (own recipe, collapse default) |
| test_memory_12 s4 x2 (part v) | **stage 4 + gen_prim fix_vvp_functor_order + fix_collapse_default_off** (faithful default, gen_md5 fc0f9d57) + gen_flow's gensim.sh, gcc -O1 (worktree /tmp/bot/tmp/gen_suite/wt5) | **SAME** | tm12_s4h (gensim.sh build, gcc -O1, tm12_s4g's rebuild reused: sdf 1c4534f4): 5/5 runs (verdict + benchres md5), edge ke / ke1 same (ratio 1.0000), traces 2/2 IDENTICAL on every net in the default (faithful) run: 3908 nets, 52577 / 53133 changes = stage 3/4's -faithful counts; 343 CPU s without the rebuild (mkrung 72, env 152, gcc 100 for 3 rungs = ~33 s each, runs 1, trace vvp 17) against tm12_s4b's 471 at -O2 |
| (first try, tm12_s4f) | same | NO-CHECK | REBUILD-FAILED: sizer round 1 died on a prjxray-db lock timeout (local), sdf 043a1f3d not 1c4534f4: the gate worked; rerun as tm12_s4g, which rebuilt OK (sdf 1c4534f4, 04:22) and was then killed by me at 04:29 (I had overwritten its running script in place while adding the gensim.sh path); its rebuild is reused by tm12_s4h |

## Cost (core-hours; work/cost3.py on each reference edge task's phase profile, gcc 70 s per rung and traces measured)
| part | routes | rungs / runs | reference edge tasks | of it vvp (sim + iverilog) | gs_task.sh model (lo-hi) | longest task, model |
|---|---|---|---|---|---|---|
| a | 89 | 529 / 715 | 161.8 | 63.5 | 53-130 | 195 min (fold64 s2 x4) |
| b | 10 | 67 / 92 | 87.7 | 40.1 | 15-58 | 353 min (varshift s3 x8) |
| c | 38 (2 with a profile) | - | 10.2 (the 2) | 4.7 (the 2) | ~35-140 (rough: x8 like b, p8 like a, + a vvp ship judge, x8 up to ~2.2 core-h) | unknown (x8: hours) |
| v | 60 | 428 / 581 | 197.2 | 149.0 | 65-98 | 257 min (ns_search s3 x2) |
| all | 197 | | ~460 + c | ~257 + c | **~170-430** | |

- lo / hi: the knife-edge rule's share of the profile's `rule` + unseen CPU is not separable (lo: all of it was the rule,
  which gs_task.sh skips; hi: none). The two measured routes ran 1.3x (lfsrfind s1) and 1.7x (test_memory_12 s4) above
  their hi, on a node at load 80-100: a cautious upper bound is ~1.7 x hi, ~730 core-h.
- Measured per route: test_memory_12 s4, 1143 CPU s (rebuild 671, mkrung 74, env 158, gcc 220 for 3 rungs, 5 runs
  0.7, traces 19) against its farm edge task's 468 (vvp 42 of it). lfsrfind s1, ~1930 (rebuild 825, 7 rungs x ~156 incl.
  gcc 70, 9 runs 4, traces 17) against 1147 (vvp 198). A generated run takes 0.13-0.5 s against vvp's ~6-19 s.
- So the check costs about what the original edge tasks cost: the rebuilds, the per-rung environments (fasm2net,
  gen.py, gsplit: ~60 s) and gcc (~70 s per rung) dominate; the simulation is ~0.1 % of it. Against vvp for the same
  rungs (~257 core-h + c) it saves only where vvp was long (x8, the validation kernels' long sims).
- Wall: at 200 farm cores, parts a + b + v fit in one wave (159 tasks x 2 cores = 318 cores: two waves); the longest
  tasks (x8 rebuilds) take 4-6 h. time = ~3x the model's longest, capped at 720: a 600, b / c / v 720.
- **With gen_prim's patch (faithful default)**: -faithful is a run-time switch of the same binary (rt.c's `faithful`),
  so the generated C, gen and gcc (the costly per-rung part) do not change; only the runs get slower. gen_prim measured
  +9 % (4.31 against 3.94 s, one run) to +39 % (308.7 against 221.9 s, chain7); our local runs were 0.1-1 % of a task's
  CPU (dot2 s4: 13 of 1735 s; test_memory_12 s4: 1 of 1287 s), so the campaign grows by under 0.5 %: the totals above
  stand. The trace step drops one of its two generator runs (one faithful run compares every net). Measured on
  test_memory_12 s4 with the patches: runs 1 s of 343 CPU s, as on stage 4 (runs 1 s); the run cost does not show at this size.
- **gcc -O1 (the switch's level, now the body's default)**: gen_flow measured half of -O2's compile at the same run
  speed (gcc_opt.txt), i.e. ~35 s instead of ~70 s per compiled rung: -5 core-h in part a (529 rungs), -4 in v (428),
  -0.7 in b; the totals above (which used 70 s) drop by ~10 core-h. Measured on test_memory_12 s4 (tm12_s4h): gcc 100 s for 3 rungs (33-34 s each) against 215-220 s at -O2 (tm12_s4 / tm12_s4b).

## NO-CHECK classes (what blocks "every suite kernel")
- At generate time (census.tsv, held back as part R, 36 routes): RAMB18 PORTB=1 (bd_mem2p: fill, iir, image_resize,
  mul_example, share_test_2, vector_rescale, video_filter; 28) and DSP48E1 BCASC=1 (gather, memsum; 8). gen_s5 is
  closing both; rerun mkroutes.py when census.tsv changes and they move back into part a.
- At run time, NOT in census.tsv: an x in the bench's DONE / HANG string merge (lfsrfind s1 d4_m0). The reference runs
  whose verdict is bench_gate's "ValueError: invalid literal for int() with base 16: 'X'" are the candidates: 27 routes
  of part a, 1 of b (iterative_sqrt s2), 6 of c, 9 of v (work/classes.txt). Mostly the first failing rung, which the
  edge needs: those routes will be NO-CHECK (their other runs still compared). This needs a generator change (gen_s5
  or after) before the bar can be met on lfsrfind, digitdiv, digitsum, fir, if_loop_1/2, twoloops, xorshift, ...
- Validation routes are not in census.tsv: their DSP48E1 configurations are unchecked until the farm runs them.

## Findings on the way (each fixed in the body, or reported)
1. Verdict capture: edge_task.sh keeps the LAST line of the judge's stdout+stderr; 52 reference verdicts are a
   ValueError traceback line. The first body kept stdout only and skipped non-PASS/FAIL verdicts (every such route
   would have been NO-CHECK). Fixed.
2. Net traces: by default the generator collapses each ICBUF wire net into its pin (rt.c net_run), so the w nets keep
   their t=0 value in -trace. The first body compared every net and got DIFFERENT on correct runs. Fixed: the binary as
   the runs used it is compared on the cell-output n nets, and -faithful on every net. The negative control shows
   both are needed: a 1 ps wire edit passed the bench lines AND the n-net trace; only -faithful caught it.
3. A run refused at run time no longer gives the edge replay a verdict (its FAIL was a refusal, not a result).
4. Local only: a launcher without BQ_FASM_REPORT=1 (the requests export it) made memsum s4's rebuild REBUILD-FAILED on
   its FASM placeholder.
5. Cost: per route the rungs differ only in LUT INIT constants (lfsrfind s1: ship vs ke1 net_gen.c differ in 8 lines,
   all INIT words + STRUCT_HASH), yet each rung costs a gcc (~70 s). If gen_sim.py put LUT INITs in the delay table,
   one binary per route would serve every rung (saving (rungs-1) x 70 s: ~10 core-h in part a, ~7 in v).
6. Part v and the merge (research/data/validation/merge/suitejoin.patch, committed unapplied at HEAD): the patch lists
   the 21 in research/tools/suite/kernels.txt. gensuite_v.sh's prelude had vedge.sh's "is a suite kernel" guard, so after
   the merge all 60 part-v tasks would have been NO-CHECK. Removed (03:58): the prelude copies the validation fixture
   (which the patch leaves in place; cloud/fixtures gets byte-identical copies) before or after the merge.
7. Generator mode: after gen_prim's patch the binary's default is -faithful; a body that kept the "n nets only" trace
   comparison would still have passed but checked less. The body reads the mode from rt.c and compares every net when
   the default is faithful (item "Generator version" above).
8. The rebuild gate caught a local tool failure (04:04): tm12_s4f's sizer round 1 died on a prjxray-db lock timeout
   ("ERROR TIMEOUT: could not lock file: .../prjxray-db/zynq7/tile_type_PSS2.json", other jobs on the node), the
   rebuild went on and gave sdf 043a1f3d instead of the spec's 1c4534f4, and the body said NO-CHECK
   reason=REBUILD-FAILED(... NOT the route judged) without running anything. Relaunched as tm12_s4g. On the farm a
   REBUILD-FAILED task should be rerun once before it is read as anything (rebuild.txt + bq/sizer/*/summary.txt say why).

## The Dynamatic side (sketch only; nothing built)
What the farm kept: per route only sweep_sorted.tsv (one row per judged period x META: verdict, calls, right,
wrong_result, wrong_cycles, hang, echo_bad, collision, wrong_array, ran, wall), edge.txt / result.txt (EDGE, FIRST_FAIL,
negctl, flipctl, runs), sta.txt, route.txt; the per-run logs and judge38 outputs were not published. The v30 front
(research/data/headline38/dyn_v30best.tsv): 151 routes OK + 1 MISSING, 6858 vvp runs, 515 h of simulation wall.
A body dg_task.sh would, per route:
1. rebuild the route as dynedge38 did (build38.sh from the route's spec on nextpnr 6e5d224472232d5d, the image's, not
   npnr_a18; bit / sdf md5 = route.txt's, else NO-CHECK REBUILD-FAILED), then gls38.sh up to netlist_baked.v (no gsplit,
   no iverilog);
2. gen_sim.py code with the Dynamatic host (bench_dyn.c; dyn38_mem.v accepted when its skeleton is the pinned one,
   stage 4) and gcc ONCE: unlike our rungs, every period and META seed of a route is the same netlist, so one binary
   per route serves all its sweep rows (fibcall: gcc 1.2 s);
3. run every sweep row's (period, META) with sweep38.sh's plusargs (+FCLK_PS +NWORDS +VECFILE +TCFILE +TCALL +MEMDIR
   +MEMOUT +META_SEED +TEND), judge38.py on the log and dumps, and compare the row's columns with sweep_sorted.tsv
   (verdict-level only: no per-run log was kept, as in our part c);
4. replay edge38.sh's definitions (EDGE = the shortest tested period with every tested period at or above it passing
   at every META it ran; FIRST_FAIL; the window iterations) from the generator's rows -> EDGE / FIRST_FAIL = edge.txt's;
   also the negctl / flipctl rows;
5. per-call lines on 1-2 periods per route (EDGE and FIRST_FAIL at META 0): a fresh vvp of run_baked.vvp (gls38's own
   compile) against the binary: run.log, judge38 output and memory dumps byte-identical, plus a net-trace window around
   the first failing call (-faithful, every net).
Cost: one route rebuild + gls38 env + one gcc + 45 runs at ~0.1-1.4 s instead of ~45 vvp runs of 26-70 s each (fibcall
~295x, fill ~87x, binary_search ~110-165x on one period): the simulation part of 515 h drops to a few hours; the
rebuilds then dominate, as on our side.
Blockers (census.tsv, stage 4): 83 Dynamatic routes use registered DSP48E1 (mul_4_stage) and 4 the WRAP38_PORTB host:
87 of 175 refused; gen_s5 is closing the DSP / port B cases. Needed besides: a sweep replay script (edge38's loop
in python over the generator's rows) and the request; references are already on claude/cluster
(results/dynedge38_*/<task>/sweep_sorted.tsv, edge.txt).

## NOT shown
- No farm task has run; the per-route statuses above are 2 SAME + 1 negative control locally, on small x2 routes.
- Part c's mode (GS_LADDER=1: ke_iter.sh, ladder.py, the fresh vvp ship judge) has NOT run locally at all.
- No x4 / p8 / x8 route ran locally (b's x8 rebuilds need 32G and hours).
- The trace windows are 3 us from t=0 (ship) or from the first failing batch; on small kernels the first bench line
  comes later, so "bench lines in the window" was empty: only nets were compared there.
- Costs are a model from the reference tasks' phase profiles; the two local per-route measurements ran 1.3-1.7x above
  the model's upper bound (CPU seconds inflated on a node at load 80-100).
- Validation part v: references exist for 60 routes; its table is not yet recorded (owner: they join after).

## Log of this session
- Done since 02:15: (1) body fix (tmp+mv): the verdict is kept as edge_task.sh keeps it, the last line of stdout+stderr
  (52 reference verdicts are bench_gate's "ValueError: invalid literal for int() with base 16: 'X'", mostly first
  failing rungs; the old body skipped them and every such route would have been NO-CHECK); only empty / STOPPED /
  MKRUNG-FAILED reference verdicts are skipped. (2) mkroutes.py part v (validation, 59 refs; ns_search s3 pending:
  val_edge_a1 task 10 running). routes.tsv + 232 refs installed in $WD/wt/research/data/speed/gen/suite/.
  (3) refusal class from the specs' SIZES (USETUP_B = bd_mem2p port B): fill, iir, image_resize, mul_example,
  share_test_2, vector_rescale, video_filter (28 part-a routes) -> NO-CHECK (mul_example s1 local: "RAMB18 c_000020:
  PORTB = 1 (the write-only port B) is not covered"); no validation route has port B. (4) manual check on the killed
  run's binaries: lfsrfind s1 ship / ke1 / ke META 0 verdict and benchres md5 = the farm's (0.49 s per run).
  (5) work/mkreq.py writes gensuite_{a,b,c,v}.sh from one template; work/cost2.py + cost2.tsv: per-route phases.
- 02:55 (lfsr_s1b, first body): 8 of 9 runs SAME by md5 (verdict + benchres), d4_m0 refused at run time ("bs[1] is x:
  the DONE/HANG string merge is not covered"), edge_same=yes, but both traces DIFFERENT. Cause found 02:58: the
  generator's default mode collapses each ICBUF wire net into its pin (rt.c net_run: the w nets keep their t=0 value),
  so a w net never changes in the default -trace. Manual check on the ship rung, 0-3 us: default binary on the n nets
  (ONLY_N=1) 1560 nets / 4188 changes IDENTICAL; -faithful on every net 9534 nets / 95729 changes IDENTICAL. The body
  now compares both (both must be IDENTICAL), and a run refused at run time no longer gives the edge replay a verdict.
- 02:44 memsum s4 local: REBUILD-FAILED because the local launcher lacked BQ_FASM_REPORT=1 (the requests export it;
  the spec's FASM is a placeholder): launcher fixed; memsum s4 was then dropped (its ke1 verdict is an x ValueError,
  so the run-time refusal would make it NO-CHECK) for memsum s1 (no x verdict).
- 03:10 INCIDENT (mine): a `git worktree add` for a stage-4 worktree failed (scratch "Disk quota exceeded"), and the
  `cd $WD/wt4 && ...` chain fell through to the Bash tool's start directory, /tmp/bot/repo. Two copies landed in the
  SHARED tree: (1) research/data/speed/gen/suite/ (removed at once; `git status` clean); (2) `cp -r wt/build/frontend
  build/`: the fixture files of 111 kernels in /tmp/bot/repo/build/frontend were overwritten with cloud/fixtures/
  frontend's (committed; unchanged e4b2ad8af0..HEAD) and test_memory_12's with the validation fixture's; files only the
  shared tree had were left. Checked after: every kernel's fixture files there now equal cloud/fixtures/frontend's
  (if_loop_3, matrix, test_memory_10 / 18: also equal to the validation fixtures; their extra files untouched). If the
  shared build/frontend held anything else for a kernel before 03:10, that content is gone; refresh before relying on it.
- 03:08 coordinator: stage 4 committed (f0fcbd8070: Dynamatic memories, ICBUF wake-parity order; census.tsv). The
  requests already take the generator from their checkout (the filing head). NO-CHECK classes now from census.tsv:
  ours 28 RAMB18 PORTB=1 + 8 DSP48E1 BCASC=1 (gather, memsum x2) -> memsum s1 local run killed (it would be refused);
  the census does not list the run-time x DONE/HANG refusal (lfsrfind s1 d4) nor the validation routes.
- 03:50 dot2 s4 x2 (stage 4, part a: 2 RAMB18 + a DSP48E1 multiply) SAME.
- 03:5x coordinator: gen_prim's combined patch (faithful default) lands ~05:00. Body: reads the mode from rt.c, compares
  every net when the default is faithful, records gen_mode= / gen_md5=; requests' LOCAL CHECK / PREDICTION name the
  generator. Part v's prelude: dropped the "is a suite kernel" guard (suitejoin.patch would have made all 60 NO-CHECK).
- 04:04 tm12_s4f (stage 4 + fix_vvp_functor_order + fix_collapse_default_off): REBUILD-FAILED NO-CHECK, a prjxray-db
  lock timeout in the sizer gave another sdf (the gate worked). 04:05 tm12_s4g relaunched; rebuilt OK 04:22.
- 04:2x coordinator: gen_flow's gensim.sh. Body builds through gensim.sh when the tree has it (gen_path=), -O1 default;
  requests apply gensim.sh from the committed patch into the task's tree. MY ERROR: I copied the new body over wt5's
  gs_task.sh with cp (same inode) while tm12_s4g ran it; killed tm12_s4g by PID (04:29), kept its rebuild, and ran
  tm12_s4h on it: SAME (04:36) on the patched generator through gensim.sh at -O1.
- 04:46 brl_s4_c (branchloop s4 p8, part c mode) SAME: the first local run of GS_LADDER=1.
- 04:4x coordinator: the job ends 2026-12-23 05:31Z, not tonight; /tmp is not wiped tonight.
