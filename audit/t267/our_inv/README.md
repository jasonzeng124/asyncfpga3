# T267 -- our edge ladder: which results came from a restarted / resumed / refiled / hand-stopped search

Helper of the independent auditor, 2026-12-22 02:04-02:40 UTC. Inputs (read-only): research 29c8542ff9
(/tmp/bot/w/research), cluster 71cd680747 (/tmp/bot/w/cluster), /tmp/bot/repo (git show / log). Every number below
comes from the scripts in this directory run on those trees. Research's numbers were compared only at the end.

## Answer in one paragraph

**No result in ours_v30.tsv, ours_u8m.tsv or ours_val.tsv came from a resumed search.** edge_task.sh can only resume
if its OUTDIR survives. Every farm body passes `$RUNS/oe`, which is fresh on every start. The unroll8 local runner
(job_edge.sh) removes its OUTDIR before a start, and the kept logs of all 14 local sources that have one show a
single edge_task start. The 24 p8 local sources keep no log (UNVERIFIED by log; one start per task.txt). The proof
for the farm: on all 194 farm sources (and on 971 / 971 farm edge tasks of every request), edge_task.sh's own
append-only log.txt is exactly one start's lines. 16 table sources (24 rows across the three
tables) had a preempted first start; the second start was fresh. 5 sources were refiled, rerun or restarted locally,
each as a fresh search. On every source with a kept chain, replaying the search from its recorded verdicts gives
exactly the recorded runs, EDGE, FIRST_FAIL, runs, lat_ship and lat_edge. Each rebuilt route has the spec's sdf.
**One edge can move: quadrec s1 x8 (u8m), and only DOWN** (us faster; the recorded 2400 ns is an upper bound). Its
d5 META 0 run was killed by hand with 3 of 10 calls done and no failing call printed. **horner s2 x8's hand-stopped
d8 cannot move the edge.** Its own row shows two HANG batches, so the judge fails the run whatever the later batches
do, and the d8 FAIL is the verdict the full run would give. No edge on our side can be too LOW because of a restart
or stop. So our side moves nothing the worst way in the headline 0.829 or in u8m's rule (3).

## Files

