#!/bin/bash
# d6.sh: after the rebuild, the d6 (and d5) rung bits by mkrung.sh from trims rebuilt out of ladder.txt; then
#   (a) a fresh vvp judge of d6 META 0 exactly as edge_task.sh judge() runs it (margin_gate.sh meas, GATE_TBATCH 62784)
#   (b) the generator on the same bits: env as gs_task.sh envb, gensim.sh build/run at HEAD and at HEAD + held patches
set -u
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared TMPDIR=/tmp/bot/tmp/gen_x7
export TC=$SHARED/research_tc/npnr_a18
unset PS_MON_GEN PS_RUNTS PS_BUNDLE GLS_SCATTER GLS_SCATTER_REGION GLS_SDF_BAND_INST NEXTPNR_ASYNC_GRAPH GATE_MEMEXP
R=$SHARED/helpers/gen_x7/wt; RH=/tmp/bot/runs/gen_x7/wth; X=/tmp/bot/runs/gen_x7; K=fold64; D=fold64_bench_gen
SPEC=$R/research/data/tripfuse/board_comp/fold64_s1.spec; HW=$X/bq/hw/bq_fold64_1; PS=$R/cells/gls/ps; PX=$TC/openxc7-src/prjxray
export KE_D=$D KE_K=$K OE_TC=$TC
log() { echo "$(date -u +%FT%TZ) $*" >> $X/d6.log; }
until grep -q '^exit' $X/rebuild.wall; do sleep 20; done
log "rebuild: $(tail -1 $X/rebuild.wall); $(tail -1 $X/rebuild.txt | cut -c1-200)"
grep -q "board_rebuild: $K seed 1 OK" $X/rebuild.txt && [ "$(md5sum < $HW/$D.sdf | cut -c1-8)" = 5c7e9768 ] || { log "REBUILD-FAILED"; exit 1; }
cd $R
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' research/tools/suite/suite_one.sh)
read -r V OC <<< "$(eval "$CASE"; echo "$V ${OR// /@}")"; OC=${OC//@/ }
( $OC < $V ) > $X/exp.txt 2> $X/oracle.err
log "vectors $V oracle '$OC': exp.txt $(md5sum < $X/exp.txt | cut -c1-8); $(cmp -s $X/exp.txt $X/farm13/exp.txt && echo '= the farm task 13 exp.txt' || echo 'DIFFERS from the farm exp.txt')"
VEC=$(readlink -f $R/$V)
for r in d6 d5; do
  research/tools/ouredge/mkrung.sh $SPEC $HW $X/rungs/$r.txt $X/h/$r > $X/h_$r.txt 2>&1
  log "mkrung $r: $(cat $X/h/$r/md5.txt 2>/dev/null || tail -1 $X/h_$r.txt)"
done
grep -q 'fasm 1ad19ae1' $X/h/d6/md5.txt || { log "d6 fasm is not 1ad19ae1: stop"; exit 1; }
# (a) fresh vvp, edge_task.sh judge() (META 0: GATE_PLUSARGS empty)
W=$X/vvp/d6_m0; mkdir -p $W
( log "vvp d6 META 0 start"
  ( LD_PRELOAD=/usr/libexec/coreutils/libstdbuf.so _STDBUF_O=L GATE_PLUSARGS= GATE_TBATCH=62784 research/tools/margin/margin_gate.sh $X/h/d6 $K $R/$V $X/exp.txt $W/meas meas < /dev/null 2>&1 | tail -1 ) > $W/verdict.txt
  grep -E '^(BENCHRES|RUNT|MEMPORT|RAMB18)' $W/meas/env/run.log > $W/benchres_edge.txt
  { grep -E '^(BENCHRES|MEMPORT|RUNT)' $W/meas/env/run.log; echo "RAMB18 lines: $(grep -c '^RAMB18' $W/meas/env/run.log)"; } > $W/benchres.txt
  log "vvp d6 META 0 done: $(head -1 $W/verdict.txt)" ) &
# (b) the generator: env (gs_task.sh envb), then gensim.sh at HEAD and HEAD + held
G=$X/genv/d6; mkdir -p $G
( . "$PS/gls_cache.sh"
  XS=$G/xray.sdf; [ -f "$XS" ] || gls_xray_sdf "$X/h/d6" "$D" "$XS" "$G/xray.log" || exit 1
  export GLS_SDF=$XS GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX
  export GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30
  PS_NO_RUN=1 "$PS/build_ps.sh" "$X/h/d6" "$G/env" "" bit > "$G/env.build.log" 2>&1 || exit 1
  cd "$G/env" && python3 "$PS/gsplit.py" "$G/env" "$X/h/d6/${D}_routed.json" netlist_split.v > gsplit.log 2>&1 ) || { log "env build failed"; exit 1; }
log "env built: $(grep -o 'VERDICT: [A-Z_ ]*' $G/env/fid/equiv.txt | head -1)"
export GENSIM_BENCH_SRC=$PS/ps7_bench.v GENSIM_TB_SRC=$PS/tb_ps.v
for v in head held; do
  S=$R/research/data/speed/gen; [ $v = held ] && S=$RH/research/data/speed/gen
  B=$X/gen_$v/d6; mkdir -p $B
  GENSIM_SRC=$S GENSIM_OPT=-O1 bash $R/research/tools/eventgraph/gensim.sh build $B $G/env/netlist_split.v $X/bin_$v > $B/gen.log 2>&1
  log "gen $v build rc $?: $(cat $B/gen.log | tail -1)"
  M=$X/gen_$v/d6_m0; mkdir -p $M
  ( cd $M && /usr/bin/time -f '%e s %M KB' -o time.txt "$(cat $B/gensim.bin)" -d $B/delays.bin +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$VEC +TBATCH=62784 +TEND=2000000000 > run.log 2> gensim.err; echo $? > rc.txt )
  ( cd $M && python3 $X/verdict.py $X/exp.txt run.log "$(grep -o 'VERDICT: [A-Z_ ]*' $G/env/fid/equiv.txt | head -1)" "" "" 2>&1 | tail -1 > verdict.txt )
  { grep -E '^(BENCHRES|MEMPORT|RUNT)' $M/run.log; echo "RAMB18 lines: $(grep -c '^RAMB18' $M/run.log)"; } > $M/benchres.txt
  log "gen $v d6 META 0 rc $(cat $M/rc.txt) $(cat $M/time.txt): $(cat $M/verdict.txt); benchres $(md5sum < $M/benchres.txt | cut -c1-8) farm $(md5sum < $X/farm13/g/d6_m0/benchres.txt | cut -c1-8)"
done
wait
log "all done"
