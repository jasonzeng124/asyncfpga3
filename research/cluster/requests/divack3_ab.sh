#!/bin/bash
#CLUSTER array=1-24,29-52,57-66 cores=2 mem=24G time=570
# FILED by research 2026-12-23T04:22:33Z as divack3_ab from claude/research 1038137814 + divack3_v32.patch (heldab keep md5 fa569820, committed with this file; divack_recut.patch git apply --check OK at 1038137814). Start-tests (heldab): task 17 (dv3, 7cdcb5acda) and 45 (base, 63b6bca298) PASS rule-clean EQUIVALENT.
# divack3_ab (prepared by helper divack3 2026-12-22; RE-CUT by helper heldab 2026-12-23 for flow v32 at claude/research 7cdcb5acda, checked at 63b6bca298; NOT filed):
# divack v3 = divack.patch v2 unchanged, judged against the flow that now carries divack3's two tool fixes
# (078d2d23c0, no knob). TWO arms (research/data/divack3/README.md section 6): base = the checkout (flow v32, npnr_a21) and
# dv3 = base + research/data/divack3/divack_recut.patch (divack.patch v2 re-cut on 61d6c3a6bd, where signoff's gates.patch
# collides with it in corner_audit.py; the same added / removed lines) committed in the task's private worktree. Task N = line N of
# research/data/divack3/tasks.txt: 1-28 dv3, 29-56 base (7 kernels x seeds 5-8), 57-64 test_divui seeds 9-12 x (dv3, base),
# 65 if_loop_3 s3 dv3 (divack_ab task 23's placement, replayed with the landed scale fix), 66 its base (README 6c). THIS request: every kernel but
# prime (prime is divack3_abp). divack's ratio dv3 / base, same checkout.
# Body research/data/divack3/divack3_ab.sh: v32_code.sh's v32_tc + v32_check, the landed fixes present with no knob in base,
# divack absent from base; no CA_SCALE_EXACT / CERET_PRUNE_DEAD. Forms: x2 only (none of the 7 has an x4 / x8 / p8 fixture).
# time=570: 3x the longest same-kind task of these kernels (divack_ab: digitdiv 190 min; digitsum 117, divmods 119,
# divmodu 87, test_divui 32, if_loop_3 132). mem=24G: divack_ab's divmods s3 arm died at 1:32 on 16G, consistent with OOM.
# PREDICTION (README section 5, kept; restated for dv3 / base on the kernel window in section 6, before any result): dv3 / base
# if_loop_3 0.17 (0.12-0.30), digitdiv / digitsum / divmods / divmodu 1.00 (0.96-1.04), test_divui 1.01 (0.96-1.06); every
# task PASS / EQUIVALENT, rule clean in every dv3 task. TEST (3) AMENDED before any result (README 6c): under signoff's gates a
# memory kernel is never clean (G I-capture unfixable; auto_size.sh:846 nneg counts it), so: task 65 adds no gate row its base
# (task 66) lacks and has the same NOT-CLEAN rows (rule, key). if_loop_3 reads NOT-CLEAN in both arms.
# START-TEST by heldab 2026-12-23 (local, 1 CPU each, this file's body, own RUNS/OUT, build/frontend = cloud/fixtures/frontend):
# task 17 (test_divui s5 dv3, tree 7cdcb5acda, 02:37-03:22Z): task.txt "v32_check ok, at cabdc4f413 = HEAD^ + divack_recut.patch
# 07358728", nextpnr e5015ac1c00ecc25, built_from uhold-LUT6_2 1 / ack_cut 1; status=PASS draws=4/4 rule=clean bits=EQUIVALENT
# lat_call_sum_ns=1944 kwin=1382568. task 45 (test_divui s5 base, tree 63b6bca298, 03:33-04:15Z): v32_check ok, uhold-LUT6_2 0;
# status=PASS draws=4/4 rule=clean bits=EQUIVALENT lat_call_sum_ns=1872 kwin=1294734. divack3_judge.py --local reads the pair:
# kwin dv3/base 1.068 (ONE pair, cross-commit 7cdcb5acda/63b6bca298: reported, not read; README 6b). Re-cut checks (README 6b):
# with CA_ACKCUT=0 the re-cut corner_audit = 63b6bca298's; with the cut it = v2's lines on prime s1; the cut acts on prime / il3.
# READ: python3 research/data/divack3/divack3_judge.py divack3_ab,divack3_abp (kwin dv3 / base; bench ratio labelled)
exec bash research/data/divack3/divack3_ab.sh
