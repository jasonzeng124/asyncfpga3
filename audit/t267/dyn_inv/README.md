# T267 dyn_inv: which Dynamatic GLS edges came from a resumed search, and how far each could be wrong

The auditor's helper wrote this on 2026-12-22, 02:04-02:30 UTC.
Inputs:
- research at 29c8542ff9 (/tmp/bot/w/research);
- cluster at 71cd680747 (/tmp/bot/w/cluster);
- research/tools/dyn38/edge38.sh at 8acc13adfc (`git show` in /tmp/bot/repo).

No research replay code was used. Research's numbers are compared only in the last section.

## Method (scripts in this directory, `python3 -I`)
| script | what it does |
|---|---|
| search38.py | My re-implementation of edge38.sh's search at 8acc13adfc, written from the shell source. It is a pure function of an oracle verdict(period, META) and J. It covers ladder A (per() rounding, J per batch, stop after a batch with a failure), the 2.0 / 3.0 fallback, the refinement loop (window fixed per iteration, META 0/1/2, failed steps skipped, up to 12 iterations), edge_of and the 0.5 x STA control. |
| index.py | Indexes every Dynamatic edge38 source: 599 farm task dirs (every `dynedge38_*`, `val_dyn_*` and `smax_dyn` task, including NO-RESULT starts) and 76 local dirs committed under research/data that hold an edge38 `edge.txt`. dynsil/board uses the older edge.sh and is excluded. For each source it records the row, the sweep rows, the log.txt starts with their cpus, resume.txt / result_line, the patch line in task.txt, and cache.txt / cache_use.txt. |
| replay_all.py | Replays every source against its own rows. J is the recorded cpus of the start. If that J does not fit, it uses the J whose ladder asks for exactly the recorded ladder rows (J does not move EDGE). The output is `exact` (no unrecorded run, every row used, EDGE, FIRST_FAIL, runs and awk-summed wall all equal), the missing runs and four edges: edge_pass, edge_listed, edge_worst and the single-run sensitivity. |
| killsim.py | Checks that a non-exact record is what 8acc13adfc's OLD resume produces. It kills the uninterrupted search mid-call (in-flight runs finish in any order), keeps the rows and reruns the old search over them. The check passes only if the final (period, META) set equals the record. |
| match.py | Matches every row of the 6 tables to sources by value: kernel, seed, sta_gls, edge, first_fail, cycles, nextpnr, sta_dyncorner, runs and sim_wall. Table rows carry no task id. |
| inventory.py | Joins the outputs above into dyn_inventory.tsv (one line per table row), sources.tsv (one line per source) and missing_runs.txt. |
| resumed.py | Writes resumed_sources.tsv: every multi-start, resumed, refiled or patched source. |
| effect.py | Writes effect.txt: how far each table's geomean could move. |

