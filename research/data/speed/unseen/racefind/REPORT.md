# race_find in-process: landing candidate, farm check, local check (helper racefind, 2026-12-22)

Owner item 3 of PROGRAM 2026-12-22 01:20 UTC (the unseen share on the trip tasks). All files: $WD/keep/ (MANIFEST.txt
names each one's repo path). Toolchain for every routed thing here: $SHARED/research_tc/npnr_a18, nextpnr
8eb763d9512916cd (cells/verify/toolchain.sh passed in each local task: keep/local/*/toolchain.txt).

## The patch (keep/racefind.patch, v4, sha256 first16 ff460aa3eabc3299; git apply at the repo root)
- research/tools/race_mc.py becomes a library + the same CLI: load(ROUTED, ARCS) reads the arc table and routed JSON
  once; run(rules, chain, N, loaded) prices one spec; spec_rules(lines) parses a spec; main() = load_spec + load + run
  (the order the script always read its inputs). The MC loop lays out each race's draws once (which arc's own factor,
  which pip / region factor, in the order the old lazy caches drew them) and then makes, per point, exactly the old
  RNG calls in the old order with the old arithmetic (sum of a pip list, then x region, max(0, d*f), F then S). A rule
  whose two patterns are re.escape of a literal (all of race_find's specs) is looked up in a (kind, src, dst) index
  that keeps the table's order; any other pattern still scans.
- research/tools/race_find.py imports race_mc (its own dir put on sys.path, so `python3 -I` works too), traces every
  race first (spec files written as before, read back right after writing, as race_mc.py read them), then runs the
  races CA_JOBS at a time in forked workers (ProcessPoolExecutor, fork; CA_JOBS unset = 1 = in the parent; the spec
  ENV of all 175 v30 routes sets CA_JOBS=2) and prints the same lines in the same order. Per-pin regex / prefix
  construction is hoisted out of the inner loops (same matches). No memo key covers either file (below).
- Changes after the prototype / previous helper's v2: v3 -- an exception while tracing still prints the races found
  before it, then re-raises (HEAD printed them; v2 printed none: keep/local/crash_path.txt); v4 -- `python3 -I`.

## What is the same, what differs
- Same, byte for byte (race.txt = the call sites' '> race.txt 2>&1', every spec file, exit code), on the dev input
  (u8b_v30/18 sizer round 3, lfsrfind s4 x8, 80 races, N 20000): v4 at CA_JOBS=2 under python3 -I, v3 at CA_JOBS 1 and 2,
  v2 at 1 and 2 (keep/local/dev_bench.txt). Every one of the 1.6 M margins (80 specs x 20000, before the sort) bit for
  bit, old race_mc vs v2's (= v4's but one comment): keep/local/dev_margins_v2.txt (diff=0).
- Error paths (keep/local/error_paths.txt): a duplicated arc row (race_mc's sys.exit "2 arcs match", 10 races) SAME at
  CA_JOBS 1 and 2; a truncated routed JSON (a traceback in every race) SAME; an exception inside race_find's tracing
  (crash_harness.py, injected at the 6th spec name): the same 5 race lines, the same 5 spec files, rc 1, traceback with
  one more frame (trace) and other line numbers.
- Differs: (1) when race_mc raises a non-SystemExit exception, race_find prints the last 200 chars of a traceback whose
  frames are race_find's race_one / race_mc's run, not race_mc.py's main (seen with N 'abc'; the call sites always pass
  20000; with the exception in the route's load the 200 chars agreed). (2) The lines come after the last race, not one by
  one: a kill mid-run leaves no race line (HEAD: those so far). (3) A worker that dies (OOM, kill) breaks the pool: every
  race is then run again in the parent (tested on v2, same code: same output, keep/local/kill_test.txt); HEAD would have
  printed that race with an empty result. (4) maxrss 162 -> 183 MB per process (dev input).
- Memo keys (checked in HEAD 03f0a2e31b): stk_key (auto_size.sh:385: eventgraph, lane2_run.sh, ffmux_scan.py,
  cells/gls), rck_key (auto_size.sh:425: corner_audit.py, ca_fast.py, auto/merge_rules.py, cells/verify, `declare -f
  rule`, CA_/BD_ env), dck_key (suite_one.sh:204: eventgraph, cells/gls, band_inst_list.py, compile_slot.sh, `declare -f
  draw`, GATE_/GLS_ env), gls_key (gls_cache.sh:9: route files + xray_delay.py): none hashes race_find.py or race_mc.py;
  CA_JOBS is in rck_key's env but the patch only reads it. Nothing else imports research/tools/race_mc.py
  (ramrace/race_mc.py is another tool; race_kappa.py and race_pad.py read race_find's files only).

## Speed (dev input, sequential on the bot node at load ~67, /usr/bin/time with children)
| run | CA_JOBS | wall s | user+sys s | maxrss MB |
|---|---|---|---|---|
| HEAD | 2 (read by nobody) | 198.8 | 144.5 | 162 |
| v1 (in-process only) | 2 | 89.4 | 116.0 | 183 |
| v2 | 2 / 1 | 35.6 / 72.7 | 59.7 / 59.7 | 183 |
| v4 (python3 -I) | 2 | 37.1 | 59.0 | 183 |
CPU -59 % (0.41 x), wall 5.4 x faster at 2 workers. Sources: keep/local/dev_bench.txt.

## The farm check (keep/racefind_v1.sh + rf_task.sh + mscheck.py; NOT filed)
- One task per rv3_routes.txt line (175: the v30 headline's x2 / x4 / p8, 4 seeds, + the u8m x8 routes; all set
  INPLACE=1, AUTO_RACE_Z, CA_JOBS=2). cores=2 mem=32G time=210.
- Inputs, both call sites: A = every in-place sizer round of the route's rebuild (board_rebuild.sh, the spec's ENV, this
  checkout's size_step.sh) that ran race_find (round dir with race.txt): its routed.json + arcs.tsv; B = race_check 0's
  input (auto_size.sh:685): the as-built (untrimmed) routed json + its SDF through xray_delay.py --arcs.
- Each input: OLD and NEW race_find with the call sites' arguments (N 20000, '> race.txt 2>&1') in the same directory, at
  CA_JOBS=2; on B also NEW at CA_JOBS=1 and mscheck.py (every margin of every race, OLD race_mc vs NEW, bit for bit).
  SAME needs race.txt, rc and every spec file (names and bytes) equal on every input, and margins equal; a missing input
  (a sizer round without its json / arcs, no as-built route for B) is a NO-INPUT row and makes the task NO-CHECK.
- Not ruleval_v3's tasks: they rebuild the same routes (rebuild_prefix.sh) but keep no sizer round dir, so they cannot
  feed A; this body rebuilds with board_rebuild.sh and runs no rule (cheaper than an rv3 task).
- Cost estimate (no history for this body): the x8 routes dominate. Their in-place rebuild: sizer up to 1545 s
  (u8_v30 task 8, results/u8_v30/8/auto/log.txt), nextpnr ~110 s and bitstream ~300 s (u8edge_u8h/1 phases.txt), so
  ~35-45 min; the arms: OLD ~150-200 s an 80-race input, NEW ~40 s, B also NEW serial ~75 s and mscheck ~200 s, about
  4 inputs: ~20 min. ~65 min a task; time=210 = ~3x. Local x2 task 1: rebuild 1930 s + arms 6 min at load ~100.

## Local check (rf_task.sh, the farm body, run here; keep/local/, driver.log)
Bot node at load 70-106 on 16 CPUs, TMPDIR and RUNS on /tmp (on scratch, yosys hung in abc 3 times out of 3: 0 CPU at
synth step 19.2 for 10-15 min; on /tmp it synthesised in seconds). OLD = HEAD e4b2ad8af0 (race tools unchanged since
19e37d233d; the patch also applies at 02d825b848), NEW = + racefind.patch v4. CPU = user+sys of race_find and children.
| run | route (rv3 line) | inputs | races | status | margins (B) | old CPU / wall s | new CPU / wall s |
|---|---|---|---|---|---|---|---|
| t1 | binary_search s1 x2 (1), as-spec sdf 46615871, rebuild 1930 s | A:r3 A:r4 B | 60 | SAME | SAME (20 specs, 400 000) | 122.0 / 191.7 | 56.4 / 46.5 |
| neg | same inputs, RF_NEGCTL=1 (NEW seed 12346) | 3 | 60 | DIFFERS (every line) | DIFFERS 20/20 | 121.8 / 143.0 | 56.1 / 41.5 |
| neg2 | same, RF_NEGCTL=2 (NEW: pip sum x 1/n, not / n) | 3 | 60 | DIFFERS: race.txt SAME on all 3, margins DIFF | DIFFERS 20/20 | 121.2 / 153.8 | 56.2 / 34.8 |
| t1b | task 1 again, body 012de9a9 (t1: older RF_NEGCTL lines; final adds only a "B missing" row when there is no as-built route) | 3 | 60 | SAME | SAME (20, 400 000) | 120.6 / 153.7 | 56.5 / 40.3 |
| t5 | branchloop s1 p8 (5), sdf d4dd029b = the spec's (board_rebuild rc 1 only because the spec's FASM is 00000000; route= says rebuilt), rebuild 2892 s (1 CPU to 03:15) | A:r3 A:r4 B | 18 | SAME | SAME (6 specs, 120 000) | 32.9 / 41.5 | 15.8 / 13.4 |
- flow=SAME on every A input: OLD rerun = the sizer's own race.txt and specs (the in-flow run is deterministic).
- neg2 is why the body checks margins: a last-bit change in race_mc (the kind a careless rewrite makes) left every
  race.txt byte the same and changed every spec's margins; only mscheck.py saw it.
- Per input: t1 (20 races) OLD 37.8-42.0 CPU-s, NEW 17.2-19.5 at 2 workers, 19.4 serial (B); t5 (6 races) OLD 10.1-11.6,
  NEW 4.7-5.5. CPU ratio 0.46 (t1), 0.48 (t5), 0.41 on the 80-race dev input: with few races the route load (once in
  NEW) is a larger share. Walls are load-noisy (t1 OLD 46-73 s an input across t1 / neg / neg2 / t1b).

## What it is worth (extrapolated, not measured on the farm)
race_find + its race_mc processes: 1018 CPU-s of task 18's trace (unseen README, 21 % of the unseen CPU). At the ratios
measured here (0.41 on the 80-race dev input, 0.46 on binary_search's 20-race inputs) that is ~-550 to -600 CPU-s a
task 18, and the 2-core task's second core is used (wall ~0.2-0.25x). The farm check's rows give the real ratio on all
175 routes.

## Not shown
- The farm check has not run (not filed: the research agent files it). Locally 2 routes only (x2 binary_search, p8
  branchloop); no x4 and no x8 route rebuilt here (x8 only through the dev input, u8b_v30/18 round 3, not an rv3 route).
- Margins are compared bit for bit on B inputs (and the dev input) only; A inputs by race.txt / specs / rc bytes.
- The farm's Python: checked here on 3.12.3 only (sum() of floats is compensated from 3.12; OLD and NEW sum the same
  lists in the same order either way; the pool asks for fork explicitly, so 3.14's default start method does not apply).
- Error paths beyond those listed (a race_mc exception text differs; kill mid-run; a worker OOM).
- Nothing about circuits: race_find's outputs are unchanged, so no sizing, route or delay changes; nothing here was
  measured on the board.

## For the research agent
Commit keep/ files at the MANIFEST paths together (the request execs rf_task.sh, which applies racefind.patch and calls
mscheck.py), then file research/cluster/requests/racefind_v1.sh. Landing = git apply racefind.patch after status=SAME on
every task (DIFFERS anywhere stops it; NO-CHECK rows listed).

## STATE (final, 03:24 UTC)
- DONE. Local check: t1 SAME, t1b SAME, t5 SAME, neg DIFFERS, neg2 DIFFERS (margins only). All deliverables in
  $WD/keep/ (MANIFEST.txt). Nothing running. $WD/wt removed (worktree pruned); /tmp/bot/racefind/t1, t5 removed.
- Dev inputs and earlier checks stay in $WD/tmp (dev/race_in, mc/, err/, kill/); v1-v4 sources were in
  /tmp/bot/racefind/p3 (lost at 05:31; v4 = keep/racefind.patch applied to HEAD).
- Next (research agent): commit keep/ at the MANIFEST paths, file racefind_v1 (time=210, 175 tasks, cores=2, mem=32G).
