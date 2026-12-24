#!/bin/bash
# aj/run_arm.sh ARM ROOT BAND: auto_size.sh rule()'s corner_audit command (CA_SIZERULE=1, CA_FAST=1, chains at 0.20)
# on the patched prime s1 final route (v1 flow, UCMPI4 424), with prime_s1.spec's ENV (its AUTO_GUARD_E); ARM ctl =
# divack.patch v1 (0805b05ea3), cut = v2 (walk_floor cut + same-A-pin check).  No CA_DEBUG_FOREIGN: CA_FAST's
# per-site memo on, as in the flow.
arm=$1 root=$2 band=$3
export TMPDIR=/tmp/bot/tmp/divack
export $(grep '^ENV=' /tmp/bot/runs/divack_wt2/research/data/validation/specs/x2/prime_s1.spec | sed 's/^ENV=//')
D=/tmp/bot/tmp/divack/aj/$arm; mkdir -p $D/ca/seed1; ln -sfn /tmp/bot/runs/divack3/ca/su_prime_1_0/seed1/pnr $D/ca/seed1/pnr
cd $D && rm -rf ca/rule_$band
BD_SKEW_MUXN=${BD_SKEW_MUXN-1} BD_SKEW_E_JOIN=${BD_SKEW_E_JOIN:-} BD_SKEW_E_JOIN_DEPTH=${BD_SKEW_E_JOIN_DEPTH:-1} \
PYTHONHASHSEED=${PYTHONHASHSEED:-1} CA_FAST=${CA_FAST:-1} BD_RAM_GUARD_PS=${BD_RAM_GUARD_PS:-400} \
BD_SKEW_STEER_SELF=${BD_SKEW_STEER_SELF:-1} CA_JOINAWARE=${CA_JOINAWARE:-1} BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
  python3 "$root/research/tools/corner_audit.py" ca/seed1 --prefix bridge_i.udut. \
    --band $band --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo ${AUTO_GUARD_E%,*} --guard-hi ${AUTO_GUARD_E#*,} \
    --out ca/rule_$band > ca_$band.txt 2>&1
echo "$arm $band rc=$? $(date -u +%H:%M:%S)" >> /tmp/bot/tmp/divack/aj/done.txt
