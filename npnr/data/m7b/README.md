# M7b: M5b's round (research a3cb05fa07 + R1 1-3, the verdict gates) with M7's exact rule-engine speed-ups

**Branch `npnr-m7b`** (local, nextpnr-xilinx worktree `runs/m7b/npnr`, never pushed), made from `npnr-m5b` (fa4b9d09):

| commit | what |
|---|---|
| `ff5d4b2e` | merge `npnr-m7` (b9dd794d) into `npnr-m5b`: conflicts and resolutions below |
| `de2d5fef` | `git cherry-pick -x` of npnr-v34b's `a4c6e9c9`: research R1 item 2 (racemc_sd0) in the C++ race check (same patch-id, dfd73861, so a later merge with v34b takes it once) |
| `5986d284` | the missing-JSON fix, its own commit, the same change in effect as v34b's `30f6294a` |

**npnr-m5b is not on npnr-m6.** It is made from `npnr-m5` (f5d7eda6); `npnr-m7` is on `npnr-m6`.  So the merge brings M6
too (685ce2e9, f59f67fc: the race check in C++, which is the round's default; `NEXTPNR_SIZER_INPROC_RACE=script` keeps
research's Python by bash, M5b's path).  That is why R1 item 2 had to be ported to C++: without it, M6's
`race::check_race_rev` knows only f095e385ee's and 08a7630309's race scripts, and every round at research R1 that runs
the races (round 3 on, or a clean round) would have fallen back to the Python step.

Patch: `repo/npnr/patches/m7b/npnr-async-timing.patch` = `git diff e79c6b16 npnr-m7b` (untracked; 24849 lines, sha256
`8704c2e948f036304825733b71b211b504bb2d004245ab835609119f73de9603`; scrub grep empty).  Against npnr-m5b: 26 files,
+3733 / -134 (M6's race files most of it); against npnr-m7: 26 files, +1884 / -128 (M5b's).

Toolchains (`scratch/m7b/build_m7b.sh`, new build dirs `build/m7b`, `build/m7bc`, build/dev's cmake line, -j2, nice 10;
each about 6 minutes from scratch), both from 5986d284's tree (clean worktree):
- `tc/m7b` (flow build): nextpnr sha256 `965a37d25437ced1b5ddf555694ebd4cc4d142f260801bb36cb199e7a43d3c57`
- `tc/m7bc` (`-DRULEC_PY_COMPAT=ON`): `9783e24a326158611d85c655121de7fd5a5974e274f28ba0abbf740830859114`
- `TC=tc/m7b cells/verify/toolchain.sh` and `TC=tc/m7bc ...`: rc 0, all 10 patch fingerprints ok, with claude/npnr's
  toolchain.sh and with resR1's (`runs/m7b/toolchain_{m7b,m7bc}_{repo,resR1}.txt`).
- The standalone tools (`make` in `runs/m7b/npnr/xilinx/rulec`: rulec_size, rulec_round, rulec_round_compat, rulec_cli,
  race_cli, race_cli_compat, rulec_round_test, rulec_size_test) are built from the same tree.

## The merge: conflicts and resolutions

Textual conflicts (three build files), each resolved so both sides hold:
- `family.cmake`, `rulec/Makefile`, `rulec/.gitignore`: both source lists (M5b's `rulec_verdict.cc`; M6's `race_*.cc`, and
  `race.h` / `race_util.h` in HDRS), both sets of test drivers (race_cli / race_cli_compat; rulec_round_test /
  rulec_size_test), both `clean` lines.  The same resolution as v34b's merge of npnr-m5b (24dbf496), minus v34's
  NPNR_TEST_HOOKS.

Semantic conflicts (auto-merged text that was wrong or stale):
- `rulec_verdict.cc` did not compile: M5b's rule S helper `Ctx::ed_to_f` calls `ed_compute`, whose signature M7's
  497fbd19 extended by the sorted list of the targets (M7 looks a popped table's targets up instead of scanning it).  It
  now passes `{target}`; M7's lookup path and the full scan give the same hit (M7's own check), and check 1 below shows
  the rows unchanged.
