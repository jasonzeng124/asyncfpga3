#!/usr/bin/env bash
# timed size_step rounds on flow v19's tree, 2 cores
D=~/dev2/proj/afpga-npnr
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/x34 SZ_R=$D/wt/v19 SZ_START=$D/runs/sz/start_gcd_s1.vh
export AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 AUTO_RACE_KEEP=1 AUTO_RACE_Z=4.5 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_JOBS=2 CA_PAD_STALL_PS=10
for r in r2 r4; do
  rm -f $D/scratch/v19t/st_$r/$r/times.txt
  /usr/bin/time -v taskset -c 0,1 nice -n 10 $D/scratch/v19t/size_step_t.sh $D/scratch/v19t/st_$r/$r ${r#r} > $D/scratch/v19t/st_$r/out.txt 2> $D/scratch/v19t/st_$r/time.txt
  echo "$r done $(date -u)"
done
