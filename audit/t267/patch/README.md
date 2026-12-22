# T267: audit of research/tools/dyn38c/edge38_cache.patch (Dynamatic GLS edge search, resume cache)

Auditor's helper, 2026-12-22 02:05-04:00 UTC. Inputs (read-only): research 29c8542ff9, cluster 71cd680747. Everything here
comes from my own harness (research's stub harness was not kept and was not looked at). Running notes: NOTES.md.

## Question (on-call)
"Does a resumed search now make exactly the uninterrupted search's runs on every input (the flip control, META levels,
seeding from a farm result, a route rebuilt with different STA columns)?"

## Verdicts

| sub-question | verdict | evidence |
|---|---|---|
| without resume, patched = 8acc13adfc | CONFIRMED | 20 / 20 (10 tables x J 4 / 8): same sweep rows, same edge.txt (results/noresume_orig_vs_patched.tsv) |
| resumed from any kill point (1-3 SIGKILLs, partial batches, kills in cache setup / negctl / flip / sort) = uninterrupted: runs asked, sweep_sorted, edge.txt | CONFIRMED on stubs | 1860 / 1860 cases EQUAL over 19 patched sweeps, 10 verdict tables, J 4 / 8 / 4->8, wrapper and in-place OUT (table below) |
| META levels | CONFIRMED | t03 (fails only at META 1 / 2, 4 iterations), t04 (META-2 fails above EDGE), t06 (exit "no period passed at every META_SEED"), t08 random + HANGs: all EQUAL |
| flip control | CONFIRMED for the verdict; NOT "exactly the runs" | the flip verdict equals the uninterrupted one in all cases, but a start that reaches the flip control without a usable log of (EDGE, META 0) makes +1 GLS run (OUT/fliprun): every seeded start (u8v/8, /9: +1 each), and once per such start (f7: 3 starts killed in the fliprun -> 3 fliprun runs). Documented in the patch header. |
| seeding from a farm result | CONFIRMED | u8v/8 and /9: my harness, seeded as the request was, writes a cache_use.txt BYTE-IDENTICAL to the farm's and the same cache.txt and edge row; the 'run' lines are exactly (uninterrupted run set) - (seed rows): 17 / 5 |
| seed refused unless the 5 STA strings are equal | CONFIRMED (refusal = exit 1, 0 runs; NO-EDGE downstream) | 7 variants refused: 5517.30, 5517.4, double space, tabs, trailing space, "7000" for "7000.0", empty |
| ... but the STA gate identifies the route | REFUTED as an identity check (proxy only) | seed rows of ANOTHER route with equal STA strings are taken silently (s5). For u8v/8, /9 I checked the route separately: full sta.txt (critical path arc by arc), fasm_audit.log, rtl_judge.txt identical to the seed's task |
| a route rebuilt with different STA columns | REFUTED for edge38.sh itself; holds on the farm only through the wrappers | edge38.sh never compares OUT/sweep rows (sweep.tsv, cache.tsv) with the route: repro_route_reuse.sh. The farm wrappers restore OUT/sweep only if md5(route/*.fasm, *.sdf) of the rebuilt route equals the saved one (else a fresh search); 5 / 5 farm resumes had an equal md5 |
| J changed between starts | CONFIRMED w.r.t. the LAST start's J | J 4 -> 8: t03 116 / 116, t02 62 / 62 EQUAL to the uninterrupted J=8 search. EDGE / FIRST_FAIL do not depend on J (10 / 10 tables), but `runs` and `nonmonotone_passes` do (t02: 27 / 3 at J 4 vs 31 / 5 at J 8) |
| old resume differs (positive control: the harness can see the bug) | CONFIRMED | 8acc13adfc's DYN38_RESUME=1 on the same kill points: 141 / 231 differ (t03 58 / 88, t08 59 / 88, t04 24 / 55); e.g. t03 k178 reports EDGE 4765 (uninterrupted 4840), never running 4790-4860 at META 1 / 2 |

## Inputs on which the resumed search differs from the uninterrupted one
All come from rows in the cache that are not what a run on THIS route would give; the search logic itself replays exactly.
1. **Rows of another route in OUT/sweep** (no check in edge38.sh). Minimal reproduction: `harness/repro_route_reuse.sh`.
   Route A: STA(b) 5517.3, PASS iff period >= 4790; route B (rebuild): STA(b) 5517.4 (same ladder grid), PASS iff >= 5000.
   Start 1 = route A to the end; start 2 = route B, same OUT, DYN38_RESUME=1: no refusal, no warning, 0 GLS runs, flip ok,
   edge.txt = route B's STA columns with route A's EDGE 4790 / FIRST_FAIL 4765. Uninterrupted route B: EDGE 5020 / 4995.
   (Also r1 / r2 in manual.tsv: route B with other verdicts after a kill mid-refinement: asked set and run set differ.)
   On the farm: the wrappers' md5 gate stops this (a rebuilt route that differs is resume=route-differs, fresh search).
2. **Seed rows of another route whose 5 STA strings are equal** (manual.tsv s5): accepted; EDGE 4705 instead of 4840.
3. **ERROR rows** (a simulator killed ALONE: cgroup OOM, a stray kill). sweep38.sh then writes `p m ERROR` with empty
   counts; edge38.sh counts it as a FAIL; the cache keeps it and never retries it (manual.tsv c4: EDGE 4840 -> 4860; o1: a
   resumed run equals the uninterrupted run WITH the same OOM). Real on this farm: dynedge38_u8bf/10 had 64 oom_kill ->
   64 ERROR rows -> status=OK, EDGE 27155 ps (2x too high; research caught it by hand, refiled at 48G: 13890). Kills of
   the whole process group (timeout's SIGTERM at 690 min, a requeue's SIGKILL) never write ERROR rows: 40 random-time
   SIGTERM trials on the real sweep38.sh with a SIGTERM-handling simulator (the real vvp exits 0 on SIGTERM with a partial
   log): 133 rows written, 0 non-PASS; every SIGKILL of the harness: 0.
4. Malformed rows (theoretical; edge38.sh never writes them): a truncated row (`4840\t2\tPA`) is a cached FAIL (c5); a
   `4840.0` key is matched numerically by the lookup but escapes the string-keyed conflict check, then edge_of crashes
   (garbage edge row, flip_BAD) (c6).

## Other findings
- cache.txt / cache_use.txt: cache_use.txt is appended, never reset, so with OUT reused in place (not the wrappers: their
  W/edge is fresh per start) "taken from the cache: N; run: M" counts every start (repro: "29 / 29" for a start that ran 0).
- The patched sw() expands `"${run[@]}"` on an empty array under `set -u`: needs bash >= 4.4 (4.2 / 4.3 exit with "unbound
  variable"). The farm is fine (u8v made all-cached sw calls and finished).
- Concurrency (wrapper, not the patch): the local runner (job_dyn.sh, JOBS=4) and the farm wrappers (JOBS=8) share
  $SHARED/local_parts/u8_v30/dynstate/NAME, including route.md5.cur, which a new start deletes and rewrites; two concurrent
  starts of one NAME can pair one start's sweep with the other's route.md5. Harmless while rebuilt routes are identical (5 / 5).
- route.txt's "bit" md5 is not a route identity: xc7frames2bit writes date and time into the .bit header (two builds of
  one frames file 1 s apart differ). u8v/8 vs u8r/8 differ there (bb78814b vs 0c055111) but not in sta.txt / fasm_audit.
- dynedge38_u8b.sh (body of u8bf / u8bfm) does not apply the patch; none of its tasks ever resumed on the farm.
- u8v/9: the 5 new runs gave 21245/2 FAIL (below FIRST_FAIL): EDGE unchanged, nonmonotone_passes 1 -> 0 (the u8rt row's 1
  was an artifact of the missing run). u8v/8: all 17 new runs PASS. u8v/6 (still running): all-PASS replay = 18 runs
  (META 1 / 2 at 21410..21610), EDGE 21385.

## Step 1: what persists, what is rebuilt
- Patch base: 8acc13adfc's edge38.sh (research HEAD's differs: ef4862bea8 DYNSIL_BAND). `patch -p1` applies; sha256 OK.
- run38.sh ALWAYS runs build38.sh + gls38.sh before edge38.sh: every start rebuilds route, SDF, GLS image under
  $RUNS/jd/runs/dyn38/K_sS ($RUNS is per node and fresh after a requeue; the wrapper removes it at the end).
- Persistent: $SHARED/local_parts/<set>/dynstate/NAME/{sweep/, route.md5}. The saver rsyncs W/edge/sweep/ (sweep.tsv,
  cache.tsv, logs, mem dirs; files > 200 MB skipped) every 5 min with route.md5 = md5(route/*.fasm, route/*.sdf). A new
  start moves the saved sweep into W/edge/sweep only if the rebuilt route's md5 equals it and edge38.sh has not started.
  OUT/fliprun, cache.txt, cache_use.txt are in W/edge (per start). A saved snapshot can be up to 5 min old and is not
  atomic across files (cache.tsv before sweep.tsv): it can only LOSE rows, i.e. cost reruns.
- Inside edge38.sh only DYN38_SEED_ROWS is gated (string equality of "pn sn sm ma mb"); OUT/sweep rows never are.

## Harness (harness/; scratch runs in /tmp/bot/t267/patch/runs, not kept)
- mktree.sh: a copied tree with the patched (sha-checked) or 8acc13adfc edge38.sh, 8acc13adfc's REAL sweep38.sh and
  judge38.py (behind judge38_hook.py, which only counts an event), stub dyn_sta.py (dyn_sta_stub.py: STA strings from
  BUILD/sta.cfg). mkbuild.sh: a fake BUILD (pnr.log Fmax chosen so '%.1f' gives pn, vec.exp, est.txt, ...). bin/vvp +
  fakevvp.py: DYNRES / DYNSUMMARY log from a verdict table v(period, META, route-gen). So every row is written by the real
  sweep38.sh and judged by the real judge38.py (also --flip).
- Kill points (hook.sh): every awk / cat / sort call of edge38.sh, every simulator start, every judge38 call (per-run,
  the resumed "have" check, the flip judge) is an event; the whole process group (setsid) is SIGKILLed at event k or at
  the first event matching a pattern (KPAT_i). With DYN38_J 4 / 8, kills at simulator / judge events leave partial batches
  (rows in completion order, runs in flight with no row).
- run_case.sh: one case (several starts; "wrapper" = fresh OUT with only OUT/sweep carried, as the farm restores;
  "inplace" = one OUT). kills.sh / kills2.sh / kills3.sh: a sweep over kill points; kills3.sh (used for every sweep but
  t01 / t03, which got their late points from it) takes N = the event count of a RESUMED first start (my first version
  used the no-resume count and missed the last ~20 % of a start: fixed, see NOTES). compare.py: see its docstring. Wall
  columns ignored: sweep col 13 wall_s, edge.txt col 16 sim_wall_s. "redo" (runs made twice) was checked to equal the
  runs in flight at the kills (t03, 254 / 254 cases): no run whose row was written is ever repeated.
- tests_manual.sh: flip / seed / route / cache-anomaly / OOM cases (results/manual.tsv). replay_u8v.sh: step 3.
  repro_route_reuse.sh: finding 1. summarize.sh: results/summary.tsv.

## Verdict tables (tables/)
t01 monotone; t02 non-monotone (FAIL at a ladder point above the true edge, passes below FIRST_FAIL); t03 fails only at
META 1 / 2; t04 META-2 fails above EDGE (ladder points never run at META 2, one in a window); t05 ladder fails at 1.5x
(2.0x path); t05b 3.0x path (+ a META-1 hole); t05c nothing passes (exit 1); t06 the only passing step fails at META 1
(exit 1); t07 negative control passes; t08 random (seeded, HANGs); t09 / t10 two routes; tsv_table.py a landed sweep.

## Results (results/summary.tsv; one line per sweep)
Sweep name = table _ J (j4to8 = J 4 at start 1, 8 after) _ w (wrapper: fresh OUT, OUT/sweep carried) / i (in place) _ p
(patched) / orig (8acc13adfc, old resume). Each sweep: one case per kill point (every event, or every 2nd-5th for the
later sweeps) with one SIGKILL then a resumed start to the end, plus 10-30 cases of 2-3 successive kills at random
events. "starts>=3" = cases whose second kill also hit. killed_at = event kinds hit. fliprun_runs is 0 in the sweeps
because wrapper / in-place starts carry the logs; the fliprun path is exercised in manual.tsv (f1-f7, s1-s3).
redone_runs = runs in flight at a kill (made again later).

| sweep | cases | EQUAL | DIFFERS | broken | starts>=3 | killed_at(awk/cat/vvp/judge/flipjudge/sort) | fliprun_runs | redone_runs |
|---|---|---|---|---|---|---|---|---|
| t01_j4_w_p | 155 | 155 | 0 | 0 | 20 | 109/12/32/32/0/1 | 0 | 250 |
| t01_late_j4_w_p | 35 | 35 | 0 | 0 | 0 | 20/2/5/6/1/1 | 0 | 34 |
| t02_nonmono_j4_w_p | 176 | 176 | 0 | 0 | 19 | 122/9/38/32/1/1 | 0 | 258 |
| t02_nonmono_j4to8_w_p | 62 | 62 | 0 | 0 | 10 | 46/2/16/11/0/2 | 0 | 108 |
| t03_meta12_j4_i_p | 116 | 116 | 0 | 0 | 17 | 89/1/27/25/0/1 | 0 | 194 |
| t03_meta12_j4_w_orig | 88 | 30 | 58 | 0 | 8 | 53/4/18/22/0/1 | 0 | 128 |
| t03_meta12_j4_w_p | 254 | 254 | 0 | 0 | 20 | 179/16/45/42/0/0 | 0 | 327 |
| t03_meta12_j4to8_w_p | 116 | 116 | 0 | 0 | 17 | 91/2/26/23/0/1 | 0 | 193 |
| t03_meta12_late_j4_w_p | 55 | 55 | 0 | 0 | 0 | 27/3/11/12/1/1 | 0 | 70 |
| t04_meta2above_j4_w_orig | 55 | 31 | 24 | 0 | 7 | 32/6/11/15/0/1 | 0 | 77 |
| t04_meta2above_j4_w_p | 105 | 105 | 0 | 0 | 17 | 77/8/26/18/0/1 | 0 | 169 |
| t05_ladder20_j4_w_p | 67 | 67 | 0 | 0 | 8 | 50/2/13/13/0/0 | 0 | 86 |
| t05b_ladder30_j4_w_p | 81 | 81 | 0 | 0 | 7 | 63/3/13/14/0/0 | 0 | 87 |
| t05c_noladder_j4_w_p | 43 | 43 | 0 | 0 | 9 | 29/7/8/10/0/0 | 0 | 48 |
| t06_nometa_j4_i_p | 57 | 57 | 0 | 0 | 8 | 51/1/10/8/0/0 | 0 | 63 |
| t06_nometa_j4_w_p | 113 | 113 | 0 | 0 | 16 | 103/3/16/17/0/0 | 0 | 122 |
| t07_negpass_j4_w_p | 67 | 67 | 0 | 0 | 7 | 46/3/18/9/1/0 | 0 | 108 |
| t08_random_j4_w_orig | 88 | 29 | 59 | 0 | 5 | 45/7/21/21/0/0 | 0 | 112 |
| t08_random_j4_w_p | 164 | 164 | 0 | 0 | 17 | 110/15/27/37/0/1 | 0 | 236 |
| t08_random_r1_j8_w_p | 65 | 65 | 0 | 0 | 25 | 59/8/16/19/0/1 | 0 | 207 |
| t08_random_r2_j8_w_p | 60 | 60 | 0 | 0 | 30 | 74/5/9/12/0/1 | 0 | 129 |
| t08_random_r3_j8_w_p | 69 | 69 | 0 | 0 | 25 | 72/6/15/15/0/0 | 0 | 166 |

Totals: patched 1860 / 1860 EQUAL, 0 DIFFERS, 0 broken. Old resume: 141 / 231 DIFFER (as a control).
Other result files: manual.tsv (33 targeted cases: flip, seed, rebuilt route, cache anomalies, OOM), noresume_orig_vs_patched.tsv
(20 / 20), refs_J4_J8.tsv (J dependence of the uninterrupted search), u8v_replay/ (step 3), batch*.log.