The four edges `replay_all.py` reports:
- **edge_pass**: every missing run PASSes.
- **edge_listed**: every listed missing run FAILs, and the further unrecorded runs the search then asks for PASS. This equals the largest single-run sensitivity, i.e. the highest missing period + 25.
- **edge_worst**: every unrecorded run the search asks for FAILs, followed to the end (the brief's worst case). It is often NA (no edge at all), because the window then climbs to ladder points that were run only at META 0.
- **singles**: the edge when only one missing run fails.

## Validation of search38.py (step 1)
573 sources have an edge row and sweep rows. **560 replay exactly.** By class:
| class | replay result |
|---|---|
| single-start farm tasks, never resumed, unpatched | 479 / 479 exact at the recorded J |
| multi-start farm tasks without DYN38_RESUME (sweep wiped at restart) | 18 / 18 exact |
| patched u8v/8 and u8v/9 | 2 / 2 exact |
| local dirs without resume evidence | 60 / 60 exact (53 at J=4; 7 pred8v29 runs fit J=2, a runner that is not committed) |
| local u8b_twoloops_s1 (resume=yes(8), resumed inside the ladder, where the old resume is harmless) | exact |

Branch coverage of the exact replays:
- convergence at iteration 2 (450), 3 (105), 4 (4) and 5 (1);
- negctl run (501) or already inside the ladder (59);
- non-monotone passes (36);
- the 2.0 / 3.0 x STA fallback never occurs, so it is unvalidated.

A first wall mismatch (u8bf/10) was my bug. edge38.sh's `awk '{s+=$13}'` splits on blanks, so ERROR rows shift their columns.

**No single-start source needs a run that is not recorded.**

The other **13 sources are not exact.** All 13 also show a resume fingerprint: the "ladder A: edge X, first fail Y" line in edge.txt equals the final E / FF 25 ps apart, which a fresh ladder cannot give.
- Farm: u8r/8, u8rr/6, u8rt/9, plus their 3 copies in unroll8/dyn_farm.
- Local: pred8v29/dyn_local collatz64 s1-s4 and iterative_division s1 (form p8), unroll8/dyn_local u8_quadrec_s1 and u8b_xorshift_s3 (form x8).

killsim.py reproduces all 10 distinct records exactly as OLD-resume kills inside a refinement window (killsim.txt). The rows kept at the kill match the recorded resume=yes(N):
- u8r/8: 52 (resume=yes(52));
- u8rr/6: 35-37 (35);
- u8rt/9: 37-45 (43);
- u8_quadrec_s1: 33-34 (34);
- u8b_xorshift_s3: 31-32 (32).

For the local p8 runs: iterative_division s1 53-54; collatz64 s1 34-35, s3 41, s4 45; collatz64 s2 needs two kills (42, then 73), and its task.txt indeed has 2 resume lines.

## Provenance of the table rows (step 2)
| table | rows | OK | matched | unmatched | resumed | could move |
|---|---|---|---|---|---|---|
| headline38/dyn_v30s.tsv | 152 | 148 | 144 (119 farm, 25 local) | 4 | 5 | 5 |
| headline38/dyn_v30best.tsv | 152 | 151 | 147 | 4 | 5 | 5 |
| headline38/dyn_u8ms.tsv | 152 | 147 | 143 | 4 | 11 | 10 |
| headline38/dyn_u8mbest.tsv | 152 | 151 | 147 | 4 | 6 | 6 |
| validation/table/dyn_all.tsv | 96 | 75 | 75 (all farm, all single start, exact) | 0 | 0 | 0 |
| validation/table/dyn_vals.tsv | 60 | 51 | 51 | 0 | 0 | 0 |

The unmatched rows are share_test_2 s1-s4, in all four headline tables (edges 8060 / 7660 / 8770 / 7850).
- They come from headline38/dynedge38_st2.tsv, run locally at 6becb0d785 (the cells/gls S9 DSP model), not at 8acc13adfc's GLS tree.
- No sweep is committed, so they cannot be replayed. **UNVERIFIED.**

## Every row that can move
Missing runs are listed in missing_runs.txt. Here "rec" is the recorded edge (ps) and "listed" is edge_listed (ps). The worst column is edge_worst; NA means the search would find no edge.

| row (tables) | source | missing runs | rec | listed | worst | latency rec -> listed (ns) |
|---|---|---|---|---|---|---|
| collatz64 s1 p8 (v30s, v30best, u8ms, u8mbest) | local pred8v29, 1 resume | 62, incl. **25200-25625 at META 0: never run at any META** | 25175 | 25675 | 34710 | 14073 -> 14352 |
| collatz64 s2 p8 (same 4) | local, 2 resumes | 10 | 24800 | 25065 | 33880 | 13863 -> 14011 |
| collatz64 s3 p8 (same 4) | local | 37, incl. 26100-26350 at META 0 | 26050 | 26385 | 35390 | 14562 -> 14749 |
| collatz64 s4 p8 (same 4) | local | 62, incl. 27670-27845 at META 0 | 27370 | 27885 | 37420 | 15300 -> 15588 |
| iterative_division s1 p8 (same 4) | local | 10 (META 2, 25420-25640) | 25320 | 25665 | NA | 4937 -> 5005 |
| quadrec s1 x8 (u8ms) | local u8_quadrec_s1, resume=yes(34) | 31 | 20660 | 21095 | NA | 2045 -> 2088 |
| quadrec s2 x8 (u8ms) | farm u8rr/6 (after u8r/6), resume=yes(35) | 18 (21410-21610 at META 1 and 2) | 21385 | 21635 | NA | 2117 -> 2142 |
| quadrec s3 x8 (u8ms) | farm u8rt/9 (after u8r/9's 3 starts) | 5 | 21620 | 21675 | NA | 2140 -> 2146 |
| varshift s3 x8 (u8ms) | farm u8r/8, 2 starts, resume=yes(52) | 17 | 23905 | 24235 | 40350 | 2677 -> 2714 |
| xorshift s3 x8 (u8ms, u8mbest) | local u8b_xorshift_s3, resume=yes(32) | 27 | 18360 | 18745 | NA | 6059 -> 6186 |

Already verified:
- **varshift s3 x8.** dynedge38_u8v/8 used the cache patch, seeded from u8r/8. It ran exactly my 17 missing runs (cache_use.txt 'run' lines = my list), all PASS. EDGE 23905 / FIRST_FAIL 23880 are unchanged.
- **quadrec s3 x8.** dynedge38_u8v/9 ran exactly my 5 runs. 21245 at META 2 FAILed, but it lies below FIRST_FAIL, so only nonmono went from 1 to 0. 21645 and 21650 at META 1 / 2 PASSed. EDGE 21620 is unchanged.
- In both u8v tasks the STA columns are equal to the old rows. route.txt differs only in the .bit md5, which carries the build date.

Every row in this table can only go **up**: edge_pass equals the recorded edge on all 10, and no source has an extra row. So Dynamatic can only get slower and ours / Dynamatic can only fall. The effect on the geomeans is in effect.txt:
| table | listed bound | all-unknown-fail bound |
|---|---|---|
| v30s | 0.829 -> 0.829 | 0.822 |
| u8ms (rule 3) | 0.781 -> 0.780 | 0.771 |
| v30best | 0.840 -> 0.840 | 0.837 |
| u8mbest | 0.825 -> 0.825 | 0.822 |

At the listed bound xorshift s3's best Dynamatic form switches from x8 to x4: 6186 > 6135 ns.

## Every multi-start, resumed or refiled source (step 3; resumed_sources.tsv, 42 lines)
**Fresh restarts** are harmless. These have no DYN38_RESUME, so the sweep is wiped at the restart, and all replay exactly: a1/7, a1/9, b4/77, v20s_b/3, v20s_c/3, v22s/2, 7, 8, 14, 15, and smax_dyn/14, 48, 69, 72, 73, 93, 104, 109. u4b/1 (fold64 s1 x4) was preempted and then hit its time limit with no result. The table row comes from the local dynsame/local_u4b/fold64_s1 instead, which is exact.

**Wrapper requests with DYN38_RESUME=1** (state saved to $SHARED every 5 min, resumed only through the route fasm+sdf md5 gate) are u8bf, u8bfm, u8r, u8rr, u8rs, u8rt, u8ru, u8v, u4bc, val_dyn_s1m, s1r, s2n, s3n, s4n and val_dyn_pr. Only u8v and u4bc carry edge38_cache.patch (task.txt: "edge38_cache.patch applied"). u8ru's body (dynedge38_u8.sh at e4b2ad8af0) applies it too; it has not started.

Search histories:
| history | outcome |
|---|---|
| u8r/8: 2 starts | OLD resume, 17 missing; verified by u8v/8 |
| u8r/6 (1 start, NO-RESULT) -> u8rr/6 | OLD resume, 18 missing; u8v/6 is RUNNING and should make exactly these 18 runs |
| u8r/9 (3 starts, NO-RESULT; its 3rd start resumed from 8 rows) -> u8rt/9 | OLD resume, 5 missing; verified by u8v/9 |
| u8r/12 (2 starts; the 2nd has resume=no, NO-RESULT) -> u8rs/12 (resume=yes(54), NO-RESULT) -> u8ru/12 | u8rs/12's rows are not in the farm records, so I cannot replay them: **UNVERIFIED** |
| local fold64 s2-s4 x4, OLD resume, now dynedge38_u4bc | rows not committed: **UNVERIFIED** |

The val_dyn tasks that landed are all single start with resume=no, and all replay exactly. s2n/19 and s3n/36 (prime) are NO-RESULT at the 690-min stop, with their state left in $SHARED/val_dyn/dynstate.

## Contradictions with research's claims, and what its list missed
1. **Research's list misses 7 resumed local sources.** The 21:54 / 22:22 list has 3 x8 farm tasks plus u8rs/12 and the local fold64 runs. It omits:
   - the p8 rows collatz64 s1-s4 and iterative_division s1, which are in v30s, v30best, u8ms and u8mbest, i.e. **in the 0.829 headline**;
   - u8_quadrec_s1 x8 (u8ms);
   - u8b_xorshift_s3 x8 (u8ms, u8mbest).

   The JOURNAL had already recorded these resumes on 12-16/17 and 12-18, and called them conservative. But research's replay (data/speed/search) covered only farm tasks (350 / 354) and never the committed local run dirs. collatz64 s1/s3/s4 even lack META-0 runs inside the window: 25200-25625, 26100-26350 and 27670-27845 were never run at any META. The JOURNAL's "PASS 25175 and every period above" therefore covers only 25175 and the ladder point 25650.
2. **val_dyn_s1m, s1r, s2n, s3n and s4n do have a resume wrapper.** It sets DYN38_RESUME=1 without the patch and saves state to $SHARED/val_dyn/dynstate. JOURNAL 20:44 and val_dyn_pr's header both say "without a resume" / "vdyn.sh alone loses everything at the 720-min limit".
3. **Two prime tasks were restarted mid-run.** status.txt shows val_dyn_s1m/2 (prime s1) RUNNING with elapsed 03:37 and val_dyn_s4n/53 (prime s4) RUNNING with 04:04. Every other task of those requests started at 11:59Z / 14:51Z, so these two were requeued around 22:0x and 21:3x UTC, before their 12 h limit. With saved state they resume under the OLD semantics. The status.txt elapsed is the only evidence; whether state was saved is **UNVERIFIED**. If either lands before val_dyn_pr it becomes the prime row ("whichever lands first"), and it must be replayed.
4. **val_dyn_pr is also exposed.** It runs at 397709279b, before the patch: vdynr.sh + vdyn.sh with DYN38_RESUME=1, unpatched. A preemption requeue resumes it under the old semantics too, not only a refile ("exact unless refiled").
5. **share_test_2 does not share the pipeline.** Its Dynamatic rows (in all four headline tables) were made at 6becb0d785 with a different GLS tree, against the bodies' claim that "every Dynamatic column shares one pipeline and one GLS version". They are not replayable.

These agree with research: the 17 / 18 / 5 missing runs for u8r/8, u8rr/6 and u8rt/9, the u8v verification, the "never too high" claim (for all 10 sources) and the conservative direction.

## Pending (as of cluster 71cd680747)
| request | state |
|---|---|
| u8v/6 | RUNNING; prediction: exactly the 18 runs above |
| u8ru/12 | submitted 01:39Z |
| u4bc 2-4 | submitted 01:58Z |
| val_dyn_pr | submitted, no task returned |
| val_dyn_s1m/2, s4n/53 | RUNNING after a restart |

## Reproduce
```
python3 -I index.py /tmp/bot/w/cluster/results /tmp/bot/w/research/research/data sources.json
python3 -I replay_all.py sources.json replay.json
python3 -I match.py sources.json /tmp/bot/w/research/research/data matches.json
python3 -I inventory.py sources.json replay.json matches.json .
python3 -I killsim.py sources.json replay.json SRC...     # KILL2P=1 for two kills
python3 -I resumed.py sources.json replay.json matches.json killsim.txt resumed_sources.tsv
python3 -I effect.py dyn_inventory.tsv /tmp/bot/w/research/research/data/headline38
```
The JSON intermediates (3.4 MB) are in /tmp/bot/t267/dyn_inv/, not here.
