# M7: the rule's speed, exactly

Branch `npnr-m7` (local, nextpnr-xilinx worktree `runs/m7/npnr`), from `npnr-m6` (f59f67fc), 11 commits, each one
change with a one-line purpose, none changing what the rule or the race check decides:

| commit | item | purpose |
|---|---|---|
| `7873826e` | 1 | cheaper clean checks in INCR runs: changed pins looked up in tables / walks, read sets bucket-sorted, one table verdict per key run |
| `48e7e929` | 1 | level walks make each level when first read (lazy; a level depends only on the levels before it); levels shared, not copied, between a walk and its resumptions |
| `497fbd19` | 1 | earliest_disturbance reads a popped table's stops (`Table::stops`) and looks its targets up, instead of every entry |
| `dff84753` | 1 | starts_reaching's cones shared by all runs of an engine (same topology); read-set finish keeps the last key's bucket |
| `be1de80c` | 1 | rule units record their reads only in a run whose state is kept (a sensitivity run's are never replayed) |
| `463239de` | 1 | shortest_to reuses one per-thread distance buffer (was an O(pins) vector per call) |
| `cb3bc8c3` | 1 | path_to checks a short chain for cycles by search (a set past 64 links); extend keeps its work lists |
| `86c47468` | 4 | ArcTable::read takes a registered in-memory arcs.tsv first; fields split as string_views |
| `99a3680c` | 4 | race_find runs each race's Monte Carlo on CheckConfig::threads threads (its own Random(12345) each), entries in order; `RACE_THREADS` for race_cli |
| `ad676147` | 2 | the in-process round parses routed.json once: both bands' rules take the round's document (`netlist_of`) |
| `b9dd794d` | 4 | the round's race check reads arcs.tsv from memory (nextpnr's sizer hands its text over; rulec_round reads the file once) and runs its Monte Carlo on all the round's threads |

Patch: `repo/npnr/patches/m7/npnr-async-timing.patch` = `git diff e79c6b16 npnr-m7` (untracked; 23087 lines,
sha256 7561bf197c70d9ef20b23ca27a31fe2a91947b3124814490b681a9bd6486788c; vs npnr-m6: 17 files, +532 / -135).
Toolchains (`scratch/m7/build_m7.sh`, configured as build/m6, m6c), both at b9dd794d, `cells/verify/toolchain.sh`
all 10 patch fingerprints ok on both:
- `tc/m7` (flow build, build/m7): nextpnr sha256 8547707de939ad93f2153c72454fcc5d05a46380135093b4f5ffb863d795a491
- `tc/m7c` (-DRULEC_PY_COMPAT=ON, build/m7c): 1e6cb4b27c83fcde8f14fe036b25317c65a6a4f9f87dd77f2f83ca172fe606f4
  (the lanes ran b24b506bc83d9bc3b40b39fa2f5c4d616ad1f8441463be4255ce98f1fa6325d4: the same code, built before the
  last two commits were made, so its version string names 99a3680c; see "What is left").

**Result: horner x8's in-process round takes 35 s with 2 threads per band (M6: ~85 s, i.e. M5's 81 s rule stage
at 2 threads per band plus M6's 3.5 s races), and 38-46 s with 1 thread per band in the lane (M6: ~110 s; M5 with
the Python races: 232-247 s).  Every exactness check below is byte-identical.**
Predictions were written first (`scratch/m7/PREDICT.txt`); how they came out is at the end.

## Item 1: the sensitivity run (exact, same rows)

What the instrumented M6 run showed (horner x8 band 0.20, INCR, `runs/m7/prof/instr_hn`): level walks computed
203.1M entries, **89% of them in levels deeper than anything read in that run**; an equality cutoff would have
fired on 920 of 24 586 resumed levels (3.7%), so the "cutoff" that pays is not equality but laziness.  Clean
checks scanned whole tables / walks for a handful of changed pins; read sets (132.7M value reads, nearly all
unique) were sorted as one array; earliest_disturbance read 4.35G table entries of which 4.9% were stops.

