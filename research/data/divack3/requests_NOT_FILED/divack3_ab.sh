#!/bin/bash
#CLUSTER array=1-97 cores=2 mem=16G time=720
# divack3_ab (prepared by helper divack3 2026-12-22, NOT filed): divack v3 = divack.patch v2 unchanged + two opt-in tool
# fixes for the two ways divack_ab failed its decision rule (research/data/divack3/README.md sections 1-4): CA_SCALE_EXACT=1
# (corner_audit's verify re-timed a 1-link pad on a ~100 ns divider line as +2 ps: task 23's unfixable A row, ctl 47 / 50
# the same) and CERET_PRUNE_DEAD=1 (ce_return timed uhold$LUT6's INIT-dead joined -> O6 arc: the 4 CERET NEGs at the join).
# Task N = line N of research/data/divack3/tasks.txt: 1-28 dv3, 29-56 tls, 57-84 base (7 kernels x seeds 5-8 each: seeds 1-4
# would near-repeat divack_ab's placements), 85-96 test_divui seeds 9-12 x (dv3, tls, base), 97 if_loop_3 s3 dv3 (task 23's
# placement with CA_SCALE_EXACT).  divack's ratio dv3 / tls; the tools' tls / base; same checkout.
# Body research/data/divack3/divack3_ab.sh = divack_ab.sh's (same toolchain / v30 code checks, export line).
# time=720 as divack_ab (prime 3:26 there; its v30 build 5:05).
# PREDICTION (README section 5, written before any v3 build): dv3 / tls if_loop_3 0.17 (0.12-0.30), prime 0.53 (0.45-0.65),
# digitdiv / digitsum / divmods / divmodu 1.00 (0.96-1.04), test_divui 1.01 (0.96-1.06); tls / base 1.00 (0.98-1.02);
# every task PASS / EQUIVALENT, rule clean in every dv3 and tls task, 0 CERET NEG at a divider join in dv3 / tls.
exec bash research/data/divack3/divack3_ab.sh
