# The generator in the flow's call sites: gensim_switch.patch (helper gen_switch, 2026-12-22) -- prepared, NOT applied

gensim_switch.patch (sha256 in patches.sha256; ONE patch, ours + Dynamatic, 15 files) is the switch commit's code:
gen_flow's two patches (gensim_flow_ours.patch, gensim_flow_dyn.patch, base a2c78c3d83) rebased onto HEAD + the held
set, with what the re-run found. It applies with `git apply` at the repo root AFTER research/data/speed/held/'s four
patches, in their order (gen_s6, gen_dyn_wide, gen_dyn_portb, gendyn_campaign: it edits gendyn_campaign's dg_task.sh);
checked on a temporary index at 015657f087 (scripts: switch/scripts/mkpatch.sh), and it fails without gendyn_campaign.
gensim_flow_{ours,dyn}.patch and gen_flow's measurements stay in this directory (gensuite's and dg_task.sh's bodies read
the patches on a checkout from before the switch). This helper's evidence and scripts: switch/.

The owner's plan (PROGRAM 21:20 / 22:37): the same verdicts, per-call lines and edges as vvp on every suite kernel, both
sides; "then vvp leaves the path, with no switch".

## What the patch changes
- research/tools/eventgraph/gensim.sh (new; gen_flow's): `build` = gen_sim.py code -> WORK/delays.bin, gcc once per
  (structure hash, code key) under flock + compile_slot.sh; `run` = the binary with vvp's plusargs. **gcc -O1** (decision
  04:1x; GENSIM_OPT changes only the binary's cache key, never the simulator). The generator is ALWAYS the checkout's
  research/data/speed/gen: gen_flow's GENSIM_SRC (another source) is removed, since the draw memo key hashes the
  checkout's files.
- eventgraph/bench_gate.sh: build_ps.sh PS_NO_RUN=1 + gsplit.py + gensim.sh build / run; no iverilog, no vvp, no knob.
- ouredge/edge_task.sh (one binary cache per task; refused() after each judge batch -> status=GENSIM-REFUSED),
  suite/suite_one.sh (a ":: GENSIM-" draw -> status=GENSIM-REFUSED; **the draw memo key adds the generator's 7 source
  files** -- gen_sim.py netparse.py ext.py rt.c rt_ext.c bench.c bench_dyn.c -- not the whole research/data/speed/gen
  directory as gen_flow had it, so an evidence commit there does not make a resume miss), auto/trim_shrink.sh.
- dyn38/gls38.sh (gensim.sh build with the dyn38 host; DYN38_IVL_DEFS refused), sweep38.sh (gensim.sh run; GENSIM-
  rows), edge38.sh sw() (a GENSIM- row stops the search), run38.sh (status=GENSIM-REFUSED).
- **new:** dyn38c/edge38_cache_gensim.patch + .sha256: edge38_cache.patch (resume cache) rebased onto the switched
  edge38.sh with the refusal check in its sw() (edge38_cache.patch no longer applies there; this one does not apply to
  8acc13adfc's or the unswitched edge38.sh; edge38_scan.patch applies on top of it).
- **new:** the bar's campaign bodies, where vvp is the REFERENCE, work after the switch: suite/dyn/dg_task.sh compiles its
  vvp reference image itself (gls38.sh no longer builds run_baked.vvp) and takes the tree's edge38 / sweep38 as they are
  when they already run gensim.sh; suite/gs_task.sh refuses GS_LADDER=1 (its "fresh vvp" ship judge would be the
  generator judging itself); gs_task_keep.sh (the helpers' local copy) the same.
- **new:** prof/phase_prof.py books gen_sim.py + cc1 as gls-compile and the compiled binary as gls-sim (and names them in
  the top lists), so the farm's phase tables stay comparable across the switch; before, cc1 landed in shell-other and
  the runs in unseen_cpu_s. Measurement only.

No switch: nothing in the judging path, and no environment variable, selects vvp; there is no fallback. A netlist or run
the generator does not cover ends bench_gate.sh with ONE line `GENSIM-REFUSED generate|run: <reason>` (a crash:
`GENSIM-FAILED rc N: ...`), exit 3; the tasks stop with status=GENSIM-REFUSED (suite_one.sh, edge_task.sh, run38.sh),
edge38.sh exits 1 naming the period, trim_shrink.sh prints `k=K GENSIM-REFUSED: ...` and exits 3. Never a verdict.

What still runs vvp after the patch, and what it would need: callsites.txt. In short: fullstack_dump.sh (gen_vcd's) and
its copy corner/fullstack_bands.sh (SUITE_CORNERS, every v30 build: NOT in gen_vcd's brief); the SDF annotation gates
(gls38.sh mandatory, bench_gate.sh GATE_ANNOTATE opt-in and unused); Dynamatic's RTL checks (build38.sh, front.sh);
and **every Dynamatic farm body, which runs 8acc13adfc's tools (tree ids checked): the switch does not reach them** until
repin.patch (below) re-pins them to the switch commit.

## Checks, re-run on the newest generator (HEAD's stages 1-5 + gen_prim's order fixes + gen_s6 + gen_dyn_wide; gcc -O1)
Every check of gen_flow's list plus the validation bodies, at the switched tree (a worktree: HEAD 2106402e04 + the held
four + this patch; toolchain.sh passed: ours nextpnr 8eb763d9512916cd (npnr_a18), Dynamatic 6e5d224472232d5d). The vvp
arms are the base's scripts in the same worktree, so both arms share every route dir (no path normalization on our
side). Every vvp / iverilog call was logged by PATH shims (switch/shim_calls.txt). Files: switch/. The runs used the
worktree as it stood (r1 = gen_flow's patches rebased + -O1 for the draws, refusals and the edge; r4-r6 for Dynamatic,
vbuild, dg_task); the final patch differs from those trees only by removing GENSIM_SRC (unset in every run), by
gs_task_keep.sh's guard (not run) and by phase_prof.py's top-list names (run once on a gensim build: cc1 / gen_sim.py
in gls-compile, gensim in gls-sim).
- bench_gate draws (switch/draws.txt): lfsrfind s1 x2 draws 10101 / 10102, horner s2 x8 (DSP48E1) 10201 / 10202,
  binary_search s1 x2 (GATE_MEMEXP) 10101: verdict line, run.log, runts.txt and draw_K.txt BYTE-IDENTICAL in all 5 pairs
  (and every other file of the draw dirs, except provenance.txt's one path). binary_search draw 10102 (switched only)
  reuses the binary (gcc-cached). 0 vvp / iverilog calls in the switched arm.
- edge_task ladder through the VALIDATION edge body (switch/edge_tm12_s4.txt, vedge_tm12_s4_files.txt): vedge.sh task
  45 = test_memory_12 s4 x2 against the farm's vvp task val_edge_b2/45 (gen_suite's ref): result line, rows.tsv, the 5
  runs' verdicts and BENCHRES, ladder, the 3 rungs' fasm: ALL SAME (status=EDGE edge=ke first_fail=ke1 removed=8 ratio
  1.0000 runs=5); the 40 files of OUT that both have are byte-identical. 0 vvp / iverilog calls in the whole task.
- VALIDATION build body (switch/vbuild_tm12_s4.txt): vbuild.sh task 65 = test_memory_12 s4 x2 (flow v30's export
  line: m50 draws, SUITE_CORNERS slowmax + meas, AUTO_CKPT) at the switched tree against the farm's vvp task
  val_build_s4m/65: result line, the 4 draws' draw / benchres files, draws.txt, equiv, exp / memexp (4), pc_meas /
  pc_slowmax, runstable: all byte-identical (sdf 1c4534f4). Its only vvp / iverilog calls: fullstack_dump.sh and
  corner/fullstack_bands.sh (2 each).
- Dynamatic sweep38 (switch/dyn_sweep38.txt): binary_search s1 (6375 PASS, 6350 HANG) and fill s1 (9605 PASS, 9580
  PASS m0, 9580 HANG m2): run logs (build-dir path normalized), judge38 output, array dumps and sweep.tsv rows identical;
  gls38's provenance identical. The switched arm's only vvp / iverilog calls are gls38.sh's SDF annotation gate.
- The Dynamatic campaign body at the switched tree (switch/dg_a136.txt): dg_task.sh part a 136 (lfsrfind s1 x2
  against the farm's dynedge38_v20s_c/5, made by 8acc13adfc's vvp pipeline): status=SAME (rows 30/30, edge, flip, fresh
  vvp 2/2, trace IDENTICAL over 8064 nets) with the tree's edge38 / sweep38 as they are (no patch) and the vvp reference
  image compiled by dg_task.sh itself; edge38 / sweep38 made no vvp call.
- vdyn.sh (Dynamatic validation body) was NOT run: it checks out 8acc13adfc and checks its tree ids (cells/gls
  509229e060, research/tools/dyn38 931a6cd906), so it runs 8acc13adfc's iverilog + vvp whatever this patch does (landing
  checklist 5).
- Negative control (switch/negctl_lfsr.txt): lfsrfind draw 10101's netlist run with draw 10102's delay table: run.log
  DIFFERENT from the vvp arm's draw 10101 (206 lines), and byte-identical to draw 10102's.
- Refusals end to end through bench_gate.sh (switch/refusals_e2e.txt): at generate time (PS_MON_GEN: a monitor not
  covered) and at run time (a vector file with an x word: the binary exits 4): ONE line "GENSIM-REFUSED generate|run:
  <reason>", exit 3, no verdict, 0 vvp calls. The callers' handling (switch/refusal_stubs.txt; the scripts' own lines
  with stubbed inputs): suite_one.sh and edge_task.sh -> status=GENSIM-REFUSED (cache removed); edge38.sh sw() (switched,
  and with edge38_cache_gensim.patch) -> exit 1 naming the period; run38.sh -> status=GENSIM-REFUSED (controls:
  GLS-FAILED / NO-EDGE); sweep38.sh -> GENSIM-REFUSED / GENSIM-FAILED in the verdict column; edge38_cache_gensim.patch
  fails on the unswitched and on 8acc13adfc's edge38.sh.
- No switch: in the patched files no environment variable selects vvp and nothing falls back to it (grep of the diff:
  the vvp / iverilog lines it adds are comments, messages, a cleanup of old *.vvp files and dg_task.sh's REFERENCE
  image; the SDF annotation gates are unchanged lines). gen_flow's GENSIM_SRC (another generator source) is removed:
  the generator is always the checkout's, which the draw memo key hashes. GENSIM_OPT stays (gcc level; changes the
  binary's cache key only; gs_task.sh's -O study uses it).
