#!/bin/bash
# rtl_run.sh K TAG MLIR VEC EXP -- (exitwide helper 2026-12-22) one bdc RTL run of handshake MLIR on vectors VEC against
# expected values EXP (made from the C by research/tools/suite/oracle.sh / oracle_mem.sh), as research/data/exitmerge/rtl/
# did: research/tools/suite/rtl_bench.sh with BDC_AUTO=1, zero delay unless RTL_ROUTE_PS is set. R = a tree holding
# HEAD's bdc / cells / research/tools (default: this checkout). cells/hw/gen_bench.py reads K's signature from
# build/frontend/K/comp/handshake_transformed.mlir: as run, the control fixture was copied there (the arm's signature is the
# same). Prints "TAG: <rtl_bench.sh's line>".
K=$1; TAG=$2; MLIR=$3; VEC=$4; EXP=$5
R=${R:-$(cd "$(dirname "$0")/../../../../.." && pwd)}; WK=${TMPDIR:-/tmp}/rtlw/${K}_$TAG; rm -rf "$WK"
NR=2; case $TAG in *_n1) NR=1;; esac   # a TAG ending in _n1: GATE_NRUNS=1 (one run per batch; else the default 2)
echo "$TAG: $(cd "$R" && GATE_NRUNS=$NR RTL_MLIR=$MLIR BDC_AUTO=1 bash research/tools/suite/rtl_bench.sh "$K" "$VEC" "$EXP" "$WK" 2>&1 | tail -1)"
