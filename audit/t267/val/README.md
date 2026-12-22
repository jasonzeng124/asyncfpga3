# T267 -- audit of the validation (held-out) set: pre-registration and the table (helper report)

Scope: research/data/validation (README.md, list + PREDICTION at cda31b6ec1) as of research 29c8542ff9; farm rows from
cluster 71cd680747. All times UTC (research commit times are -0500 in git; converted). Read-only throughout.
Own code only (assemble_val.sh / table38.py read for definitions, not run, not imported).

| # | question | verdict |
|---|---|---|
| 1 | list and PREDICTION committed before any result; PREDICTION text never changed | **CONFIRMED** |
| 2 | flow frozen at v30 for every validation build / edge | **CONFIRMED** (one irrelevant post-v30 code change; harness notes) |
| 3 | no listed kernel was ever in a flow decision's measurement | **CONFIRMED** for decisions; prior non-decision runs existed for 3-6 pool-A tests (disclosed, partly) |
| 4 | selection by kind, no drops / swaps after results; refusals kept with reasons | **CONFIRMED**, one defect: **modul64 (Dynamatic refuses it) has no row and no reason in table/refusals.txt or the validation README** (README says refusals.txt has it) |
| 5 | table recomputed from raw rows | **CONFIRMED** 1.742 / 1.359 / 1-12 / 5 / 2.241; faster-form 1.818; **one wrong count: "7 of 13 in predicted range" is 6 of 13** |

## Q1. Pre-registration timing -- CONFIRMED

- List + PREDICTION: **cda31b6ec1, 2026-12-21 05:51:04** (journal "progress 05:51"; owner's item 3a248fc833 04:00; the
  04:07 census was read-only and lost on the 05:36 requeue, research/JOURNAL.md:19618-19628; validation README.md:6).
- Independent bound on the push: farm request dynedge38_u8rr was submitted **08:02:52Z** on 4a24c5ec84, a descendant of
  cda31b6ec1 (cluster results/dynedge38_u8rr/status.txt); its parent chain 3918bf7756 was already on origin at 05:40:24Z
  (dynedge38_u8bfm). So the list was on origin before 08:03, before every validation run below.
- First result of any kind on a listed kernel after the list (journal): 07:34 port RTL (fd630e8885, a child of cda31b6ec1);
  07:52 pool-A frontend/bdc/RTL (d08b5b9517); 08:05 Dynamatic staging + estimator (f57d2683de); 08:22 local start-tests
  (ce258d4acf). First farm submission 08:26:06Z (val_build_s1); **first farm result 09:23:29Z** (val_build_s2/25, expint).
- The 12 public kernels: **zero occurrences anywhere in the research branch before cda31b6ec1** (`git log -G` over the whole
  history for fibcall|usqrt|bit_count|bitcnt|modul64|mont64|xbingcd|crcu8|expint|crc32buf|crc_32|edn_fir|libedn|ns_search|
  countnegative and the suite names; only cda31b6ec1 itself matches). kernels/<name> first appears in fd630e8885 (07:34).
  No farm request named them before val_build_s1 (grep of every cluster task.txt / result.txt).
- PREDICTION text (validation README.md:118-155): the section is byte-identical at cda31b6ec1 and at HEAD (diff = one trailing blank line;
  `git log -p` on README.md: later commits only rename list rows 15/20/21 to xbingcd / ns_search / countnegative and add
  sections). Its set-level numbers are consistent with its own per-kernel points (geomean 0.905, median 1.125, 7 / 10).
- One post-list protocol change, stated before any build: README "Changed 2026-12-21" (ce258d4acf, 08:22; journal 07:54) --
  builds filed on v30 before the u8m verdict instead of after it (u8m only adds an x8 trial). Made after the local RTL
  passes, before any speed result. If u8m is adopted, x8 rows for fibcall/usqrt/crcu8 are still to join (pre-declared).

## Q2. Flow frozen at v30 -- CONFIRMED

