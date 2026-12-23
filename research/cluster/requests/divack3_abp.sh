#!/bin/bash
#CLUSTER array=25-28,53-56 cores=2 mem=24G time=720
# FILED by research 2026-12-23T04:22:33Z as divack3_abp from claude/research 1038137814 + divack3_v32.patch (heldab keep md5 fa569820, committed with this file; divack_recut.patch git apply --check OK at 1038137814). Start-tests (heldab): task 17 (dv3, 7cdcb5acda) and 45 (base, 63b6bca298) PASS rule-clean EQUIVALENT.
# divack3_abp (prepared by helper divack3 2026-12-22; RE-CUT by helper heldab 2026-12-23 for flow v32 at claude/research 7cdcb5acda, checked at 63b6bca298; NOT filed):
# divack v3 = divack.patch v2 unchanged, judged against the flow that now carries divack3's two tool fixes
# (078d2d23c0, no knob). TWO arms (research/data/divack3/README.md section 6): base = the checkout (flow v32, npnr_a21) and
# dv3 = base + research/data/divack3/divack_recut.patch (divack.patch v2 re-cut on 61d6c3a6bd, where signoff's gates.patch
# collides with it in corner_audit.py; the same added / removed lines) committed in the task's private worktree. Task N = line N of
# research/data/divack3/tasks.txt: 1-28 dv3, 29-56 base (7 kernels x seeds 5-8), 57-64 test_divui seeds 9-12 x (dv3, base),
# 65 if_loop_3 s3 dv3 (divack_ab task 23's placement, replayed with the landed scale fix), 66 its base (README 6c). THIS request: prime only (the rest is divack3_ab;
# its tasks are 25-28 dv3 and 53-56 base). divack's ratio dv3 / base, same checkout.
# Body research/data/divack3/divack3_ab.sh: v32_code.sh's v32_tc + v32_check, the landed fixes present with no knob in base,
# divack absent from base; no CA_SCALE_EXACT / CERET_PRUNE_DEAD. Forms: x2 only (none of the 7 has an x4 / x8 / p8 fixture).
# time=720 (the cap): prime's same-kind tasks took 118-415 min in divack_ab (3x 415 is over the cap; its v30 build 5:05).
# mem=24G as divack3_ab.
# PREDICTION (README section 5, kept; restated for dv3 / base on the kernel window in section 6, before any result): dv3 / base
# prime 0.53 (0.45-0.65); every task PASS / EQUIVALENT, rule clean in every dv3 task.
# START-TEST by heldab: none of its own (the same body, start-tested on tasks 17 / 45 in divack3_ab's header); prime not run.
# READ: python3 research/data/divack3/divack3_judge.py divack3_ab,divack3_abp (kwin dv3 / base; bench ratio labelled)
exec bash research/data/divack3/divack3_ab.sh
