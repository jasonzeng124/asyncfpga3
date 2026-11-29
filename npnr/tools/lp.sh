#!/usr/bin/env bash
# lp.sh VARIANT REQUEST KERNEL NAME [VAR=VALUE ...] -- research/tools/suite/local_part.sh (one kernel of a farm suite
# request, the request's own flow to the letter) with the shadow toolchain tc/VARIANT; VAR=VALUE reach the flow (e.g.
# NEXTPNR_ASYNC_GRAPH=...).  Outputs under ~/dev2/proj/afpga-npnr/runs/lp/NAME/<K>_<S>; state under runs/shared.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr
V=$1; REQ=$2; K=$3; NAME=$4; shift 4
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/$V SHARED=$D/runs/shared LOCAL_PART_ROOT=$D/runs/lp
export BD_TOOLCHAIN_LOG=$D/runs/lp/toolchain.log
mkdir -p $SHARED $LOCAL_PART_ROOT
cd $D/repo
nice -n 10 research/tools/suite/local_part.sh "$REQ" "$K" "$NAME" "$@"
