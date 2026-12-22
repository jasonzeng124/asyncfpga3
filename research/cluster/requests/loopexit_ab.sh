#!/bin/bash
#CLUSTER array=1-16 cores=2 mem=16G time=720
# loopexit_ab (research; prepared by helper exitmerge as em_ab, FILED 2026-12-22 by the research agent; named to sort after gensuite_a): the frontend exit-merge A/B
# (research/data/exitmerge/README.md "The A/B": the change, the kernels it changes, the PREDICTION and the decision rule,
# all written before any arm result). trace37 (binary_search, M7 family, break form): the index passes the break steer,
# then a separate latch block's increment, bound test and second steer, every trip. Step 4h (bdc/fe_exitmerge.py,
# FE_EXITMERGE=1) folds the latch into the header and branches once per trip; the exits are told apart after the loop.
# Owner 02:00: time only what a change changes -- the scan of 125 kernels finds two: binary_search (headline) and
# ns_search (validation).
# Task N = line N of research/data/exitmerge/tasks.txt ("kernel seed set arm"): 1-8 the arm (binary_search s1-4, set h;
# ns_search s1-4, set v), on the fixtures HEAD's frontend + research/data/exitmerge/fe_exitmerge.patch makes with
# FE_EXITMERGE=1; 9-16 their controls.
# CONTROL, every kernel: its ctl task of the same seed in THIS request (task N + 8), built at the same checkout without the
# patch (task.txt names the checkout's fast fall, v30 or ffm). v30's records (ab_judge.py's pin: tripcut_a/1-4 and
# val_build_s1/11, _s2/28, _s3/45, _s4m/62) are only a reproduction reference.
# Body research/data/exitmerge/em_ab.sh = if_ab.sh's (the same toolchain checks, flow-code checks and export line) with
# ffm_ab.sh's set h. The farm has no Dynamatic, so the arm's fixtures were made by research/data/exitmerge/gen_fx.sh
# (gen_fx.txt) and are committed, with the patch, in a private worktree of the task so every lane builds them;
# built_from.txt shows the lane's head and each compile's fixture and cond_br count. Memo: research/data/exitmerge/
# cache_em.tsv (cache_val.tsv + 2 rows "none ... exitmerge").
# cores=2 mem=16G as val_build / if_ab; time=720: ns_search's val_build took up to 5 h 07 (3x is above the 720 cap);
# binary_search's v30 builds took 46-98 min.
# PREDICTION: research/data/exitmerge/README.md (binary_search 0.88 (0.80-0.95), ns_search 0.94 (0.85-1.02) with the named
# exit-block risk; no PASS / EQUIVALENT / clean rule lost).
# LOCAL CHECK: task 1 (binary_search s1, arm em) in a fresh worktree at 2775b11804 + research/data/exitmerge committed
# locally, no build/frontend, as the farm runs it: 56 min; PASS draws 4/4, rule clean, bits EQUIVALENT, form x2, sdf 8e72b45e,
# P 22062 (v30 27672), lat_call_sum_ns 12720 (v30 tripcut_a/1: 16242, 0.783 on one seed); built_from.txt: lane head = the
# local exitmerge commit with fe_exitmerge.py, fixture 8bd857b7, 11 cond_br in the compile and every netlist. GLS of both
# shipped routes (meas corner): loop-1 trip 27.16 -> 21.51 ns, loop 2 28.83 -> 22.72 (README "Local pilot").
# Tasks 1 / 5 / 9 / 13 dry-run with a stubbed step: right fixtures, memo rows, forms and vecs per arm (dryrun.txt).
# READ: result.txt per task (suite_x4.sh's shipped line with form=): ratio = task N's lat_call_sum_ns / task N+8's.
export RQ=loopexit_ab
exec bash research/data/exitmerge/em_ab.sh
