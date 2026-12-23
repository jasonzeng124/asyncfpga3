#!/bin/bash
# corpus7.sh BIN OUTDIR [rulec_size args...] -- M7's exactness check of rulec_size on M4's corpus: the 57 kept countloop
# sizer rounds (both bands, then --merge) and, with HORNER=1, horner x8 (both bands).  Per round:
#   - rulec_cmp.py (research's, unchanged) against the merge-only reference runs/rulec4/ref2/<id> (corner_audit's band
#     files + merge_rules.py; M4 section 1) -> OUTCOME / EXACT;  horner: against runs/rulec4/horner/py;
#   - cmp4.py (data/rulec4) against the flow's ca/ -> VERIFY rows / DEPS;
#   - byte for byte against M4's pass A outputs (runs/rulec4/A/<id>, horner: runs/rulec4/horner/rc), every file rulec
#     writes but timing.txt: rule_<b>/{sizes.vh, lines.tsv, negative_sized.tsv, verify.txt, report.txt, sens.tsv},
#     rule/{sizes.vh, negative_sized.tsv}, the route-dir text in the headers replaced -> M4=SAME(n) or the files.
# One line per round in OUTDIR/summary<PART>.txt.  PART=i/n takes every n-th round from the i-th; ONLY=<id regex>.
set -u
BIN=$(readlink -f "$1"); mkdir -p "$2"; OUT=$(cd "$2" && pwd); shift 2
N=~/dev2/proj/afpga-npnr
S4=$N/scratch/rulec4
R2=$N/runs/rulec4/ref2
M4=$N/runs/rulec4/A
. ~/.venvs/afpga/bin/activate
P=${PART:-0/1}; pi=${P%/*}; pn=${P#*/}
SUM=$OUT/summary${PART:+_${pi}of${pn}}.txt
: > "$SUM"
FILES="rule_0.20/sizes.vh rule_0.20/lines.tsv rule_0.20/negative_sized.tsv rule_0.20/verify.txt rule_0.20/report.txt rule_0.20/sens.tsv rule_0.31/sizes.vh rule_0.31/lines.tsv rule_0.31/negative_sized.tsv rule_0.31/verify.txt rule_0.31/report.txt rule_0.31/sens.tsv rule/sizes.vh rule/negative_sized.tsv"
m4cmp() { # m4cmp M4DIR M7DIR
  local nd=0 bad=""
  for f in $FILES; do
    if cmp -s <(sed "s#$1/seed1#<RD>#g" "$1/$f") <(sed "s#$2/seed1#<RD>#g" "$2/$f"); then nd=$((nd + 1)); else bad="$bad $f"; fi
  done
  if [ -z "$bad" ]; then echo "M4=SAME($nd)"; else echo "M4=DIFF($bad )"; fi
}
band() { # band OUTDIR SDF JSON SIZES BAND
  local t0=$(date +%s.%N)
  nice -n 10 "$BIN" --sdf "$2" --json "$3" --sizes "$4" --band "$5" --out "$1/rule_$5" --route "$1/seed1" "${ARGS[@]}" \
    > "$1/stdout_$5.err" 2>&1 || { echo "FAILED $5: $(tail -1 "$1/stdout_$5.err")"; return 1; }
  return 0
}
ARGS=("$@")
n=-1
for r in $N/runs/cyc4/fx/*/sizer/bq_countloop_*/r[1-6] $N/runs/cyc/fx/*/sizer/bq_countloop_*/r* HORNER; do
  if [ "$r" = HORNER ]; then
    [ "${HORNER:-0}" = 1 ] || continue
    H=$N/runs/rulec4/horner; c=$OUT/horner; mkdir -p "$c"; ok=1
    for b in 0.20 0.31; do
      band "$c" "$H/py/rule_$b/soak.sdf" "$H/in/seed1/pnr/soak_routed.json" "$H/in/seed1/pnr/sizes.vh" $b >> "$SUM" || { ok=0; break; }
    done
    [ $ok = 1 ] || continue
    mkdir -p "$c/rule"; "$BIN" --merge "$c/rule" "$c/rule_0.20" "$c/rule_0.31"
    res=$(python3 "$S4/rulec_cmp.py" "$H/py" "$c" -v 2>&1); echo "$res" > "$c/cmp.txt"
    own=$(python3 "$S4/cmp4.py" "$H/py" "$c" 2>&1); echo "$own" >> "$c/cmp.txt"
    t=$(for b in 0.20 0.31; do awk -v b=$b '/^total/{w=$2; c=$5} /^sensitivity/{s=$2} END{printf "%s %ss (sens %s) ", b, w, s}' "$c/rule_$b/timing.txt"; done)
    echo "horner | $(echo "$res" | tail -1 | sed 's/ ROWS=.*//') | $(echo "$own" | tail -1) | $(m4cmp "$H/rc" "$c") | $t" >> "$SUM"
    continue
  fi
  [ -d "$r/ca" ] || continue
  n=$((n + 1))
  [ $((n % pn)) = "$pi" ] || continue
  id=$(echo "${r#$N/runs/}" | sed 's#/fx/#_#; s#/sizer/bq_countloop_[0-9]*/#_#')
  if [ -n "${ONLY:-}" ] && ! echo "$id" | grep -Eq "$ONLY"; then continue; fi
  c=$OUT/$id; mkdir -p "$c"; ok=1
  for b in 0.20 0.31; do
    d=$r/ca/rule_$b
    band "$c" "$d/soak.sdf" "$r/routed.json" "$r/ca/seed1/pnr/sizes.vh" $b >> "$SUM" || { ok=0; break; }
  done
  [ $ok = 1 ] || continue
  mkdir -p "$c/rule"; "$BIN" --merge "$c/rule" "$c/rule_0.20" "$c/rule_0.31"
  res=$(python3 "$S4/rulec_cmp.py" "$R2/$id" "$c" -v 2>&1); echo "$res" > "$c/cmp.txt"
  own=$(python3 "$S4/cmp4.py" "$r/ca" "$c" 2>&1); echo "$own" >> "$c/cmp.txt"
  t=$(for b in 0.20 0.31; do awk -v b=$b '/^total/{w=$2} /^sensitivity/{s=$2} END{printf "%s %ss (sens %s) ", b, w, s}' "$c/rule_$b/timing.txt"; done)
  echo "$id | $(echo "$res" | tail -1 | sed 's/ ROWS=.*//') | $(echo "$own" | tail -1) | $(m4cmp "$M4/$id" "$c") | $t" >> "$SUM"
done
echo "DONE $(date +%H:%M:%S)" >> "$SUM"
