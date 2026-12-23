#!/bin/bash
# regen_s7.sh GEN_HEAD GEN_S7 OUT [DYN_DIR] -- regression of the stage 7 generator: gen_sim.py code of HEAD's generator
# and of stage 7's on every rung netlist of stage 6's local routes (our side; gather / memsum carry combinational BCASC
# cells) and on the Dynamatic routes under DYN_DIR (each NAME/gls/netlist_baked.v + gls/dyn38_mem.v + host/dynsil_ps7.v:
# registered DSP48E1s, mul_4_stage, BREG = 0, BCASC); net_gen.c and delays.bin must be byte-identical wherever HEAD
# accepts the netlist (DPORT = MREG = 0 there, so stage 7 must not move a byte).  One line per netlist.
set -u
GH=$1; G7=$2; O=$3; DY=${4:-}; mkdir -p $O; T=$O/tmp; export TMPDIR=${TMPDIR:-/tmp/bot/tmp/gendport}
L=/tmp/bot/runs/gen_s6/local
one() {  # KEY NETLIST [dyn38 DIR]
  local k=$1 n=$2 rc1 rc2
  rm -rf $T; mkdir -p $T/h $T/s
  if [ $# -gt 2 ]; then export GENSIM_HOST=dyn38 GENSIM_DYN_HOST=$4/host/dynsil_ps7.v GENSIM_DYN_MEM=$4/gls/dyn38_mem.v
  else unset GENSIM_HOST GENSIM_DYN_HOST GENSIM_DYN_MEM; fi
  python3 -I $GH/gen_sim.py code $n $T/h > $T/h.log 2>&1; rc1=$?
  python3 -I $G7/gen_sim.py code $n $T/s > $T/s.log 2>&1; rc2=$?
  echo "$k rc_head=$rc1 rc_s7=$rc2 net_gen.c $(cmp -s $T/h/net_gen.c $T/s/net_gen.c && echo SAME || echo DIFF) delays.bin $(cmp -s $T/h/delays.bin $T/s/delays.bin && echo SAME || echo DIFF) dsp $(grep -c '^ *DSP48E1' $n) md5 $(md5sum < $T/s/net_gen.c | cut -c1-12) | $(tail -1 $T/s.log | cut -c1-60)"
}
{
  echo "# HEAD generator ($GH) vs stage 7 ($G7): gen_sim.py code, net_gen.c / delays.bin byte compare"
  for e in $L/*/g/*/env/netlist_split.v; do r=${e#$L/}; one ${r%/env/netlist_split.v} $e; done
  [ -n "$DY" ] && for d in $DY/*/; do d=${d%/}; one dyn_$(basename $d) $d/gls/netlist_baked.v dyn38 $d; done
} > $O/regen.txt
rm -rf $T
echo "regen SAME: $(grep -c 'rc_head=0 rc_s7=0 net_gen.c SAME delays.bin SAME' $O/regen.txt) of $(grep -vc '^#' $O/regen.txt)"
