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
and **every Dynamatic farm body, which runs 8acc13adfc's tools (tree ids checked): the switch does not reach them.**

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
5. Dynamatic farm bodies (vdyn.sh, vdynr.sh, dynedge38_u8.sh / u8b.sh, dynedge38_u4b_body.sh, unroll8 local job_dyn.sh)
   stay on vvp: they run 8acc13adfc's dyn38 + cells/gls (tree ids checked). Switching them = re-pin to the switch
   commit's research/tools/dyn38 2744ccba93 + cells/gls 57c2c91a99, with research/tools/dyn38c/edge38_cache_gensim.patch
   (sha256 file beside it) wherever DYN38_RESUME=1 applied edge38_cache.patch -- AFTER gendyn_a / v are SAME, since
   that re-pin also moves the routes from 8acc13adfc's cells/gls to HEAD's. A DYN38_RESUME=1 task must not resume
   across the re-pin (its kept sweep/ rows would be vvp's).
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
- The Dynamatic farm bodies (vdyn.sh, vdynr.sh, dynedge38_*) were not run: they are pinned to 8acc13adfc and stay on vvp
  until re-pinned (landing checklist 5). Their switch is NOT shown.
- fullstack_dump.sh / corner/fullstack_bands.sh still run vvp (every build); the SDF annotation gates are unchanged;
  GATE_ANNOTATE=1 was not exercised (broken at HEAD: $J unset).
- Refusal handling in suite_one.sh / edge_task.sh / edge38.sh / run38.sh / sweep38.sh: the scripts' own lines with stub
  inputs, not a whole task; trim_shrink.sh's refusal not exercised. End to end only through bench_gate.sh (2 kinds).
- gcc -O1 = -O2 = -O0 outputs: gen_flow's gcc_opt.txt, not re-measured here. Times: one sample each, on a shared node at
  load 35-50.
- gensuite_c's DIFFERS (fold64 s1 x4 d6_m0, an x in the bench FSM) is not addressed here (gen_x7).
- No board: the generator reproduces vvp, so it inherits the GLS model's limits (CLAUDE.md "Simulation is not silicon").
