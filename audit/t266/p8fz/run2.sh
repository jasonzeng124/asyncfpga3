#!/usr/bin/env bash
# T266: one RTL run of a fuzz8 fixture (T262's run1.sh, arms = trees instead of the removed knob).  run2.sh K FORM ARM MODE
# FORM def | p8 ($W/fx/K_FORM.mlir); ARM NEW (ca6b90703a, flow v30: caps 128) | OLD (e87c8c2fe8, flow v29: caps 64);
# MODE plain | jN (BD_JITTER seed N, 30 %) | cN (plain, the first N calls only, the oracle cut to them: for forms whose
# full run outlives the wall limit).  Emission = the flow's form (auto.py, then emit.py --no-top --host-mem, the flow
# env, env -i, no caps); the bench = the audit's mtb.py in the arm's tree; verdict = the audit's own oracle (gen.py, cmp.py)
# on every result; a hang is MEMTB TIMEOUT.  The bench (mtb.py's MTB_R: the C in kernels/K, cells/sim) is the frontend worktree
# w_fe2 at ca6b90703a for both arms (cells/ is identical at e87c8c2fe8 and ca6b90703a).
K=$1; FX=$2; ARM=$3; MODE=$4; W=${W:-/tmp/bot/t266/p8}; T=$(dirname $(readlink -f $0))
case $ARM in NEW) RS=/tmp/bot/w_new;; OLD) RS=/tmp/bot/w_old;; *) echo bad arm; exit 2;; esac
FLOW="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1"
case $MODE in plain) O="";; j*) O="--jitter ${MODE#j}:30";; c*) O="--calls ${MODE#c}";; *) echo bad mode; exit 2;; esac
D=$W/runs/${K}_$FX/${ARM}_$MODE; rm -rf $D; mkdir -p $D
M=$W/fx/${K}_$FX.mlir; t0=$(date +%s)
( cd $RS && env -i PATH=$PATH HOME=$HOME $FLOW python3 bdc/auto.py $M $D/auto.mlir > $D/auto.log 2>&1 && \
  env -i PATH=$PATH HOME=$HOME $FLOW python3 bdc/emit.py $D/auto.mlir --no-top --host-mem -o $D/dut.v > $D/emit.log 2>&1 )
if [ $? != 0 ]; then
  s="EMIT-REFUSED $(grep -h 'Error' $D/emit.log $D/auto.log | tail -1 | cut -c1-200)"
else
  ( cd $RS && env -i PATH=$PATH HOME=$HOME $FLOW MTB_R=${MTB_RS:-/tmp/bot/w_fe2} MTB_MLIR=$M timeout ${TMO:-2400} python3 $T/mtb.py $K $W/vec/$K.hex --dut $D/dut.v --runs 2 --timeout-us ${TUS:-3000} --resp-ps ${RESP:-1000} $O --out $D > $D/mtb.log 2>&1 )
  rc=$?; rm -f $D/tb_memtb.vvp
  EXP=$W/exp/$K.txt; case $MODE in c*) awk -v n=${MODE#c} '$2 < n' $EXP > $D/exp_c.txt; EXP=$D/exp_c.txt;; esac
  s="$(python3 $T/cmp.py $EXP $D/mtb.log) | $(grep 'MEMTB SUMMARY' $D/mtb.log | tail -1 | cut -c1-80)"; [ $rc = 124 ] && s="WALLTIMEOUT $s"
fi
fb=$(grep -c "fused as the base fusion" $D/emit.log)
echo "$K $FX $ARM $MODE | $s | fb $fb | dut=$(tail -n +2 $D/dut.v 2>/dev/null | md5sum | cut -c1-10) | $(( $(date +%s) - t0 ))s" | tee -a $W/results.txt
