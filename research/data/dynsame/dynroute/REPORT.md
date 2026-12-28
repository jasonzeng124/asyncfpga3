# dynroute helper: why dynedge38_u4bc's three fold64 x4 resumes said route-differs (REPORT)

## STATE (updated 2026-12-22T15:34Z) -- DONE; nothing running
- Cause found and measured (sections 1-2); proposed check + wrapper patch with a fingerprint that fails on the old recipe
  (section 3), tested end to end. Deliverables: keep/ (MANIFEST.txt). Raw outputs: out/. Nothing applied, committed or filed.
- Cleaned: /tmp/task (made by this helper), /tmp/bot/dyn/u4b_fold64_s{2,3,4}, worktrees /tmp/bot/tmp/dynroute/{t8,wt}
  (pruned), e2e states (moved out of $SHARED/local_parts/val_dyn into out/e2e_*/state_left and result_dir).
- To rerun keep/scripts: build_at.sh / gls_at.sh / sim_at.sh need `git -C /tmp/bot/repo worktree add --detach
  /tmp/bot/tmp/dynroute/t8 8acc13adfc`; e2e.sh needs /tmp/bot/tmp/dynroute/wt (HEAD + route_id.patch) and vdynr_old.sh
  (HEAD's vdynr.sh) there.

## 1. What differed: the build DIRECTORY, written into the SDF's cell names. Not the route.
- build38.sh (8acc13adfc) hands yosys the export by absolute path (`read_verilog $(find "$W/v" ...)`). yosys names an
  ordered compare `$lt$<W>/v/handshake_cmpi_2.v:33$2506`; techmap keeps the name as the prefix of the CARRY4 cells it makes,
  and nextpnr names the LUTs it adds on their nets after them. fold64 x4: 30 CARRY4 in the synthesized JSON, 240 cells
  (30 CARRY4 + 210 LUTs) in the routed JSON, 1466 of 113746 lines of nextpnr's SDF carry W; the fasm carries none
  (evidence/path_in_names.txt). gls38.sh already knows these names (its header: sanitize_names renames them; the provenance
  line "sanitize_names: 240 cells renamed" is, for fold64 s2, exactly these 240).
- The resume identity in every wrapper is `( cd W/route && md5sum *.fasm *.sdf )`. W is /tmp/bot/dyn/u4b_fold64_sS/runs/dyn38/
  fold64_sS under job_dyn.sh and /tmp/task/runs/jd/runs/dyn38/fold64_sS on the farm (dynedge38_u4bc.sh: B=$RUNS/jd), so the
  sdf md5 differs for the SAME route -> resume=route-differs on all three tasks.
- Everything else asked about is the same: nextpnr 6e5d224472232d5d (both task.txt / toolchain.txt, 10 patch checks ok);
  seed (route.txt); export (manifest 59/59, unchanged abc8556c61 -> 29c8542ff9, as k_u4b.txt); body: abc8556c61's
  dynedge38_u4b.sh and 29c8542ff9's dynedge38_u4b_body.sh run the same run38.sh / build38.sh / gls38.sh at 8acc13adfc (they
  differ only in the DYN38_RESUME cache-patch block, a task.txt line and a cp, all after the build); J (4 local / 8 farm)
  is not read by build38.sh or gls38.sh (grep), only by edge38's batch size; nextpnr runs 16-32 threads whatever the
  affinity, and 1 CPU vs 3 CPUs give the same fasm (D vs A/B).

## 2. Benign: the same route, the same GLS image, the same STA as the farm's
Rebuilds 2026-12-22 (build38.sh + gls38.sh at 8acc13adfc, tree ids checked, toolchain.sh PASS, yosys 0.62 7326bb7d6):
| seed | fasm md5, farm dir = local-runner dir | raw sdf md5 farm / local | sdf, dir -> @W@ | sta.txt vs farm u4bc/S (both dirs) |
|---|---|---|---|---|
| 2 | 4398854d (also a 3rd dir on 1 CPU) | ea4681a0 / c30caf34 (3rd: fe7ed110) | 5bfefad6 all | byte-identical (16336 B) |
| 3 | 0edd9811 | 5438b79a / 075b1894 | 07456062 both | byte-identical (21772 B) |
| 4 | db70357c | 887e1c14 / cfb5b6e8 | d825d9ad both | byte-identical (19096 B) |
- Also SAME as the farm at both dirs: route.txt without the bit field (Fmax 18.74 / 19.27 / 18.82), fasm_audit.log,
  exp.log, gls provenance names / netlist / delays / annotate lines (evidence/gls_sta.txt).
- GLS image, both dirs: netlist.v, netlist_baked.v, routed.sdf BYTE-identical (s2, s3, s4); run_baked.vvp identical after
  replacing the dir and vvp's 0x labels. Of 106 files in the s2 build dir, every one that differs is the same after
  replacing the dir, except the .bit (header only) and logs (timings, abc temp dir).
- .bit md5 never reproduces: xc7frames2bit's header holds the frames file's PATH and the build DATE and TIME (fields a/c/d).
  The payload from the sync word is identical at all dirs (builds.txt). That is why dynedge38_u8v matched STA but not .bit.
- One GLS row on the local-runner-dir build of s2: 20070 ps META 0 = FAIL, 9/10 right, 1 wrong_result (call 5: f8ab1924
  vs C e8ab1924), cols 1-12 identical to the farm's row (evidence/sim_row.txt).
