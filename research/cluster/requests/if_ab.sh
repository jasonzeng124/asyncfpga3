#!/bin/bash
#CLUSTER array=1-40 cores=2 mem=16G time=720
# if_ab (research, prepared by helper ifab, FILED 2026-12-22 by research): the frontend if-conversion A/B (research/data/ifconv/README.md
# "The A/B": the change, the kernels it changes, the PREDICTION and the decision rule, all committed before any arm result).
# Owner 02:05: the validation set's findings are flow work (valslow M7: a loop body's if/else diamond steers every value
# through the arms and merges it back); 02:00: time only the kernels a change changes -- here all five bdc emits whose
# fixture step 4f changes (none of the headline 37; none of if_loop_1 / 2 / 3).
# Task N = line N of research/data/ifconv/tasks.txt ("kernel seed set arm"): 1-20 the arm (the checkout's per-kernel step,
# suite_x4.sh, on the fixtures HEAD's frontend + research/data/ifconv/ifconv.patch makes: countnegative, xbingcd
# (validation), brhash, cmpchain, test_loop_free (suite kernels outside the 37) x seeds 1-4); 21-40 their controls.
# CONTROL, every kernel: its ctl task of the same seed in THIS request (task N + 20), built at the same checkout without
# the patch. Not v30's records: ffm (research/data/ffmem) may land before this runs, and it changes countnegative's
# emission (both arms; research/data/ifconv/emission.txt: the other four kernels are byte-identical under v30, HEAD with
# M3, and HEAD + ffm). task.txt names the checkout's fast fall (v30 or ffm). v30's val_build lat_call_sum_ns of
# countnegative / xbingcd (validation/specs/routes.tsv) is only a reproduction reference while the head has no ffm.
# Body research/data/ifconv/if_ab.sh = ffm_ab.sh's (the same toolchain checks, flow-code checks and export line). The farm has
# no Dynamatic, so the arm's fixtures were made by research/data/ifconv/gen_fx.sh (gen_fx.txt) and are committed, with
# ifconv.patch, in a private worktree of the task so every lane builds them; built_from.txt shows the lane's head and the
# selects of each form's compile and netlist. Memo: research/data/ifconv/cache_if.tsv (cache_val.tsv + 7 rows "none ... ifconv").
# cores=2 mem=16G as val_build / ffm_ab2; time=720: 3x the local pilot (3 h 29 min, countnegative x2) is 630, and brhash builds two
# forms (x2 and u4; v21 history 1.2-2.0 h per form on the farm), so the cap.
# PREDICTION: research/data/ifconv/README.md (countnegative 0.65, xbingcd 0.75, brhash 0.88 with the named unequal-arms
# risk, cmpchain 0.75, test_loop_free 0.92; no PASS / EQUIVALENT / clean rule lost; restated against an ffm control:
# unchanged).
# LOCAL CHECK: task 1 (countnegative s1, arm if) through the first body (same arm path) in a fresh worktree at ba914fe9e3 +
# these files committed locally, no build/frontend, as the farm runs it: 3 h 29 min; PASS draws 4/4, rule clean, bits
# EQUIVALENT, form x2, sdf ed18d4ce, lat_call_sum_ns 129360 (v30 val_build_s1/12: 170244, 0.760 on one seed); built_from.txt:
# lane head = the local ifconv commit with fe_ifconv.py, fixture 92623676, 4 selects in the compile and in every netlist.
# The amended body (tasks 1 / 9 / 21 / 29) dry-run with a stubbed step at 6e2970cb5e and at 6e2970cb5e + ffm.patch:
# right fixtures, forms and memo rows per arm, fast fall named (research/data/ifconv/README.md "Local pilot").
# READ: result.txt per task (suite_x4.sh's shipped line with form=): ratio = task N's lat_call_sum_ns / task N+20's.
exec bash research/data/ifconv/if_ab.sh
