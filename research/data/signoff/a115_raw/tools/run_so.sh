#!/usr/bin/env bash
# run_so.sh TREE ROUTE OUT -- signoff_audit.py of TREE on a route (a115's run_so.sh), the shipped flow's environment, cores 54,55
T=$1 n=$2 out=$3; shift 3
cd /tmp/bot/tmp/a6/routes
export TMPDIR=/tmp/bot/tmp/a6 PYTHONDONTWRITEBYTECODE=1
BD_SKEW_MUXN=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 \
CA_SIZERULE=1 CA_BENCHCAP=1 CA_JOBS=1 \
  /usr/bin/time -f "time %e s %M KB" taskset -c 54,55 python3 $T/research/tools/signoff_audit.py $n/seed1 --out "$out" \
  --xray $n/seed1/pnr/soak_xray.sdf --jobs 2 --prjxray $SHARED/research_tc/npnr_a18/openxc7-src/prjxray "$@"
