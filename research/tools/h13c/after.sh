#!/bin/bash
# after.sh PID CMD... -- wait until PID exits, then run CMD
P=$1; shift
while kill -0 $P 2>/dev/null; do sleep 20; done
exec "$@"
