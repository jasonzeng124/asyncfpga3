#!/bin/bash
# ours_gen.sh RUNG META TBATCH_NS [MODE] -- the generator on the very netlist a kept vvp judge simulated (ours_judge.sh):
# gen_sim.py code on $OJ/RUNG_m0/meas/env/netlist_split.v + gcc (build.sh's recipe), once per rung (MODE "" = merged,
# the default, or "-faithful"), then the run with bench_gate.sh's plusargs; run.log beside vvp's in
# $OJ/RUNG_mMETA/gen$MODE/.  Prints whether run.log is byte-equal to vvp's (gensim's one stderr statistics line dropped).
set -u
r=$1; m=$2; tb=$3; md=${4:-}; K=${K:-lfsrfind}
OJ=${OJ:-/tmp/bot/t267/bar/ours/judge}; H=${H:-/tmp/bot/t267/bar/H}
GEN=/tmp/bot/w/research/research/data/speed/gen; PS=$H/cells/gls/ps
N=$OJ/${r}_m0/meas/env/netlist_split.v; [ -f "$N" ] || N=$OJ/${r}_m$m/meas/env/netlist_split.v
B=$OJ/bin_$r; X=$OJ/${r}_m$m/gen$md; V=$OJ/${r}_m$m/meas/env/run.log
if [ ! -x "$B/gensim" ]; then
  mkdir -p "$B"
  /usr/bin/time -f "%e wall %U user" -o "$B/code.time" python3 -I "$GEN/gen_sim.py" code "$N" "$B" > "$B/gen.log" 2>&1 || { echo "gen refused: $(tail -1 "$B/gen.log")"; exit 1; }
  cp "$GEN/rt.c" "$GEN/rt_ext.c" "$GEN/bench.c" "$GEN/bench_dyn.c" "$B/"
  /usr/bin/time -f "%e wall %U user" -o "$B/gcc.time" gcc -O2 -w -o "$B/gensim" "$B/rt.c" -lm || exit 1
fi
mkdir -p "$X"; pa=""; [ "$m" = 0 ] || pa="+META_SEED=$m"
O=${O:-/tmp/bot/t267/bar/ours/oe}; [ -s "$O/memexp.txt" ] && pa="+MEMDUMP=1 $pa"
cd "$X"
GENSIM_BENCH_SRC=$PS/ps7_bench.v GENSIM_TB_SRC=$PS/tb_ps.v /usr/bin/time -f "%e wall %U user %S sys %M KB" -o time.txt \
  "$B/gensim" -d "$B/delays.bin" $md +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE="$H/kernels/$K/vec.hex" +TBATCH=$tb \
  +TEND=2000000000 $pa > run.log 2>&1
echo "rc $?" >> time.txt
grep -v '^gensim: ' run.log > run.cmp; grep -v '^gensim: ' "$V" > vvp.cmp
if cmp -s run.cmp vvp.cmp; then eq=byte-equal; else eq="DIFFERENT ($(diff run.cmp vvp.cmp | grep -c '^[<>]') lines)"; fi
echo "$r m$m gen$md: $eq; vvp $(head -1 "$OJ/${r}_m$m/verdict.txt" | cut -c1-70); gen user $(awk '{print $3}' time.txt | head -1) s"
