# dyncol brief (main session, 09:2xZ 12-24): collect the Dynamatic side at v34.1b (dynwave pass 2 + dynfair restart parts)

Read $SHARED/helpers/COMMON.txt first, then research/PROGRAM.md sections 2, 4.2 (Dynamatic fairness), 4.3, 5 item 3 (the
ONE re-based table: Dynamatic per 4.2), research/data/dynbuf/README_all.md (pass 2, pick), research/data/dynbuf/dynwave/
README.md (sections 5 PREDICTION P1-P8 / W1-W3 and decision rule, 6 collect / pick, 7), research/data/dynbuf/dynfair/
restart/README.md (the restart parts and what they can move), and the JOURNAL lines that mention dynrj341b / dynfair.
The flow is v34.1b (rule 9e84d69e6af3); our side's refresh (research/data/v34) is in flight. Deliver DATA and DRAFTS; file
nothing (the farm takes a request's head at submission: main files after reading your report).

STATE (main, 09:20Z): every dynrj341b_* part is done on origin/claude/cluster (results/<part>/status.txt). Rows without a
result.txt: 1omc2 2 FAILED, 2f20a 1 FAILED + 1 TIMEOUT, 2f22a 4 FAILED + 1 TIMEOUT, 3f20b1 2, 3f22c2 2, 3f22c3 1, 3f22d1 2
FAILED (check each: Slurm-level, or the body's own exit). dynfair's restart parts (dynbuf_milp_r, dynbuf_omra1 / omra2,
dynbuf_omrpba, dynbuf_pballa1-3 (2 FAILED each in a1 / a3), dynbuf_pballb, dynbuf_milp_l3600a / b) are done too.

GOAL: the Dynamatic seed-1 columns at v34.1b, checked, and the drafts for what is still missing.
STEPS (stop and report if a step says no):
1. tools/wave_check.py on the dynrj341b parts (and with --old as section 6 says): one patches= value (expected
   902edb1d502b), every routes row in exactly one part, the rows with no result, fasm_md5 equal to the old row's off port B.
2. Pass 2 exactly as dynwave README section 6 writes it (cols_p1.tsv, cols_pb.tsv; no results/dynbuf_* directory in it).
   Decide P1-P8 / W1-W3 against dynwave/PREDICTION.txt, with numbers; apply the decision rule as written (a P1 or P6 miss
   stops that part: explain it, do not paper over it).
3. The restart parts: collect them as dynfair/restart/README.md says (items 1 / 5 / 7 / 2: what each may move), and say
   which seed-1 picks / factors move on which kernels vs pass 2 alone.
4. pick.py: the seed-1 pick per kernel (front, arm, figure, kernel-only static time at SLOW_MAX as section 4.2 defines it),
   one table for all kernels that have a Dynamatic route, with the old (pre-v34.1b) column beside it and the reason for
   every change > 5 %.
5. Drafts (NOT filed, research/data/dynbuf/dynwave/requests_NOT_FILED or your keep/): (a) the rerun part(s) for rows with
   no result (same body, the rows' tasks, time from the same rows' history x3, max 720; a TIMEOUT row: split or say why
   not); (b) the pick wave (seeds 2-5 of each pick) with section 6's guards and mkreq.py's template. Test each draft
   locally on ONE row through its body before handing it over (short start-test; say the wall time). Cost in core-hours.
6. Deliver keep/: cols_*.tsv, the P-check record, the pick table, drafts + start-test rows, MANIFEST.txt, README.md (your
   report: what it shows and what it does not).
CPUs 28-31 (taskset), 16 GB. Worktree /tmp/bot/tmp/wt_dc (sparse), TMPDIR=/tmp/bot/tmp/dc. Toolchain: cells/verify/
toolchain.sh before any build (TC as the part bodies set it: they name their nextpnr; the Dynamatic side is unaffected by
our C++ round, say which nextpnr each row was routed with).
TIMES (date -u): interim message after step 2; final by 16:00Z 12-24, hard stop 18:00Z. The main session waits on you:
keep tool calls efficient (PROGRAM: ~30 an hour), long work in the background with a timeout.