- v30 declared at **ca6b90703a (12-16 07:12)**, JOURNAL.md:18813 (suite_x4.sh x4-then-p8 loop + emit.py caps 128).
- Commit per request (status.txt): val_build_s1/s2/s3 00e44cfee0; val_build_s4m 2282b7de91; val_dyn_s1m e4d77653bd;
  val_dyn_s1r cc08fab6b0; val_dyn_s2n 4a58ac16d9; s3n 8cbab2c41c; s4n 6525615c84; val_dyn_pr 397709279b; val_edge_a1/a2
  d1aea369ca; b1 f5c0160ffe; b2 8a8471f7ec; c1 3a525770d8. All descend from ca6b90703a.
- Code diff ca6b90703a..00e44cfee0 outside research/data, *.md, requests, board, kernels/: bdc/test_base_fusion_pin.py +
  bdc/testdata (tests only) and **research/tools/suite/suite_x4.sh +4 lines** (clear result.txt before each form's run, audit
  T266 Q3). The validation never runs suite_x4.sh (vbuild.sh calls suite_one.sh per form; the ship rule is applied at
  assembly), so this **cannot change a validation number**. Between 00e44cfee0 and every later request commit: **no code
  change at all** (bdc, cells incl. cells/gls and gen_bench, research/tools incl. ouredge/edge_task.sh, dyn38, suite).
  Edge tools last changed 12-14 (e208958155), before v30. Flow data: cache_v11.tsv gained only x8 rows (12-17/18, u8m),
  research/data/suite gained dynsrc/if_loop_3 (oracle C).
- vbuild.sh's export line = u8_v30.sh's plus AUTO_PROVED_RW_CACHE=cache_val.tsv; cache_val.tsv = cache_v11.tsv byte-for-byte
  + 27 rows, all `none`. Validation inputs (fixtures, vec, tasks_*.txt, memo, specs of earlier lines) identical across all
  request commits (tree ids checked); only vdyn.sh differs between val_dyn_s1m and the rest (cc08fab6b0 fix: oracle /
  dynsrc copy for the 7 BUILD-FAILED tasks; it touches expected values, not edge or cycles).
