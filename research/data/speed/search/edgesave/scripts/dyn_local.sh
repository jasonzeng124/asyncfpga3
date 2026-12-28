#!/bin/bash
# dyn_local.sh -- the local Dynamatic check (edgesave): varshift seed 4 (farm: results/dynedge38_a3/56) built and searched
# in a worktree at 8acc13adfc with edge38_scan.patch + sweep38_stop.patch applied, DYN38_J=3 (3 local cores), the
# default toolchain ($TC, the farm's nextpnr 6e5d224472232d5d); then the full (unpatched sweep38.sh) runs of the periods
# the patched search stopped, for the per-call comparison.
set -uo pipefail
WD=$SHARED/helpers/edgesave; T8=$WD/t8; O=/tmp/bot/edgesave/dl; export TMPDIR=/tmp/bot/edgesave/tmp   # (yosys 0.62 abc hangs with TMPDIR on /orcd/scratch)
cd "$T8" || exit 1
date -u +"%FT%TZ start" 
[ "$(git rev-parse HEAD:cells/gls)" = 509229e060058417fcd0e720ebab87cd9bd599b7 ] || { echo "cells/gls tree differs"; exit 1; }
FR=$SHARED/dyn38/front
grep " \./varshift/" research/data/dynsil/k38/front_manifest.sha256 > $O/manifest.sha256
( cd "$FR" && sha256sum -c --quiet $O/manifest.sha256 ) || { echo "front manifest differs"; exit 1; }
cells/verify/toolchain.sh > $O/toolchain.txt 2>&1 || { echo "toolchain.sh FAILED"; tail -3 $O/toolchain.txt; exit 1; }
echo "toolchain ok: nextpnr $(sha256sum "$TC"/openxc7/bin/nextpnr-xilinx | cut -c1-16)"
export DYN38_J=3
research/tools/dyn38/run38.sh varshift 4 "$FR" $O/dyn38 > $O/summary.txt 2>&1
date -u +"%FT%TZ run38 done"; cat $O/dyn38/varshift_s4/result.txt
