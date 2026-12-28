#!/usr/bin/env bash
# cons.sh NAME HWDIR DESIGN KV ARM -- every reader of a fullstack_dump.sh dir, on /tmp/bot/runs/gen_vcd/NAME/ARM,
# outputs into NAME/cons_ARM/ with the work dir's path replaced by WORK.  eventgraph.py last (it may redump via vvp).
set -uo pipefail
n=$1; HW=$2; D=$3; KV=$4; a=$5
WT=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_vcd/wt; R=/tmp/bot/runs/gen_vcd
W=$R/$n/$a; O=$R/$n/cons_$a; T=$WT/research/tools; RJ=$HW/${D}_routed.json
export TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/gen_vcd PYTHONHASHSEED=0   # eventgraph.py l.430 prints a set difference in hash order
rm -rf "$O"; mkdir -p "$O"
norm() { sed -e "s|$W|WORK|g" -e "s|$HW|HW|g"; }
run() { local k=$1; shift; local t0=$(date +%s.%N); "$@" > "$O/$k.raw" 2> "$O/$k.err"; local rc=$?
        norm < "$O/$k.raw" > "$O/$k.out"; rm -f "$O/$k.raw"; norm < "$O/$k.err" > "$O/$k.err2"; mv "$O/$k.err2" "$O/$k.err"
        echo -e "$k\trc=$rc\t$(echo "$(date +%s.%N) - $t0" | bc)" >> "$O/ran.tsv"; }
grep BENCHRES "$W/run.log" | sed 's/sig=[0-9a-f]* //' > "$O/benchres.txt"
run hold_trace python3 "$T/fifteen/hold_trace.py" "$W" "$KV"
run hold_bits python3 "$T/fifteen/hold_bits.py" "$W" "$KV"
run mux_settle python3 "$T/fifteen/mux_settle.py" "$W" "$KV"
run select_arrival python3 "$T/fifteen/select_arrival.py" "$W" "$KV"
run vcd_last python3 "$T/fifteen/vcd_last.py" "$W" '_(req|ack|valid|ready)$' 'mem_busy'
SHARED=/tmp/bot/tmp/gen_vcd/fakeshared run calltrace python3 "$WT/research/data/validation/trace/valslow/calltrace.py" "$W" "$RJ" --hops
SHARED=/tmp/bot/tmp/gen_vcd/fakeshared run rawhops python3 "$WT/research/data/validation/trace/valslow/rawhops.py" "$W" "$RJ" 1
md5sum < "$W/dump.vcd" > "$O/dump_before_eg.md5"
# lane2_run.sh's graph: auto marker, stride-2 --k 6 fallback when check.txt has no period
rm -rf "$W/eventgraph"
run eventgraph python3 "$T/eventgraph/eventgraph.py" "$W" auto --rj "$RJ" --kv "$KV"
ST=1
if ! grep -q 'period P = [0-9]' "$W/eventgraph/check.txt" 2>/dev/null; then
  rm -rf "$W/eventgraph"; ST=2
  run eventgraph_s2 python3 "$T/eventgraph/eventgraph.py" "$W" auto --rj "$RJ" --kv "$KV" --stride 2 --k 6
fi
echo "stride $ST" > "$O/stride.txt"
[ -f "$W/whole.log" ] && cp "$W/whole.log" "$O/whole.log"
md5sum < "$W/dump.vcd" > "$O/dump_after_eg.md5"
for f in nodes.tsv arcs.tsv check.txt; do [ -f "$W/eventgraph/$f" ] && norm < "$W/eventgraph/$f" > "$O/eg_$f"; done
run cycdecomp python3 "$T/eventgraph/cycdecomp.py" "$W/eventgraph"
mk=$(sed -n 's/^auto marker: bridge_i\.udut\.\([^ ]*\) .*/\1/p' "$O"/eventgraph*.out | head -1)
echo "marker $mk" > "$O/marker.txt"
[ -n "$mk" ] && run analyze python3 "$T/itercost/analyze.py" "$W" "$RJ" "$KV" "$mk" --out "$O/itercost_raw"
if [ -d "$O/itercost_raw" ]; then mkdir -p "$O/itercost"; for f in "$O"/itercost_raw/*; do norm < "$f" > "$O/itercost/$(basename "$f")"; done; rm -rf "$O/itercost_raw"; fi
echo done > "$O/done"
