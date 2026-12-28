#!/bin/bash
# after3.sh PID LANE CPUS NAME... -- wait for PID (a run left by a stopped lane) to end, then lane3.sh
P=$1; shift; while kill -0 "$P" 2>/dev/null; do sleep 10; done
exec /tmp/bot/tmp/bf/keep_src/lane3.sh "$@"
