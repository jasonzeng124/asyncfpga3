#!/usr/bin/env bash
# run_size.sh ROUTE CORNER -- signoff_size.py (corner_audit's sizing with the sign-off's twin walks, variant a)
n=$1 c=$2
cd /tmp/bot/tmp/signoff
export TMPDIR=/tmp/bot/tmp/signoff PYTHONDONTWRITEBYTECODE=1
BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=0 \
BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_PAD_STALL_PS=10 CA_JOBS=1 \
timeout 1800 /usr/bin/time -f "time %e s %M KB" python3 wt/research/tools/signoff_size.py routes/$n/seed1 --corner $c \
  --out runs/size/${n}_$c --xray routes/$n/seed1/pnr/soak_xray4.sdf --prefix bridge_i.udut. \
  > runs/size/${n}_$c.txt 2>&1
echo "rc $? $(date -u +%T)" >> runs/size/${n}_$c.txt
