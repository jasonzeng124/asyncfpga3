#!/usr/bin/env bash
# run_so.sh TREE ROUTE OUT [args] -- signoff_audit.py of TREE on a sample route, the shipped flow's environment (a113's
# tools/run_so.sh, without --today), 3 cores
T=$1 n=$2 out=$3; shift 3
cd /tmp/bot/tmp/a114_routes
export TMPDIR=/tmp/bot/tmp/a114_tmp PYTHONDONTWRITEBYTECODE=1
BD_SKEW_MUXN=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 \
CA_SIZERULE=1 CA_BENCHCAP=1 CA_JOBS=1 \
  /usr/bin/time -f "time %e s %M KB" taskset -c 16,17,18 python3 $T/research/tools/signoff_audit.py $n/seed1 --out "$out" \
  --xray $n/seed1/pnr/soak_xray.sdf --jobs 3 \
  --prjxray $SHARED/research_tc/npnr_a18/openxc7-src/prjxray "$@"
