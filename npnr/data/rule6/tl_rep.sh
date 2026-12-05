#!/bin/bash
# rep.sh: the flow's rule() after an in-place build (auto_size.sh: build I, then rule I on the shipped route) on twoloops
# s1's local in-place route (inplace.sh), beside the sizer's own final round (sizer/r6, clean): is the flow's call a
# repeat?  Same code tree (wt/tlb), same knobs, CA_JOBS=1; outputs compared after normalizing the run's dir.
P=$HOME/dev2/proj/afpga-npnr; R=$P/wt/tlb; O=$P/scratch/tl; X=$O/xrcheck; . ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
H=$O/runs_ip/hw/tl_twoloops_1; CA=$X/ca; rm -rf $CA; mkdir -p $CA/seed1/pnr
python3 $R/research/tools/inplace/size_io.py cur $R $H/twoloops_bench_gen_routed.json $O/start_0.vh $X/sizes.vh || exit 1
ln -sf $O/runs_ip/r/tl_twoloops_1/xray.sdf $CA/seed1/pnr/soak_xray.sdf; ln -sf $H/twoloops_bench_gen_routed.json $CA/seed1/pnr/soak_routed.json
cp $X/sizes.vh $CA/seed1/pnr/sizes.vh
for c in 0.20 0.31; do
  BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
  CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=1 \
    /usr/bin/time -f "$c %e %U %S" -o $X/time_$c nice -n 10 python3 $R/research/tools/corner_audit.py $CA/seed1 --prefix bridge_i.udut. \
      --band $c --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out $CA/rule_$c > $X/ca_$c.txt 2>&1 &
done; wait
python3 $R/research/tools/auto/merge_rules.py $CA/rule $CA/rule_0.20 $CA/rule_0.31
S=$O/sizer/r6
cmp $X/sizes.vh $S/sizes.vh && echo "sizes.vh SAME"
norm() { sed -e "s#$1#OUT#g" -e '/^WALL /d' -e '/^skew: walk() /d' "$2"; }
for d in rule_0.20 rule_0.31 rule; do for f in $(cd $S/ca/$d && ls); do
  [ -L $S/ca/$d/$f ] && continue
  cmp -s <(norm $S/ca $S/ca/$d/$f) <(norm $CA $CA/$d/$f) && echo "SAME $d/$f" || echo "DIFF $d/$f"; done; done
for c in 0.20 0.31; do cmp -s <(norm $S/ca $S/ca_$c.txt) <(norm $CA $X/ca_$c.txt) && echo "SAME ca_$c.txt" || echo "DIFF ca_$c.txt"; done
cat $X/time_*; echo done
