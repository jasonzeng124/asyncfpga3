#!/bin/bash
# run_arm.sh ARM TOOLS_ROOT: auto_size.sh's rule() command at band 0.31 on prime s1 round 2 (formal A105 Q7 check),
# with the shipped spec's ENV (research/data/validation/specs/x2/prime_s1.spec) and its AUTO_GUARD_E
arm=$1 root=$2 band=${3:-0.31}
export $(grep '^ENV=' /tmp/a-work/dvk/base/research/data/validation/specs/x2/prime_s1.spec | sed 's/^ENV=//')
cd /tmp/a-work/aj/$arm && rm -rf ca/rule_$band
BD_SKEW_MUXN=${BD_SKEW_MUXN-1} BD_SKEW_E_JOIN=${BD_SKEW_E_JOIN:-} BD_SKEW_E_JOIN_DEPTH=${BD_SKEW_E_JOIN_DEPTH:-1} \
PYTHONHASHSEED=${PYTHONHASHSEED:-1} CA_FAST=${CA_FAST:-1} BD_RAM_GUARD_PS=${BD_RAM_GUARD_PS:-400} \
BD_SKEW_STEER_SELF=${BD_SKEW_STEER_SELF:-1} CA_JOINAWARE=${CA_JOINAWARE:-1} BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
CA_DEBUG_FOREIGN=/tmp/a-work/aj/$arm/foreign_$band.log \
  python3 "$root/research/tools/corner_audit.py" ca/seed1 --prefix bridge_i.udut. \
    --band $band --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo ${AUTO_GUARD_E%,*} --guard-hi ${AUTO_GUARD_E#*,} \
    --out ca/rule_$band > ca_$band.txt 2>&1
echo "$arm rc=$? $(date -u +%H:%M:%SZ)" >> /tmp/a-work/aj/done.txt
