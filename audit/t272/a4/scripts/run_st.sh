#!/bin/bash
# my rebuild of f22 row 670 (video_filter x2 front_v22__fpl22_6, port B, seed 1) with the filed tree + 9 patches,
# SDF-only GLS cut (enough for STA + hold), build kept for the path analysis
cd /tmp/bot/t272/a4/st/tree
NT=$SHARED/research_tc/npnr_a21
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = e5015ac1c00ecc25 ] || { echo "wrong nextpnr"; exit 1; }
MF=research/data/dynbuf/m/front_milp__front_v22__fpl22_6.sha256; FR=front_milp/front_v22__fpl22_6; K=video_filter
mkdir -p research/data/dynbuf/m
grep -F "  ./$FR/$K/" research/data/dynbuf/fronts_manifest.sha256 | sed "s|  \./$FR/|  ./|" > "$MF"
export TC=$NT NP_WANT=e5015ac1c00ecc25 XRAY_DB_ORDER=1 DYNSTA_U_FRAC=0.03 DYNSTA_HOLD_U_PS=0 BD_NPNR_REQUIRE=a21 DYN38_J=2 KEEP_BUILD=1
unset NEXTPNR_ROUTER_CRITW NEXTPNR_ASYNC_PREDICT DYN38_ABC9 XRAY_DSP_REG DYNSTA_FULL_GLS DYNSTA_GLS_CHECK
export TMPDIR=/tmp/bot/t272/a4/st/tmp; mkdir -p $TMPDIR
/usr/bin/time -v nice research/tools/static/dynsta_route.sh "$K" 1 x2 "$FR" "$MF" "WRAP38_PORTB=1" /tmp/bot/t272/a4/st/out > /tmp/bot/t272/a4/st/run.log 2>&1
echo "rc=$?"; cat /tmp/bot/t272/a4/st/out/result.txt
