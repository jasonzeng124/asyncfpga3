#!/usr/bin/env bash
# oldscale.sh ID CORNER -- the sign-off sizer as ref.sh runs it, with SO_OLD_SCALE=1 (corner_audit's verify-run scaling
# as rulec npnr-m6 has it), into runs/m5c/ref/ID/old_CORNER + dumpo_CORNER: the check of the C++ on the verify runs.
set -uo pipefail
N=$HOME/dev2/proj/afpga-npnr; R=$N/runs/m5c/research; O=$N/runs/m5c/ref; S=$N/scratch/m5c
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$N/tc/m6
id=$1; c=$2; d=$O/$id
rm -rf $d/old_$c $d/dumpo_$c
/usr/bin/time -f "$c-oldscale %e s wall %U user %S sys %M KB" -a -o $d/time.txt env SO_OLD_SCALE=1 SO_R=$R SO_DUMP=$d/dumpo_$c \
  CA_BENCHCAP=1 CA_PAD_STALL_PS=10 CA_JOBS=1 \
  BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 \
  BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
  nice -n 10 python3 $S/so_dump.py $d/route --corner $c --prefix bridge_i.udut. --out $d/old_$c > $d/ca_old_$c.txt 2>&1
echo "oldscale $id $c rc=$? $(date -u +%H:%M:%S)" >> $O/ref.log
