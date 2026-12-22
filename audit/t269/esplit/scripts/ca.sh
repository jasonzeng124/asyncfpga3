#!/bin/bash
# T269 esplit: rule E rows of the rebuilt v30 prime s1 route at FAST_MIN, report only, as research/data/divack/corners/run2.sh
# runs corner_audit (the flow's rule knobs, every arc at one corner, no chain override) but with flow v30's own
# research/tools/corner_audit.py (00e44cfee = research 4c3a1e07df for corner_audit.py / skew.py / tighten.py, no diff)
# and the guard given here.  usage: ca.sh TAG GLO GHI [TREE]   (TREE default: the clean v30 tree; the patched copy
# /tmp/bot/t269/esplit/patched only adds a path dump, T269_PATHDUMP)
TAG=$1; GLO=$2; GHI=$3; TREE=${4:-/tmp/bot/t269/esplit/src}
H=/tmp/bot/t269/esplit/hw; O=/tmp/bot/t269/esplit/ca/$TAG; K=prime
rm -rf $O; mkdir -p $O/ca/seed1/pnr
ln -sf $H/xray.sdf $O/ca/seed1/pnr/soak_xray.sdf; ln -sf $H/${K}_bench_gen_routed.json $O/ca/seed1/pnr/soak_routed.json
cp $H/sizes.vh $O/ca/seed1/pnr/sizes.vh
cd $TREE; export TMPDIR=/tmp/bot/t269/esplit/tmp; mkdir -p $TMPDIR
BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_JOBS=1 \
  timeout 3600 python3 research/tools/corner_audit.py $O/ca/seed1 --prefix bridge_i.udut. --fast-min --guard-lo $GLO --guard-hi $GHI \
    --no-size --out $O/out > $O/fastmin.txt 2>&1
echo "$TAG rc=$? $(date -u +%H:%M)" >> $O/fastmin.txt
