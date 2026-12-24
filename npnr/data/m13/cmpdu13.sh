#!/usr/bin/env bash
# cmpdu13.sh ID CORNERS TAG -- m13 copy of scratch/m12/cmpdack12.sh at the PATCHED tree: npnr-m13's rulec_size --signoff on lane round ID
# (du_rN: runs/dack/du_py KEEP) against refdu13.sh's Python re-run at runs/rw/res (runs/m13/ref/ID: its xray SDF, its rule_<c>/ files
# instead of the c2d4f478bc3 step's, its dumps with family W checked, its ACKCUT lines).  Out runs/m13/cx/ID.  CPUs 6-7.
# cmpdack12.sh ID CORNERS TAG [rulec_size args...] -- m12 copy of scratch/dack/cmpdack.sh: npnr-m12's rulec_size --signoff
# (runs/m12/npnr's driver unless BIN is set) on round ID at each corner, against the step's recorded outputs and, where
# refdack.sh made runs/dack/ref/ID, its per-run dumps (scratch/m5c2/cmp_runs.py) and ACKCUT lines.  Inputs:
#   du_rN / dv_rN: the lane round (runs/dack/du_py KEEP, runs/v341b/divui): routed.json there, the xray SDF remade by
#     xray12.sh (research's xray_delay.py at c2d4f478bc3) in runs/m12/xray/ID.sdf; the step's files ca/rule_<c>/.
#   pr_rN: runs/dack/pr_py is pruned (no routed.json / xray SDF / netsplit.json): routed.json and the kept xray SDF
#     (xray.inproc.sdf) of the m12 lane pr_m12t (tc/m12t, NEXTPNR_SIZER_XRAY_KEEP=1; their md5s against pr_py's
#     outputs.md5 and ref/ID/source.txt are checked by prime12.sh), the step's files from runs/dack/ref/ID/rule_<c>
#     (refdack.sh's re-run, equal to the step's), verdict.tsv also against pr_py's own, ACKCUT lines against pr_py's
#     ca_<c>.txt.
# Compat semantics unless TAG ends in F.  Out: runs/m12/cx/ID/TAG_C.  CPUs 4-5, nice 10.
set -u
id=$1; CS=$2; tag=$3; shift 3
D=$HOME/dev2/proj/afpga-npnr; I=${id#*_r}; P=${id%_r*}
case $P in
  dv) bq=$D/runs/v341b/divui/lane/sizer/bq_test_divui_1 ;;
  du) bq=$D/runs/dack/du_py/lane/sizer/bq_divmodu_1 ;;
  pr) bq=$D/runs/dack/pr_py/lane/sizer/bq_prime_1 ;;
  *) echo "unknown $id"; exit 2 ;;
