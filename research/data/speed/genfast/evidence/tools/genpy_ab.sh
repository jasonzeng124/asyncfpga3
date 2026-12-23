#!/bin/bash
# genpy_ab.sh PROFDIR HW D COL OUT -- cells/gls/gen.py of the baseline tree (wtb) vs the patched tree (wt) on one route
# (PROFDIR/env/fid: the bits-decoded netlist, PROFDIR/xray.sdf) under one delay column COL: draw:K (bench_gate.sh's
# draw column), meas (margin_gate.sh's band) or max / min. Each side's every output file compared with cmp; CPU of each.
set -uo pipefail
P=$1; H=$2; D=$3; COL=$4; O=$5; S=/tmp/bot/tmp/genfast
export TC=${TC:-/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18}; PX=$TC/openxc7-src/prjxray
export GLS_SDF=$P/xray.sdf GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX
unset GLS_SDF_BAND_INST GLS_SCATTER GLS_SCATTER_REGION GLS_SCATTER_MODE GLS_SCATTER_SEED
mkdir -p $O; O=$(cd $O && pwd)
case $COL in
  draw:*) K=${COL#draw:}
    read XC XR XK <<< "$(python3 -c "import random; r=random.Random(7919*$K+17); a=r.uniform(.20,.31); b=r.uniform(.20,.31); u=r.random(); lo,hi=0.20,1.0; print(*['%.4f'%v for v in (a, b, lo+u*(hi-lo))])")"
    python3 $S/wtb/research/tools/band_inst_list.py "$H/${D}_routed.json" '\.chain\.g\[\d+\]\.u$' $XC "$O/chains.band" > /dev/null
    export GLS_SDF_FIELD=band GLS_SDF_BAND=$XR GLS_SDF_BAND_CELL=CARRY4=$XK,SELMUX2_1=$XK,SLICE_FFX=$XK,RAMB18E1_RAMB18E1=$XK \
           GLS_SDF_BAND_INST=@$O/chains.band GLS_SCATTER_REGION=0.02 GLS_SCATTER=0.126 GLS_SCATTER_MODE=wire GLS_SCATTER_SEED=$K;;
  meas) export GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30;;
  max|min) export GLS_SDF_FIELD=$COL;;
  dyn:*) export GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30 \
           GLS_SCATTER_REGION=0.02 GLS_SCATTER=0.126 GLS_SCATTER_MODE=wire GLS_SCATTER_SEED=${COL#dyn:};;   # gls38.sh with DYNSIL_SCATTER_SEED
esac
for side in b n; do
  [ $side = b ] && R=$S/wtb || R=${GENPY_NROOT:-$S/wt}
  E=$O/$side; rm -rf $E; mkdir -p $E; cp -r $P/env/fid $E/fid; cp $E/fid/fasm_routed.json $E/routed.json; cp $E/fid/fasm.sdf $E/routed.sdf; cp $P/env/ps_vec.hex $E/
  ( cd $E && export GLS_WORK=$E && /usr/bin/time -f '%e %U %S %M' -o $O/$side.time python3 $R/cells/gls/gen.py > $O/$side.out 2> $O/$side.err )
done
st=SAME; nf=0
for f in $(cd $O/b && find . -type f ! -path './fid/*' | sort); do
  nf=$((nf + 1)); cmp -s $O/b/$f $O/n/$f || { st=DIFFERS; echo "differs: $f"; }
done
[ "$(cd $O/n && find . -type f ! -path './fid/*' | wc -l)" = $nf ] || { st=DIFFERS; echo "file sets differ"; }
cmp -s $O/b.out $O/n.out || { st=DIFFERS; echo "stdout differs"; }
cmp -s $O/b.err $O/n.err || { st=DIFFERS; echo "stderr differs"; }
printf '%s\t%s\t%s\tfiles=%d\tb=%s\tn=%s\n' "$(basename $P)" "$COL" $st $nf "$(cat $O/b.time)" "$(cat $O/n.time)" | tee -a $S/genpy_ab.tsv
rm -rf $O/b/fid $O/n/fid
