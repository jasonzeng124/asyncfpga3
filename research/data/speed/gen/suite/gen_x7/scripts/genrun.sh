#!/bin/bash
# genrun.sh RUNG...: the generator on this helper's rung bits (h/RUNG): env as gs_task.sh envb, gensim.sh build + run at
# HEAD ($R) and at HEAD + held patches ($RH), META 0, TBATCH 62784 (= edge_task.sh's from ship), plusargs as bench_gate.sh
set -u
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared TMPDIR=/tmp/bot/tmp/gen_x7
export TC=$SHARED/research_tc/npnr_a18
unset PS_MON_GEN PS_RUNTS PS_BUNDLE GLS_SCATTER GLS_SCATTER_REGION GLS_SDF_BAND_INST NEXTPNR_ASYNC_GRAPH GATE_MEMEXP
R=$SHARED/helpers/gen_x7/wt; RH=${RH:-/tmp/bot/runs/gen_x7/wth}; X=/tmp/bot/runs/gen_x7; K=fold64; D=fold64_bench_gen
PS=$R/cells/gls/ps; G=$R/cells/gls; PX=$TC/openxc7-src/prjxray; VEC=$R/kernels/fold64/vec.hex
VERS=${VERS:-head held}
log() { echo "$(date -u +%FT%TZ) $*" >> $X/d6.log; }
export GENSIM_BENCH_SRC=$PS/ps7_bench.v GENSIM_TB_SRC=$PS/tb_ps.v
for r in "$@"; do
  E=$X/genv/$r; mkdir -p $E
  if [ ! -s $E/env/netlist_split.v ]; then
  ( . "$PS/gls_cache.sh"
    XS=$E/xray.sdf; [ -f "$XS" ] || gls_xray_sdf "$X/h/$r" "$D" "$XS" "$E/xray.log" || exit 1
    export GLS_SDF=$XS GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX
    export GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30
    PS_NO_RUN=1 "$PS/build_ps.sh" "$X/h/$r" "$E/env" "" bit > "$E/env.build.log" 2>&1 || exit 1
    cd "$E/env" && python3 "$PS/gsplit.py" "$E/env" "$X/h/$r/${D}_routed.json" netlist_split.v > gsplit.log 2>&1 ) || { log "$r env build failed"; continue; }
  fi
  EQ=$(grep -o 'VERDICT: [A-Z_ ]*' $E/env/fid/equiv.txt | head -1)
  log "$r env built: $EQ"
  for v in $VERS; do
    S=$R/research/data/speed/gen; [ $v = held ] && S=$RH/research/data/speed/gen
    O=${OUTV:-$v}; B=$X/gen_$O/$r; mkdir -p $B
    GENSIM_SRC=$S GENSIM_OPT=-O1 bash $R/research/tools/eventgraph/gensim.sh build $B $E/env/netlist_split.v $X/bin_$O > $B/gen.log 2>&1
    log "gen $O $r build rc $?: $(tail -1 $B/gen.log)"
    M=$X/gen_$O/${r}_m0; mkdir -p $M
    ( cd $M && /usr/bin/time -f '%e s %M KB' -o time.txt "$(cat $B/gensim.bin)" -d $B/delays.bin +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$VEC +TBATCH=62784 +TEND=2000000000 > run.log 2> gensim.err; echo $? > rc.txt )
    ( cd $M && python3 $X/verdict.py $X/exp.txt run.log "$EQ" "" "" 2>&1 | tail -1 > verdict.txt )
    { grep -E '^(BENCHRES|MEMPORT|RUNT)' $M/run.log; echo "RAMB18 lines: $(grep -c '^RAMB18' $M/run.log)"; } > $M/benchres.txt
    log "gen $O $r META 0 rc $(cat $M/rc.txt) $(cat $M/time.txt): $(cat $M/verdict.txt); benchres $(md5sum < $M/benchres.txt | cut -c1-8) farm $(md5sum < $X/farm13/g/${r}_m0/benchres.txt 2>/dev/null | cut -c1-8)"
  done
done
