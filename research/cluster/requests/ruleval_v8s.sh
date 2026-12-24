#!/bin/bash
#CLUSTER array=7,13,19,25,31,37,43,49,55,61,67,73,79,85,91,97,103,109,115,121,127,133,139,145,151,153,157,159,161,166,168,173 cores=4 mem=16G time=240
# RE-FILED 2026-12-23 00:29 UTC per the owner's 00:28 note: the runner's withdrawal is fixed, ruleval_v8 is withdrawn (task 2 COMPLETED, task 1 finishing, the rest cancelled or never submitted). This sample's runs + v8's tasks 1-2 are the ~30-route check. The body is unchanged.
# ruleval_v8s (research, 2026-12-22 23:37 UTC): ruleval_v8 cut to a sample, per the owner's PROGRAM 23:16 item 2 ("cut
# ruleval_v8 to a ~30-route sample under the 22:25 outcomes bar"). ruleval_v8 was submitted at 23:26 (tasks 1-2 started)
# and its request file is withdrawn in this commit; its tasks 1-2 (binary_search s1 / s2) count as part of this sample.
# Same body and task numbering as ruleval_v8 (TASK = line of research/data/speed/rule/rv3_routes.txt):
#   every 6th of the 151 headline routes from line 7 (25 routes, about one per kernel), and one x8 route per u8m kernel
#   (153 countloop s1, 157 horner s2, 159 iterative_sqrt s2, 161 quadrec s2, 166 twoloops s3, 168 varshift s1, 173
#   xorshift s2). Chosen by position before any result.
# Bar (owner 22:25, outcomes): the rule's verdicts, line sizes within one element at a ~1 ps boundary, and the
# knife-edge verdict decide; a byte DIFFERS that moves none of them is recorded and does not block rulefast7_v3 +
# rulefast8_c. Time: 240 as ruleval_v8 (no measured history yet; the x8 routes' rounds are ~1000-1400 s a band).
exec bash research/data/speed/rule/rv8_task.sh