- Every vvp / iverilog call during these runs, with its caller (PATH shims): switch/shim_calls.txt.

## The Dynamatic farm bodies re-pinned: repin.patch (helper dynrepin, 2026-12-22). Prepared, NOT applied
repin.patch (research/data/speed/held/switch/repin/; sha256 in repin/repin.sha256) applies with `git apply` at the repo root
AFTER gensim_switch.patch (it edits the switch's dyn38c/edge38_cache_gensim.patch; it fails without it, checked on temporary
indexes at the switch tree, at gendyn_campaign and at 8e163a2a12). It moves every Dynamatic farm body from 8acc13adfc's tools
(iverilog + vvp per period) to the switch commit's (the generator), with each check the old pin carried, and two more.

### Why the pins exist (survey: every file naming 8acc13adfc / 509229e060 / 931a6cd906, plus the resume wrappers)
- The bodies -- research/data/validation/vdyn.sh, research/data/unroll8/dynedge38_u8.sh / u8b.sh,
  research/data/dynsame/dynedge38_u4b_body.sh, and the inline bodies of the done requests dynedge38_a1-a3 / b1-b4 / v20s* /
  v22s / u4s / u4b -- run run38.sh in a WORKTREE AT 8acc13adfc and check its cells/gls = 509229e060 and research/tools/dyn38
  = 931a6cd906 (dynedge38_a1, 2026-12-05: "flow v19 will change cells/gls (glsfast, gsplit)"). The commit freezes everything
  run38.sh reaches (build38 / gls38 / sweep38 / edge38 / judge38, cells/gls's fasm2net + gen.py + prims.v, dynsil's
  oracle, dyn_sta.py, toolchain.sh), so HEAD's later changes for OUR side never move a Dynamatic number, and every Dynamatic
  column (rolled headline, v20s / v22s, u4*, u8*, val_dyn_*) is one pipeline and one GLS version: two requests filed weeks
  apart give the same verdicts on the same route. The tree-id check catches a wrong commit; toolchain.sh runs at HEAD and at
  the pin.
