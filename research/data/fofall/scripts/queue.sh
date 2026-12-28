#!/bin/bash
# queue.sh WAITPID TASK... -- run fofall pilots one after another (the 3-core budget), after WAITPID exits
W=$1; shift
while kill -0 $W 2>/dev/null; do sleep 30; done
for t in "$@"; do /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/fofall/keep/scripts/pilot.sh $t; done
