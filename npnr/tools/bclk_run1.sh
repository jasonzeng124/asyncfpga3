#!/usr/bin/env bash
# run1.sh ARM SEED DESIGN_DIR TOP: one nextpnr build of DESIGN_DIR/TOP.json as build_bench.sh runs it (83 MHz), knobs by ARM
ARM=$1; S=$2; DD=$3; TOP=$4; T=${TCV:-a13}
TC=$HOME/dev2/proj/afpga-npnr/tc/$T; O=$HOME/dev2/proj/afpga-npnr/scratch/bclk/out; mkdir -p $O
TFC="NEXTPNR_LUT_PIN_DELAY=1 NEXTPNR_LUT_A6=1 NEXTPNR_ASYNC_DPATH=1 NEXTPNR_ASYNC_DPATH_ALL=1 NEXTPNR_ASYNC_CTRL=0.95"
case $ARM in
  base) E="";; crit) E="NEXTPNR_ASYNC_DPATH=1 NEXTPNR_ASYNC_DPATH_ALL=1 NEXTPNR_ASYNC_CTRL=0.95";; tfc) E="$TFC";; tfcnr) E="$TFC NEXTPNR_ROUTER_CRITW=0";; lut) E="NEXTPNR_LUT_PIN_DELAY=1 NEXTPNR_LUT_A6=1";;
  bases) E="";; luts) E="NEXTPNR_LUT_PIN_DELAY=1 NEXTPNR_LUT_A6=1";; tfcs) E="$TFC";;
  *) E="$TFC";;
esac
E="$E ${ARMENV:-}"
env $E nice -n 10 timeout 900 $TC/openxc7/bin/nextpnr-xilinx --chipdb $TC/openxc7/xc7z010clg400.bin --xdc $DD/$TOP.xdc \
  --ignore-loops --seed $S --freq 83 --timing-allow-fail --json $DD/$TOP.json > $O/${TOP}_${ARM}_$S.log 2>&1
echo "$TOP $ARM $S $(grep -oP "(?<=Max frequency for clock 'fclk0_bufg': )[0-9.]+" $O/${TOP}_${ARM}_$S.log | tr '\n' ' ')"
