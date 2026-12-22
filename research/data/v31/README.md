# v31: re-timing flow v31 on every changed (kernel, form, seed) -- PREPARED, NOT FILED

**State (2026-12-22T10:24Z, helper v31prep for research): nothing here is filed or committed.** Every request is a draft in
`requests_NOT_FILED/` (it goes to `research/cluster/requests/NAME.sh` at filing). Each one carries `<ADOPTION COMMIT>`
and `PREDICTION: <research, before filing>` placeholders. The files were checked at a local stand-in for the adoption
commit: 2106402e04 with ffm.patch committed locally, plus these files. That stand-in is not the commit research will file
from. Before filing, rerun `v31_check` (below) at the real head.

## What changes

Flow v31 = v30 + M3 + ffm:
- **M3** (fcb428e871, landed): the tree-port latch.
- **ffm** (`research/data/ffmem/ffm.patch`, A/B in ffm_ab2): `BDC_LINK_FASTFALL = True` on every function, the three
  memory refusals removed, and RFAST links on memory kernels.

Both change only `bdc/emit.py`. `git diff 8b5a9d81c4..HEAD` over the flow's paths shows bdc/emit.py only (M3). The flow
scripts and the `BDC_*` export line are v30's. So a (kernel, form) needs a new route exactly when its emitted netlist
changes. Every other row of the v30 tables stands as is: same netlist, same route, same edge.

## The scan: `changed.tsv`

