#!/bin/bash
# trim_rungs.sh (RUNGS="15 16"): same-route rungs of s1: the one chain trimmed by LUT INIT only (research/tools/auto/trim_lines.py --partial, as
# research/tools/ouredge/mkrung.sh), same placement / routing / SDF, then the measured-band GLS of each
R=/tmp/bot/wt_slc; cd /tmp/bot/runs/slc; export TC=$SHARED/research_tc/npnr_a18; D=collatz_bench_gen
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
B=hw/s1; P=xc7z010clg400-1; DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray
for L in ${RUNGS:-15 16}; do
  H=hw/s1_t$L; rm -rf $H; mkdir -p $H
  cp $B/$D.sdf $B/collatz_kernel_bench.v $H/
  python3 $R/research/tools/auto/trim_lines.py --partial $B/${D}_routed.json $B/$D.fasm $H/${D}_routed.json $H/$D.fasm \
    BD_SZ_BRIDGE_I_UDUT_ULOOP=$L > $H/trim.log 2>&1 || { echo "t$L trim FAILED" > gls_s1_t$L.out; continue; }
  grep -q '^REFUSED' $H/trim.log && { echo "t$L trim REFUSED" > gls_s1_t$L.out; continue; }
  PYTHONPATH="$PX:$TC/openxc7/lib/python" python3 $PX/utils/fasm2frames.py --db-root $DB --part $P $H/$D.fasm > $H/$D.frames 2> $H/frames.log &&
  $TC/openxc7/bin/xc7frames2bit --part_file $DB/$P/part.yaml --part_name $P --frm_file $H/$D.frames --output_file $H/$D.bit > $H/bit.log 2>&1 || { echo "t$L bit FAILED" > gls_s1_t$L.out; continue; }
  rm -f $H/$D.frames
  ( K=rulechk/t$L; rm -rf $K; mkdir -p $K/r0; cp $H/${D}_routed.json $K/r0/routed.json; cp $H/$D.sdf $K/r0/nextpnr.sdf
    SZ_R=$R SZ_START=/tmp/bot/runs/slc/hw/s1/sizes.vh taskset -c 86-89,92-95 $R/research/tools/inplace/size_step.sh $K/r0 1 > $K/out.txt 2>&1 ) &
  taskset -c 86-89,92-95 $R/research/tools/single_loop/gls.sh s1_t$L > gls_s1_t$L.out 2>&1 &
  sleep 30
done
wait; date -u > trim2.done