| file | what |
|---|---|
| collect_results.py | every result.txt with an edge_task status line, farm (results/REQ/T) and local (research/data/**) -> all_results.tsv |
| match_rows.py | each table row -> every result file with the same 15 values (status ... runs nextpnr; seed mod 1000) -> match.tsv |
| inventory.py | per source: runner starts and how each ended, one-start log test, route check, search replay, decisive-FAIL check -> sources.tsv, row_source.tsv |
| make_inventory.py | per table row: the deliverable **our_inventory.tsv** (364 rows) |
| all_farm_logcheck.py | inventory.py's log test + replay on every farm task of tfedge_* / ouredge38_* / u8edge_* / val_edge_* -> all_farm_logcheck.tsv |
| NOTES.md | running notes |

Re-run (2 cores max, ~3 min):

```
python3 -I collect_results.py CL RT all_results.tsv
python3 -I match_rows.py all_results.tsv match.tsv RT/research/data/headline38/ours_v30.tsv RT/research/data/headline38/ours_u8m.tsv RT/research/data/validation/table/ours_val.tsv
python3 -I inventory.py CL RT REPO match.tsv .
python3 -I make_inventory.py sources.tsv row_source.tsv our_inventory.tsv
python3 -I all_farm_logcheck.py CL RT REPO all_farm_logcheck.tsv
```

Here CL=/tmp/bot/w/cluster/results, RT=/tmp/bot/w/research and REPO=/tmp/bot/repo.

## 1. Restart semantics (research/tools/ouredge/edge_task.sh at 29c8542ff9 = version e208958155)

- **All state lives in OUTDIR** (`$2`, l.32-34). There is no resume flag and no state under $SHARED.
- **What is redone on every start, unconditionally:**
  - the route rebuild, l.60-64 (board_rebuild.sh or rebuild_prefix.sh);
  - the vectors and expected values, l.83-90 (exp.txt overwritten);
  - the knife-edge iteration, l.96. ke_iter.sh truncates its log (l.15) and recomputes every step.
  - the ladder, l.107. ladder.py rewrites rungs/*.txt.
  - the chain, l.108-114, from the rung files' md5s. **It is independent of any verdict.**
- **What is reused if OUTDIR survives:**
  - mk() skips a rung whose h/RUNG/md5.txt is non-empty (l.119);
  - judge() skips a run whose g/RUNG_mM/verdict.txt is non-empty (l.124);
  - rows.tsv is appended (l.143), and runs= counts its lines (l.222);
  - log.txt is appended (l.50) and never truncated. This is what makes the log test below possible.
- **Route identity, checked on every start:**
  - board_rebuild.sh l.48-49 refuses an sdf other than the spec's SDF, and edge_task.sh l.65-66 checks it again
    (REBUILD-FAILED otherwise).
  - The trimmed fasm is checked only if the spec names one (board_rebuild.sh l.72-78). Under BQ_FASM_REPORT=1 with a
    placeholder FASM=00000000 it is only reported.
  - A resumed OUTDIR's reused bits (h/) are not compared with the new rebuild. The comparison is with the spec, not
    with the earlier start.
- **Does a resume skip runs the uninterrupted search would make (the Dynamatic bug's shape)?** Not in the same way.
  - The decisions (batch loop l.202-209, META 1 / 2 descent l.210-215) read verdicts in chain order, and the chain
    does not depend on verdicts. No window or decision is derived from a partial result.
  - With complete saved verdicts, a resumed search therefore makes the uninterrupted search's runs.
  - Hazards that would exist IF an OUTDIR were reused:
    - (a) A killed judge can leave a non-empty non-PASS verdict.txt (l.135 `| tail -1 > verdict.txt`), and a STOPPED
      verdict (l.177) persists. Both read as FAIL. This can only push an edge UP, never make it too low: PASS needs
      every batch (bench_gate.sh l.144 / 153).
    - (b) If ke_iter gave a different proposal on the second start, rungs/*.txt and the chain would follow the new
      ladder while h/ and g/ hold the old bits and verdicts. The direction is undetermined.
  - **Neither hazard applies to any source in the tables: no OUTDIR was reused** (section 3).
- **Farm bodies:**
  - Each passes OUTDIR=$RUNS/oe: tfedge_cut1.sh l.24, u8edge_u8g.sh l.28, validation/vedge.sh l.34, and the same in
    every tfedge_* / ouredge38_* / u8edge_* body.
  - research/cluster/README.md l.50 and l.57: RUNS "is deleted when the task ends"; a task "can be stopped and started
    again from the top at any moment".
  - The body copies edge_task's log.txt to $OUT (tfedge_cut1.sh l.28), where it clashes with the runner's log.txt.
    It is therefore not published, but SKIPPED.txt gives its size: "log.txt(N)".
- **Local runner:** research/data/unroll8/local_tools/job_edge.sh l.5 does `rm -rf $O $W` before every start. The
  journal (12-18 06:57 entry, 12-20 03:02 entry) says "our edges still restart from the top", "not resumable".

## 2. Provenance (step 2)

- Every row was matched on all 15 result fields: status, kernel, seed (mod 1000, because tripfuse specs carry
  SEED=100s), edge, first_fail, removed, lat_ship, lat_edge, ratio, cyc_ship, cyc_edge, ship_repro, ke, runs,
  nextpnr.
  - ours_v30: 151 / 152 rows matched; 1 MISSING (digitsum s1: tfedge_comp4/5 TIMEOUT, no result).
  - ours_u8m: 150 / 152 matched; 2 MISSING (digitsum s1; quadrec s4 x8, still running locally).
  - ours_val: 59 / 60 matched; 1 MISSING (ns_search s3: val_edge_a1/10 RUNNING at 71cd680747).
- **Every row's claimed source is among its matches, with two documented exceptions.** Rows that match both
  tfedge_arm and tfedge_cut are the same sdf, so they also match.
  - The two exceptions are assemble_v29.sh's LOCAL overrides: fold64 s1 x4 = tripfuse/local_comp2_t1, and digitdiv
    s1 = tripfuse/local_comp4_t1. Their farm tasks left no result.
- **Sources: 232 distinct, plus the MISSING rows.**
  - 194 farm: tfedge_cut1 / cut2 / comp1-4, u8edge_u8f / u8fm / u8g / u8h, val_edge_a1 / a2 / b1 / b2 / c1.
  - 38 local:
    - pred8v29/ours_local, 24: p8 rows; only task.txt, rows.tsv and result.txt are kept;
    - unroll8/edge_local, 12;
    - tripfuse/local_comp2_t1 and local_comp4_t1.
- **No row could not be matched** (other than the 4 MISSING ones).

## 3. Starts, how they ended, resume, route (step 3)

- **One-start log test (farm).** I predict the size of edge_task.sh's log.txt for ONE start from the published files.
  - The lines predicted: header less its checkout / TC path, INPLACE, rebuilt (rebuild.txt), vectors (exp.txt; the
    benchvec flag), ke (ke/log.txt), chain (rungs/*.txt), one line per judged run (g/*/verdict.txt), STOPPED lines,
    ship / TBATCH (g/ship_m0/benchres.txt) and RESULT.
  - **The residual against SKIPPED.txt's size is exactly 77 B on all 194 table sources.**
  - Across all 971 farm edge tasks with a result, the residual is one constant per request: 77, or 65 for the older
    header without " corner meas", or 36 for the one task run with TC=image. 87 of those tasks are multi-start.
  - The constant held across runs from 4 to 31, STOPPED lines (24 sources) and INPLACE lines, so the line model is
    exact.
  - A reused OUTDIR would carry a second header plus the rebuilt, vectors, ke and chain lines (several hundred
    bytes). **So no farm search was resumed: every published result is one fresh start's.**
