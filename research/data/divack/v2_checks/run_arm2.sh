#!/bin/bash
# aj/run_arm2.sh NAME ROOT BAND PNRDIR [ENV...]: as run_arm.sh on route PNRDIR (soak_xray.sdf, soak_routed.json,
# sizes.vh), extra env assignments after it (e.g. CA_ACKCUT=0, CA_DEBUG_FOREIGN=...).
arm=$1 root=$2 band=$3 pnr=$4; shift 4
export TMPDIR=/tmp/bot/tmp/divack
export $(grep '^ENV=' /tmp/bot/runs/divack_wt2/research/data/validation/specs/x2/prime_s1.spec | sed 's/^ENV=//')
D=/tmp/bot/tmp/divack/aj/$arm; mkdir -p $D/ca/seed1; ln -sfn $pnr $D/ca/seed1/pnr
cd $D && rm -rf ca/rule_$band
env "$@" BD_SKEW_MUXN=${BD_SKEW_MUXN-1} BD_SKEW_E_JOIN=${BD_SKEW_E_JOIN:-} BD_SKEW_E_JOIN_DEPTH=${BD_SKEW_E_JOIN_DEPTH:-1} \
PYTHONHASHSEED=${PYTHONHASHSEED:-1} CA_FAST=${CA_FAST:-1} BD_RAM_GUARD_PS=${BD_RAM_GUARD_PS:-400} \
BD_SKEW_STEER_SELF=${BD_SKEW_STEER_SELF:-1} CA_JOINAWARE=${CA_JOINAWARE:-1} BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
  python3 "$root/research/tools/corner_audit.py" ca/seed1 --prefix bridge_i.udut. \
    --band $band --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo ${AUTO_GUARD_E%,*} --guard-hi ${AUTO_GUARD_E#*,} \
    --out ca/rule_$band > ca_$band.txt 2>&1
echo "$arm $band rc=$? $(date -u +%H:%M:%S)" >> /tmp/bot/tmp/divack/aj/done.txt
