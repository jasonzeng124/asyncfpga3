# T267 patch audit -- running notes (edge38_cache.patch)
Started 02:05 UTC 12-22. Inputs: research 29c8542ff9 (/tmp/bot/w/research), cluster 71cd680747.

## Step 1 facts (so far)
- 8acc13adfc:edge38.sh != research HEAD edge38.sh (ef4862bea8 smax changed line 37: DYNSIL_BAND). Bodies pin 8acc via worktree -> 8acc is the base.
- patch applies cleanly to 8acc edge38.sh; result sha256 a392fc... == edge38_cache.sha256: OK.
- run38.sh ALWAYS runs build38.sh + gls38.sh before edge38.sh: the BUILD is rebuilt on every start; build38/gls38 never touch W/edge.
- Persistence (u8r/u8rr/u8rs/u8rt/u8ru/u8v, vdynr): state = $SHARED/local_parts/.../dynstate/NAME/{sweep/,route.md5}; saver rsyncs W/edge/sweep/ every 5 min
  (so cache.tsv too, under the patch). Restore into W/edge/sweep only if md5(route/*.fasm *.sdf) of the rebuilt route == saved route.md5
  and edge38 not yet started. W itself ($RUNS/jd/runs) is removed at the end of every start.
- Patch: OUT/sweep cache rows have NO route/STA check inside edge38.sh; only DYN38_SEED_ROWS is gated (STA string equality).

## Harness (harness/)
- real 8acc13adfc sweep38.sh + real judge38.py (behind a hook shim) + patched (sha-checked) or original edge38.sh in a copied tree;
  stubs: dyn_sta.py (STA strings from BUILD/sta.cfg), vvp on PATH (fakevvp.py: verdict table v(p, m, gen) -> DYNRES/DYNSUMMARY log).
- kill points: every awk / cat / sort call of edge38.sh, every vvp start, every judge38 call (incl. the flip judge and the have-check)
  is an "event"; HK_KILLAT=k SIGKILLs the whole process group at event k (setsid). wrapper mode = fresh OUT with only OUT/sweep carried.
- compare.py: final start vs uninterrupted reference (patched, no DYN38_RESUME): (p,m) multiset of sweep.tsv, sweep_sorted cols 1-12,
  edge.txt row minus col 16 (sim_wall_s), edge.txt line 1, exit code, runs outside the reference's set.
- sanity: patched-noresume == orig-noresume == patched-RESUME=1-from-empty on t01 (monotone).
- t01 monotone J=4 wrapper: 135 single kill points + 20 multi-kill: 155/155 EQUAL.

## Step 3 (02:35 UTC): u8v/8 and /9 replay -- CONSISTENT
- harness seeded exactly like the farm (DYN38_SEED_ROWS = dyn_farm/u8_K_sS/sweep_sorted.tsv at edd65b0e16, SEED_STA = its edge.txt
  cols 3-7, J=8, verdicts = the u8v result's sweep_sorted.tsv): cache_use.txt BYTE-IDENTICAL to the farm's (task 8: 54 cache / 17 run;
  task 9: 47 / 5); cache.txt identical; uninterrupted replay (no resume) asks for exactly the 71 / 52 rows of the result, same edge.txt
  row (cols 8-15) and line 1. 'run' lines == (uninterrupted run set) - (seed rows).
- task 6 (still running on the farm): all-PASS prediction = 18 runs (META 1/2 at 21410..21610), EDGE 21385.
- batch1.sh (kill sweeps) started 02:23 UTC in background, P=2.

## Manual cases (results/manual.tsv, harness/tests_manual.sh) 02:50 UTC
- flip: logs removed / mem removed / wrong log / kill in fliprun / kill at flip judge after rerun / 2 fliprun kills / kill at have-judge /
  kill at sort twice: all EQUAL (flipr = number of fliprun GLS runs, 1 per start that lacks a usable log).
- seed: all rows / META-0 rows / seeded + 2 kills: EQUAL. SEED_STA variants (5517.30, 5517.4, double space, tabs, trailing space,
  "7000" for "7000.0", empty): all refused rc 1, 0 runs. Seed rows from ANOTHER route with equal STA strings: accepted silently (proxy).
- rebuilt route (different STA 5517.3 -> 5517.4 and different verdicts) re-using OUT/sweep: accepted silently, DIFFERS from route B's
  uninterrupted search (asked set + runs). No check in edge38.sh; only the wrappers' md5 gate protects.
- cache anomalies: duplicates EQUAL; verdict conflict refused rc 1; wall-only conflict EQUAL; ERROR row / truncated row taken as FAIL
  (EDGE 4840 -> 4860); "4840.0" key: matched numerically, escapes the string-keyed conflict check, then edge_of crashes (garbage row, flip_BAD).
- SIGTERM to the whole group (timeout / preemption), 40 random-time trials on the real sweep38.sh: 133 rows, 0 non-PASS rows (no ERROR
  rows). Real vvp exits 0 on SIGTERM with a partial log; if the SIMULATOR ALONE is killed (OOM, stray kill) sweep38 writes an ERROR row,
  which the cache then keeps forever (same as an uninterrupted search would count it: FAIL).

## 02:45 UTC
- claim "without resume patched = original": 10 tables x J 4/8 = 20/20 EQUAL (results/noresume_orig_vs_patched.tsv), sweep rows same.
- J dependence of the uninterrupted search (results/refs_J4_J8.tsv): EDGE / FIRST_FAIL / negctl / flip equal at J 4 and 8 on all 10
  tables; runs and nonmonotone_passes differ (t02: NM 3 vs 5, runs 27 vs 31; t05/t05b/t05c/t06 runs +4).
- repro_route_reuse.sh: route B (mb 5517.4, PASS >= 5000) resumed in place on route A's OUT/sweep (mb 5517.3, PASS >= 4790): EDGE 4790
  reported with route B's STA columns, 0 GLS runs of route B, flip ok, no message. Uninterrupted route B: EDGE 5020.
  cache.txt there says "taken from the cache: 29; run: 29" (cache_use.txt appended across starts when OUT is reused in place).
- farm: 5 resumes ever (u8r/8, u8r/9, u8rr/6, u8rt/9, u8rs/12), all resume=yes (rebuilt route md5 == saved): no route-differs seen.
- batch1 stopped after t03 (too slow for the budget); batch2.sh (kills2.sh with STEP) runs the rest.

## 02:40 UTC (correction: the "02:45" heading above was written at ~02:33)
- COVERAGE BUG in my batch1 (fixed): single kill points ran 1..N_ref (event count of the NO-resume reference), but a first start under
  DYN38_RESUME=1 has more events (one cache-lookup awk per requested period) -> t01/t03 single kills never reached the negctl / flip /
  sort of start 1. kills3.sh takes N from an unkilled RESUME=1 first start; batch3.sh adds the missing late points (t01_late, t03_late)
  and runs every other table that way. t03 batch1: 254/254 EQUAL (incl. 2 cases rerun after I broke them by editing run_case.sh live).

## 02:50 UTC
- late kill points (negctl / flip judge / sort of a RESUMED first start): t01_late 35/35, t03_late 55/55 EQUAL.
- redo (runs made twice) == runs in flight at the kills, all 254 t03 cases: no run with a written row is ever redone.
- u8v/9 new runs: 21645/1, 21650/1, 21645/2, 21650/2 PASS, 21245/2 FAIL (below FIRST_FAIL): EDGE unchanged, nonmonotone_passes 1 -> 0
  (the u8rt record's "1" was an artifact of the run the old resume never made). u8v/8: all 17 new runs PASS.
- route identity of the u8v seeds: route.txt "bit" md5 differs (u8r/8 0c055111 vs u8v/8 bb78814b), BUT xc7frames2bit writes date+time
  into the .bit header (two builds of one frames file 1 s apart: different md5; header holds "2026/12/22 02:46:24"), so that md5 is
  no identity. sta.txt (full STA report, critical path arc by arc), fasm_audit.log, rtl_judge.txt identical between u8r/8 and u8v/8 and
  between u8rt/9 and u8v/9; gls_provenance.txt differs only in the bit md5 line. => same route, seeds valid.

## 03:17 UTC
- batch3 so far: t02 176/176, t04 105/105, t06 113/113, t08 164/164 EQUAL (patched, wrapper mode, J=4).
- old resume (8acc13adfc, positive control): t03 DIFFERS 58/88 (43 only in edge.txt line 1 = ladder / iteration text; 15 in the row:
  EDGE 4765 instead of 4840, e.g. k178 misses 4790..4860 at META 1/2) -> the harness detects the known bug.
- ERROR rows DO occur on the farm: dynedge38_u8bf/10 (iterative_sqrt s2 x8, 24G) had 64 oom_kill events -> 64 ERROR rows, counted as
  FAIL, status=OK with EDGE 27155 (2x too high). Research caught it by hand (JOURNAL ~19637: "NOT a result", refiled u8bfm at 48G:
  EDGE 13890, landed dyn_farm copy has 0 ERROR rows). Relevance: under the patch an ERROR row in a saved sweep is a cache hit forever
  (never retried); nothing in edge38.sh or the wrappers flags it. 1 of 502 farm sweep_sorted.tsv files has ERROR rows.

## 03:50 UTC
- batch3 (patched): t03 J4->8 116/116, t02 J4->8 62/62, t03 inplace 116/116, t05 67/67, t05b 81/81, t05c 43/43, t07 67/67, t06 inplace
  57/57 EQUAL. old resume: t08 59/88, t04 24/55 DIFFER. 6542 harness sweep/cache files: 0 ERROR rows (SIGKILL of the group writes none).
- README.md written (verdict table); remaining: t08 random seeds 1-3 at J=8 (batch3 tail), then summary.tsv and final numbers.

## 03:58 UTC -- done
- batch3 tail: t08 random seeds 1-3 at J=8: 65/65, 60/60, 69/69 EQUAL. Totals: patched 1860/1860 EQUAL (19 sweeps); old resume 141/231 DIFFER.
- results/summary.tsv + README.md final. batch2.sh deleted (abandoned for the coverage bug, produced nothing kept).