esac
rd=$bq/r$I; R=$D/runs/m13/ref/$id; T=$D/runs/m13/cx/$id; mkdir -p $T
J=$rd/routed.json; X=$R/route/pnr/soak_xray.sdf; SZ=$rd/ca/seed1/pnr/sizes.vh
if [ $P = pr ]; then L=$D/runs/m12/pr_m12t/lane/sizer/bq_prime_1/r$I; J=$L/routed.json; X=$L/xray.inproc.sdf; fi
[ -s $J ] && [ -s $X ] || { echo "== $id: inputs missing ($J, $X)"; exit 2; }
PD=""; [ "$I" -gt 1 ] && [ -s $D/runs/m13/ref/${P}_r$((I-1))/rule/dip.tsv ] && PD=$D/runs/m13/ref/${P}_r$((I-1))/rule/dip.tsv
B=${BIN:-$D/runs/m13/npnr/xilinx/rulec/rulec_size}
A=(--py-round --line-order cpython --set-order cpython); [ "${tag%F}" != "$tag" ] && A=()
for c in $CS; do
  S=$R/rule_$c
  O=$T/${tag}_$c; rm -rf $O; mkdir -p $O
  /usr/bin/time -f "%e s wall %U user %S sys %M KB" -o $O.time nice -n 10 taskset -c ${CPUS:-6,7} $B --signoff $c \
    --xray $X --json $J --sizes $SZ \
    --out $O --netsplit $S/netsplit.json --so-dump $O/dump "${A[@]}" --route $rd/ca/seed1 \
    --prefix bridge_i.udut. --pad-stall 10 ${PD:+--dip $PD} "$@" > $O.err 2>&1; rc=$?
  echo "== $id $c $tag rc=$rc $(cat $O.time)"
  [ $rc = 0 ] || { tail -3 $O.err | cut -c1-400; }
  cmp -s $S/verdict.tsv $O/verdict.tsv && echo "verdict.tsv SAME as the step's ($(wc -l < $O/verdict.tsv) lines)" \
    || { echo "verdict.tsv DIFFER from the step's:"; diff $S/verdict.tsv $O/verdict.tsv | head -6; }
  [ $P = pr ] && { cmp -s $rd/ca/rule_$c/verdict.tsv $O/verdict.tsv && echo "verdict.tsv SAME as pr_py's own" || echo "verdict.tsv DIFFER from pr_py's own"; }
  diff -q <(sed "s/ ([^)]*netsplit.json)//" $S/signoff.txt) <(sed "s/ ([^)]*netsplit.json)//" $O/signoff.txt) > /dev/null \
    && echo "signoff.txt SAME (but the netsplit.json path rulec_size adds)" || { echo "signoff.txt DIFFER:"; diff $S/signoff.txt $O/signoff.txt | cut -c1-300; }
  if [ -s $S/sizes.vh ] && [ -s $O/sizes.vh ]; then
    diff <(grep define $S/sizes.vh) <(grep define $O/sizes.vh) > /dev/null && echo "sizes.vh SAME ($(grep -c define $O/sizes.vh) defines)" || { echo "sizes.vh DIFFER:"; diff <(grep define $S/sizes.vh) <(grep define $O/sizes.vh) | head -6; }
    diff $S/negative_sized.tsv $O/negative_sized.tsv > /dev/null && echo "negative_sized SAME ($(($(wc -l < $O/negative_sized.tsv)-1)) rows)" \
      || { echo "negative_sized DIFFER:"; diff $S/negative_sized.tsv $O/negative_sized.tsv | head -8; }
  fi
  sa=$(grep -h "^ACKCUT" $R/ca_rule_$c.txt 2>/dev/null | sort -u | md5sum | cut -c1-8); ca=$(sort -u $O/ackcut.txt 2>/dev/null | md5sum | cut -c1-8)
  echo "ACKCUT lines: step $(grep -h "^ACKCUT" $R/ca_rule_$c.txt 2>/dev/null | sort -u | wc -l) ($sa), C++ $(sort -u $O/ackcut.txt 2>/dev/null | wc -l) ($ca) $([ "$sa" = "$ca" ] && echo SAME || echo DIFFER)"
  if [ -d $R/dump_$c ]; then
    python3 $D/scratch/rw/cmp_runs_w.py $R/dump_$c $O/dump ${HOW---how} > $O.cmp; grep -E "^[A-Za-z']{1,5} |differing \(b\)|^by run|^runs|RESULT" $O.cmp
    [ -d $R/rule_$c/jd ] && [ -d $O/jd ] && python3 $D/scratch/m5c2/cmp_jd.py $R/rule_$c/jd $O/jd $c
  fi
  rm -rf $O/dump
done
MR=$R/rule
if [ "$CS" = "slow fast" ] && [ -s $MR/sizes.vh ] && [ -s $T/${tag}_slow/sizes.vh ]; then
  norm() { grep define $1 | awk '{s=$5; sub(/^rule_/,"",s); sub(/^[a-zA-Z0-9]+_/,"",s); print $2, $3, s}' | sort; }
  mkdir -p $T/${tag}_rule; $B --merge $T/${tag}_rule $T/${tag}_slow $T/${tag}_fast > /dev/null 2>&1
  diff <(norm $MR/sizes.vh) <(norm $T/${tag}_rule/sizes.vh) > /dev/null && echo "== $id merged $tag: sizes.vh SAME as the step's ($(grep -c define $MR/sizes.vh) defines)" \
    || { echo "== $id merged $tag: sizes.vh DIFFER:"; diff <(norm $MR/sizes.vh) <(norm $T/${tag}_rule/sizes.vh) | head -4; }
fi