- The race check: M5b's comments ("the round runs research's race scripts; nothing to port") were true of M5b alone.
  With M6 in, the C++ port is the default, so R1 item 2 is in C++ (de2d5fef = v34b's a4c6e9c9: sd = 0 gives z "inf"
  only for a positive mean, else "degenerate", an unparsed line, so an R! row; `check_race_rev` accepts a3cb05fa07 + R1
  2's four race scripts: FNV-1a 64 of resR1's race_find / race_mc / race_kappa / race_pad equal the table's).  The
  comments on RACE_SCRIPT, REV[] and the race stage say which path does what.  `NEXTPNR_SIZER_INPROC_RACE=script` still
  runs M5b's RACE_SCRIPT (size_step.sh 38-56 with the --failed R! rows), unchanged.

Read and kept as merged (M7's caches against what M5b's new rows depend on):
- **Reads recorded only in kept runs** (M7 be1de80c): only the base run (kind 0) and verify runs (kind 2) keep a state
  (`Engine::one`); sensitivity runs never did replay from their own reads.  M5b's new work (rule S, rule Ch / hold_delta
  inside rule C, the gap triage, rule Ix, the exit codes) is not in a memoized unit: rule S and rule C run in every run,
  the triage only in the base run.  So nothing M5b's INCR needs went unrecorded; CHECK mode (every 8th sensitivity run and
  every verify run also FULL) found 0 differences on 348 compared runs (check 1).
- **Lazy level walks** (M7 48e7e929): rule S and the triage run before the base run exports its state (rulec_rules.cc),
  so a walk they read is still extendable; neither reads walk levels directly (rule S / Ix use tables and
  earliest-disturbance searches).
- **starts_reaching's shared cone cache** (M7 dff84753): the triage's `rule_i_cross` calls `topo.starts_reaching`, which
  now goes through the cache (topology only; its truncation side effects replayed).
- **shortest_to's per-thread buffer** (M7 463239de): M5b's `hold_delta` has its own Dijkstra over the graph's arcs and the
  false arcs (R1 item 3); it does not use shortest_to.
- **The one-parse netlist** (M7 ad676147): run_band's bd_link_dc and ack-cut refusals (M5b) scan the graph built from
  `netlist_of(docp)`, the round's own document.
- **arcs.tsv from memory** (M7 b9dd794d): line_size.cc's M5b refusal (unresolved routing elements, single ports with no
  net) returns before `arcs_text` is set; the race check reads the text only in the C++ path.

## The missing-JSON fix (5986d284)

`read_netlist()` returns an empty netlist (present = false) when the JSON is neither in memory nor on disk.
- `rulec_size_cli.cc` and `rulec_cli.cc`: v34b's text; `--json` given but missing exits 2 (tested: both rc 2).
- `rulec_round.cc`: the bands take M7's one-parse netlist (`netlist_of`), which is always present, but `!nl.present` now
  throws `RoundUnsupported("routed JSON ... missing")`; the test hook `NEXTPNR_SIZER_INPROC_FAIL=R:nojson` /
  `rulec_round --fail nojson` reads an absent path with read_netlist, as on v34b.  Tested on tm_r4 r4: `--fail nojson`
  rc 3 "UNSUPPORTED: routed JSON .../routed.json.absent-for-test missing"; the control rc 0, clean 0
  (`runs/m7b/nojson`).
- On a later merge with v34b, run_band's one line will conflict (v34b: `read_netlist(json_path)`; M7b:
  `nojson_test ? read_netlist(json_path) : netlist_of(docp, json_path)`): take M7b's.

## Checks (predictions in `scratch/m7b/PREDICT.txt`, written 18:50 UTC before any result)

### Inputs: most of M5b's check-1 inputs are gone
Deleted since M5b (bulk cleanup): runs/cyc, runs/cyc4, runs/rcsz, runs/m5/hn_*, the corner SDFs of runs/m5b/ref*, and
every horner route.  Left with a route: `runs/m5b/in/{tm_r1, tm_r4, tm_r1_dead, rv_t0..t3}` (tm_r3_sneg's JSON link is
broken), and M5's countloop s1 lane rounds `runs/m5/cl_fk/lane/sizer/bq_countloop_1/r1-r4` (r4's routed.json is
rv_t0's).  Check 1 therefore compares M7b with M5b's own binaries (built from fa4b9d09 in runs/m5b/npnr) on these
inputs, and with research's reference rows where they survive (refR1 tm_r1, refR1x tm_r1_dead, refRV rv_t0..t3).
The corner SDFs were regenerated with M7b's `rulec_round --corner --m36` (`runs/m7b/c1/in`): md5 equal to M5b's
recorded inputs (`bulk_deleted.md5`, ref/tm_r1) on all 6 inputs that have a record, both bands (tm_r4 has none).

