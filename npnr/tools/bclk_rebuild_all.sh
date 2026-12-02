#!/usr/bin/env bash
# rebuild_all.sh W NW JOBLIST: worker W (0..NW-1) rebuilds every NW-th line of JOBLIST ("v15|v16 SPEC") with board_rebuild.sh,
# TC = tc/x23 (a14's source + an inert guard), NEXTPNR_LUT_PIN_STA=1; v16 lines with flow v16's five nextpnr knobs.
W=$1; NW=$2; JL=$3
cd ~/dev2/proj/afpga-npnr/wt/res_bclk
. ~/.venvs/afpga/bin/activate
export ALLOW_SLOW=1 XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$HOME/dev2/proj/afpga-npnr/tc/x23 NEXTPNR_LUT_PIN_STA=1
OUTF=$HOME/dev2/proj/afpga-npnr/scratch/bclk/rebuild_res.txt
awk -v w=$W -v n=$NW '(NR - 1) % n == w' "$JL" | while read -r v spec; do
  export BQ_RUNS=$HOME/dev2/proj/afpga-npnr/runs/bclk/$v BQ_LANE=bclk$W
  if [ "$v" = v16 ]; then export NEXTPNR_LUT_PIN_DELAY=1 NEXTPNR_LUT_A6=1 NEXTPNR_ASYNC_DPATH=1 NEXTPNR_ASYNC_DPATH_ALL=1 NEXTPNR_ASYNC_CTRL=0.95
  else unset NEXTPNR_LUT_PIN_DELAY NEXTPNR_LUT_A6 NEXTPNR_ASYNC_DPATH NEXTPNR_ASYNC_DPATH_ALL NEXTPNR_ASYNC_CTRL; fi
  K=$(sed -n 's/^K=//p' "$spec"); S=$(sed -n 's/^SEED=//p' "$spec")
  r=$(nice -n 10 research/tools/suite/board_rebuild.sh "$spec" 2>&1 | tail -1)
  L=$BQ_RUNS/wt/$BQ_LANE/cells/build/hw/${K}_bench_gen/pnr.log
  f=$(grep -oP "(?<=Max frequency for clock 'fclk0_bufg': )[0-9.]+" "$L" 2>/dev/null | tail -2 | tr '\n' ' ')
  grep -q "LUT pin STA" "$L" 2>/dev/null || f="$f(no pin STA)"
  echo "$v $K $(basename "$spec" .spec) plain_incl $f| $r" >> "$OUTF"
done
