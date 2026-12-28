#!/bin/bash
# rung_search.sh NAME L0 [MAXTRY] -- the shortest rule-clean chain on one route (a diagnostic, NOT a size): route
# $UNR/hw/NAME (build.sh here) with the one chain (ULOOP) cut by LUT INIT only (research/tools/auto/trim_lines.py
# --partial, as trim_rungs.sh here), starting at L0; the rule re-run on each rung (size_step.sh: corner_audit
# CA_SIZERULE=1 at 0.20 and 0.31, merged, race check -- the sizer's own round); short -> the next rung is L + 2 (v2: the
# rule's proposal for a LUT-INIT-trimmed chain is relative to the BUILT element count, "PAD to built + 1", so it is not a
# length for the rung; v1 tried it and asked trim_lines.py for 83 of 82 built elements); clean -> stop. Then the measured-band GLS (gls.sh here, col18)
# of the first clean rung. Prints one line per rung tried, and the GLS line.
set -uo pipefail
NM=$1; L=$2; MX=${3:-5}; R=$(cd "$(dirname "$0")/../../.." && pwd); UNR=/tmp/bot/runs/unr; cd $UNR; D=collatz_bench_gen
export TC=$SHARED/research_tc/npnr_a18
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
B=hw/$NM; P=xc7z010clg400-1; DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray
for i in $(seq 1 $MX); do
  H=hw/${NM}_t$L; rm -rf $H; mkdir -p $H
  cp $B/$D.sdf $B/collatz_kernel_bench.v $H/
  python3 $R/research/tools/auto/trim_lines.py --partial $B/${D}_routed.json $B/$D.fasm $H/${D}_routed.json $H/$D.fasm \
    BD_SZ_BRIDGE_I_UDUT_ULOOP=$L > $H/trim.log 2>&1 || { echo "${NM}_t$L trim FAILED"; exit 1; }
  grep -q '^REFUSED' $H/trim.log && { echo "${NM}_t$L trim REFUSED"; exit 1; }
  K=rulechk/${NM}_t$L; rm -rf $K; mkdir -p $K/r0; cp $H/${D}_routed.json $K/r0/routed.json; cp $H/$D.sdf $K/r0/nextpnr.sdf
  SZ_R=$R SZ_START=$UNR/$B/sizes.vh $R/research/tools/inplace/size_step.sh $K/r0 1 > $K/out.txt 2>&1
  st=$(cat $K/r0/status.txt 2>/dev/null); pr=$(awk '/uloop\.udly/{print $2}' $K/r0/chains.tsv 2>/dev/null)
  a=$(for c in 0.20 0.31; do grep -E '^ +A ' $K/r0/ca/rule_$c/report.txt | grep 'uloop ' | awk '{print $2}'; done | tr '\n' '/')
  echo "${NM}_t$L rule: $st (rule A margin 0.20/0.31: ${a%/}; proposal for the chain: $pr)"
  case $st in clean*) break;; esac
  [ "$i" = "$MX" ] && { echo "${NM}: no clean rung in $MX tries"; exit 1; }
  L=$(( L + 2 ))
done
PYTHONPATH="$PX:$TC/openxc7/lib/python" python3 $PX/utils/fasm2frames.py --db-root $DB --part $P $H/$D.fasm > $H/$D.frames 2> $H/frames.log &&
$TC/openxc7/bin/xc7frames2bit --part_file $DB/$P/part.yaml --part_name $P --frm_file $H/$D.frames --output_file $H/$D.bit > $H/bit.log 2>&1 || { echo "${NM}_t$L bit FAILED"; exit 1; }
rm -f $H/$D.frames
python3 $R/research/tools/ffmux_scan.py $H/$D.fasm > $H/ffmux.txt 2>&1 || { echo "${NM}_t$L ffmux_scan flags the fasm"; exit 1; }
$R/research/tools/unroll_collatz/gls.sh ${NM}_t$L col18
