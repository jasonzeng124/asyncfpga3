#!/bin/bash
# flow7.sh BIN_A BIN_B OUTDIR -- M7: "the flow build, same outputs as before": rulec_size with the flow's semantics
# (full precision, canonical line / set orders: no --py-round / --line-order / --set-order), INCR, 1 thread, run by
# BIN_A (M6) and BIN_B (M7) on corpus7.sh's rounds (the 57 countloop rounds, both bands + --merge) and, with
# HORNER=1, horner x8; the 14 files compared byte for byte (the route-dir text in the headers replaced).
# One line per round in OUTDIR/summary<PART>.txt; PART=i/n as corpus7.sh.
set -u
A=$(readlink -f "$1"); B=$(readlink -f "$2"); mkdir -p "$3"; OUT=$(cd "$3" && pwd)
N=~/dev2/proj/afpga-npnr
P=${PART:-0/1}; pi=${P%/*}; pn=${P#*/}
SUM=$OUT/summary${PART:+_${pi}of${pn}}.txt
: > "$SUM"
FILES="rule_0.20/sizes.vh rule_0.20/lines.tsv rule_0.20/negative_sized.tsv rule_0.20/verify.txt rule_0.20/report.txt rule_0.20/sens.tsv rule_0.31/sizes.vh rule_0.31/lines.tsv rule_0.31/negative_sized.tsv rule_0.31/verify.txt rule_0.31/report.txt rule_0.31/sens.tsv rule/sizes.vh rule/negative_sized.tsv"
one() { # one ID SDF020 SDF031 JSON SIZES
  local c=$OUT/$1 v b sd nd=0 bad="" t=""
  for v in a b; do
    local X=$A; [ $v = b ] && X=$B
    mkdir -p "$c/$v"
    for b in 0.20 0.31; do
      sd=$2; [ $b = 0.31 ] && sd=$3
      nice -n 10 "$X" --sdf "$sd" --json "$4" --sizes "$5" --band $b --out "$c/$v/rule_$b" --route "$c/seed1" \
        --mode incr --threads 1 > "$c/$v/stdout_$b.err" 2>&1 || { echo "$1 | FAILED $v $b: $(tail -1 "$c/$v/stdout_$b.err")" >> "$SUM"; return; }
      t="$t $v$b $(awk '/^total/{print $2}' "$c/$v/rule_$b/timing.txt")s"
    done
    mkdir -p "$c/$v/rule"; "$X" --merge "$c/$v/rule" "$c/$v/rule_0.20" "$c/$v/rule_0.31" > /dev/null 2>&1
  done
  for f in $FILES; do
    if cmp -s "$c/a/$f" "$c/b/$f"; then nd=$((nd + 1)); else bad="$bad $f"; fi
  done
  if [ -z "$bad" ]; then echo "$1 | FLOW=SAME($nd) |$t" >> "$SUM"; else echo "$1 | FLOW=DIFF($bad ) |$t" >> "$SUM"; fi
}
n=-1
for r in $N/runs/cyc4/fx/*/sizer/bq_countloop_*/r[1-6] $N/runs/cyc/fx/*/sizer/bq_countloop_*/r* HORNER; do
  if [ "$r" = HORNER ]; then
    [ "${HORNER:-0}" = 1 ] || continue
    H=$N/runs/rulec4/horner
    one horner "$H/py/rule_0.20/soak.sdf" "$H/py/rule_0.31/soak.sdf" "$H/in/seed1/pnr/soak_routed.json" "$H/in/seed1/pnr/sizes.vh"
    continue
  fi
  [ -d "$r/ca" ] || continue
  n=$((n + 1))
  [ $((n % pn)) = "$pi" ] || continue
  id=$(echo "${r#$N/runs/}" | sed 's#/fx/#_#; s#/sizer/bq_countloop_[0-9]*/#_#')
  one "$id" "$r/ca/rule_0.20/soak.sdf" "$r/ca/rule_0.31/soak.sdf" "$r/routed.json" "$r/ca/seed1/pnr/sizes.vh"
done
echo "DONE $(date +%H:%M:%S)" >> "$SUM"
