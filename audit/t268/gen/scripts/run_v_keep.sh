#!/bin/bash
# run_v_keep.sh WT TASK OUTROOT -- T268 audit: one gensuite_v task, as the farm runs research/cluster/requests/gensuite_v.sh
# (worktree WT at the request's commit 920108c0fd, build/frontend filled from cloud/fixtures/frontend, cwd = WT, TASK /
# OUT / RUNS / JOBS=2 / SHARED set), with ONE change: gs_task.sh's fin() does not delete the netlists, binaries and
# delay tables (a copy gs_task_keep.sh with the `find ... -delete` / `rm -rf` lines of fin() removed), so that my own vvp
# and generator runs can use the very netlists the task used.  Nothing else in the body or in gs_task.sh is changed.
set -u
WT=$1; TASK=$2; OR=$3
cd "$WT" || exit 1
SU=research/data/speed/gen/suite
sed '/^  find "\$O" -type f \\( -name/,/-delete 2>\/dev\/null$/d; /^  find "\$O" -type d \\( -name fid/d; /^  rm -rf "\$O\/bq" "\$O\/bin"; git/d' $SU/gs_task.sh > $SU/gs_task_keep.sh
chmod +x $SU/gs_task_keep.sh
diff $SU/gs_task.sh $SU/gs_task_keep.sh > "$OR/gs_task_keep.diff"
sed 's#research/data/speed/gen/suite/gs_task.sh#research/data/speed/gen/suite/gs_task_keep.sh#' research/cluster/requests/gensuite_v.sh > "$OR/body_v.sh"
mkdir -p "$OR/out" "$OR/runs"
export TASK OUT=$OR/out RUNS=$OR/runs JOBS=2 TMPDIR=$OR/tmp
mkdir -p "$TMPDIR"
/usr/bin/time -f "%e wall %U user %S sys" -o "$OR/time.txt" bash "$OR/body_v.sh" > "$OR/body.log" 2>&1
echo "done rc=$? $(cat "$OR/out/result.txt" | cut -c1-200)"
