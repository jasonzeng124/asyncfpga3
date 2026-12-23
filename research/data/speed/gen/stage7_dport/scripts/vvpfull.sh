#!/bin/bash
# vvpfull.sh O RUNG META [NAME] (stage 6's; stage 7: R must be set, and gs_task v2's log line) -- the whole run of one judged (rung, META) of a gs_task_keep.sh output O, by vvp, as
# bench_gate.sh runs it (iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID of tb_ps.v + the rung's netlist_split.v + prims.v
# + ps7_bench.v, the gs_task plusargs), byte-compared with the generator's run.log of that run (O/g/RUNG_mMETA/run.log).
# Writes O/g/RUNG_mMETA/vvp_full/{vvp.log,cmp.txt}.  The tree is the one gs_task ran from (R = wt_run).
set -uo pipefail
O=$1; r=$2; m=$3; R=${R:?set R to the tree gs_task ran from}; G=$R/cells/gls; PS=$G/ps
W=$O/g/$r; X=$O/g/${r}_m$m; Y=$X/vvp_full; mkdir -p "$Y"
K=$(sed -n 's/^.* gs_task \(v2 \)\{0,1\}\([^ ]*\) s[0-9]* spec.*/\2/p' "$O/log.txt" | head -1)   # stage 7: gs_task v2's "gs_task v2 K sN"
SPEC=$(sed -n 's/^.* spec \([^ ]*\) ref .*/\1/p' "$O/log.txt" | head -1)
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
V=$(eval "$CASE"; echo "$V"); VEC=$(readlink -f "$R/$V")
ME=""; head -1 "$VEC" | grep -q '^// benchvec' && ME=1
if [ "$r" = ship ]; then tb=1200000; else
  tb=$(python3 - "$O/g/ship_m0/benchres.txt" <<'PY'
import re, sys
t = [int(m.group(1)) for m in (re.search(r"\bt=(\d+)", l) for l in open(sys.argv[1]) if l.startswith("BENCHRES")) if m]
dt = [b - a for a, b in zip([0] + t, t)]
print(max(30000, 8 * max(dt) // 1000) if dt else 1200000)
PY
); fi
pa=""; [ "$m" = 0 ] || pa="+META_SEED=$m"
ARGS="+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$VEC ${ME:++MEMDUMP=1} +TBATCH=$tb +TEND=2000000000 $pa"
echo "$ARGS" > "$Y/args.txt"
if [ ! -s "$W/full.vvp" ]; then
  ( cd "$W/env" && "$R/research/tools/compile_slot.sh" iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I"$G" -I. -o "$W/full.vvp" \
      "$PS/tb_ps.v" netlist_split.v "$G/prims.v" "$PS/ps7_bench.v" > "$Y/iverilog.log" 2>&1 ) || { echo "iverilog failed" > "$Y/cmp.txt"; exit 1; }
fi
TIMEFORMAT='%R %U %S'
{ time ( cd "$Y" && vvp "$W/full.vvp" $ARGS > vvp.log 2>&1 ) ; } 2> "$Y/vvp_time.txt"
if cmp -s "$Y/vvp.log" "$X/run.log"; then res=IDENTICAL; else res=DIFFERENT; fi
{ echo "$res kernel=$K rung=$r meta=$m vvp_lines=$(wc -l < "$Y/vvp.log") gen_lines=$(wc -l < "$X/run.log") vvp_md5=$(md5sum < "$Y/vvp.log" | cut -c1-12) gen_md5=$(md5sum < "$X/run.log" | cut -c1-12) vvp_time=$(cat "$Y/vvp_time.txt" | tr ' ' '/') gen_rc=$(cat "$X/rc.txt")"
  grep -c '@ANE' "$Y/vvp.log" | sed 's/^/vvp @ANE lines: /'
  diff "$Y/vvp.log" "$X/run.log" | head -20; } > "$Y/cmp.txt"
cat "$Y/cmp.txt" | head -3
