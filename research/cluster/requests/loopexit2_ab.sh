#!/bin/bash
#CLUSTER array=1-12 cores=2 mem=16G time=720
# loopexit2_ab (research; PREPARED by helper exitwide 2026-12-22 as em2_ab, FILED 2026-12-22T18:38Z by research; named to sort after gendyn_*): the exit-merge v2 A/B
# (research/data/exitmerge/v2/README.md "The A/B"; PREDICTION research/data/exitmerge/v2/PREDICTION_1524Z.txt, written
# 15:24:38 UTC before any routed arm result). v2 (fe_exitmerge_v2.patch, re-cut at ba7eeaec09 after the ifconv landing)
# widens step 4h's latch to any total pure latch (add/sub/mul/shifts/logic/icmp/select/casts, one-entry phis; no divider,
# memory, call or fence) and adds formal A107 Q5's two refusals. The 125-kernel scan: v2 == v1 on 123 kernels; it newly
# rewrites prime (validation; latch mul + icmp) and expint (no shipped route, not timed); binary_search and ns_search
# fixtures byte-identical to v1's.
# Task N = line N of research/data/exitmerge/v2/tasks.txt ("kernel seed set arm"): 1-6 the arm em (prime s1-4, ns_search
# s1-2, set v) on the fixtures HEAD's frontend + v2/fe_exitmerge_v2.patch makes with FE_EXITMERGE=1 (v2/gen_fx.txt, made
# at ba7eeaec09); 7-12 their controls (task N + 6, the same kernel and seed, built at the same checkout without the patch).
# ns_search s3 / s4 are NOT here: they come from loopexit_ab (tasks 7 / 8: v1's arm, whose handshake 61e2ac30 is v2's;
# s3 0.861 against its own same-checkout ctl, task 15; s4 0.834 against v30's val_build_s4m/62, its ctl task 16 lost; all 7
# of loopexit_ab's ctls that came back reproduce v30 exactly: research/data/exitmerge/README.md, 17:29 UTC). This
# request's ns_search s1 / s2 complete the 4-seed ns_search figure lost to preemption there (loopexit_ab tasks 5 / 6).
# v30's records (ab_judge.py's pin: prime val_build_s1/2, _s2/19, _s3/36, _s4m/53; ns_search val_build_s1/11, _s2/28)
# are only a reproduction reference.
# Body research/data/exitmerge/v2/em2_ab.sh = research/data/exitmerge/em_ab.sh with v2's directory, patch, tasks and memo
# (v2/cache_em.tsv = cache_val.tsv at ba7eeaec09 + 2 rows "none ... exitmerge_v2": prime c35d32d4, ns_search 61e2ac30).
# cores=2 mem=16G as val_build / loopexit_ab; time=720: prime's v30 builds took 2 h 46 - 5 h 05, ns_search's up to 5 h 07
# (3x is above the 720 cap).
# DRY RUN: tasks 1 / 5 / 7 / 11 with a stubbed step at ba7eeaec09 and again at 898e9480de (storeonly landed; v2/dryrun/dryrun.txt,
# dryrun_898e.txt): right head, fe_exitmerge.py, fixtures, memo rows, forms, vecs and nextpnr per arm.
# No local pilot (prime s1's v30 build took 5 h 05).
# READ: result.txt per task (suite_x4.sh's shipped line with form=): ratio = task N's lat_call_sum_ns / task N+6's.
export RQ=loopexit2_ab
exec bash research/data/exitmerge/v2/em2_ab.sh
