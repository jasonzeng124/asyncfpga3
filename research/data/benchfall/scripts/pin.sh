#!/bin/bash
# pin.sh PID CPUS -- set the affinity of PID and all its descendants (all threads)
tree() { echo $1; for c in $(pgrep -P $1); do tree $c; done; }
for p in $(tree $1); do taskset -a -pc $2 $p > /dev/null 2>&1; done