- Patches applied inside the pinned worktree carry the sha256 of their RESULT, so only the tested file runs:
  dyn38c/edge38_cache.patch (resume = the uninterrupted search; DYN38_RESUME=1 only), validation/dyn/wide_args.patch and
  narrow_args.patch (harness limits of the kernels listed beside them).
- The resume wrappers (vdynr.sh; request files dynedge38_u8r* / u8v / u8bf* / u4bc / val_dyn_s*n / val_dyn_pr*) run the body
  at their own checkout and re-enter a saved sweep only if the rebuilt route's fasm / sdf md5 equal the saved ones.
  research/data/unroll8/local_tools/job_dyn.sh (local) ran abc8556c61's copy of a body (one body version across starts).
- dg_task.sh (gendyn_a / v) is not pinned on purpose: it runs the checkout's tools against references the pin made.

### What a re-pin must preserve
1. ONE pipeline per comparison: dyn38 + cells/gls + the simulator fixed by a commit, decoupled from HEAD.
2. The route: build38.sh, yosys, nextpnr 6e5d224472232d5d (the Dynamatic image's, never npnr_a18), the staged export
   (manifest sha256) -> the same fasm / sdf, route.txt and sta.txt. (build38.sh is unchanged since 8acc13adfc.)
3. The search: edge38's ladder and refinement, and J = JOBS (the request's cores), which decides the row SET; a resumed
   search = the uninterrupted one; and no row of one pin reused by another.
