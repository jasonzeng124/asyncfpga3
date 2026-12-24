#!/bin/bash
# run_farm9.sh -- one task of gensuite_a.sh as the farm runs it: fresh checkout at 9ec2733f40 (build/frontend filled from
# cloud/fixtures/frontend, as the farm does), cwd = its root, TASK / JOBS / OUT / RUNS / SHARED set, TMPDIR on /tmp
B=/tmp/bot/runs/gen_suite; F=$B/farm9; WD=$SHARED/helpers/gen_suite; O=$WD/local/farm9_dot2_s4
cd $F || exit 1
S0=$(date +%s); echo "start $(date -u +%FT%TZ) head $(git rev-parse --short=10 HEAD)" > $O/wall.txt
env TASK=86 JOBS=2 OUT=$O/out RUNS=$B/farm9_runs SHARED=$SHARED TMPDIR=/tmp/bot/tmp/gen_suite \
  bash research/data/speed/gen/suite/requests_NOT_FILED/gensuite_a.sh > $O/task_stdout.txt 2>&1
echo "exit $? end $(date -u +%FT%TZ) wall $(( $(date +%s) - S0 )) s" >> $O/wall.txt
