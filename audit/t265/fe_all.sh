#!/usr/bin/env bash
# T265: rebuild T262's fuzz / hand fixtures (audit/t262: gen.py's kernels and oracle, fe.sh's frontend, x2 plain + force-mc)
# in the scratch worktree RS (any commit whose bdc/frontend.sh and dyn_forcemc.sh equal c27d149049's) into $W/fx.
# usage: fe_all.sh   (RS, W, P from the environment); each frontend run capped at 1500 s (dynamatic-opt can hang).
T=/tmp/bot/repo/audit/t262; RS=${RS:-/tmp/bot/w_fe}; W=${W:-/tmp/bot/t265/fz}; P=${P:-12}
mkdir -p $W; export RS W
python3 $T/gen.py $RS $W 2 > $W/gen.log 2>&1 || { echo GEN-FAILED; tail -3 $W/gen.log; }
ks=$(python3 -c "import sys; sys.path.insert(0,'$T'); from kernels import K; print(' '.join(K))")
# one frontend per kernel at a time in RS would collide on build/frontend/K only per kernel: kernels differ, so parallel is fine
for k in $ks; do echo $k; done | xargs -P $P -I{} timeout 1500 bash $T/fe.sh {} x2 > $W/fe.txt 2>&1
echo FEDONE >> $W/fe.txt
