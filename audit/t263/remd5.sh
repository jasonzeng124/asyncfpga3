#!/usr/bin/env bash
# T263: emit.txt's md5 with the generated header's source path rewritten to T262's (run1.sh wrote
# $W/runs/K_FX/ARM_plain/auto.mlir; emit1.sh writes $W/emit/K_FX/ARM/auto.mlir) -> emit_adj.txt, same format.
W=${W:-/tmp/bot/t262}; : > $W/emit_adj.txt
while IFS= read -r l; do
  set -- ${l%% |*}; K=$1; FX=$2; ARM=$3; f=$W/emit/${K}_$FX/$ARM/dut.v
  if [ -f $f ] && [[ "$l" == *"EMIT ok"* ]]; then
    md=$(sed "s|$W/emit/${K}_$FX/$ARM/|$W/runs/${K}_$FX/${ARM}_plain/|g" $f | md5sum | cut -c1-10)
    echo "${l%dut=*}dut=$md" >> $W/emit_adj.txt
  else echo "$l" >> $W/emit_adj.txt; fi
done < $W/emit.txt
