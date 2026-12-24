# Helper dynbuf2: final report (saved by the main session 2026-12-23; the harness refused the helper a REPORT.md)

Filed from its hand-off (3be9f8fd2e): dynbuf_oma / omb / omc (385 on-merges routes) and dynbuf_milp (154 tasks), with its
tools and data under research/data/dynbuf and research/tools/dynbuf. This folder keeps its start-tests and reference scripts.

## Slowest milp task, local start-test (task 1, branchloop@front_v20 fpga20, 10 CPs)
08:42:45-09:05:12Z, CPUs 22-24 shared (load 60-79): status=OK, 10/10 arms ok, 0 infeasible, CBC time limit on 7; wall
22.4 min, CPU 2355 s, maxrss 78 MB. time=150 leaves 6.7x (an fpl22 task has one more CP: ~25 min, >= 5x).

| CP | buffers | cycles_sum | milp_wall_s | CBC | hw | wall |
|---|---|---|---|---|---|---|
| 2 | 61 | 1434 | 425.8 | O5T1 | e21c568d | 427 s |
| 2.5 | 49 | 952 | 431.2 | O5T1 | 1d7e9b00 | 433 s |
| 4 | 42 | 545 | 308.2 | O5T1 | 08ad5f76 | 309 s |
| 5 | 36 | 473 | 304.8 | O5T1 | d42b080a | 305 s |
| 6 | 43 | 449 | 305.6 | O5T1 | 23c99dff | 307 s |
| 8 | 17 | 269 | 302.4 | O5T1 | 146bd093 | 304 s |
| 16 | 15 | 207 | 302.8 | O5T1 | dd03ca46 | 304 s |
| 32 | 14 | 172 | 12.4 | O6 | 71cf27bc | 14 s |
| 64 | 14 | 183 | 75.4 | O6 | 0354634a | 76 s |
| 100 | 14 | 172 | 133.2 | O6 | 71cf27bc | 134 s |

O5T1 = 5 MILPs optimal, 1 stopped at CBC's 300 s limit (incumbent used). CP 32 and 100 give the same placement.

## Step 4, after dynbuf_milp is done (README_all.md "Flow" 4-5, from the repo root)
    python3 research/tools/dynbuf/stage2.py research/data/dynbuf/scope_all.tsv $SHARED/dyn38/milp_out $SHARED/dyn38/front_milp research/data/dynbuf
    python3 research/tools/dynbuf/summarize.py research/data/dynbuf
    # write research/data/dynbuf/header_vars.txt first: KEY<TAB>value for STHEAD STRESULT STTIME STRSS MANDATE ("\n" allowed)
    for w in f20 f22 alt; do R=$PWD python3 research/tools/dynbuf/mkreq.py $w research/data/dynbuf/scope_all.tsv research/data/dynbuf/placements.tsv research/data/dynbuf research/cluster/requests; done
mkreq.py needs R = the worktree and writes straight into research/cluster/requests (a push files them). Pass 2
(collect_cols.py, pick.py pick, mkreq.py pick, pick.py table): README_all.md step 5.

## Checks before filing f20 / f22 (post_sweep_reference.sh does them, with the helper's paths)
1. Every CP of every milp_tasks.tsv row has $SHARED/dyn38/milp_out/<kf>/<algo>_<cp>.tar.gz; every dynbuf_milp result.txt status=OK.
2. summarize.py prints "failed 0"; an arm with status fail in arms.tsv is never staged (listed as refused).
3. `(cd $SHARED/dyn38 && sha256sum -c --quiet <repo>/research/data/dynbuf/fronts_manifest.sha256)` is silent; its date and
   file count go into MANDATE.
4. Each routes_f20 / f22 row's $SHARED/dyn38/<front>/<K> exists, file count = its manifest lines.
5. Every (kernel, front) of routes_om.tsv still has lines in the regenerated fronts_manifest.sha256 (the om wave reads it).
6. stage2.py stops rather than rewrite a differing staged dir; mkreq.py stops on an unfilled header placeholder.
7. Local start-test of one GLS-sample row on 22-24 with TMPDIR <= 35 characters (or COLUMNS=1000): gls_at_p PASS and
   gls_at_neg FAIL.

## yosys-abc hang (yosys_hang_tmpdir.txt)
Same design, only TMPDIR changed: lengths 30-35 finish, 38 / 42 / 44 hang every time; 44 + COLUMNS=1000 finishes with the
same netlist.

## Does NOT show
No MILP placement routed yet (no figure, factor or pick). Many arms are CBC incumbents, not optima (43 / 77 at CP 3, 7 / 10 on
task 1). CP 3 arms were made locally and the rest on the farm: an incumbent can depend on the machine. Task 1's timing is
from shared, loaded CPUs.
