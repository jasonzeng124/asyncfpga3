# edgesave: exact edge-search savings (owner 2026-12-22 01:20, item 4)


## Summary
Two exact savings from research/data/speed/search/README.md, implemented as patches (keep/patches/, text) and checked:
(a) Dynamatic: edge38_scan.patch walks edge38.sh's refinement window top down (batches of J pairs, stop when no step is
    left). Record-stub replay of every farm task: EDGE / FIRST_FAIL equal to the record on all 352 reproduced tasks;
    runs 15267 -> 13376 (-12.4 %), vvp core-h 705.3 -> 617.2 (-12.5 %), modelled search latency -15.3 % (199.4 -> 168.8 h).
(b) Stop a GLS run at its first failing call / batch: sweep38_stop.patch (Dynamatic) and bench_gate_stop.patch (ours,
    opt-in GATE_STOP_FIRST=1, set only by edge_task.sh's rung judges). A passing run is never stopped, so EDGE /
    FIRST_FAIL / every verdict word / every PASS row are unchanged. Estimated saving on the record: Dynamatic, today's
    search 5.7-80.0 core-h of 705.3 (0.8-11.3 %; ~63 core-h, ~9 %, at the local per-call cut share 54.7 %), on top of
    the walk only 3.4-32.2 of 603 (0.6-5.3 %: the walk already drops most failing runs); ours ~99 h of 633 h gls-sim
    wall (15.7 %; 7.8 % of task wall), 19.4 % of all simulated time.
Toolchains: Dynamatic local run nextpnr 6e5d224472232d5d (the default $TC, = the farm's for dynedge38_a3); ours local run
npnr_a18 8eb763d9512916cd (= val_edge_b2's). toolchain.sh passed before both (keep/results/dyn_local/dyn_local.out,
ours_local*/).

## 1. The patches, and which outputs change
All apply with `git apply` + `sha256sum -c` (keep/results/apply_test.out: scan alone, stop alone, cache+scan in both
orders, cache+scan+stop, bench_gate; a control: scan-only fails the cache sha256, as it must).
- edge38_scan.patch -> research/tools/dyn38/edge38.sh (8acc13adfc). sha256 alone: edge38_scan.sha256; with
  edge38_cache.patch: edge38_cache_scan.sha256 (same file either order).
  Unchanged: EDGE, FIRST_FAIL (proof sketch in the patch header: a step's verdict is the AND over its runs, a run is
  deterministic in (period, META_SEED); the walk runs every step at or above FIRST_FAIL that the loop runs), ratio,
  calls, negctl, flipctl, cycles, and every row it does run (same run -> same row).
  Changes: the SET of sweep rows (fewer below FIRST_FAIL, some extra META_SEEDs of a step that fails in the same batch),
  so edge.txt's nonmonotone_passes (field 12: 44 tasks higher, 8 lower, rest equal), runs, sim_wall_s, and
  result.txt's runs / sim_wall_s; edge.log's "refinement converged" text ("top-down walk, batch N").
- sweep38_stop.patch -> research/tools/dyn38/sweep38.sh (8acc13adfc). vvp under stdbuf -oL; every 5 s (DYN38_STOP_POLL)
  judge38.py judges the complete DYNRES lines so far; at the first wrong call vvp is killed and the log gets a
  DYNSUMMARY ... aborted=1 ran=R stopped=1 line. Unchanged: every PASS run (row, log, judge, array dumps), the verdict
  word and `calls` of every row, EDGE / FIRST_FAIL, negctl (0.5 x STA still FAIL), flipctl (judged on EDGE's PASS log).
  Changes, FAILED runs only: per-call lines after the stop (.log DYNRES, .judge), sweep.tsv columns right ... ran and
  wall_s (hence result.txt's sim_wall_s). The poll can end a run a few calls after the first wrong one (5 s granularity).
- bench_gate_stop.patch -> research/tools/eventgraph/bench_gate.sh + research/tools/ouredge/edge_task.sh (HEAD blobs
  52e59a12eb / 65d0c758b7). bench_gate.sh: under GATE_STOP_FIRST=1 only, vvp under stdbuf -oL, every 10 s the complete
  run.log lines are checked against the verdict's own failure conditions; the first one that no later line can undo
  kills vvp and appends BENCHSTOP <why>. Unset: the original vvp line, byte for byte. edge_task.sh's judge() sets it.
  Unchanged: result.txt (status, edge, first_fail, lat_ship / lat_edge / cyc_* come from PASS runs only, runs),
  every PASS row of rows.tsv, the verdict word of every row.
  Changes, FAILED rungs only: rows.tsv column 3 (k/n, cycles, batch lists count only batches run, plus
  " | stopped at the first failing batch: <why>"; cut at 160 chars) and column 4 (latsum over batches run); the run's
  run.log / benchres.txt lose the batches after the stop; a SHIP-FAILED task's status text quotes the shorter verdict.
  Why opt-in: bench_gate.sh has ~30 other callers; trim_shrink.sh (the sizer) records `awk '{print $1, $2}'` of every
  draw's verdict, i.e. a failing draw's k/n, which an always-on stop would change.

How a request body applies them (the edge38_cache.patch way; FAIL = write status=FLOW-FAILED and exit):
  # Dynamatic, in the 8acc13adfc worktree after its tree-id check:
  P=$OLDPWD/research/tools/dyn38c
  git apply "$P/sweep38_stop.patch" && sha256sum -c --quiet "$P/sweep38_stop.sha256" || FAIL
  if [ "${DYN38_RESUME:-0}" = 1 ]; then   # unchanged: the cache patch, checked alone first
    git apply "$P/edge38_cache.patch" && sha256sum -c --quiet "$P/edge38_cache.sha256" || FAIL; S=edge38_cache_scan
  else S=edge38_scan; fi
  git apply "$P/edge38_scan.patch" && sha256sum -c --quiet "$P/$S.sha256" || FAIL
  # ours, in the HEAD worktree before edge_task.sh:
  git apply research/tools/oestop/bench_gate_stop.patch && sha256sum -c --quiet research/tools/oestop/bench_gate_stop.sha256 || FAIL
The patches are never committed into research/tools/dyn38 (pinned, tree id checked) or research/tools/eventgraph (memo key
by committed tree id); edge_task.sh's judges do not use the AUTO_CKPT memo.

## 2. Who reads the per-call lines of a FAILED run (searched in research/tools, research/data, research/cluster/requests)
- Dynamatic: collect38.sh reads result.txt only (status ... runs sim_wall_s); table38.py (the headline) reads status,
  edge_ps, cycles, nextpnr_ps; the flip control reads EDGE's META_SEED-0 log (a PASS run); the negative control reads the
  0.5 x STA row's verdict word; edge_of / dyn_table.py read sweep columns 1-3; the request bodies only copy edge.txt,
  flip.judge, sweep_sorted.tsv; edge38_cache.patch's conflict check compares columns 3-12 of two rows of ONE
  (period, META_SEED) -- possible only if a stopped and an unstopped run of the same pair both enter one cache, which
  needs DYN38_SEED_ROWS to change between starts (a cached pair is never rerun; section 7). Only reader of a failing run's per-call lines found:
  research/tools/unroll_collatz/dyn_collect.sh (head -6 of FIRST_FAIL's .judge files) -- the Dec-4 dynsil flow, not
  dyn38; with the stop its copy would list the first wrong call(s) but not later ones.
  What the stop / walk would change downstream: the "runs" (walk) and "sim_wall_s" (walk, stop) diagnostic columns of
  collect38.sh's TSV (which research/tools/headline38/assemble_*.sh write next to the headline) and of
  research/data/validation/assemble_val.sh's dyn tables (dyn_all.tsv etc.); edge.txt's nonmonotone_passes (walk), which
  nothing reads (run38.sh reads it into NM and does not write it); no number of the headline (table38.py).
- Ours: edge_task.sh's pass() reads the verdict word, cyc() / latsum only ship's and EDGE's (PASS) runs;
  research/tools/headline38/assemble_v30.sh and research/data/validation/assemble_val.sh read result.txt (unchanged);
  table38.py reads status, lat_edge, lat_ship. rows.tsv readers in research/: none parse FAIL rows of edge_task's
  rows.tsv (glsval / dumpval / gsplit_val write their own rows.tsv). ouredge/collect.py prints "FAIL k/n" -- for the
  old RUNS/sS/RUNG/gls layout, not edge_task's, and not under GATE_STOP_FIRST. The stop is therefore free for every
  reader found, except the FAIL rows' text in rows.tsv (diagnostic) and the shortened FAIL run.log / benchres.txt.

## 3. Exactness on the recorded data (farm results at origin/claude/cluster 07deef6464, fetch2.py -> raw.pkl)
Dynamatic (a), the walk. Every farm Dynamatic edge task (355: dynedge38_* and val_dyn_*) becomes a fake build dir whose
sweep38.sh answers each (period, META_SEED) asked for with the recorded row (scripts/stubrec/; rec.tsv = the task's
sweep_sorted.tsv); the real edge38.sh (8acc13adfc's, or patched) runs on top, so the search logic under test is the
shipped code, not a model.
- 8acc13adfc's edge38.sh reproduces the recorded edge.txt row on 352 of 355 (results/stub/base.out). The other 3
  (dynedge38_u8r/8, u8rr/6, u8rt/9) are the resume-gap tasks named in edge38_cache.patch's header; excluded below.
- edge38_scan.patch: EDGE and FIRST_FAIL equal to the record on 352 / 352; every other field of the row equal except
  nonmonotone_passes / runs / sim_wall_s (results/stub/scan_f.out, scan_f.tsv); its run set equals replay.py's model of
  the policy on 352 / 352 (results/summarize_dyn.txt).
- Runs the record lacks: the walk asked for 335 (period, META_SEED) pairs not in the record, on 209 tasks, every one
  at a period the record shows failing at another META_SEED (so its own verdict cannot move EDGE / FIRST_FAIL; 0 at a
  period without a recorded failure). scan_f answers them FAIL; scan_p answers them PASS: on a sample of 52 of the 209 tasks (every 4th), EDGE / FIRST_FAIL equal to the FAIL answers' on 52 / 52
  (results/stub/scan_p.out, summarize_dyn.txt). cache + walk without DYN38_RESUME (cachescan_f) equals the walk -- row and
  run set -- on a sample of 50 / 50.
- Model check: eqtest_scan.py (8acc13adfc's edge38_eqtest.py random pass maps, its edge38 model vs the walk): 0 of
  100000 cases (20000 maps x J 1/2/3/4/8) differ (results/eqtest_scan.out).
Dynamatic (b), the stop. The stop rule is judge38.py itself, on the complete DYNRES lines so far; a call's line and the
array dumps the judge reads for it (dyn38_mem.dump(j), host38.py line 147, before the $display at 149) are the same
whether or not the run continues, so a call judged wrong at the stop is wrong in the full log (verdict FAIL either
way), and a passing run is never stopped. The farm keeps no per-call log, so there is nothing to replay; checked
locally (section 5).
Ours (b), the stop. ours_stop_replay.py runs the patch's own stop rule (the heredoc extracted from the patched
bench_gate.sh; identical in v1 and v2, md5 fb241762) on every prefix of every recorded run's lines
(results/{tfedge_,ouredge38_,u8edge_,val_edge_}*/T/g/RUNG_mM/benchres.txt, exp.txt): 6652 PASS runs, 0 stopped;
1260 FAIL runs, 1041 stopped at a recorded line, 219 with only a "RAMB18 lines: N" count (the bodies drop those lines;
any RAMB18 line fails the run, so the stop fires in the run, counted here as no cut); 32 STOPPED rungs (no verdict)
skipped (results/ours_stop_replay.out). Not testable on the record: the memory-data condition (no BENCHMEM data lines
are kept). Locally (section 5, test_memory_12, arrays checked) it did not fire on the 4 passing runs; that it fires on a
memory-only failure is NOT shown (ke1's stop came from its RAMB18 line, which precedes its memory check).

## 4. Savings
(a) the walk, 352 reproduced tasks (results/summarize_dyn.txt): runs 15267 -> 13376 (-12.4 %); vvp core-h 705.3 -> 617.2
(-12.5 %; each run's recorded wall_s, an unrecorded run costed at the mean recorded wall at its period); modelled search
latency (replay.py: J slots, calls in sequence) 199.4 -> 168.8 h (-15.3 %). Core-h by flow: u8 -37.8 %, u4 -14.3 %,
v20 -11.5 %, v16 -7.3 %, val -5.2 %, v22 -5.1 %. Per task: fewer runs on 266, equal on 51, 1-2 more on 35 (a batch
holding META_SEEDs of a step that fails); at most 132 fewer.
(b) Dynamatic stop (results/dyn_stop_estimate_repro.out; the farm keeps per run only calls / right / ran / wall, so the
first failing call f is bounded, 0 <= f <= right, and a call's simulated time is modelled from est.txt cycles x period +
the host's per-call overhead fitted on local logs):
  on the recorded run set: failing runs 3397 / 115.6 of 705.3 core-h; the stop cuts 5.7 .. 80.0 core-h (0.8 .. 11.3 %).
  The exact cut on local per-call logs (5 sweeps, 142 failing runs; results/dyn_stop_estimate.out): 54.7 % of the failing
  runs' simulated time comes after the first failing call; at that share ~63 core-h (~9 %).
  on the walk's run set (results/dyn_stop_estimate_onwalk.out): failing runs 1667 / 48.0 of 603.0 recorded core-h; the
  stop cuts 3.4 .. 32.2 core-h (0.6 .. 5.3 %). The walk already drops most failing runs (those below FIRST_FAIL), so
  (a) and (b) do not add: (b) on top of (a) is worth ~1-5 %.
  The poll (5 s) can end a run a few calls after the first wrong one: of the 3 local stopped runs rerun in full, 2
  stopped right after the first wrong call, 1 a call later.
(b) ours stop (results/ours_stop_replay.out, ours_stop_wall.out): FAIL runs are 1260 of 7912 recorded runs but 39 % of
  simulated time (9.02e11 of 2.34e12 ps); the stop cuts 4.52e11 ps = 19.4 % of all simulated time (50.1 % of the FAIL
  runs'). In wall: each task's gls-sim wall x its cut share: ~99.2 h of 632.6 h gls-sim (15.7 %) = 7.8 % of 1271.3 h task
  wall (971 tasks with phases.txt); val_edge_a -29.8 %, ouredge38_a/b -15.5 / -12.0 %, tfedge_* ~ -5 %. A lower bound
  in that the 219 RAMB18-only FAIL runs count as no cut.

## 5. Local checks
Dynamatic: varshift seed 4 (farm: results/dynedge38_a3/56, J=4, 30 runs) built and searched locally in a worktree at
8acc13adfc (cells/gls tree 509229e0 checked, front manifest sha256 OK), toolchain.sh OK, nextpnr 6e5d224472232d5d (the
farm's), edge38_scan.patch v1 (code lines = v2's) + sweep38_stop.patch, DYN38_J=3 (keep/results/dyn_local/,
dyn_local_check.out). The route: the 5 STA columns equal the farm's, fasm_audit identical (the .bit md5 differs: its
header carries a timestamp; the farm keeps no fasm / sdf md5).
- edge.txt: EDGE 7665 / FIRST_FAIL 7640, ratio 0.859, calls, negctl_FAIL, flip_ok, cycles 417 = the farm's;
  nonmonotone_passes 1 (farm 0: 7615 passed META 0 and the walk never ran its META 1, which the farm saw fail), runs 25
  (farm 30).
- rows: 24 of the 25 local rows are in the farm's record (the other: 7640 META 2, PASS, run in the batch with 7640's
  failing META 1): same verdict on all 24; the 20 PASS rows identical in columns 3-12; the 4 FAIL rows stopped after
  4 / 4 / 4 / 3 of 10 calls (right <= the farm's).
- 3 of the 4 stopped runs (4460 = the 0.5 x STA control, 7310, 7490) rerun with 8acc13adfc's sweep38.sh (no stop): the stopped log's DYNRES lines are a prefix of
  the full log's, both FAIL, the full judge's first wrong call is among the stopped run's calls; simulated time cut
  50 / 50 / 66 %. (Wall times are not comparable: the node ran at load ~70-106 on 16 CPUs; local PASS runs took 31-85 s
  against the farm's 13-20 s.)
Ours: val_edge task 45 (test_memory_12 s4, form x2; farm results/val_edge_b2/45 at commit 8a8471f7ec: EDGE ke /
FIRST_FAIL ke1, 5 runs; npnr_a18 8eb763d9512916cd, toolchain.sh OK), research/data/validation/vedge.sh's body in a
worktree at 4ae0a892b9 (bdc / cells / research/tools unchanged since 8a8471f7ec), OE_J=2 (keep/results/ours_local/).
The rebuild reproduced the farm's route (trimmed fasm ac17d59f).
- v1 (always-on stop): result.txt equal in all 14 fields; the same 5 (rung, META) runs with the same fasm md5s; the 4 PASS
  rows identical (verdict text, latsum, md5); ke1 META 0 FAIL in both: locally stopped at its first RAMB18 timing event,
  after 1 of 3 BENCHRES lines (latsum 120 vs 360; text "FAIL 0/3 ... | stopped at the first failing batch: RAMB18 timing
  event"). check_v1.out.
- v2 (opt-in GATE_STOP_FIRST, as delivered): the same: result.txt equal in all 14 fields, the same 5 runs and fasm md5s, the 4 PASS rows identical, ke1 META 0
  FAIL, stopped at the RAMB18 event after 2 of 3 BENCHRES lines (latsum 240): GATE_STOP_FIRST reached bench_gate.sh
  through margin_gate.sh (check_v2.out). The stop point of a failing run depends on the 10 s poll's phase (v1 stopped
  after 1 line, v2 after 2), so a FAILED row's k/n / latsum / text is no longer reproducible run to run; its verdict
  word is.

## 6. Negative controls (each must fail, and does)
- Dynamatic stop, locally: the stop rule made defective (its judge run with --flip 0, so call 0 looks wrong) on EDGE's
  period 7665 META 0, which the farm recorded PASS: stopped after 1 call, verdict FAIL -> caught
  (dyn_local_check.out, part 4).
- Ours stop, on the record: the rule with batch j checked against EXPFILE line j+1 stops 5002 of the 6652 recorded PASS
  runs -> caught (ours_stop_replay_wrong.out).
- The walk, "one row early", two defective versions of edge38_scan.patch (scripts/stubrec/controls/):
  early3 (the window's last 25 ps step is never run, an EDGE 25 ps too high wherever that step passes), stub replay on
  89 sampled tasks: EDGE / FIRST_FAIL differ from the record on 13 of 88 reproduced tasks (EDGE 25 ps too high on 6,
  FIRST_FAIL 25 ps too low on 7: results/stub/early3_f.tsv) -> caught;
  early2 (the last batch loses its last row and the walk ends), 89 tasks: run set differs from the walk's on 17 of 88
  reproduced tasks, EDGE / FIRST_FAIL from the record on 1 (dynedge38_a3_53: 7465 / 7440 for 7490 / 7465); the other 71
  never reach the dropped-row case. A dropped run that would pass changes no EDGE, which no replay can see; the run set
  shows it.
  Model level (eqtest_scan.out): the walk stopping when one pair is left differs on 13 of 20000 maps (J=4).
- The resume test's own control (section 7, C).
- The sha256 checks: the scan-only file checked against edge38_cache.sha256 fails (apply_test.out).

## 7. Resume (edge38_cache.patch) composed with the walk
Record-stub test (scripts/stubrec/resume_one.sh; results/stub/resume_sample.txt) on 50 reproduced tasks (every 7th; per
task the kill point k is drawn from [1, N-1] rows by the task name), against the uninterrupted walk (scan_f):
- A, cache + walk (edge38_cache.patch + edge38_scan.patch, DYN38_RESUME=1) killed at k rows, again at k+5, then run to the
  end: edge.txt's row and the set of sweep rows equal the uninterrupted walk's on 50 / 50.
- B, today's search (8acc13adfc) killed at k, then resumed to the end by cache + walk (a task started before the patch
  and resumed after it): equal on 50 / 50.
- C, the control: the walk WITHOUT the cache patch (8acc13adfc's resume keeps the rows and re-reads them): the row set
  differs on 16 / 50 (so the test can see a resume difference); EDGE / FIRST_FAIL equal on 50 / 50 -- the walk
  re-derives its next batch from sweep.tsv after every batch, so it cannot inherit a half-finished iteration; the cache
  patch makes the run set (hence runs / sim_wall_s) equal as well.
Not covered by the stub: sweep38_stop.patch under a resume. It changes only FAILED rows' columns 5-13; the cache takes
a cached row as is and reruns nothing it holds, and its conflict check (two rows of one (period, META_SEED) differing in
columns 3-12) can only fire if DYN38_SEED_ROWS from an unstopped search and a stopped run of the same pair both enter
one cache: a body that sets DYN38_SEED_ROWS on every start never runs a seeded pair. The flip control re-judges or
reruns EDGE's META_SEED-0 run, a PASS run, which the stop never touches. Also not covered: a first start WITHOUT
DYN38_RESUME (the walk alone) resumed by cache + walk; the first start of A and B differs from it only by an empty cache.

## 8. What is NOT shown
- Farm wall-clock savings: local wall times are not comparable (node load ~70-106 on 16 CPUs; the local varshift PASS runs
  took 31-85 s against the farm's 13-20 s). The savings are in runs and in recorded per-run wall (core-s) / simulated time.
- The poll overhead (Dynamatic: one judge38.py per 5 s when a new call line appeared; ours: one python rule per 10 s) is
  not measured on the farm; it runs beside vvp on the task's cores.
- The Dynamatic stop's farm saving is a bound (the farm keeps no per-call log; first failing call f <= right); the exact
  cut is measured only on 5 local sweeps (142 failing runs) + the 4 local stopped runs here.
- (b) on top of (a) counts only the walk's recorded runs (an unrecorded walk run has no row, so no cut estimate).
- Ours: that the memory-data stop condition fires on a memory-only failure (section 3); the cut of the 219 RAMB18-only
  FAIL runs (the record keeps no RAMB18 positions).
- The patches have not run on the farm. A request built on them should time a sample of kernels against the record.
- The stub replay checks the search logic against recorded rows; it does not run vvp. Determinism of a run in
  (period, META_SEED) is assumed (the replay reproduces 352 of 355 farm searches exactly under it; the 3 others are the
  known resume-gap tasks u8r/8, u8rr/6, u8rt/9).
- One local task per side, one route each; the local Dynamatic run used edge38_scan.patch v1 (its code lines equal
  v2's; only comments changed).
