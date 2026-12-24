#!/bin/bash
# rtl_one.sh K ARM OUT -- rtl_bench (research/tools/suite/rtl_bench.sh) of K's v30 shipped form (ours_v30.tsv seed-1 spec:
# its MLIR after the proved-rewrite memo, its ENV, BDC_AUTO=1) against the C oracle on the suite's vectors (suite_one.sh's
# choice; memory kernels: oracle_mem.sh at GATE_NRUNS=2 with the array read-back). ARM: ctl (as is) | sel (BDC_SEL_INIT=1)
# | wrong (BDC_SEL_INIT=1 BDC_SEL_INIT_WRONG=1, the negative control).
set -uo pipefail
K=$1; ARM=$2; OUT=$(readlink -f $3); R=/tmp/bot/repo; W=/tmp/bot/tmp/selfork/wt
export TMPDIR=/tmp/bot/tmp/selfork
f=$(awk -F'\t' -v k=$K 'NR>1 && $4==k && $5==1 {print $19}' $R/research/data/headline38/ours_v30.tsv | head -1)
sp=$R/$f; M=$(sed -n 's/^MLIR=//p' $sp); XE=$(sed -n 's/^ENV=//p' $sp)
[ "$M" = - ] && M=cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir
FX=$R/$M; cache=$(echo "$XE" | tr ' ' '\n' | sed -n 's/^AUTO_PROVED_RW_CACHE=//p')
im=$(md5sum < "$FX" | cut -c1-32)
row=$(awk -F'\t' -v m="$im" '$1 == m' "$R/${cache:-research/data/autorw/cache.tsv}" | head -1)
if [ -n "$row" ]; then IFS=$'\t' read -r _ _ pv of om fc <<< "$row"; [ "$pv" != none ] && FX=$R/$of; fi
case $K in
  xorshift) V=research/data/eventgraph/gate/xor19.hex; OR="research/tools/fifteen/kernel_oracle.sh xorshift";;
  collatz) V=research/data/eventgraph/gate/col18.hex; OR="research/tools/fifteen/kernel_oracle.sh collatz";;
  collatz64) V=research/data/eventgraph/gate/c6419.hex; OR="research/tools/fifteen/kernel_oracle.sh collatz64";;
  ipow) V=research/data/eventgraph/gate/ipow17.hex; OR="research/tools/fifteen/kernel_oracle.sh ipow";;
  *) V=kernels/$K/vec.hex; [ -f "$W/$V" ] || V=research/data/suite/vec/$K.hex; OR="research/tools/suite/oracle.sh $K";;
esac
[ -n "${RTL_VEC:-}" ] && V=$RTL_VEC   # RTL_VEC: another vector file, relative to the worktree (collatz64: a 6-vector subset of c6419.hex)
O=$OUT/${K}_$ARM; rm -rf $O; mkdir -p $O
MEMV=0; head -1 "$W/$V" | grep -q '^// benchvec' && MEMV=1
if [ $MEMV = 1 ]; then
  ( cd $W && ORACLE_RUNS=2 ORACLE_MEMOUT=$O/memexp.txt research/tools/suite/oracle_mem.sh $K $V ) > $O/exp.txt 2> $O/oracle.err || { echo "$K $ARM NO-ORACLE"; exit 1; }
  ME=$O/memexp.txt
else
  ( cd $W && $OR < $V ) > $O/exp.txt 2> $O/oracle.err || { echo "$K $ARM NO-ORACLE"; exit 1; }
  ME=
fi
KN=""; case $ARM in sel) KN="BDC_SEL_INIT=1";; wrong) KN="BDC_SEL_INIT=1 BDC_SEL_INIT_WRONG=1";; esac
OPT=""; echo "$XE" | grep -q BDC_MEM_FASTFALL && OPT="RTL_OPTIN=1"
( cd $W && env $XE BDC_AUTO=1 $KN $OPT RTL_MLIR=$FX GATE_NRUNS=2 research/tools/suite/rtl_bench.sh $K $W/$V $O/exp.txt $O/work $ME ) > $O/rtl.txt 2>&1
echo "$K $ARM $(tail -1 $O/rtl.txt)"
grep -h "BDC_SEL_INIT" $O/work/emit.log 2>/dev/null | sed 's/^/  /'
