#!/usr/bin/env bash
# fork_eq.sh NAME CORNER [--neg]: phase 1's test_fork_eq on the v2 tree
set -uo pipefail
. /tmp/bot/tmp/ss/t/so_env.sh
export BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
  CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 TMPDIR=/tmp/bot/tmp/ss COLUMNS=1000 CA_JOBS=1 CA_FAST=1
export TC=$SHARED/research_tc/npnr_a18
S=/tmp/bot/tmp/ss; O=$S/v2/$1/forkeq_$2${3:-}; rm -rf $O; mkdir -p $O
python3 /tmp/bot/tmp/wt_sosize/research/data/signoff/sosize/tests/test_fork_eq.py $S/routes/$1/seed1 $2 $O ${3:-} > $O.log 2>&1
echo "rc $?: $(tail -1 $O.log)"
