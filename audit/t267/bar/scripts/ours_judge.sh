#!/bin/bash
# ours_judge.sh RUNG META TBATCH_NS -- one judged run of our side (lfsrfind s1), as edge_task.sh's judge() runs it
# (margin_gate.sh at meas on the rung's bits $O/h/RUNG), but keeping everything (env/netlist_split.v, run_baked.vvp,
# run.log) so gen and CVC can be run on the very same netlist.  Output: $OJ/RUNG_mMETA/{verdict.txt,meas/,time.txt}.
# Env: H (research copy, default /tmp/bot/t267/bar/H), O (edge_task.sh's output dir), OJ (output root).
set -u
r=$1; m=$2; tb=$3; K=${K:-lfsrfind}
H=${H:-/tmp/bot/t267/bar/H}; O=${O:-/tmp/bot/t267/bar/ours/oe}; OJ=${OJ:-/tmp/bot/t267/bar/ours/judge}
export TC=${TC:-/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18} BD_TOOLCHAIN_LOG=/tmp/bot/t267/bar/toolchain.log
W=$OJ/${r}_m$m; rm -rf "$W"; mkdir -p "$W"
pa=""; [ "$m" = 0 ] || pa="+META_SEED=$m"
[ -s "$O/memexp.txt" ] && export GATE_MEMEXP=$O/memexp.txt   # a benchvec (memory) kernel, as judge() does
cd "$H"
GATE_PLUSARGS=$pa GATE_TBATCH=$tb /usr/bin/time -f "%e wall %U user %S sys %M KB" -o "$W/time.txt" \
  research/tools/margin/margin_gate.sh "$O/h/$r" "$K" "$H/kernels/$K/vec.hex" "$O/exp.txt" "$W/meas" meas \
  < /dev/null 2>&1 | tail -1 > "$W/verdict.txt"
echo "$r m$m tb=$tb: $(head -1 "$W/verdict.txt" | cut -c1-120) [$(cat "$W/time.txt")]"
