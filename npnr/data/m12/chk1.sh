#!/usr/bin/env bash
# m12 copy of scratch/v341b/chk1.sh: outputs runs/m12/x1, CLI runs/m12/npnr (npnr-m12), CPUs 4-5; the reference arcs.tsv
# was deleted after v341b's check 1, so it is compared by the md5 recorded in ref/ID/source.txt.
# chk1.sh ID... -- check 1: xray_rc_cli (npnr-v341b's xray_rc_core.cc, the template path) on the round's routed.json +
# nextpnr.sdf, against research's xray_delay.py at c2d4f478bc3 (ref341.sh's route/pnr/soak_xray.sdf, arcs.tsv, xray.log):
# SDF and arcs.tsv byte for byte, xray.log's stats lines, and the CARRY4 DI lines (count, and equal as a set).
# Out: runs/v341b/x1/ID.log (XO=dir: elsewhere; the SDF and arcs.tsv are deleted once compared unless KEEPX=1).  CPUs
# 4-5, nice 10.  CLI=... another xray_rc_cli (negative controls).
set -u
N=$HOME/dev2/proj/afpga-npnr; O=${XO:-$N/runs/m12/x1}; mkdir -p $O
CLI=${CLI:-$N/runs/m12/npnr/xilinx/rulec/xray_rc_cli}
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
for id in "$@"; do
  I=${id#*_r}
  case $id in tm_r*) rd=$N/runs/m5c2/tm_ref/lane/sizer/bq_test_memory_10_2/r$I ;; pr_r*) rd=$N/runs/prime/pr2/keep/r$I ;;
              *) rd=${RD:?}; ;; esac
  P=$N/runs/v341b/ref/$id; [ -n "${REFD:-}" ] && P=$REFD
  t0=$(date +%s.%N)
  nice -n 10 taskset -c ${CPUS:-4,5} $CLI --routed $rd/routed.json --sdf $rd/nextpnr.sdf --out $O/$id.sdf --arcs $O/$id.arcs.tsv --log $O/$id.log; rc=$?
  t1=$(date +%s.%N)
  a=$(cmp -s $O/$id.sdf $P/route/pnr/soak_xray.sdf && echo SAME || echo DIFFER)
  if [ -f $P/arcs.tsv ]; then b=$(cmp -s $O/$id.arcs.tsv $P/arcs.tsv && echo SAME || echo DIFFER); else w=$(awk -v i=$id '$1==i && $2=="arcs.tsv"{print $3}' $P/source.txt); b=$( [ "$(md5sum < $O/$id.arcs.tsv | cut -c1-32)" = "$w" ] && echo "SAME (md5 $w recorded)" || echo "DIFFER (md5 vs recorded $w)"); fi
  c=$(diff <(grep -v -E 'node model|nodes in|INTERCONNECT .* from prjxray' $O/$id.log) <(grep -v -E 'node model|nodes in|INTERCONNECT .* from prjxray' $P/xray.log) > /dev/null && echo SAME || echo DIFFER)
  d=$(diff <(sed 's/, [0-9]* s$//' <(grep 'INTERCONNECT .* from prjxray' $O/$id.log)) <(sed 's/, [0-9]* s$//' <(grep 'INTERCONNECT .* from prjxray' $P/xray.log)) > /dev/null && echo SAME || echo DIFFER)
  ndi=$(grep -c '(IOPATH DI[0-3] ' $O/$id.sdf); npy=$(grep -c '(IOPATH DI[0-3] ' $P/route/pnr/soak_xray.sdf)
  dis=$(diff <(grep '(IOPATH DI[0-3] ' $O/$id.sdf | sort) <(grep '(IOPATH DI[0-3] ' $P/route/pnr/soak_xray.sdf | sort) > /dev/null && echo SAME || echo DIFFER)
  nar=$(grep -c 'carry4-di-' $O/$id.arcs.tsv)
  printf "%s rc=%s %.1f s: sdf %s, arcs.tsv %s, xray.log stats %s, summary line %s; DI lines C++ %s Python %s (as a set %s), DI arcs rows %s; %s\n" \
    $id $rc $(echo "$t1 - $t0" | bc) "$a" "$b" "$c" "$d" $ndi $npy "$dis" $nar "$(grep -E '^carry4_di|^  carry4_di' $O/$id.log | tr '\n' ' ')"
  [ "${KEEPX:-0}" = 1 ] || rm -f $O/$id.sdf $O/$id.arcs.tsv
done