- **Lazy level walks** (`48e7e929`): an `LWalk` holds its levels as `shared_ptr<const Level>` and the engine's
  configuration (`LazyWalk`: spec, selected pins, required pins, cap); `find(k, pin)` / `at` / `path_to` build
  levels up to k on demand with M4's resume code (level n's seeds rebuilt from level n-1's entries).  Exact because
  a level depends only on the levels before it and the graph is acyclic outside storage (build_graph throws
  otherwise), so no later level can change an earlier one.  A resumed walk shares its unchanged prefix levels
  instead of copying them; whole-walk reuse and adoption from a state only when the walk is `complete`; the cache
  charges levels as they are made.  State export freezes walks (no engine pointer).
- **Clean checks** (`7873826e`): a View keeps its changed pins as a sorted list; table / walk cleanliness looks
  them up (binary search) when that is cheaper than the scan; `Reads::finish` sorts by bucket (key) then pin —
  the same (key, pin) order; `unit_clean` decides each run of equal keys once.
- **earliest_disturbance** (`497fbd19`): `Table::stops` (indexes of stop entries, built in Timing::walk); a popped
  table's targets are looked up and its stops iterated, instead of every entry (same hit, same pushes; the heap
  orders pops by (t, pin) whatever the push order).
- Smaller: starts_reaching cones cached per engine (topology only; its truncation side effects replayed),
  reads recorded only in kept runs, shortest_to's buffer, path_to's cycle check, extend's work lists.

Time, horner x8 band 0.20 (`rulec_size --mode incr --threads 2`, the compat flags, M4's inputs
`runs/rulec4/horner`, desktop load 5-7; `runs/m7/prof/*/rule_0.20/timing.txt`):

| build | total | base | sensitivity wall / cpu | per sens run (cpu) | verify (15 runs) |
|---|---|---|---|---|---|
| M6 f59f67fc (+ counters) | 108.4 s | 8.5 | 79.5 / 158.6 | 683.7 ms | 18.5 |
| + clean checks | 96.1 | 8.2 | 71.1 / 129.6 | 558.6 | 14.8 |
| + lazy levels | 38.0 | 2.8 | 29.2 / 58.3 | 251.4 | 4.7 |
| + ED stops | 30.3 | 2.7 | 21.7 / 43.4 | 187.0 | 4.5 |
| HEAD (all of item 1) | 26.4 | 2.9 | 16.7 / 33.1 | 142.5 | 5.3 |

At every step the six output files (sizes.vh, lines.tsv, negative_sized.tsv, verify.txt, report.txt, sens.tsv)
are byte-identical to M6's.  In the round (offline compat rulec_round on rcsz/hn_a r5, 1 thread per band), band
0.20's engine cpu went base 8.34 -> 3.13 s, sensitivities 148.19 -> 37.11 s, verify 6.29 -> 1.66 s.  Countloop's
band 0.20 in the lane, r3: sensitivities 19.59 -> 10.76 s for 219 runs (89 -> 49 ms per run).

