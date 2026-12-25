#!/bin/bash
# Item 80, one part (arg 1 = part number, arg 2 = rebuild sample), rings before and after.
set -u
n=$1; S=$2
A=$HOME/dev2/proj/afpga-board; W=$HOME/runs/tree_i80
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 RO_FORCE=1
export TC=$HOME/dev2/proj/afpga-npnr/tc/m13 BD_NPNR_REQUIRE=a21
cd $W/cells; L=build/hw/sess80_p$n; D=build/hw/ro_many_fclk_top; mkdir -p $L $D
eval "$(sed -n '/^ring() {/,/^}/p' $HOME/runs/scripts/common_77.sh)"
cp ../research/board/ro_many_fclk/{ro_many_fclk_top.bit,ro_many_fclk_top.sdf,toolchain.txt} $D/
m=$(md5sum < $D/ro_many_fclk_top.bit | cut -c1-32); echo "fclk bit md5 $m"
[ $m = 906aa521e9472e3d27617fe4aa657561 ] || { echo "bit md5 mismatch, stop"; exit 1; }
F() { RO_DESIGN=ro_many_fclk_top RO_FORCE=1 RO_MEAS_TSV=$PWD/$D/measured_$1.tsv hw/board.sh python3 hw/ro_many_measure.py > $D/ring_$1.log 2>&1; rc=$?; echo "fclk $1 exit $rc"; rm -rf $L/fclk_raw_$1; cp -r $D/raw $L/fclk_raw_$1; cp $D/ring_$1.log $D/measured_$1.tsv $L/; grep 'timebase *fclk' $D/ring_$1.log; }
keep() { while sleep 2400; do cnc board claim afpga-board board --for 3h --note "item 80 part $n" >/dev/null; done; }
cnc board claim afpga-board board --for 3h --note "item 80 part $n" >/dev/null; keep & K=$!; trap "kill $K 2>/dev/null" EXIT
echo "== 80 p$n start $(date -u +%F' '%T) tree $(git -C $W rev-parse --short=10 HEAD)"
ring before retry; F p${n}a
cd $W
{ cells/verify/toolchain.sh; echo "toolchain exit $?"; } > cells/$L/toolchain.txt 2>&1
grep -q '^toolchain exit 0' cells/$L/toolchain.txt || { echo "toolchain FAILED"; exit 1; }
(cd research/data/suite/board/v34c/vec && md5sum -c --quiet MD5SUMS) && echo "vec files OK" || { echo "vec md5 FAILED"; exit 1; }
git cat-file -e '31767cc1c38079340292d986ee59cdf857d3fc4b^{commit}' && echo "BUILD commit OK" || exit 1
RS=$(grep -v '^#' research/data/suite/board/v34c/PART$n.txt); [ -n "$RS" ] || { echo "part $n empty"; exit 1; }
BQ_OUT=$HOME/runs/bq_v34c_p$n BQ_NRUNS=64 BQ_VEC_DIR=research/data/suite/board/v34c/vec BQ_SAMPLE=$S \
  nice -n 10 research/tools/suite/board_suite.sh research/data/suite/board/v34c $RS \
  2>&1 | tee ~/board_suite_v34c_p$n.log; echo "exit ${PIPESTATUS[0]}"
cd cells; ring after; F p${n}b
echo "== 80 p$n session done $(date -u +%F' '%T)"