`scan/em31.sh` emits each input with bdc/auto.py + `BDC_AUTO=1 bdc/emit.py --no-top`, under flow v30's `BDC_*` knobs.
The md5 covers kernel.v without line 1. Four trees are compared:
- a = v30 (8b5a9d81c4, ffm_ab2's checkout)
- h = HEAD 2106402e04 (v30 + M3)
- b = HEAD + ffm.patch (v31)
- f = 8b5a9d81c4 + ffm.patch (ffm_ab2's arm, committed the way ffm_ab.sh commits it)

The inputs are every fixture set the suite and the validation set use: cloud/fixtures/frontend (111), _u4 (12) and
_p8 (9); the validation fixtures frontend (17), _u4 (6), _p8 (1) and _u8 (6); and the 10 memo-rewrite MLIRs of
cache_v11.tsv. That is 172 inputs.

Result:
- **51 CHANGED, 78 SAME.** 43 are refused by every tree (38 LSQ, matvec / trisolv over 1024 words, 3 parse errors). No
  input is newly refused or newly emitted.
- Every changed input has a bd_mem. M3 alone changes 4 inputs (test_memory_10 / 18 x2, the cloud and validation copies),
  and ffm changes those 4 too.
- Checks: the v30 md5s equal memtree's `emdiff_mt3_head.txt` (e.g. fill 02ae7ff1). The RFAST counts in ffm_ab2's built
  netlists equal the scan's (fill 20; test_memory_12 x2 5, u4 12).

| group | changed (kernel, form) pairs | re-timed |
|---|---|---|
| the 37 | 21 kernels, 22 pairs: binary_search, dot2, fill, fir, gather, if_convert, if_loop_1, if_loop_2, iir, image_resize, loop_path, memsum, mul_example, nested_loop, share_test_1, share_test_2, single_loop, sumi3_mem, vector_rescale, video_filter, while_loop_3 (x2 and p8; v30 ships p8) | all 21 x 4 seeds = 84 rows |
| the 21 | countnegative, crc32buf, edn_fir (x2, x4), if_loop_3, ns_search, test_memory_10, test_memory_12 (x2, x4), test_memory_18 | 8 kernels x 4 = 32 rows |
| the 21, no ratio | matrix (x2, x4): its refused row (one call ~1.35 ms is over the GLS judge's 1.2 ms batch bound) | not re-timed |
| x8 (u8v: edn_fir, test_memory_12, matrix) | x8 is not in v30 or v31 (u8m is undecided) | none |
| suite only (sobel, spmv, stencil_2d, test_bitint, test_bool_array, test_flatten_array, test_memory_1, test_memory_2, test_stdint) | run_suite.sh only: no headline or validation row | none |

16 of the 37 and the other kernels of the 21 do not change. Their v30 rows are v31's.

## What exists already (4 seeds at a v31-equivalent checkout)

**ffm_ab2's arm tasks** (8b5a9d81c4 + ffm.patch) emit v31's netlist on 47 of the 51 changed inputs. The four that differ
are test_memory_10 / 18 (cloud and validation copies): there the arm emits 921d6c1a / 44c76bb7, and v31 emits 464f87da /
8ab3bb48. So the arm's routes are v31's routes for:
- 11 of the 37: fill, gather, if_convert, if_loop_1, iir, image_resize, memsum, nested_loop, share_test_2, video_filter,
  while_loop_3 (its step tries x2 and p8).
- 4 of the 21: countnegative, edn_fir, if_loop_3, test_memory_12 (each step tries x2 and x4).

Status at 09:47 UTC: 80 of 85 tasks finished. The landed arm tasks are all PASS / EQUIVALENT / clean, and every ctl task
rebuilt v30's sdf. edn_fir's arm tasks 61-64 are still running.

**mt_ab's arm tasks** (v30 + M3) emit 9056abb5 / 04285b92 on test_memory_10 / 18. That is not v31: ffm moves both
kernels too. Neither A/B therefore built test_memory_10 / 18 at v31.

**Missing: 14 kernels x 4 seeds = 56 builds** (`tasks_build.txt`):
- 10 of the 37 that ffm_ab2 did not sample: binary_search, dot2, fir, if_loop_2, loop_path, mul_example, share_test_1,
  single_loop, sumi3_mem, vector_rescale.
- 4 of the 21: crc32buf, ns_search, test_memory_10, test_memory_18.

Each task line carries the x2 md5 v31 must emit. The body refuses a fixture that emits anything else.

## Requests (drafts: `requests_NOT_FILED/`)

| request | lines | #CLUSTER | tasks x cores | time basis (3x the farm's longest run of the same kernels and form; cap 720) |
|---|---|---|---|---|
| v31b_long | tasks_build.txt 1-20: fir, share_test_1, sumi3_mem (set h); ns_search, crc32buf (set v, x2) | array=1-20 cores=2 mem=16G time=720 | 20 x 2 | fir 716, crc32buf 604, share_test_1 531, sumi3_mem 519, ns_search 920 (AT the cap: v30's longest was 5.1 h, 2.3x margin) |
| v31b_short | 21-56: binary_search, dot2, if_loop_2, loop_path, mul_example, single_loop, vector_rescale (h); test_memory_10 / 18 (v, x2) | array=21-56 cores=2 mem=16G time=370 | 36 x 2 | binary_search 369, vector_rescale 353, loop_path 342 |
| v31e1_v | edge part e1V: countnegative, edn_fir, if_loop_3 (ffm_ab2's routes) | array=1-12 cores=4 mem=32G time=720 | 12 x 4 | if_loop_3 755 (over the cap), countnegative 550 |
| v31e1_l | e1L: memsum, nested_loop, video_filter, while_loop_3 p8 | array=1-16 cores=2 mem=16G time=720 | 16 x 2 | video_filter 1126 (over the cap: 6.3 h longest, 1.9x margin) |
| v31e1_s | e1S: fill, gather, if_convert, if_loop_1, iir, image_resize, share_test_2, test_memory_12 | array=1-32 cores=2 mem=16G time=240 | 32 x 2 | iir 229 |
| v31e2_v | e2V: ns_search, crc32buf (v31b's routes) | array=1-8 cores=4 mem=32G time=720 | 8 x 4 | **ns_search AT RISK**: its v30 edges took 3.1-11.0 h (val_edge_a1/10 39714 s, 95% GLS simulation over 3 serial stages): 1.1x margin |
| v31e2_l | e2L: fir, binary_search, if_loop_2, loop_path, sumi3_mem | array=1-20 cores=2 mem=16G time=720 | 20 x 2 | loop_path 716 |
| v31e2_s | e2S: dot2, mul_example, share_test_1, single_loop, vector_rescale, test_memory_10 / 18 | array=1-28 cores=2 mem=16G time=240 | 28 x 2 | share_test_1 238 |

Memory: no v31 task is x8. Builds and the L / S edges use 16G with 2 cores, as ffm_ab2, val_build and tfedge_* did. The
V edges use 4 cores and 32G, as val_edge_a1 / a2 did (4 GLS jobs of the largest validation designs at once). Each
header gives the history behind its numbers. The run times are in `hist/` (suite_hist.tsv, val_hist.txt,
vedge_hist.txt, hedge_hist.txt, ffm_ab2_times.txt), read from origin/claude/cluster results.

Totals:
- builds: 56 tasks / 112 cores
- e1: 60 tasks / 144 cores (56 / 128 if edn_fir's arm does not land)
- e2: up to 56 tasks / 128 cores (fewer if a build fails)

## Bodies

- **`v31_code.sh`**: `v31_emit FX` (the scan's emission, under the flow's knobs) and `v31_check`. v31_check runs v30's
  greps on the flow scripts, then the fingerprint:
  - validation test_memory_10 emits 464f87da (v30 42281b4c, v30 + M3 9056abb5, v30 + ffm 921d6c1a)
  - fill emits 6cb2375a (v30 02ae7ff1)
  - collatz emits 2799bb06 (unchanged)

  Every body runs it before building: a checkout without ffm, or without M3, FLOW-FAILs.
- **`v31_build.sh`** (`RQ=... exec bash research/data/v31/v31_build.sh`): line TASK of tasks_build.txt
  (`kernel seed set form expect`).
  - Shared with ffm_ab.sh / vbuild.sh: the npnr_a18 checks, `toolchain.sh` and the export line (byte-identical to ffm_ab.sh's).
  - Set h: suite_x4.sh, the flow's per-kernel step (x2, then u4 / p8 where cloud fixtures exist; the faster passing form
    ships). Fixture from cloud/fixtures/frontend, cache_v11.tsv, ffm_ab.sh's output layout.
  - Set v: suite_one.sh x2 as vbuild.sh runs it. Validation fixture and vectors, cmp-guarded against any cloud copy;
    cache_val.tsv.
  - Every form's emission must equal the line's md5. `built_from.txt` records the RFAST counts.
- **`v31_edge.sh`** (`PART=... exec bash research/data/v31/v31_edge.sh`): line TASK of the part's lines in
  `edge_tasks.txt` (`part set form kernel seed spec`).
  - Runs v31_check, then checks the spec's kernel and seed.
  - Set h: refreshes the cloud fixture; an x4 / p8 spec must name cloud/fixtures/frontend_F.
  - Set v: the form's validation fixture and vectors, as vedge.sh.
  - Runs `OE_J = CA_JOBS = JOBS research/tools/ouredge/edge_task.sh SPEC`. edge_task.sh rebuilds the route and refuses
    any sdf that is not the spec's (REBUILD-FAILED).
- **`mk_v31_specs.sh PART REQ...`**: the specs, from the farm's results.
  - It refuses a part that a filed request already names.
  - It archives origin/claude/cluster results/REQ and takes each (kernel, seed)'s shipped route:
    - from the line `form=` for a suite_x4 task;
    - from suite_x4.sh's rule across the forms for per-form validation tasks.
  - It requires PASS / clean / EQUIVALENT. A run whose trim / start / seed / sizes file SKIPPED.txt lists gets no spec.
  - Counting rules: an ffm_ab2 "arm ffm" task counts only for a kernel whose changed.tsv row says `ffm_ab2`
    (test_memory_10 / 18 never). Other requests count only their "arm v31" tasks.
  - It runs mk_board_specs.py `--all --inplace --stagefix` with the part's body as `--part-env`, and copies start / trims
    to `specs/F/`. Lines are written in V / L / S order.

  Part e1 is already made (`specs/log_e1.txt`): 56 specs from ffm_ab2. A rerun is byte-identical.

## The dependency: edges need specs, specs come from builds

The work is filed in two stages, not as one combined body:

1. **At adoption: v31b_long, v31b_short, and part e1** (v31e1_v / l / s).
   - e1's routes are ffm_ab2's arm routes. Their netlists are v31's (f = b on those 47 inputs), so the specs exist
     already.
   - Before filing e1, wait until ffm_ab2 is done (edn_fir 61-64), then rerun `mk_v31_specs.sh e1 ffm_ab2` and commit:
     e1V grows from 8 to 12 lines (edn_fir 5-8, if_loop_3 9-12).
   - If edn_fir's arm fails, e1V stays at 8: set its array to `1-8`.
2. **When v31b lands: part e2.**
   - Run `mk_v31_specs.sh e2 v31b_long v31b_short`, commit, set each e2 request's array to `grep -c` of its part, and file.
   - A build that is not PASS / clean / EQUIVALENT gets no spec. Its rows are MISSING and its Dynamatic side UNPAIRED, as
     in v30.
   - A part may be filed in pieces as builds land, provided mk_v31_specs.sh is not rerun for it afterwards: it refuses
     once a request names the part, so line numbers cannot shift under a filed request.

Why not one build + edge body per task:
- ns_search alone is 5.1 h of build plus up to 11 h of edge, over the 720-min cap.
- The rule-A gate and the build's PASS / clean status should be read before edge time is spent.
- v30's validation ran the same way (val_build -> vspecs -> val_edge).

Critical path: v31b (up to 12 h), then mk_v31_specs e2 (minutes), then e2 (up to 12 h). The full v31 table is therefore
about a day after filing.

## Queue and filing order

Snapshot at 09:47 UTC: origin/claude/cluster status at 09:42 UTC; requests with a file at HEAD, plus formal's
np_np_sel_a.
- In flight: about 100 tasks / 242 cores.
  - ffm_ab2: 5 x 2
  - gensuite_c: 13 x 2
  - gensuite_v: 11 x 2
  - if_ab: 40 x 2 (submitted)
  - np_np_sel_a: 24 x 2
  - val_dyn_pr2: 4 x 8
  - dynedge38_u4bc: 2 x 8
  - dynedge38_u8ru: 1 x 8
- Waiting:
  - gensuite_a: 89 x 2 (on cores)
  - racefind_v1: 175 x 2 (on task room)
  - ruleval_v3 / ruleval_v8: 175 x 4 each (on task room)

The limits are 300 cores and 250 tasks per account, shared with formal. A request has been seen to go only when its
whole array fits. Smaller requests have gone ahead of an earlier waiting one: if_ab and np_np_sel_a went while gensuite_a
waited.

Suggested order:
1. v31b_long (40 cores): the critical path.
2. v31b_short (72).
3. v31e1_s (64), v31e1_l (32) and v31e1_v (48) as room allows.

Two things are research's call:
- `v31*` sorts after gensuite_a, racefind_v1 and ruleval_v*, so it starts by backfill.
- Backfilling may delay gensuite_a, which needs 178 free cores.

Peak if everything at adoption fits at once: 116 tasks / 256 cores.

Against the limits at 09:47 UTC:
- About 58 cores and 150 task slots are free.
- v31b_long (20 tasks / 40 cores) fits now. v31b_short (72 cores) and the e1 parts wait for cores.
- racefind_v1 and ruleval_v* need 175 task slots each, so they start only when at most 75 tasks are queued or running.
  v31's tasks occupy those slots too.

## Dry runs (`dryrun/`)

`dryrun/dryrun.sh CLONE REQUEST TASK TAG` runs a request file from the root of a private clone at the stand-in head, with
TASK / OUT / RUNS / SHARED / JOBS set as the farm sets them. In the clone, suite_x4.sh, suite_one.sh and edge_task.sh are
stubbed: each records its arguments, HEAD, the env knobs, the fixture md5, the forms, the memo row and the vectors md5,
then stops.

Build tasks:
- 1 (fir s1, h): fixture f182b411, cache_v11, memo none, vectors fir.hex.
- 13 (ns_search s1, v): fixture c8f42261, the val_build record's; cache_val; kernels/ns_search/vec.hex.
- 21 (binary_search s1): fixture 65bbea74.
- 49 (test_memory_10 s1, v): 6f98d4ce, the val_build record's.

All four pass v31_check and hand the step the right arguments. The lanes would check out the stand-in head.

Negative controls, each FLOW-FAILED before the step was called (the stub recorded nothing):
- Build tasks 1, 13, 21 and 49, and edge task e1S/1, with bdc at 2106402e04 (v30 + M3): "test_memory_10 emits
  9056abb5".
- Task 49 with bdc at v30 + ffm: "emits 921d6c1a".
- Task 21 with a wrong expected md5: "binary_search x2 emits da518169, flow v31 emits b32eb14c".

Edge tasks (each fixture is the one ffm_ab2 built from):
- e1S/1 (fill s1 x2): fixture c682beac, sdf 651be8ac, kernels/fill/vec.hex.
- e1L/13 (while_loop_3 s1 p8): MLIR cloud frontend_p8 fe06f06e, build/frontend 78634e03, sdf d40e0442.
- e1S/29 (test_memory_12 s1, v): fixture fe687f15, sdf 001d3e38.
- e1V/5 (if_loop_3 s1, v): fixture 798c9b3a, vectors f81150c7 (the validation vectors), TRIMS present.

**Real rebuilds** (`dryrun/rebuild_*.log`): board_rebuild.sh of e1 specs fill s1 and test_memory_12 s1 at the stand-in
head, with nextpnr npnr_a18 8eb763d9512916cd. `toolchain.sh` passed. The sdf must be the spec's.
- test_memory_12 s1: "board_rebuild: test_memory_12 seed 1 OK -- sdf 001d3e38" (the spec's), ffmux-clean, run with
  BQ_FASM_REPORT=1 as v31_edge.sh sets it (10:04 UTC).
- fill s1: "board_rebuild: fill seed 1 OK -- sdf 651be8ac" (the spec's), ffmux-clean, with BQ_FASM_REPORT=1 (10:24 UTC).
- Both first runs lacked BQ_FASM_REPORT=1, which was the helper's mistake. They reproduced the sdf and then stopped at
  the fasm-placeholder check (`*_noreport.log`). The trimmed fasm md5s agree across each route's two
  runs (test_memory_12 64359697, fill 72eadcea).

This shows, for these two routes only, that ffm_ab2's arm routes rebuild to the same sdf at a v31 head. The farm
recorded no fasm, so the bits are not compared.

Not dry-run: a set-v u4 edge (edn_fir's arm may ship u4 for some seeds). No such route exists yet. The u4 fixture path
is vedge.sh's, and edge_task.sh's sdf check refuses a wrong rebuild.

## Assembly: v31's tables next to v30's

**`research/tools/headline38/assemble_v31.sh`** (draft) reads `changed.tsv`, `edge_tasks.txt`, the `v31e*` requests'
arrays and their results on origin/claude/cluster. For each (kernel, seed) of a changed kernel, the v30 row is replaced
by the v31 edge, or by MISSING if it has not landed or has no spec. It writes:
- `research/data/headline38/ours_v31.tsv`: ours_v30.tsv with the 84 rows replaced (forms labelled as v30's, u4 = x4).
- `dyn_v31s.tsv` = dyn_v30s.tsv and `dyn_v31best.tsv` = dyn_v30best.tsv, since ffm / M3 never touch the input MLIR. If a
  replaced row ships a different form than v30's, the script stops, because there is no form-matched row.
- `table_v31s.txt` (the headline, form-matched) and `table_v31best.txt`, using table38.py with assemble_v30.sh's
  UNPAIRED pairing.
- `research/data/v31/val21/`: the 21 under v31 (ours_val.tsv with 32 rows replaced). Dynamatic form-matched and
  faster-form rows come from validation/table/dyn_all.tsv by assemble_val.sh's rule, and the tables by assemble_val.sh's
  table38.py options. **The validation table (`research/data/validation/table/`) is not touched: it stays flow v30.**
- `research/data/v31/rows_v31.tsv`: every replaced row with v30's lat_edge beside v31's.

Checks (`dryrun/assemble/`):
- `V31_SELFTEST=1` substitutes v30's own rows: all four tables equal table_v30s / best and table_vals / best line for line
  (SAME x4).
- `V31_SELFTEST=neg` doubles one row per group: all four DIFFER.
- On a fake origin/claude/cluster in the private clone, 3 landed rows replace v30's, the rest are MISSING / UNPAIRED with
  a PARTIAL head, and a result whose kernel disagrees with its line stops the script.

**The full suite (37 + 21)**, once suitejoin.patch lands (`research/tools/headline38/suite_full.txt`,
assemble_full_v30.sh): `assemble_full_v31.sh` is assemble_full_v30.sh with these inputs swapped:
- the 37 from ours_v31 / dyn_v31{s,best};
- the val group from research/data/v31/val21/;
- the per-group checks against table_v31* and val21/table_val21_v31*;
- output to `research/data/headline38/full_v31/`.

It reports next to full_v30 (draft: `assemble_full_v31.sh`, see the MANIFEST).

Draft tested in the private clone, with suite_full.txt and assemble_full_v30.sh taken from suitejoin.patch:
- With assemble_v31.sh's self-test rows, its four group checks are SAME. Its full table_s / table_best equal
  assemble_full_v30.sh's line for line (56 lines each; full_v30 form-matched geomean 1.005 over 50 kernels).
- With the neg rows, both full tables DIFFER.

Logs: `dryrun/assemble/full_*.log`.

## PREDICTION draft (research to set before filing)

The A/B sampled the change on ship latency, not on the GLS edge. ffm_ab2's arm vs v30's build, geomean over the seeds
(ab_judge.py, 80 of 85):

| kernel | ratio | kernel | ratio |
|---|---|---|---|
| fill | 0.994 | gather | 0.972 |
| if_convert | 1.010 | if_loop_1 | 0.982 |
| iir | 1.006 | image_resize | 0.988 |
| memsum | 1.006 | nested_loop | 1.019 |
| share_test_2 | 1.013 | video_filter | 0.998 |
| countnegative | 1.013 | if_loop_3 | 0.547 |
| test_memory_12 | 1.024 | | |

mt_ab gave test_memory_10 0.958 and test_memory_18 0.932 (M3 alone). Draft:
- **the 37, form-matched: 0.829 -> 0.82-0.84.**
  - The 11 sampled kernels move the geomean by under 0.1%.
  - The 10 unsampled kernels, at the sample's 0.97-1.02 each, move it by -0.7% to +0.5%.
  - Route scatter on the 84 new routes adds about the same again.
  - No kernel of the 37 crosses 1.0 because of v31 alone.
- **the 21 under v31: 1.741 -> about 1.62-1.70**, carried by if_loop_3 (about 0.55 of v30). The other 7 changed kernels
  are each within about 0.93-1.05.

## What this does NOT show

- No v31 route has been built or timed by this work. The plan's numbers are farm history and A/B ship latency, not edges.
- The dry runs stub the flow step. They show that the right fixture, form, cache, vectors and checkout are handed over,
  not that the build passes. The two real rebuilds cover two e1 specs, not every spec.
- The stand-in head is not the adoption commit. v31_check must pass at the real head before filing; the bodies refuse to
  run otherwise.
- Times at the cap (ns_search edge, video_filter and if_loop_3 edges, ns_search build) may time out. If they do, their
  rows are MISSING, never estimated.
- The queue snapshot is from 09:47 UTC. Whether `v31*` backfills ahead of the waiting requests is the farm's rule, which
  was observed, not read.

## NOT FILED (2026-12-22 13:5x UTC)
ffm_ab2 fails its decision rule (edn_fir 1.049; research/data/ffmem/README.md RESULT), so ffm is not adopted and the
campaign prepared here (v30 + M3 + ffm, 51 of 172 fixtures changed) is not filed. M3 alone changes test_memory_10 / 18
only. The next re-timing campaign is built from the A/Bs now running (ifconv, divack, exitmerge, storeonly), once they
are decided; this directory's scripts are the model.
