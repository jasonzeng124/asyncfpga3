#!/bin/bash
# run1.sh BIN FIXTURE OD PERIOD [META_SEED] -- one sweep38.sh one() simulator run (same plusargs, env and cwd), log in
# OD/pP_mM.log, stderr in .err, array dumps in OD/mem_pP_mM (emptied first, as sweep38.sh does; the .ckpt beside it stays)
BIN=$1; B=$2; OD=$3; p=$4; MS=${5:-0}
R=/tmp/bot/tmp/wt_ckpt; G=$R/cells/gls
NW=$(cat "$B/nwords"); TCM=$(python3 -c "print(max(int(x, 16) for x in open('$B/tcall.hex').read().split()))")
mkdir -p "$OD"; L=$OD/p${p}_m$MS.log; M=$OD/mem_p${p}_m$MS
rm -rf "$M"; mkdir -p "$M"
cd "$B/gls" && GENSIM_BENCH_SRC=$B/host/dynsil_ps7.v GENSIM_TB_SRC=$G/ps/tb_ps.v "$BIN" -d "$B/gls/delays_head.bin" \
  +FCLK_PS="$p" +NWORDS="$NW" +VECFILE="$B/vec.hex" +TCFILE="$B/tcall.hex" +TCALL="$TCM" +MEMDIR="$B/mem" +MEMOUT="$M" \
  +META_SEED="$MS" +TEND=200000000 +STOPEXP="$B/stop38.txt" > "$L" 2> "${L%.log}.err"
echo "rc=$?" >> "${L%.log}.err"
