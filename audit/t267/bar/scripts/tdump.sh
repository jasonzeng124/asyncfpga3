#!/bin/bash
# tdump.sh ENGINE PERIOD META FROM TO -- net trace of tb_ps.dut depth 1 over [FROM, TO] ps: vvp (dump.vvp), cvc (cvcdump), gen (-trace)
set -uo pipefail
E=$1; P=$2; MS=$3; A=$4; Z=$5
B=/tmp/bot/t267/bar; W=$B/dyn/fibcall_s1; GB=${GB:-$B/dyn/genbin}; CB=${CVCDUMP:-$B/dyn/cvcheaddump}
NW=$(cat "$W/nwords"); TCM=$(python3 -c "print(max(int(x, 16) for x in open('$W/tcall.hex').read().split()))")
O=$B/dyn/traces/${E}_p${P}_m${MS}_${A}_${Z}; rm -rf "$O"; mkdir -p "$O/mem"
PA="+FCLK_PS=$P +NWORDS=$NW +VECFILE=$W/vec.hex +TCFILE=$W/tcall.hex +TCALL=$TCM +MEMDIR=$W/mem +MEMOUT=$O/mem +META_SEED=$MS +TEND=200000000 ${XPA:-}"
TF="%e wall %U user %S sys %M KB"
case $E in
  vvp) ( cd "$O" && /usr/bin/time -f "$TF" -o time.txt vvp -n "$B/dyn/vvpdump/dump.vvp" $PA +TD_FROM=$A +TD_TO=$Z > run.log 2>&1 );;
  cvc) ( cd "$CB" && /usr/bin/time -f "$TF" -o "$O/time.txt" ./cvcsim $PA +TD_FROM=$A +TD_TO=$Z > "$O/run.log" 2>&1; mv td.vcd "$O/td.vcd" );;
  gen*) X=""; [ "$E" = genF ] && X=-faithful
       ( cd "$O" && GENSIM_BENCH_SRC=$W/host/dynsil_ps7.v /usr/bin/time -f "$TF" -o time.txt "$GB/gensim" -d "${GENX_DLY:-$GB/delays.bin}" $X \
           $(echo "$PA" | sed "s/+TEND=[0-9]*/+TEND=$(( Z / 1000 + 2 ))/") -trace gen.trace -trace-from $A -trace-end $Z > run.log 2>&1 );;
esac
echo "$E p$P m$MS [$A,$Z]: $(cat "$O/time.txt" | tail -1) -> $O"