- Toolchain on every landed row: ours nextpnr 8eb763d9512916cd (59/59), Dynamatic 6e5d224472232d5d with tools from a
  worktree at 8acc13adfc (tree ids checked, as the headline's Dynamatic side).
- Notes (not findings against the freeze): vbuild/vedge's "flow v30's code" guard is 4-6 greps, not a tree id -- the
  freeze holds by the diff above, not by that guard. Two bugs the set exposed were deferred, not fixed: build_bench.sh
  labels a nextpnr abort as PNR-TIMEOUT (expint s1/s3/s4: "Assertion failure: bel != BelId()", journal 09:47), and the
  assertion itself (JOURNAL.md:19793).
- **Forward flag:** val_dyn_pr (prime's Dynamatic rows, still running) was filed at 397709279b, where vdyn.sh has **no**
  DYN38_RESUME block (edge38_cache.patch came later, e3fb23dac5). A prime row from a resumed val_dyn_pr start would use
  8acc13adfc's gap-prone resume (edge possibly too low => ratio too high). For the resume helper.

## Q3. Flow-decision history of the 21 -- CONFIRMED (no decision), with prior non-decision data

- In research/tools/suite/kernels.txt, suite_x4.sh, any A/B request: none of the 21, at cda31b6ec1 or HEAD.
- Public 12: no occurrence anywhere before the list (Q1). Name collision only: edn_fir's C function is `fir`, the name
  of a headline kernel (Dynamatic's fir); different code (2-deep MAC nest with output array vs one dot-product loop).
  prime (Malardalen, `%` remainder) is not isprime (shift-subtract division). `fib` occurrences are asyncfpga2's board core.
- Pool A (mechanically re-derived: fixtures with no lsq / no float, outside suite and kernels/ = exactly the 7, + complexdiv /
  external_integration "does not compile (frontend)" in suite/dyn/status.tsv). Every pre-list occurrence is a fixture,
  an emission-identity census, an RTL correctness run, or coverage:
  - **tree_cov (farm, 12-06, flow v21): routed GLS, 4 seeds, of test_memory_10 / 12 / 18 -- our lat_call_sum_ns
    978-996 / 558-576 (rolled) / 960-984**; bqfill_v22 rebuilt them; **sc_v22s1 (12-07)** corner check (tm10 s1 PASS,
    tm12/18 s1 REBUILD-FAILED); BOARD-QUEUE 68b (silicon run 12-21 12:47, after the list). README names tree_cov and
    sc_v22s1 (for tm10 only; tm12/18 also sat in sc_v22s1, unrun).
  - **research/data/suite/dynamatic/dynamatic_est.tsv (11-18): Dynamatic cycle/period estimates** for tm10 / 12 / 18,
    if_loop_3, matrix, matvec (not named in the README).
  - RTL-only: unrollmem rtl (tm12/18; README there: "not in this A/B"), loadoplink (if_loop_3 REFUSED no vector, matrix hang),
    srclit RTL equivalence (matrix), hangs fix (matrix); xraycache tool-speed/identity test on tm10 s1 (README "glsfast").
  - So prior speed data existed for 3 kernels on our side and 6 on Dynamatic's (estimates). The PREDICTION does not track
    it (tm18 predicted 0.50, tm10 1.30, although a crude combination of the two -- different inputs -- puts both near
  1.5): no sign it was fitted to them.
- After the list: fibcall / usqrt used as inputs for tool work (research/data/speed/rule, speed/gen, dynedge38_u8v resume
  check), not circuit decisions. The owner (PROGRAM 12-22 02:05) now merges the 21 into the suite: held-out status ends.

## Q4. Selection and refusals -- CONFIRMED, one defect

- Rule (README "Sources and rules"): pool A all that qualify (re-derived, matches); pool B by kind; the 21 rows never
  changed after cda31b6ec1 (renames only). withdrawn/: val_build_a, val_dyn_a (waiting for cores, re-split per seed),
  val_build_s4, val_dyn_s1-s4 (matrix removed), val_dyn_s2m-s4m (vdyn.sh fix) -- **none ever produced a result**
  (cluster history: only status.txt); bodies identical but header/#CLUSTER array. val_dyn_s1r reran exactly the 7 s1m tasks
  that were BUILD-FAILED; no OK row was replaced. No kernel C, vector, fixture or memo changed after the first farm result.
- Refusal reasons and when decided: complexdiv / external_integration (11-18, in the list); matvec (predicted in the list,
  bdc 07:52); test_constant_array (bdc 07:52; anticipated in the list); modul64 (Dynamatic, 08:05); matrix (08:30,
  351c0ec6c8, from its own RTL call length, PREDICTION FAIL registered, before any farm result; held 5/5 routes);
  expint (farm P&R failure on both sides 4/4 + 4/4 -- a result by nature; port change stated 07:34, before any build).
  All pre-result except expint, which failed symmetrically. Removed predicted wins: expint 0.40, test_constant_array 0.65,
  matrix 0.55 (prime pending); removed predicted loss: modul64 1.50.
- **Defect:** table/refusals.txt has 6 rows; **modul64 is absent** (assemble_val.sh:159 `if k in oursk and k in dk: continue`
  -- modul64 is in tasks_dyn.txt, so the "ours only" branch is unreachable). table_vals.txt shows it as `4 / 0` with no
  reason; validation README.md:256 says modul64 has "no ratio (refusals.txt)". **Its reason (Dynamatic's dynamatic-opt
  fails on an i128 constant) is nowhere in the validation README or table/** -- only JOURNAL.md:19719 and commit
  f57d2683de. Downstream it is already being lost: the owner's 12-22 02:05 list of refusals to keep (PROGRAM.md:62-63)
  names complexdiv, external_integration, matvec, expint, matrix -- not modul64 (nor test_constant_array).
- Asymmetry stated by research: crc32buf's port passes its table as an argument (avoids handshake.ram);
  test_constant_array (pool A, unchanged) is refused for handshake.ram.

## Q5. Recompute -- CONFIRMED but for one count

recompute_val.py (own parser: edge_tasks / tasks_dyn N-th non-comment line, request found from the farm's status.txt,
later-submitted Dynamatic request wins, kernel/seed/form cross-checked against task.txt). Per-row values equal research's
ours_val.tsv / dyn_all.tsv (0 diffs); ship form re-derived from the build rows by suite_x4.sh's rule: 60/60 agree;
every spec's sdf = the build's; every rebuild OK; every lat_edge / lat_ship = sum(latmin) x 12 ns of its rung (118/118);
call counts match Dynamatic's calls=. Same numbers as of 00:53:56Z and as of cluster 71cd680747.

| column | n | geomean | median | faster / slower | > 1.5x | w/o 4 biggest wins |
|---|---|---|---|---|---|---|
| form-matched | 13 | **1.742** (1.7418) | 1.359 | 1 / 12 | 5 (fibcall, if_loop_3, tm10, tm12, tm18) | 2.241 |
| faster form | 13 | **1.818** (1.8179) | 1.419 | 1 / 12 | 5 | 2.271 |

Per kernel (form-matched) and the PREDICTION: edn_fir 0.681 in; xbingcd 1.031 below; crcu8 1.115 in; crc32buf 1.217 in;
usqrt 1.236 in; countnegative 1.351 in; bit_count 1.359 in; ns_search 1.419 above; fibcall 1.923 above; tm18 2.730,
tm10 3.233, tm12 3.632, if_loop_3 7.187 above. **6 of 13 in range, not 7** (validation README.md:258 and JOURNAL.md:20116
say 7; their own lists mark 6 "in" and 7 misses; JOURNAL.md:20116 also says "the misses are all on the slow side for us",
but xbingcd's miss is below its range). PREDICTION (0.90, median 1.12, 7 / 10, 1-4 above 1.5x) FAILED: confirmed. Like for like
on the 13 that got a ratio, its own points give geomean 1.034, median 1.300, 3 / 9 -- measured 1.742, 1.359, 1 / 12; the
miss is the geomean, concentrated in if_loop_3 + the 3 test_memory (without them: 1.218, 1 / 8).
Robustness (sensitivity.txt): strict per-seed pairing 1.742; per-seed-ratio geomean 1.744; less 36 ns/call 1.438;
prime added at 0.20-0.75: 1.49-1.64. The conclusion "ours slower on the held-out set" does not depend on pairing,
the bench offset, or prime.

Restarted / resumed source tasks (listed only; the resume audit is elsewhere):
- Ours, edge (2 starts, first preempted, exit 143): val_edge_a1/5 edn_fir s1, a2/13 countnegative s3, b1/31 fibcall s2,
  b1/32 fibcall s3 (in the table); a1/2 prime s2 (no ratio yet).
- Ours, build (2 starts): val_build_s2/78 crcu8 s2 u4 (ships; edge b1/27), /79 edn_fir s2 u4 (lost the ship rule to x2),
  /81 matrix s2 u4 (FAIL).
- Dynamatic: every landed row 1 start, resume.txt "resume=no"; no `resume=` in any result line. Pending prime rows: see Q2.
- Not landed at cluster 71cd680747: ours ns_search s3 (val_edge_a1/10 running); Dynamatic prime s1 (s1m/2), s4 (s4n/53),
  val_dyn_pr; prime s2/s3 NO-RESULT at the 11.5 h limit (landed after the table).

## UNVERIFIED

- That no local run on a listed kernel happened before 05:51 is supported by the journal, git and the farm, not by
  session logs (the 04:07-05:36 session's /tmp was lost on requeue).
- That restarted edge tasks started from scratch (no reused rungs) -- left to the resume helper.
- The 37's numbers (0.829 / 0.981 / 19-18 / 4 / 0.943; 0.840 / 1.021 / 0.953) were re-derived only from the published
  per-kernel ratios in table_v30s/best.txt, not from raw rows.

Files here: recompute_val.py, check_ship.py, sensitivity.py, pred_score.py; recomputed_asof_0053.txt (research's view),
recomputed_latest.txt (cluster 71cd680747), ship_check.txt, lat_check.txt, sensitivity.txt, pred_score.txt, NOTES.md.
Run: `python3 -I recompute_val.py /tmp/bot/w/cluster/results /tmp/bot/w/research/research/data/validation [--asof ISO]`.
