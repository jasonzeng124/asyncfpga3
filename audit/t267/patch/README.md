# T267: audit of research/tools/dyn38c/edge38_cache.patch (Dynamatic GLS edge search, resume cache)

Auditor's helper, 2026-12-22. Inputs (read-only): research 29c8542ff9, cluster 71cd680747. Everything here comes from my own
harness; research's stub harness was not looked at (it was not kept).

## Question (on-call)
"Does a resumed search now make exactly the uninterrupted search's runs on every input (the flip control, META levels,
seeding from a farm result, a route rebuilt with different STA columns)?"

## Verdicts (details and evidence below; FILLED AT THE END, see "Final numbers")

| sub-question | verdict |
|---|---|
| without resume, patched = 8acc13adfc | CONFIRMED |
| resumed (any kill point, 1-3 kills) = uninterrupted: run set, sweep_sorted, edge.txt | CONFIRMED on stubs (see table) |
| META levels (failures only at META 1 / 2, META-2 failures above the edge) | CONFIRMED |
| flip control | CONFIRMED with one stated exception: +1 GLS run (OUT/fliprun) when EDGE's META-0 log is missing or inconsistent |
| seeding from a farm result (u8v/8, /9) | CONFIRMED: cache_use.txt byte-identical to my replay |
| seed refused unless the 5 STA strings are equal | CONFIRMED (7 variants refused, exit 1, 0 runs); the STA gate is a proxy, not a route identity |
| rebuilt route with different STA columns | REFUTED for edge38.sh itself (no check on OUT/sweep rows); safe on the farm only through the wrappers' route-md5 gate |
| old resume differs (positive control) | see table |

## Setup (step 1)
- 8acc13adfc's edge38.sh != research HEAD's (ef4862bea8 added DYNSIL_BAND / DYNSIL_BAND_CELL); the bodies run a worktree at
  8acc13adfc, so the patch base is 8acc13adfc. `patch -p1` applies cleanly; the result's sha256 a392fcd9... = edge38_cache.sha256.
- What runs where (dynedge38_u8.sh, vdyn.sh, dynedge38_u4b_body.sh apply the patch iff DYN38_RESUME=1; dynedge38_u8b.sh does NOT,
  but no u8b-bodied task ever resumed on the farm: the only resumes are u8r/8, u8r/9, u8rr/6, u8rt/9, u8rs/12, all before the patch):
  - run38.sh ALWAYS runs build38.sh + gls38.sh before edge38.sh: every start REBUILDS the route, SDF and GLS image, in
    $RUNS/jd/runs/dyn38/K_sS ($RUNS is per node and fresh after a requeue; the wrapper also removes it at the end).
  - What persists: $SHARED/local_parts/<set>/dynstate/NAME/{sweep/, route.md5, resume.log}. The wrapper's saver rsyncs
    W/edge/sweep/ (sweep.tsv, logs, mem dirs <= 200 MB, and under the patch cache.tsv) there every 5 min, and writes route.md5
    = md5 of route/*.fasm + route/*.sdf. A new start copies the saved sweep aside and moves it into W/edge/sweep only if the
    REBUILT route's md5 equals route.md5 and edge38.sh has not started (else resume=route-differs / missed: fresh search).
    OUT/fliprun, cache_use.txt, cache.txt are under W/edge, not W/edge/sweep: per start.
  - The patch checks nothing about OUT/sweep rows (sweep.tsv, cache.tsv); only DYN38_SEED_ROWS is gated, by string equality
    of "pn sn sm ma mb". So cached rows from a different route ARE reused silently by edge38.sh (repro below); on the farm
    the md5 gate prevents it (5 / 5 farm resumes had an equal md5: the rebuild is reproducible).

## Harness (harness/, scratch runs in /tmp/bot/t267/patch/runs)
- A copied tree: patched (or 8acc13adfc) edge38.sh, 8acc13adfc's REAL sweep38.sh and judge38.py (behind a shim that only
  counts an event), stub dyn_sta.py (the 4 STA strings from BUILD/sta.cfg; pnr.log made so that '%.1f' gives pn), and a fake
  `vvp` on PATH (fakevvp.py) that writes DYNRES / DYNSUMMARY lines from a verdict table v(period, META, route-gen); so every
  row is written by the real sweep38.sh in its real format and judged by the real judge38.py (incl. --flip).
- Kill points: every awk / cat / sort call of edge38.sh, every simulator start and every judge38 call (per-run, the resumed
  "have" check, the flip judge) is an event; the shim SIGKILLs the whole process group (setsid) at event k (or at the first
  event matching a pattern). With DYN38_J=4 (8) a kill at a simulator / judge event leaves partial batches (rows in
  completion order, runs in flight without rows).
- "wrapper" mode = each start gets a fresh OUT holding only the previous OUT/sweep (as the farm restores it); "inplace" = one OUT.
- compare.py: final start vs the uninterrupted reference (patched, no DYN38_RESUME, same J / STA / verdicts):
  multiset of (period, META) in sweep.tsv ("asked"), sweep_sorted.tsv cols 1-12, edge.txt last row (all columns but 16
  sim_wall_s), edge.txt line 1, exit code, and GLS runs outside the reference's run set. IGNORED: sweep col 13 wall_s and
  edge.txt col 16 sim_wall_s (wall clock). redo = runs made twice: checked = runs in flight at a kill (t03: 254 / 254 cases).

## Verdict tables (tables/)
t01 monotone; t02 non-monotone (a FAIL at a ladder point above the true edge, passes below FIRST_FAIL); t03 failures only
at META 1 / 2 (4 refinement iterations, EDGE pushed up by META 1 then META 2); t04 META-2 failures above the edge (two on
ladder points never run at META 2, one in a window); t05 ladder fails at 1.5x (2.0x path), t05b (3.0x path, META-1 hole),
t05c nothing passes (exit 1 "no passing period"), t06 the only passing step fails at META 1 (exit 1 "no period passed at
every META_SEED"); t07 negative control passes; t08 random (seeded) with HANGs; t09 / t10 two routes; tsv_table.py = a
landed sweep_sorted.tsv.

## Results
FILLED AT THE END.
