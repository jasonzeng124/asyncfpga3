#!/bin/bash
# Item 79 part 1 (tree bcbb64264c): August ring + FCLK0 ring, the 65 routes, both rings again.
set -u
A=$HOME/dev2/proj/afpga-board; W=$HOME/runs/tree_i79
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 RO_FORCE=1
export TC=$HOME/dev2/proj/afpga-npnr/tc/x34
cd $W/cells; L=build/hw/sess1223b; D=build/hw/ro_many_fclk_top; mkdir -p $L $D
eval "$(sed -n '/^ring() {/,/^}/p' $HOME/runs/scripts/common_77.sh)"
cp ../research/board/ro_many_fclk/{ro_many_fclk_top.bit,ro_many_fclk_top.sdf,toolchain.txt} $D/
m=$(md5sum < $D/ro_many_fclk_top.bit | cut -c1-32); echo "fclk bit md5 $m"
[ $m = 906aa521e9472e3d27617fe4aa657561 ] || { echo "bit md5 mismatch, stop"; exit 1; }
F() { RO_DESIGN=ro_many_fclk_top RO_FORCE=1 RO_MEAS_TSV=$PWD/$D/measured_$1.tsv hw/board.sh python3 hw/ro_many_measure.py > $D/ring_$1.log 2>&1; rc=$?; echo "fclk $1 exit $rc"; rm -rf $L/fclk_raw_$1; cp -r $D/raw $L/fclk_raw_$1; cp $D/ring_$1.log $D/measured_$1.tsv $L/; grep 'timebase fclk' $D/ring_$1.log; }
keep() { while sleep 2400; do cnc board claim afpga-board board --for 3h --note "item 79 part 1" >/dev/null; done; }
cnc board claim afpga-board board --for 3h --note "item 79 part 1" >/dev/null; keep & K=$!; trap "kill $K 2>/dev/null" EXIT
echo "== 79p1 start $(date -u +%F' '%T) tree $(git -C $W rev-parse --short=10 HEAD)"
ring before retry; F p1a
cd $W
{ cells/verify/toolchain.sh; echo "toolchain exit $?"; } > cells/$L/toolchain.txt 2>&1
grep -q '^toolchain exit 0' cells/$L/toolchain.txt || { echo "toolchain FAILED"; exit 1; }
(cd research/data/suite/board/v32s234/vec && md5sum -c --quiet MD5SUMS) && echo "vec files OK" || { echo "vec md5 FAILED"; exit 1; }
git cat-file -e 'ad0d044d9356e85d565e47c1b337e2dadbe9b2ae^{commit}' && echo "BUILD commit OK" || exit 1
BQ_OUT=$HOME/runs/bq_v32s234_p1 BQ_NRUNS=64 BQ_VEC_DIR=research/data/suite/board/v32s234/vec BQ_SAMPLE=collatz_s4 \
  nice -n 10 research/tools/suite/board_suite.sh research/data/suite/board/v32s234 $(grep -v '^#' research/data/suite/board/v32s234/PART1.txt) \
  2>&1 | tee ~/board_suite_v32s234_p1.log; echo "exit ${PIPESTATUS[0]}"
cd cells; ring after; F p1b
echo "== 79p1 session done $(date -u +%F' '%T)"