**Exactness** (`scratch/m7/corpus7.sh`: data/rulec4's corpus4 with the M7 binary; CHECK mode, every 8th
sensitivity run also run FULL and compared row for row; 1 thread; `--py-round --line-order cpython --set-order
cpython`; each round both bands and the merge; compared with the Python's files (rulec_cmp.py vs ref2), cmp4.py's
verify rows and deps, and byte for byte with M4's pass A files (14 per round)):
- `497fbd19` (bin c1): **58 / 58 rounds fully SAME** (57 countloop rounds + horner x8): OUTCOME=SAME,
  EXACT=SAME(8), both bands VERIFY=SAME DEPS=SAME, M4=SAME(14) (`runs/m7/corpus_c1/summary_*.txt`).
- HEAD's rulec_size (bin c2, all of item 1): **58 / 58 rounds fully SAME**, the same five verdicts
  (`runs/m7/corpus_c2/summary_*.txt`).
- Flow semantics unchanged (`scratch/m7/flow7.sh`: rulec_size with the flow's semantics — full precision,
  canonical orders — INCR, 1 thread, M6's binary vs HEAD's on the same rounds, both bands + merge, the 14 files byte
  for byte): **40 countloop rounds FLOW=SAME(14)**, 0 differences (`runs/m7/flow_c2/summary_*.txt`; their band runs
  have the corpus runs' run counts but for 3 verify-run counts, flow vs compat rounding, so they ran on full inputs).
  The other 17 countloop rounds did not run: runs/cyc, runs/cyc4 and runs/rcsz were deleted by another session's
  cleanup (~16:55-17:08 UTC) while the check ran (2 FAILED "cannot open" mid-round, 15 skipped).  **Horner in flow
  semantics is not checked**: its routed JSON (runs/rulec3/horner_u8, the target of runs/rulec4/horner's symlink) was
  deleted too, and rulec_size then runs silently without a netlist (221 runs instead of 248); the two binaries agree
  on that degraded input (FLOW=SAME(14)), which proves nothing about horner.  No other horner round with an xray SDF
  is left on disk to redo it.
- And in the round: offline flow rulec_round (M6 vs M7) on M5's cl_fk r3-r4: every file of both rounds equal to
  cl_fk's and to M6's offline run (only the run's own paths and times differ in the text headers).

## Item 3: threads

Thread scaling, horner band 0.20, HEAD (`scratch/m7/threads7.sh`, files SAME at every count; a short 4-core
measurement):

| threads | total | sensitivity wall | speed-up | sens cpu | base | verify |
|---|---|---|---|---|---|---|
| 1 | 38.5 s | 29.0 | 1.00x | 28.9 | 3.3 | 4.3 |
| 2 | 26.4 | 16.7 | 1.74x | 33.1 | 2.9 | 5.3 |
| 3 | 22.2 | 11.9 | 2.43x | 35.2 | 3.6 | 4.7 |
| 4 | 19.6 | 9.6 | 3.02x | 36.2 | 3.5 | 4.7 |

Cpu per run grows 25% from 1 to 4 threads (memory bandwidth, the loaded desktop).  The serial part of a band
(read + graph ~1.2-1.7 s, base ~3 s, verify ~4.5 s here, 1-2 s in the lane's rounds) is now a third of a band's
wall at 2 threads and bounds a band at ~8-10 s whatever the threads.

Sharing between the bands' base runs: not done, and little to gain.  The two bands run at once already (one band
per thread pair).  Their corner SDFs differ on nearly every arc (every delay is scaled per band), so no table,
walk, ED or unit result can be shared; what is weight-free is the parse (now shared, item 2), the graph topology,
starts_reaching's cones and the S orders — together about 1-2 s of a band's 30 s.  The race check, which runs
after both bands, now takes all the round's threads (`b9dd794d`).

## Item 2: state across rounds

Done (minimal): the round parses routed.json once (`ad676147`): size_io, corner_sdf and both bands' rules read
the same document (before, each band re-parsed it: ~0.3 s cpu per band on horner).  Exact by construction (the
same text, the same parser); the lanes below are byte-identical.

Not done: keeping the graph and the base run's state across rounds.  The next round's graph is a different graph
(the proposal adds or removes chain elements, so pin ids, region ids and unit indexes all shift), and every state
object (tables, walks, units, ED memos) is keyed by them; carrying state over means a pin map plus re-keying every
read set, and in the compat build the S orders depend on CPython's set iteration over the new names, so a carried
walk is not always the walk the new graph's order would build.  With item 1 the base run is 3-4 s of a 35-45 s
round and the sensitivity runs (which a carried base state would not make cheaper unless their own results were
carried too) are most of it, so this is no longer where the time is.

## Item 4: the races

- `86c47468`: ArcTable::read uses the in-memory text when one is registered for the path; fields split as
  string_views (same rows, keys, indexes).
- `99a3680c`: race_find runs all races' Monte Carlo first, on `threads` threads (each race_mc is a function of its
  spec and the read-only tables, with its own Random(12345)), the lowest-index exception rethrown as the sequential
  loop would, then builds the entries in order.  race_cli check reads `RACE_THREADS`.
- `b9dd794d`: nextpnr's sizer keeps the arcs.tsv text it writes (`SizerXray::arcs_text`) and hands it to
  run_round, which registers it for the race check (dropped after, also on exceptions); rulec_round (offline)
  reads arcs.tsv once and hands it over the same way (`--arcs-file`: the old path).  The round's race check gets
  `threads x bands` threads (the band threads are done by then).

Exactness: `scratch/m7/race7.py` re-ran M6's race corpus (all 93 rounds with a race.txt in runs/{cyc,cyc4,m5,rcsz})
with M7's race_cli_compat and race_cli (`RACE_THREADS=2`), each in a fresh copy as data/m6/corpus.py makes it, and
compared with M6's own outputs (race.txt, racek.txt, race_pad.txt, specs/*, ca/rule/{sizes.vh,negative_sized.tsv},
race_lines.txt): **compat 93 / 93 SAME, flow 93 / 93 SAME** (`runs/m7/race/result.tsv`).  In the lanes every
race file of r3-r5 is SAME.

Time: the Monte Carlo is ~65% of a race check's cpu (CPython's gauss: cos / sin / log), so the in-memory arcs
matter less than the threads.  One countloop race check (race_cli): 2.45 s at 1 thread, 1.75 s at 2.  In the
rounds: countloop lane r3-r5 2.14 / 1.61 / 1.99 s (cl_m6c) -> 1.08 / 1.20 / 1.46 s (cl_m7c); horner r5 offline
4.13 s (M6) -> 3.36 s (1 thread per band, 2 MC threads) -> 2.42 s (2 per band, 4 MC threads); horner lane r3-r5
2.06 / 2.13 / 2.04 s (hn_c, M5 with research's Python by bash: 124 / 136 / 141 s).

## Item 5: graph from nextpnr's memory

Not done.  After items 1-4 the parse-and-build part of a horner round is the round's json stage (0.28 s) plus each
band's corner SDF text (0.6-0.7 s) and graph build (~1-1.5 s, bands in parallel): about 2 s of a 35 s round.

## The lanes (compat build tc/m7c = b9dd794d, research 08a7630309 in runs/m5/res, in-process, 1 thread per band)

`scratch/m7/queue_m7.sh` (lane_m7.sh = data/m6/lane_m6.sh with its bulk in runs/m7), then cmp_round.py --final
against the reference lane:

| lane | final sdf | fasm | routed.untrimmed (w/o creator) | reference | cmp_round | fallbacks |
|---|---|---|---|---|---|---|
| cl_m7c countloop s1 | **254909f6** | **e4aa7797** | 0feef0b0 (**1ca3114c**) | cl_m6c: 254909f6 / e4aa7797 / ed42478b (1ca3114c) | **VERDICT SAME (0 differences)** | 0 (5 ok) |
| hn_m7c horner s2 x8 | **5378bc4f** | **d6e347d7** | 6a1f9598 (**2996f77e**) | hn_c: 5378bc4f / d6e347d7 / 8192d1a4 (2996f77e) | **VERDICT SAME (0 differences)** | 0 (5 ok) |

(routed.untrimmed's raw md5 differs only by line 2, the build's version string.)

Round times in the lanes (total wall / cpu, s; rule and race stages inside):

| round | cl_m6c | cl_m7c | hn_c (M5) | hn_m7c |
|---|---|---|---|---|
| r1 | 36.2 / 68.6 | 17.1 / 30.9 | 131.6 / 247.9 | 46.3 / 83.4 |
| r2 | 27.8 / 50.7 | 15.5 / 28.5 | 105.9 / 210.1 | 38.2 / 73.8 |
| r3 | 28.5 / 50.4 (race 2.14) | 15.8 / 28.7 (race 1.08) | 231.7 / 337.0 (race 124.0) | 40.2 / 75.6 (race 2.06) |
| r4 | 30.4 / 57.4 (race 1.61) | 16.2 / 28.6 (race 1.20) | 241.9 / 345.7 (race 136.0) | 39.5 / 76.3 (race 2.13) |
| r5 | 30.8 / 51.9 (race 1.99) | 17.5 / 31.1 (race 1.46) | 247.1 / 351.4 (race 141.0) | 40.8 / 77.6 (race 2.04) |
| all rounds | 153.9 | 82.3 | 958.2 | 205.2 |
| lane | 423 s | 348 s | 1225 s | 606 s |

(Lane wall is load-dependent: cl_m7c ran while my offline checks also ran.)

Offline (`scratch/m5/offline.sh` with M7's binaries; 1 thread per band unless said):
- flow rulec_round, M5's cl_fk r3-r4: M6 29.4 / 36.2 s -> M7 17.0 / 17.9 s per round; every file SAME as cl_fk's.
- compat rulec_round_compat, rcsz/hn_a r5 (horner x8): M6 176.9 s -> M7 51.3 s; **2 threads per band: 35.3 s
  (rule 32.6 wall, race 2.42)**; r5 every file SAME as hn_a's, race_lines.txt SAME.

## What is left

- earliest_disturbance is now the largest single cost of a sensitivity run (21% of its cpu, perf on HEAD): its memo
  is never reused in a sensitivity run (one dirty table among those its search read invalidates it); an
  incremental ED (re-run from the first dirty pop) would be the next exact lever.  Then clean checks (unit_clean +
  table_clean ~14%), walk find / extend (~11%), malloc (~8%).
- The serial part of a band (base ~3 s, verify, read + graph, corner SDF) caps a band at ~8-10 s.
- Item 2 beyond the shared parse and item 5 (above).
- The lanes ran the tc/m7c binary built at 15:37 UTC from the worktree holding exactly b9dd794d's code (its
  version string says 99a3680c, the commit then checked out; sha256 b24b506b..., kept as
  `runs/m7/bin/nextpnr-xilinx.m7c-lanes`); tc/m7c was relinked at HEAD afterwards (only the version string changes).
- A hazard found on the way: rulec_size with a missing `--json` file runs without a netlist and says nothing
  (pre-existing behaviour, M4's read_netlist).  A deleted input then gives a plausible-looking, different result.
- Horner in flow semantics (above): to redo when a horner round with its xray SDF exists again.

## Predictions vs results (PREDICT.txt, 14:20 UTC)

- P1b horner sensitivity run 642 -> 300-400 ms: **142-187 ms** (lazy levels cut more than predicted: 89% of the
  walk entries were never read).  Countloop 109 -> 75-90 ms: ~49 ms in the lane (M6's lane 89 ms).
- P1c exactness: as predicted (58 / 58, M4 SAME).
- P3a 1.8 / 2.4 / 2.9x: 1.74 / 2.43 / 3.02x.  P3b band sharing < 2 s: agreed, not done.
- P2a base run served from the previous round: not done (see item 2).  P2b lanes SAME: as predicted.
- P4a horner race 3.5 -> ~1.3 s: 2.0-2.4 s (the Monte Carlo, not the arcs read, is the cost).
- Item 5 not reached: as predicted.
- Target: predicted 60-80 s; **35 s** at 2 threads per band, 38-46 s at 1.

## Files
- `scratch/m7/`: PREDICT.txt, NOTES.txt (the day's log), build_m7.sh, corpus7.sh, corpus_run.sh, race7.py,
  threads7.sh, offline7.sh, lane_m7.sh, queue_m7.sh, hunks.py (to split commits).
- `runs/m7/`: npnr (the worktree), bin (rulec_size base = M6, c1 = 497fbd19, c2 = HEAD; M6's rulec_round /
  race_cli copies; s4/ = HEAD's rulec_round, race_cli), prof (timings, perf), corpus_c1 / corpus_c2, flow_c2, race,
  off (outputs only), thr_s4, cl_m7c, hn_m7c (pruned with npnr/tools/prune_lane.sh: outputs.md5 keeps the md5 of
  every route file; logs, rounds, cmp kept), queue.log.  About 0.8 GB.
- Inputs the checks read that are gone since (deleted by another session's cleanup at ~17:00 UTC): runs/cyc,
  runs/cyc4 (the countloop corpus rounds), runs/rcsz (hn_a, the horner offline reference).  runs/rulec4 (ref2, A,
  horner), runs/m5/res, runs/m5/cl_fk, runs/m6/cl_m6c and runs/m5/hn_c were still there at 17:20 UTC.
