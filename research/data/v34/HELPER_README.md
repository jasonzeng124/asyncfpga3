# v34flow keep/: the v34 refresh, re-made after the 19:32Z requeue (NOT FILED)

- research_data_v34/        research/data/v34 as it lands in git. Its README.md is the reference document: what one task
                            does, coverage, codes, requests, collecting, guards, decision rule.
- requests_NOT_FILED/       the wave-1 request files and their resume parts (*_r1.sh); FILE_ORDER.txt (the filing order
                            with dynwave); dynwave_split/ (dynwave's 16 drafts as 30 requests of at most 80 tasks, see
                            FILE_ORDER.txt).
- starttests/               rows.tsv (one row per start-test, with its stack, codes and nextpnr sha); the files of each test;
                            the harness (st.sh, final_steps.sh, rows.sh, split_dyn.sh, mkcost.sh, manifest.sh).
- cost.txt                  core-hours per wave (low / centre / high), the resume allowance and the farm share.
- PREDICTION.txt            stamped predictions: 17:26:44Z original, then sections C-E, each stamped before the runs it
                            predicts.
- MANIFEST.txt              every file with its md5 and what it is.

## What is filed (plan B)
- Wave 1 = 178 tasks:
  - the PICK part: seed 1 of every form of the 23 several-form kernels, 58 tasks (v34w1p_x8 / _l / _m / _s);
  - the SINGLE part: seeds 1-4 of the 30 one-form kernels, 120 tasks (v34w1s_l / _m / _s).
- Wave 2 = 92 tasks: the picked forms' seeds 2-5. research/data/v34/mk_wave2.sh writes it from wave 1's results.
- Every reported (kernel, form) gets 4 seeds. That is why the 178 counts seeds 2-4 of the one-form kernels, not 2-5.

## How main lands and files (exact commands; $K = $SHARED/helpers/v34flow/keep)
Work in a CLEAN worktree of origin/claude/research, AFTER the final v34.1b has landed. pin_codes.sh refuses a dirty tree.

    rm -rf research/data/v34 && cp -r $K/research_data_v34 research/data/v34
    git apply research/data/v34/mk_kernel_table_v34rerun.patch     # mk_kernel_table.sh: declared v34 reruns
    bash research/data/v34/mk_tasks_v34.sh --check || bash research/data/v34/mk_tasks_v34.sh
        # Re-makes each line's expected netlist from the LANDED tree. divack4 changes the emission of
        # digitdiv / digitsum / prime / if_loop_3 (lines 11, 12, 67, 87 and their seeds 2-4); line numbers stay.
    git add research/data/v34 research/tools/static/mk_kernel_table.sh
    git commit -m "v34 refresh draft (...)"
    bash research/data/v34/pin_codes.sh                             # prints V34_RULE_CODE / V34_FLOW_CODE
    git commit research/data/v34/v34_code.sh -m "v34 refresh: pin rule code R, flow code F"
    bash research/data/v34/checks/v34check_neg.sh . dce89878b4 <the commit before the landing>   # rc 0, every case ok
    (. research/data/v34/v34_code.sh; v34_check; echo rc $?)        # rc 0
    python3 research/data/v34/mk_requests_v34.py --factor <cost.txt's factors>   # writes research/data/v34/requests_NOT_FILED
        # identical to $K/requests_NOT_FILED/v34w1*.sh (cmp them; the requests depend only on tasks_v34.txt + history)

The pinned codes must equal those of the final start-test (starttests/rows.tsv, last row). If they do not, the landed
stack is not the one that was start-tested.

Then follow FILE_ORDER.txt:
- push 1: `cp research/data/v34/requests_NOT_FILED/v34w1p_{x8,l,m,s}.sh research/cluster/requests/`, commit, push.
- Wait for "submitted".
- push 2: `$K/requests_NOT_FILED/dynwave_split/*.sh` (or dynwave's own 16, see FILE_ORDER.txt) plus `v34w1s_{l,m,s}.sh`.

final_steps.sh does all of the above in a local clone (never pushed) and also runs the start-test through its request file:

    ROW=72 bash $K/starttests/final_steps.sh - 24,26 final <landed commit>

## How to collect
- Wave 1: run `research/tools/static/mk_kernel_table.sh research/data/static/kernel_table_v34` in a clean checkout of the
  filing commit. It finds the v34 requests by their body, archives result.txt / task.txt and runs collect_v34.py.
- Wave 2: run `bash research/data/v34/mk_wave2.sh v34w2`. Run it again as v34w2b, ... for kernels decided later.

## What each guard refuses
- v34_build.sh, at task start (status=FLOW-FAILED). It refuses a checkout when any of these holds:
  - its rule code or flow code is not v34_code.sh's;
  - a fingerprint line is off: v33's file read in place (emission / fixtures / steps), RULE_CORNERS="slow fast", the sign-off
    verdict, bench_sta's period, size_step in the rule code, route_ctl;
  - its nextpnr is not npnr_a21 e5015ac1c00ecc25;
  - a fixture does not emit the line's netlist.
- collect_v34.py exits 1 on a second result for a line, unless the later request is a declared rerun (V34_RERUN=1 /
  --rerun) or the first task left no result.txt. It also refuses:
  - a pick while any seed-1 form is WAITING, FLOW-FAILED or under another rule code;
  - a CLEAN that the tokens do not support: both corners, rj under the same code, both kernel windows PASS and whole, a21,
    clean trees.
- mk_wave2.sh skips lines that a filed request already names, and kernels whose pick is WAITING.
