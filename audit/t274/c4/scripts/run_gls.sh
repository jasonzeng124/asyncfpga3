#!/usr/bin/env bash
# run_gls.sh SRCENV HWJSON DIR VEC EXP CPU [PLANT_SED] [PERIOD] -- auditor c4: the shipped GLS judge's steps by hand
# (bench_gate.sh:160-176 / 206: bench_sta -> BENCH_P, gsplit at BENCH_P, gensim build + run with bench_gate's plusargs),
# on a COPY of SRCENV's netlist_baked.v, optionally planted by a sed script (ICBUF D edits); verdict by the T272 auditor's
# aud_verdict.py against MY oracle's expected file, plus BENCHRES lines kept. PERIOD forces +FCLK_PS (default: bench_sta).
set -uo pipefail
SRC=$(readlink -f $1); HJ=$(readlink -f $2); D=$(readlink -m $3); VEC=$(readlink -f $4); EXP=$(readlink -f $5); CPU=$6
PL=${7:-}; [ -n "$PL" ] && PL=$(readlink -f "$PL"); PF=${8:-}
R=/tmp/bot/t274/c4/rs; G=$R/cells/gls; export TMPDIR=/tmp/bot/t274/c4/tmp
rm -rf "$D"; mkdir -p "$D"; cd "$D" || exit 1
for f in names.map nets.map routed.json routed.sdf provenance.txt ps_vec.hex annot.sdf; do [ -e "$SRC/$f" ] && ln -s "$(readlink -f "$SRC/$f")" .; done
[ -d "$SRC/fid" ] && ln -s "$(readlink -f "$SRC/fid")" fid
if [ -n "$PL" ]; then sed -f "$PL" "$SRC/netlist_baked.v" > netlist_baked.v; else cp "$SRC/netlist_baked.v" .; fi
diff "$SRC/netlist_baked.v" netlist_baked.v > plant.diff
python3 "$G/ps/gen_kwin_mon.py" . kwin_mon.v > kwin_mon.log 2>&1 && MON=kwin_mon.v || MON=""
taskset -c $CPU python3 $G/ps/bench_sta.py . "$HJ" --period 12000 > bench_sta.txt 2>&1
P=$(sed -n 's/^BENCHSTA period_ps=\([0-9]*\).*/\1/p' bench_sta.txt); [ -n "$PF" ] && P=$PF
echo "$P" > period.txt
GSPLIT_PERIOD=$P taskset -c $CPU python3 $G/ps/gsplit.py . "$HJ" netlist_split.v $MON > gsplit.log 2>&1 || { echo "GSPLIT FAILED"; exit 1; }
taskset -c $CPU $R/research/tools/eventgraph/gensim.sh build . netlist_split.v /tmp/bot/t274/c4/gcache > build.log 2>&1 || { echo "BUILD FAILED $(tail -1 build.log)"; exit 1; }
GENSIM_BENCH_SRC=$G/ps/ps7_bench.v GENSIM_TB_SRC=$G/ps/tb_ps.v taskset -c $CPU $R/research/tools/eventgraph/gensim.sh run . \
  +FCLK_PS=$P +MODE=1 +NRUNS=2 +VECFILE=$VEC +TBATCH=${GLS_TBATCH:-1200000} +TEND=${GLS_TEND:-2000000000} ${GLS_EXTRA:-} > run.log 2> run.err
grep '^BENCHRES' run.log > benchres.txt
echo "P=$P $(grep -c '^BENCHRES' run.log) BENCHRES; $(python3 -I /tmp/bot/repo/audit/t272/a1/scripts/aud_verdict.py run.log $EXP | head -1); plant $(grep -c '^>' plant.diff) line(s)" > result.txt
cat result.txt
