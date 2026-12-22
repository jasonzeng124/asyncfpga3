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
