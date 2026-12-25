#!/bin/bash
# run2.sh NAME SRC_CLONE ROW BODY ARM_EXP CPUS -- run1.sh (keep/scripts) for the relaunch: same recipe, CPU list as an
# argument, ARM_BASE 60b1b69c929 (as a_d1..a_m2), ARM_BASE_CLONE /tmp/bot/tmp/sp13b.
set -uo pipefail
NAME=$1 SRC=$2 ROW=$3 BODY=$4 AEXP=${5:-} CPUS=$6
X=/tmp/bot/tmp/sp13x/$NAME; W=$X/c
rm -rf "$X"; mkdir -p "$X/out" "$X/runs" "$X/sh/npnr/tc" "$X/t"
git clone -q --shared "$SRC" "$W" || exit 1
cd "$W" || exit 1
git checkout -q --detach "$(git -C "$SRC" rev-parse HEAD)" || exit 1
mkdir -p build && cp -r cloud/fixtures/frontend build/frontend
ln -s /orcd/scratch/orcd/012/zjason/afpga/shared/npnr/tc/m13 "$X/sh/npnr/tc/m13"
ln -s /orcd/scratch/orcd/012/zjason/afpga/shared/research_tc "$X/sh/research_tc"
echo "start $(date -u +%FT%TZ) head $(git rev-parse --short=11 HEAD) row $ROW body $BODY arm_exp ${AEXP:--} cpus $CPUS" > "$X/st.txt"
export OUT=$X/out RUNS=$X/runs SHARED=$X/sh JOBS=2 TMPDIR=$X/t LANG=C.UTF-8 LC_ALL=C.UTF-8 TASK=1 ROWS=$ROW RQ=split13
export ARM_BASE=60b1b69c929 ARM_BASE_CLONE=/tmp/bot/tmp/sp13b ARM_EXP=$AEXP
/usr/bin/time -v -o "$X/time.txt" taskset -c "$CPUS" bash "$BODY" > "$X/log.txt" 2>&1
echo "end $(date -u +%FT%TZ) rc $?" >> "$X/st.txt"
