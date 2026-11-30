#!/bin/bash
# Item 59: the second RAM port on 26 more routes (farm A/B suite13t_s5a_v14tp) through board_suite.sh, the August
# ring route before and after. BOARD-QUEUE at claude/research 835a70b5aa, command as written.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1130h; mkdir -p $L
cp $S/common.sh $S/stage59.sh $L/
echo "== item 59 session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"

echo "host $(uptime | sed 's/.*load/load/') (other agents' niced builds share this desktop)"
ring start retry

echo "== item 59 $(date -u +%H:%M:%S)"
cd $W
cells/verify/toolchain.sh > cells/$L/toolchain59.txt 2>&1; echo "toolchain exit $?"
BQ_OUT=$HOME/runs/bq_v14tp research/tools/suite/board_suite.sh research/data/suite/board/v14tp iir_s1 iir_s2 iir_s4 mul_example_s1 mul_example_s2 mul_example_s3 mul_example_s4 share_test_2_s1 share_test_2_s2 share_test_2_s3 share_test_2_s4 test_memory_1_s1 test_memory_1_s2 test_memory_1_s3 test_memory_1_s4 test_memory_2_s1 test_memory_2_s2 test_memory_2_s3 test_memory_2_s4 test_stdint_s1 test_stdint_s2 test_stdint_s3 test_stdint_s4 vector_rescale_s2 vector_rescale_s3 vector_rescale_s4 2>&1 | tee ~/board_suite_v14tp.log; echo "exit ${PIPESTATUS[0]} (board_suite.sh)"
echo "== item 59 suite done $(date -u +%H:%M:%S)"; echo "host $(uptime | sed 's/.*load/load/')"
cd cells

ring end
echo "== item 59 session done $(date -u +%H:%M:%S)"
