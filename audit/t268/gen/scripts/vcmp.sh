#!/bin/bash
# vcmp.sh RUNDIR REF WT OUTDIR -- T268 audit: my own vvp run of every judged (rung, META) run of a gs_task.sh task kept
# by run_v_keep.sh (RUNDIR = its RUNS/gs), on the very netlist the generator ran (RUNDIR/g/R/env/netlist_split.v),
# compiled the way build_ps.sh compiles run_baked.vvp for bench_gate.sh (iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID
# -I cells/gls, tb_ps.v netlist_split.v prims.v ps7_bench.v) and run with bench_gate.sh's plusargs (TBATCH: ship 1.2 ms,
# below ship edge_task.sh's formula on MY vvp ship run).  Then, per run, three comparisons of my own (no research
# comparator): (1) my vvp run.log vs the generator's run.log, EVERY line (BENCHRES, BENCHMEM, RAMB18 text, warnings,
# BENCHSUMMARY, $finish; the generator's stderr is separate); (2) my vvp's BENCHRES/MEMPORT/RUNT + RAMB18-count block
# vs the farm reference's benchres md5 (REF), i.e. does today's vvp reproduce the farm's vvp; (3) bench_gate.sh's verdict
# code on my vvp log vs the reference verdict.  OUTDIR/summary.tsv, OUTDIR/R_mK/{run.log,diff.txt,verdict.txt}.
set -u
RD=$(readlink -f "$1"); REF=$(readlink -f "$2"); WT=$(readlink -f "$3"); OD=$4
mkdir -p "$OD"; OD=$(readlink -f "$OD")
G=$WT/cells/gls; PS=$G/ps
VEC=$(grep -o 'VECFILE=[^ ]*' "$RD/log.txt" | head -1 | cut -d= -f2)
EXP=$RD/exp.txt; ME=""; [ -s "$RD/memexp.txt" ] && ME=$RD/memexp.txt
# VC_VEC: the vector file gs_task.sh used (its $R/$V, e.g. research/data/eventgraph/gate/col18.hex for collatz) when
# RUNDIR/log.txt does not name it and the kernel has no suite vec file (c/18: the first try ran with no vectors)
[ -n "${VC_VEC:-}" ] && VEC=$(readlink -f "$VC_VEC")
[ -n "$VEC" ] || { K=$(sed -n 's/.*gs_task \([^ ]*\) s.*/\1/p' "$RD/log.txt" | head -1); VEC=$(ls "$WT"/research/data/suite/vec/$K.hex "$WT"/kernels/$K/vec.hex 2>/dev/null | head -1); }
awk 'f && /^PY$/ {exit} f {print} /<<.PY.$/ {f = 1}' "$WT/research/tools/eventgraph/bench_gate.sh" > "$OD/verdict.py"
: > "$OD/summary.tsv"
tbatch() { python3 - "$1" <<'PY'
import re, sys
t = [int(m.group(1)) for m in (re.search(r"\bt=(\d+)", l) for l in open(sys.argv[1]) if l.startswith("BENCHRES")) if m]
dt = [b - a for a, b in zip([0] + t, t)]
print(max(30000, 8 * max(dt) // 1000) if dt else 1200000)
PY
}
runs=$(ls -d "$RD"/g/*_m[0-9] | xargs -n1 basename | awk '{print ($1 ~ /^ship_/ ? 0 : 1), $1}' | sort -k1,1n -k2 | cut -d' ' -f2)
# VC_RUNS="R_mK ...": only these runs (parallel instances, each with its own OUTDIR); VC_TB: TBATCH below ship to use
# (gs_task.sh's, from RUNDIR/log.txt, when my own vvp ship run is not in this OUTDIR)
[ -n "${VC_RUNS:-}" ] && runs=$VC_RUNS
TB=${VC_TB:-}
for x in $runs; do
  r=${x%_m*}; m=${x##*_m}; E=$RD/g/$r/env; X=$OD/$x; mkdir -p "$X"
  [ -f "$E/netlist_split.v" ] || { printf '%s\tno-netlist\n' "$x" >> "$OD/summary.tsv"; continue; }
  if [ ! -f "$OD/$r.vvp" ]; then
    ( cd "$E" && iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I"$G" -I. -o "$OD/$r.vvp" "$PS/tb_ps.v" netlist_split.v "$G/prims.v" "$PS/ps7_bench.v" ) > "$OD/$r.iverilog.log" 2>&1
  fi
  if [ "$r" = ship ]; then tb=1200000; else [ -n "$TB" ] || TB=$(tbatch "$OD/ship_m0/run.log"); tb=$TB; fi
  pa=""; [ "$m" = 0 ] || pa="+META_SEED=$m"
  ( cd "$X" && /usr/bin/time -f "%U" -o vvp_user_s.txt vvp -n "$OD/$r.vvp" +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE="$VEC" ${ME:++MEMDUMP=1} +TBATCH=$tb +TEND=2000000000 $pa > run.log 2>&1 )
  # (1) every line, vvp vs the generator
  diff "$X/run.log" "$RD/g/$x/run.log" > "$X/diff.txt"; nd=$(grep -c '^[<>]' "$X/diff.txt")
  # (2) my vvp's benchres block vs the farm reference's md5
  { grep -E '^(BENCHRES|MEMPORT|RUNT)' "$X/run.log"; echo "RAMB18 lines: $(grep -c '^RAMB18' "$X/run.log")"; } > "$X/benchres.txt"
  bm=$(md5sum < "$X/benchres.txt" | cut -d' ' -f1); rbm=$(sed -n "s/^run $x .*benchres_md5 \([^ ]*\) .*/\1/p" "$REF")
  # (3) the verdict
  ( cd "$X" && python3 "$OD/verdict.py" "$EXP" run.log "$(grep -o 'VERDICT: [A-Z_ ]*' "$E/fid/equiv.txt" 2>/dev/null | head -1)" "$ME" "" 2>&1 | tail -1 > verdict.txt )
  vm=$(md5sum < "$X/verdict.txt" | cut -d' ' -f1); rvm=$(sed -n "s/^run $x verdict_md5 \([^ ]*\) .*/\1/p" "$REF")
  printf '%s\ttb=%s\tlines vvp %s gen %s\tvvp-vs-gen differing lines %s\tbenchres-vs-farm-ref %s\tverdict-vs-farm-ref %s\tBENCHMEM %s RAMB18 %s\tvvp_user_s %s\t%s\n' "$x" "$tb" \
    "$(wc -l < "$X/run.log")" "$(wc -l < "$RD/g/$x/run.log")" "$nd" "$([ "$bm" = "$rbm" ] && echo same || echo DIFF)" \
    "$([ "$vm" = "$rvm" ] && echo same || echo DIFF)" "$(grep -c '^BENCHMEM' "$X/run.log")" "$(grep -c '^RAMB18' "$X/run.log")" \
    "$(cat "$X/vvp_user_s.txt" 2>/dev/null)" "$(head -1 "$X/verdict.txt" | cut -c1-90)" >> "$OD/summary.tsv"
done
echo "TBATCH below ship (my vvp ship): $TB; gs_task.sh's: $(sed -n 's/.*TBATCH below ship \([0-9]*\).*/\1/p' "$RD/log.txt")" >> "$OD/summary.tsv"
cat "$OD/summary.tsv"
