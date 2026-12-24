#!/bin/sh
# rtl_one.sh K DIR TAG R O (run from the repo root; helper h13a) -- rtl_ii.py on the staged export's Verilog (as front_milp.sh: if a call differs, again on a copy
# whose always @(*) / @(ins_valid) blocks are always_comb: iverilog's time-0 @(*) problem), then rtl_check.py
k=$1; d=$2; t=$3; R=$4; O=$5
cms=$(python3 -c "import json;print(','.join(L['cm'] for L in json.load(open('$R/$k.$t.json'))['loops'].values()))")
if [ -z "$cms" ]; then echo "rtl_check $k $t: no loops"; exit 0; fi
if grep -q "_loadData" $d/v/$k.v; then extra="--buffered $d/export.mlir --vectors $d/vec.hex"; else extra=""; fi
V=$d/v; how=plain
if ! timeout 3000 python3 research/tools/h13a/rtl_ii.py $V $k $d/est.txt $extra --monitor $cms --trace $O/$k.$t.trace > $O/$k.$t.vsim 2>&1; then
  rm -rf $O/vfix_$k.$t; cp -r $d/v $O/vfix_$k.$t; V=$O/vfix_$k.$t; how=always_comb
  sed -i -E 's/always @\((\*|ins_valid)\)\s*begin/always_comb begin/' $V/*.v
  timeout 3000 python3 research/tools/h13a/rtl_ii.py $V $k $d/est.txt $extra --monitor $cms --trace $O/$k.$t.trace > $O/$k.$t.vsim 2>&1 || { echo "rtl_ii $k $t FAILED: $(tail -1 $O/$k.$t.vsim)"; exit 1; }
  rm -rf $O/vfix_$k.$t
fi
echo "$(python3 research/tools/h13a/rtl_check.py $k $d $R/$k.$t.json $O/$k.$t.trace) [vsim $how: $(tail -1 $O/$k.$t.vsim | grep -oP '\d+ calls, \d+ differ')]"
