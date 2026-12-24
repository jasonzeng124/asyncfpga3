#!/usr/bin/env bash
# cmpdack.sh ID CORNERS TAG [rulec_size args...] -- dack copy of scratch/v341b/cmp341.sh: the C++ sign-off sizing
# (rulec_size --signoff, runs/dack/npnr's driver unless BIN is set) of round ID (refdack.sh's IDs: dv_rN, dd_rN) at each
# corner, against (a) the step's own recorded outputs in the lane's round dir (ca/rule_<c>/: verdict.tsv, signoff.txt,
# sizes.vh defines, negative_sized.tsv) and, when refdack.sh has made runs/dack/ref/ID, (b) its per-run dumps
# (scratch/m5c2/cmp_runs.py: every audit run's every row) and its ACKCUT lines (ca_rule_<c>.txt) against the C++'s
# (OUT/ackcut.txt).  With CORNERS "slow fast": rulec_size --merge against the step's ca/rule/.  Compat semantics
# (--py-round --line-order cpython --set-order cpython) unless TAG ends in F.  Out: runs/dack/cx/ID/TAG_C.
set -u
id=$1; CS=$2; tag=$3; shift 3
D=$HOME/dev2/proj/afpga-npnr; I=${id#*_r}; P=${id%_r*}
case $P in
  dv) bq=$D/runs/v341b/divui/lane/sizer/bq_test_divui_1 ;;
  dd) bq=$D/runs/dack/dd_py/lane/sizer/bq_digitdiv_1 ;;
  du) bq=$D/runs/dack/du_py/lane/sizer/bq_divmodu_1 ;;
  pr) bq=$D/runs/dack/pr_py/lane/sizer/bq_prime_1 ;;
  dm) bq=$D/runs/dack/dm_py/lane/sizer/bq_divmods_1 ;;
  *) bq=${LANE_X:?LANE_X for $id} ;;
esac
rd=$bq/r$I; R=$D/runs/dack/ref/$id; T=$D/runs/dack/cx/$id; mkdir -p $T
X=$rd/xray.sdf; [ -s $X ] || X=$R/route/pnr/soak_xray.sdf   # the lane pruned it: refdack.sh's (xray_delay.py again)
[ -s $D/runs/dack/xray/$id.sdf ] && [ ! -s $X ] && X=$D/runs/dack/xray/$id.sdf   # or xray_du.sh's
PD=""; [ "$I" -gt 1 ] && [ -s $D/runs/dack/ref/${P}_r$((I-1))/rule/dip.tsv ] && PD=$D/runs/dack/ref/${P}_r$((I-1))/rule/dip.tsv
B=${BIN:-$D/runs/dack/npnr/xilinx/rulec/rulec_size}
A=(--py-round --line-order cpython --set-order cpython); [ "${tag%F}" != "$tag" ] && A=()
for c in $CS; do
  S=$rd/ca/rule_$c
  O=$T/${tag}_$c; rm -rf $O; mkdir -p $O
  /usr/bin/time -f "%e s wall %U user %S sys %M KB" -o $O.time nice -n 10 taskset -c ${CPUS:-4,5} $B --signoff $c \
    --xray $X --json $rd/routed.json --sizes $rd/ca/seed1/pnr/sizes.vh \
    --out $O --netsplit $S/netsplit.json --so-dump $O/dump "${A[@]}" --route $rd/ca/seed1 \
    --prefix bridge_i.udut. --pad-stall 10 ${PD:+--dip $PD} "$@" > $O.err 2>&1; rc=$?
  echo "== $id $c $tag rc=$rc $(cat $O.time)"
  cmp -s $S/verdict.tsv $O/verdict.tsv && echo "verdict.tsv SAME as the step's ($(wc -l < $O/verdict.tsv) lines)" \
    || { echo "verdict.tsv DIFFER from the step's:"; diff $S/verdict.tsv $O/verdict.tsv | head -6; }
  diff -q <(sed "s/ ([^)]*netsplit.json)//" $S/signoff.txt) <(sed "s/ ([^)]*netsplit.json)//" $O/signoff.txt) > /dev/null \
    && echo "signoff.txt SAME (but the netsplit.json path rulec_size adds)" || { echo "signoff.txt DIFFER:"; diff $S/signoff.txt $O/signoff.txt | cut -c1-300; }
  if [ -s $S/sizes.vh ] && [ -s $O/sizes.vh ]; then
    diff <(grep define $S/sizes.vh) <(grep define $O/sizes.vh) > /dev/null && echo "sizes.vh SAME ($(grep -c define $O/sizes.vh) defines)" || echo "sizes.vh DIFFER"
    diff $S/negative_sized.tsv $O/negative_sized.tsv > /dev/null && echo "negative_sized SAME ($(($(wc -l < $O/negative_sized.tsv)-1)) rows)" \
      || { echo "negative_sized DIFFER:"; diff $S/negative_sized.tsv $O/negative_sized.tsv | head -8; }
  fi
  sa=$(grep -h '^ACKCUT' $rd/ca_$c.txt 2>/dev/null | sort -u | md5sum | cut -c1-8); ca=$(sort -u $O/ackcut.txt 2>/dev/null | md5sum | cut -c1-8)
  echo "ACKCUT lines: step $(grep -h '^ACKCUT' $rd/ca_$c.txt 2>/dev/null | sort -u | wc -l) ($sa), C++ $(sort -u $O/ackcut.txt 2>/dev/null | wc -l) ($ca) $([ "$sa" = "$ca" ] && echo SAME || echo DIFFER)"
  if [ -d $R/dump_$c ]; then
    python3 $D/scratch/m5c2/cmp_runs.py $R/dump_$c $O/dump ${HOW:-} > $O.cmp; grep -E "^[A-Za-z']{1,5} |differing \(b\)|^by run|^runs|RESULT" $O.cmp
    [ -d $R/rule_$c/jd ] && [ -d $O/jd ] && python3 $D/scratch/m5c2/cmp_jd.py $R/rule_$c/jd $O/jd $c
  fi
done
if [ "$CS" = "slow fast" ] && [ -s $rd/ca/rule/sizes.vh ] && [ -s $T/${tag}_slow/sizes.vh ]; then
  norm() { grep define $1 | awk '{s=$5; sub(/^rule_/,"",s); sub(/^[a-zA-Z0-9]+_/,"",s); print $2, $3, s}' | sort; }
  mkdir -p $T/${tag}_rule; $B --merge $T/${tag}_rule $T/${tag}_slow $T/${tag}_fast > /dev/null 2>&1
  diff <(norm $rd/ca/rule/sizes.vh) <(norm $T/${tag}_rule/sizes.vh) > /dev/null && echo "== $id merged $tag: sizes.vh SAME as the step's ($(grep -c define $rd/ca/rule/sizes.vh) defines)" \
    || echo "== $id merged $tag: sizes.vh DIFFER"
fi