- So the farm's three edges (20095 / 17680 / 16990) were measured on the very routes the local runner had (by rebuild; the
  local runner's own files are gone). The 12:39 journal line "the replay PREDICTION, made on the local routes, is not tested
  here" can be revised: it is tested on the same routes and is not contradicted (each EDGE >= its replay value
  19970 / 17580 / 16965; each task OK in one start, s4 the longest at 630 min).
- Why other resumes matched: every resume=yes on record is same-dir (local->local under /tmp/bot/dyn/NAME, or farm->farm:
  u8r/8 varshift s3's yes(52) followed a farm PREEMPTION of the same task, log.txt 12-20 22:55 -> 12-21 00:20, so the journal's
  "resumed on the local runner's saved sweep" (19526) is a misattribution). dynrepin's local rebuilds matched because they
  compared content (route.txt, sta, rows), not raw sdf md5; its C "first attempt" route-differs was this same effect.
- Not a nondeterminism, not a toolchain difference; nothing measured moves. Tables DO mix local- and farm-built Dynamatic
  rows (e.g. pred8v29/dyn_local p8 rows, dynsame/local_u4b fold64 s1, unroll8/dyn_local; the rest via collect38 from the
  farm), but the build dir changes no route, STA or GLS image, so that is not an environment difference.
- What the effect DOES cost: any local<->farm (or RUNS-path-changing) resume of a kernel whose names carry the dir starts
  over. Census (yosys of each staged export alone, build38's flags; evidence/census.tsv; fold64 x4 = 30 cells, as the full
  build): 89 of 112 kernel-forms carry the dir (CARRY4 from compares, DSP48E1 from multiplies). Path-free only: front
  binary_search collatz collatz64 image_resize lfsrfind; p8 collatz collatz64; u4 / u8b lfsrfind; v20 collatz collatz64
  lfsrfind; v22 image_resize; v32 xbingcd; val bit_count crc32buf crcu8 ns_search test_memory_12 xbingcd; val_p8 bit_count;
  val_u4 crcu8 test_memory_12. (val_prime x2, live on the farm, carries it: 13 cells; farm->farm resumes are unaffected.)
  dynedge38_u4bc ran 107 / 121 / 209 rows from scratch (27979 / 24416 / 37808 s of 8-core tasks) where up to 85 / 79 / 68
  saved rows (J=4) of the same routes could have come from the cache.

## 3. Proposed check (keep/; nothing applied or filed)
- route_id.sh BUILD_DIR: fasm md5 as is + sdf md5 after replacing BUILD_DIR by @W@ (nothing else normalised).
- route_id_test.sh RECIPE A B OTHER (the fingerprint): 1 same route in two dirs -> equal; 2 A moved to a scratch dir -> equal;
  3 another route -> differs; 4 one SDF delay +1 ps -> differs; 5 one name's line number -> differs; 6 a fasm line dropped
  -> differs. On fold64 s2 (and s4): RECIPE=legacy (the wrappers' md5sum) FAILS 1 and 2 (exit 1) -- the old state fails;
  RECIPE=new PASSES all 6 (evidence/route_id_test_*.txt).
- route_id.patch (git diff, new files mode 100755; applies at HEAD 4c3a1e07df on a temp index): job_dyn.sh and vdynr.sh
  savers use `bash $RID $W` (route_id.sh copied into $B at start); a state saved before it (raw md5) still resumes when the
  raw md5 matches; a route-differs with an equal fasm line is logged "(sdf only)". The request files are records: not
  patched. My first e2e try caught a bug in v1 of the patch (new file without +x: "Permission denied", the saver never
  saved); v2 calls it with bash and carries mode 100755.
- e2e (fibcall s3 x2, task 35, J 3, 2 CPUs): HEAD's vdynr.sh, start 1 in runsX, start 2 in runsY -> resume=route-differs
  (out/e2e_dynrouteOld; evidence/e2e_old.txt). Patched -> resume=yes(1) (fasm 1bc89f6a in both dirs), status OK, EDGE
  6825 / FF 6800 = the farm's; cmp_farm.sh: route, sta, provenance, rtl_judge SAME, rows differ by 2 ladder FAILs below
  FIRST_FAIL because J=3 here vs 4 on the farm. At the farm's J=4: resume=yes(2) across dirs (2 rows from the cache, 51
  run) and cmp_farm.sh VERDICT SAME against val_dyn_s3n/35: result, edge row, 53/53 sweep rows (cols 1-12), route, sta,
  provenance, rtl_judge (evidence/e2e_new.txt).

## Not shown
- The local runner's own fasm / sdf md5 and rows for these three tasks: the farm wrapper deleted $ST on OK, and /tmp/bot/dyn
  is empty. "Same route" for the local runs is by rebuild at their dir with today's toolchain (same nextpnr sha, same export
  manifest), not by their files.
- Farm 8-core build vs local: compared through sta.txt / route.txt / provenance / one GLS row, not fasm md5 (the farm keeps
  no fasm). Only one GLS row was run (20070 ps, s2).
- The census synthesizes each kernel alone (no wrapper), checked against the full build on fold64 x4 only.
- The patch is tested end to end on vdynr.sh only, one kernel (fibcall s3 x2), local dirs (not on the farm); job_dyn.sh:
  bash -n and the same edit. A state saved with the legacy raw md5 then resumed by the patched saver was not exercised.
- The worktrees were made in /tmp/bot/tmp/dynroute, not $WD/wt, to keep scratch's file count down (a HEAD checkout is ~33k files).

