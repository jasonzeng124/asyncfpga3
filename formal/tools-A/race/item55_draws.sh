#!/bin/bash
# board item 55: more of formal's draws per step than racescreen's 2 + 2 (item55_step.sh must have run: its decode is
# reused). Per step, three sets of 8 draws of research's draw K model on the decoded bits (tools-B/auto/xdraws.py ->
# tools/margin/draws.py, simx, the c6419 vectors, research's oracle from the C):
#   std   K 10103..10110   chains / rest uniform [0.20, 0.31], CARRY4 / F7 / FF class uniform [0.20, 1.0] (as racescreen)
#   slow  K 10153..10160   the same draws with that class mapped into [0.8, 1.0] (racescreen's slow-carry set)
#   meas  K 10201..10208   that class mapped into [0.33, 0.46]: item 36's CARRY4 (0.36-0.37) and MUXF7 (0.32) and item
#                          50's FF (0.36-0.46), the board's measured positions; the LUT / wire draws unchanged
set -u
L=$1; A=/tmp/a-work; I=$A/i55/s$L; J=$I/rs/j; O=$I/xd; mkdir -p $O
export DRAW_DOUT=23000
P=$(cat $J/pairs.txt)
for set in std:10103: slow:10153:0.8,1.0 meas:10201:0.33,0.46; do
  nm=${set%%:*}; r=${set#*:}; k0=${r%%:*}; xb=${r#*:}
  DRAW_XBAND=$xb python3 /tmp/bot/repo/formal/tools-B/auto/xdraws.py $J/exp.txt $J/w/m/net.json $J/w/m/bnd.json $O/$nm \
    --kernel collatz64 --pairs $P --draws 8 --seed0 $k0 --jobs 4 --routed $J/w/m/routed.json --tmax 400000000 > $O/$nm.log 2>&1
  rm -rf $O/$nm/net.simx $O/$nm/simx
  echo "UCMPI2=$L $nm K $k0..$((k0 + 7)): $(grep '^draws [0-9]' $O/$nm.log | head -1) $(grep -oE 'seed [0-9]+ (FAIL|UND)[A-Z ]*' $O/$nm.log | tr '\n' ' ')"
done > $O/rows.txt