4. The verdicts: judge38 + the GLS netlist (cells/gls) + the simulator. This is what moves: cells/gls 509229e060 -> 57c2c91a99
   (port B, registered DSP B cascade, gsplit, ...) and vvp -> generator. The bar is gendyn_a / v (226 routes); below, 5.
5. Every check: manifest sha256, toolchain.sh at HEAD and at the pin, the tree ids, the patch-result sha256s; OUT's file
   names (the collectors read them); no knob that brings vvp (or vvp's rows) back.

### What repin.patch changes (11 files)
- research/tools/dyn38c/pin38.sh (new, sourced by the bodies): PIN38_DYN38 2744ccba93, PIN38_GLS 57c2c91a99, PIN38_GEN
  c30c6bdca5ebe829 (git blob ids of the generator's 7 files + eventgraph/gensim.sh), PIN38_NEXTPNR 6e5d224472232d5d. The pin
  commit is the OLDEST commit of the checkout's history at which all three hold, i.e. the switch commit, found by content
  because its hash is not known before landing (rev-list over the pinned paths: 0.5 s). pin38_show prints a checkout's
  values; a later re-pin edits this one file.
- vdyn.sh, dynedge38_u8.sh, dynedge38_u8b.sh, dynedge38_u4b_body.sh: the worktree at the pin commit instead of 8acc13adfc;
  pin38_ok (all three ids) re-checked there; toolchain.sh at HEAD and at the pin as before; NEW: nextpnr's sha256 checked
  against PIN38_NEXTPNR (it was only printed); task.txt gets a "pin <commit> (...)" line; DYN38_RESUME=1 applies
  edge38_cache_gensim.patch + its sha256 (was edge38_cache.patch); vdyn.sh checks dyn/{wide,narrow}_args against
  dyn/*_gensim.sha256 (wide_args' host38.py result differs at the pin by WRAP38_PORTB's lines; narrow_args' is the same file).
- research/tools/dyn38c/edge38_cache_gensim.patch v2 (+ .sha256 2a4ecd83...): ONE PIN PER CACHE. The route does not change
  with the re-pin, so the wrappers' md5 check WOULD hand a sweep saved under 8acc13adfc's vvp to a re-pinned search.
  OUT/sweep/sim.txt ("gensim <commit>") is now written on every DYN38_RESUME=1 start and saved with the rows; saved rows
  without it or of another commit go to OUT/sweep_other, the search runs from scratch, and cache.txt says so;
  DYN38_SEED_ROWS needs a matching sim.txt beside it (else exit 1). Otherwise v1.
- vdynr.sh: the state name gets the pin's tag (NAME_g47e4e62e), so a re-pinned task never reads or writes an old-pin state
  (val_dyn_pr2's val_prime_s*_x2 are live). job_dyn.sh: runs the body at HEAD (abc8556c61's copy would be the old pin) and
  its state dir gets the tag; its result dir keeps NAME (restart.sh reads it).
- Not changed: the request files (records; a REFILE of an inline-body request still runs 8acc13adfc's vvp -- file new
  requests with the body files); dg_task.sh; edgesave's investigation scripts.

### Checks (at 8e163a2a12 + the held four + gensim_switch + repin, LOCAL commits; repin/ has each file)
Pin commit 6a900e1d6c (the local switch commit); nextpnr 6e5d224472232d5d (toolchain.sh passed at HEAD and at the pin in
every run); 3 CPUs (taskset), JOBS = the reference's cores; compared with scripts/cmp_farm.sh: result line (all but
sim_wall_s), edge.txt (text; TSV but sim_wall_s), sweep_sorted.tsv cols 1-12 row by row (judge38's verdict columns),
flip.judge where the farm kept it, route.txt without the bit, sta.txt, gls provenance's names/netlist/delays/annotate lines,
rtl_judge.txt.
| check | body | route (farm reference) | result | rows | wall |
|---|---|---|---|---|---|
| A | vdyn.sh 7 (narrow_args) | crcu8 s1 x2 (val_dyn_s1r/7) | SAME, EDGE 7770 / FF 7745 | 36/36 | 81 s (sim 12 vs 459) |
| B | dynedge38_u4b_body.sh 12 | lfsrfind s3 x4 (dynedge38_u4b/12) | SAME + flip.judge, 6205 / 6180 | 46/46 | 114 s (sim 14 vs 1421) |
| C | vdynr.sh 35, 2 starts | fibcall s3 x2 (val_dyn_s3n/35) | SAME, 6825 / 6800; resume=yes(4): 4 rows cached, 49 run | 53/53 | 277 + 265 s |
| X | dynedge38_u8.sh 8, JOBS 8 | varshift s3 x8 (dynedge38_u8v/8) | SAME, 23905 / 23880 | 71/71 | 1856 s (edge 822; farm sim 85990) |
| W | vdyn.sh 6 (wide_args) | xbingcd s1 x2 (val_dyn_s1m/6) | SAME, 8035 / 8010 | 29/29 | 908 s (farm sim 8874) |
| V4 | vdyn.sh 73 (form u4) | test_memory_12 s1 x4 (val_dyn_s1r/73) | SAME, 5300 / 5280 | 23/23 | 263 s |
- Wall: local, 3 CPUs shared by up to 3 runs, node load ~50 on 16; "sim" = sim_wall_s (the farm's is vvp's).
- X: the farm's u8v/8 reached its 71 rows as a resumed search (54 seeded from u8r/8 + 17 run, under edge38_cache.patch);
  here one uninterrupted search at the same J gives the same 71 rows. Its gls38 took 779 s, most of it the vvp SDF
  annotation gate on the x8 netlist (unchanged by the switch).
- C: start 1 on one CPU, SIGTERM to its `timeout` right after the saver's first save (4 rows, sim.txt = the pin commit),
  as the 690-min limit does; start 2 resumed (route md5 equal). A first attempt built start 2 under another RUNS path:
  resume=route-differs (yosys names carry the build path into the sdf; the farm's is always /tmp/task/runs), a fresh full
  search, also SAME (53/53).
- vvp / iverilog calls (PATH shims, shim_calls.txt): each of the 12 re-pinned runs logged (A, B again, C x4 starts, X, W,
  V4, N1, E, F) makes exactly 4 -- build38.sh's RTL check (iverilog + vvp) and
  gls38.sh's SDF annotation gate (iverilog + vvp gate.vvp); sweep38 makes none. Control P0: HEAD's (old-pin) vdyn.sh on
  the same route logs 41, including 36 `vvp run_baked.vvp` from sweep38.sh (= runs), so the shims do see the sweep; it is
  SAME as the farm too (sim_wall_s 1500 vs 12).
- Negative controls: N1 = A with DYNSIL_BAND=0.30 (every arc slower): DIFFERS (EDGE 8295 / 8270, rows, sta, provenance).
  stamp.txt: E = the farm's 53 vvp rows of C's route, EDGE's META-0 row tampered PASS -> FAIL, no sim.txt (an
  8acc13adfc state), handed to edge38 by the saver (resume=yes(53)): refused, 53 rows run, SAME as the farm. F = the same
  rows WITH sim.txt naming the pin: 51 rows taken from the cache, 0 run, EDGE 6850 / FF 6825 -> DIFFERS. So the guard is
  what keeps E right, and one changed verdict is visible to the comparison.
- pin_checks.txt: pin38_ok refuses 8acc13adfc and the pre-switch tree; pin38_commit finds nothing with any one value off.

### Not shown
- Breadth: 6 routes (x2 x3 incl. narrow_args and wide_args, x4 through vdyn.sh and through the u4b body, x8), one resumed
  search, against 8acc13adfc farm results; one seed each, J as the farm's. Not run: dynedge38_u8b.sh (the same edit as
  u8.sh, no resume block), vdyn.sh's p8 form, a DSP48E1 Dynamatic route (RAMB18: V4, test_memory_12; gendyn's local runs cover DSPs on HEAD's
  tools, not through these bodies).
- job_dyn.sh was not run (bash -n only); nor a farm task: the farm's /tmp/task path, cgroup and JOBS are assumed as above.
- edge38_cache_gensim.patch v2: the stale-row refusal and the matching-stamp reuse ran end to end (stamp.txt); the
  DYN38_SEED_ROWS refusal did not run, and the switch's refusal stubs (switch/refusal_stubs.txt case 3, v1) were not
  re-run on v2 (its sw() is v1's, byte for byte).
- The pin is found by content at S; the real S is not known here (6a900e1d6c is a local commit), see item 5 (b).
- The old 8acc13adfc state dirs are not deleted or migrated; the generator inherits the GLS model's limits.

## The switch commit waits for (landing checklist)
Updated from gen_flow's list (its items 1-2, gen_prim's order fixes and gen_s5's port B / BCASC coverage, are now in HEAD
and the held gen_s6). Every item is a condition; none is met by this patch alone.
1. The bar, ours: gensuite_a / b / c / v all back with every task SAME or a NO-CHECK whose cause is covered, then the
   re-scoped gensuite_x (the @ANE NO-CHECKs, after gen_s6 lands) SAME. At 09:54: b done (9 SAME, 1 NO-CHECK), v done (55
   SAME, 5 NO-CHECK, 0 differ), c at 23 / 38 with ONE DIFFERS (fold64 s1 x4 d6_m0: generator FAIL 8/10 vs vvp 4/10, an
   x in the bench FSM; helper gen_x7), a (89) waiting for cores. If gen_x7's fix changes the generator, the tasks it can
   affect are re-run on the fixed generator first (this patch touches no generator file, so it still applies on top).
2. The bar, Dynamatic: gendyn_a / gendyn_v (dg_task.sh, filed after the held set lands) SAME.
3. Land order: gen_s6, gen_dyn_wide, gen_dyn_portb, gendyn_campaign, then gensim_switch.patch in its OWN commit (it fails
   without gendyn_campaign; checked at 015657f087). gen_x7's generator fix, if any, before it. gendyn_a / v and
   gensuite_* may run on either side of the switch commit (dg_task.sh at the switched tree: SAME, switch/dg_a136.txt);
   only gs_task.sh's GS_LADDER=1 stops (NO-CHECK) after it.
4. MEMO KEYS (no AUTO_CKPT flow that must resume may be in flight; nor a farm request filed but not yet submitted, since
   it checks out HEAD at submission and would get the other simulator mid-campaign):
   - auto_size.sh stk_key (ck_tools research/tools/eventgraph ...): eventgraph tree 5e1ab2fe14 -> a7a6e8f7de (gensim.sh
     new, bench_gate.sh): every sizer's full-stack memo (l2run) misses once. The stack it memoizes is fullstack_dump's,
     still vvp: the miss recomputes the same values.
   - suite_one.sh dck_key (draw memo): eventgraph tree as above, PLUS the generator's 7 source files (gen_sim.py
     netparse.py ext.py rt.c rt_ext.c bench.c bench_dyn.c) as new inputs: every draw memo misses once, and after the
     switch any change to those files invalidates draw memos (intended: they are the judge).
   - suite_one.sh's m36 / m36s / m50 draw keys (dck_key + their own script's id) change through dck_key.
   - unchanged: auto_size.sh rule_memo (corner_audit.py, ca_fast.py, merge_rules.py, cells/verify) and cells/gls
     (57c2c91a99).
5. Dynamatic farm bodies: land repin.patch in its own commit AFTER the switch commit S, once
   (a) gendyn_a / gendyn_v are SAME (the re-pin moves the routes from 8acc13adfc's cells/gls to 57c2c91a99; the 6 routes
   above are a pilot, not the bar);
   (b) `. research/tools/dyn38c/pin38.sh; pin38_show` at S + repin prints "pin commit: <S>". If it prints NONE (S's dyn38,
   cells/gls or generator is not the tested one, e.g. gen_x7's fix or another cells/gls commit landed first), set the three
   PIN38_* values to the HEAD line's and re-run one route of repin/ (scripts/run_body.sh) before committing;
   (c) no Dynamatic request on the old pin is waiting to be (re)filed: dynedge38_u4bc (task 4 = fold64 s4 x4 RUNNING on
   29c8542ff9, state $SHARED/local_parts/u8_v30/dynstate/u4b_fold64_s4) and val_dyn_pr2 (tasks 2 / 19 / 36 / 53 = prime
   s1-s4 x2 on 77c16037c9, "submitted" and running since 08:29, states $SHARED/local_parts/val_dyn/dynstate/
   val_prime_s*_x2). Running tasks keep their checkout and are not disturbed; but a REFILE of either wrapper after the
   landing would run the re-pinned body on its old state name: edge38 refuses the vvp rows (sim.txt) and searches from
   scratch under the new pin, overwriting that state. Refile them BEFORE the landing (the farm checks out at submission) or
   accept a new-pin result. No other Dynamatic request is waiting (the "waiting" dynedge38_a / _b, val_dyn_a / s1-s4 /
   s2m-s4m statuses are withdrawn requests, not in requests/);
   (d) no local job_dyn.sh run in flight (sched.sh copies job_dyn.sh at restart.sh; none queued at 11:1x 12-22).
   After it, a Dynamatic number from the farm bodies is the generator's; a table that mixes it with 8acc13adfc numbers rests
   on gendyn_a / v.
6. vvp left on our build path (a decision, not a bug): fullstack_dump.sh (gen_vcd's) and its copy
   corner/fullstack_bands.sh (SUITE_CORNERS="slowmax meas": twice per v30 build; NOT in gen_vcd's brief). "vvp leaves
   the path" needs gen_vcd's VCD change in BOTH files, or the owner's word that the VCD dumps (sizing input, not a judge)
   may stay on vvp.
7. Record the decisions: the SDF annotation gates stay on iverilog + vvp (gls38.sh mandatory; bench_gate.sh
   GATE_ANNOTATE opt-in, unused by any flow body and broken at HEAD: $J unset); Dynamatic's RTL checks (build38.sh,
   front.sh) stay on vvp (zero-delay behavioural, outside the generator's scope).
8. After the commit: re-run this README's checks at the switch commit (about 1 h at 3 cores locally: switch/scripts/), and
   check the first farm results of each kind: phases.txt's "gls-sim top" must name gensim (and run.vvp only where
   SUITE_CORNERS / the sizer ran fullstack), never run_baked.vvp.

## Cost (gcc -O1; this re-run)
One sample each, node load 35-50 on 16 CPUs; user CPU s (switch/draws.txt, dyn_sweep38.txt, edge_tm12_s4.txt).
- Simulation per draw: vvp 54-56 (lfsrfind), 81 (horner x8), 371 (binary_search) -> the generator's run 0.6, 0.75, 3.9
  (90-110x). Its fixed costs: gen_sim.py 0.5-1.8 every draw; gcc -O1 30-34 once per STRUCTURE (a second draw of the same
  route reuses the binary). Per draw in total: 107 -> 75 first / 45 reused (lfsrfind), 268 -> 165 / 134 (horner), 444 ->
  99 / 66 (binary_search); build_ps.sh (gen.py) is now the largest phase (43-130).
- Dynamatic: gls38 about even (gcc 44-49 vs iverilog 48-56, the annotation gate in both); a sweep38 period 21-65 ->
  0.4-0.5 (50-130x).
- Small kernels lose: every rung of an edge ladder is a new structure, so gcc runs per rung. test_memory_12's edge task:
  cc1 95 s for 3 rungs, against the farm vvp task's 42 s of iverilog + vvp in total (gen_flow measured the same with -O2:
  ~216 s). A per-size gcc level (-O0 compiles in ~3 s, runs ~1.6x slower: gcc_opt.txt) is the lever if a campaign shows
  this matters; not changed here (decision 04:1x).
- The validation build (test_memory_12, a small kernel, switch/vbuild_tm12_s4.txt): gcc 31 s for its ONE structure (4
  draws), against the farm's 22 s of vvp for the 4 draws; fullstack (vvp) unchanged at 40 s. Roughly even here.
- phase_prof.py (patched) now books gen_sim.py + cc1 as gls-compile and the binary as gls-sim, so the farm's phase tables
  stay comparable across the switch (before the patch: cc1 in shell-other, the runs in unseen_cpu_s).

## Decisions (research agent, 2026-12-22 04:1x UTC; kept)
- gcc -O1 at the switch commit (same run speed as -O2, half the compile, identical outputs). Revisit with a per-size
  choice only if a measured campaign says so.
- edgesave's bench_gate_stop / sweep38_stop patches (stop a GLS run at its first wrong call): dropped at the switch (a
  run takes seconds; neither applies to the switched files). edge38_scan stays (applies to the switched edge38.sh, with
  or without edge38_cache_gensim); edge38_cache's refusal merge is edge38_cache_gensim.patch.

## Not shown
- Breadth: 3 of our routes (2 draws each at most), ONE edge ladder (test_memory_12 s4), ONE build (the same route), 2
  Dynamatic routes at 2-3 periods, ONE dg_task route; META seeds <= 2. "The same verdicts on every suite kernel, both
  sides" is gensuite's and gendyn's to show, not this re-run's.
- vedge / vbuild / dg_task are compared with farm results made at older commits (val_edge_b2 and val_build_s4m at flow
  v30 2282b7de9; dynedge38_v20s_c at 8acc13adfc); equal only where the route reproduced (SDF / fasm md5 checked: it did).
- The Dynamatic farm bodies (vdyn.sh, vdynr.sh, dynedge38_*) were not run by this re-run: they are pinned to 8acc13adfc
  and stay on vvp until repin.patch lands (landing checklist 5; its own checks: the section above).
- fullstack_dump.sh / corner/fullstack_bands.sh still run vvp (every build); the SDF annotation gates are unchanged;
  GATE_ANNOTATE=1 was not exercised (broken at HEAD: $J unset).
- Refusal handling in suite_one.sh / edge_task.sh / edge38.sh / run38.sh / sweep38.sh: the scripts' own lines with stub
  inputs, not a whole task; trim_shrink.sh's refusal not exercised. End to end only through bench_gate.sh (2 kinds).
- gcc -O1 = -O2 = -O0 outputs: gen_flow's gcc_opt.txt, not re-measured here. Times: one sample each, on a shared node at
  load 35-50.
- gensuite_c's DIFFERS (fold64 s1 x4 d6_m0, an x in the bench FSM) is not addressed here (gen_x7).
- No board: the generator reproduces vvp, so it inherits the GLS model's limits (CLAUDE.md "Simulation is not silicon").
