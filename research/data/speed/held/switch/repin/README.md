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

### Landing checklist, item 5 (replaces it)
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
