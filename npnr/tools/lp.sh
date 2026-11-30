#!/usr/bin/env bash
# lp.sh VARIANT REQUEST KERNEL NAME [VAR=VALUE ...] -- research/tools/suite/local_part.sh (one kernel of a farm suite
# request, the request's own flow to the letter) with the shadow toolchain tc/VARIANT; VAR=VALUE reach the flow (e.g.
# NEXTPNR_ASYNC_GRAPH=...).  Outputs under ~/dev2/proj/afpga-npnr/runs/lp/NAME/<K>_<S>; state under runs/shared.
# Each run has its own git worktree, ~/dev2/proj/afpga-npnr/wt/NAME_K (detached at LP_REPO's HEAD when it is made; a
# rerun resumes in it): the flow writes route graphs into its tree (research/data/eventgraph/graphs/su_K_S_I, which the
# search phase reads back), so two runs of one kernel and seed in one tree read each other's graphs.  LP_REPO: the
# tree to check out (default ~/dev2/proj/afpga-npnr/repo); its untracked build/frontend fixtures are copied.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr
V=$1; REQ=$2; K=$3; NAME=$4; shift 4
SRC=${LP_REPO:-$D/repo}
W=$D/wt/${NAME}_$K
if [ ! -d "$W" ]; then
  git -C "$SRC" worktree add -q --detach "$W" HEAD || { echo "lp.sh: worktree $W failed"; exit 2; }
fi
[ -d "$W/build/frontend" ] || { mkdir -p "$W/build" && cp -a "$SRC/build/frontend" "$W/build/"; }
case $REQ in */*) ;; *) [ -f "$W/research/cluster/requests/$REQ.sh" ] || REQ=$SRC/research/cluster/requests/$REQ.sh;; esac
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/$V SHARED=$D/runs/shared LOCAL_PART_ROOT=$D/runs/lp
export BD_TOOLCHAIN_LOG=$D/runs/lp/toolchain.log
mkdir -p $SHARED $LOCAL_PART_ROOT
cd "$W"
echo "lp.sh: tree $W at $(git rev-parse --short HEAD) (from $SRC)" >&2
nice -n 10 research/tools/suite/local_part.sh "$REQ" "$K" "$NAME" "$@"
