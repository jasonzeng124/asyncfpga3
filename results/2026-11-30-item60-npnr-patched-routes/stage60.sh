#!/bin/bash
# Items 60 and 60b: the npnr bot's patched nextpnr on silicon. test_stdint s1 and mul_example s1, each its two-port
# route by the installed toolchain (ref, item 56's) against the patched nextpnr's (tfc), one session, the August ring
# route before and after. BOARD-QUEUE at claude/research 47ac4af3bf, commands as written.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1130i; mkdir -p $L
cp $S/common.sh $S/stage60.sh $L/
LD=$W/cells/$L
echo "== items 60 / 60b session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
echo "host $(uptime | sed 's/.*load/load/')"

ring start retry

echo "== item 60 $(date -u +%H:%M:%S)"
cd $W
cells/verify/toolchain.sh > $LD/toolchain_installed.txt 2>&1; echo "toolchain (installed) exit $?"; grep -E 'sha256|binary' $LD/toolchain_installed.txt
TC=$HOME/dev2/proj/afpga-npnr/tc/a13 cells/verify/toolchain.sh > $LD/toolchain_a13.txt 2>&1; echo "toolchain (a13) exit $?"; grep -E 'sha256|binary' $LD/toolchain_a13.txt
keep() {   # keep TAG K RUNS OUT: one arm's rebuild logs and work folder
  local tag=$1 K=$2 B=$3 O=$4 D=$LD/$1_$2 H=$3/hw/bq_$2_1; mkdir -p $D
  cp $B/bq_${K}_1.build.txt $D/build.txt 2>/dev/null
  cp $H/build.log $H/trim.log $H/ffmux_trimmed.txt $D/ 2>/dev/null
  md5sum cells/build/hw/${K}_bench_gen/${K}_bench_gen.{bit,sdf,fasm} $H/${K}_bench_gen.{bit,sdf,fasm} > $D/md5.txt 2>&1
  cp -r $O/$K $D/$K
  tail -1 $D/$K/rebuild.txt
}
echo "-- test_stdint ref $(date -u +%H:%M:%S)"
BQ_RUNS=$HOME/runs/bq_ref BQ_OUT=$HOME/runs/bqo_ref research/tools/suite/board_suite.sh research/data/suite/board/twoport test_stdint; echo "ref exit $?"
keep ref test_stdint $HOME/runs/bq_ref $HOME/runs/bqo_ref
echo "-- test_stdint tfc $(date -u +%H:%M:%S)"
TC=$HOME/dev2/proj/afpga-npnr/tc/a13 BQ_RUNS=$HOME/runs/bq_tfc BQ_OUT=$HOME/runs/bqo_tfc research/tools/suite/board_suite.sh research/data/suite/board/twoport_tfc test_stdint; echo "tfc exit $?"
keep tfc test_stdint $HOME/runs/bq_tfc $HOME/runs/bqo_tfc
python3 research/tools/suite/lat_ratio.py $HOME/runs/bqo_tfc/test_stdint/board.log $HOME/runs/bqo_ref/test_stdint/board.log 2>&1 | tee $LD/lat_ratio_test_stdint.txt; echo "lat_ratio exit ${PIPESTATUS[0]}"

echo "== item 60b $(date -u +%H:%M:%S)"
echo "-- mul_example ref $(date -u +%H:%M:%S)"
BQ_RUNS=$HOME/runs/bq_ref BQ_OUT=$HOME/runs/bqo_ref research/tools/suite/board_suite.sh research/data/suite/board/twoport mul_example; echo "ref exit $?"
keep ref mul_example $HOME/runs/bq_ref $HOME/runs/bqo_ref
echo "-- mul_example tfc $(date -u +%H:%M:%S)"
TC=$HOME/dev2/proj/afpga-npnr/tc/a13 BQ_RUNS=$HOME/runs/bq_tfc BQ_OUT=$HOME/runs/bqo_tfc research/tools/suite/board_suite.sh research/data/suite/board/twoport_tfc mul_example; echo "tfc exit $?"
keep tfc mul_example $HOME/runs/bq_tfc $HOME/runs/bqo_tfc
python3 research/tools/suite/lat_ratio.py $HOME/runs/bqo_tfc/mul_example/board.log $HOME/runs/bqo_ref/mul_example/board.log 2>&1 | tee $LD/lat_ratio_mul_example.txt; echo "lat_ratio exit ${PIPESTATUS[0]}"
echo "== items 60 / 60b board runs done $(date -u +%H:%M:%S)"; echo "host $(uptime | sed 's/.*load/load/')"
cd cells

ring end
echo "== items 60 / 60b session done $(date -u +%H:%M:%S)"
