#!/bin/bash
S=/tmp/bot/tmp/genfast/scripts; T=/tmp/bot/tmp
for v in om fpga20_2.5 fpga20_3 fpga20_4 fpga20_5 fpga20_6 fpga20_8 fpga20_12 fpga20_16; do
  $S/build_dynenv.sh $T/dynbuf/runs/memsum/$v/route/s1 memsum_s1_$v
done
$S/build_dynenv.sh $T/dynbuf/runs/ipow/om/route/s1 ipow_s1_om
$S/build_dynenv.sh $T/sta/ab/r1_a18abc9/dyn38/binary_search_s1 binary_search_s1_a18abc9
