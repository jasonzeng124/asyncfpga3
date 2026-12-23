#!/bin/bash
#CLUSTER array=1-8 cores=2 mem=16G time=@TIME@
# memtree2p_ab -- RE-CUT DRAFT (helper memtree2p, 2026-12-23; supersedes heldout5's 16-task draft). NOT FILED: formal's answer
# to research/data/heldout5/formal_question.md (Q1 A104's two-port lines for L L S with two loads arbitrated on port A; Q2 the
# chain's collision race against UG473's 3000 ps at FAST_MIN; Q3 the guard) comes first (PREDICTION.md decision test 0).
# The tree chain L L S with its store alone on RAM port B (BDC_MEM_TREE2P, the A/B arm's define; t2p.patch, bdc/ only).
# Tasks (research/data/heldout5/tasks_t2p_v34.txt): test_memory_18 then test_memory_10, x2, seeds 1-4, ARM ONLY = 8.
# CONTROL = the v34 refresh's own rows of the same (kernel, seed, x2) (research/data/v34/tasks_v34.txt; one-form kernels have
# seeds 1-4 in its wave 1), at the refresh's rule code: each arm task runs the refresh's body (research/data/v34/v34_build.sh)
# on the refresh's row, in a private tree = this checkout + t2p.patch committed + v34_code.sh re-pinned to the arm's rule code
# (it differs from the control's in bdc/emit.py's blob only: checked), BDC_MEM_TREE2P=1; the flow code must equal the
# control's (checked). PROGRAM 4.4: only these two kernels' circuits change (census.tsv; keep/census at 8cca605118d:
# knob unset 123 / 123 fixtures byte-identical, knob set exactly test_memory_10 and test_memory_18 change).
# PREDICTION and decision rule: research/data/heldout5/PREDICTION.md (stamped 2026-12-23T18:54:31Z; addenda appended, stamped).
# FILING CHECKS (each one refuses every task if it fails, so check before filing):
#   1. @V34_RULE_CODE@ below = research/data/v34/v34_code.sh's V34_RULE_CODE at the filing head = the rule_code= of the
#      refresh's tm10 / tm18 rows (if the refresh was filed at another rule code, wait for its rows at this one, or re-cut);
#   2. git apply --check research/data/heldout5/t2p.patch at the filing head (bdc/emit.py, bdc/mem.py);
#   3. one local start-test of task 1 through this file (the body's guards: v34_check in both trees, the census emission, the
#      compiled kernel.v = census t2p, bdc_memport_2parb in the routed netlist); the start-test at 8cca605118d ran heldout5's
#      t2p_ab.sh body (research/data/heldout5/starttest/), not this one, because the refresh body was not committed yet;
#   4. @TIME@ = 3x the refresh's own tm10 / tm18 x2 history (max 720), else 3x the start-test's wall at 2 CPUs.
# READ: python3 research/data/heldout5/pair_v34.py --arm results/memtree2p_ab --ctl results/<the refresh's request(s)>
#   --ctl-rule-code @V34_RULE_CODE@ (fetch origin claude/cluster first); its tests: bash research/data/heldout5/test_pair_v34.sh.
export RQ=memtree2p_ab CTL_RULE_CODE=@V34_RULE_CODE@
exec bash research/data/heldout5/t2p_v34.sh
