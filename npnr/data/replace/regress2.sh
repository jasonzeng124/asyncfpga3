#!/usr/bin/env bash
# regress2.sh TCDIR SPEC...: rebuild v16 board specs with TCDIR (knob NEXTPNR_SIZER_REPLACE unset, sizer off) through
# research's board_rebuild.sh in wt/res17, knobs from each spec; its own md5 check decides
D=~/dev2/proj/afpga-npnr; TCX=$1; shift
cd $D/wt/res17 || exit 1
. ~/.venvs/afpga/bin/activate
export ALLOW_SLOW=1 XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$TCX
# no knobs exported: v16 specs carry them in ENV; v14 specs have none (np_build_a16 rebuilds v14 with none)
unset NEXTPNR_SIZER NEXTPNR_SIZER_REPLACE NEXTPNR_SIZER_FMIN
export BQ_RUNS=$D/runs/rpreg BQ_LANE=rg0
for spec in "$@"; do
  echo "$(basename "$spec" .spec): $(nice -n 10 research/tools/suite/board_rebuild.sh "$spec" 2>&1 | tail -1 | cut -c1-200)"
done
echo "REG DONE"