### 1. Compat semantics: M7b = M5b byte for byte (P1a-P1e: all held)
- **rulec_size, compat build semantics** (`--py-round`, CPython orders, `--mode check --check-every 8`, 1 thread, both
  bands + merge; `scratch/m7b/check1_m7b.sh`, `runs/m7b/c1_cmp.txt`):
  - tm_r1, tm_r4, tm_r1_dead: 16 files each, **0 differ** from fresh M5b (fa4b9d09) runs on the same SDFs.
  - rv_t0..t3: 16 files each, the only difference is report.txt's line naming the corner SDF's path (M5b's rcRV
    outputs, made from fa4b9d09, read the deleted ref SDF; mine is the regenerated one, same md5).
  - CHECK mode: 22 / 20 / 22 / 58 x 4 runs compared with FULL, **0 differ**.
  - Against research: tm_r1 (refR1), tm_r1_dead (refR1x), rv_t0..t3 (refRV): OUTCOME SAME, EXACT SAME (8), VERIFY and
    DEPS SAME in both bands, verdict 2 / 2, as M5b.
- **INCR = FULL, threads 1 = 2** (`scratch/m7b/incr_m7b.sh`, `runs/m7b/incr.txt`), compat and flow semantics, both
  bands + merge, 16 files each:
  - tm_r1, tm_r4, tm_r1_dead: compat FULL, INCR 1 thread, INCR 2 threads = the CHECK run; flow FULL = INCR 2 threads =
    INCR 1 thread.  0 differ in all 15 comparisons.
  - rv_t0: compat INCR 1 and 2 threads = the CHECK run; flow INCR 2 threads = 1 thread.  0 differ.
