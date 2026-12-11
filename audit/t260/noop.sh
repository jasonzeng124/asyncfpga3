#!/bin/bash
# the port on a bd_c2n route (v26 final dot2 s1) and v26's code on the split route: corner_audit rule step + ce_return / ceret_gate
A=/tmp/bot/a27; M=$A/noop; mkdir -p $M
for rt in final26b final27b; do
  for code in v26code mut; do
    $A/run_ca.sh /tmp/bot/$code $A/routes/$rt $M/$rt/$code
    P=$A/routes/$rt/ca/seed1/pnr
    for c in fast_min slow_max; do python3 /tmp/bot/$code/research/tools/ce_return.py $P/soak_routed.json $P/soak_xray.sdf --corner $c --dut-prefix bridge_i.udut. > $M/$rt/$code/ce_return_$c.txt 2>&1; done
    python3 /tmp/bot/$code/research/tools/ceret_gate.py $P/soak_routed.json $P/soak_xray.sdf > $M/$rt/$code/ceret_gate.txt 2>&1
    echo "$rt $code done"
  done
done
