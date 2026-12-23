#!/bin/bash
# rtl_arm.sh K ARM OUTROOT [VEC] -- auditor's RTL run (research/tools/suite/rtl_bench.sh, zero wire delay) of
# build/frontend/K in the scratch tree /tmp/bot/t274/c5/fe (2f6cb8163e + selinit_v33.patch), v32_emit's BDC knobs,
# ARM ctl | sel (BDC_SEL_INIT=1) | wrong (+BDC_SEL_INIT_WRONG=1) | force (BDC_SEL_INIT=1 with SELINIT_FORCE=1: the
# auditor's mutation that drops plan()'s exit / side checks, a NEG). Oracle: research/tools/suite/oracle.sh K.
set -uo pipefail
K=$1; ARM=$2; OUTR=$3; W=/tmp/bot/t274/c5/fe
V=${4:-$W/kernels/$K/vec.hex}
export TMPDIR=/tmp/bot/t274/c5/tmp
O=$OUTR/${K}_$ARM; rm -rf $O; mkdir -p $O
( cd $W && research/tools/suite/oracle.sh $K < $V ) > $O/exp.txt 2> $O/oracle.err || { echo "$K $ARM NO-ORACLE $(head -2 $O/oracle.err)"; exit 1; }
for v in $(compgen -e | grep '^BDC_'); do unset "$v"; done
KN=""; case $ARM in sel) KN="BDC_SEL_INIT=1";; wrong) KN="BDC_SEL_INIT=1 BDC_SEL_INIT_WRONG=1";; force) KN="BDC_SEL_INIT=1 SELINIT_FORCE=1";; ctl) ;; *) echo "arm $ARM"; exit 1;; esac
XE="BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1"
( cd $W && env $XE BDC_AUTO=1 $KN RTL_OPTIN=1 RTL_MLIR=$W/build/frontend/$K/comp/handshake_transformed.mlir GATE_NRUNS=2 \
    RTL_TBATCH=${RTL_TBATCH:-400000} research/tools/suite/rtl_bench.sh $K $V $O/exp.txt $O/work ) > $O/rtl.txt 2>&1
echo "$K $ARM $(tail -1 $O/rtl.txt) | links $(grep -c '^ *bdc_pipe_init #' $O/work/build/gen/${K}_kernel_bench.v 2>/dev/null)"
grep -h "BDC_SEL_INIT" $O/work/emit.log 2>/dev/null | sed 's/^/  /'
