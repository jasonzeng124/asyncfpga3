#!/bin/bash
# vrun.sh DIR NETLIST VEC BMON.v [TIMEOUT_S] -- auditor: iverilog + vvp (bench_gate's vvp image flags) with the boundary monitor
set -uo pipefail
D=$(readlink -f "$1"); N=$2; VEC=$(readlink -f "$3"); BM=$(readlink -f "$4"); TO=${5:-9000}
G=/tmp/bot/t272/a1/rs/cells/gls; cd "$D" || exit 1
date -u +%FT%TZ > vvp_start.txt
iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I"$G" -I. -o run.vvp "$G/ps/tb_ps.v" "$N" "$G/prims.v" "$G/ps/ps7_bench.v" kwin_mon.v "$BM" > vvp_build.log 2>&1 || { echo "iverilog failed"; exit 1; }
timeout -k 30 "$TO" vvp -n run.vvp +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE="$VEC" +TBATCH=1200000 +TEND=2000000000 > vvp.log 2>&1
echo "rc=$? $(date -u +%FT%TZ)" > vvp_done.txt
