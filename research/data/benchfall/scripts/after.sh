#!/bin/bash
# after.sh PID LANE CPUS NAME... -- wait for PID (an orphaned run of the old lane) to end, then lane2.sh
P=$1; shift; while kill -0 "$P" 2>/dev/null; do sleep 10; done
exec /tmp/bot/tmp/bf/keep_src/lane2.sh "$@"