- **M5b's negctl** (`scratch/m5b/negctl_m5b.sh`, TEST_R=runs/m5b/in/tm_r4, round 4, RES_DIR=resR1, M7b's
  rulec_round_test):
  - With `NEXTPNR_SIZER_INPROC_RACE=script` (M5b's race path): `runs/m7b/negctl_script.txt` is **identical** to M5b's
    `runs/m5b/negctlF.txt` (3 controls, 12 / 12 PASS, the same rows).
  - With the default C++ races (`runs/m7b/negctl_cxx.txt`): the 9 rule faults PASS with the same rows, the controls are
    clean.  The 3 race faults (race_find / race_pad / race_kappa made to exit 1 in a copy of research's tree) are
    refused, rc 3: "UNSUPPORTED: ...: race scripts of none of a3cb05fa07 + R1 2, ..." (`check_race_rev` sees the
    changed scripts; in the flow the round falls back to the bash step, which runs those scripts and gates).  Fail-closed,
    as predicted, but not the same rows: the C++ races' own R! path is not exercised by M5b's harness.
  - The C++ and Python race outputs of the clean controls (none_kappa 33 files, none_race 32 files): no difference;
    inproc.txt: "races in C++ (exact decisions; research race scripts a3cb05fa07 + R1 2): 12 race(s), 0 row(s)".
- **M5b's review** (`bash scratch/m5b/review_m5b.sh`, tm_r4 r4): `runs/m7b/review.txt` **identical** to M5b's
  `reviewF.txt` (6 / 6 PASS).
- **Offline rounds, M7b (C++ races) vs M5b (research's Python races)** (`scratch/m7b/cmp_rd.sh`: every round file but
  inproc.txt, ca_*.txt, sizer.log and the timing files): compat cl_fk r4 (51 files) and tm_r4 r4 (37), flow cl_fk r4,
  tm_r4 r4 and cl_fk r1 (21): **no differences**, race files, verdict, lines, report and verify included.
- **The missing-JSON fix**: see above (P1e held).

### 2. Speed (P2: held; horner 4x in cpu, as predicted)
Load during these countloop / test_memory timings 6-9 (other helpers' lanes); `nice -n 10`.  Offline rounds (`rulec_round`, the lane's
environment, `--threads 1` = one thread per band, 2 bands in parallel = 2 cores; `scratch/m7b/time_m7b.sh`,
`runs/m7b/time_A_table.md`):

| round | M5b wall s | M7b wall s | x | rule stage wall M5b -> M7b | race stage M5b (bash) -> M7b (C++) |
|---|---|---|---|---|---|
| flow countloop r1 (cl_fk) | 34.4 | 22.1 | 1.6 | 33.7 -> 21.5 | 0 -> 0 (no race stage) |
| flow countloop r4 (cl_fk) | 60.5 | 21.3 | 2.8 | 28.5 -> 19.2 | 31.5 -> 1.4 |
| flow test_memory_10 r4 (tm_r4) | 13.9 | 3.6 | 3.9 | 3.1 -> 2.5 | 10.5 -> 0.8 |
| compat countloop r4 | 69.0 | 20.7 | 3.3 | 33.2 -> 18.8 | 35.3 -> 1.2 |
| compat test_memory_10 r4 | 15.1 | 2.5 | 6.0 | 3.5 -> 1.6 | 11.3 -> 0.6 |

One band alone (`rulec_size`, flow semantics, INCR, band 0.20; `runs/m7b/c2`, wall from /usr/bin/time):

| input | M5b 1 thread | M7b 1 thread | M5b 2 threads | M7b 2 threads |
|---|---|---|---|---|
| countloop r1 | 31.5 s | 14.0 s (2.25x) | 23.3 s | 9.8 s (2.37x) |
| countloop r4 | 29.7 s | 15.5 s (1.9x) | 17.1 s | 8.5 s (2.0x) |

For reference, the same runs with M6's rulec_size (npnr-m6) and M7's (npnr-m7), right after: countloop r1 27.1 -> 14.2 s
(1 thread), 19.0 -> 9.4 s (2 threads); r4 23.9 -> 10.6 s, 13.5 -> 7.2 s (`runs/m7b/time_D.txt`).  So M7's speed-up
carries over: M7b's per-sensitivity-run cpu on countloop r1 is 50.7 ms, M7's 50.5 ms (M5b 114.4, M6 100.7).  On
countloop r4 back-to-back pairs gave M7 17.2 / 15.0 s and M7b 16.9 / 16.7 s (load 8): within noise to ~10 %, the extra
being M5b's rule S / triage / hold_delta work, which M6 -> M5b also adds (23.9 -> 29.7 s).  Peak memory per band falls too: 565 -> 418 MB (countloop r1, 1 thread).

Where M7b's time goes (countloop r4, band 0.20, 1 thread):
- per band: read + graph 0.7 s, base run 1.4 s, 216 sensitivity runs 12.9 s (59 ms each, of which tighten's rules 46 ms;
  rule E 3.3, A'/A'm 3.2, A'j 1.9, level walks 0.9), 2 verify runs 0.2 s.  Sensitivity runs are ~89 % of the band
  engine's cpu, the base run ~9 %.
- `perf` (sudo perf record -p, dwarf call graphs; `runs/m7b/prof/cl4_m7b.data`), inclusive: rule H's units 46 %,
  of which `earliest_disturbance` / `ed_compute` 38 % (24 % self); `unit_clean` 18 % (`View::table_clean` 15 % self);
  rule A 10 %, rule F 6 %, rule E 5 %, `shortest_to` 5 %, rule I 4 % (its cross check 3 %), rule S 4 %, the gap triage
  3 %.  So the next target is rule H's earliest-disturbance search and the clean checks of popped tables, as M7 found.
- the race stage is now ~1 s (C++), it was 10-35 s with research's Python; the round's wall is now the rule stage.
- the lane (check 3): test_memory_10's 4 in-process rounds took 3.5 / 2.7 / 2.8 / 3.3 s ("seconds" in info.txt), M5b's
  compat lane tm_cR1f 10.9 / 7.6 / 16.2 / 16.3 s; the whole lane 189 s wall vs tm_cR1f's 338 s (the rest is nextpnr's
  place and route, which M7b does not change, under a different load).

### Horner x8: a second lane, and its rounds offline
No horner input survived on disk, so I ran one more compat lane (`scratch/m7b/queue_hn_m7b.sh hn_c7b`): horner x8 seed 2,
research's own spec `resR1/research/data/suite/board/u8s1/horner_s2.spec` (its SDF 5378bc4f, FASM d6e347d7), `tc/m7bc`,
`NEXTPNR_SIZER_INPROC=1 NEXTPNR_SIZER_XRAY_KEEP=1`, research R1, under the lock.  Its base, M5b's `runs/m5b/hn_cA`
(tc/m5bc built at b30d05b1, research a3cb05fa07 without R1), is the only M5b horner lane left.
- rc 0; 5 rounds short 47 / 12 / 32 / 4 / clean 0, the same as hn_cA (and hn_fA, hn_pA); 0 in-process failures.
- final sdf `5378bc4f`, fasm `d6e347d7`, routed.untrimmed without creator `2996f77e`: **equal hn_cA's** (and the spec's).
- `runs/m7b/hn_c7b.cmp`: all 5 rounds' routed.json and the final routed / routed.untrimmed JSONs **equal hn_cA's**
  (outputs.md5, with hn_cA's creator line "Version 0.9.2-163-gb30d05b1": the one that reproduces its recorded md5s); the
  .bit differs in its header only (fasm equal).  221 kept round files compared: 19 differ, all text: inproc.txt (the
  research rev line "a3cb05fa07 + R1 1-3 ... checked: yes" vs "a3cb05fa07 checked: yes", and times), ca_*.txt (times,
  the lane's path) and xray.log seconds.  So on horner s2, R1 1-3 change nothing and M7b at R1 gives M5b's routes (at a3cb05fa07).
- In-lane round times, M5b hn_cA -> M7b hn_c7b (inproc.txt; different loads: hn_cA ran under its own load):

| round | rule stage wall s | race stage wall s | round total s | band 0.20 engine cpu s (base / sens / verify) |
|---|---|---|---|---|
| r1 | 198.5 -> 51.2 | 0 -> 0 | 198.6 -> 51.4 | 163.7 (8.4 / 134.0 / 21.2) -> 40.7 (4.0 / 32.2 / 4.5) |
| r2 | 167.1 -> 35.1 | 0 -> 0 | 167.3 -> 35.2 | 164.0 (7.6 / 152.1 / 4.3) -> 32.9 (3.3 / 28.4 / 1.2) |
| r3 | 199.0 -> 36.7 | 66.3 -> 1.8 | 265.6 -> 38.6 | 176.6 (9.6 / 161.3 / 5.7) -> 34.6 (3.8 / 29.6 / 1.3) |
| r4 | 190.6 -> 33.8 | 78.2 -> 1.7 | 268.9 -> 35.7 | 179.4 (9.2 / 164.1 / 6.2) -> 31.7 (3.6 / 27.0 / 1.1) |
| r5 | 181.8 -> 30.4 | 92.6 -> 1.6 | 274.6 -> 32.2 | 173.7 (9.5 / 157.7 / 6.4) -> 28.9 (2.9 / 24.8 / 1.1) |

  The whole lane: 2273 s (hn_cA) -> 560 s wall.  The rule stage is 4-6x faster on horner (P2 said ~4x), the races 37-57x.
- Offline, the lane's kept rounds r1 and r4 (`time_m7b.sh H`, `runs/m7b/time_H_table.md`; `--threads 1`, 2 cores; M7b
  ran first at load 1.6-4.3, M5b after at 5-8, so the cpu column is the fairer one):

| round | M5b wall / cpu s | M7b wall / cpu s | x (cpu) | rule stage cpu M5b -> M7b | race stage wall M5b -> M7b |
|---|---|---|---|---|---|
| flow horner r1 | 167.6 / 315.0 | 44.6 / 81.7 | 3.9 | 314.3 -> 80.5 | 0 -> 0 |
| flow horner r4 | 189.6 / 329.9 | 40.5 / 77.3 | 4.3 | 259.4 -> 72.6 | 58.0 -> 2.6 |
| compat horner r4 | 189.1 / 329.9 | 40.9 / 78.8 | 4.2 | 263.7 -> 74.7 | 55.3 -> 2.1 |

  M5b vs M7b outputs of these rounds (`cmp_rd.sh`): 21 / 51 / 51 files, no difference.  Per band (r1, band 0.20):
  base 6.8 -> 3.5 s cpu, 232 sensitivity runs 119.4 -> 27.4 s, 15 verify runs 18.9 -> 4.2 s; peak memory 3.5 -> 2.9 GB
  per round process.  Sensitivity runs are ~78 % of M7b's band engine cpu on horner r1 (85 % on r4), so they remain the
  place to look next.

### 3. One lane: test_memory_10 s2 at research R1, compat (P3: held)
`scratch/m7b/queue_m7b.sh tm_c7b`: M5b's lane script (`scratch/m7b/lane_m7b.sh`, bulk in runs/m7b), spec
`resR1/research/data/suite/board/tree/test_memory_10_s2.spec`, `tc/m7bc`, `NEXTPNR_SIZER_INPROC=1`, under the
desktop's lock, nice 10.  Compared with M5b's compat lane at R1, `runs/m5b/tm_cR1f` (tc/m5bc, fa4b9d09):
- rc 0; rounds short 4 / short 5 / short 7 / clean 0, the same as tm_cR1f; 0 in-process failures (no "IN-PROCESS ROUND
  FAILED" in pnr.log).
- final sdf `3c8dff51`, fasm `e6c198cc`, routed.untrimmed without its creator line `35e445d7`: **all equal tm_cR1f's**.
  The bitstream's .frames are equal (4b54cad5); the .bit differs in its header (build time), as tm_pR1's and tm_cR1f's do.
- `scratch/m7b/cmp_lane_m7b.py` (`runs/m7b/tm_c7b.cmp`): 139 kept files compared (round TSVs, sizes, lines, reports,
  verify, verdict, races, status), 14 differ, all expected: each round's inproc.txt (stage times; and from round 3 on
  the extra line "races in C++ (py-compat decisions; research race scripts a3cb05fa07 + R1 2): 12 race(s), 6 row(s)"
  / "0 row(s)" where M5b ran the bash races), ca_0.20.txt / ca_0.31.txt (times and the lane's own path), and two
  xray.log lines (seconds).  With times and paths masked, all equal.
- The per-round routed.json files were not compared: the queue's comparison stopped on a link in tm_cR1f's pruned tree
  (fixed since), and prune_lane then deleted them; outputs.md5 keeps their raw md5s, which carry each build's creator
  line.  The final route above is compared.
- Pruned: 598 MB -> 14 MB.  The second lane, horner x8 s2 at R1 (`runs/m7b/hn_c7b`, pruned 1973 MB -> 22 MB after the
  offline timings), is under check 2: same rounds, the same 7 route files and the same final sdf / fasm as M5b's hn_cA.

### 4. Builds (P4: held)
See the toolchains above: both build, sha256s recorded, toolchain.sh rc 0 with all 10 fingerprints ok for tc/m7b and
tc/m7bc.

## Files (`scratch/m7b/`; bulk in `runs/m7b/`, not backed up)
- `PREDICT.txt`: the predictions, written before any result.
- `build_m7b.sh V [cmake flags]`: build/V from runs/m7b/npnr, installed as tc/V (tc/m5b's layout); `build_m7b*.out`:
  the sha256s it printed.
- `check1_m7b.sh corner|m7b|m5b|cmp`: check 1 (corner SDFs, both binaries, the comparison); `incr_m7b.sh`: INCR = FULL,
  threads 1 = 2.
- `round_m7b.sh BIN TAG SRC ROUND SPEC THREADS`: one offline round (rulec_round) into runs/m7b/rd/TAG;
  `cmp_rd.sh`: two round outputs, file by file, timing texts aside; `time_m7b.sh A|B|C|D|H`: the timings
  (A offline rounds, B one band, D M6 vs M7, H horner); `timetab.py`: the table from rd/*/out.txt.
- `lane_m7b.sh`: M5b's lane script, bulk in runs/m7b; `queue_m7b.sh` / `queue_hn_m7b.sh` (the horner lane pointed at
  research's u8s1 spec): lanes under the desktop's lock, then final_md5.sh, `cmp_lane_m7b.py` and prune_lane.sh.
- Nothing committed in repo/, nothing pushed; the nextpnr commits are on the local branch npnr-m7b only.

## Open
- **C++ race R! paths**: M5b's negctl breaks research's race scripts, which `check_race_rev` then refuses, so the C++
  races' own failure rows (a race line it cannot parse, sd = 0 with mean <= 0) are not exercised by M5b's harness; v34b's
  tests of a4c6e9c9 cover them on its branch.
- **The cherry-pick** duplicates v34b's a4c6e9c9 by content (same patch-id); merging npnr-v34b later takes it once.
- **The flow build's float residue** that v34b fixed (07626993) is not in M7b.
- **runs/m5b/resR1** read only, not removed.
