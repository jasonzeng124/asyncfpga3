#!/usr/bin/env bash
# egfix.sh: countloop s4 (cw8) worst-corner P with research's fixed eventgraph.py (de717a2057), the rest of p_corner.sh
# as v29 runs it. Confirms FOR-NPNR 22:27 (auto marker with no node -> next candidate).
set -u
A=~/dev2/proj/afpga-npnr; cd $A/wt/v29
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$A/tc/a21
R=$PWD; K=countloop; HW=$A/runs/cyc/fx/cw8_s4/hw/bq_countloop_4; W=$A/runs/egfix/pc; VF=kernels/$K/vec.hex
[ -f "$VF" ] || VF=research/data/suite/vec/$K.hex
mkdir -p "$W"; D=${K}_bench_gen
DUMP_BAND=0.288 DUMP_BAND_CELL=CARRY4=1,SELMUX2_1=1,SLICE_FFX=1,RAMB18E1_RAMB18E1=1 DUMP_BAND_CHAIN=0.21 \
  nice -n 10 research/tools/corner/fullstack_bands.sh "$HW" "$D" "$W" "$VF" > "$W.run.log" 2>&1 || true
for eg in old new; do
  P=$R; [ $eg = new ] && P=$A/runs/egfix/eg
  for st in 1 2; do
    a=""; [ $st = 2 ] && a="--stride 2 --k 6"
    rm -rf "$W/eventgraph"
    nice -n 10 python3 "$P/research/tools/eventgraph/eventgraph.py" "$W" auto --rj "$HW/${D}_routed.json" \
      --kv "$HW/${K}_kernel_bench.v" $a > "$W/eg_${eg}_s$st.log" 2>&1; rc=$?
    echo "$eg stride=$st rc=$rc $(head -3 "$W/eg_${eg}_s$st.log" | tr '\n' ' ' | cut -c1-200) | $(grep -o 'period P = [0-9]*' "$W/eventgraph/check.txt" 2>/dev/null)"
    cp "$W/eventgraph/check.txt" "$W/check_${eg}_s$st.txt" 2>/dev/null
  done
done
# dump.vcd kept for retries (runs/egfix is bulk, deleted after)
