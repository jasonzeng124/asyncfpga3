#!/bin/bash
# corpus4.sh BIN OUTDIR [rulec_size args...] -- rulec_size (M4: corner_audit's sizing + merge_rules) on every kept
# countloop sizer round, both bands, then its --merge, then the comparison with the round's corner_audit outputs:
# rulec_cmp.py (research's, unchanged: OUTCOME / EXACT / ROWS / LOGS) and cmp4.py (verify rows, dependencies).
# One line per round in OUTDIR/summary<PART>.txt; per band and round OUTDIR/<id>/rule_<band>/timing.txt.
#   ONLY=<id regex>   limits the rounds;   PART=i/n   takes every n-th round from the i-th (two lanes side by side)
#   SENS=<dir>        the sensitivity cache per band: <dir>/<id>_<band>.sens (read if there, else written)
# The Python's wall time per band (file mtimes: soak.sdf made -> sizes.vh written; CA_JOBS=2 in the countloop specs)
# goes into the summary next to rulec's.
set -u
BIN=$(readlink -f "$1"); mkdir -p "$2"; OUT=$(cd "$2" && pwd); shift 2
[ -n "${SENS:-}" ] && { mkdir -p "$SENS"; SENS=$(cd "$SENS" && pwd); }
N=~/dev2/proj/afpga-npnr
S=$N/scratch/rulec4
REFS=$N/runs/rulec4/ref
mkdir -p "$OUT" "$REFS"
P=${PART:-0/1}; pi=${P%/*}; pn=${P#*/}
SUM=$OUT/summary${PART:+_${pi}of${pn}}.txt
: > "$SUM"
n=-1
for r in $N/runs/cyc4/fx/*/sizer/bq_countloop_*/r[1-6] $N/runs/cyc/fx/*/sizer/bq_countloop_*/r*; do
  [ -d "$r/ca" ] || continue
  n=$((n + 1))
  [ $((n % pn)) = "$pi" ] || continue
  id=$(echo "${r#$N/runs/}" | sed 's#/fx/#_#; s#/sizer/bq_countloop_[0-9]*/#_#')
  if [ -n "${ONLY:-}" ] && ! echo "$id" | grep -Eq "$ONLY"; then continue; fi
  ref=$REFS/$id
  if [ ! -f "$ref/knobs.txt" ]; then
    mkdir -p "$ref"
    for b in 0.20 0.31; do ln -sfn "$r/ca/rule_$b" "$ref/rule_$b"; done
    ln -sfn "$r/ca/rule" "$ref/rule"
    printf 'name %s\nrun_root %s\nreference_tree %s\nbands 0.20 0.31\n' "$id" "$r/ca" "$N/runs/rulec4/src" > "$ref/knobs.txt"
  fi
  c=$OUT/$id
  mkdir -p "$c"
  ok=1
  for b in 0.20 0.31; do
    d=$r/ca/rule_$b
    if [ ! -f "$d/soak.sdf" ]; then echo "$id MISSING $b" >> "$SUM"; ok=0; break; fi
    sc=(); [ -n "${SENS:-}" ] && { mkdir -p "$SENS"; sc=(--sens-cache "$SENS/${id}_$b.sens"); }
    nice -n 10 "$BIN" --sdf "$d/soak.sdf" --json "$r/routed.json" --sizes "$r/ca/seed1/pnr/sizes.vh" --band "$b" \
      --out "$c/rule_$b" --route "$c/seed1" "${sc[@]}" "$@" > "$c/stdout_$b.err" 2>&1 \
      || { echo "$id FAILED $b: $(tail -1 "$c/stdout_$b.err")" >> "$SUM"; ok=0; break; }
  done
  [ $ok = 1 ] || continue
  mkdir -p "$c/rule"
  "$BIN" --merge "$c/rule" "$c/rule_0.20" "$c/rule_0.31"
  res=$(python3 "$S/rulec_cmp.py" "$ref" "$c" -v 2>&1)
  echo "$res" > "$c/cmp.txt"
  own=$(python3 "$S/cmp4.py" "$r/ca" "$c" 2>&1)
  echo "$own" >> "$c/cmp.txt"
  t=$(for b in 0.20 0.31; do
        py=$(python3 -c 'import os,sys; d=sys.argv[1]; print("%.0f" % (os.stat(d+"/sizes.vh").st_mtime - os.stat(d+"/soak.sdf").st_mtime))' "$r/ca/rule_$b")
        awk -v b=$b -v py=$py '/^total/{w=$2} /^sensitivity/{s=$2} /^verify/{v=$2} /runs checked/{match($0,/checked against full [0-9]+ \([0-9.]+/); x=substr($0,RSTART,RLENGTH); sub(/.*full /,"",x)} END{printf "%s rulec %ss (sens %s verify %s; full-check %s cpu) py %ss  ", b, w, s, v, x, py}' "$c/rule_$b/timing.txt"
      done)
  echo "$(echo "$res" | tail -1) | $(echo "$own" | tail -1) | $t" >> "$SUM"
done
echo "DONE $(date +%H:%M:%S)" >> "$SUM"