- **Search replay:** the chain from rungs/*.txt, J = the start's cpus, and the version's batch rule.
  - Version per request: cut1 / cut2 / comp1 / comp2 = ef4862bea8 (no retry, no STOP); comp3 / comp4 = 5a79d20937;
    u8edge / val_edge / local = e208958155.
  - Result: exact run set, EDGE, FIRST_FAIL, runs, lat_ship and lat_edge on 194 / 194 farm sources and 14 / 14 local
    sources with a kept chain.
  - The 24 p8 local sources were replayed on their rows only (the chain is not kept): all consistent. sqrtsub s2 has
    no d1 row, which I take as dropped by the dedupe.
  - The ship's bits equal the rebuild's trimmed fasm / sdf on 194 / 194 farm sources.
- **Decisive FAILs** (the first META 0 failure and every META 1 / 2 failure):
  - farm: all definite from printed batches (HANG, wrong or x value), RAMB18 events, or the verdict's annotation.
  - This includes 37 sources whose decisive rung's judge crashed. bench_gate.sh's `int('X', 16)` on mism_st=X gives
    "ValueError ..."; edge_task reads that as not-PASS. In each of them the printed batches fail on their own.
- **Route:** the rebuilt sdf equals the spec's SDF at the request commit on 194 / 194 farm sources.
  - The spec's FASM was a placeholder at run time on all 194, so it was not checked then.
  - 28 of them now have a real FASM at HEAD, and it equals the rebuilt fasm.
  - Local sources: the sdf equals the spec's on all 14 with a log. For the p8 sources, an EDGE result implies
    l.65's sdf check passed.

### Restarted / refiled / stopped sources (all other sources: 1 start, completed)

| source | rows | starts / how ended | resumed | same route | runs = uninterrupted? | edge can move? |
|---|---|---|---|---|---|---|
| tfedge_cut1/57-60 (memsum s4, mul_example s1-3) | v30, u8m | 2: PREEMPTION (9-11 min), completed | n (log = 1 start) | y | y | no |
| tfedge_cut2/65-68 (video_filter s1-4) | v30, u8m | 2: PREEMPTION (84-119 min), completed | n | y | y | no |
| u8edge_u8f/1, /2 (quadrec s2, s3 x8) | u8m | 2: PREEMPTION (176 min), completed | n | y | y | no |
| u8edge_u8g/6 (iterative_sqrt s2 x8) | u8m | 2: PREEMPTION (331 min), completed | n | y | y | no |
| val_edge_a1/2 (prime s2), a1/5 (edn_fir s1), a2/13 (countnegative s3), b1/31-32 (fibcall s2-3) | val | 2: PREEMPTION, completed | n | y | y | no |
| u8edge_u8fm/4 (varshift s4 x8): refile of u8f/4 | u8m | 1, completed; u8f/4 was oom_kill -> REBUILD-FAILED (other sdf 5270d92c) | n | y (b3a9c861) | y | no |
| tripfuse/local_comp2_t1 (fold64 s1 x4): local rerun of tfedge_comp2/1 | v30, u8m | 1, completed; d6 vvp killed by PID (below first fail d5) | n | y | y (d6 run either way, not read) | no |
| tripfuse/local_comp4_t1 (digitdiv s1): local rerun of tfedge_comp4/1 | v30, u8m | 1, completed; d6 killed by PID (below d5); d7 judge crash (below d5) | n | y (sdf; FASM placeholder) | y | no |
| unroll8/edge_local/horner_s2 (x8): after u8edge_u8g/4 TIMEOUT 720 min | u8m | 1, completed; d8 META 0 vvp STOPPED by hand after 7.4 h | n | y (5378bc4f) | y | no |
| unroll8/edge_local/quadrec_s1 (x8) | u8m | 2: FLOW-FAILED before any run (TRIMS path), then fresh; d5 META 0 vvp killed by hand after 6 h 53 min | n | y (e24f36e6) | **n** | **yes, down one rung** |

The farm sources with no result (tfedge_comp2/1, comp4/1, comp4/5, u8f/4, u8g/4, val_edge_a1/10) supply no number
to any table.

### horner s2 x8, d8 (research JOURNAL 12-21 23:44; edge_local/horner_s2/STOPPED.txt)

- **Rule.** bench_gate.sh l.144 counts a batch only if `completed == n`, its odata is right and it has no mism, x or
  hold_fallback; l.146 sets ok = 0 on any RAMB18 event; l.153 makes `passed = ok == len(exp)`. A HANG batch has
  completed=0 < n=2, so it is never counted: **one HANG batch makes the run FAIL whatever the later batches do.**
  bench_gate.sh, margin_gate.sh and edge_task.sh are unchanged between cc08fab6b0 (the run) and 29c8542ff9.
- **Evidence from the run itself, not only the replica.** The d8 row in rows.tsv has lat 103079215140 =
  2 x (2^32-1) x 12 + 5 x 12: batch 0 latmin 5, then batches 1 and 2 HANG (latmin 2^32-1). Its cycles are
  7861 = 21 + 3920 + 3920, which is exactly run_replica.log's three lines. So the run's own flushed run.log had the
  two HANG lines.
- **Verdict.** "FAIL 1/11" is the partial log's verdict. The full run would give FAIL k/11 with k <= 9. Same class:
  edge_task reads only PASS / not-PASS (l.158). d8's own cycles and lat are not used (lat_edge is d7's). The runs are
  the same (13: d8 counted once either way, then d7 META 1 / 2), and EDGE d7 / FIRST_FAIL d8 are the same.
  **Cannot move.**

### quadrec s1 x8, d5 (research JOURNAL 12-20 01:00 and 03:00)

- **What was recorded.** d5 META 0's row is "FAIL 3/10 cycles 86", lat 336. No HANG, mismatch or other annotation;
  3 calls finished before the kill.
- **Why its verdict is unknown.** Its full verdict is unknown and the kept files cannot decide it.
- **What an uninterrupted search would do.** If d5 PASSed META 0, the search would judge d5 at META 1 / 2, and the
  edge would be d5 if both pass. d6 FAILs on its own (5 HANG batches), so the edge cannot go below d5.
- **Direction.** Recorded EDGE d4 (2400 ns) is an **upper bound**. The true lat_edge is in [lat(d5), 2400], and
  lat(d5) was never measured in full. This is the conservative side for us (it makes us look slower). The worst
  lat_edge for the claim is the recorded 2400.

## 4. Results (our_inventory.tsv)

| table | rows | MISSING | farm | local | >1 start | refile / rerun / local restart | hand-stopped run | resumed | edge can move |
|---|---|---|---|---|---|---|---|---|---|
| ours_v30 | 152 | 1 | 125 | 26 | 8 | 2 (local_comp2_t1, local_comp4_t1) | 2 (both d6, below the first fail) | 0 | 0 |
| ours_u8m | 152 | 2 | 112 | 38 | 12 (incl. quadrec s1 local) | 5 (+ u8fm/4, horner s2, quadrec s1) | 4 (+ horner d8, quadrec d5) | 0 | **1: quadrec s1 x8, down only** |
| ours_val | 60 | 1 | 59 | 0 | 5 | 0 | 0 | 0 | 0 |

- **Edges that could move:** only quadrec s1 x8 (ours_u8m row 105). Recorded EDGE d4, lat_edge 2400 ns; it could move
  down one rung to d5 (lower lat_edge). The worst lat_edge for the claim is 2400, as recorded. No row has a too-LOW
  risk from a restart, resume, refile or stop.
- **Not a restart effect, listed for completeness** (note column):
  - On 10 local sources (besides quadrec s1) the decisive FAIL cannot be re-derived from the kept files, because local runs keep no
    benchres. No stop is recorded for any of them.
  - Judge crash on 'X': p8 iterative_division s3 d3, p8 sqrtsub s4 d4, countloop s3 x8 d7.
  - "FAIL k/N" with N-1 calls right and no HANG or annotation, i.e. a wrong value in a complete run: p8 branchloop s4
    d3, collatz64 s2 d6, collatz64 s3 d3, iterative_division s4 d4, sqrtsub s2 d4, sqrtsub s3 d7; xorshift s4 x8 d2.
  - On the farm, all 37 judge crashes and all such FAILs show failing printed batches.
  - If any of these were not a real fail, that edge could only be LOWER (us faster).

## 5. Against research's claims (compared at the end)

- research/data/speed/search/README.md: "Ours (edge_task.sh): 966 of 966" replay exactly. This agrees with my
  replay, which covers 971 farm tasks plus the 38 local sources.
  - Their replay checks rows against the rule only. It could not see a resumed OUTDIR, because a resume with
    complete verdicts replays exactly.
  - The one-start log test here is the evidence that no farm OUTDIR was reused.
- JOURNAL 12-20 01:00 / 03:00 (quadrec s1: "an upper bound by at most one rung"): **agrees.** However, ours_u8m.tsv
  (row 105) carries first_fail=d5 with no mark that d5 is an unjudged stop; only the journal says so.
- JOURNAL 12-21 23:44 and edge_local/horner_s2/STOPPED.txt (the HANG in batch 1 makes the run FAIL; the verdict from
  the run's own run.log): **agrees.** The d8 row's own latency sum independently shows the two HANG batches.
- assemble_v29.sh l.35-36 (LOCAL: fold64 s1 "preempted, then TIMEOUT"; digitdiv s1 "farm task near its limit"):
  agrees. Both farm tasks have no result: comp2/1 PREEMPTION then TIME LIMIT; comp4/1 TIME LIMIT.
- No contradiction found.

UNVERIFIED:
- The p8 local sources (24 rows): no edge_task log is kept, so a single start rests on task.txt (one start time) and
  edges_local.txt (one result line each). The rows-only replay is consistent, but it cannot see a resumed OUTDIR.
- The 10 local decisive FAILs listed in section 4 (not restart-related; they could only make an edge lower).
