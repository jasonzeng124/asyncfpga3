#!/bin/bash
#CLUSTER array=1-16 cores=2 mem=16G time=120
# memtree2p_ab (DRAFT by helper heldout5 2026-12-23; NOT filed -- research files it at its own commit): the tree chain L L S
# with its store alone on RAM port B (BDC_MEM_TREE2P; research/data/heldout5/README.md, t2p.patch), the speed A/B at the
# current flow (v33's code + the checkout's landed rule set) on npnr_a21 (v32_tc: e5015ac1c00ecc25, BD_NPNR_REQUIRE=a21).
# Tasks (research/data/heldout5/tasks.txt, "kernel seed form arm"): test_memory_18 then test_memory_10, x2, seeds 1-4, t2p +
# same-checkout ctl = 16. PROGRAM 4.4: only these two kernels' circuits change (census.tsv; keep/census: 121 / 123 fixtures
# byte-identical with the knob on, 123 / 123 with it off, at c100d8aad5).
# PREDICTION and decision rule: research/data/heldout5/PREDICTION.md (stamped 2026-12-23T18:54:31Z, before any routed result).
# time=120: mt_ab's (the same two kernels, x2, 2 cores: its local task took 23 min); mem 16G as mt_ab / selab_ab.
# CHECK AT FILING: git apply --check research/data/heldout5/t2p.patch at the filing head (else every arm task refuses:
#   re-cut); bash research/data/heldout5/t2p_ab.sh refuses a ctl checkout that already has MEM_TREE2P.
# START-TEST: task 1 (test_memory_18 s1 t2p) run locally as the farm runs it (helper heldout5, CPU 54, nice 10):
#   research/data/heldout5/starttest/ (result line, task.txt with the nextpnr sha, phases).
# READ: python3 research/tools/ab_pair_ctl.py memtree2p_ab research/data/heldout5 --kwin-only (fetch origin claude/cluster
#   first), plus collision_files=0 on every t2p result line (decision test 1).
export RQ=memtree2p_ab
exec bash research/data/heldout5/t2p_ab.sh
