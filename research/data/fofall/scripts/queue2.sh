#!/bin/bash
# queue2.sh WAITPID TASK... -- after WAITPID (a running pilot of task $1's...) exits: post.sh of the waited task, then
# each TASK's pilot then its post.sh, one after another (the 3-core budget)
W=$1; WT=$2; shift 2
S=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/fofall/keep/scripts
while kill -0 $W 2>/dev/null; do sleep 30; done
$S/post.sh $WT
for t in "$@"; do $S/pilot.sh $t; $S/post.sh $t; done
