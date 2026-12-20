#!/usr/bin/env bash
# T266: the p8 fuzz.  fuzz8.py's kernels (fuzz2_kernels.py here) -> gen.py (C into RS, vectors, the audit's own oracle) ->
# fe8.sh (default and FE_PRED_K=8 forms) -> for every kernel step 4e predicated: run2.sh def/NEW plain, p8/NEW plain,
# p8/OLD plain, p8/NEW j1, p8/NEW j2.  usage: p8run.sh  (RS, W, P from the environment)
T=$(dirname $(readlink -f $0)); export RS=${RS:-/tmp/bot/w_fe2} W=${W:-/tmp/bot/t266/p8}; P=${P:-6}; mkdir -p $W
git -C /tmp/bot/repo worktree add -f --detach $RS ca6b90703a -q 2>/dev/null; [ -e $RS/dynamatic ] || ln -s /home/afpga/dynamatic $RS/dynamatic
python3 $T/gen.py $RS $W 2 > $W/gen.log 2>&1 || { echo GEN-FAILED; tail -3 $W/gen.log; }
ks=$(cd $T && python3 -c "from kernels import K; print(' '.join(k for k in K if k.startswith('pf')))")
for k in $ks; do echo $k; done | xargs -P $P -I{} timeout 1800 bash $T/fe8.sh {} > $W/fe.txt 2>&1
awk '$2 ~ /^pred=[1-9]/ && $5 == "lsq=0" {print $1}' $W/fe.txt > $W/pred.txt
for k in $(cat $W/pred.txt); do echo "$k def NEW plain"; echo "$k p8 NEW plain"; echo "$k p8 OLD plain"; echo "$k p8 NEW j1"; echo "$k p8 NEW j2"; done > $W/jobs.txt
xargs -P $P -L1 bash $T/run2.sh < $W/jobs.txt > /dev/null 2>&1
echo P8DONE >> $W/results.txt
