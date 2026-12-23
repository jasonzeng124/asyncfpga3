#!/usr/bin/env bash
# run_so.sh ROUTE OUT [args] -- signoff_audit.py (A113 fixes) on a sample route, the shipped flow's environment
R=/tmp/bot/tmp/signoff2/wt; n=$1 out=$2; shift 2
cd /tmp/bot/tmp/signoff2
export TMPDIR=/tmp/bot/tmp/signoff2/tmp PYTHONDONTWRITEBYTECODE=1
BD_SKEW_MUXN=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 \
CA_SIZERULE=1 CA_BENCHCAP=1 CA_JOBS=1 \
  /usr/bin/time -f "time %e s %M KB" python3 $R/research/tools/signoff_audit.py routes/$n/seed1 --out "$out" \
  --xray routes/$n/seed1/pnr/soak_xray.sdf --today runs/pat/${n}_0.20:0.20 --today runs/pat/${n}_0.31:0.31 \
  --prjxray /orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18/openxc7-src/prjxray "$@"
