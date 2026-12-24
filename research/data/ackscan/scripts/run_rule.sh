#!/bin/bash
# run_rule.sh CADIR TOOLS_ROOT BAND OUTTAG SPEC [EXTRA_ENV...] -- the in-place sizer's rule() command (size_step.sh's
# corner_audit line) at one band on CADIR/seed1 (pnr/soak_xray.sdf, soak_routed.json, sizes.vh), the spec's ENV
# exported, corner_audit.py from TOOLS_ROOT; output CADIR/rule_<BAND>_<OUTTAG>, CADIR/ca_<BAND>_<OUTTAG>.txt.
CA=$1; root=$2; band=$3; tag=$4; spec=$5; shift 5
export $(grep '^ENV=' $spec | sed 's/^ENV=//')
export TMPDIR=/tmp/bot/tmp/ackscan
AUTO_GUARD_E=${AUTO_GUARD_E:-0.90,1.10}
cd $CA && rm -rf rule_${band}_$tag
env "$@" BD_SKEW_MUXN=${BD_SKEW_MUXN-1} BD_SKEW_E_JOIN=${BD_SKEW_E_JOIN:-} BD_SKEW_E_JOIN_DEPTH=${BD_SKEW_E_JOIN_DEPTH:-1} \
PYTHONHASHSEED=${PYTHONHASHSEED:-1} CA_FAST=${CA_FAST:-1} BD_RAM_GUARD_PS=${BD_RAM_GUARD_PS:-400} \
BD_SKEW_STEER_SELF=${BD_SKEW_STEER_SELF:-1} CA_JOINAWARE=${CA_JOINAWARE:-1} BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
CA_DEBUG_FOREIGN=$CA/foreign_${band}_$tag.log \
  python3 "$root/research/tools/corner_audit.py" $CA/seed1 --prefix bridge_i.udut. \
    --band $band --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo ${AUTO_GUARD_E%,*} --guard-hi ${AUTO_GUARD_E#*,} \
    --out $CA/rule_${band}_$tag > $CA/ca_${band}_$tag.txt 2>&1
echo "$tag $band rc=$? $(date -u +%H:%M:%SZ)" >> $CA/done.txt
