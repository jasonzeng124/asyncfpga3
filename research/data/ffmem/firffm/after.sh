#!/bin/bash
# after.sh PID NAME... -- wait for PID (an earlier chain.sh) to exit, then chain.sh NAME... (one queue: <= 3 cores)
while kill -0 $1 2>/dev/null; do sleep 30; done; shift
exec bash /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/firffm/keep/chain.sh "$@"
